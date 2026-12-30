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
| `in_progress` | when it started and progress |
| `done` | when it ended and the result |
| `failed` | when it started and ended, how far it got and the reason code |
| `cancelled` | when it started and was cancelled, how far it got and who cancelled it |

A process that is `in_progress` can start again when it is delivered again (PRO-6). The last three are final. Each aggregate has these as plain fields (`status`, `startedAt`, `finishedAt`, `failure`, `result`) and its own transitions. There is no shared state object and no base class: the only shared things are the names of the states.

## PRO-3. If it is fast, it is born finished

A process that takes milliseconds runs inside the use case and is created as `done` or `failed`. Moving it to the background later changes who runs it, not the aggregate.

## PRO-4. If it can be slow, it runs outside the request

1. The frontend calls the API. The command handler creates the process as `pending`, saves it and answers at once with its id.
2. A consumer in the worker (PRO-9) receives the event and calls a use case, which moves it to `in_progress`, does the work and saves the result on the aggregate, as `done` or `failed`.
3. The frontend polls a normal query while the process is active, and stops when it ends.

**Why**: closing the page or restarting the server must not lose the work. After a reload, the button still knows that it is running.

## PRO-5. An event, a queue and a consumer

```
use case → event publisher → queue → consumer → use case
```

- The event is a class in the context's `domain/events/`, with its own fields. The use case publishes an instance through a port. It does not know who handles it, nor which queue library exists.
- The type of the event picks the queue. Nobody writes the name of an event by hand.
- The consumer is one more entry point in `api/`, like a controller: it receives the message and calls one use case.
- The event carries ids and the version, never the data of the work. State, progress and result live in the process table, never in the queue's.
- The queue is BullMQ on the app's own Postgres. The process is saved first and the event is published after. If either fails, the request fails; nobody retries it.
- A save only touches an active process, so nothing overwrites a cancelled or finished one.

This is one race that needs no question to the user: queues deliver more than once by design.

**Why**: whoever asks does not depend on whoever calculates, and a library owns delivery and retries.
**Check**: a test that requests a run and starts a worker. dependency-cruiser stops the queue library from being imported outside `shared/` and the consumers.

## PRO-6. A process whose worker dies is run once more

The queue library does it: when a worker stops renewing its lock, the job goes to another one, which starts it over. The second time, the process becomes `failed` with the code `worker_lost`. The app writes no heartbeat of its own.

The calculation saves its progress at coarse steps, such as every 10%. If it was cancelled, that save is refused and the calculation stops.

**Why**: nobody should look at a "running" that no longer is. Two attempts, so that work that kills the server does not kill it forever.
**Check**: kill the worker with `SIGKILL` in the middle of a run; the process must end as `done`.

## PRO-7. The result and its effects are saved together

They enter in one transaction when the process ends, in the name of whoever asked for it. The slow work runs outside any transaction.

## PRO-8. Running it twice changes nothing

A message for a finished process does nothing. A retry may follow a partial run, so the work is idempotent.

## PRO-9. The worker is a separate program

It has the same image and the same modules as the API, and its own entry point and container. It only holds the consumers.

- The API never does slow work, and the worker serves no HTTP.
- Heavy CPU work gives the event loop a turn, or runs in a thread. Otherwise the queue takes its worker for dead.
- On shutdown it stops taking jobs and waits for the current one. The container's stop timeout is longer than that wait.
- Work that starts on a schedule is fired from outside: a scheduler calls one endpoint, with its own credential, and that use case creates the process as anyone would.

**Why**: a calculation in the API's process makes every other request wait.
**Check**: review.

## PRO-10. Asking twice gives the same run

If the same thing already has an active run, the request answers `ok` with that run. A partial unique index on the active states guarantees it.

**Why**: a double click, two tabs or a person and an AI must not calculate the same thing twice, and none of them made a mistake to be told about.
**Check**: a test that requests two runs in a row and gets one id.

## PRO-11. A run is history, not a change

Running a calculation does not edit what it calculates. It leaves no entry in the change history. Each run keeps who asked for it, when, the version it used, how it ended and its result, and the screen lists them.

**Why**: mixed together, neither "what changed" nor "what did it give each time" can be answered.
**Check**: review.

## PRO-12. A read never calculates

The screen shows the last finished run. If the inputs have changed since, it says so and offers the button. Nothing runs because a page was opened.

**Why**: a page that recalculates gets slower as the data grows, and does it for every visitor.
**Check**: review.
