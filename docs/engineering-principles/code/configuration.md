# Configuration

## CFG-1. The code reads configuration from one module per app

**Check**: `no-process-env`, off only in that module.

## CFG-2. There are three kinds

| Kind | What it is | Where it lives |
|---|---|---|
| Config | the same in every deployment: service name, base path | committed in `settings.ts` |
| Env var | changes between deployments | the environment. Required, with no default in the code |
| Secret | a sensitive env var | the secrets manager. Its type does not let it be printed |

**Why**: a default hides a missing variable until production.

## CFG-3. Local values are literals in `docker-compose.yml`

There are no `.env` files. Deployed values come from the secrets manager at runtime, and the deploy files hold only names.

## CFG-4. No secret is committed, logged or sent to a browser

Tokens, codes and cookies travel in an opaque type that does not print its value.

## CFG-5. A shared package does not read the environment

The app passes it its options.
