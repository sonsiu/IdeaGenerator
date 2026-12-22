---
name: suggest-comparison-ideas
description: Research current short-video examples, suggest original comparison ideas, and write production-ready visual scripts with exactly one panel per subject, no voiceover, two-layer visual contrast, spatial staging, key-frame QA targets, and timed sound/music cues. Use for split-screen comparison ideation, market research, or scripting a selected comparison premise. Prioritizes Facebook Reels with other short-video platforms as supporting sources; does not render or publish videos.
---

# Suggest comparison ideas

Adapted from this project's `kich-ban-giaosubut`: retain evidence-led topic research, repeat avoidance, structured suggestions, concrete actions, setup/payoff, and a separate visual plan. Replace its romance/survival formulas, long narration, and voice files with silent panel comparisons, deterministic visual staging, and a timed audio plan. This skill is self-contained; do not invoke the source skill.

## Defaults and scope

- Target English-speaking audiences globally. Use English for all responses, idea titles, briefs, labels, scripts, and exported files unless the user explicitly requests another language. Do not infer Vietnamese from the source skill, reference creators, local timezone, or folder names.
- Facebook Reels is the primary market; compare with Instagram Reels, TikTok, and YouTube Shorts. Keep evidence separated by platform and region.
- On initial invocation, generate 10 ideas unless another count is requested. Show only a numbered English title and a short content brief for each. Do not show expanded cards, example scripts, beat tables, scores, production plans, or a long research report.
- Two stages: researched idea suggestions, then a full visual script for a selected or supplied premise. Expanded idea cards remain concept outlines; script mode supplies the production detail.
- Script defaults: vertical 9:16 (`1080×1920`, `30fps`), **18–30 seconds** for tight single-mechanism comparisons (expanding up to 60 seconds only when multi-stage escalation genuinely fills a minute), no voiceover and no spoken dialogue. Creative direction (visual style/palette, header vs. per-panel labels, optional closing quote/lesson overlay, and optional soft BGM bed with dynamic ducking/swell) is configured per script rather than hardcoded or banned. Do not replace visual storytelling with paragraphs on screen.
- In script mode, resolve the visual argument before adding production detail: a central difference, a dominant visible mechanism, two layers of contrast (functional progress meter + living environmental and emotional payoff), and an unmistakable climax. A sequence of chores is not sufficient progression. Apply the story review in the visual-script reference before timing and sound design.
- Script builder design: In a two-panel comparison, both stories continue through the final video frame. Stagger meaningful actions, reactions, and consequences so viewers keep looking back and forth between the panels; do not park a finished panel while the other carries the remaining story. No panel may remain a still image for more than 3 seconds (90 frames at 30fps), including climax and ending holds. Decorative motion alone does not replace story progression.
- After completing a script, perform a light review before delivery: check both panel stories through the ending, the 3-second still-image limit, cause and effect, continuity, timing/frame coverage, and audio cue alignment. Fix issues, then briefly report the review result without a long review report or extra approval round.
- Export every completed script as one UTF-8 plain-text `.txt` file containing the header/format, creative direction, premise and two-layer contrast, spatial stage map and physics rules, timed visual script (with timestamps and 30fps frame numbers), audio/music cue sheet, and continuity/key-frame QA plan. Provide a clickable file link.
- Ask a focused question when an unresolved requirement (such as header style, ending quote vs. visual hold, or BGM preference) materially changes the result. Reuse established audience, platform, and format choices.

## Essential format

**For n comparison subjects, the video has exactly n distinct visual panels.**

A subject means a comparison case, not a person. `ONE DOES` versus `BOTH DO` is two subjects and two panels, even if each panel contains a couple. Three money approaches require three panels.

Keep all n subject panels visible in stable positions throughout the comparison so viewers can compare corresponding beats at a glance; do not substitute a sequence of full-screen examples. Identify subjects either through clean per-panel labels or through a single curiosity-gap shared header (configured per script in `CREATIVE DIRECTION`). Reserve ~20–24% top and bottom platform safe margins for Reels/TikTok/Shorts UI overlays.

Subjects can be people, behaviors, circumstances, strategies, relationships, or systems. A clear winner, loser, or ranking is allowed. One subject may be universally better than another; do not impose balanced treatment, a tradeoff, a reversal, or a claim that both sides have value. Make the illustrated cause and outcome coherent; an invented animation is not empirical proof of a real-world universal claim.

Read [comparison-design.md](references/comparison-design.md) when generating or refining premises.

## Workflow

Use two distinct stages. Initial invocation or an idea request returns titles and briefs only; then wait for the user to choose an idea. Never select an idea on the user's behalf and immediately script it, including when an initial request asks for both ideas and a script. Once the user chooses an idea, generate its detailed script using [visual-script.md](references/visual-script.md), unless they ask only to refine or discuss it. A user-supplied specific premise with an explicit script request also counts as selection. If selection is missing for a script-only request, ask which idea to use. Research fresh claims when needed, but do not rerun a full market scan merely to script an already selected idea. Reuse dated evidence and retain its limitations.

1. Read supplied examples and available prior idea/project records using read-only operations. Distinguish captions read from footage actually inspected.
2. Research the current market using [market-research.md](references/market-research.md). Discover related creators from actual results instead of fixing the skill to one competitor.
3. Extract reusable mechanisms: comparison subjects, common challenge, differing action or condition, visible progression, and outcome. Track repeated mechanisms as saturation evidence.
4. Generate candidates with a complete panel mapping and a visible cause for the difference. Search the strongest candidates for close precedents before recommending them.
5. Reject format failures and evaluate the remaining ideas internally, then deliver only titles and briefs using [output-evaluation.md](references/output-evaluation.md). Never manufacture evidence to reach the requested count.
6. Offer selection or refinement as the next step. When a script is requested, continue within this skill using the visual-script reference. Do not invoke another skill automatically.

## Files and permissions

Return idea suggestions in chat by default. Completed scripts are exported as text files using the visual-script reference. Read existing relevant research/history if supplied or discoverable in the connected project. Do not modify original skills, overwrite competitor records, install tools, log in, publish, or start monitoring as part of ideation.

The user's requested text-file delivery covers exporting a requested script within the connected workspace; it does not authorize unrelated writes. Use their chosen destination, or `projects/<slug>/01-VISUAL-SCRIPT-<slug>.txt` within the workspace when none was specified. Preserve existing files by using a version suffix for revisions. If file export is unavailable or additional permission is required, state the limitation and supply the plain text in chat without claiming it was saved. Saving research or idea history separately still requires authorization. Never create voice files. Retain source URLs, observation times, platform, access limitations, and status. Preserve older observations for actual growth comparisons. Respect the user's approval requirements for subsequent writes.

## Final check

- Subject count equals panel count; every expanded beat has an entry for every panel.
- Initial idea response contains only numbered English titles and concise content briefs, with no sample scripts or expanded cards. Detailed scripting follows user selection.
- Differences, two-layer progression (functional meter + living/emotional payoff), and outcome are understandable visually on a phone screen without voiceover or dialogue.
- Clear superiority is permitted; no forced neutrality or twist.
- Current evidence, older precedents, inference, and untested ideas are distinguished.
- Closest precedents and meaningful differences are disclosed; title changes alone do not establish originality.
- Missing footage, dates, metrics, or platform access are stated without inventing details.
- Scripts cover their full target runtime continuously with timestamps and 30fps frame numbers, include a `CREATIVE DIRECTION` block, spatial stage map, deterministic physics/cut rules, timed SFX + optional BGM plan, and 3 key-frame QA targets.
- Each major script beat adds a meaningful choice, effect, pressure, or result; repetitions change the state. The climax and optional closing quote/hold fit cleanly inside platform safe zones.
- Completed scripts are exported as readable UTF-8 `.txt` files, with every section included and a verified delivery link.
- No unrequested full script, installation, publication, or modification of another skill.
