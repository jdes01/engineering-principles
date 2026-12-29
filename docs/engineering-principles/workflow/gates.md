# Gates

## GAT-1. A check enters only after it has been seen to fail

Break the rule on purpose and watch it go red.

**Why**: a check nobody has seen fail protects nothing.

## GAT-2. Each gate has its moment

The pre-commit formats and lints. The pre-push runs types and unit tests. CI runs them for everything the change affects, plus integration.

## GAT-3. An exemption list only shrinks

When a rule arrives in old code, the projects that break it go on a list in the tool's config. Each leaves when it reaches zero, and none comes back.
