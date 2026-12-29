# How to test

## HOW-1. Fakes by default, not mocks

A **fake** is a small implementation that works: a repository that keeps its aggregates in memory. A **mock** is an object told what to answer and asked later which calls it received.

A port is replaced with a fake, a class that extends it. The test asserts the result and the state that remains, not the calls.

```ts
// Mock: says how the handler did it, and passes even if the order was never cancelled
expect(orders.save).toHaveBeenCalledWith(expect.anything());

// Fake: says what must be true at the end
expect((await orders.get(id))?.isCancelled()).toBe(true);
```

- It stores and returns copies made with `reconstitute`, so a change that nobody saved is lost, as in Postgres.
- It imitates the unique constraints of the table and throws when they are broken.
- An outgoing effect, such as an email, has a fake that keeps what was sent: `mailer.sent`.
- To force a failure, extend the fake and make that method fail.
- The fakes of a module live in its `tests/`, and all its tests share them.

A mock fits where the call itself is the behaviour and no state shows it, such as "the paid API is not called twice".

**Why**: a mock repeats how the code is written, so it breaks in a refactor that changes nothing and can pass with answers the real port would never give.

## HOW-2. The fake and the adapter pass the same tests

One suite of assertions runs with `describe.each` against the real repository and the fake. What only exists in Postgres goes in its own `describe`.

**Why**: a fake that behaves differently makes every unit test lie.

## HOW-3. One Postgres per run, one database per file

The global setup starts one container and migrates a template database. Each file clones it with `CREATE DATABASE … TEMPLATE`, so files run in parallel. No fixed ports or container names.

## HOW-4. Each test builds its own state

It never depends on the order or on what another left behind.

## HOW-5. No fixed waits

Wait for a signal, or poll with a timeout (`expect.poll`, `vi.waitFor`). To assert that something does not happen, use a short window tied to the cycle that would cause it.

## HOW-6. The clock is injected

Tests pass a `now` they control. Fake timers move only Node's clock, not the database's.

## HOW-7. Tests live close to what they test

In the backend, in the `tests/` folder of what they cover. In the frontend, beside the file.
