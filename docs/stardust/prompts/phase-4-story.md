# Phase 4: The story

## Paste this
> Do Phase 4 of the stardust page. Follow `docs/stardust/prompts/phase-4-story.md`. Show me each scene as you finish it.

## Read first
Spec sections 2, 6, 7, 8 and 9, all of `docs/stardust/design.md`, plan section 1 and 2.3, and `docs/stardust/copy.md`.

## Goal
The full journey, start to finish.

## Steps, in this order
1. Scene state machine, skip, replay, saved progress. Put all words in `content.ts`.
2. Handwriting capture and playback. Ask me to write my lines as soon as it works.
3. Her star, its own mesh drawn on top, with a path through every shape.
4. `cities`: one star over Gorakhpur and its line, then Prayagraj, the meeting point, the plane, the postmark. Draw the map points from real coordinates, with no map behind them.
5. `words`: first phrase alone for 3 s (Bhojpuri if verified, otherwise Hindi), then an accelerating rain, then the gift box with its tag and ribbon pull.
6. `wish`: burst into a cake with 22 candles, "close your eyes", blow detection, tap fallback.
7. `reveal`: sparks, one second of darkness and silence, the face, the handwritten line.
8. `sky`: pull back, one star for every day, the empty sky beyond, voice note, love note, then `lookup`.
9. `countdown`: the sleeping star, and the `preview` switch.

## Shapes
Box, cake and heart are drawn by original code as point outlines with fills. Each must be recognisable with 1,500 particles on a phone. Flames are a separate small effect, not phrases.

## Check
- Play through with a fake microphone (Chromium's `--use-file-for-fake-audio-capture`), with the mic refused, and with reduced motion.
- Set the clock a minute before and after midnight India time, and in another timezone.
- Scenes 1 to 4 finish within 90 s.
- The main page's love-note form still works after the shared-send change.

## Needs from me
Copy edits, handwriting, voice note, years known, ribbon colour.

## Done when
It plays through on a real phone with and without the mic.
