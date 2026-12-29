# Configuration

## CFG-1. The code reads configuration from one module per app

**Check**: `no-process-env`, off only in that module.

## CFG-2. There are three kinds

| Kind | What it is | Deployed | Local |
|---|---|---|---|
| Config | the same in every deployment: service name, base path | the app's config file, committed | the same file |
| Env var | changes between deployments: a URL, a log level | Infisical | a literal in `docker-compose.yml`, or `.env` if it changes from one machine to another |
| Secret | an env var that gives access to something | Infisical | Infisical, in its development environment |

An env var is required and has no default in the code. A secret has a type that does not let it be printed.

The credentials of the local containers (`postgres` / `postgres`) protect nothing, so they are literals like any env var.

**Why**: a default hides a missing variable until production.

## CFG-3. Infisical is the source of every deployed variable

The entrypoint of the image runs the app under `infisical run`. The deploy platform holds only the identity that reads from Infisical, with read permission on one environment. Changing a value means a new deploy, not a commit.

**Why**: there is one place to look, to rotate and to revoke.

## CFG-6. `.env` is personal

It is ignored by git and holds no secret. `.env.example` is committed and lists every name it may have. The app starts with `docker compose up` on a clean clone, without filling in anything unless it needs a real external service.

**Why**: secrets in loose files get copied between machines and nobody can revoke them.

## CFG-4. No secret is committed, logged or sent to a browser

Tokens, codes and cookies travel in an opaque type that does not print its value.

## CFG-5. A shared package does not read the environment

The app passes it its options.
