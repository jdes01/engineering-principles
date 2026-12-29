# Migrations

## MIG-1. They are generated from the schema

A schema change and its migration go in the same commit.

**Check**: CI fails when the schema and the migrations differ.

## MIG-2. Expand and contract are separate migrations

- **Expand** is additive and compatible: a table, a nullable column, an index. It runs before the new version starts.
- **Contract** drops or tightens: a column removed, a `NOT NULL`. It runs in a later deploy, when no running version needs the old shape.

A rename is an expand (add and copy) and then a contract (drop).

**Why**: during a deploy, two versions of the code use the same database.

## MIG-3. Every `up` has a `down`

## MIG-4. Before production there is nothing to keep compatible

Until the app has real data, change tables, contracts and stored formats freely, and regenerate a single initial migration. Say so before a change that empties a local database. The app's `CLAUDE.md` states whether it is in production.
