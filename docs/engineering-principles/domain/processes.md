# Processes

A process is something that is requested, runs and ends: generating a report, reading a PDF, importing a file.

## PRO-1. A process is an aggregate

It has identity, who asked for it, the version of the input it used, and its state. It has its own table and is always saved, also when it fails. There is no shared jobs table and no generic outbox: an external effect, such as a notice, is one more state of the aggregate.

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

## PRO-4. If it can be slow, a worker does it

The command handler saves it as `pending` and answers at once with its id. The client polls a normal query. A queue message carries only the id.

**Why**: closing the page or restarting the server must not lose the work.

## PRO-5. Postgres decides who takes it

Start with the process table as the queue: `UPDATE … SET status = 'in_progress' WHERE id = $1 AND status = 'pending'`. Of two workers, one wins. Every save is conditioned on the state and the attempt that were read, so a worker that wakes up late cannot overwrite its replacement.

Add `pg-boss` when the app needs schedules or several servers sharing the work. Then save the process and send its id in one transaction.

## PRO-6. A process without a heartbeat is lost

After 60 seconds without one it goes back to `pending` on its own. The second time it becomes `failed` with the code `worker_lost`. With `pg-boss`, its expiry and retry limit do this, and both come from one constant on the aggregate.

The watcher may have been stopped too, so it declares a loss only after 15 seconds of watching without a break.

**Why**: nobody should look at a "running" that no longer is. Two attempts, so that work that kills the server does not kill it forever.

## PRO-7. The result and its effects are saved together

They enter in one transaction when the process ends, in the name of whoever asked for it. The slow work runs outside any transaction.

## PRO-8. Running it twice changes nothing

A message for a finished process does nothing. A retry may follow a partial run, so the work is idempotent.

## PRO-9. A worker or a schedule is one more consumer

They live in `api/workers/` and `api/scheduler/`, hold no logic and call one handler. A schedule declares its cron in its own file, and nothing outside that folder schedules work: to know what runs periodically, read the folder. Slow periodic work creates one process per unit and returns.
