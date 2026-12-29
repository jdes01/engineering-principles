# How to test

## HOW-1. Fakes, not mocks

A port is replaced with an in-memory class that extends it. No test verifies calls.

- It stores and returns copies made with `reconstitute`, so a change that nobody saved is lost, as in Postgres.
- It imitates the unique constraints of the table and throws when they are broken.
- The fakes of a module live in its `tests/`.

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
