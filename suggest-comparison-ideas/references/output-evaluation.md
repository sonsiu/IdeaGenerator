# Evaluate and deliver ideas

## Reject before ranking

Reject or repair any candidate with:

- n subjects but a different number of visual panels.
- A subject without corresponding actions or outcomes in the beat plan.
- A comparison understandable only through a long explanation.
- An unexplained resource, rule change, or outcome that breaks the intended cause and effect.
- A close copy of a known setup, action sequence, and payoff with only labels, colors, or names changed.

Do not reject an idea merely because one side clearly wins. Do not require a twist, moral equivalence, or balanced conclusion.

## Rank eligible candidates

Rate each dimension from 1 to 5 with a short concrete reason:

| Dimension | Assess |
|---|---|
| Visual clarity | Can viewers identify the comparison and understand the action without narration? |
| Relatability | Is the challenge recognizable to the stated audience? |
| Payoff strength | Does the ending visibly deliver the proposed difference? |
| Originality | How meaningfully does the execution differ from the closest inspected precedents? |
| Market support | How strong, recent, and relevant is the available platform evidence? |
| Production ease | Can the premise be depicted with readable panels and manageable actions? Higher means easier. |

Unknown market support is `unknown`, not an invented numeric rating. Keep evidence confidence (high/medium/low) separate, with reasons based on freshness, directness, platform relevance, and coverage. Scores guide editorial ranking; they are not calibrated probabilities of virality. Perform this evaluation internally. Explain scores, tradeoffs, or supporting research only when requested; do not include them in the initial idea list.

## Initial response: titles and briefs only

Return 10 distinct ideas unless another count is requested. Write everything in English for English-speaking audiences. Each numbered entry contains only:

- **Title:** a clear English comparison title naming the subjects where possible.
- **Content brief:** one or two short sentences, roughly 25–50 words, describing the shared situation, what differs across the n panels, and the visible result. This is a premise summary, not a sequence of scripted beats.

Do not include an opening recommendation, market snapshot, separate source list, ratings, difficulty table, exact timings, camera directions, SFX instructions, panel-by-panel beat tables, expanded top-three cards, example scripts, or production notes. Do not auto-generate a script. The numbered list is the complete initial response; wait for the user to choose.

Research still informs selection. Avoid claims that a suggested idea is currently viral or proven unless requested and supported. If verification is incomplete, add a short qualification within the affected brief, such as "Market validation pending," without appending a long report. Do not fabricate support to reach the requested count.

## After the user chooses

Generate the selected idea's detailed 60-second visual script using [visual-script.md](visual-script.md), and export it as `.txt`. If the user selects an idea but asks only a question or requests refinement, answer that request before scripting. Do not force another selection round, choose a different idea, or produce scripts for unselected ideas. An explicit request to script a specific supplied premise counts as selection.

## Optional concept expansion, only when explicitly requested

The following card schema is available for a user who asks to explore an idea without producing a full script. It is not part of initial invocation and is not a mandatory intermediate step after selection.

- **ID and working title.**
- **Subjects and exact labels:** short English labels; total n.
- **Panel map:** position of each of the n panels and layout readability.
- **Shared challenge and initial conditions:** identify which conditions match and which intentionally differ.
- **Core difference and message:** what viewers should understand.
- **Opening image:** the visual hook across all panels.
- **Beat table:** one column per subject panel; rows for setup, response, progression, and payoff. Add beats only when the mechanism needs them. Every cell describes a visible state or action.
- **Outcome:** winner/ranking/conclusion; no compulsory reversal.
- **Duration estimate and complexity:** based on actions; note essential props or animation challenges.
- **Why now:** supporting source IDs/links and what they actually support. Explicitly label an untested opportunity as a hypothesis.
- **Closest precedent and difference:** compare subjects, challenge, props, actions, and payoff. If footage was not inspected, limit the originality assessment accordingly.
- **Ratings and evidence confidence:** dimensions above, with brief reasons.
- **Open questions:** only unresolved decisions that materially affect selection or feasibility.

These cards are concept handoffs; the script stage adds precise visual and sound timing. Neither stage promises compatibility with `lam-video-giaosubut`, whose renderer was designed for a different format. A later production workflow must verify panel support separately.

## Saved history, only with authorization

Track idea ID, date, subjects, panel count, shared challenge, mechanism, payoff, closest sources, meaningful difference, and status (suggested/selected/rejected/produced). Do not infer that a selected idea has been produced. Read status and semantic similarities when checking repeat ideas.

If the user supplies actual results later, record platform, publication date, observation time, and available metrics. Use those observations to refine future selection without assuming one successful post proves a universal formula. Do not create monitoring or schedules unless requested.
