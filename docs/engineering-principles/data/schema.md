# Schema

## SCH-1. Tables are declared once

They live in the `persistence/` of the context that owns them. Every repository and finder imports them from there.

**Why**: a change in the schema breaks its users at compile time.

## SCH-2. Names are `snake_case` and singular

Every table has `created_at` and `updated_at`.

## SCH-3. Every row with tenant data has the tenant's id

The column is `NOT NULL`, also in a table that hangs from another that already has it.

**Why**: isolation between tenants is a filter by column, not a join.

## SCH-4. A foreign key joins tables of one module

Across modules, store the id. Across contexts, see [CTX-2](../architecture/bounded-contexts.md).
