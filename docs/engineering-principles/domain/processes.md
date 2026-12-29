# Processes

A process is something that is requested, runs and ends, and that someone wants to follow: generating a report, reading a PDF, importing a file.

## PRO-1. A process is an aggregate

Importing products gives two aggregates: `Product`, and `ImportProducts`, which tells whether the import went well. The second has identity, who asked for it, the version of the input it used, and its state. It has its own repository and table, and is always saved, also when it fails. There is no shared jobs table and no generic outbox: an external effect, such as a notice, is one more state of the aggregate.

**Why**: "this report was generated" is a business fact, not a side effect of an HTTP request.
**Check**: review.

## PRO-2. All processes have the same states

```
              ┌──────────→ done
pending → in_progress ───→ failed
   └──────────┴──────────→ cancelled
```

| State | Carries |
|---|---|
| `pending` | when it was requested |
| `in_progress` | when it started, last heartbeat and progress |
| `done` | when it ended and the result |
| `failed` | when it started and ended, how far it got and the reason code |
| `cancelled` | when it started and was cancelled, how far it got and who cancelled it |

It returns from `in_progress` to `pending` only when it can be retried (PRO-6). The last three are final. The states are one shared value object that each process composes; there is no base class.

## PRO-3. If it is fast, it is born finished

A process that takes milliseconds runs inside the use case and is created as `done` or `failed`. Moving it to the background later changes who runs it, not the aggregate.

## PRO-4. If it can be slow, it runs outside the request

1. The frontend calls the API. The command handler creates the process as `pending`, saves it and answers at once with its id.
2. The frontend polls a normal query with that id.
3. A trigger (PRO-9) calls the use case that looks for `pending` processes. It takes one, moves it to `in_progress`, does the work and saves it as `done` or `failed`.

**Why**: closing the page or restarting the server must not lose the work.

## PRO-5. The process table is the queue, and Postgres decides who takes it

`UPDATE … SET status = 'in_progress' WHERE id = $1 AND status = 'pending'`. Of two calls, one wins. Every save is conditioned on the state and the attempt that were read, so a run that wakes up late cannot overwrite its replacement.

This is one race that needs no question to the user: triggers overlap and repeat by design.

If a message carries the work, it carries only the id. The data lives on the aggregate.

## PRO-6. A process without a heartbeat is lost

After 60 seconds without one, the next trigger returns it to `pending`. The second time it becomes `failed` with the code `run_lost`.

**Why**: nobody should look at a "running" that no longer is. Two attempts, so that work that kills the server does not kill it forever.

## PRO-7. The result and its effects are saved together

They enter in one transaction when the process ends, in the name of whoever asked for it. The slow work runs outside any transaction.

## PRO-8. Running it twice changes nothing

A message for a finished process does nothing. A retry may follow a partial run, so the work is idempotent.

## PRO-9. What fires the work is outside the app

Cron jobs, event queues and publishers are external: a cloud scheduler, a pub/sub service or a self-hosted container. They call the app over HTTP, as a frontend does.

```
api/scheduler/<section>/<operation>/   # a controller that calls one use case
```

- The trigger is one more consumer in `api/`, with its own folder and its own credential. Its routes are not public ([API-5](../architecture/http-api.md)).
- The use case does not know who called it or when it will be called again. It is idempotent (PRO-8), because triggers repeat.
- The schedule itself lives with the trigger's configuration, versioned in `deploy/`. The app has no cron and no queue library.
- If the work outlasts the trigger's timeout, the controller answers 202 and the run continues. PRO-6 recovers it if it dies.

**Why**: when something runs is not core. The trigger can be replaced without touching the domain, and anyone can fire the work by hand with one request.
**Check**: dependency-cruiser stops scheduler and queue libraries from being imported.
