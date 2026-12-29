# Hexagonal

## ARC-1. Dependencies point inwards

```
infrastructure -> application -> domain
```

- `domain/` is plain TypeScript. It imports no framework, no ORM and no contract.
- `application/` holds the use cases and imports only `domain/`.
- `infrastructure/` implements the ports and may import both.

**Why**: the business model can be read and changed without knowing about HTTP or the database.
**Check**: dependency-cruiser.

## ARC-2. A module sees only the `domain/` and the `*.module.ts` of another

This holds between modules of one context. Between contexts, use [CTX-3](bounded-contexts.md).

**Why**: otherwise a change in one module breaks others without warning.
**Check**: dependency-cruiser.

## ARC-3. All logic lives in one of these blocks

| Block | Suffix | What it does |
|---|---|---|
| Aggregate | `.aggregate` | Has identity and state, and guards its invariants |
| Entity | `.entity` | Has identity inside an aggregate and is saved with it |
| Value object | `.value-object` | Equal by value, immutable, always valid |
| Domain service | `.service` | A rule that belongs to no single object. One public method, `execute` |
| Error | `.error` | An expected failure, with its code and data |
| Repository | `.repository` | Gets and saves one whole aggregate |
| Unit of work | `.unit-of-work` | Writes several aggregates in one transaction |
| Command and query | `.command`, `.query` | The input of a use case, as primitives |
| Handler | `.command-handler`, `.query-handler` | One use case, with `handle()` |
| Finder and read model | `.finder`, `.read-model` | A read for one view, without loading aggregates |
| Gateway | `.gateway` | A port to an external system |
| Process runner | `.process-runner` | Runs one [process](../domain/processes.md) and saves how it ends |

A loose exported function becomes one of these blocks when you touch its file. The one exception is the [calculation engine](calculation-engine.md).

**Why**: the file name says what its code may do.
**Check**: a lint rule against exported functions in `domain` and `application`.

## ARC-4. One operation, one contract, one controller, one use case

The contract validates the shape of the input. The domain validates the rules. The controller only translates.

**Why**: every client of the API shares one truth.
**Check**: types.

## ARC-6. Ports are abstract classes

The abstract class is also the injection token, and the fake extends it. The module binds each port to its adapter and builds the handlers with a factory, so handlers carry no framework decorators.

**Why**: an interface disappears at runtime and needs a second symbol to be injected.
**Check**: review.
