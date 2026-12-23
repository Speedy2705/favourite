# Run all phases automatically

Paste this into a new chat with the repository selected. Attach her photo if you have it.

```text
Work in my repo Speedy2705/favourite. Read CLAUDE.md first and follow it, including committing and pushing straight to main.

Build the stardust birthday page from my plan. This message is my go-ahead to write code. Run Phases 0 to 6 one after another without waiting for my approval. Do not start Phase 7.

First read docs/stardust-birthday-prompt.md, docs/stardust/spec.md, docs/stardust/design.md and docs/stardust/copy.md, then each phase file in docs/stardust/prompts/ as you reach it. Run bash scripts/stardust/setup.sh. If docs/stardust/STATUS.md exists, continue from where it says.

For every phase:
1. Build it, then check it with the stardust-verify skill. Look at your own screenshots.
2. Commit and push.
3. Update docs/stardust/STATUS.md: what is done, what is not verified, what you assumed, what you need from me.
4. Send me a few screenshots and three or four lines, then start the next phase.

Where the plan says to ask or wait, do this instead:
- Photo: if I attached one, keep it in private/, never commit it or its output, and use it for the likeness. If not, use the drawn face and mark likeness as unproven. Never use a photo from public/.
- Phrases: check what you can from real sources. Draft phrases may appear while building, behind an allowDrafts setting that STATUS.md reminds me to turn off before her birthday.
- Missing words, face notes, handwriting or voice note: hide that feature or use the draft in copy.md. Never invent a personal memory.
- Voice note: build it, hidden until I add one. Write-back form: leave it off behind a setting.
- Countdown: build it small, behind a setting. Bhojpuri first, Hindi if it is not verified.
- Phase 5 features: keep each one that passes its checks, with a setting to turn it off.

Stop and ask me only if something cannot be undone, if the likeness with her real photo clearly fails, or if a check still fails after honest attempts. Never weaken a check to pass it. At the end, give me one list of everything only I can do, including what to test on my laptop.
```
