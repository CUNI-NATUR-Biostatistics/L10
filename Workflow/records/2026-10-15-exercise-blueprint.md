# L10 exercise blueprint

## Metadata and authoring gate

- Week: L10, Tvar rozdělení, transformace a nelinearita
- Date: 2026-10-15 (Europe/Prague)
- Author: Claude (Claude Code, Opus 5.5), working with Ondřej Mottl
- Presentation dependency: Ondřej Mottl explicitly approved the final L10 presentation (Stage 5) on 2026-10-15. Presentation PR #3 and PollsLive render PR #4 are merged.
- Branch: `lesson/l10-exercises`, created with explicit authorization on 2026-10-15
- Base: updated `main`, `1aeb62d`
- Human plan approval: Ondřej Mottl provisionally approved revision 3 on 2026-10-15 ("lets try to see how it will look. We may change it later"). The draft may change after he sees it; finished-exercise approval remains separate.
- Status: finished exercise explicitly approved by Ondřej Mottl on 2026-10-15; not yet committed or merged.

## Plan revision history

- Revision 1 (2026-10-15): nine core tasks on the Galápagos species–area data, with a closing transfer to `trees`.
- Ondřej Mottl, 2026-10-15:
  - the closing task uses `trees`;
  - build on the presentation's transformation gallery rather than repeat the island analysis.
- Revision 2 (2026-10-15): six real datasets, one per gallery card.
- Ondřej Mottl, 2026-10-15: make it simpler, use data generation, and do not limit the examples to those in the presentation.
- Revision 3 (this plan):
  - students simulate data with a known truth in new biological situations;
  - they transform the data and check whether the model recovers the truth;
  - one real dataset (`trees`) closes the practical;
  - no data files and no packages.
- Revision 4 (2026-12-02): a complete rewrite focused on checking the requirements of the linear model, on real ecological data. It supersedes the task plan of revision 3; see the section Revision 4 (2026-12-02) at the end of this record.
- Revision 5 (2026-12-02): islands first and last, all six outcomes covered, no custom function; it supersedes revision 4. See the section Revision 5 at the end of this record.

## Intended use

- Teacher-led route: 120-minute practical. Core tasks L10-U01 to L10-U07 in order (renumbered on 2026-11-30, see the addendum), interleaved with short explanation pauses.
- Self-study route: the same script run top to bottom. Each task has `Zadání`, an expected result and two staged hints.
- Core direct-work budget:
  - Current author estimate (2026-11-30): about 79 minutes for U01–U07, about 86–100 minutes scaled to a novice group (target 85–95 under `exercises.md`); see the addendum.
  - History: about 85 minutes (author) after the first trim; the independent reviewer estimated 105–125 minutes for a typical novice group before it and 95–110 minutes after it, with the larvae task (then U07) still in the core route.
  - The larvae task has been moved to the optional bank (now N06), as the recorded fallback prescribed. A timed novice trial is still needed.
- The metabolism block is split into U05 (shape and candidates) and U06 (exponent), so each task has one goal.
- Optional-practice scale: 12 tasks, about 105 minutes across later sessions (N06 larvae added).

## Design idea

When students generate the data themselves, they know the truth, so every transformation and model can be checked against it:

- a bell made by adding small influences versus a right tail made by multiplying them;
- a log transform that returns the bell they started from;
- a fitted exponent compared with the 0.75 they built in;
- an estimated optimum compared with 24 °C.

This makes the lesson's causal story visible and removes data-import overhead. The biological situations are new: none is the islands, the mammal masses or the presentation's gallery examples. Every simulated block is labelled `simulovaná data` in the script. The closing task returns to real measurements (`trees`), where the truth is unknown and only biology and diagnostics can guide the choice.

New R functions for generating data, introduced in the first worked example with their meaning:

- `set.seed()`: the same random numbers for everyone, so expected results can be checked;
- `rnorm()`: values from a normal bell, with a given mean and SD;
- `runif()`: evenly spread values between a minimum and a maximum (introduced before U05);
- `exp()`: the inverse of `log()`.

## Data probe (R 4.5.1, `--vanilla`)

- Every simulation uses the course seed `set.seed(seed = 900723)` (`student-facing-r.md`), reset immediately before each block, so the blocks are independent of run order.
- Results are reproducible in R ≥ 3.6 (default random-number generator), and the script states expected results as approximate values.
- The leaf sample is 120 rather than 100. With the course seed, the n = 100 draw gave residual skewness 0.57 and Shapiro–Wilk p = 0.056, which blurs the task's intended contrast. N02 shows the test's sample-size dependence explicitly.

| Task | Simulation (synthetic) | Key numbers |
| --- | --- | --- |
| U01 | Plant height `rnorm(n = 200, mean = 30, sd = 5)` cm. Fish mass `exp(x = rnorm(n = 200, mean = log(x = 50), sd = 0.8))` g | Height: mean 30.23, median 29.90, skewness 0.16. Mass: 5.9–453 g; mean 68.9, median 49.2; skewness 3.00 |
| U02 | Same fish mass: g → kg and z-score | kg range 0.006–0.453. The skewness coefficient stays 3.00. The z-score has mean 4.3e-17 (effectively 0) and SD 1; the heaviest fish has z = 6.05 |
| U03 | Same fish mass: `sqrt()` and `log()` | Skewness 1.49 after the square root and 0.16 after the log. The mean of `log(mass)` is 3.948, against log(50) = 3.912; back-transformed 51.8 g. Shapiro–Wilk p < 0,001 for mass and 0.53 for log mass |
| U04 | Leaf area `exp(x = rnorm(n = 120, mean = log(x = 20), sd = 0.9))` cm². Dry mass = 5 + 0.4 × area + `rnorm(n = 120, sd = 3)` mg | Skewness 3.61 for the predictor, 3.20 for the response, 0.25 for the residuals. Shapiro–Wilk p < 0,001 for the response and 0.56 for the residuals. Slope 0.408 (truth 0.4) |
| U05–U06 | Body mass `exp(x = runif(n = 80, min = log(x = 0.01), max = log(x = 100)))` kg. Metabolic rate = 3 × mass^0.75 × `exp(x = rnorm(n = 80, sd = 0.3))` W (about ±30 % scatter) | For the line, mean residuals by fitted quartile are −2.40, −1.59, +0.72, +3.28, and the SD rises from 0.16 to 14.7 (a fan). AIC: line 557.5 versus quadratic 550.3 (same response); the quadratic keeps the fan. Log–log: exponent 0.743 (95% CI 0.719–0.766, contains 0.75); exp(intercept) = 3.00; ×1.67 per doubling; log–log AIC 26.1 is not comparable |
| N06 (was U07) | Temperature `runif(n = 60, min = 10, max = 35)` °C. Growth = −12 + 2.4 t − 0.05 t² + `rnorm(n = 60, sd = 1.5)` mg per day | The line and the log–log model both leave an arch; the quadratic leaves a band. AIC: line 296.6 versus quadratic 218.3. Optimum 23.7 °C (truth 24) |
| U07 (was U08) | Real data: `trees` (base R; Ryan, Joiner & Ryan 1976), 31 black cherry trees, converted to cm, m and m³ (0.0283 m³ per ft³) | Volume 0.29–2.18 m³; mean 0.85, median 0.68; skewness 1.01. The line leaves a U-shaped residual pattern (+0.040, +0.005, −0.098, +0.028 m³). AIC: quadratic −53.5 versus line −39.4. Log–log residuals form a band. Exponent 2.20 (95% CI 2.02–2.38), which just excludes 2; ×4.6 per doubling |

## Outcomes-to-task map

Weekly outcomes from `_internal/osnova_lekci.md` (L10):

1. Describe distribution shape and judge whether it matters for the linear model.
2. Distinguish linear from shape-changing transformations.
3. Recognise nonlinearity and propose a simple solution.
4. Compare several biologically plausible functional forms.
5. Explain how a transformation changes interpretation.

| Task | Heading | Student action | Outcomes | Min |
| --- | --- | --- | --- | ---: |
| L10-U01 | Sčítání, nebo násobení? | Worked examples generate plant height (a sum of small influences) and fish mass (a product of influences). The student draws a histogram and both Q–Q plots, compares mean and median, and describes both shapes in words | 1 | 10 |
| L10-U02 | Mění se tvar, když měníme jednotky? | The student converts fish mass to kg (checking the range) and to z-scores by the formula (`scale()` explained but not required), draws a histogram of the z-scores, and checks mean 0 and SD 1 | 2 | 8 |
| L10-U03 | Které transformace mění tvar? | A worked example shows `log()` on doublings, `exp()` and `log(0)`. The student takes the square root and log of fish mass, draws a Q–Q plot of the log, compares mean(log) with log(50), back-transforms with `exp()`, and says which transformations changed the shape | 2 | 9 |
| L10-U04 | Co musí být normální? | Supplied leaf simulation; Shapiro–Wilk explained before use. The student draws histograms of predictor and response, fits `mod_listy`, draws a histogram and Q–Q plot of the residuals, runs `shapiro.test()` on the response and the residuals, and states what the model needs | 1 | 12 |
| L10-U05 | Kolikrát víc energie spotřebuje dvakrát těžší zvíře? | Supplied metabolism simulation; `runif()` and `I()` explained before use. The student draws the scatterplot, fits the line and reads its residuals, writes the claims of the quadratic and log–log candidates before fitting, fits the quadratic, and compares AIC for the line and quadratic only (note: residual histogram and Q–Q plot are in U04 and U06; no intervals or bands because models are compared) | 3, 4 | 11 |
| L10-U06 | Najde model exponent, který jsme zadali? | The student draws the log–log scatterplot, fits `mod_metab_mocninny`, draws its residual plot, residual histogram and Q–Q plot, checks that the CI contains 0.75, interprets 2^b, and back-transforms the intercept | 3, 5 | 10 |
| L10-U07 (was U08) | Jak rychle roste objem dřeva s průměrem kmene? (closing) | Real `trees`; conversion factors, the independence statement (one row = one tree, selection not documented, judged from data collection) and the geometric hint are given. The student states an expectation first, converts units, draws a histogram, a scatterplot and the line's residual plot, compares the quadratic by AIC (no intervals or bands), fits the log–log model with its residual plot and residual histogram, counts trees above 4/n in Cook's distance for the line and the log–log model, reads the exponent with its 95% CI and SE, interprets it against 2 and 2^b, and writes a conditional conclusion with one limitation | 1–5 | 19 |
| L10-N06 (was U07, optional since 2026-11-30) | Má růst larev teplotní optimum? | Supplied larvae simulation; the parabola is written with β₀, β₁, β₂ and the vertex −β₁/(2·β₂) is given before the task. The student fits the line, the quadratic and the log–log model with residual plots, compares AIC for the line and quadratic, and computes the optimum | 3, 4 | (11) |

Core total: about 79 minutes (author estimate, 10 + 8 + 9 + 12 + 11 + 10 + 19), about 86–100 minutes scaled to a novice group (ratio of the reviewer's 95–110 to the author's 87 minutes in the earlier round). The larvae task (11 minutes) is no longer counted.

Main typing bottleneck: U07. Every simulation in the script (core and optional) is supplied as executable code in a worked example, at the author's request, so students never write simulation code and spend their time on models, diagnostics and interpretation.

## Assumed knowledge and prerequisite refreshers

- R already established (L01–L09):
  - vectors and `c()`, `data.frame()`, `$`, indexing `x[2]` and `x[2, ]` (L03–L04);
  - `mean()`, `median()`, `sd()`, `range()`, `hist()`, `plot()`, `abline()`;
  - `lm()`, `coef()`, `confint()`, `fitted()`, `residuals()`, `qqnorm()`/`qqline()`, `AIC()`, `predict()`;
  - `rep()` (L09);
  - the Code > Comment/Uncomment Lines shortcut.

  `set.seed()` appeared once in L08 and is explained again here.
- New in L10 exercises (explained at first use): `set.seed()`, `rnorm()`, `runif()`, `log()`, `exp()`, `sqrt()`, `scale()` (explicit formula first), `I()` in a formula, `shapiro.test()` as a complement to the Q–Q plot, and, in optional tasks only, `rpois()` and `0:12`/`length()`.
- Statistics: residual plots (L03), Q–Q plot, p-value (L05), candidate models and the AIC same-response rule (L09); L10 concepts from the approved skripta and deck.
- Prerequisite refresher: a short skippable block on reading a residual plot (band, fan, arch) and the AIC rule. It is permanent, marked as skippable, and no task needs objects created inside it.

## Data and dependencies

- Simulated data are generated in the script with the course seed and labelled as synthetic. The biological parameters are plausible but invented: the exponent 0.75 follows the known metabolic scaling, but the coefficient 3 and the noise levels are illustrative.
- Real data: `trees`, preloaded in base R `datasets`, with its source in one line. Its documentation notes that "Girth" is actually diameter.
- Packages: none. Files: only `cviceni.R`. Setup is download, save and open; no `data` folder or RStudio Project is needed.
- Release metadata: `website-release.yml` already lists `Exercises/cviceni.R`, and the README student section already links the script. The island CSV remains listed as lesson data for the written materials.
- Observational units, stated at each first use: a plant or fish (U01–U03), a leaf (U04), an animal (U05–U06), a tree (U07) and, in the optional bank, a larva (N06).
- No internet, GUI-only or private-helper dependence, and no `par()`.
- Core objects:
  - `vec_vyska_rostlin`, `vec_hmotnost_ryb`, `vec_hmotnost_kg`, `vec_hmotnost_z`, `vec_hmotnost_odmocnina`, `vec_hmotnost_log`;
  - `data_listy`, `mod_listy`;
  - `data_metabolismus`, `mod_metab_primka`, `mod_metab_kvadraticky`, `mod_metab_mocninny`;
  - `data_tresne`, `mod_tresne_primka`, `mod_tresne_kvadraticky`, `mod_tresne_mocninny`;
  - optional N06 objects: `data_larvy`, `mod_larvy_primka`, `mod_larvy_kvadraticky`, `mod_larvy_log`.

## Optional practice plan

Each optional task uses named core objects or data simulated by a supplied worked example placed directly before it. No core object is overwritten; N09 works on a copy of `data_larvy`. Since 2026-11-30 the larvae task N06 itself creates `data_larvy` and the larvae models, and N09, N11 and N12 build on it.

| ID | Purpose | Requires | Min |
| --- | --- | --- | ---: |
| L10-N01 | How much can a histogram of 20 values mislead? The same bell recipe at n = 20 and n = 2 000 | none | 7 |
| L10-N02 | Normality test and sample size: one mildly skewed recipe at n = 20 (p = 0.21) and n = 2 000 (p < 0,001) | none | 8 |
| L10-N03 | Skewness coefficient (skripta Extra) for the bell (0.16), fish mass (3.00) and log fish mass (0.16); descriptive only, no threshold | U01–U03 | 6 |
| L10-N04 | Bacterial growth over 12 hours: `log(pocet_bunek) ~ hodina` gives 41.8 % per hour (CI 39.9–43.8 %; truth 41.9 %) | none | 10 |
| L10-N05 | Counts with zeros (`rpois(n = 100, lambda = 1)`, 36 empty traps): why `log()` fails and what `sqrt()` does (skewness 1.68 → 0.07) | none | 9 |
| L10-N06 (was U07) | Larvae temperature optimum: line, quadratic and log–log model; AIC 296.6 versus 218.3 (line and quadratic only); optimum 23.7 °C (truth 24); the logarithm cannot create a peak | none (own worked example) | 11 |
| L10-N07 (was N06) | Change the truth: regenerate the U05 recipe with exponent 1; the estimate is 0.993 (CI 0.969–1.016) | U05 recipe | 7 |
| L10-N08 (was N07) | Typical versus mean value after back-transformation: `exp(mean(log(mass)))` = 51.8 g, against the median of 49.2 g and the mean of 68.9 g | U01 | 6 |
| L10-N09 (was N08) | Centring inside a model: temperature centred at 20 °C; the intercept becomes the growth at 20 °C (16.23 mg per day); the quadratic coefficient and fitted values are unchanged | N06 | 8 |
| L10-N10 (was N09) | Trees with height added: exponents 1.98 (CI 1.83–2.14) and 1.12 (CI 0.70–1.54), versus geometric 2 and 1. This explains why the U07 exponent is just above 2 | U07 | 10 |
| L10-N11 (was N10) | Correct four misleading conclusions with evidence from U02, U04, U05 and N06 | U02, U04, U05, N06 outputs | 10 |
| L10-N12 (was N11) | Extrapolation: the larvae quadratic gives a prediction of −12.9 mg per day at 0 °C and −19.7 at 50 °C | N06 | 6 |

Purposes:

- Repetition: N03, N08.
- Transfer: N04, N05, N06, N10.
- Integrated challenges: N07, N09.
- Debugging or reflection: N01, N02, N11, N12.

## Teacher facilitation (internal only; not in the public script)

Short explanation pauses:

- 4 min before U01: what simulation is and why a seed matters.
- 3 min before U04: residuals, not the response, carry the assumption.
- 4 min before U05: candidates first, AIC only on the same response.
- 3 min before U07: there is no known truth now.

Discussion time:

- 5 min after U04: "what must be normal".
- 4 min after U07: compare the trees with U05–U06 (which transformation fits which biology). Whether a logarithm can create an optimum is now the optional task N06.

The remaining minutes go to recovery.

## Out of scope

- Probability-distribution theory: `rnorm()` and `runif()` are used as recipes, and `rpois()` appears only in N05.
- Box-Cox and data-driven transformation searches.
- Choosing a transformation from p-values.
- How the Shapiro–Wilk statistic is calculated.
- `log(x + 1)` and count models (L12).
- Repeated measures (L11).
- `nls()`, splines, GAMs and polynomials above second order.
- Bias-corrected back-transformation.
- Simulation-based inference (repeating a simulation many times).

## Risks

- **Simulation syntax is new in exercises.** A single worked example introduces `set.seed()`, `rnorm()` and `exp()`, and later recipes reuse the same pattern.
- **Different R versions could change random numbers.** Mitigations:
  - default RNG since R 3.6;
  - expected results are stated approximately;
  - the conclusions do not depend on the exact value.
- **"Data I made myself" may feel artificial.** Answered by the closing real-data task, and by framing: simulation shows what each transformation does when we know the truth.
- **Core-route length.** The reviewer's novice estimate exceeds the budget; see "Intended use" for the trim already made and the fallback.
- **Trees again.** L09 used conifer allometry. `trees` is a different dataset with a different question and an a priori geometric expectation. The author chose `trees` on 2026-10-15.

## Validation and review record

### First draft (2026-10-15)

- **Parse and clean session:** passed (R 4.5.1, `--vanilla`, empty temporary directory, null graphics device).
- **Reference harness:**
  - all 18 tasks were solved in an untracked harness in the session scratchpad, outside the repository;
  - the supplied simulations are identical to the harness objects;
  - 32 diagnostic PNGs were generated and the key residual plots inspected.
- **UTF-8 and pattern checks:** passed.

### Independent exercise review (2026-10-15)

A separate read-only subagent followed `.ai/agents/exercise-reviewer.md`. Model: Sonnet at medium effort, a capable general model for a complete-exercise review.

The reviewer:

- independently re-ran every simulation and the `trees` models;
- confirmed every tested expected value and the first-use coverage;
- found no leaked solutions, teacher cues or out-of-scope concepts.

Verdict: ready for human review conditionally, with one medium finding and eight low findings. All were resolved:

1. **Medium, core-route timing.** The reviewer's novice estimate was 105–125 minutes.
   - U02 no longer asks for a kg histogram; students check the range instead.
   - U07 predictions moved to the new optional task N11 (extrapolation).
   - U08 compares the quadratic by AIC without its own residual plot.
   - The re-estimate and the fallback are recorded under "Intended use".
2. **Low.** The U05 noise wording now says "zhruba o třicet procent".
3. **Low.** All `log()`/`exp()` calls in recipes and code are written with named arguments (`log(x = 50)`, `exp(x = rnorm(...))`).
4. **Low.** All seeds switched to the course seed 900723. Every expected value was regenerated, and the leaf sample was raised to 120 (see "Data probe").
5. **Low.** U02 now explains e-notation ("e-17 znamená × 10^-17").
6. **Low.** N04 now explains `0:12`, `rep(each = 3)` and `length()`.
7. **Low.** N08 wording was clarified ("kopii tabulky data_larvy pod názvem data_larvy_centrovane").
8. **Low.** The U08 expected result states that the CI just excludes 2 and points to the interpretation; N09 resolves this with height.
9. **Low.** Blueprint inconsistencies (task numbering, review status) were corrected in this revision.

### Revalidation after the revisions

- **Parse, encoding and clean session:** passed again (UTF-8 without BOM, no CR).
- **Reference harness:**
  - rerun with seed 900723 and n = 120;
  - the supplied objects are identical to the harness;
  - every numeric claim in the expected results was compared with the harness output and matches. One mismatch found during this check (the N05 empty-trap count) was corrected to 36.
- **Hint constructions:** run as written (optimum, extrapolation, N04, N06, N08).
- **Plots:** the new-seed diagnostics were re-inspected. The leaf residual Q–Q plot lies on the line; the metabolism line and quadratic fan out; log–log gives a band; the larvae line and log model show an arch.
- **Structure and patterns:** 19 unique task IDs with complete anatomy; no prohibited patterns; no line longer than 80 characters.
- **Timing:** author estimate about 87 minutes; no novice trial.

### Remaining gaps

- No timed novice trial.
- RStudio GUI actions (Comment/Uncomment, the Plots arrows, Session > Restart) were not exercised interactively.
- The course URL in the script is the post-release path and cannot be checked before release.

### Reviewer re-check of the revisions (2026-10-15)

The same read-only reviewer re-ran all simulations with seed 900723.

- **Numbers:** every expected value matches, including N02, N04, N05 (36), N06, N08 and N11.
- **Corrections:** all nine findings are resolved, and the edited tasks (U02, U07, U08, N08, N11) read coherently.
- **Verdict:** ready for human review.

Notes:

- **Shared seed.** Because every block uses the same seed, the plant heights and the log fish masses come from the same random numbers, so their shapes and skewness are identical. This is now stated as a learning point in the U03 expected result and in N03.
- **Line lengths.** The reviewer flagged lines 685, 718 and 869 as too long. Counted in characters they are 77–79; the reviewer's count was in bytes, inflated by diacritics. The longest line is 79 characters.
- **Timing.** The reviewer's novice estimate after the trim is 95–110 minutes, against the author's 87. The timing therefore remains unresolved until a timed novice trial, with the U07 fallback recorded under "Intended use".

The final parse and clean-session run passed after these comment-only edits.

### Author review: task-field order (Ondřej Mottl, 2026-10-15)

- **Request:** hints should come before the expected result. Ondřej Mottl asked for this fix in L10 only and will handle the earlier lessons in a separate agent session.
- **Change:** every task now reads Zadání → Vaše řešení → Nápověda 1 → Nápověda 2 → Očekávaný výsledek → Interpretace. A stuck student now reaches both hints before seeing the answer.
- **Scope:** all 19 tasks were reordered by script. The set of lines is unchanged, and no text referred to the old order.
- **Validation:** parse and clean-session run passed.
- **Open course-wide follow-up:** `exercises.md` (which lists the fields in the old order without mandating it), the `_L-template` exercise, and L06–L09 still use the old order. They are outside this branch.

### Author review: supplied simulations (Ondřej Mottl, 2026-10-15)

- **Request:** data simulation should always be written in advance; students should not write it themselves.
- **Change:** every simulation is now executable code in a worked example, labelled as simulated data, with the course seed. That covers:
  - core: plant height, fish mass, leaves, metabolism and larvae;
  - optional: N01 (two bell samples), N02 (two mildly skewed samples), N04 (bacteria), N05 (beetle counts) and N06 (metabolism with exponent 1, as `data_metabolismus_iso`).
- **Task wording:** each affected task now starts from the named object ("Pracujte s … z ukázky"). The steps and hints that asked students to type `set.seed()` or a recipe were removed or rewritten. U03 now refers to the fish recipe as "v ukázce před U01".
- **Values:** the recipes and seeds are unchanged, so every expected value is unchanged. This was confirmed from the objects the sourced script creates: fish, N01–N02, N04–N06, the U03 log mean, and the shared random draws of plants and fish.
- **Validation:**
  - parse and clean session passed;
  - 12 seeded simulation blocks, all `set.seed(seed = 900723)`;
  - 19 tasks in the new field order;
  - no prohibited patterns; no line longer than 80 characters.
- **Not repeated:** independent review, because only the location of the generation code and task wording changed. The reviewer can recheck on request.

### Human review

- Approver: Ondřej Mottl
- Date: 2026-10-15
- Decision: approved ("i approve the excercise"). This is the finished-exercise approval, separate from the provisional plan approval. It covers the worksheet as it stands after the two author-review changes (task-field order and supplied simulations).
- Requested revisions: none beyond the two author-review changes recorded above.
- Noted at approval:
  - the independent reviewer did not recheck the last change (supplied simulations), which moved code and rewrote task wording without changing any value;
  - the core-route timing is still unmeasured in a novice group; the U07 fallback stands.

## Pre-teaching review 2026-11-30

Source: independent exercise review of the pre-teaching week; the course owner (Ondřej Mottl) approved fixing all findings on 2026-11-30 and applying the recorded timing fallback. The historical sections above keep the original task IDs; the mapping below applies from this date.

### Task-ID mapping (old to new)

| Old | New | Note |
| --- | --- | --- |
| U01–U06 | U01–U06 | unchanged |
| U07 (larvae) | N06 | moved to the optional bank, section „Má růst larev teplotní optimum?“ after N05 |
| U08 (trees) | U07 | closing task; core route is now U01–U07 |
| N01–N05 | N01–N05 | unchanged |
| N06 (exponent 1) | N07 | |
| N07 (typical value) | N08 | |
| N08 (centring) | N09 | builds on N06 |
| N09 (trees and height) | N10 | builds on U07 |
| N10 (corrections) | N11 | evidence from U02, U04, U05 and N06 |
| N11 (extrapolation) | N12 | builds on N06 |

Every optional task that uses larvae objects (N09, N11, N12) now comes after N06 and names the dependency in its `Zadání`; the introduction of `Úlohy navíc` states it. The ranges in „Jak se skriptem pracovat“ now read U01–U07 and N01–N12; the closing pointer reads „U01–U03, U04, U05–U06 a U07“.

### Changes

- **Timing (decision):** larvae task out of the core route (see mapping).
- **U07 (trees):**
  - independence statement in the L09 wording (one row = one tree; selection not documented, so treated as independent; judged from data collection, not from a graph);
  - Cook's distance as a callback („z dřívějších lekcí“) with the 4/n line, for the line and the log–log model: 1 tree above 4/n for the line (the thickest tree, row 31, Cook 0.89), none for the log–log model (maximum 0.08);
  - residual histogram of the log–log model (the model that is interpreted); the line's residual check stays a residual plot only, because its purpose there is to show the arch;
  - SE of the exponent from `summary()` next to the CI (0.090);
  - AIC-comparison note (no intervals or bands, models are compared);
  - limitation names „souvislost, ne příčinnost“ in the expected result;
  - interpretation adds a question on why the thickest tree loses its influence after the log transform.
- **U06:** residual histogram added to the steps and the expected result (range about −0.8 to 0.6, roughly symmetric).
- **U05 and N06:** one sentence that residual plots here show only the shape of the relationship (histogram and Q–Q plot are in U04 and U06), and the AIC note (no coefficient intervals or bands).
- **Header:** restart instruction now „Potom spusťte skript znovu shora dolů, včetně ukázek a svých řešení.“; the uncommenting bullet (the script has no commented skeletons) replaced by a statement that „Ukázka“ blocks are ready code to run; Cook's distance added to the list of known topics.
- **U01:** „chvosty rozdělení“ defined (krajní části rozdělení; dlouhý chvost vpravo) directly after the fish recipe, before the first use in `Zadání`.
- **Nápověda 2 (no complete runnable code):** U03, N04, N08 (old N07), N09 (old N08) rewritten as descriptions that keep the function names; N06 and N12 hints reworded likewise, and the trees hint now describes the assembly of `data_tresne` instead of showing the call.
- **N12 (old N11):** „predikce“ for the new temperatures (`Zadání` verb „vypočítejte predikci“, interpretation „predikcím“); fitted values stay „odhadnuté hodnoty“.
- **N08 (old N07):** „aritmetického průměru“ replaced by „průměru“ (68,9 g named).
- **Notation (owner decision 4):** the parabola in N06 is written odezva = β₀ + β₁ × x + β₂ × x², with the R rows `(Intercept)`, `teplota_c` and `I(teplota_c^2)`, vertex x = −β₁ / (2 × β₂); the hints use β₁ and β₂. The power law appears in the script only in words (exponent = slope of `log(objem_m3) ~ log(prumer_cm)`), so the β/`c·A^z` note was not added.
- **Terminology audit** of touched text against `terminology.md`: odezva, prediktor, interval spolehlivosti, standardní chyba (SE), residuum, odhadnutá hodnota, predikce, chvosty rozdělení, příčinnost, nelinearita; no listed avoided form found.

### Standing practices (trees task)

- `plot_residual_histogram`: applied (U06, U07); the line's check in U07 and the plots in U05 and N06 are shape-only, with the sentence stating why.
- `check_independence_from_design`: applied (U07).
- Cook's distance: applied (U07), callback to earlier lessons.
- `report_standard_error`: applied for the exponent (U07); `report_confidence_interval` applied (U06, U07); omitted with a stated reason where models are compared (U05, N06, U07 step 5).

### Validation (2026-11-30, R 4.6.2, `--vanilla`)

- Clean run: the edited script copied to a scratch folder and run with `Rscript --vanilla cviceni.R`: exit code 0, empty standard error, no warnings.
- UTF-8 without a byte-order mark, no replacement characters, no CR, no line over 80 characters; no `par()`, `library()`, `setwd()`, `attach()`, `View()` or `T`/`F`.
- Reference harness (untracked, in the session scratchpad): all core and optional tasks re-solved from the sourced script; 77 numeric checks of the stated expected results, 77 passed. New or changed values:
  - trees: Cook above 4/n = 1 for the line (the thickest tree, 0.888), 0 for the log–log model (maximum 0.080); residuals of the log–log model −0.206 to 0.248 (histogram counts 1, 6, 8, 13, 1, 2); exponent 2.200, SE 0.0898, CI 2.016–2.384; 2^exponent 4.59;
  - U06 residuals −0.81 to 0.63, histogram counts 1, 1, 4, 11, 20, 24, 15, 3, 1;
  - larvae (N06) AIC 296.6 and 218.3, optimum 23.73 °C; N09 intercept 16.23, N12 predictions −12.9 and −19.7.
- Hint constructions rewritten in words were assembled and run in the harness (N04 percentages, N08, N09 centring, N12 `newdata`, U03 back-conversion, N06 optimum).

### Timing

- Core U01–U07: author estimate about 79 minutes (10 + 8 + 9 + 12 + 11 + 10 + 19); the additions (U05 note, U06 histogram, U07 Cook, histogram and SE) cost about 4–5 minutes, and removing the larvae task saves 11.
- Scaled by the earlier reviewer/author ratio (1.09–1.26) the estimate for a novice group is about 86–100 minutes, so the target of 85–95 is reached in the lower part of the range and not guaranteed. No timed novice trial; internal checkpoint: students should start U07 by about minute 65.

### Not verified

- Independent re-check of this revision by a separate reviewer; RStudio GUI actions; classroom timing; visual inspection of the new histograms as images (values checked numerically only).

## Revision 4 (2026-12-02): checks of the linear model

### Request and approval

- Ondřej Mottl, 2026-12-02: „I would like if the excericses are really focused on the checking of the lm requirements. NOT about math excercises - focus on the staitsitcs AND ecology.“
- The coordinator probed candidate real datasets in R and proposed a six-task core route, a plotting helper, a five-task optional bank, one short interpretation question per transformed model, and unattended implementation with validation and independent review. Ondřej Mottl approved all five decisions as recommended („As recommended“, 2026-12-02).
- Branch: work continues on `fix/l10-define-test-power` with the other pre-teaching revisions (decision D8 of the pre-teaching review), not on a separate exercise branch.

### Design idea

Every core task trains the same workflow on a different ecological dataset: fit the model, run the five checks in order of importance (tvar vztahu, nezávislost, rozptyl, normalita, vliv), write a verdict with evidence, and, where a transformation can help, choose it from biology and check again. Each task shows a different failure. Arithmetic drills on shapes and transformations (z-scores, unit conversion, skewness coefficient, mean of logarithms, simulated exponents, centring) are removed. The checks follow the deck's importance order without numbers; the verdict words are those of the deck and the skripta (splněno, sporné, porušeno, nevíme).

### Outcomes-to-task map

Weekly outcomes (deck and skripta, 2026-12-02): 1 check the requirements after every linear model; 2 describe the distribution shape of residuals; 3 linear versus shape-changing transformations; 4 recognise a curved relationship and propose a solution; 5 compare biologically plausible shapes as candidates; 6 interpret coefficients after a transformation.

| Task | Heading | Data | What students find | Outcomes | Min |
| --- | --- | --- | --- | --- | ---: |
| L10-U01 | Jak vypadá model, který kontrolami projde? | Adélie penguins (`palmer_penguins.csv`), `hmotnost_tela_g ~ delka_kridla_mm`, n = 151 | Worked example: model and residual plot with `lowess()`. Student: histogram, Q–Q plot, Shapiro–Wilk (p 0,23), Cook with 4/n (max 0,05, 6 just above 0,026), first checklist. Independence „sporné“: both adults of each nest were measured (verified in `datasets::penguins_raw`: IDs N#A1/N#A2, 76 nests × 2 adults per year) | 1, 2 | 15 |
| (worked example) | Všechny kontrolní grafy jedním příkazem | — | `nakreslit_kontroly(model, popisek)`: the four plots of U01 as separate base plots (no `par()`), plus n, Shapiro p, max Cook, its position, 4/n and the count above it | — | (2) |
| L10-U02 | Roste objem dřeva úměrně průměru kmene? | `trees` (31 *Prunus serotina*), converted to cm, m, m³ | Line: arch, thickest tree Cook 0,89. Geometry motivates log–log: band, max Cook 0,08; exponent 2,20 (2,02–2,38). Questions: why above 2 (height grows with diameter, r = 0,52); would litres help (no, a linear transformation) | 1, 3, 4, 5, 6 | 14 |
| L10-U03 | Mají všechny postřiky stejný rozptyl? | `InsectSprays` (Beall 1942) | Fan: SD 1,7–2,5 versus 4,3–6,2; p 0,022; no arch is possible with a factor-only model. Two zero counts, `log(0)` = −Inf. Square root: residual SD 0,58 versus 0,64, p 0,68 | 1, 2, 3 | 14 |
| L10-U04 | Může jeden slon rozhodnout o celé přímce? | `MASS::mammals` (Allison & Cicchetti 1976) | Line: fan, long tails, African elephant Cook 131, also Asian elephant (3,2) and Human above 0,065. Log–log: p 0,53, max Cook 0,12 (Human); exponent 0,75 (0,69–0,81), 2^0,75 ≈ 1,68. Independence „sporné“ (related species) | 1, 2, 6 | 14 |
| L10-U05 | Kolik kuřat vlastně máme? | `ChickWeight` (Crowder & Hand 1990) | 578 rows, 50 chicks (45 weighed 12 times). Fan, slight bend, p < 0,001, max Cook 0,05. Boxplot of residuals by chick: 31 of 50 chicks have at least 80 % of residuals with one sign. Independence „porušeno“; models for repeated measures „v jedné z dalších lekcí“ | 1 | 12 |
| L10-U06 | Jak počet endemitů souvisí s plochou ostrova? (closing task, own top-level section) | `druhy_galapagy.csv`, response `pocet_endemitu` | Line: fan, Isabela Cook 107. `pocet_endemitu ~ log(plocha_km2)`: arch and fan remain, p 0,86, max Cook 0,39 (Santa Cruz). `sqrt(pocet_endemitu) ~ log(plocha_km2)`: no fan, slight bend, p 0,22, max Cook 0,19. Daphne Minor has no endemics, so log–log is impossible. Slope 0,67 (0,55–0,79); predictions about 11 (1 km²) and 42 (100 km²). Independence „sporné“ (the lecture's closing question). Two-sentence conclusion | 1, 3, 4, 5, 6 | 18 |

Core direct work: about 87 minutes of tasks plus about 5 minutes for Příprava and Připomenutí, about 92 minutes in total (target 85–95). Author estimate only; no timed novice trial. Internal checkpoint: students should start U06 by about minute 70; slower groups may skip step 5 of U06.

### Assumed knowledge

From earlier lessons: `lm()`, `residuals()`, `fitted()`, `confint()`, `predict()` with `newdata` (L04–L09), `nobs()`, `seq_along()`, `rownames()` and the Cook plot with `type = "h"` and 4/n (L09), `tapply()` and `boxplot()` with a formula (L06), `unique()` and `!=` (L05, L09), `hist()`, `qqnorm()`, `qqline()`, AIC. From the L10 lecture: the five checks, `shapiro.test()`, `log()`, `sqrt()`. New in the script and introduced in worked examples before use: `lowess()` (U01), the helper function (after U01), and `simulate()`, a `for` loop and `lattice::xyplot()` (only in the N01 worked example).

### Data and dependencies

- Files: `data/palmer_penguins.csv` (unchanged copy from L06; CC0) and `data/druhy_galapagy.csv` (lesson data; GPL via faraway). Both are listed under `resources.data` in `website-release.yml` (penguins added 2026-12-02). The provenance of both is in `data/README.md`.
- Built into R: `trees`, `InsectSprays`, `ChickWeight`, `airquality` (`datasets`) and `mammals` (`MASS`, installed with R). `lattice` (installed with R) is used for the N01 lineup. `requireNamespace()` checks with a Czech message for `MASS` and `lattice`; no installation, no `library()`.
- Sources checked against the R help pages (2026-12-02): `trees` (Meyer 1953; Ryan, Joiner & Ryan 1976; „Girth“ is the diameter at 4 ft 6 in), `InsectSprays` (Beall 1942, Biometrika 29: 243–262), `ChickWeight` (Crowder & Hand 1990), `mammals` (Weisberg 1985, selected from Allison & Cicchetti 1976, Science 194: 732–734).

### Optional practice

| Task | Content | Depends on | Min |
| --- | --- | --- | ---: |
| L10-N01 | Lineup: 9 simulated residual plots of the U02 line and the real one (`lattice`; real panel 3 from the course seed) | own worked example | 8 |
| L10-N02 | Normality test and sample size (mild skew; n = 20 p 0,21, n = 2000 p < 0,001), linked to U05 and U06 | own worked example | 7 |
| L10-N03 | Larvae temperature optimum: line and log–log leave an arch (p < 0,01), the quadratic a band (p 0,42); AIC 296,6 versus 218,3; optimum 23,7 °C | own worked example | 11 |
| L10-N04 | Ozone and temperature (`airquality`, 116 of 153 days): the logarithm removes the fan (p 0,059), but a bend and dependence between days remain | own worked example | 10 |
| L10-N05 | Correct four misleading conclusions: p 0,23 as proof of normality; deleting the elephant (slope 0,97 → 1,73, Asian elephant Cook 25); 578 chick weighings; AIC 95 versus 274 across responses | U01, U04, U05, U06 | 10 |

Removed from revision 3: U01–U06 (simulated fish, plants, leaves and metabolism; units and z-scores; mean of logarithms; exponent recovery), N01, N03–N05 and N07–N12. The trees task (old U07) became U02; the larvae task (old N06) became N03; the normality-and-sample-size task (old N02) stays N02.

### Out of scope

Models for counts and for repeated measurements (named only as later lessons, without lesson numbers), phylogenetic dependence beyond the verdict „sporné“, formal tests of heteroscedasticity, automatic removal of outliers.

### Teacher facilitation (internal only)

A short demonstration of reading the four plots after U01; a two-minute comparison of checklists in pairs after U03; the U05 boxplot discussed together, because it is the only task where the problem is invisible in the four plots. Keep the counts discussion (U03) and the repeated-measures discussion (U05) to one sentence each, because those models come later.

### Validation (2026-12-02, R 4.5.1, `--vanilla`)

- UTF-8 without a byte-order mark, no invalid characters; the file parses.
- The unfilled script, copied with both CSV files into an empty scratch folder, was sourced from a clean session without errors. A first run failed in the N01 worked example, because it used a model that exists only in a student solution; the example now fits its own line (`mod_stremcha_lineup`).
- Reference solutions (untracked harness in the session scratchpad): every core and optional task solved as the hints describe; 50 checks of the stated expected results, 50 passed.
- Prohibited patterns: no `library()`, `require()`, `install.packages()`, `setwd()`, `attach()`, `View()`, `par()`, `T`/`F`, teacher cues or „·“. Lines over 80 characters: only the three download URLs.
- Visual check (PNG): the four helper plots for the U02 line (Czech labels render; the arch and the thickest tree are obvious) and the N01 lineup (panel 3 shows the arch and the high point).
- Every function used in a task or hint was introduced in an earlier exercise or in a worked example before use.

### Review

Independent read-only review: a separate reviewer subagent with the canonical prompt `.ai/agents/exercise-reviewer.md` (Sonnet at medium effort, because it is a complete-exercise review), 2026-12-02. It re-ran the script and recomputed every stated number in R 4.5.1 (all correct), checked the penguin nest pairs and the CSV hashes, and plotted the residual plots of U02–U06. Verdict: no blocker, the owner's focus is met; not yet review-ready because of timing and hints.

Resolved, then confirmed by a focused re-check of the same reviewer:

- S1 timing: the full five-line checklist is required only for the model finally chosen in each task; rejected models get one line (problem and graph). The U03 step computing SDs per spray was removed, because the boxplot shows the spread.
- S2: Nápověda 2 of U01–U06 rewritten in prose; they name functions and arguments but no complete runnable expressions.
- S3: U03 hint warns that the lowess line of a factor-only model wobbles at the edges and says nothing about shape.
- S4: U06 step 5 states that the model predicts the square root and asks for the prediction with `interval = "prediction"`, squaring the prediction and both limits; expected about 1–32 (1 km²) and 17–77 (100 km²); the slope is described as a change on the square-root scale per unit of log area, not a multiplier.
- S5: the MASS check tells students to run it and why.
- Minor: verdicts or the main problem stated for every checked model; U05 uses the visual criterion „většina krabic neprotíná nulu“ (34 of 50 boxes) and explains the 49 weighings above the very low 4/n line (0,007); U01 adds three islands and three years and explains why the skripta say „nevíme“; U06 Nápověda 1 explains why log area alone does not reduce the spread; U06 shape verdict „sporné (mírné prohnutí)“; `website-release.yml` extras label renamed „Původ dat“.

Left as is: the β̂ characters in N03 (unchanged since the version approved in October 2026); the word „verdikt“ (used in the deck; adding it to `_internal/.ai/authoring/terminology.md` is a separate change in another repository, recommended by the reviewer). `interval = "prediction"` is new; `interval = "confidence"` was used in the L04 exercise, and the hint names the difference.

Revalidation after the fixes: UTF-8 without BOM, parses, the unfilled script sources from a clean session; reference harness 53 of 53 checks passed (including the prediction intervals, 49 above 4/n, 34 of 50 boxes, three islands and three years).

### Timing after review

- Author estimate: about 85 minutes of direct work (Příprava and Připomenutí 5, U01 14, helper 2, U02 12, U03 11, U04 12, U05 11, U06 18).
- Reviewer estimate for novices: about 105–110 minutes (9, 17, 3, 14, 14, 14, 13, 24), above the 85–95 target but within 120 minutes.
- Internal checkpoint: start U06 by about minute 80. Fallback for slow groups (teacher decision in class, not in the script): skip the prediction interval in U06 step 5 and discuss U05's boxplot together. A timed run in class is still needed.

## Revision 5 (2026-12-02): islands first, all outcomes covered, no custom function

### Request and approval

- Ondřej Mottl, 2026-12-02, on revision 4: „I am not a big fan of the custom function - student cannot use that in their own work. ALso check if this alling with the learning outcomes. It seems like a too hard swing to the other direction“, then „I would start with galapagos (they will remember them from lecture that week)“.
- The coordinator checked revision 4 against the six weekly outcomes (outcome 1 strong; 2, 5 and 6 partial; 3 weak) and proposed a rebalanced core route that starts and ends with the Galápagos islands, removes `nakreslit_kontroly()`, and moves the mammals and the sprays to the optional tasks. Ondřej Mottl approved it as recommended (2026-12-02).

### Design

Students write the four diagnostic plots by hand in U01 and then copy their own code for every later model, as in their own work. A rejected candidate needs only its residual plot and one line; the chosen model gets all four plots and the full checklist. Revision 4's validation and review apply only to revision 4; revision 5 has its own below.

### Outcomes-to-task map

| Task | Heading | Data | Content | Outcomes | Min (author) |
| --- | --- | --- | --- | --- | ---: |
| L10-U01 | Proč přímka ostrovům nestačila? | `druhy_galapagy.csv`, all species (the lecture's data) | Worked example: line and residual plot with `lowess()`. Histograms of area in km², in ha and of its logarithm (km² and ha identical counts, 29 in the first bin; the logarithm roughly symmetric); a skewed predictor alone is not the problem. Line: arch, fan, long tail, p < 0,001, Isabela Cook 113. Power law: p 0,59, max Cook 0,14 (Enderby, the only island just above 4/n = 0,13); independence „sporné“; slope 0,39 (0,30–0,47), tenfold area → 2,45× species (2,0–3,0), as in the lecture | 1, 2, 3, 4, 6 | 18 |
| L10-U02 | Jak vypadá model, který kontrolami projde? | Adélie penguins | Passing model (p 0,23, max Cook 0,05, 6 just above 0,026); independence „sporné“ (nest pairs, three islands, three years). Centring wing length: slope 32,8 g/mm unchanged, intercept −2536 g → 3701 g (penguin with the mean wing length of about 190 mm), residuals identical, so every check is unchanged | 1, 3, 6 | 12 |
| L10-U03 | Jaký tvar má vztah objemu dřeva a průměru kmene? | `trees` | Three candidates from biology and geometry: line (arch), quadratic and log–log (both bands). AIC only for line and quadratic (−39,3 vs −53,5). Both the quadratic and the log–log pass; the log–log is preferred because its slope answers the question directly. Log–log checks: p 0,63, max Cook 0,08; slope 2,20 (2,02–2,38) against 2 | 4, 5, 6, 1 | 15 |
| L10-U04 | Kolik kuřat vlastně máme? | `ChickWeight` | As in revision 4, plots written by hand | 1 | 11 |
| L10-U05 | Jak počet endemitů souvisí s plochou ostrova? (closing, own top-level section) | `druhy_galapagy.csv`, endemics | As in revision 4: three candidates, residual plots, Daphne Minor rules out the logarithm, full checks for `sqrt(pocet_endemitu) ~ log(plocha_km2)`, slope CI, predictions with prediction intervals (about 11, 1–32; 42, 17–77), conclusion | 1, 4, 5, 6 | 18 |

Core direct work: about 74 minutes of tasks plus about 5 minutes for Příprava and Připomenutí (author estimate about 79 minutes). The independent reviewer's estimate is recorded in the review section below. Internal checkpoint: start U05 by about minute 70.

### Optional practice

N01 mammals and the elephant (former U04 of revision 4), N02 insect sprays (former U03), N03 lineup on the tree line (real panel 3), N04 normality test and sample size, N05 larvae optimum, N06 misleading conclusions (statement 2 builds on N01). The ozone task is removed.

### Dependencies

As in revision 4. `MASS` is needed only for N01 and is checked there; `lattice` only for N03. No custom function.

### Validation (2026-12-02, R 4.5.1, `--vanilla`)

- UTF-8 without BOM, no invalid characters, parses; the unfilled script sources from a clean session in an empty scratch folder with both CSV files.
- Reference solutions (untracked harness): every core and optional task solved by hand-written code as the hints describe; 38 of 38 checks of the stated expected results passed.
- No `nakreslit_kontroly`, `library()`, `setwd()`, `par()`, `attach()`, `View()` or „·“. The only line over 80 characters is a download URL.
- Visual checks: the island line, the island power law and the tree quadratic residual plots were inspected as PNG and match the descriptions.

### Review of revision 5

Independent read-only review (same reviewer subagent and canonical prompt `.ai/agents/exercise-reviewer.md`, Sonnet at medium effort), 2026-12-02. It recomputed the U01–U03 values from the data (all correct) and inspected the U01 and U03 residual plots. Verdict: no blocker; all six outcomes are now trained (outcome 1 in U01–U05; 2 in U01 and the Q–Q plots; 3 in U01 and U02; 4 in U01, U03 and U05; 5 in U03 and U05; 6 in U01–U03 and U05); the balance is good.

- Resolved: U01 trimmed. The rejected line needs only the residual plot from the worked example and the Cook plot; the histogram and Q–Q plot are first written for the power law. The note on the skripta verdict „nevíme“ for penguins moved from the U02 interpretation into its expected result.
- Kept, with reasons: the U05 prediction interval stays in the core task, because the course places optional work only under „Úlohy navíc“ and the interval costs one argument; „v lekci o nejistotě“ stays (the L04 exercise used `interval = "confidence"`); „ve skriptech“ is correct Czech (*skripta* is a plural noun). The z-score is intentionally trained only in the lecture and the skripta, not in the exercise.
- Timing: the reviewer estimated about 105–110 minutes for novices before the U01 trim (Příprava 9, U01 27, U02 14, U03 18, U04 12, U05 26) and about 95–100 after it. Author estimate about 79–85. Internal checkpoint: start U05 by about minute 80. A timed run in class is still needed.
- Revalidation after the edits: clean-session source OK; 38 of 38 harness checks passed.
- Focused re-check of these edits by the same reviewer, 2026-12-02: consistent, nothing new broken; U01 about 23–24 minutes for novices; core route about 100–105 minutes, slightly above the 85–95 target but within 120. Verdict: ready for human review.

### Owner comment on revision 5 (2026-12-02)

Ondřej Mottl: „celý kontrolní seznam“ may be unclear to students; tell them where it is and separate it optically. Changed: the Připomenutí section now has three subsections (Pět kontrol, Čtyři kontrolní grafy, Kontrolní seznam); the checklist is a framed template (lines of „=“ and „-“, rows tvar vztahu, nezávislost, rozptyl, normalita, vliv with „verdikt:“ and „důkaz:“ fields and a „model:“ field) with instructions to copy it under „Vaše řešení“. „Jak se skriptem pracovat“ says where the checklist is; U01 points to „rámeček v části Kontrolní seznam na začátku skriptu“, the later tasks to „kontrolní seznam ze začátku skriptu“. Revalidated: parses and sources cleanly; 38 of 38 harness checks pass. No re-review for this owner-directed wording change.

### Human approval (revision 5)

Ondřej Mottl approved the exercise on 2026-12-02 („I approve the exercise, commit and push it“).

### Independent PR review and timing exception (2026-12-02)

The independent review of PR #10 (two reviewer subagents, opus) found two wording problems, both corrected: the U04 expected result now says „u mnoha kuřat leží většina residuí na jedné straně nuly“ (only 6 of 50 chicks have all residuals on one side; 34 of 50 boxes do not cross zero), and „Pět kontrol“ now explains why normality is the last assumption and why influence is listed last (it is not an assumption). Revalidated: clean-session source OK, 38 of 38 harness checks pass.

Timing exception, accepted by Ondřej Mottl on 2026-12-02 („As recommended“): the core route is estimated at about 100–105 minutes of direct work for novices, above the 85–95 minute target of `exercises.md` but within the 120-minute practical. It stays as it is for the first run; checkpoint: start U05 by about minute 80. After the practical on 2026-12-07, compare with the real timing and, if it is confirmed, move part of U05 (the prediction interval) or the third U03 candidate to „Úlohy navíc“.
