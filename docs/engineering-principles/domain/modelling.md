# Modelling

## DOM-1. Behaviour lives with its data

A rule that needs only the data of one object is a method of that object. A service is for a rule that crosses several.

**Why**: a rule written far from its data gets repeated and forgotten.
**Check**: review.

## DOM-2. There is no `domain/types`

| If it… | It is |
|---|---|
| has identity and changes over time | an aggregate or an entity |
| is compared by value or has a rule | a value object |
| is the shape of what a view shows | a read model, in `application` |
| is an intermediate result of a calculation | an internal type of the [engine](../architecture/calculation-engine.md) |

**Why**: "types" says nothing about the business and becomes the drawer where the model hides.
**Check**: dependency-cruiser.

## DOM-11. Equal data decides between value object and entity

If two things with the same data are the same thing, it is a value object: 10 $ and 10 $ are equal. If the software must tell them apart, it is an entity: in accounting, the 10 $ of one entry are not the 10 $ of another.

| | Value object | Entity |
|---|---|---|
| Lives in | `domain/value-objects` | `domain/entities` |
| Is found by | nothing, it is just a value | its id or key |
| Exists to | replace a primitive and carry its rule | be told apart and change over time |
| Size | small | what it needs |

- A thing with an `id` or a `key` that others use to find, replace or remove it is an entity, even if its class is immutable and each change returns a copy.
- What holds entities and changes with them, such as the content of one version of a document, is an entity too. A collection of them is the exception (DOM-3).
- A value object of hundreds of lines is a sign: it is an entity, or it does the work of a service.
- An entity inside an aggregate has no repository. Moving a class to `entities/` does not change what the aggregate guards (DOM-10).

**Why**: the same word can be either one, and only the business of this app says which. Called a value object, a large thing with identity hides the real model.
**Check**: a lint rule rejects a class with its own `id` or `key` in `domain/value-objects`. The rest, review.

## DOM-3. A value object is always valid

`create(raw)` returns a `Result`. `of(value)` rebuilds one that was already validated, such as one from a row. There is no other constructor.

- Each field of an aggregate is its own value object, never a bare `string`.
- Its limits are `static readonly` constants, so tests and forms use them: `OrderName.MAX_LENGTH`.
- A collection keyed by identity is a value object too, with value objects in its API (`weightOf(memberId)`). A JS `Map` compares object keys by reference.

**Why**: whoever receives a `Currency` does not check it again.
**Check**: `private` constructor.

## DOM-4. An aggregate guards its state

Fields are `#private` with getters. A business factory creates it (`Order.draft(...)`) and `reconstitute` rebuilds it, only from repositories and fakes. A change returns `Result<void, Error>`. It has no `toPrimitives`: the mapper reads the getters.

**Why**: nobody can leave it in an impossible state from outside.
**Check**: types and review.

## DOM-10. One aggregate per entity, unless a race would hurt

By default each entity is its own aggregate, with its own repository, and points to others by id. Several entities share an aggregate only when both are true:

1. Two people can **plausibly** change them at the same time.
2. The result would damage something at the **core** of the business.

| Case | Plausible | Core | Decision |
|---|---|---|---|
| Two buyers take the last ticket | yes | yes | one aggregate guards the seats |
| Two users rename the same thing at once | no | no | nothing: the last write wins |

Always ask the user before you group entities or add a lock, a version column or a retry. Describe the race as a concrete story: who, doing what, and what is lost. A race that is possible in theory is not a reason.

**Why**: large aggregates load and lock more than they need, and only someone who knows the business can tell whether the race is real.
**Check**: the user's answer, recorded as [AGT-4](../workflow/agent-text.md) says.

## DOM-5. State is a union, and each state carries its data

`done` carries its result and `failed` its reason. There is no `status` next to five optional fields. Each transition checks the state it starts from and returns a `<X>TransitionRefused` error when it does not apply.

A state that follows from stored facts is derived on read, not stored: `expired` is `published` read after its `expiresAt`.

**Why**: impossible mixes do not compile.
**Check**: types and `switch-exhaustiveness-check`.

## DOM-12. A fact that happened is a date, not a boolean

`deletedAt: Date | undefined`, never `isDeleted: boolean`. Undefined means that it never happened, and a date means that it did and when. The column is a nullable timestamp. The question is a method of the aggregate: `isDeleted()`.

Use this for a single independent fact. When there are several exclusive states, use the union of DOM-5, whose states carry their dates.

**Why**: a boolean loses when it happened, and a boolean with a date next to it can contradict it.
**Check**: review.

## DOM-6. What varies is a strategy

When the same `kind` is asked about in several places, each variant becomes a class with the same interface, chosen once. Two real cases justify a strategy; one that may come does not.

When each variant also runs in its own way, definition and execution are apart:

```
use case → executor → executor of that kind → result of that kind
```

- Each kind has its own definition, with only the fields it uses. What it does not support is not an empty list.
- The general executor receives any of them, chooses the executor of its kind in one exhaustive `switch`, and is the only place that knows them all. The use case never asks for the `kind`.
- What the kinds share goes in a common base only when it is the same calculation. A new kind that works in another way implements the interface and skips the base.
- Each kind declares its own result. The common part is what every reader can use without knowing the kind.

**Why**: adding a variant means adding a class, not finding every `if`.
**Check**: `switch-exhaustiveness-check`: a new kind does not compile until it has its executor.

## DOM-7. The domain does not generate ids or read the clock

The handler calls `OrderId.generate()` and `now()` once and passes the values in. A length of time is a `Duration` value object: nobody adds milliseconds to `getTime()`.

**Why**: the same input always gives the same result.
**Check**: review.

## DOM-8. A gap is never a zero

A missing value is `undefined` (`null` in a row) or its own state, and reaches the screen that way.

**Why**: an invented zero changes a decision.
**Check**: types and review.

## DOM-9. A domain event exists only when something consumes it
