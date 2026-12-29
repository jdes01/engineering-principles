# Calculation engine

The one place whose code does not follow the blocks of [ARC-3](hexagonal.md). An app without heavy maths has none.

## ENG-1. Only maths that knows nothing of the business goes in

**Why it is allowed**: a simulation repeats a calculation thousands of times. One value object per matrix cell would make it slow and protect nothing.

## ENG-2. It is pure functions over numbers and vectors

It lives in its own package. The same input gives the same output: no classes, no database, no clock, and no randomness that does not come from a seed.

## ENG-3. Only the domain calls it

The domain validates before the call and turns the answer into value objects.

**Check**: dependency-cruiser.

## ENG-4. A calculation that cannot be done returns a code with its data

It follows [TYP-1](../code/types-and-errors.md) to TYP-4 like the rest of the code.

## ENG-5. A change never moves a figure silently

Recalculate the stored cases before and after the change and compare every figure. A difference above the tolerance (1e-9 by default) is explained in the commit.

**Why**: people have made decisions with those numbers.
**Check**: a script that compares both runs.

## ENG-6. Another exception needs all three conditions

It is technical and not business, it has a single entry point, and the blocks make it measurably worse.
