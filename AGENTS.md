# MajoGram — instructions for coding agents

Read this file, then `docs/HANDOFF.md`, `docs/ROADMAP.md`, `docs/ENVIRONMENTS.md`, `docs/LOCALIZATION.md` and `docs/EMULATOR_TESTING.md` before changing code. They are the source of truth; do not depend on chat history.

- Project: MajoLabs/MajoGram, fork of TelegramMessenger/Telegram-Android. Preserve upstream license, copyright and attribution.
- Keep master untouched until reviewed; work on foundation/v0.1 during the foundation phase.
- Dev and production must use distinct application IDs and separate storage; do not switch a live account between networks, copy session files or reset user data.
- No credentials, keystores, user data, screenshots, raw auth logs or tokens in Git. Never print authentication secrets. Only stage explicitly reviewed paths.
- Test UI on the dedicated MajoGram_API36 emulator, with its graphical window visible. Preserve other apps and sessions. Use x86_64 for iterative dev builds; universal builds for release validation.
- Keep multilingual support; pt-BR is the first-run default, respect saved language.
- Do not implement AI ingestion of Telegram content unless permissions and current terms are verified; users should authorize their own ChatGPT accounts through supported mechanisms, not share credentials.
- After each work session update HANDOFF with actual commits, files, command outcomes, tests, remaining blockers, and next exact steps. Do not claim a test passed before it ran. If a build is ongoing, record process/log and check actual state on resumption.
- Validate git diff --check and push only to the feature branch. Never commit generated APKs or logs.
