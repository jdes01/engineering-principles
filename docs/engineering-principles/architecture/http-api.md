# HTTP API

HTTP is for consumers outside the backend process.

## API-1. The operation is the unit of the contract

An operation is one object in the contracts package: method, path, request schema, response schema, permission and declared errors. The backend, the frontend and any other client import that object. Nobody writes a URL or a request shape by hand.

There is one contracts package for each provider and consumer pair, `packages/<provider>-<consumer>-contracts`.

**Why**: a route or a field cannot change on one side without breaking the other at compile time, and only the two affected apps redeploy.
**Check**: types.

## API-2. The contract describes only the wire

It holds shapes, paths and error codes, and imports only the schema library. Business rules live in value objects.

**Check**: dependency-cruiser.

## API-3. Controllers live in `api/`, grouped by consumer

```
api/<consumer>/<section>/<operation>/
  <operation>.controller.ts   # builds the command or query and calls one handler
  <operation>.request.ts      # parses the input with the contract
  <operation>.response.ts     # maps the result and every error to the wire
```

A second client over the same handlers is a second consumer, not a flag in the first. The scheduler is one of them: [PRO-9](../domain/processes.md).

## API-4. Every handler error is mapped explicitly

The mapping is an exhaustive match: a new error breaks the build there. Not found is 404, a conflict with the current state is 409, an invalid value is 422. The body carries `{ code, ...data }`, as in [TYP-4](../code/types-and-errors.md).

**Check**: types.

## API-5. Every route declares who may call it

The operation declares a permission, or says that it is public. One global guard reads that declaration and identifies the caller. A route without it stops the app from starting.

The actor comes from the session or the token, never from the request body.

**Why**: a forgotten check must fail at startup, not in production.
**Check**: a test that walks all operations without credentials and expects 401.

## API-6. Another tenant's resource does not exist

It answers 404, the same as a missing one. Every read that is not scoped by its parent filters by tenant.

**Why**: a 403 confirms that the resource exists.

## API-7. Every endpoint answers JSON

An operation with nothing to return answers `{}`.
