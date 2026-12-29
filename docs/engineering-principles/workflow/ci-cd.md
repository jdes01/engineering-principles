# CI/CD

## CIC-1. Every pull request passes the fast checks

| Check | Runs on |
|---|---|
| format, lint, types, unit tests | every pull request |
| boundaries, unused code, migrations in step with the schema, texts, builds | every pull request |
| integration, component and e2e tests, and any other slow check | pull requests to the production branch |

The production branch is the one that deploys, usually `main`. In a repo where every branch goes straight to it, every pull request runs both groups.

**Why**: a fast answer keeps small pull requests moving, and nothing reaches production without the slow ones. A hook can be skipped with `--no-verify`, so CI repeats what the hooks check.

## CIC-10. Nothing is approved or merged in red

The checks are required by the branch protection, not by custom. A reviewer looks at a pull request when it is green. A flaky test is fixed or deleted, never run again until it passes.

**Check**: branch protection on the production branch.

## CIC-11. CI runs only what the change affects

turbo compares with the base of the pull request (`--affected`), which needs the full git history. A new push cancels the previous run.

## CIC-3. CI has the same tools as a laptop

One composite action installs the toolchain from the same pinned versions (mise and its lockfile) and the dependencies with `--frozen-lockfile`. The package store is cached by lockfile. Third-party actions are pinned to a commit.

## CIC-4. A merge to the production branch builds, publishes and deploys

1. Find the apps that the merge affects.
2. Build the image of each one.
3. Publish it to the registry.
4. Deploy it: migrations, start, health check.

Each app has a `deploy/` package that depends on the apps it ships, and a change deploys an app only when it reaches that package. One app that fails does not stop the others. If a build fails, the version that was running stays. The same workflow can be started by hand for one app and one environment.

## CIC-5. Two deploys of one app never overlap

They wait in line, and a running deploy is never cancelled.

**Why**: a deploy cut in half leaves an unknown state.

## CIC-6. An image says which commit it is

It is built as [Docker images](docker.md) says. It is tagged with the full commit and with the environment, and it carries the version inside. The build fails without them, and a deploy with uncommitted changes is refused.

**Why**: going back is deploying an older tag, and an error in production points to its code.

## CIC-8. Migrations run before the new version starts

If they fail, it does not start. Only expand migrations run here: see [MIG-2](../data/migrations.md). The services that depend on it wait for its health check.

## CIC-9. No secret is in the image or in the workflow

CI has only the credentials it needs to publish and deploy. The app gets its own at startup, as [CFG-3](../code/configuration.md) says.
