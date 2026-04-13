# Preemption as Democratic-Accountability Deficit: How Legislative Nullification of Voter Initiatives Drives State Democratic Decline

**Status:** Research proposal, v5.2 (coding-reliability hardening, April 2026)
**Author:** Jacob Crainic

---

## Summary: Version History

### v3 → v4 (scope discipline)

Hard hierarchy: three core results, everything else demoted to appendix or deferred.

### v4 → v4.1 (vulnerability hardening)

Result 2 method change (SC meta-analysis replacing Callaway-Sant'Anna); §II theoretical armor against federalism objection; estimand reframed to within-R-trifecta preemption intensification.

### v4.1 → v5 (architectural pivot)

Result 3 elevated from mechanism test to primary contribution; paper restructured around an initiative-level matched DiD comparing voter-approved initiatives that were legislatively altered against those implemented as passed. Target venue upgraded to *AJPS*/*JOP*.

### v5 → v5.1 (outcome-selection hardening)

Three structural fixes addressing sticky macro-index attenuation, asymmetric treatment intensity, and within-state autocorrelation:

1. **Nested outcomes hierarchy replaces single-outcome specification.** The aggregate SDI 2.0 is a 54-indicator latent factor score dominated by structural electoral features (voter ID, gerrymandering, registration access) that do not move on 3-year timescales regardless of local policy shocks. Result 1's primary outcome becomes the **policy-responsiveness indicator alone** (extracted from SDI 2.0's disaggregated release); the observed-outcomes meso-category becomes robustness; the aggregate SDI becomes the broadest robustness. Caughey-Warshaw state policy liberalism enters as out-of-SDI corroboration. The structure inverts the "sticky macro-index" objection from a weakness into a feature: "the effect concentrates in the indicators the mechanism predicts and attenuates appropriately as the outcome broadens."
2. **Treatment severity coding in Gate 1.** Binary "altered vs. implemented" masks dose-response. The month-1 Ballotpedia audit now codes each altered initiative on a 1–3 severity scale: **Severity 3 (full nullification)** — initiative effectively voided (Missouri HB 1194 exemplar); **Severity 2 (substantial weakening)** — major carve-outs, delays, scope reductions (Florida SB 7066); **Severity 1 (minor alteration)** — procedural amendments only. Four specifications: binary primary, ordinal robustness, severity ≥ 2 only, severity 3 only. Effect concentration in severity-3 cases is a confirming finding, not a failure.
3. **Inference upgrade for small-cluster settings.** State-clustered SEs with 15–20 unique treated states understate uncertainty. Primary inference moves to Cameron, Gelbach & Miller (2008) wild cluster bootstrap via `fwildclusterboot`. Drop-state sensitivity (leave-one-state-out) catches cases where Florida or Missouri drives the headline result. Randomization inference via 10,000 placebo treatment reassignments provides a non-parametric third check.
4. **Gate 2 power simulation restructured as outcome-selection procedure.** Instead of a single go/no-go, Gate 2 runs power simulations across a λ × effect-size grid for three candidate primary outcomes (responsiveness indicator, meso-category, aggregate SDI) and empirically calibrates λ from known severity-3 shocks (Missouri HB 1194, 2017). The outcome that achieves MDE ≤ 0.15 SD at the empirical λ becomes the pre-registered primary outcome. This pre-registers the outcome-selection logic rather than choosing an outcome post hoc.

### v5.1 → v5.2 (coding-reliability hardening)

One structural fix addressing a final vulnerability: the severity coding scheme introduced in v5.1 creates subjective-interpretation risk. "Substantial weakening" and "major carve-out" are interpretive language that a hostile reviewer can plausibly argue was subconsciously coded to concentrate effects in the severity ≥ 2 specification. v5.2 strips subjectivity from the coding through a seven-part defense stack:

1. **Quantitative thresholds replace interpretive language.** The severity rubric is rewritten so every threshold is binary (did X happen, yes/no) or quantitative (above/below 25%, above/below 12 months). Specific thresholds: ≥25% reduction in covered population, ≥12-month implementation delay, ≥25% reduction in policy magnitude, added sunset provisions absent from voter-approved version, added work requirements/means tests/benefit filters. No "major," no "substantial," no "significant."
2. **Pre-registered conservative-default rule.** Borderline cases between severity levels are coded at the *lower* level. This biases the analysis against finding effects in the severity ≥ 2 specification — a hostile reviewer cannot argue deck-stacking because the stacking runs the wrong way.
3. **Two blinded coders with weighted Cohen's κ threshold.** Coder 1 (lead author) and Coder 2 (research assistant blinded to hypothesis and to Coder 1's codings) independently code all ~30 altered initiatives. Gate 1 requires weighted κ ≥ 0.70 (Landis & Koch 1977 "good agreement" threshold); 0.60 ≤ κ < 0.70 triggers rubric revision and re-coding; κ < 0.60 triggers fallback to binary altered-vs-implemented with only severity-3 subset as robustness.
4. **Expert third-coder adjudication.** Disagreements resolved by a third blinded adjudicator (ideally a preemption-law subject-matter expert) who sees both rationales but not identities. Fallback: automatic conservative default (lower severity).
5. **LLM mechanical third check.** Claude Opus 4.6 or equivalent at temperature=0 as a mechanical third coder, prompted with the rubric and statutory text. Reports κ across (Coder 1 × Coder 2 × LLM).
6. **Robustness across three alternative pre-registered rubric thresholds.** Primary analysis run under canonical (25% threshold), stricter (40% threshold), and looser (15% threshold) rubrics. Report all three. If the headline survives all, it is robust to coder judgment about where the cutoff sits.
7. **Public codebook on OSF** with per-case audit trail: voter-approved initiative text, specific statutory alteration language, rubric element(s) triggered, adjudication notes. Released at publication.

Items 1–3 are sufficient on their own to defuse the subjectivity critique. Items 4–7 are belt-and-suspenders.

### Core results (unchanged from v5.1)

1. **Initiative-level matched DiD with nested outcomes hierarchy (primary).**
2. **Blackwell et al. (2025) panel CDE (supporting context).**
3. **Synthetic-control meta-analysis on judicial reversals (independent corroboration).**

### Contingency

This pivot depends on Ballotpedia's "Legislative alterations of ballot initiatives" data being clean enough to support the design *and* on the power-simulation outcome-selection procedure identifying a feasible primary outcome. If either gate fails, the paper falls back to v4.1 architecture. **Not a catastrophic failure** — v4.1 is still publishable.

---

## I. Research Question

When state legislatures use preemption to override voter-approved ballot initiatives, do the affected states experience measurably greater democratic decline than otherwise comparable states where voter-approved initiatives were implemented as passed?

And as a supporting mechanism claim: within the broader state-year panel, does variation in ceiling-preemption intensity explain variation in democratic-performance trajectories among entrenched Republican-trifecta states?

The framing inverts v4.1's order. Grumbach (2023, *APSR* 117(3): 967–984) established that Republican unified control drives democratic backsliding (−0.435 to −0.481 SD in core models; −0.6 SD in SDI 2.0 per Grumbach & Bitton 2024). The effect concentrates in electorally competitive Republican-trifecta states (interaction coefficient −0.262 SD), exactly where urban-rural conflict over local policy innovation is most intense. Nobody has quantitatively tested the mechanism; the most common explanations — gerrymandering, voter suppression, judicial capture — do not speak directly to why *competitive red states specifically* experience the sharpest declines.

This paper argues the mechanism is *preemption-driven nullification of voter-expressed policy preferences*, tested at the event level by comparing legislatively altered voter initiatives against implemented voter initiatives.

## II. Theoretical Framework

**The mechanism:**

1. Republican trifectas in competitive states inherit Democratic-leaning municipalities and electorates capable of passing voter initiatives that challenge state priorities.
2. Rather than concede the policy question, legislatures use ceiling preemption to override the voter-expressed outcome — sometimes by direct nullification (Missouri HB 1194 on St. Louis/KC minimum wage), sometimes by implementation preemption (Florida SB 7066 on Amendment 4 felon re-enfranchisement), sometimes by legislative weakening of the initiative's terms (Utah 2019 amendment to Proposition 3 Medicaid expansion).
3. The result is a measurable deficit in democratic responsiveness that is structurally distinct from ordinary policy disagreement: voters demonstrated their preference through a ballot mechanism the state itself authorized, and the state then overturned that preference via legislative action.

### Hyper-Preemption vs. Routine Federalism

The conservative reviewer's objection — that preemption is routine Dillon's-Rule federalism — has no purchase against the initiative-level design. When voters have directly voted on a policy and the legislature has directly reversed them, the federalism framing collapses into the democratic-accountability framing automatically. There is no reading of home-rule doctrine under which overturning a voter-approved ballot measure is equivalent to a state legislature occupying a regulatory field.

Scharff (2018, *Georgetown Law Journal* 106: 1469) distinguishes ordinary preemption (prohibition of future local action in a domain) from hyper-preemption (nullification + enforcement teeth + foreclosure of future innovation). Sellers & Scharff (2020, *Stanford Law Review* 72: 1361) distinguish preemption of local *policies* (potentially routine federalism) from preemption of local *democratic institutions* (deficit). Initiative nullification sits at the intersection — it is hyper-preemption applied to a democratic-institutional output, the ballot.

These distinctions now inform §IV's PII construction (Depth weighting operationalizes hyper-preemption) but no longer carry the theoretical load alone. The initiative-level design embeds the normative claim structurally.

### Pre-registered predictions

1. Among voter-approved ballot initiatives 2010–2023, states where initiatives were legislatively altered experience larger declines on the policy-responsiveness indicator (primary outcome) in the 3-year post-initiative window than matched states where initiatives were implemented.
2. **The effect attenuates moving from the responsiveness indicator → observed-outcomes meso-category → aggregate SDI 2.0**, because the aggregate index is dominated by structural electoral features that do not respond on 3-year timescales. This attenuation pattern is itself a prediction of the mechanism — uniform effects across outcome levels would be suspicious.
3. **The effect is concentrated in severity-3 cases** (pure nullifications) relative to severity-1 cases (minor alterations). If the 30 altered initiatives are weighted toward minor alterations, the binary specification attenuates to zero while the ordinal and severity-restricted specifications remain significant.
4. The effect is larger in home-rule states, consistent with the hyper-preemption mechanism's requirement that there be meaningful municipal authority to override.
5. The broader state-year mediation story (Result 2) corroborates the initiative-level finding: PII predicts SDI decline within stable Republican trifectas.

A null finding on the responsiveness indicator would be the strongest possible failure signal — it would indicate the democratic-accountability story is wrong and the preemption → decline link runs through non-voter channels.

### Tautology handling

SDI 2.0 is the primary outcome source (54-indicator electoral-democracy measure), not the 116-indicator broader variant that includes preemption indicators as inputs. Robustness: drop any SDI 2.0 indicator with >0.3 correlation to PII at the state-year level.

## III. Core Results

### Result 1 (PRIMARY) — Initiative-Level Matched DiD with Nested Outcomes

**Sample.** The universe of voter-approved ballot initiatives in US states, 2010–2023, from Ballotpedia's legislative-alterations catalog. Expected n ≈ 152: roughly 30 altered (treatment group) and 122 implemented as passed (control group). Exact counts and severity distribution depend on month-1 data quality audit.

**Unit of analysis.** The initiative-state-year event, not the state-year.

**Treatment specifications (four, run in parallel):**

1. **Binary primary:** altered (any severity) vs. implemented
2. **Ordinal robustness:** 0 = implemented, 1/2/3 = alteration severity
3. **Severity ≥ 2 only:** drops minor-alteration cases
4. **Severity 3 only:** pure nullifications (Missouri HB 1194 type)

**Outcome specifications — nested hierarchy, sharpest to broadest:**

1. **PRIMARY: policy-responsiveness indicator** extracted from SDI 2.0's disaggregated data release. This is the one indicator the mechanism directly predicts should move. Theoretically pure test.
2. **Robustness 1: observed-outcomes meso-category** of SDI 2.0 (responsiveness + turnout disparities + wait times).
3. **Robustness 2: aggregate SDI 2.0 latent score.** Maximally attenuated by structural electoral components. If the effect survives here, the paper has the strongest possible version of the claim. If not, that is not a failure — it is evidence that the effect is localized to the responsiveness channel, which is what the theory predicts.
4. **Robustness 3: Caughey & Warshaw (2016, *AJPS*) state policy liberalism** as out-of-SDI corroboration via Harvard Dataverse release.

**Which outcome is primary is determined by the Gate 2 power simulation, not chosen post hoc.** See §VIII.

**Method.** Matched difference-in-differences via coarsened exact matching (Iacus, King & Porro 2012, *Political Analysis* 20(1): 1–24). For each altered initiative, match to implemented initiatives with similar (i) state pre-period SDI level and 3-year trend, (ii) initiative subject domain, (iii) passage margin (quartile), (iv) trifecta status at time of initiative, (v) urban population share. Estimate the difference in 3-year post-initiative outcome change between altered-initiative and matched implemented-initiative states.

**Specification:**

$$
\Delta Y_{is} = \alpha + \beta \cdot \text{Altered}_{is} + \gamma'Z_{is} + \varepsilon_{is}
$$

where *i* indexes the initiative, *s* is the host state, ΔY is the 3-year post-minus-pre outcome change (using whichever outcome level Gate 2 selects), Altered is the treatment indicator, and Z contains matching covariates.

**Primary inference: Cameron, Gelbach & Miller (2008, *REStat* 90(3): 414–427) wild cluster bootstrap** via `fwildclusterboot` in R. State-clustered SEs with ≤20 unique treated states systematically understate uncertainty; wild cluster bootstrap is the standard fix for small-cluster settings.

**Primary robustness: initiative-level synthetic-control meta-analysis.** For each altered initiative, construct a per-event synthetic control from the pool of implemented-initiative states, matched on pre-initiative outcome trajectory and covariates. Estimate per-event treatment effect. Pool via `metafor` random-effects meta-analysis (REML). Convergence with matched DiD is the robustness criterion.

**Sensitivity battery:**

- **Cinelli & Hazlett (2020) robustness values** for the matched DiD coefficient
- **Drop-state sensitivity (leave-one-state-out):** drop each treated state in turn and re-estimate; report the full distribution of coefficients. If the headline result disappears when Missouri or Florida is dropped, that goes in the paper.
- **Randomization inference:** 10,000 placebo treatment reassignments within matched pairs; exact p-value from where the actual estimate falls in the placebo distribution. Sidesteps clustering assumptions entirely.
- **Leave-one-out at the initiative level:** drop each altered initiative, re-estimate pool
- **Alternative matching specifications** (Mahalanobis, propensity-score)
- **Alternative event-window lengths** (2-year, 5-year)
- **Within-state-only specification** (states with both altered and implemented initiatives in different subject domains)

**What it answers.** Does direct legislative override of voter-expressed policy preferences produce measurable democratic decline relative to the counterfactual of implementation, and does the effect attenuate appropriately as the outcome broadens?

**Failure modes:**

- All outcome levels show null effects at empirical λ → democratic-accountability framing fails; paper falls back to v4.1 mediation story
- Effect holds only when Florida or Missouri is included → drop-state sensitivity flags this; paper reframes around the handful of driving cases rather than the average effect
- Ballotpedia data muddy → month-1 audit catches this; paper reverts to v4.1
- Severity coding reveals the 30 altered cases are mostly minor alterations → paper restricts to severity ≥ 2 and acknowledges the binary-specification attenuation

### Result 2 (SUPPORTING CONTEXT) — Blackwell et al. (2025) Panel CDE

Unchanged from v4.1/v5. Blackwell, Glynn, Hilbig & Phillips (2025) panel CDE on SDI 2.0, pure N=250 LawAtlas panel (2019–2023), with within-Republican-trifecta subsample as primary robustness, two-way Mundlak CRE as supporting specification, and Cinelli-Hazlett / mediational E-values / medsens for sensitivity.

Framed as broader-context mediation evidence that triangulates the initiative-level result at a different level of analysis.

### Result 3 (INDEPENDENT CORROBORATION) — SC Meta-Analysis on Judicial Reversals

Unchanged from v4.1/v5. Per-event synthetic control matched on pre-period SDI trajectory, trifecta history, PII, demographics. Rubin-style random-effects meta-analysis via `metafor` REML. Parallel secondary: TWFE "any reversal" binary event study. Honest fallback: if month-1 power simulation shows minimum detectable effect > 0.3 SD, downgrade to descriptive plausibility check.

Key cases: *City of Columbus v. Ohio* (2022), Colorado firearms preemption repeal (2021), *City of Houston v. Texas* HB 2127 (Travis County 2023 strike-down → Third Court of Appeals July 2025 reversal on standing).

## IV. Data

### A. Ballotpedia Voter-Initiative Catalog (PRIMARY)

Ballotpedia's "Legislative alterations of ballot initiatives" catalog, covering voter-approved state-level initiatives 2010–2023. Expected ~152 initiatives: ~30 altered, ~122 implemented.

**Month-1 data quality audit + coding reliability protocol (Gate 1 — hardened in v5.2).** 4-day manual review (extended from v5.1's 3 days to accommodate the two-coder protocol) of the 152 initiatives.

**Primary audit tasks:**

1. Clean treated/control distinction
2. Alteration-mechanism documentation (legislative override, weakening amendment, implementation preemption)
3. Subject-domain matches to LawAtlas preemption categories
4. Passage margin and pre-period state covariates available for matching
5. Severity coding on a quantitative 1–3 scale (see rubric below)

**Quantitative severity rubric (pre-registered on OSF before coding begins).**

**Severity 3 — Full nullification.** At least one of:
- Original voter-approved policy explicitly repealed or voided by statute
- Legislature zeros out implementation funding or prohibits enforcement
- Voter-approved policy is functionally unavailable to the intended beneficiary population

**Severity 2 — Substantial weakening.** At least one of:
- Legislature reduces covered population by ≥25% from voter-approved scope
- Legislature delays implementation by ≥12 months beyond voter-approved timeline
- Legislature reduces policy magnitude (funding, coverage, benefit level) by ≥25%
- Legislature introduces sunset provision absent from voter-approved version
- Legislature adds work requirements, means tests, or benefit filters not in voter-approved version

**Severity 1 — Minor alteration.** Alterations that meet none of the above (procedural amendments, technical corrections, administrative process updates, minor funding adjustments <25% from voter-approved level).

**Every threshold is binary or quantitative.** No "major," no "substantial," no "significant."

**Coding protocol:**

- **Coder 1:** lead author
- **Coder 2:** research assistant blinded to hypothesis and to Coder 1's codings. Given rubric, statutory language, and Ballotpedia descriptions; *not* given SDI outcome data
- **Borderline-case rule:** any case plausibly codable at two adjacent severity levels is coded at the *lower* level (conservative default, biases against the hypothesis)
- **Weighted Cohen's κ** computed on the ordinal 1–3 scale
- **Disagreement adjudication:** third blinded adjudicator (ideally a preemption-law subject-matter expert) sees both rationales but not identities and decides based on rubric + statute. Fallback if no expert available: automatic conservative default to the lower severity
- **LLM mechanical third check:** Claude Opus 4.6 or equivalent at temperature=0, prompted with rubric and statutory text. Reports κ across all three coders (Coder 1 × Coder 2 × LLM) as an additional reliability check

**Gate 1 pass conditions (v5.2):**

1. ≥25 cleanly-coded altered initiatives with documented alteration mechanisms and severity codes
2. ≥15 altered initiatives at severity ≥ 2
3. ≥100 cleanly-coded implemented initiatives with covariate data
4. **Weighted Cohen's κ ≥ 0.70** between Coder 1 and Coder 2 (Landis & Koch 1977 "good agreement" threshold; Hallgren 2012 for modern guidance)

**Gate 1 fallback logic:**

- **0.60 ≤ κ < 0.70:** coders meet, revise ambiguous rubric items, re-code disagreements. Second κ calculation required before proceeding.
- **κ < 0.60:** abandon ordinal severity specification entirely. Fall back to binary altered-vs-implemented with only the pre-registered severity-3 "full nullification" subset as robustness (the one level with the cleanest statutory threshold). Still a publishable paper, narrower.
- **Data quality fail** (insufficient altered initiatives, missing covariates, severity distribution dominated by severity-1): fall back to v4.1 architecture with Result 3 as mechanism test. **Not a paper failure.**

**Public codebook (OSF release at publication).** Every coded case gets a one-paragraph justification citing (i) voter-approved initiative text, (ii) specific statutory alteration language, (iii) rubric element(s) triggered, (iv) adjudication notes. Enables external replication and challenge.

**Robustness across alternative rubric thresholds.** Run the primary analysis under three pre-registered severity rubrics: canonical (25% threshold), stricter (40% threshold), looser (15% threshold). Report all three.

### B. Preemption Intensity Index (PII)

Unchanged from v4.1. LawAtlas primary source (August 2019 – December 2024, 10 current domains), with:

$$
PII_{st} = \sum_{d=1}^{D_t} [\text{Breadth}_d \cdot \text{Depth}_d \cdot \mathbb{1}(\text{Ceiling}_d) \cdot \text{Enforce}_{st}]
$$

Depth ∈ {0,1,2,3} operationalizes the Scharff (2018) hyper-preemption distinction. Enforce multiplier (1.0–1.5) codes AG enforcement activity against local non-compliance. Descriptive statistics report effective within-state PII standard deviation and within-R-trifecta PII standard deviation.

PII is secondary to the initiative-level treatment variable in Result 1 but remains the primary explanatory variable in Result 2.

### C. State Democracy Index 2.0 (Grumbach & Bitton 2024) — Nested Outcomes

Single latent electoral-democracy dimension, 54 indicators, MCMC Bayesian factor analysis, 2000–2023, 50 states minus Nebraska. Indicators group into four meso-categories: gerrymandering, cost-of-voting/eligibility, electoral integrity, observed democratic outcomes.

**v5.1 uses SDI 2.0 at three nesting levels for Result 1:**

1. **Responsiveness indicator** alone — extracted from the disaggregated indicator release. Primary outcome candidate.
2. **Observed-outcomes meso-category** — responsiveness + turnout disparities + wait times. Second-narrowest specification.
3. **Aggregate latent score** — broadest specification, subject to maximum attenuation.

The Democracy Policy Lab's indicator-level data release supports this decomposition directly. Gate 2 power simulation (§VIII) selects which level becomes primary.

### D. Judicial Reversal Dataset (hand-coded, new)

~40–80 state supreme court and intermediate appellate preemption decisions 2010–2023. Sources: Brennan Center State Court Report, Giffords Law Center tracker, Westlaw "preemption AND home rule" filtered by state supreme court. Feeds Result 3.

### E. Political Controls

From Correlates of State Policy Project v2.6 (Grossmann, Jordan & McCrain): trifecta status/duration/party, Squire legislative professionalism (2024 update), Berry et al. citizen/government ideology, Shor-McCarty polarization, home-rule/Dillon's classification (NLC), urban population share.

ALEC model-bill penetration (2019 "Copy, Paste, Legislate" investigation) enters only as sensitivity-analysis variable — bad control if included as primary.

### F. Out-of-SDI Corroboration: Caughey-Warshaw Policy Liberalism

Caughey & Warshaw (2016, *AJPS* 60(4): 899–913) state policy liberalism latent factor, Harvard Dataverse release. Used as Robustness 3 in the Result 1 nested outcomes hierarchy — tests whether the initiative-level effect shows up in a measure of democratic performance that does not share SDI 2.0's construction choices.

## V. Identification Strategy

### A. Initiative-Level Matched DiD (Primary — Result 1)

Unit: initiative-state-year event. Coarsened exact matching (Iacus, King & Porro 2012) on pre-period state outcome level and 3-year trend, initiative subject, passage margin, trifecta status, urban population share. Specification estimates the difference in post-initiative outcome change between altered and matched implemented cases.

**Primary inference:** Cameron, Gelbach & Miller (2008) wild cluster bootstrap via `fwildclusterboot`. Designed for small-number-of-clusters settings where standard state-clustered SEs understate uncertainty.

**Why this design is stronger than the state-year panel approach.** The treated and control groups are both initiative-passing states — both have revealed preferences for policy change through the same mechanism. The comparison is "states where the legislature overturned voter preferences" vs. "states where the legislature did not overturn voter preferences," holding constant that voters expressed those preferences. This eliminates the "aggressive preemptors are different from non-preemptors" selection problem that haunts every observational preemption study.

**Identification assumption.** Conditional on the matching covariates, selection into altered vs. implemented is as-if random with respect to post-period outcome trajectory. Testable via pre-period parallel trends.

### B. Synthetic-Control Meta-Analysis at Initiative Level (Primary Robustness — Result 1)

For each altered initiative, construct a state-specific synthetic control from the pool of implemented-initiative states. Match on pre-initiative outcome trajectory and covariates. Per-event effects pooled via `metafor` REML. Complements the matched DiD by relaxing exact-matching and allowing flexible donor-pool construction per event.

### C. Blackwell et al. (2025) Panel CDE (Supporting Context — Result 2)

Unchanged from v4.1. Pure N=250 LawAtlas panel, doubly robust semiparametric ACDE estimator, within-R-trifecta subsample as primary robustness, Mundlak CRE as supporting specification.

### D. SC Meta-Analysis on Judicial Reversals (Independent Corroboration — Result 3)

Unchanged from v4.1. Per-event synthetic control matched on pre-period SDI, trifecta history, PII, demographics. REML random-effects pooling via `metafor`.

### E. Threats to Identification (Result 1 primary focus)

1. **Selection into alteration.** Altered initiatives may differ from implemented ones in unmeasured ways (controversy, corporate opposition, implementation complexity). Partially addressed via matching on subject and passage margin. Identifying assumption tested via pre-period parallel trends.
2. **Ballotpedia coding consistency.** Gate 1 audit addresses this.
3. **Within-state autocorrelation.** Some states (Florida, Missouri, Nebraska) appear multiple times in the treatment group. With ≤20 unique treated states, state-clustered SEs understate uncertainty. **Wild cluster bootstrap** as primary inference; **drop-state sensitivity** as primary robustness; **randomization inference** as non-parametric backup. If the paper's headline result depends on one or two specific states, that is disclosed directly rather than hidden in standard-error calculations.
4. **Asymmetric treatment intensity.** The 30 altered initiatives include both severity-3 nullifications and severity-1 minor alterations. Binary specification attenuates toward zero if minor alterations dominate. **Four severity-based specifications** run in parallel; effect concentration in severity-3 cases is a confirming finding, not a failure.
5. **Sticky macro-index attenuation.** SDI 2.0 aggregate is dominated by structural electoral features (voter ID, gerrymandering) that do not move on 3-year timescales. **Nested outcomes hierarchy** addresses this directly; Gate 2 power simulation selects the primary outcome level rather than picking post hoc.
6. **3-year event window.** Alternative 2-year and 5-year windows as robustness.
7. **SDI tautology.** Drop any SDI 2.0 indicator with >0.3 correlation to PII. Also drop voter-access indicators that might mechanically respond to felon re-enfranchisement preemption cases.
8. **Reverse causality.** Outcome trajectory at time of initiative might predict whether alteration occurs. Match on pre-period outcome level and trend to block this path.

## VI. Case Vignettes

### A. Missouri HB 1194 and the Minimum Wage (Primary Vignette — ~400 words)

The exemplar case for the initiative-level design and the canonical severity-3 nullification. In 2015, St. Louis passed a municipal minimum-wage ordinance raising local wages from $7.65 to $11 over three years. Kansas City followed. Both were enabled by Missouri's home-rule doctrine for charter cities. In 2017, the Missouri legislature passed HB 1194, which preempted any municipal minimum wage above the state floor and explicitly retroactively voided the St. Louis and Kansas City ordinances. Approximately 35,000 St. Louis workers saw their minimum wages reduced from $10/hour back to $7.70 within weeks.

**What makes it the exemplar.** Missouri voters had demonstrated clear support for higher minimum wages — in November 2018, 62% of Missouri voters approved Proposition B, raising the state minimum wage incrementally. The voters who benefited from the St. Louis/KC ordinances were the same voters who later passed Prop B. Yet the legislature, between the local ordinances and the statewide initiative, chose override. This is not routine federalism — it is documented legislative suppression of voter-expressed policy preferences, corroborated by the voter majority that subsequently enacted the same policy through a different channel.

**Role in the paper.** Missouri HB 1194 sits at the center of the initiative-level design: it is one of the ~30 altered cases (severity 3), it has a clean matched counterfactual in Arizona (Prop 206 minimum wage implemented 2016), and it illustrates all three theoretical mechanisms (nullification of existing ordinances, chilling of future local action, democratic-accountability deficit). It also serves as one of the empirical calibration cases for the Gate 2 power simulation — measuring pre/post changes in Missouri's responsiveness indicator, meso-category, and aggregate SDI provides an empirical λ estimate for the attenuation modeling.

### B. Florida §790.33 and HB 1417 (~400 words)

The v4.1 Florida vignette, now functioning as illustration of the state-year mediation story (Result 2). §790.33 firearms preemption with personal penalties for local officials (*Fried v. DeSantis* 2021) illustrates hyper-preemption with enforcement teeth. HB 1417 (2023, 46 ordinances across 35 jurisdictions preempted per NLIHC) illustrates breadth.

Florida is not itself an "altered voter initiative" case in the core sense (though SB 7066 on Amendment 4 felon re-enfranchisement is), so Florida's role is now to illustrate the broader mediation story that Result 2 tests at the state-year level.

## VII. Harmonization Contingency

Less critical in v5/v5.1. The primary Result 1 design does not depend on the harmonized 2010–2023 panel; it uses initiative-level data that exists independently of LawAtlas. Harmonization matters only for Result 2 (the supporting-context Blackwell CDE).

Month 1 pilot: 50 NLC 2017–2018 bills re-coded against LawAtlas protocol. κ > 0.6 → proceed with harmonization for Result 2 robustness. κ ≤ 0.6 → Result 2 runs on pure N=250 panel. Either way, Result 1 is unaffected.

## VIII. Execution Plan (Four Go/No-Go Gates)

### Month 1 — Foundations

**Gate 1 — Ballotpedia data quality audit + severity coding reliability (v5.2).** 4-day manual review of the 152 voter-approved initiatives. Two blinded coders, weighted Cohen's κ on ordinal 1–3 severity scale, pre-registered quantitative rubric, conservative-default borderline rule, LLM mechanical third check, expert adjudication of disagreements. Full protocol in §IV.A.

- **Pass:** ≥25 cleanly-coded altered initiatives with documented alteration mechanisms; ≥15 of those at severity ≥ 2; ≥100 cleanly-coded implemented initiatives with covariate data; **weighted κ ≥ 0.70** between the two human coders. Proceed with v5.2 initiative-level design.
- **Conditional (0.60 ≤ κ < 0.70):** revise rubric, re-code disagreements, recompute κ. If second κ ≥ 0.70, proceed. If not, fall back to κ < 0.60 protocol.
- **κ < 0.60 fail:** abandon ordinal severity specification; run binary altered-vs-implemented with only severity-3 subset as robustness. Still a publishable paper, narrower.
- **Data quality fail** (insufficient altered initiatives, missing covariates, severity distribution dominated by severity-1): fall back to v4.1 architecture. **Not a paper failure.**

**Gate 2 — Outcome-selection power simulation (rewritten in v5.1).** This is no longer a single go/no-go. It is an outcome-selection procedure that produces both the power analysis and the pre-registered choice of primary outcome.

*Procedure:*

1. **Model the attenuation DGP explicitly.** For each candidate outcome Y ∈ {responsiveness indicator, meso-category, aggregate SDI}:

   $$Y_{it} = \lambda_Y \cdot Y_{it}^{\text{responsiveness channel}} + (1 - \lambda_Y) \cdot Y_{it}^{\text{other}}$$

   where λ_Y is the share of variance in outcome Y attributable to the responsiveness channel. λ = 1 for the responsiveness indicator by construction; λ ≈ 0.5 (plausible) for the meso-category; λ ≈ 0.15 (plausible) for the aggregate.
2. **Calibrate λ empirically from known severity-3 shocks.** Primary calibration case: Missouri HB 1194 (2017). Measure pre/post changes in Missouri's responsiveness indicator, meso-category, and aggregate SDI separately. The ratio of aggregate change to responsiveness change is an empirical λ estimate. Repeat for 2–3 additional severity-3 cases identified in Gate 1. Use empirical λ̂ estimates rather than theoretical bounds.
3. **Simulate the full matched DiD pipeline** (CEM matching, wild cluster bootstrap inference) under λ × true-effect grids:
    - λ ∈ {0.05, 0.10, 0.15, 0.20, 0.30, 0.50, 1.00}
    - true responsiveness-channel effect ∈ {0.1, 0.2, 0.3, 0.5 SD}
    - n_treated ∈ {25, 30, 35}
4. **Report three power curves**, one per candidate outcome level, as functions of (λ, true effect, treated-n).
5. **Select primary outcome by decision rule:**
    - If MDE at λ̂ ≤ 0.15 SD on **responsiveness indicator** → responsiveness indicator is primary, meso-category is robustness
    - Else if MDE ≤ 0.15 SD on **meso-category** → meso-category is primary, aggregate is robustness
    - Else if MDE ≤ 0.20 SD on **aggregate SDI** → aggregate is primary (unlikely given empirical attenuation)
    - Else → abandon initiative-level architecture, revert to v4.1
6. **Pre-register the selected primary outcome on OSF** before any real-data analysis. This locks in the outcome-selection logic and prevents post hoc specification search.

**Output:** a 7×4×3 power matrix (λ × effect × outcome), empirical λ̂ estimates from 2–3 calibration cases, and a pre-registered primary outcome specification.

**Gate 3 — Power simulation for Result 3 (unchanged from v4.1).** Judicial reversal SC meta-analysis. Pass: MDE ≤ 0.3 SD. Fail: Result 3 downgrades to descriptive plausibility check.

**Gate 4 — Harmonization κ pilot (optional).** Only relevant for Result 2 robustness.

### Months 2–4 — Core estimations

- Result 1: Ballotpedia coding + matched DiD (four severity specifications × selected primary outcome) + SC meta-analysis at initiative level + wild cluster bootstrap + drop-state sensitivity + randomization inference
- Result 2: Blackwell 2025 CDE on state-year panel + within-R subsample + Mundlak CRE
- Result 3: Judicial reversal SC meta-analysis (or descriptive fallback)
- Sensitivity battery across all three

### Months 5–6 — Write-up

- Draft with Result 1 (initiative DiD) in lead position
- Missouri HB 1194 primary vignette + Florida secondary
- Nested-outcomes hierarchy presented as a feature, not a defense
- Appendix battery

### Month 7 — Pre-registration and revision

- OSF pre-registration for confirmatory specifications (already lodged in Gate 2 for primary outcome)
- Internal review
- Submission-ready draft

**Target submission: month 8.** Target venue: *AJPS* or *JOP* first, *SPPQ* as fallback.

## IX. Appendix Battery

- **State-year Blackwell CDE full results** (Result 2 expanded if Result 1 becomes the load-bearing contribution)
- **Borusyak-Jaravel-Spiess + Synthetic DiD** (total-effect robustness for judicial reversal secondary)
- **Acharya-Blackwell-Sen sequential g-estimation** (mediation robustness for Result 2)
- **VanderWeele-Vansteelandt-Robins interventional effects**
- **Oster δ-bounds** (alongside primary Cinelli-Hazlett)
- **Heterogeneous initiative effects** (altered-vs-implemented × home-rule × subject domain × passage margin × severity)
- **Demographic composition of nullified-initiative cities** (ACS weighted)
- **Temporal clustering of preemption waves**
- **Eviction Lab placebo** (for Florida tenant-protection preemption)
- **Florida §790.33 Fried v. DeSantis process trace**
- **Power simulation output** (full 7×4×3 power matrix, λ̂ calibration from severity-3 cases)

## X. Future Work (Separate Papers)

1. **Municipal bond yield placebo.** Separate paper.
2. **Full three-case MSSD process tracing** (Florida + Oklahoma + Indiana). Companion qualitative piece.
3. **Harmonized 2010–2023 panel** as standalone data contribution.
4. **Administrative preemption** — state agency rulemaking.
5. **Additional economic placebos** — minimum wage, PM2.5.
6. **Initiative survival analysis** — time-to-alteration as a hazard model. Separate methodological paper.

## XI. Expected Contributions

1. **First causal test of voter-initiative nullification as a driver of democratic decline.** The initiative-level matched DiD with severity coding and nested outcomes hierarchy is a novel design for the preemption literature.
2. **Two new public datasets:** the Ballotpedia-LawAtlas initiative crosswalk with severity-coded alteration-mechanism coding, and the judicial-reversal coding for preemption challenges 2010–2023.
3. **Mechanism specification for Grumbach's finding.** Shows *how* Republican control drives backsliding — preemption-driven override of voter-expressed policy preferences, corroborated at the state-year level.
4. **A replicable Preemption Intensity Index** operationalizing the Scharff (2018) hyper-preemption distinction.
5. **Methodological demonstration** of nested-outcomes power-simulation outcome-selection for macro-index-vulnerable research designs. This approach is generalizable to other settings where the available outcome measure is a factor-model aggregate of heterogeneous indicators.
6. **Methodological demonstration** of the Blackwell et al. (2025) panel CDE framework in a substantive application (Result 2).

## XII. Pre-Registration Plan

**Pre-registered in Gate 2 (before any real-data analysis):**
1. Primary outcome for Result 1 (responsiveness indicator, meso-category, or aggregate — whichever is selected by the power-simulation decision rule)
2. Primary severity specification (binary, ordinal, severity ≥ 2, or severity 3 only)

**Confirmatory (OSF pre-registered before final analyses):**

1. Initiative-level matched DiD on pre-registered primary outcome × primary severity spec (Result 1)
2. SC meta-analysis at initiative level (Result 1 robustness)
3. Blackwell et al. (2025) ACDE with within-R-trifecta subsample (Result 2)
4. SC meta-analysis on judicial reversals (Result 3, or descriptive fallback per Gate 3)

**Exploratory** (flagged in the paper):

- Non-primary outcome levels and severity specifications
- Meso-category decomposition
- Heterogeneous-effects interactions
- Vignettes
- Appendix robustness

## XIII. Anticipated Critiques and Responses

1. **"State preemption is routine federalism under Dillon's Rule."** Response: *The initiative-level design makes this objection disappear.* Voter-approved initiatives that are legislatively overturned are not routine federalism under any reading.
2. **"Altered vs. implemented initiatives are not comparable."** Response: matched on subject, passage margin, pre-period state characteristics; within-state-only robustness; pre-period parallel trends testing.
3. **"Ballotpedia coding is inconsistent."** Response: Gate 1 audit with severity coding and hard go/no-go. Fall-back to v4.1 if the audit fails.
4. **"n ≈ 30 altered initiatives is small."** Response: (i) matched DiD on n=152 total has more leverage than a state-year panel of 250, (ii) SC meta-analysis pools per-event estimates, (iii) wild cluster bootstrap handles small-cluster inference, (iv) leave-one-out and drop-state sensitivity catch influential cases.
5. **"Binary treatment masks dose-response."** Response: severity coding (1–3 scale) in Gate 1 enables four specifications; effect concentration in severity-3 cases is confirming, not disconfirming.
6. **"Your severity coding is subjective — you could be subconsciously coding borderline cases to concentrate effects in the severity ≥ 2 specification."** Response: v5.2 strips subjectivity through a seven-part defense. (i) Quantitative thresholds (≥25% reduction in covered population, ≥12-month delay, ≥25% reduction in policy magnitude) replace interpretive language like "major carve-out" or "substantial weakening." Every threshold is binary or quantitative, pre-registered on OSF before coding begins. (ii) Borderline cases between severity levels are coded at the *lower* level by pre-registered rule — biases against finding severity ≥ 2 effects, so a positive result is more credible, not less. (iii) Two blinded coders (Coder 2 blinded to hypothesis and to Coder 1's codings) with weighted Cohen's κ ≥ 0.70 threshold in Gate 1; if κ falls below, rubric is revised and re-coded, or we fall back to binary altered-vs-implemented. (iv) Third blinded expert adjudicator for disagreements. (v) LLM mechanical third check at temperature=0 as a reproducible baseline. (vi) Pre-registered robustness across canonical (25%), stricter (40%), and looser (15%) rubric thresholds. (vii) Public codebook on OSF with per-case audit trail. Items (i)–(iii) alone are sufficient to defuse the critique.
7. **"Aggregate SDI 2.0 is too sticky to register single-initiative shocks."** Response: exactly — that is why the nested outcomes hierarchy makes the responsiveness indicator primary and the aggregate a robustness. Gate 2 power simulation selects the primary outcome based on empirical λ calibration, not author preference. The attenuation pattern across outcome levels becomes evidence for the mechanism rather than against it.
8. **"State-clustered SEs with ≤20 treated states understate uncertainty."** Response: wild cluster bootstrap (Cameron, Gelbach & Miller 2008) as primary inference; randomization inference as non-parametric check.
9. **"Headline result might be driven by one or two states."** Response: drop-state sensitivity reports the full distribution of coefficients under leave-one-state-out. If the result is fragile, that goes in the paper; if robust, the concern is put to rest.
10. **"Mediation in observational panels requires sequential ignorability."** Response: addressed in Result 2 (Blackwell 2025 requires parallel trends, not full SI). Result 1 does not require a mediation interpretation at all.
11. **"SDI indicators are mechanically correlated with preemption."** Response: SDI 2.0 primary, not broader variant. Correlation-drop robustness. Voter-access indicators dropped if they mechanically respond to felon re-enfranchisement cases.
12. **"Contribution over Grumbach?"** Response: Grumbach tests horse-race alternatives for what drives SDI decline. This paper identifies a specific causal channel — voter-override preemption — and tests it at the event level with a quasi-experimental design Grumbach does not use.

---

## Key Citations

### Core theoretical / substantive

- Grumbach, Jacob M. 2023. "Laboratories of Democratic Backsliding." *APSR* 117(3): 967–984.
- Grumbach, Jacob M. 2022. *Laboratories Against Democracy*. Princeton University Press.
- Grumbach, Jacob M. and Francesca Bitton. 2024. *State Democracy Index 2.0 Report*. Democracy Policy Lab, UC Berkeley Goldman School of Public Policy.
- Hicks, William D., Carol S. Weissert, Jeffrey Swanson, et al. 2018. "Home Rule Be Damned." *PS: Political Science & Politics* 51(1): 26–38.
- Riverstone-Newell, Lori. 2017. "The Rise of State Preemption Laws." *Publius* 47(3): 403–425.
- **Scharff, Erin Adele. 2018. "Hyper Preemption: A Reordering of the State-Local Relationship?" *Georgetown Law Journal* 106: 1469.**
- Schragger, Richard C. 2018. "The Attack on American Cities." *Texas Law Review* 96: 1163.
- **Sellers, Jefferey M. and Erin A. Scharff. 2020. "Preempting Politics: State Power and Local Democracy." *Stanford Law Review* 72: 1361.**
- Hertel-Fernandez, Alexander. 2019. *State Capture*. Oxford University Press.

### Methodology — Initiative-Level Design (v5.1 primary)

- **Iacus, Stefano M., Gary King, and Giuseppe Porro. 2012.** "Causal Inference Without Balance Checking: Coarsened Exact Matching." *Political Analysis* 20(1): 1–24. **[CEM matching for Result 1.]**
- **Abadie, Alberto, Alexis Diamond, and Jens Hainmueller. 2010.** "Synthetic Control Methods for Comparative Case Studies." *JASA* 105(490): 493–505. **[SC meta-analysis.]**
- Abadie, Alberto. 2021. "Using Synthetic Controls: Feasibility, Data Requirements, and Methodological Aspects." *JEL* 59(2): 391–425.
- **Viechtbauer, Wolfgang. 2010.** "Conducting Meta-Analyses in R with the metafor Package." *Journal of Statistical Software* 36(3): 1–48. **[`metafor` random-effects pooling.]**
- **Cameron, A. Colin, Jonah B. Gelbach, and Douglas L. Miller. 2008.** "Bootstrap-Based Improvements for Inference with Clustered Errors." *Review of Economics and Statistics* 90(3): 414–427. **[Wild cluster bootstrap for small-cluster inference, v5.1 addition.]**
- Cinelli, Carlos and Chad Hazlett. 2020. "Making Sense of Sensitivity: Extending Omitted Variable Bias." *JRSS-B* 82(1): 39–67.
- **Caughey, Devin and Christopher Warshaw. 2016.** "The Dynamics of State Policy Liberalism, 1936–2014." *AJPS* 60(4): 899–913. **[Out-of-SDI corroboration outcome, v5.1 addition.]**
- **Landis, J. Richard, and Gary G. Koch. 1977.** "The Measurement of Observer Agreement for Categorical Data." *Biometrics* 33(1): 159–174. **[Cohen's κ "good agreement" threshold (κ ≥ 0.70) for Gate 1 coding reliability, v5.2 addition.]**
- **Hallgren, Kevin A. 2012.** "Computing Inter-Rater Reliability for Observational Data: An Overview and Tutorial." *Tutorials in Quantitative Methods for Psychology* 8(1): 23–34. **[Modern guidance on inter-rater reliability computation, v5.2 addition.]**

### Methodology — State-Year Mediation (Result 2, supporting)

- **Blackwell, Matthew, Adam Glynn, Hanno Hilbig, and Connor Phillips. 2025.** "Estimating Controlled Direct Effects with Panel Data." *JRSS-A* advance access qnaf042.
- Wooldridge, Jeffrey M. 2021. "Two-Way Fixed Effects, the Two-Way Mundlak Regression." SSRN #3906345.
- Imai, Kosuke and In Song Kim. 2019. "When Should We Use Unit Fixed Effects Regression Models?" *AJPS* 63(2): 467–490.
- Smith, Louisa H. and Tyler J. VanderWeele. 2019. "Mediational E-values." *Epidemiology* 30(6): 835–837.
- Imai, Kosuke, Luke Keele, and Dustin Tingley. 2010. "A General Approach to Causal Mediation Analysis." *Psychological Methods* 15(4): 309–334.

### Appendix robustness methodology

- Acharya, Avidit, Matthew Blackwell, and Maya Sen. 2016. "Explaining Causal Findings Without Bias." *APSR* 110(3): 512–529.
- VanderWeele, Tyler J., Stijn Vansteelandt, and James M. Robins. 2014. "Effect Decomposition in the Presence of an Exposure-Induced Mediator-Outcome Confounder." *Epidemiology* 25(2): 300–306.
- Borusyak, Kirill, Xavier Jaravel, and Jann Spiess. 2024. "Revisiting Event Study Designs." *Review of Economic Studies* 91(6): 3253–3285.
- Arkhangelsky, Dmitry, Susan Athey, et al. 2021. "Synthetic Difference-in-Differences." *AER* 111(12): 4088–4118.
- Callaway, Brantly and Pedro H.C. Sant'Anna. 2021. "Difference-in-Differences with Multiple Time Periods." *Journal of Econometrics* 225(2): 200–230.
- Oster, Emily. 2019. "Unobservable Selection and Coefficient Stability." *JBES* 37(2): 187–204.

### Data sources

- **Ballotpedia "Legislative alterations of ballot initiatives":** https://ballotpedia.org/Legislative_alterations_of_ballot_initiatives
- LawAtlas State Preemption Project: https://lawatlas.org/datasets/preemption-project
- State Democracy Index 2.0 (indicator-level release): https://democracypolicylab.berkeley.edu/state-democracy-index/
- Caughey & Warshaw State Policy Liberalism (Harvard Dataverse)
- Correlates of State Policy Project v2.6 (Grossmann, Jordan & McCrain): https://ippsr.msu.edu/public-policy/correlates-state-policy
- State Court Report (Brennan Center)
- Giffords Law Center Preemption Tracker
- "Copy, Paste, Legislate" dataset (USA Today / Arizona Republic / CPI 2019)
- NLC 2017 and 2018 "City Rights in an Era of Preemption" reports (contingent)
- Eviction Lab: https://evictionlab.org/get-the-data/ (appendix placebo only)
