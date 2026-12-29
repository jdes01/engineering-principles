# SOLID

What each principle means in this architecture.

## SOL-1. Single responsibility: one reason to change

One handler per use case, one repository per aggregate, one finder per view. A class whose name needs an "and" is two classes.

## SOL-2. Open to extension: a new case is a new class

What varies is a strategy ([DOM-6](../domain/modelling.md)), so a new variant does not edit the existing ones. Wait for the second real case.

## SOL-3. Substitution: every implementation keeps the promise of its port

The fake and the real adapter can replace each other without the handler noticing. An implementation that throws "not supported" breaks this.

**Check**: the shared suite of [HOW-2](../testing/how-to-test.md).

## SOL-4. Small interfaces: a port offers only what its user needs

A finder has one method. A handler that only sends an email depends on `Mailer`, not on a client with the whole provider's API.

## SOL-5. Inverted dependencies: the inside declares the port, the outside implements it

A handler receives its dependencies in the constructor, typed with the port. It never builds an adapter. See [ARC-1](../architecture/hexagonal.md) and ARC-6.

**Check**: dependency-cruiser.
