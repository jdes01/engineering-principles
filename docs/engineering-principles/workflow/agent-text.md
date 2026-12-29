# Agent-facing text

Every line an agent reads (`CLAUDE.md`, docs, skills) costs context and can make its work worse.

## AGT-1. Classify each claim before you write it

- It restates code or types: delete it.
- A tool can enforce it: make it a type, a lint rule or a test, and delete the prose.
- It needs judgement: keep it, in as few words as possible.

A failure that keeps coming back becomes a check, not another paragraph.

## AGT-2. Load only what the folder needs

The root `CLAUDE.md` is short. The one in each folder loads the docs that apply there, and an index says when to open the rest.

## AGT-3. A doc proves that it earns its place

When in doubt, run the same real task with and without the text, several times and blind, with the pruning rule written down first. Delete what does not improve the result.

## AGT-4. Record only a decision that surprises

A choice that a reader of the code would undo gets an ADR in `docs/adr/`: one file, one or two paragraphs, with the reason and what was rejected. The rest goes in the commit.

## AGT-5. Research is kept

It goes in `docs/research/YYYY-MM-DD-topic.md` with its sources, and in that folder's index. Look there before you research something again.
