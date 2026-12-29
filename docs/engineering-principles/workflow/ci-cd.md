# CI/CD

## CIC-1. A pull request checks only what it affects

turbo compares with the base of the pull request (`--affected`), which needs the full git history. It runs lint, format check, types and unit tests, plus boundaries, unused code, migrations and integration tests. A new push cancels the previous run.

**Why**: a hook can be skipped with `--no-verify`, so what must hold is checked here too.

## CIC-2. A pull request builds the production image

It builds the image of each affected app and does not publish it.

**Why**: a broken Dockerfile shows before the merge, not in the deploy.

## CIC-3. CI has the same tools as a laptop

One composite action installs the toolchain from the same pinned versions (mise and its lockfile) and the dependencies with `--frozen-lockfile`. The package store is cached by lockfile. Third-party actions are pinned to a commit.

## CIC-4. A merge to `main` deploys what it changed

Each app has a `deploy/` package that depends on the apps it ships. A change deploys an app only when it reaches that package, and one app that fails does not stop the others. The same workflow can be started by hand for one app and one environment.

## CIC-5. Two deploys of one app never overlap

They wait in line, and a running deploy is never cancelled.

**Why**: a deploy cut in half leaves an unknown state.

## CIC-6. An image says which commit it is

It is tagged with the full commit and with the environment, and it carries the version inside. The build fails without them, and a deploy with uncommitted changes is refused.

**Why**: going back is deploying an older tag, and an error in production points to its code.

## CIC-7. The production image has only what it runs

The Dockerfile has stages. The final one has production dependencies, a user that is not root, and a health check. The base image has a fixed version. Dependencies are installed before the code is copied, and the layer cache lives in the registry.

## CIC-8. Migrations run before the new version starts

If they fail, it does not start. Only expand migrations run here: see [MIG-2](../data/migrations.md). The services that depend on it wait for its health check.

## CIC-9. No secret is in the image or in the workflow

CI has only the credentials it needs to publish and deploy. The app gets its own at startup, as [CFG-3](../code/configuration.md) says.
