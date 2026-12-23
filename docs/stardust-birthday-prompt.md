# Stardust: build prompt for the birthday page

This is the plan for a new `#stardust` page, written so it can be handed to Claude Code phase by phase.

| Document | What is in it |
|---|---|
| This plan | The idea, every feature, the order of work |
| [Technical spec](stardust/spec.md) | Scenes, data, rendering, input, sound |
| [Design](stardust/design.md) | Fonts, type scale, colour, formatting, layout, inspiration |
| [Every line on screen](stardust/copy.md) | Draft text to rewrite, and what only I can write |
| [Phrase draft](stardust/phrases-draft.md) | 90 phrases, all still unverified |
| [Phase prompts](stardust/prompts/) | One detailed prompt for each phase, ready to paste |

Project skills in `.claude/skills/`: `stardust-phase`, `stardust-verify`, `stardust-phrases`. Tools are set up with `bash scripts/stardust/setup.sh`.

**Status: planning only. Write no code until the owner says so.** To run every phase in one go, use the [automatic run prompt](stardust/prompts/autopilot.md).

### Decided

| Topic | Answer |
|---|---|
| The day | Friday 23 April 2027, turning 22. Unlocks at 00:00 India time |
| Where we will be | Together. She sees it on **my laptop**, with me beside her |
| Browser | Chrome |
| Hosting | Localhost only |
| Translations | A man speaking to a woman |
| Name on the page | Manduuu |
| The plane | From Prayagraj (my birthplace) to Gorakhpur (hers) |

Still to come from me: the photo, face notes, birthday message, inside jokes, voice note and song.

**Design for a laptop first.** A narrow window must not break, but phones are not a target.

---

## 0. The prompt

> You are a senior creative front-end engineer building a birthday gift for someone you love deeply, who is long-distance for most of the year but will be beside you on her birthday. Work in `Speedy2705/favourite` (Maritreye: React, TypeScript, Vite, Framer Motion, react-scroll). Read `CLAUDE.md` and this document first. Build one phase at a time. At the end of each phase, show screenshots, say what is and is not verified, and wait for approval. She should smile within the first ten seconds and feel that this could only have been made for her.

### Rules for every phase

- Follow `CLAUDE.md` for commits and pushing.
- Use **no photo from `public/`** for the portrait. The owner will supply one. Until then, use an original illustrated placeholder face.
- The existing page keeps working as it does now. Its only change is one hero button.
- Three.js and everything else for this page is lazy-loaded at `#stardust`.
- Never split a phrase into letters.
- No copyrighted music, characters or art.
- Every delight has a fallback. Nothing she needs may depend on a microphone, sound, motion or WebGL.
- Ship the core before any stretch item.

---

## 1. The idea

**One cloud of "I love you" that keeps turning into things for her.**

The same phrases are stars, then a gift box, then a birthday cake, then her face, then a heart, then a constellation. Nothing appears from nowhere, so it feels like one continuous piece of magic.

The line that ties it together: she makes a wish, and the next thing she sees is *"I made a wish too. This is it."* The stardust becomes her face.

### Look and feel

A different world from the current scrapbook page: a clearly indigo night, marigold candlelight, rani pink for the ribbon, hand-drawn Playpen type, slow breathing motion, and dawn colours at the end. The existing gold (`#e5c77e`) is the one thread back to the main site. One thing happens on screen at a time, with very little text. Details are in [the design document](stardust/design.md).

### Her journey

| Scene | What she sees | What she does |
|---|---|---|
| 0. Shh, not yet | Before her birthday only: a sleeping star and a countdown. Clicking it gets "no peeking!" and it rolls over. | Waits, or pokes it |
| 1. Two cities | A star lights over Prayagraj and another over Gorakhpur, where each of you began. A tiny paper plane of stars flies from mine to hers and drops a star named Manduuu. | Clicks the star (this also unlocks sound) |
| 2. Every way I know to say it | Phrases drift in from all sides, one readable at first (Bhojpuri once verified, otherwise Hindi), then dozens, then all. They fold into a wrapped gift box that wiggles shyly. | Pulls the ribbon |
| 3. Make a wish | The box bursts and settles into a cake with candles. | Blows at the laptop, or clicks each candle |
| 4. What I wished for | Flames become rising sparks. Dark for one quiet second. Then the phrases fly in and form her face. | Watches |
| 5. Play with me | The portrait is alive and hers to play with. | Moves, clicks, holds |
| 6. Happy birthday | The camera pulls back. Her portrait is one constellation in a sky with one star for every day of the two of you. Your voice note, your words. | Replays, keeps a copy, writes back |
| 7. Look up | "Now look up. I'm right here." | Gets the hug |

Scenes 1 to 4 should take under 90 seconds. A quiet "skip" is always there, and later visits offer "go straight to the portrait".

---

## 2. Every idea, and how to build it

Tiers: **Core** must ship. **Polish** ships if core is solid. **Stretch** only if there is time left.

### 2.1 The portrait

| Idea | Tier | How |
|---|---|---|
| Face made of phrases | Core | One instanced quad per phrase, textured from a phrase atlas. One draw call. |
| She is clearly recognisable | Core | Colour each **pixel** of a phrase by sampling the photo at that spot, not one flat colour per phrase. The lettering then acts as a fine mask over the photo and keeps real detail. Add a very faint soft copy of the photo behind once the face has formed. |
| More detail at eyes, nose, lips | Core | Face landmarks give an importance map. Important areas get smaller, denser phrases. Add glasses frames to the map if she wears them. |
| Dark hair stays visible on a dark sky | Core | Lift the darkest tones, add a soft halo behind the silhouette and a rim light from depth edges. |
| 2.5D tilt | Core | A depth map sets each phrase's z. The view turns a few degrees to follow the mouse, kept small so it never breaks apart. |
| Fly in to form the face | Core | The vertex shader moves each phrase from the previous shape to the next with its own delay and a curved path. Eyes arrive last. |
| Scatter and drift back | Core | The shader pushes phrases away from a short decaying trail of recent pointer positions, so they ease home with no physics state to store. |
| Read a phrase | Core | A moving pointer scatters. A **resting** pointer (or a click) lifts the nearest phrase, grows it, and shows language name, how to pronounce it, and where it is spoken. This stops the two gestures fighting. |
| Gentle breathing | Polish | Slow noise on position, and tiny twinkles now and then. |

### 2.2 Cute and personal moments

| Idea | Tier | How |
|---|---|---|
| "I'm right here" ending | Core | The last screen goes quiet and hands the moment to the two of you. |
| Gift box, cake, heart, constellation | Core: box and cake. Polish: the rest | Each shape is just a list of target positions and colours for the same phrases, drawn by original code. |
| Blow out the candles | Core | Web Audio level of low frequencies, with a short calibration for room noise. A "click the candles" button is always visible. |
| Touch her eyes, smile, glasses or hair for a note from you | Core | Landmark regions act as click targets. You write one line for each. This is the most personal feature here. |
| Your voice | Core if you record it | A short voice note in scene 6, with the words written out too. It will matter more to her than any effect. |
| Hold to hug | Polish | Holding the mouse button or space bar gathers the phrases into a beating heart. |
| Find the hidden ones | Polish | A small counter, "7 ways found". Rare special particles (her nickname, an inside joke, 🤟) each open a tiny secret. Never required. |
| A star for every day of us | Polish | Reuse `content.counter.startDate` to draw exactly that many stars (253 on her birthday). |
| Keep it | Polish | "Save my portrait" downloads a high resolution PNG from the canvas. |
| Write back | Core | Reuse the existing love-note form. The wish stays secret unless she chooses to tell you. |
| A hug voucher | Polish | A little ticket, "good for one very long hug, redeemable right now". |
| Sound | Polish | Soft chimes made in code, and one original or properly licensed loop. Mute button always visible. |
| Friends say it | Stretch | Friends record "I love you" in their mother tongue for her to play. |

### 2.3 Making it more beautiful and heart touching

No new scenes. Each idea lives inside the journey in section 1. Tiers are the same as above.

#### One thread through everything

| Idea | Tier | How |
|---|---|---|
| **Her star.** One gold star stays with her all the way: it lands in scene 1, ties the ribbon, lights the candles, becomes the glint in her eye in the portrait, and ends as the brightest star in the sky. | Core | Its own small mesh drawn on top of the phrases, with a path in every shape and a soft trail. |
| **My handwriting** for the few lines that matter: the gift tag, "I made a wish too", the birthday message. | Core | A small private capture page records my strokes and their timing on a touchscreen, and the page replays them at the speed I wrote. No scanning or tracing. |
| **Written the way we talk**, in our Hinglish, not polished greeting-card English. | Core | All copy comes from me and sits in `content.ts`. |
| **Silence before the big moments.** Sound drops away, the screen goes still, then the next thing happens. | Core | Built into the scene timing. |
| **One little melody that grows**, a few notes in scene 1 and the whole tune at the reveal. | Polish | An original tune, or one I hum, played as a music box with Web Audio. |
| **The light changes with the story**: night blue, then candle gold, then the warm tones of her face, then dawn. | Polish | One colour palette per scene, blended during transitions. |

#### Scene 0: Shh, not yet

| Idea | Tier | How |
|---|---|---|
| The sleeping star is the little character from the main page in a nightcap. | Polish | Reuse its look, with a slow snore. |
| It talks in its sleep while she waits: a bike ride, colours, a late night. | Polish | A few lines from our timeline, a few seconds apart. |
| Poke it three times: "You won the stay-up-all-night bet. Not this one." | Polish | A click counter. |
| In the last ten seconds, stars light one by one, then it wakes and is happy to see her. | Polish | Timed from the countdown clock. |

#### Scene 1: Two cities

| Idea | Tier | How |
|---|---|---|
| It begins in full dark. One line: "On 23 April 2005, a new star appeared over Gorakhpur." Then it appears. | Core | One star, one line, two seconds of nothing else. |
| Before the plane, both lights drift to where we met and glow brighter for being together. | Polish | Two curved trails that meet at BITS. |
| The plane is folded from a letter, and leaves words behind it. | Polish | Phrases shed from the trail, later reused by the gift box. |
| A postmark: "From Prayagraj. To Manduuu, Gorakhpur." | Polish | Drawn in the handwriting style. |

#### Scene 2: Every way I know to say it

| Idea | Tier | How |
|---|---|---|
| The first phrase appears alone and stays long enough to sink in. Then 2, then 10, then all of them, like rain starting. | Core | Staggered start times that speed up. |
| **Our home languages come first and last**: Bhojpuri for her city and Awadhi for mine. "This is how it sounds where you are from." | Core, if verified | Add Awadhi to the list and check both with family or friends. |
| The box has a tag: "To Manduuu, from Brhama. No shaking." If she shakes it with the mouse or keeps clicking, it giggles and a tiny "love you" slips out. | Polish | A wobble animation and one escaping phrase. |
| The ribbon on screen matches the ribbon on the real gift I hand her. | Polish | Pick the colour once. |

#### Scene 3: Make a wish

| Idea | Tier | How |
|---|---|---|
| 22 candles, one for each year. The ones for the years I have known her glow gold. | Polish | Candle colour from a single number in `content.ts`. They light in a quick ripple, not one at a time. |
| "Close your eyes. Make it a good one." The screen dims and waits. | Core | A pause before the mic starts listening. |
| Flames lean and shiver with her breath before going out. | Core | Flame shape follows the live mic level. |
| One stubborn candle relights once, to make her laugh. | Polish | A single scripted relight. Never more than once. |
| The smoke turns into stars that are still there in the final sky. | Polish | Keep those particles alive between scenes. |
| "Dinner is still undecided. The cake is not." | Polish | One line, from our "kya khana hai" arguments. A real cake waits beside us. |

#### Scene 4: What I wished for

| Idea | Tier | How |
|---|---|---|
| Her face forms with the eyes last, so it feels as if she opens them and looks back. | Core | Longest delay for the eye regions. |
| Then she blinks once and her smile grows a little. | Polish | A very small shader warp around the eyes and mouth. Remove it if it looks even slightly odd. |
| A soft heartbeat under the silence, and the phrases move with it. | Polish | A gentle scale pulse tied to the sound. |

#### Scene 5: Play with me

| Idea | Tier | How |
|---|---|---|
| **They always come back.** After she has scattered her face a few times, a line appears: "They always come back. So will I." It is about every time we are apart. | Core | Count the scatters and show the line once. |
| Each face note can also be heard in my voice. | Polish | One short recording per note. |
| **My heartbeat.** Holding it beats at my real pulse: "This is me when I look at you." | Polish | I measure it once, and it sets the pulse rate. |
| **Hold it together.** "Hold F. I'll hold J." Two lights drift in from each side and bloom into a heart, only while we both hold. | Polish | Two keys held at once, the two with bumps under our fingers. |
| Phrases she clicks chime, and playing with them sounds like music. | Polish | Each click plays a note from a scale that cannot clash. |
| When she saves the portrait: "Oh, now you want the photo?" | Polish | One line, from "nhi kheechwaungi apke saath photo". |

#### Scene 6: Happy birthday

| Idea | Tier | How |
|---|---|---|
| Our memories are the brightest stars. Clicking one shows its title, and lines join them into our own constellation. | Polish | Text from `content.timeline`, no photos, joined in timeline order. The entries have no calendar dates and most happened before day one, so they are their own group and not tied to day-stars. |
| The Holi star bursts into colour. | Polish | A small particle burst. |
| Today's star arrives while she watches. | Polish | The last day-star flies in late. |
| **The rest of the sky is empty.** "I'd like to fill this with you." | Core | Faint unlit points beyond the lit stars, with one line. |
| Night turns to sunrise as her new year starts. | Polish | A background gradient shift. |

#### Scene 7: Look up, and the real world

| Idea | Tier | How |
|---|---|---|
| The screen fades to a single small light. Nothing to click. | Core | No buttons for a few seconds, then a tiny "again?" |
| I hand her the real gift as the screen goes dark. | My part | |
| Her word portrait, printed and framed, to keep. | Polish | A script renders it at print size with every phrase readable up close. |
| A letter on paper, in the same handwriting she just watched. | My part | |

#### If only five of these get built

1. Her star, running through every scene.
2. My handwriting, replayed as I wrote it.
3. "They always come back. So will I."
4. The empty sky waiting to be filled.
5. The first phrase alone, in the language of her city.

Restraint keeps it beautiful: one surprise on screen at a time, and scenes 1 to 4 stay under 90 seconds.

### 2.4 Deliberately left out

- **Visitor photo upload.** Recommended against. It needs face and depth models downloaded in her browser, adds failure cases, and the gift is *her*. It can be added after the birthday.
- **A full 3D head.** A single photo cannot give a convincing one, and 2.5D looks better.
- **Automatic speech for every language.** Phone voices are missing for many of them.

---

## 3. Languages, fonts and translations

### 3.1 Target: about 90 entries

- **India:** Hindi, Bengali, Marathi, Telugu, Tamil, Gujarati, Urdu, Kannada, Odia, Malayalam, Punjabi, Assamese, Maithili, Santali, Kashmiri, Nepali, Sindhi, Konkani, Dogri, Manipuri (Meitei), Bodo, Sanskrit, Bhojpuri, Rajasthani, Haryanvi, Chhattisgarhi, Tulu, Awadhi
- **Europe:** English, Spanish, French, Portuguese, Italian, German, Dutch, Swedish, Norwegian, Danish, Finnish, Icelandic, Irish, Welsh, Russian, Ukrainian, Polish, Czech, Slovak, Hungarian, Romanian, Bulgarian, Serbian, Croatian, Greek, Latin, Esperanto
- **West and Central Asia:** Turkish, Arabic, Persian, Hebrew, Pashto, Georgian, Armenian, Kazakh, Uzbek, Mongolian
- **East and Southeast Asia:** Mandarin, Cantonese, Japanese, Korean, Vietnamese, Thai, Lao, Khmer, Burmese, Indonesian, Malay, Filipino, Tibetan
- **South Asia outside India, Africa, Pacific, Americas:** Sinhala, Dhivehi, Swahili, Amharic, Hausa, Yoruba, Igbo, Zulu, Afrikaans, Somali, Hawaiian, Māori, Samoan, Quechua

An entry is dropped if it cannot be verified. Fewer correct phrases beat more doubtful ones. The [draft](stardust/phrases-draft.md) has 90, without Kashmiri and Dogri, which could not be written with any confidence.

The page needs at least 50 verified phrases before Phase 4. Phrases repeat to fill the face, so fewer languages does not mean a thinner portrait.

### 3.2 Checking translations

- Store each entry with language, phrase, romanisation, script, font, sources, and status.
- Require two independent sources per phrase.
- Use the right **speaker and listener forms**. Many languages change with who is speaking and to whom (Hindi करता or करती, Arabic, Hebrew, Thai, Vietnamese). Here it is a man saying it to a woman.
- Use the warm informal "you", not the formal one.
- Ask friends to check their own languages, especially the Indian ones. Web lists disagree and an AI check is not proof.
- Expect the most trouble with Santali, Manipuri, Konkani, Dogri, Sindhi, Bodo and Tulu. A first search found informal lists that disagree, often without the native script, and nothing for Bodo or Tulu. Find a speaker or drop the entry.
- Unverified entries are left out of the production build.

### 3.3 No empty boxes

Tested with the 90 drafted phrases: all render identically to the full fonts, using 29 subset fonts of about 163 KB in total.

- Bundle Noto fonts (open licence), **subset to only the characters used**, including the language names.
- Start from **complete font files**. Split web-font packages broke accent positioning in Yoruba and Dhivehi.
- Include each character's **Unicode NFD parts**. Without them Kannada and Tulu overlapped, although no glyph was missing.
- Wait for the fonts to load, then draw the phrase atlas with the browser's own text shaping.
- Two build checks: every character has a glyph, and every phrase looks the same as with the full font.
- Review a contact sheet of all phrases by eye.

---

## 4. How it is put together

### 4.1 Files

```
src/stardust/
  StardustPage.tsx     scene flow, back button, fallbacks
  engine/              Three.js scene, shaders, phrase atlas, shapes, picking
  scenes/              countdown, delivery, gift, cake, portrait, finale
  interactions/        pointer, tilt, blow detection, audio
  capture/             private page that records my handwriting (development only)
  data/phrases.json    verified phrases
  content.ts           every word you write, in one place
  stardust.css
public/stardust/       fonts, sounds; portrait and voice note stay local (git ignores them)
scripts/               portrait, font subset and phrase check tools
```

`App.tsx` adds a `#stardust` check beside the existing `#thank-you` one, with a lazy import. The back button returns to the hero.

### 4.2 One command for the photo

A script turns the supplied photo into ready assets, offline, so her browser runs no AI models:

1. Crop and colour-correct.
2. Cut out the background (MediaPipe segmentation).
3. Find face landmarks and build the importance map (MediaPipe Face Landmarker).
4. Make a depth map from the face landmarks' own depth, rounded off around hair and shoulders with the cutout. No separate depth model is needed.
5. Smooth the depth edges, compress to WebP, and render a still poster.

**Photo to ask for:** one front-facing close-up, head and shoulders, face at least 800 px wide, soft even light, eyes clearly visible, little glare on any glasses, plain background preferred, smiling. Send the original file, not a WhatsApp forward.

### 4.3 Running it on my laptop

The microphone works on `localhost`, so nothing needs hosting.

- `npm run build`, then `npm run preview`, and open the address it prints in Chrome, full screen.
- **Her photo never goes into the repository.** I run the photo script on my laptop, and its output in `public/stardust/portrait/` is ignored by git. The same applies to voice recordings.
- If the portrait files are missing, the page shows the drawn placeholder, so it still runs anywhere.

### 4.4 Budgets

| Item | Target |
|---|---|
| Main page | No Three.js in its bundle |
| Load time on my laptop | Ready within 2 seconds |
| Phrases on screen | About 4,000 to 8,000. Many more would merge into a solid photo |
| Frame rate | 60 |
| Slow moment | Drop background phrases first, then pixel ratio. The face keeps its detail |

### 4.5 Fallbacks

| Situation | What happens |
|---|---|
| Reduced motion | No Three.js. Still word portrait, gentle fades between scenes, click the candles, click areas for notes |
| No WebGL, or it crashes | Same still version |
| Microphone refused, or the room is too noisy | Click the candles |
| Sound off | Everything is also written |
| Keyboard or screen reader | All actions are buttons, and the portrait has a description |

Sound and microphone start only after her first click. Stop the microphone before playing sound.

---

## 5. Phases

### Phase 0: Set up

Mostly done: the site builds and lints, Three.js and the tools are installed, and both face models run.

1. Make the repository private, or accept that it can be seen (section 6).
2. Run the setup script and the site once on my laptop.

**Done when:** the site runs on my laptop. [Full prompt](stardust/prompts/phase-0-setup.md)

### Phase 1: Prove the likeness

The riskiest part comes first. Phrases are wide, so a face made of them can easily turn to mush on a phone.

1. Draw the original placeholder face.
2. Build the photo script.
3. Render a still portrait with a small set of phrases in several scripts.
4. Tune size, density, per-pixel colour, the faint backing and dark areas.
5. Repeat with the real photo as soon as it arrives.

**Done when:** on my laptop screen, I recognise her at a glance. If not, change the recipe before building anything else.

[Full prompt](stardust/prompts/phase-1-likeness.md)

### Phase 2: Words

1. Collect and verify phrases.
2. Subset the fonts and build the atlas.
3. Add the coverage check and contact sheet.

**Done when:** every shipped phrase is verified and renders correctly.

[Full prompt](stardust/prompts/phase-2-words.md)

### Phase 3: The living portrait

1. Add the `#stardust` route, hero button and back button.
2. Add depth tilt, fly-in, scatter and return.
3. Add reading a phrase, and the face-area notes.
4. Add the eyes-last reveal and "They always come back. So will I."
5. Add particle counts and automatic quality.
6. Add the still version.

**Done when:** this page alone would already be a good gift. This is the safe point to deploy.

[Full prompt](stardust/prompts/phase-3-portrait.md)

### Phase 4: The story

1. Scene flow with skip and replay, including the silences before big moments.
2. The handwriting capture page, so I can write my lines.
3. Her star, carried through every scene.
4. Paper plane delivery, starting with the single star over Gorakhpur.
5. Phrase cloud (first phrase alone), gift box, ribbon pull.
6. Cake and candles with blow detection: "close your eyes", then flames that lean with her breath.
7. "I made a wish too" reveal.
8. Finale: constellation, the empty sky, voice note, write back, and the quiet "I'm right here" screen.
9. Countdown gate (00:00, 23 April 2027, India time) with a private preview switch for me.

**Done when:** it plays through on my laptop with the mic, without the mic, and with reduced motion.

[Full prompt](stardust/prompts/phase-4-story.md)

### Phase 5: Sparkle

Hold to hug, hidden finds, the Polish ideas in section 2.3, sound, keep-a-copy, then stretch items. Add them one at a time and keep only what makes it feel better.

**Done when:** nothing added here hurts speed or clarity.

[Full prompt](stardust/prompts/phase-5-sparkle.md)

### Phase 6: Make it unbreakable

1. Lint and build, then a code review pass.
2. Playwright screenshots at laptop sizes and one narrow window, with reduced motion, mic refused and WebGL off.
3. Check the countdown on both sides of midnight and in another timezone.
4. Confirm the main page is unchanged and its bundle has no Three.js.
5. Send a test note through the write-back form. FormSubmit must be activated first (see `README.md`).
6. **I test on my laptop**, with its own microphone and speakers. Automated tests cannot stand in for this.

**Done when:** a full run on my laptop has no rough edges.

[Full prompt](stardust/prompts/phase-6-unbreakable.md)

### Phase 7: The day

[Full prompt](stardust/prompts/phase-7-the-day.md)

There are about four months, so these are comfortable targets.

| By | What |
|---|---|
| Early January 2027 | Photo needed, and Phase 1 started |
| Mid January | Likeness proven with the real photo |
| End of February | Phases 2 and 3, a portrait that already works as a gift |
| End of March | Phase 4, the full story. Words and voice note needed by now |
| 16 April | Phases 5 and 6 done, then feature freeze |
| 22 April | Full rehearsal on my laptop, and record a screen video as backup |
| 23 April, 00:00 | Show her |
| Idea | Hand her a small card that says where the stars are waiting |

If time runs short, cut in this order: stretch items, sound, hidden finds, hold to hug, paper plane. **Never cut** the likeness, correct phrases, the face notes, or the laptop rehearsal.

---

## 6. Risks to know

- **The repository is public.** Anyone can see the photos, the letter and this plan, including her birth date and both birthplaces, so she could find the surprise early. Making the repository private fixes that.
- **The countdown is a playful gate, not security.** The files can still be fetched early.
- **Translations** can only be as good as the people who check them.
- **Her face on my laptop screen, the microphone and speed** cannot be verified from the development container.

---

## 7. Still needed from me

1. My laptop's system (macOS, Windows or Linux) and screen size.
2. One line each for her eyes, smile, glasses and hair.
3. A birthday message and two or three inside jokes.
4. A voice note, if I record one.
5. A song, if we have one (humming it myself avoids the rights problem).
6. The photo.
7. The few lines written by hand, using the capture page once it exists. Opened on my phone if the laptop has no touchscreen.
8. My resting heart rate.
9. How long we have known each other, for the gold candles.
10. Where we met (which BITS campus), for the meeting point of the two lights.

### Still to decide

| Question | Why it matters |
|---|---|
| Will it be exactly midnight? | If she sees it later, the countdown and sleeping star never appear and can be dropped |
| Keep the voice note and write-back? | I will be beside her. Suggested: say it aloud instead, and leave write-back out |
| Does Bhojpuri mean something to her? | Scene 2 assumes it is how love sounds at home |

---

## References

- [Three.js depth portrait guide](https://flavioow.github.io/threejs-depth-portrait/docs/en/): depth-map parallax on a flat photo
- [Codrops: interactive particles](https://tympanus.net/codrops/2019/01/17/interactive-particles-with-three-js/): particles coloured from an image
- [Codrops: dreamy GPGPU particles](https://tympanus.net/codrops/2024/12/19/crafting-a-dreamy-particle-effect-with-three-js-and-gpgpu/): motion ideas
- [MediaPipe Face Landmarker](https://developers.google.com/edge/mediapipe/solutions/vision/face_landmarker): face regions
- [Omniglot: "I love you" in many languages](https://omniglot.com/language/phrases/iloveyou.htm): first source for phrases
- [lixwish](https://awesome.ecosyste.ms/projects/github.com%2Felixpo%2Flixwish): an existing blow-the-candles page

Tools for the work: Three.js (installed, about 132 KB gzipped), Framer Motion (already in the project), MediaPipe (offline only), `fonttools` for subsetting, and Playwright for screenshots. No paid service or connector is needed.
