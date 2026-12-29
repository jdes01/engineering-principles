# Bounded contexts

## CTX-1. A context has three folders

- `api/`: what it exposes, with one folder per consumer.
- `modules/`: its modules.
- `persistence/`: its schema and its migrations.

An app with a single context keeps the same split.

## CTX-2. A context owns its data

Each context has its own Postgres schema, and only that context reads and writes it. No foreign key and no join crosses contexts.

**Why**: a join across contexts couples two models that must be able to change apart.
**Check**: dependency-cruiser stops the import of another context's schema.

## CTX-3. Contexts talk through an in-process API

The caller imports `contexts/<callee>/api/<caller>/`: a module that exports a service, with its request and response types. The backend never calls itself over HTTP.

**Check**: dependency-cruiser.

## CTX-4. The caller hides the other context behind a port

The port is an abstract class in the caller's `domain/`, named in the caller's words (`MemberAccounts`). Its adapter in `infrastructure/<other-context>/` calls the other context's API.

**Why**: the handler can be read and tested without knowing that the other context exists.

## CTX-5. An API exposes shapes, never the model

Requests, responses and the service leave the context. Entities, repositories and handlers do not: map them to a response type first.
