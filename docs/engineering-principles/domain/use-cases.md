# Use cases

Commands write and queries read. This is the logical half of CQRS: two models over the same tables. The physical half is APP-9.

## APP-1. A command or query is a class of primitives

The controller builds it. It has no logic. The one value that is not a primitive is the actor, already resolved by the API.

## APP-2. A handler reads from top to bottom

It is a plain class with one method, `handle()`. It unwraps each value object and each port with `Result.gen` and `yield*`, and the first failure leaves as the error. The union of its errors is exported next to it as `<X>Error`.

## APP-3. A handler validates everything before it writes

It decides; the repository or the unit of work only saves. A controller calls one handler.

## APP-4. A handler returns a typed result

It returns an object with a name, built from value objects or read models, never a bare primitive or an array. A command with nothing to return gives `Result<void, E>`.

## APP-5. There is one repository per aggregate

It returns the whole aggregate or `null`, and `save` stores all of it. Its parameters are value objects. A database failure throws: it is a [defect](../code/types-and-errors.md), not a `Result`.

A race that the user confirmed as real ([DOM-10](modelling.md)) is stopped by a `UNIQUE` constraint or by a write conditioned on what was read.

## APP-6. A command reads only through repositories

This includes an existence check.

**Why**: if reads move to their own store one day, commands still decide on consistent data.

## APP-7. A view reads through a finder

A list of user ids and names does not load whole `User` aggregates. A finder is a port in `application/finders/` with one method, `execute`. It queries only what the view needs and returns a read model cut to that view. A query handler may use a repository when it needs the whole aggregate.

If a view needs data from two queries, write one read model that has everything. Do not join results in the controller or the frontend.

**Why**: it avoids N+1 queries and aggregates loaded to show two fields.

## APP-8. A mapper has two directions

`toDomain` and `toRow`, one mapper per aggregate. A row that does not map is corrupt, so `toDomain` throws.

## APP-9. Reads and writes share the database

Separate tables or databases for reading exist only when a measured need asks for them, and only after the user says yes or orders it.

**Why**: a second store brings synchronisation, delay and one more thing that can fail.
