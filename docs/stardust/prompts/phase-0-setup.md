# Phase 0: Set up

## Paste this
> Do Phase 0 of the stardust page. Follow `docs/stardust/prompts/phase-0-setup.md`.

## Read first
`CLAUDE.md`, `docs/stardust-birthday-prompt.md`, `docs/stardust/spec.md`.

## Goal
A fresh machine can build the site and run every tool.

## Steps
1. Run `bash scripts/stardust/setup.sh`. It installs packages, two system libraries, the Python tools and two checksummed MediaPipe models.
2. Run `npm run lint` and `npm run build`. Note the main bundle size, to compare later.
3. Run the site, and open it once at phone size and once at laptop size.
4. Ask me whether her phone is Android or iPhone, and whether the repository is now private.

## Needs from me
The two answers in step 4.

## Done when
Setup, lint and build pass with no errors, and both answers are recorded in the plan.
