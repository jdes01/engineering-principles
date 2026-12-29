# What to test

## TST-1. Follow the pyramid

| Level | Covers | File |
|---|---|---|
| Unit, most of them | domain with behaviour, every path of each use case, error mapping, screen state machines | `*.test.ts` |
| Integration, fewer | what touches the database: repositories, finders, units of work and migrations, on real Postgres with testcontainers | `*.integration.test.ts` |
| HTTP, few | what only exists over HTTP | `*.http.test.ts` |
| E2E, very few | the most critical flows | the e2e suite |

Coverage is measured on unit tests and is high where there is logic.

## TST-8. A use case has one test per path

The success, and one for each error in its `<X>Error` union. Its dependencies are replaced with [fakes](how-to-test.md), which put it in each situation. Assert the result and what was saved.

## TST-2. Assert behaviour

A test fails when something a user of the code can observe breaks, and survives a change of internals.

## TST-3. Only behaviour has a test

If the code says `3`, no test says that it is `3`. Constants, getters, constructors that only assign, and schemas decide nothing, and the compiler already checks them.

A validation, a calculation, a state transition or the mapping of an error to a response does decide, so it has one.

**Why**: a test that copies the code breaks with every change and never finds a bug.

## TST-4. Limits come from the value object

`'a'.repeat(OrderName.MAX_LENGTH)` passes and `MAX_LENGTH + 1` fails. No magic numbers.

## TST-5. There are no tests on the shape of the tree

Nothing asserts that a folder has certain files. dependency-cruiser guards the edges: who may import whom.

**Why**: what breaks for a user is an error with the wrong status, and that has a normal test.

## TST-6. An HTTP test repeats no business rule

It has one happy path per operation, a table of every protected route without credentials (401), one invalid input and one declared failure. The rest of the mappings are tested by calling the function.

## TST-7. Agents do not run the e2e suites

They ask the user to run them and paste the output.

**Why**: several sessions in parallel saturate the machine.
