---
name: commit-message-guidelines
description: Use when preparing a commit message for changes in this repository, including category prefixes and AI-generated commit trailers.
---

# Commit message instructions

- Use one-line Conventional Commit `type: summary` subjects with no descriptive body or extra text. Use `content:` for site-facing content, project listings/details, and identity assets such as logos and favicons; use `setup:` for repository/project setup or agent configuration and guidance, `feat:` for new or changed user-facing functionality, and `chore:` for other maintenance. Choose the type that best describes the primary deliverable, not simply the implementation artifact. For example, adding a project listing and its favicon is `content: add kravemir.org project and favicon`, not `feat:`; adding a styled job history timeline is `content: add styled job history timeline`.
- Make the summary describe the actual character of the change, not only the symptom it fixes or a generic outcome. For mismatch/alignment fixes, name what is being aligned and the relevant dimensions; for example, `fix: align CI/CD Hugo version and build process` is more informative than `fix: resolve GitHub Pages build failure`.
- For AI-assisted commits, add a blank line followed only by the `Co-authored-by` and `AI-Model` trailers, each on its own line. Use a human-styled capitalization of the underlying model name, not a UI label; for example, use `GPT-6-Luna` rather than `Lite` in this environment.

  ```text
  Co-authored-by: Junie <junie@jetbrains.com>
  AI-Model: GPT-6-Luna
  ```

- When substantive work is accompanied by a change to these commit-message instructions, focus the subject on the substantive work. For example, organizing the site definition or updating agent guidance is project setup (`setup:`), not site content (`content:`).