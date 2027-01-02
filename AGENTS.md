# Project agent instructions

At the start of every task in this repository, read this file in full and follow its instructions. Do this even when a task seems trivial or earlier context mentions the guidance; do not rely on memory. Before acting on a task covered by a skill below, read that skill too.

Task-specific guidance is maintained in individual skills:

- [Knowledgebase bookmarks](dev/ai/skills/knowledgebase-bookmarks/SKILL.md) — use when adding or updating knowledgebase bookmarks.
- [Commit messages](dev/ai/skills/commit-message-guidelines/SKILL.md) — use when creating commit messages.

## Site definition

- Treat [`dev/ai/site-definition.md`](dev/ai/site-definition.md) as the source of truth for durable author requirements and consequential decisions that affect this site's content, design, or maintenance.
- Before making a site-related change, read its two-digit-prefixed topic files in numeric order and apply the relevant requirements; place each durable requirement by what it governs, not merely by who stated it (for example, project-specific visual identity belongs in the project-theme topic, while card and listing rules belong in [04 — Project listings](dev/ai/site-definition/04-project-listings.md)). Update the relevant entry in place, honor explicit user corrections about placement, and do not create per-task records or duplicate authoritative requirements elsewhere.
- For every site-related task, check whether it establishes or changes a durable requirement or consequential decision; if so, update the relevant site-definition entry before finishing, even when the user has not separately requested a documentation update.

