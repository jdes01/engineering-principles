# Gates

## GAT-1. A check enters only after it has been seen to fail

Break the rule on purpose and watch it go red.

**Why**: a check nobody has seen fail protects nothing.

## GAT-2. Each gate has its moment

| When | What runs |
|---|---|
| pre-commit | format, with the result staged, lint, and a scan for secrets in plain text |
| commit-msg | the subject is a Conventional Commit |
| pre-push | types, unit tests, boundaries, unused code, migrations, texts and builds |
| pull request | see [CI/CD](ci-cd.md) |

lefthook runs the hooks and turbo runs the tasks, with cache and only where needed. Hooks and CI call the same `package.json` scripts.

**Why**: a fast failure is cheap. The same script everywhere means that a green local run is a green CI.

## GAT-3. An exemption list only shrinks

When a rule arrives in old code, the projects that break it go on a list in the tool's config. Each leaves when it reaches zero, and none comes back.

## GAT-4. Each question has one tool

| Question | Tool |
|---|---|
| Is it formatted? | oxfmt |
| Is it a known mistake, or against our style? | oxlint, with our own rules in a local plugin |
| Do the types hold? | `tsc` |
| May this file import that one? | dependency-cruiser |
| Does anyone use this file, export or dependency? | knip |
| Do the schema and the migrations match? | drizzle-kit |
| Is any text missing in a language? | types, or an i18n check |

Their configuration is shared in `configs/`. Formatting is never discussed in a review.

## GAT-5. The compiler is as strict as it goes

`strict`, `noUncheckedIndexedAccess`, `noImplicitOverride`, `noFallthroughCasesInSwitch`, `noUnusedLocals` and `noUnusedParameters`. Browser code compiles without Node's types, so an import of `node:*` fails in the typecheck and not in the browser.

## GAT-6. A rule is an error or it is off

A rule that will never be obeyed is turned off, with its reason. An exception names exact files in the config, not an inline directive.

**Why**: a warning nobody will fix trains people to ignore the output.
