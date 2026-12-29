# Types and errors

## TYP-1. No `let`

Build each value once: `const`, `map` or `reduce`, a ternary, an early return or a small function.

**Check**: a `no-let` lint rule.

## TYP-2. An expected failure is a value

Return `Result<Value, Error>` and chain with `Result.gen` and `yield*`. The type comes from a library (`better-result`), never from a local copy.

**Why**: the type says what can go wrong and forces a decision.
**Check**: a `no-throw` lint rule in `domain` and `application`.

## TYP-3. `throw` and `try` stay at the edge

They fit in two places:

1. **The adapter of a library that throws**: it catches right there and returns a `Result`.
2. **A defect**: something that cannot happen, such as a corrupt row or a database that is down. Nobody catches it, and it leaves as a 500.

**Why**: an exception is a `goto` that the type does not show.

## TYP-4. An error carries a code and data, not a sentence

`{ code: 'stock_exceeded', requested: 12, available: 8 }`. Whoever shows it writes the sentence, in the reader's language.

**Why**: a sentence stored in one language cannot be translated later.

## TYP-5. A primitive with meaning is a type

`Currency`, `CountryCode` or `Probability`, not `string` or `number`.

**Why**: passing a cost where a probability goes must not compile.

## TYP-6. No `any` and no `as`

`as const` and `satisfies` are fine. What comes from outside is parsed with zod and leaves with its type.

**Check**: `no-explicit-any`, and a lint rule against type assertions.

## TYP-7. Illegal states are unrepresentable

If a combination makes no sense, the type does not allow it. Before you write an `if` that defends against it, change the type.

```ts
// Bad: loading with an error, or done without a result, both compile
type Import = { loading: boolean; error?: string; result?: Report };

// Good
type Import =
  | { status: 'in_progress'; startedAt: Date }
  | { status: 'done'; result: Report }
  | { status: 'failed'; code: FailureCode };
```

It applies in the domain ([DOM-5](../domain/modelling.md)), in the contract and in screen state ([STA-3](../frontend/state-and-data.md)). Every `switch` over a union is exhaustive.

**Why**: a state that does not compile needs no test, no guard and no bug report.
**Check**: types and `switch-exhaustiveness-check`.
