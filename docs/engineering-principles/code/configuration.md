# Configuration

## CFG-1. The code reads configuration from one module per app

**Check**: `no-process-env`, off only in that module.

## CFG-2. There are three kinds

| Kind | What it is | Deployed | Local |
|---|---|---|---|
| Config | the same in every deployment: service name, base path | the app's config file, committed | the same file |
| Env var | changes between deployments: a URL, a log level | Infisical | a literal in `docker-compose.yml`, or `.env` |
| Secret | an env var that gives access to something | Infisical | `.env`, decrypted from the repo (CFG-6) |

An env var is required and has no default in the code. A secret has a type that does not let it be printed.

The credentials of the local containers (`postgres` / `postgres`) protect nothing, so they are literals like any env var.

**Why**: a default hides a missing variable until production.

## CFG-3. Infisical is the source of every deployed variable

The entrypoint of the image runs the app under `infisical run`. The deploy platform holds only the identity that reads from Infisical, with read permission on one environment. Changing a value means a new deploy, not a commit.

**Why**: there is one place to look, to rotate and to revoke.

## CFG-6. Local secrets are in the repo, encrypted with sops and age

| File | What it is | In git |
|---|---|---|
| `.sops.env` | the local variables, with their values encrypted | yes |
| `age-key.age` | the private key, encrypted with the password | yes |
| `.sops.yaml` | the public key that sops encrypts with | yes |
| `.env` | the decrypted result, which the app reads | **no** |

`make setup` asks for the password and writes `.env`:

```sh
SOPS_AGE_KEY=$(age -d age-key.age)
export SOPS_AGE_KEY
umask 077
sops decrypt --output .env .sops.env
```

- Local never calls Infisical: a clean clone needs only `make setup` and the password.
- To change a value, run `SOPS_AGE_KEY=$(age -d age-key.age) sops .sops.env`, commit the result and run `make setup` again. `.env` is a result, so nobody edits it by hand.
- It holds only development credentials. A production one never goes in, not even encrypted.
- The password is long and generated, and is shared through a password manager. Anyone with the repo can try passwords offline for as long as they like.
- When someone who knew the password leaves, change **the credentials**, not only the password: git history keeps the old files.
- `sops` and `age` are pinned in `mise.toml`.

**Why**: starting the app needs one password instead of a hunt for keys, and a changed key reaches everyone with a `git pull`.
**Check**: `.env` is in `.gitignore`, and a secret scanner runs in the pre-commit.

## CFG-4. No secret is committed in plain text, logged or sent to a browser

Tokens, codes and cookies travel in an opaque type that does not print its value.

## CFG-5. A shared package does not read the environment

The app passes it its options.
