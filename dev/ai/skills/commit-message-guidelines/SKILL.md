---
name: commit-message-guidelines
description: Use when preparing a commit message for changes in this repository, including category prefixes and AI-generated commit trailers.
---

# Commit message instructions

- Follow the concise category-prefixed style used in the commit history: use `content:` for site content or documentation, `feat:` for features, and `chore:` for maintenance. Choose the prefix that best matches the change.
- Keep the subject to one concise line, with no descriptive body or extra text. For example: `content: add styled job history timeline`.
- For AI-generated commits, add a blank line followed only by the `Co-authored-by` and `AI-Model` trailers, each on its own line. Use a human-styled capitalization of the underlying model name, not a UI label; for example, use `GPT-6-Luna` rather than `Lite` in this environment.

  ```text
  Co-authored-by: Junie <junie@jetbrains.com>
  AI-Model: GPT-6-Luna
  ```

- When substantive work is accompanied by a change to these commit-message instructions, focus the subject on the substantive work.