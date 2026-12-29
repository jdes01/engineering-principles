# Naming

## NAM-1. Names come from the glossary

Each project keeps a `GLOSSARY.md` with its domain language. Code, docs, routes, tables and conversation use its terms.

## NAM-2. The file name ends in its role

`<name>.<role>.ts`, in `kebab-case`, with one main export. The class mirrors the file: `create-order.command-handler.ts` exports `CreateOrderCommandHandler`. An implementation puts its technology first: `drizzle-order.repository.ts`.

The roles are the suffixes of [ARC-3](hexagonal.md), plus `.module`, `.controller`, `.request`, `.response`, `.schema`, `.mapper`, `.worker`, `.schedule`, `.fakes`, `.test`, `.integration.test` and `.http.test`.

## NAM-3. Every module has the same folders

```
modules/<module>/
  <module>.module.ts
  domain/          aggregates/ value-objects/ services/ errors/ repositories/
  application/     commands/ command-handlers/ queries/ query-handlers/
                   finders/ read-models/ unit-of-work/ gateways/
  infrastructure/  finders/ gateways/ persistence/{mappers,repositories,unit-of-work}/
  tests/           fakes, and tests that cross layers
```

Create a folder with its first file.

## NAM-4. Every frontend has the same folders

```
src/
  routes/               route definitions only
  features/<feature>/   components, hooks and state of one feature
  components/           shared UI, with primitives in components/ui
  lib/                  API client, config, i18n, utilities
```

A component file is `kebab-case.tsx` and exports one component. A hook is `use-<name>.ts`.

## NAM-5. A verb means one thing

`get*` reads, `set*` assigns, `update*` changes a part, `new*` builds.
