# Knowledgebase bookmark instructions

Use these instructions when adding or updating bookmarks in the knowledgebase.

## Before adding a bookmark

- Check the existing `data/*.yaml` entries and `content/kb/` pages to avoid duplicates and find the best-fitting collection and category.
- Write a short, factual description; do not infer features or service status from a name alone.
- If the category is genuinely unclear, or the available sources do not establish the right destination, ask the user rather than guessing.

## Choose the collection and URL

- For a GitHub project, use its official project homepage as `url` when one exists, and put the repository URL in a separate `github` field. If no homepage exists, use the repository as `url` and still include `github` so lists can show the repository link explicitly.
- Use the official product or service page as the main `url` for a service. Add `name` and a concise `description` when they make the entry clearer; follow the existing schema and YAML style in that collection.

## Make the bookmark appear in the knowledgebase

- The `thing-list` shortcode reads entries from the named data collection and filters them by exact `type`, `useCase`, and/or `tag` values. Keep those values consistent with existing entries and shortcode uses.
- Add one or more appropriate `use-cases` to software and service entries when the relevant pages use those filters. Reuse an existing use case when it fits; create a new browse section/page under `content/kb/` if the category has no suitable home.
- Use the matching collection name in the shortcode (for example, `collection=software` for `data/software.yaml`). Keep page front matter and structure consistent with neighboring knowledgebase pages.
- The shared list shortcode displays `github` as an extra `[github]` link when that field is present. Do not edit the shortcode just to add a bookmark.

## Commit messages

- Follow the concise category-prefixed style used in the commit history: use `content:` for site content or documentation, `feat:` for features, and `chore:` for maintenance. Choose the prefix that best matches the change.
- Keep the subject to one concise line, with no descriptive body or extra text. For example: `content: add styled job history timeline`.
- For AI-generated commits, add a blank line followed only by the `Co-authored-by` and `AI-Model` trailers, each on its own line. Use a human-styled capitalization of the underlying model name, not a UI label; for example, use `GPT-6-Luna` rather than `Lite` in this environment.

  ```text
  Co-authored-by: Junie <junie@jetbrains.com>
  AI-Model: GPT-6-Luna
  ```

- When substantive work is accompanied by a change to these commit-message instructions, focus the subject on the substantive work.

