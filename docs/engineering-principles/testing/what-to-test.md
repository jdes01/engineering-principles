# What to test

## TST-1. Follow the pyramid

| Level | Covers | File |
|---|---|---|
| Unit, most of them | value objects, aggregates, handlers, error mapping, screen state | `*.test.ts` |
| Integration, some | repositories, finders, units of work and migrations, on real Postgres | `*.integration.test.ts` |
| HTTP, few | what only exists over HTTP | `*.http.test.ts` |
| E2E, very few | the critical flows | the e2e suite |

## TST-2. Assert behaviour

A test fails when something a user of the code can observe breaks, and survives a change of internals.

## TST-3. What only declares a shape has no test

A schema decides nothing, and both sides compile against it. The mapping of a domain error to a response does decide, so it has one.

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
