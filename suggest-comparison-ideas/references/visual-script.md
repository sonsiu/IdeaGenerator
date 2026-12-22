# Full visual script: production-ready short-form specification

Read this reference after the user chooses an idea for scripting, or explicitly requests a script for a specific supplied premise. Never generate example scripts or detailed beat sequences on initial idea-only invocation. Write the script and its text-file export entirely in English unless the user explicitly requests another language.

## Deliverable and boundaries

Write a complete, production-ready visual script ready for 1:1 translation into animation code (`script.ts`) or video production — not a narration draft or broad scene summaries.

- **Format & Duration:** Vertical 9:16 (`1080×1920`, `30fps`). Choose duration from the causal mechanism rather than forcing padding:
  - **Default (18–30 seconds):** Ideal for tight single-mechanism comparisons (e.g., 15–22s story + optional 3–4s climax hold or closing quote).
  - **Extended (45–60 seconds):** Use only when multi-stage escalation genuinely requires a full minute without idle loops or filler chores.
- **Audio Boundaries:** No voiceover, spoken dialogue, or speech-like vocal effects. Use physical SFX and outdoor/room ambience. Soft background music (`BGM`) with dynamic ducking/swell is an explicit per-script option in `CREATIVE DIRECTION` (never forced on or blindly banned).
- **Panel Count & Stability:** Exactly n comparison subjects require exactly n distinct visual panels. Keep all n panels visible and their positions stable throughout the story. A couple or team can occupy one subject panel. Do not add an extra panel for a title, narrator, or reaction shot, and avoid full-screen close-ups that hide the other subjects. An optional closing quote/lesson overlay may softly dim the existing panels at the end while keeping the final contrast visible behind it.
- **Reference Integrity:** The user's fire, house-building, brick-wall, money, salary, and boss examples provide inspiration for matched setups, divergent behavior, cumulative consequences, and readable results. Only their captions were retrieved: do not invent their camera work, timing, animation style, sound design, or unseen actions, and do not reproduce their distinctive action sequence and payoff as an original script.
- **Inherited Principles:** Borrow from `kich-ban-giaosubut` the principle of visible action instead of naming feelings, a planted object or behavior with a later payoff, and a visual plan tied to script segments. Do not import its 12 long-story beats, romance arc, like request, voiceover, or mandatory day counter.

## Panel geometry & platform safe zones

Choose panel orientation to serve the action and phone readability, and always reserve **~20–24% top and bottom negative space** clear of Reels/TikTok/Shorts UI overlays:

- **Wide `n = 2` scenes (2+ characters, horizontal walking, wide workbenches/gardens/rooms):** Default to **stacked horizontal widescreen panels** (e.g., `Top` panel in upper-middle zone `y: ~22–47%`, clean horizontal gap `~3–6%`, `Bottom` panel in lower-middle zone `y: ~50–78%`, left/right margins `~6%`). Avoid cramming wide horizontal action into skinny `49%`-width vertical strips.
- **Tall/narrow `n = 2` or `n = 3` subjects (stacking towers, vertical gauges, single-person standing routines):** Side-by-side vertical columns inside the vertical safe zone are acceptable when every hand, tool, and progress meter stays readable at phone width.
- **No harsh full-bleed split** unless explicitly requested by the script's visual style.

## Resolve the visual argument & two-layer contrast first

Before writing beats or sound cues, develop a compact causal spine internally:

**Hook → divergence trigger → first consequence → escalating two-layer contrast → emotional climax hold → ending / optional quote.**

Lock the central behavior or circumstance, one dominant visual mechanism, and **two distinct layers of visual contrast** so the result reads immediately on a phone screen:

1. **Layer 1 — Functional Progress Meter:** One large, unmistakable in-world indicator showing mechanical progress (e.g., dry-to-wet soil patches, rising masonry, filling reservoir, growing backlog, clean vs. cluttered desk). Avoid tiny counters or fine details as the sole proof.
2. **Layer 2 — Living Environmental & Emotional Payoff:** Pair mechanical progress with unmistakable living or human consequences earned by the timeline (via matched time compression or editorial stylization where appropriate):
   - *Negative panel:* Visible degradation/cost (e.g., unwatered plants withering/drooping, structure leaning, queue overflowing) + clear human climax body language/expression (e.g., slumping shoulders, stopping in exhaustion, a single visible tear).
   - *Positive panel:* Visible flourishing/reward (e.g., watered plants blooming lushly, completed structure standing warm and solid, light/ambient lift) + clear human climax emotion (e.g., gentle high-five, relaxed posture, shared smile/rest).

Adapt domain emphasis by relevance (not mandatory ingredients for every topic):
- **Relationships:** Visible invitations, responses, attention, support, or withdrawal carry the meaning — never let a partnership story collapse into "two workers simply finish faster."
- **Habits, work, or leadership:** Show decisions altering a bottleneck, error rate, workload, quality, or sustainability.
- **Money or resources:** Make flows, obligations, losses, or access legible; label illustrative figures as illustrative.
- **Physical or mechanical comparisons:** Let the mechanism and structural consequence carry the payoff without forcing interpersonal emotion.

Every major beat must add a new choice, reveal an effect, escalate the contrast, or deliver the payoff. Remove repetitions where no visible state changes.

## Continuous two-panel storytelling

For two-panel scripts, keep both stories developing until the final frame. Stagger choices, actions, reactions, and consequences across the panels so attention naturally moves back and forth without hiding either panel. When one side finishes its task first, continue its earned response or use of the result while the other side's struggle develops; completion must not freeze that side for the rest of the video.

No panel may remain a still image for more than 3 seconds (90 frames at 30fps). Apply this limit to each panel independently, including climax, ending, and quote overlays. Longer beat blocks are allowed only when their internal action timing makes both panels' continued activity explicit. A camera drift, blinking loop, rain, or other decorative motion alone does not satisfy the storytelling requirement.

A visual or emotional "hold" holds the comparison and framing, not a frozen image. Keep story-relevant movement or an evolving reaction visible in both panels through the ending. Do not restart completed work merely to manufacture activity.

## Internal story review before expansion

Review the causal spine internally before writing the script. Repair failures before exporting:

| Check | Question and repair |
|---|---|
| New information | What does each major beat add? Merge or cut beats that add no new choice, pressure, or state change. |
| Repetition | What visible state changes each time an action repeats? Replace static loops with escalating consequences. |
| Causality | Does the ending follow directly from the central difference? Establish missing causes and remove unexplained rescue props. |
| Two-layer readability | Are both Layer 1 (functional meter) and Layer 2 (living/emotional payoff) unmistakable at phone size without tiny text? |
| Meaning | If all text/labels were hidden, what message do the visuals prove? Fix accidental messages in the staging, not the caption. |
| Duration fit | Does the runtime match the mechanism with zero padding and a clean 2–4s climax/ending hold? Trim filler or tighten cuts. |
| Spatial feasibility | Do all characters, props, and arm/tool motions fit cleanly in the chosen panel orientation without crowding or overlap? |

Keep this review internal; report verification briefly after export.

## Per-video creative direction (never hardcode one preset style)

Always include a `CREATIVE DIRECTION` block tailored to the specific script (ask the user if unspecified and material, otherwise select a clean default matching the topic):

- **Art style & palette:** e.g., warm flat editorial vector, muted storybook illustration, crisp monochrome ink, soft pastel.
- **Canvas & framing:** Background tone, panel corner radius, border/shadow treatment, and inter-panel gap.
- **Header / Labeling mode:**
  - *Curiosity-gap single header* (recommended when visual contrast is self-evident — avoids spoiling the twist; specify exact string and style note without forcing any single effect like neon), OR
  - *Per-panel labels* (best when subjects represent abstract categories like `SPENDS / SAVES / INVESTS`), OR
  - *No text* (pure visual comparison).
- **Ending mode:**
  - *Pure visual hold* (2–4s hold on final contrast), OR
  - *Closing quote / lesson overlay* (exact quote text, prestigious/verified source or concise takeaway, hold duration, softly dimming existing panels inside center safe zone), OR
  - *Seamless loop cut*.
- **BGM mode:** `None (foley + ambience only)` OR `Soft BGM bed + dynamic ducking` (specify mood/instrument, soft bed during SFX, swell point at climax/quote, and fade-out).

## Optimal 7-block visual script structure

Every completed script (and `.txt` export) follows these 7 clean blocks in order so it translates directly into `script.ts` with minimal rework:

### 1. HEADER & FORMAT
- Working title, idea ID/slug, version, canvas (`1080×1920`, `9:16`), `fps` (`30`), total duration & total frame count (broken down as story runtime + ending/quote hold), subject count `n`, panel count `n`, and platform safe zones.

### 2. CREATIVE DIRECTION
- Art direction & lighting/palette, canvas background & panel framing, Header / Labeling mode (exact on-screen strings), Ending mode (exact closing quote/citation if used), and BGM mode.

### 3. PREMISE & TWO-LAYER CONTRAST
- One-sentence premise and core message, intended winner/ranking, identical starting conditions, exact divergence trigger (`00:00–00:02`), dominant visual mechanism, **Layer 1 (Functional Progress Meter)**, and **Layer 2 (Living Environmental & Emotional Payoff)**.

### 4. SPATIAL STAGE MAP, CAST & PHYSICS RULES
- Camera perspective (identical across panels) and exact panel geometry (`P1..Pn` bounds and gap).
- **Spatial Stage Map:** Explicit zones (`Far Left`, `Center-Back`, `Center-Foreground`, `Back Right`, etc.) for every prop and character anchor so depth sorting and limb/tool reach are unambiguous.
- **Cast & Prop Roster:** Stable character IDs (`M`, `W`, etc.) with distinct silhouettes/color coding and starting postures; minimal essential prop list with initial states.
- **Deterministic Physics & Cut Rules:** 2–4 crisp rules (e.g., active-action triggers, stop-taper duration, prop persistence) plus exact synchronized jump-cut timestamps & frame numbers (`00:05 | f150`, etc.) with zero unintended transitions.

### 5. A. TIMED VISUAL SCRIPT
Contiguous, non-overlapping beats covering `00:00` through the final second. Each beat includes:
- Beat number, `Time in–out`, and exact `30fps` frame range (`f0–f60`), plus cut type (`Continuous` or `HARD JUMP CUT` on exact synchronized frame).
- Explicit entry for every panel `P1` through `Pn`: concrete physical action (who moves, toward what, with which object), **Layer 1 progress state**, and **Layer 2 living/emotional state** (visible posture, gaze, expression — never abstract "feels sad").
- `TEXT / FRAMING`: Exact on-screen text strings (if any change), transitions, and visual focus priorities.
- `SFX`: Matching cue IDs (`S01`, `S02`, ...).
- Include dedicated **Emotional Climax Hold** and **Ending / Optional Quote** beats, with explicit continuing action or evolving reactions in every panel; a hold must not freeze either story or exceed the 3-second still-image limit.

### 6. B. AUDIO & MUSIC CUE SHEET
- Numbered cues `S01` through `SNN` covering ambient beds and physical one-shot SFX, each with:
  - `Cue ID | Start–End (Frames)`
  - `SOURCE` (`P1`, `P2`, or `Shared`)
  - `SOUND / SYNC` (identifiable foley event and exact contact/action timestamp)
  - `MIX` (foreground/background priority, overlap/ducking notes, mono-readability)
- Optional **`BGM`** block (when enabled in `CREATIVE DIRECTION`): mood/instrument, soft bed level under active SFX, climax lift window, swell window (e.g., on closing quote), and fade-out window.
- Always state that audio assets are specified only (not generated, downloaded, or licensed by the script).

### 7. C. CONTINUITY, KEY-FRAME QA & LIMITS
- **Final State Summary:** Exact end-state counts/conditions for every panel (`P1..Pn`) and every persistent prop.
- **Key-Frame QA Targets:** Exactly **3 target frames** (`Time | Frame`) to render as still images and visually inspect before full export:
  1. *Mid-Action Frame* (verify prop/limb reach, tool grip, and readability),
  2. *Emotional Climax Frame* (verify Layer 1 + Layer 2 contrast, expression clarity, idle prop clearance, and character spacing),
  3. *Ending / Quote Frame* (verify safe-zone margins, dim/contrast balance, and typography legibility).
- **Reference & Delivery Limits:** Honest disclosure of research/footage limits, time-compression/illustrative assumptions, and scope boundary (script deliverable only).

## Required text-file delivery

Export the completed script as a single UTF-8 plain-text `.txt` file containing all 7 blocks in order. Do not deliver only a chat response or a Markdown file when file creation is available and authorized.

Use the user's specified location. Otherwise save within the connected workspace as `projects/<slug>/01-VISUAL-SCRIPT-<slug>.txt`, where slug is a short lowercase hyphenated title. For revisions, use `-v2`, `-v3`, etc. rather than overwriting an existing file without approval. Do not create empty project folders during idea-only requests.

Serialize all sections as clean labeled blocks with ordinary headings and blank lines — **no Markdown tables, code fences, or formatting syntax** — so the file stays readable in any plain-text editor:

```text
BEAT 01 | 00:00-00:02 (f0-f60) | Continuous
P1: [concrete action, Layer 1 progress state, Layer 2 living/emotional state]
P2: [concrete action, Layer 1 progress state, Layer 2 living/emotional state]
TEXT / FRAMING: [exact strings, safe-zone placement, or cut note]
SFX: S01, S02

S01 | 00:00-00:22 (f0-f660)
SOURCE: Shared ambience
SOUND / SYNC: [ambient texture and any volume shift]
MIX: [low background bed, fade-out timing]

BGM | 00:00-00:22 (f0-f660)
MOOD / INSTRUMENT: [optional mood and instrumentation]
DYNAMIC MIX: [soft ducked bed under SFX -> climax lift -> swell on quote -> fade-out]
```

This is a format example, not finished content: replace all bracketed fields, include `P1` through `Pn` in every beat, and include every actual cue. Never create voiceover files. Do not mark the video produced merely because its script is complete.

Read back the saved file to verify content and encoding, then provide a short summary and a clickable link using its absolute path. Do not paste the entire script into chat unless requested. If export cannot be completed, disclose that and provide the plain text in chat; never claim an unsaved file exists.

## Light review after drafting

After the complete script is built, make one light review pass before final export and delivery. This supplements the earlier causal-spine review; it is not a new production or approval stage.

- Read both panel timelines through the final frame: each story must keep developing, with staggered points of interest that invite comparison rather than leaving one panel idle.
- Check each panel independently for still images longer than 3 seconds (90 frames at 30fps), including ending holds and quote overlays. Specify internal action times where a longer beat would otherwise conceal an idle stretch.
- Check cause and effect, prop/character continuity, readable final contrast, contiguous timestamps/frame ranges, and alignment of the referenced audio cues.
- Repair problems in the draft, recheck the affected beats, and report the review result briefly with delivery. Do not output a lengthy audit, request an extra approval, or claim rendered-frame or listening tests were performed.

## Verify before delivery

- Add up timeline intervals and 30fps frame ranges: contiguous from `00:00` (`f0`) to target end, zero gaps or overlaps.
- Confirm `n` subjects = `n` panels, every beat populates all `n` panels, and panel geometry respects ~20–24% top/bottom platform safe zones.
- Confirm `CREATIVE DIRECTION` is explicitly filled (no hidden style assumptions) and matches user preferences.
- Confirm both **Layer 1 (functional meter)** and **Layer 2 (living environmental & emotional payoff)** are present and unmistakable in muted playback at phone size.
- Confirm `SPATIAL STAGE MAP` places every character and prop clearly without unexplained teleports, crowding, or broken cause-and-effect.
- Confirm every beat SFX ID exists in Section B, every cue stays within video bounds, and optional BGM ducking/swell aligns with the climax/ending.
- Confirm 3 exact `KEY-FRAME QA TARGETS` are listed in Section C.
- Confirm no unobserved reference details, unsupported trend claims, or copied action sequences were presented as fact or original work.
- Read back the `.txt` export: verify all 7 blocks, UTF-8 encoding, clean plain text (no Markdown tables or placeholder brackets).

Report these checks as script review, not as a rendered-video or listening test. Rendering, animation, audio creation, and video export are outside this skill; text-file export is part of script delivery.
