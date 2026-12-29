# Engineering principles

The rules I build my apps with: TypeScript monorepos with a hexagonal, DDD backend and a React frontend. They are written to be copied into an app and read by people and coding agents.

Start at the [index](docs/engineering-principles/index.md).

## Copy them into an app

1. From the root of the app, copy the folder:

   ```sh
   npx degit jdes01/engineering-principles/docs/engineering-principles docs/engineering-principles
   ```

2. Load the index from the app's `CLAUDE.md` or `AGENTS.md`:

   ```md
   @docs/engineering-principles/index.md
   ```

3. In that same file, write what is specific to the app: its language for docs, its exceptions (`DOM-6 does not apply because…`) and its known debt.

Keep the copied folder unedited. To update it, run the command again with `--force`. A rule that should change for every app changes here.

## Contribute a rule

[How to change a rule](docs/engineering-principles/index.md#how-to-change-a-rule) has the conditions. Then run `./check.sh`: it fails on a broken link, a file missing from its index, or a repeated rule id.
