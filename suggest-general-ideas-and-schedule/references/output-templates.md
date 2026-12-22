# Deliverable Templates

Write all content in the **series language** (default: English, or the language selected during the interview). Section headings stay clean and readable in that language.

## series.md

```markdown
# <SERIES NAME>

**Premise:** <one sentence: the central question or promise of the whole series>
**Formula:** <formula name> · **Primary Visual Style:** <visual style>
**Voice:** <English · female> · **Perspective / Tone:** <first-person "I – you", warm & conversational>
**Episode Length:** <30–45 seconds> · **Cadence:** <3 episodes/week>

## Character Cards
| Field | Details |
|---|---|
| Name | |
| Role | narrator / protagonist / viewer stand-in |
| Silhouette | round head, bean body, stick figure… |
| Colors | 2–3 colors (include hex codes where helpful) |
| Signature Trait | one visual element that never changes |
| Recurring Gestures | 2–3 signature actions |
| Voice / Vibe | 3 adjectives |

(Add one table per recurring supporting character, up to 5 total.)

## Episode Blueprint
- **Title Card:** `<SERIES NAME> · EPISODE N` (or recurring question format)
- **Opening:** <hook pattern>
- **Middle:** <number of steps / clues>
- **Ending:** <recurring cliffhanger, twist, or viewer question style>

## Series World Rules & Arc Map
<Serialized stories: final answer, each character's secret, which episode reveals what. Educational series: topic scope, sourcing standard, and off-limit claims.>

## Suggested Color Palette & Art Style
<3–5 suggested colors with roles, plus art direction: flat 2D, pencil sketch, paper cutout… Treated as a starting suggestion to finalize during production.>
```

## ideas.md

```markdown
# 30 Episode Ideas · <SERIES NAME>

| # | Mix | On-Screen Hook | Wow Point / Twist | Closing / Cliffhanger | Score | Source |
|---|---|---|---|---|---|---|
| 1 | core | | | | 8/9 | <source name> or ⚠ unverified (search: <keywords>) |
...
```

- **Mix:** `core` / `variation` / `experiment`.
- For **serialized stories**, add a `Reveal` column and group the table by story arc (e.g., Arc 1: Episodes 1–10).
- For **story genres**, add an `Engine` column (number from the 10 Story Engines table in `references/story-idea-engine.md`).
- Below the table, include **Detailed Outlines** for the first 10 ideas:
  - For **story genres** (Formulas 1, 6, 7), use the Story Outline Template in Section 5 of `references/story-idea-engine.md`.
  - For **knowledge, explainer, transformation, or "What if…?" genres** (Formulas 2, 3, 4, 5), use the Explainer / Process Outline Template below.

### Explainer / Process Outline Template (~30–40s Episode)

```text
### Idea N · <Episode Title> · <Genre / Formula> · Hook <score>/9
Visual style: <Explainer / Transformation journey / Scene chain + visual thread>
Core point (1 sentence): <…>
Source: <publication / study name> or ⚠ unverified (search: <keywords>)

0–3s   Hook (spoken + on-screen text): "<…>"
3–9s   Setup / common misconception (or raw starting state): <…>
9–24s  Progression (2–4 visual steps or time markers):
       - Step 1: <…>
       - Step 2: <…>
       - Step 3: <…>
24–30s Reframe / surprising payoff / one-line takeaway: <…>
30–35s Closing question or final-frame hold: "<…>"

Key visuals: <2–3 most memorable drawable frames or diagrams>
Key audio/SFX: <1–2 defining sound cues>
Title card: <SERIES NAME · EPISODE N> or <recurring question header>
```

## ep_NN/script.txt

```text
# EPISODE 1 · <EPISODE TITLE> · VISUAL STYLE: One world, one story
# Episode idea: <one sentence>
# VISUAL: <opening scene: who, where, what motion>
# TEXT: <on-screen text if shorter/different from spoken line>
# SFX: <key sound cue, if needed>
<hook line>
# VISUAL: <next scene beat>
<line 2>
<line 3>
# VISUAL: <final frame, hold 1.5–2 seconds>
<closing line / cliffhanger>
```

- One spoken sentence per line. Lines starting with `#` are production cues and are not read aloud.
- Right after delivering scripts, report the total word count (or syllable count for Vietnamese) and estimated runtime in chat.

## schedule.md

```markdown
# 2-Week Posting Schedule

| Day | Episode | Suggested Time | Caption | Closing Question | Hashtags | Script Ready? |
|---|---|---|---|---|---|---|
```

- Suggested times are general starting windows (e.g., evening 7–10 PM, midday 11 AM–1 PM in target audience timezone). Remind the creator to switch to their audience's actual peak hours in platform analytics after 2 weeks.
- Include 3–5 relevant hashtags in the series language.
- Mark which episodes already have finished scripts (`Yes` for Ep. 1–3, or Ep. 1 + Ep. 2A/2B; `Pending` for the rest).

## series.json

```json
{
  "series_name": "",
  "language": "en",
  "voice": {
    "type": "tts",
    "gender": "female"
  },
  "narration_style": "first-person conversational",
  "pronunciation_map": "",
  "formula": "",
  "visual_style": "",
  "duration_seconds": 30,
  "characters": [
    {
      "name": "",
      "silhouette": "",
      "colors": [],
      "signature_trait": "",
      "gestures": []
    }
  ],
  "suggested_palette": [],
  "suggested_art_style": "",
  "scripted_episodes": ["ep_01", "ep_02", "ep_03"]
}
```

- `language`: `"en"`, `"vi"`, or another ISO code chosen by the user.
- `voice.type`: `"tts"` (AI/text-to-speech), `"self_recorded"`, or `"none"` (text + music only).
- `voice.gender`: `"female"`, `"male"`, or `""` when `voice.type` is `"none"`.
- `pronunciation_map`: optional semicolon-separated phonetic hints for acronyms, brand names, or foreign words when using TTS (e.g., `"KOL=kay-oh-el"` or Vietnamese TTS mappings); leave empty if not needed.
- `scripted_episodes`: list every completed script path relative to the series folder—e.g. `["ep_01", "ep_02", "ep_03"]` for standard series, or `["ep_01", "ep_02/script_A", "ep_02/script_B"]` for audience-vote series.
