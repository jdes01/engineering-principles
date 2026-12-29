# Style

## STY-1. Guard clauses: the failure goes first

Guard clauses handle the edge case and return. The happy path stays unindented at the end, with no `else` after a `return`.

**Check**: `no-else-return`.

## STY-2. Nest little

No nested ternaries, and three levels of blocks at most. Each function stays at one level of abstraction.

**Check**: `no-nested-ternary` and `max-depth`.

## STY-3. No comments

Names, types and tests carry the meaning. A comment you feel like writing is one of these:

| It is | Do this |
|---|---|
| a repetition of the code | delete it |
| about code that is gone, or commented-out code | delete it; git keeps history |
| an excuse for a hack | fix the hack, or open an issue |
| a surprising decision | record it as [AGT-4](../workflow/agent-text.md) says |
| a local why | say it with a better name or a test |

Compiler and linter directives are allowed.

**Check**: a `no-comments` lint rule.
