---
name: stardust-phase
description: Use when starting or continuing any phase of the stardust birthday page (#stardust).
---

1. Read `CLAUDE.md`, `docs/stardust-birthday-prompt.md`, `docs/stardust/spec.md`, `docs/stardust/design.md`, and the matching file in `docs/stardust/prompts/`.
2. Run `bash scripts/stardust/setup.sh` if the tools are missing.
3. Do that phase only and wait for approval, unless the owner asked for the automatic run in `docs/stardust/prompts/autopilot.md`.
4. Never use a photo from `public/` for the portrait. Raw photos and recordings stay in `private/`.
5. For visual decisions, use the `frontend-design` skill if it is available. `docs/stardust/design.md` comes first.
6. Verify with the `stardust-verify` skill.
7. Commit and push as `CLAUDE.md` says.
8. Report: what works, screenshots, what is not verified, and what is needed from the owner.

If a decision changes, update the spec in the same commit, so the next phase reads the truth.
