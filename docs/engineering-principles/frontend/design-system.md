# Design system

## DES-1. Tokens are defined once, in two tiers

- **Primitive**, named by value: `--water-600`.
- **Semantic**, named by role: `primary`, `surface`.

Add a component tier only when a component must diverge.

## DES-2. A screen uses only semantic tokens

No colour, size, spacing, radius or duration is hardcoded. A missing role is a new semantic token.

**Check**: a lint rule against raw values where the styling tool allows it.

## DES-3. Interactive primitives come from an accessible base

Menus, dialogs, popovers and switches bring focus trap, Escape, arrow keys and focus return from a headless library (React Aria Components by default). Every interactive element shows its focus.

## DES-4. A screen pattern becomes shared with its second app

Primitives start shared.

## DES-5. `DESIGN.md` is the brief

It holds the intent, the token rules and what is pending. Read it before UI work and keep it current.

## DES-6. Fonts are self-hosted

They use `font-display: swap`, with space reserved as in [FRO-3](screens.md).
