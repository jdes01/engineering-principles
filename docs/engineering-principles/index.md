# Engineering principles

Find the area, open its index, and read the files that match the change before writing code. Cite a rule by its id (`DOM-3`) in the commit or review that applies it.

| Area | Read it when you… |
|---|---|
| [Architecture](architecture/index.md) | decide where code lives, add a module, a context, an endpoint or a package |
| [Domain and use cases](domain/index.md) | model a business rule, write a command or a query, or add background work |
| [Data](data/index.md) | change a table or write a migration |
| [Code](code/index.md) | write any TypeScript, split a class, handle a failure, or read configuration |
| [Testing](testing/index.md) | write or change a test |
| [Frontend](frontend/index.md) | build or change a screen, its state, its layout or its texts |
| [Workflow](workflow/index.md) | add a dependency, a lint rule or a doc, record a decision, or touch CI, a Dockerfile or a deploy |

## Ask the user first

An agent stops and asks before it does any of these. It explains the real case it has in mind, and the user decides.

- Put several entities in one aggregate, or protect against a race: [DOM-10](domain/modelling.md).
- Store reads apart from writes: [APP-9](domain/use-cases.md).
- Add a library, or write by hand what one solves: [DEP-2](workflow/dependencies.md).

## How to read a rule

- **Why**: the problem the rule prevents. When that problem is gone, delete the rule.
- **Check**: what watches it. A named tool must be set up in the app. "Review" means only a person can see it.

The app's own `CLAUDE.md` or `AGENTS.md` wins over these files. It holds the exceptions and the known debt; existing code that breaks a rule is debt, not an example to copy.

## How to change a rule

- A new rule comes with its why and its check. If a tool can watch it, a tool does.
- An id is never reused. A removed rule leaves a gap in the numbers.
- Names of products, customers and people stay in the app. A rule here must hold in any app.
