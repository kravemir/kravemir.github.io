---
name: commit-message-guidelines
description: Use when preparing a commit message for changes in this repository, including category prefixes and AI-generated commit trailers.
---

# Commit message instructions

- Use one-line Conventional Commit `type: summary` subjects with no descriptive body or extra text. Use `content:` for site-facing content and documentation, `setup:` for repository/project setup or agent configuration and guidance, `feat:` for features, and `chore:` for other maintenance; choose the type that best matches the change. For example: `content: add styled job history timeline`.
- For AI-assisted commits, add a blank line followed only by the `Co-authored-by` and `AI-Model` trailers, each on its own line. Use a human-styled capitalization of the underlying model name, not a UI label; for example, use `GPT-6-Luna` rather than `Lite` in this environment.

  ```text
  Co-authored-by: Junie <junie@jetbrains.com>
  AI-Model: GPT-6-Luna
  ```

- When substantive work is accompanied by a change to these commit-message instructions, focus the subject on the substantive work. For example, organizing the site definition or updating agent guidance is project setup (`setup:`), not site content (`content:`).