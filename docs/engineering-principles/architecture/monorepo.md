# Monorepo

## MON-1. The layout is fixed

- `apps/`: what gets deployed.
- `packages/`: code that two or more apps share, and the contracts.
- `configs/`: shared tool configuration.
- `docs/`: documentation.

## MON-2. Apps never import apps

They share code through `packages/`.

**Check**: dependency-cruiser.

## MON-3. Code moves to `packages/` with its second consumer

With a single consumer, it lives in that consumer. Contracts are the exception: they start as packages.

**Why**: a package made too early is an abstraction designed from one case.

## MON-4. Each dependency has one version

It is declared in the pnpm catalog and referenced with `catalog:`. The toolchain (Node, pnpm) is pinned with mise.

## MON-5. Commands have the same name in every package

`build`, `typecheck`, `lint`, `format`, `format:check`, `test:unit` and `dev` are `package.json` scripts, and turbo runs them. Write a shell script only for logic that does not fit in one line.

## MON-6. The default stack

A new app starts with this. A different choice is recorded as a [decision](../workflow/agent-text.md).

| Part | Choice |
|---|---|
| Workspace | pnpm, Turborepo, mise, docker compose for local services |
| Backend | NestJS, Drizzle, Postgres, zod, better-result |
| Frontend | Vite, React, TanStack Router and Query. Astro for a static site |
| Tests | vitest, testcontainers |
| Gates | oxlint, oxfmt, dependency-cruiser |
