# Stardust technical spec

The decisions every phase shares. [The plan](../stardust-birthday-prompt.md) says what and why; this says exactly how. Numbers marked *tune* are starting points to adjust on a real screen.

## 1. Routing and switches

- `App.tsx` checks `#stardust` before `#thank-you` and lazy-loads `StardustPage`. No header, mascot, cursor trail or loading screen from the main page.
- Hero button: "See yourself in stardust", stored as `content.hero.stardustCta`.
- Back (button or Escape with nothing open) goes to `#beginning`.
- Switches go before the hash, for example `/?preview#stardust`.

| Switch | Effect |
|---|---|
| `preview` | Skips the countdown |
| `scene=<name>` | Starts at that scene |
| `fresh` | Forgets saved progress, so it plays as a first visit |
| `quality=low` or `normal` | Forces a particle tier |
| `still` | Forces the still version |
| `motion=full` | Plays the full version even if the device asks for reduced motion |

## 2. Scenes

One state machine. Names: `countdown`, `cities`, `words`, `wish`, `reveal`, `play`, `sky`, `lookup`.

| Scene | Moves on when | Time budget |
|---|---|---|
| countdown | the target time passes | |
| cities | she clicks the star | 25 s |
| words | she pulls the ribbon | 25 s |
| wish | all candles are out | 20 s |
| reveal | the face has formed and the line has been read | 15 s |
| play | she clicks "one more thing", offered after 40 s | open |
| sky | she clicks "look up" | open |
| lookup | | end |

- "Skip" goes to the next scene. Holding it goes to `play`.
- A hidden tab pauses all timers and sound.
- `localStorage` key `stardust.v1` holds `seenPortrait` and `muted`. Every read and write is wrapped in `try`.
- Every scene must be enterable directly, building its own starting shape.

## 3. Layout and look

- Design for a laptop: 1440 × 900 first, then 1280 × 720 and 1920 × 1080. A narrow window must not break. Never scroll.
- The portrait uses up to 90% of the height. When words appear beside it, it shifts left and the words take a column on the right.
- One line of text at a time, announced through an `aria-live` region.

Fonts, type scale, colours, formatting and per-scene layout are in [design.md](design.md).

## 4. Data

### 4.1 `src/stardust/content.ts`

Everything personal or written, so the owner edits one file: `name` ("Manduuu"), `from` ("Brhama"), `cities`, `birthday` (`2005-04-23`), `countdownTarget` (`2027-04-23T00:00:00+05:30`), `yearsKnown`, `heartBpm`, `ribbonColour`, `copy` (see [copy.md](copy.md)), `faceNotes` (`eyes`, `smile`, `glasses`, `hair`), `secrets`, `voiceNote`.

A missing optional value hides its feature. It never shows a placeholder.

### 4.2 `src/stardust/data/phrases.json`

```json
{ "id": "hi", "language": "Hindi", "text": "मैं तुमसे प्यार करता हूँ", "roman": "main tumse pyaar karta hoon",
  "where": "India", "lang": "hi", "font": "noto-sans-devanagari", "dir": "ltr",
  "status": "verified", "sources": ["…", "…"], "checkedBy": "…" }
```

Only `verified` entries ship. While building, `content.allowDrafts` may show the others. It must be `false` for the birthday.

### 4.3 Portrait assets in `public/stardust/portrait/`

| File | Content |
|---|---|
| `color.webp` | 1024 × 1280 crop |
| `depth.webp` | Grey, white is near |
| `mask.png` | R subject, G importance, B region (0 none, 1 eyes, 2 mouth, 3 glasses, 4 hair, 5 face). Lossless, because lossy compression mixes channels |
| `meta.json` | Size, eye and mouth positions, region boxes |
| `poster.webp` | The still word portrait |

The raw photo stays in `private/`. Git ignores both it and this folder of assets. If the folder is empty, the page uses the committed placeholder assets in `public/stardust/placeholder/`.

### 4.4 Shapes

A shape is `positions` (x, y, z per particle), `scales` and flat colours. Particle *i* is the same phrase in every shape. **Her star is not one of them:** it is a separate mesh drawn last, so it is never hidden behind phrases.

The shader holds `aFrom` and `aTo` with a per-particle delay and one `uProgress`. When a morph ends, `aTo` is copied into `aFrom`. `uPhotoMix` fades from flat colour to photo colour during the reveal.

## 5. Rendering

- Plain Three.js, no React wrapper. All phrases are one instanced quad mesh and one draw call, with depth writing off and instances sorted once from far to near. The underlay, day-stars, flames and her star are separate small meshes.
- Cap the device pixel ratio at 2.

### 5.1 Phrase atlas

- Drawn at run time on a 2048 × 2048 canvas, after `document.fonts.load()` for every face.
- White text at 48 px, SemiBold (400 where a font has no 600), several phrases per row.
- Size each cell from `actualBoundingBox` values, because Urdu and Tibetan are very tall. Pad 4 px. Use mipmaps.
- Set `direction = 'rtl'` for Arabic-script and Hebrew phrases.

### 5.2 Filling the face

- Lay phrases in **jittered rows**, like typeset text, across the subject mask. Random scatter leaves holes.
- Row height follows importance: about 7 px at eyes and mouth, 11 px on skin, 16 px on hair and clothes (*tune*).
- Two or three offset layers. A faint photo underlay at 15 to 25% fades in after assembly (*tune*).
- Background gets a sparse scatter of stars, not a filled rectangle.

| Tier | Particles (*tune in Phase 1*) |
|---|---|
| normal | 4,000 to 8,000 |
| low | 2,000 to 3,000 |

Far more than this overlaps into a solid photo and the words disappear.

- If the average frame time stays above 22 ms for 2 s, drop background particles first, then pixel ratio.

## 6. Input

| Gesture | Result |
|---|---|
| Pointer moving | Scatter. A trail of 8 points, each fading over about 0.9 s |
| Pointer slower than 40 px/s for 250 ms, or a click | Nearest phrase lifts and grows, with a card |
| Click on a face region | Its note |
| Mouse button or space held 600 ms | Heart, beating at `heartBpm` |
| F and J held together | "Hold it together" |
| Pointer position | Tilt, at most 8° each way |

Picking uses a grid over home positions on the CPU. Face notes take priority on a click, and phrases are read by resting.

## 7. Candles

- Ask for the mic only when the wish scene starts, after saying why. `echoCancellation`, `noiseSuppression` and `autoGainControl` all off.
- Measure the room for 1 s. A blow is low-band (20 to 400 Hz) energy above a multiple of that level for 300 ms, and noise-like rather than tonal, so talking does not count (*tune on a real device*).
- Flames bend with the live level. Candles go out in a wave as strength builds.
- Stop all mic tracks as soon as the candles are out. Nothing is recorded or sent.
- The click option is always visible.

## 8. Sound

One `AudioContext`, started by her first click. Chimes and the music box are synthesised. Notes use a pentatonic scale. The voice note is an `.m4a` file. Mute is always on screen.

## 9. Handwriting

- A capture screen at `#stardust-write`, present only in development builds.
- Works with touch or pen, so it can be opened on a phone over the local network (`npm run dev -- --host`, trusted Wi-Fi only).
- Records each stroke as points `[x, y, time, pressure]` from pointer events, and downloads JSON into `src/stardust/data/writing/`.
- Playback keeps the writing speed, shortening pauses longer than 400 ms.

## 10. Behaviour that is easy to miss

- Dispose geometry, textures, renderer, audio and mic on leaving. React StrictMode mounts twice in development.
- A lost WebGL context switches to the still version.
- Keep the screen awake with the Wake Lock API during the story, where supported.
- `#stardust` makes no network request except the love note. The main stylesheet still asks Google Fonts, so test with the network off that the page works anyway.
- The love note: move the send request from `LoveNote.tsx` into a small shared function, and check the main page form still works. Stardust shows its own thank-you and does not jump to `#thank-you`.
- Days of us: count the same way as `DaysCounter`.
- Include the font licence (OFL) beside the fonts.
