# L10 pre-teaching review (2026-11-30)

## Scope and decisions

- Trigger: Ondřej Mottl asked for a review of all L10 parts (learning materials, presentation, R exercise, Moodle questions) against the current instructions before teaching on 2026-12-07.
- Basis: rules changed after the L10 approvals of 2026-10-14/15 and the terminology alignment of 2026-10-21: title-image format (2026-10-19), terminology review (2026-10-20), no glossary calls in headings (2026-10-21), test power removed from L05 and a/b to L05 with β̂ from L06 (2026-10-28), standing practices (2026-11-02), bold for newly introduced terms (2026-11-06), link funkce and the L11/L12 swap (2026-11-16), L09 candidate names and „výběr prediktorů“ (2026-11-26). L09 was revised on 2026-11-23 to 2026-11-29 (five candidate models; released `L09-v1.4.0-20261129`), which changes what L10 may assume and reference. Owner preferences from the L09 review: no „·“ separators in student-facing text; answers to skripta questions in collapsed „Možná odpověď“ boxes; retrieval questions without hard mental arithmetic and with one sentence of previous-lesson context.
- Reviews: independent read-only subagents with the canonical prompts: `vision-corrector.md` for the skripta and for the deck (with the PollsLive quiz), `exercise-reviewer.md` for the exercise (clean `--vanilla` run and reference solutions of all 19 tasks), each with Sonnet at medium effort because they are complete-artifact reviews; `glossary-coverage-reviewer.md` with Haiku at low effort because it is a bounded check. The coordinator verified the main findings against source and the rendered PDFs (skripta 59 pages, rendered 2026-10-21; deck 58 slides, rendered 2026-10-26).
- Moodle: no L10 bank existed; only `moodle/knowledge/L10.yaml`, which passes `check_knowledge_file.R L10`.
- Decisions by Ondřej Mottl (2026-11-30):
  - D1: revise the PollsLive quiz (five-model evidence, one sentence of L09 context per question, easier Q1 arithmetic).
  - D2: add a Shapiro–Wilk slide to the deck.
  - D3: add a confidence band and the SE for the final power-law model.
  - D4: use β notation for model coefficients, with an extra box showing the ecological equivalent.
  - D5: exercise timing and Cook's distance as the coordinator and reviewer recommend.
  - D6: sweep all „·“ separators from the deck (and from the new quiz images); move every skripta answer into a collapsed „Možná odpověď“ box.
  - D7: a subagent drafts the L10 Moodle `sebetest` bank.
  - D8: fix all findings. Work unattended between the approval stops (skripta amendment, deck amendment, exact quiz wording), as uncommitted changes on the existing branch `fix/l10-define-test-power`; no commit, push, PR, re-activation or release without explicit request.

## Starting knowledge and prior-practice check

Derived from `_internal/moodle/knowledge/L00`–`L09.yaml`: a/b through L05, $\hat\beta_j$ in R row order from L06; histogram, box plot, mean and median for skewed data (L01); `lm()`, residual plot, residual histogram, Q–Q plot, Cook's distance with 4/n (L03, L04); SE, 95% CI and confidence band (L04); chvosty rozdělení and t with small df (L05); reference group (L06); correlated predictors and conditional interpretation (L07); interaction (L08); five candidate models with fixed names, nulový model, R², adjusted R², AIC and ΔAIC = AIC − nejnižší AIC, same response and observations, výběr prediktorů, „oblouk (nelinearita)“ in the residuals of „Posun mezi druhy“ left open for L10 (L09). Normální rozdělení is named in the L03 deck and used as the reference shape of Q–Q plots. Síla testu is not taught in L05 since 2026-10-28.

`Rscript R/check_prior_practices.R L10` (2026-11-30, before changes): 48 applied, 9 missing, 12 not triggered. Dispositions after reading:

| Practice | Skripta | Deck | Exercise |
|---|---|---|---|
| `check_independence_from_design` (L03) | applied | applied | missing → add to the trees task |
| `check_influential_observations` (L03) | applied (Cook without the 4/n callback → add) | applied | missing → add to the trees task (D5) |
| `report_effect_in_original_units` (L03) | applied | applied | false positive (U06, U08, N04 report effects in original units) |
| `report_standard_error` (L04) | weak (callback only) → SE of the final model (D3) | applied → SE on the coefficient slide (D3) | missing → SE of the exponent in the trees task; note where models are only compared |
| `show_confidence_band` (L04) | weak (regex hit „pás residuí“) → band for the final model (D3) | missing → band on slide 50 (D3) | not triggered |
| `show_groups_in_plot` (L02) | applied | applied | not applicable (no categorical predictor) |
| `state_association_not_causation` (L02) | applied | applied | missing → one phrase in the trees limitation |
| `check_predictor_correlation` (L07) | applied | not applicable (x and x² of one variable) | — |
| `consider_interaction` (L08) | applied | omitted with reason: L09 compared Posun mezi druhy with Různé sklony; slide 52 names the model | — |
| `interpret_coefficient_conditionally` (L07) | applied | not applicable (single-predictor coefficients; D is read through predictions) | — |
| `plot_residual_histogram` (L03) | applied | applied | applied in U04 only → add to U06 and the trees task, note under U05 |

`Rscript R/check_terminology.R L10`: 34 candidates. False positives: „extrémně“ (adverb), „gradient prostředí“ (ecological gradient), „aritmetický průměr“ in the skripta box (next to geometrický průměr), „vzorek“ (physical samples), „ocas“ (illustration metaphor in notes and alt text), code comments. Real: „Předpovězte výsledek/tvar“ box titles (skripta 1573, 2012; deck), „předpovídá biologie“ (skripta 2833, 3148), the review TODO in the skripta YAML header (lines 4–5).

Glossary (`glossary-coverage-reviewer.md`): no calls in headings, no unknown slugs. Missed first occurrences: z-skóre (1963), průměr (1965), šikmost (1012, 1121, 1438, 2012). Duplicate wraps within one section: `residuum` (1513 and 1619) and `sklon` (1612 and 1619) only if the `#` heading at 1617 does not start a new section; the Shrnutí wraps are in their own `#` section. Not a finding: „P-hodnota“ at the start of a sentence (1485). Course terms without a slug: mocninný vztah, standardizace, chvosty rozdělení / těžké chvosty, Shapiro–Wilkův test (exponent, log-normální and logaritmus are defined in the text or general).

## Release and PollsLive state at review time

- Latest release `L10-v1.0.0-20261015` is at `db54e70`; `main` has four more commits (harder PollsLive quiz #7/#8, terminology alignment #9, DeckTape switch). Students currently get the older materials.
- Branch `fix/l10-define-test-power` (created 2026-10-28 from `main` `300a690`, no commits) carries uncommitted edits of 2026-11-06: the „síla testu“ sentence (skripta 1608, now defined in L10, no false L05 reference) and the forward reference to L11 (GLM) and L12 (hierarchical data) in the skripta data box and the deck notes, without mentioning the swap. Both reviewers confirmed the edits. Also uncommitted: the `_brand` sync of `theme/presentation_components.scss` (smaller quiz-question headings) and `theme/brand_manifest.json`, and the re-rendered deck HTML/PDF and `docs/index.html`. The next render also pulls `_brand` `b47eb7b` (callout titles kept with their body).
- PollsLive: the activation in `_pollslive/pollslive/activation-2026-27.json` (approved 2026-10-15, input checksum `2b3f41…`) does not match the current quiz (`111a496e…`, synchronized 2026-10-26 from `300a690`; the quiz was replaced on 2026-10-19). The poll would refuse to open; a new activation PR is needed after the quiz revision (D1).

## Findings

### Skripta (`Learning_materials/skripta.qmd`)

No HIGH finding in content. L09 bridge, AIC values of the tree models, other backward references (L01–L05, L08) and the pending forward references hold.

- S1 [older] decimal point instead of decimal comma in all inline values and hidden figures (for example „1.31krát“, „0.30 až 0.47“, „10^0.389 = 2.45“, p. 53). L10 is the only skripta of L01–L10 without the `OutDec` handling.
- S2 [rule change] notation: $b$ and $c$ for model coefficients (power law ~2902–2910; „$b \cdot \ln(k)$“ 2970; „$\exp(b \cdot \Delta x)$“ 2982) instead of $\hat\beta_j$ from L06; $a$, $b$ also reused for „two positive numbers“ in the log identity (2132–2138).
- S3 [owner preference] 17 question boxes answered in the next paragraph; five collapsed answers titled „Řešení“ or „Příklad odpovědi“.
- S4 [rule change] final power-law model without a confidence band and without SE, no reason stated.
- S5 [rule change] the L09 model is called „aditivní model“ (220 caption, 1310, 1316, code comment 3088) and „Přímka (předchozí lekce)“ in the facet labels (3055, 3068, PDF p. 57) instead of „Posun mezi druhy“. Rejected part of the finding: „žádný kandidát složený z přímek“ (257–259) stays true, because L09 drew the two models without diameter as horizontal lines.
- S6 [rule change] ΔAIC from L09 not used (AIC table 2697–2718, tree comparison 3103–3137).
- S7 [rule change] Cook's distance (1478) judged only by „větší než 1“; L09 used the orientation line 4/n.
- S8 [rule change] bold: „chvosty rozdělení“ (519) is an L05 term (callback, no bold); „pákový efekt“ (1442) re-taught as new (callback to L03); „kvadratický člen“ not bold at first introduction.
- S9 [rule change] „Předpovězte výsledek / tvar“ (1573, 2012), „předpovídá biologie“ (2833, 3148).
- S10 [older] the claim that trees with fitted height 10–20 m stay overestimated (3137) rests on six trees; give the count.
- S11 [older] hard-coded 0,01 km² and 4 000 km² (2436).
- S12 [older] review TODO in the YAML header (lines 4–5).
- S13 [older] layout: box titles stranded at page bottoms (pp. 20, 53); re-render with the current `_brand`.
- S14 [older] the tree data are read three times (194, 1320, 3082).
- S15 glossary: missed first occurrences and duplicates listed above; new slugs for mocninný vztah, standardizace, chvosty rozdělení and Shapiro–Wilkův test.

### Deck (`Presentation/presentation.qmd`; slide numbers of the 58-slide render)

Opening order, six H1 dividers, title image (portrait), illustrations with AI disclosure and `GENERATED_IMAGES.md` slots hold.

- P1 [older] PollsLive activation mismatch (see above).
- P2 [rule change] quiz evidence and alt texts show three candidate models; L09 now teaches five. Keys still true.
- P3 [owner preference] Q1 needs 398,27 − 395,44 in the head; no question gives L09 context.
- P4 [rule change] „nelinearita“ only in the title-slide subtitle; heteroskedasticita never named (22 says „rozptyl roste doprava“).
- P5 [rule change] slide 15 bolds „normální rozdělení“ as new and the note says „teď dostává jméno“; the L03 deck already names it and the L10 skripta treats it as known.
- P6 [rule change] slide 52 facet „Průměr kmene (minulá lekce)“ is not tied to the L09 model name; hard-coded „10–20 m“ and „AIC 395 → 351“.
- P7 [older] Q–Q axis title cut („Teoretický kvantil normálního…“) on 22 and 46.
- P8 [older] layout: „5 000“ tick collides with the next panel (31, 34); footer runs into the slide number (9, 57); 44 last fragment near the bottom and card D taller; 40 cards with very small text.
- P9 [rule change] bold at first introduction missing for „mocninný vztah“ (40) and „centrování“ (28).
- P10 [older] notes: slide 17 „Q–Q (L03)“ (supplementary box in L03, used from L05), slide 24 „Cook z L07 a L09“ (taught since L03); L10 candidates A–E are not the L09 candidates (note).
- P11 [rule change] no Shapiro–Wilk slide although the skripta has a section and the exercise uses `shapiro.test()` six times (D2).
- P12 [rule change] no band and no SE for the final model (D3); notation for the power law (D4).
- P13 [owner preference] 72 „·“ separators on 57 source lines (option cards, statistics lines, footers, card titles, facet labels).

### Exercise (`Exercises/cviceni.R`)

No HIGH finding. Clean `--vanilla` run (exit 0, no warnings); all 19 tasks solved in an untracked harness; every expected value reproduced.

- E1 [rule change] trees task (U08): no independence statement.
- E2 [rule change] no Cook's distance anywhere (line model: one tree above 4/n, Cook ≈ 0,89; log–log: none).
- E3 [rule change] residual histogram only in U04.
- E4 [older] timing: about 100–115 min of direct work, 127–142 min with the recorded pauses (budget 120).
- E5 [older] restart instruction (line 62) does not say to re-run the worked examples.
- E6 [older] uncommenting bullet (55–58) describes skeletons the script does not contain.
- E7 [older] Nápověda 2 gives complete runnable code in N07, N04, N08, U03.
- E8 [rule change] „chvost“ used in U01 before „chvosty rozdělení“ is defined.
- E9 [older] N11 „odhadněte“ for an extrapolated prediction.
- E10 [rule change] N07 „aritmetického průměru“ without a geometric mean.
- E11 [rule change] parabola notation a, b, c (565).
- E12 [rule change] no SE; no note that intervals are not used where models are only compared (U05, U07).

### Moodle

No L10 `sebetest` bank. The audit lists `poly_9`, `poly_9_zapocet1`, `transformaceA`, `transformaceB` for rebuilding.

## Proposed amendments (awaiting approval)

Status: proposed 2026-11-30 before drafting. Approved by Ondřej Mottl on 2026-11-30 („I approve A, B and C“): A = learning-materials amendment, B = presentation amendment, C = PollsLive integration map and exact questions; no revisions requested. The exercise approval is still open.

### Learning-materials amendment

| Section | Change | Source |
|---|---|---|
| Setup | Czech decimal comma for inline values, hidden figures and tables (as in L09); visible R output keeps R's decimal point; values inside LaTeX use `{,}`. | S1 |
| Every `box-question` | Each answer moves into a collapsed `box-result` „Možná odpověď“ (about 17 boxes); „Řešení“ (612, 1264, 1917, 2916) and „Příklad odpovědi“ (3013) retitled. Computed answers keep their hidden chunk before the box. | S3, D6 |
| „Co prozradil oblouk…“, „Stromy (předchozí lekce)“, „Návrat ke stromům“ | The L09 model named „Posun mezi druhy (aditivní model)“ at first use, then „model Posun mezi druhy“ (220, 1310, 1316, 3088, facet labels 3055/3068 „Posun mezi druhy“ and „Posun mezi druhy s logaritmem průměru“); tree data read once and reused; the 10–20 m claim gives the computed number of trees; ΔAIC of the log-diameter model. | S5, S6, S10, S14 |
| „Jak popsat tvar rozdělení slovy?“ | „chvosty rozdělení“ unbolded, as a callback to the testing lesson. | S8 |
| „Jak jeden velký ostrov ovlivní…“ | Cook's distance with the 4/n line from earlier lessons („Isabela překračuje obě hranice“); „pákový efekt“ as a brief callback to the lesson on the first line. | S7, S8 |
| „Proč výsledek testu závisí…“ | Keep the pending „síla testu“ edit; „Předpovězte výsledek“ → „Co čekáte?“. | S9 |
| „Odstraní z-skóre šikmost?“ | „Předpovězte tvar“ → „Co čekáte?“. | S9 |
| „Jak logaritmus převádí násobky…“ | Log identity with $u$ and $v$ instead of $a$ and $b$. | S2 |
| „Jaké tvary vztahu dávají biologický smysl?“ | Extreme areas computed from the data; **kvadratický člen** bold at first introduction. | S8, S11 |
| „Můžeme porovnat AIC…“ | ΔAIC column computed within each response group (AIC − nejnižší AIC ve skupině), with a callback to L09. | S6 |
| „Kolikrát víc druhů má dvakrát větší ostrov?“ | Model written as $\ln(\text{počet druhů}) = \hat\beta_0 + \hat\beta_1 \cdot \ln(\text{plocha})$ with one sentence naming the R rows; visible `summary()` coefficient table (estimate, SE, t, p) of model C before `confint()`; násobek = $2^{\hat\beta_1}$. The ecological form moves into a collapsed box „Doplňující: Jak mocninný vztah zapisují ekologové“: $S = c \cdot A^{z}$ with $c = e^{\hat\beta_0}$ (computed) and $z = \hat\beta_1$, the Rosenzweig range 0,2–0,4, and the note that $z$ is not the z-skóre. | S2, S4, D3, D4 |
| „Jak číst koeficient, když logaritmujeme jen jednu stranu?“ | General rules with $\hat\beta_1$: přírůstek $\hat\beta_1 \cdot \ln(k)$; násobek $\exp(\hat\beta_1 \cdot \Delta x)$; parabola $\hat\beta_0 + \hat\beta_1 x + \hat\beta_2 x^2$ with vertex $-\hat\beta_1 / (2\hat\beta_2)$; rule box „Jak číst koeficienty po transformaci“ uses $\hat\beta_1$. | S2, D4 |
| „Jak rychle roste počet druhů s plochou ostrova?“ | New figure: islands on logarithmic axes with model C back-transformed by `exp()` and its 95% band (`predict(..., interval = "confidence")`, visible code); text: the band describes the typical number of species at a given area, so most islands lie outside it (count computed), and after `exp()` it is wider for larger islands. | S4, D3 |
| „Pomohl logaritmus také residuím?“, Shrnutí, other places | „předpovídá biologie“ → „jaký tvar vztahu plyne z biologie“. | S9 |
| Glossary | Missed first occurrences wrapped (z-skóre, průměr, šikmost); duplicates removed within a section; new `slovnik` entries `mocninny-vztah`, `standardizace`, `chvosty-rozdeleni`, `shapiro-wilkuv-test` (with `terminology.md` rows where a preferred form is fixed), then wrapped at first use. | S15 |
| YAML header | TODO removed (the deck gets the slide). | S12, D2 |
| Layout | Re-render with the current `_brand`; check pagination of the boxes formerly stranded on pp. 20 and 53. | S13 |

### Presentation amendment

The deck grows from 58 to 59 slides (one new slide after 23). Slide numbers below are those of the current render.

| Slide | Change | Source |
|---|---|---|
| 2, 30, 31 and all others | Every „·“ separator replaced: option cards „**A)** …“, statistics lines with commas or semicolons, card titles with a colon, footers with commas, facet labels with a colon. | P13, D6 |
| 3–6 | PollsLive block as in the retrieval amendment below. | P2, P3, D1 |
| 15 „Kolik hodnot leží do jedné směrodatné odchylky…“ | „Tento zvon znáte jako **normální rozdělení**“ becomes a callback without bold („Tento zvon už znáte: normální rozdělení“); new is only the 68–95–99,7 rule; note corrected. | P5 |
| 17, 24 (notes) | „Q–Q graf (známe od lekce o testování)“; „Cookovu vzdálenost známe od lekce o první přímce“. | P10 |
| 22 „Co ukazují residua přímky?“ | Reading line: „Residua tvoří oblouk (nelinearita); jejich rozptyl roste doprava (heteroskedasticita, vějíř); histogram i Q–Q graf ukazují dlouhý chvost vpravo.“ Q–Q axis title shortened to „Teoretický kvantil“ (shared function, also 46). | P4, P7 |
| 23 „Jak jeden velký ostrov ovlivní celou přímku?“ | Orientation line 4/n added to the Cook figure with a callback. | S7 |
| new 24 „Co přidá test normality residuí?“ | Left: `shapiro.test()` of the line residuals (p computed). Right: the skripta simulation of the share of samples in which the test detects mild and strong skewness at different n. Takeaway: „Test je doplněk Q–Q grafu: u malého výběru odchylku často přehlédne, u velkého odhalí i nepatrnou. O modelu rozhoduje tvar v grafu a velikost odchylky, ne samotná p-hodnota.“ Pair prompt: „Proč u 1 000 pozorování test odhalí i odchylku, která modelu neškodí?“ Notes: síla testu, as in the skripta. | P11, D2 |
| 28 „Co se změní, když od plochy odečteme průměr?“ | **centrování** bold at first introduction. | P9 |
| 31, 34 | Axis breaks so that „5 000“ does not collide with the next panel. | P8 |
| 9, 57 | Footer shortened so it clears the slide number. | P8 |
| 40 „Jaké tvary vztahu dávají biologický smysl?“ | **mocninný vztah** bold; larger card text; note: the candidates A–E are new, not the L09 candidates. | P8, P9, P10 |
| 44 „Které modely smíme porovnat pomocí AIC?“ | ΔAIC column within each response group (computed); card D height and last-fragment spacing fixed. | S6, P8 |
| 49 „Kolikrát víc druhů má dvakrát větší ostrov?“ | Coefficient table rows $\hat\beta_0$ `(Intercept)` and $\hat\beta_1$ `log(plocha_km2)` with an SE column; formula $\ln(S) = \hat\beta_0 + \hat\beta_1 \ln(A)$ and násobek $2^{\hat\beta_1}$; notes give the ecological $S = c \cdot A^{z}$. | P12, D3, D4 |
| 50 „Desetkrát větší ostrov…“ | 95% band around the back-transformed curve; one line „Pás = nejistota typického počtu druhů; X z 29 ostrovů leží mimo něj“ (computed). | P12, D3 |
| 51 „Jak číst koeficient, když logaritmujeme jen jednu stranu?“ | Formulas with $\hat\beta_1$ where letters are used. | D4 |
| 52 „Zmizí oblouk v residuích stromů…“ | Facets „Posun mezi druhy (minulá lekce)“ and „Posun mezi druhy s logaritmem průměru“; text „oblouk (nelinearita)“; 10–20 m and the AIC values computed, with ΔAIC. | P4, P6 |
| `GENERATED_IMAGES.md` | Slide numbers after the new slide: G2 36, gallery 37, G3 44, G4 59. | — |

### PollsLive retrieval amendment (exact questions)

Integration map unchanged: the block stays on slides 3–6, after the hook (2) and before „Výsledky učení“ (7). Knowledge-state ledger: L09 taught the five candidate models by name, AIC and ΔAIC = AIC − nejnižší AIC in the set, that R² does not fall when a coefficient is added while adjusted R² penalises it, and the arch in the residuals of „Posun mezi druhy“, left open for L10. Key positions stay D, C, B (course-wide balance unchanged). All three images are re-rendered by `R/render_pollslive_assets.R` without „·“; their SHA-256 values are re-pinned in `R/verify_pollslive_assets.R`; keyed values are guarded against the exact models.

**Q1** `delta-aic-ruzne-sklony`

- Text: „Minulá lekce: výšku 63 jehličnanů jsme popsali pěti kandidátními modely a porovnali je pomocí AIC. Jaké je ΔAIC modelu Různé sklony?“
- Options: A `nula` „0“; B `ctyri` „asi 4“; C `minus-tri` „asi −3“; **D `tri` „asi 3“** (key).
- Explanation: „ΔAIC je rozdíl od nejnižšího AIC v sadě, tedy od modelu Posun mezi druhy: 398 − 395 = 3 (z nezaokrouhlených hodnot 2,8). Nula patří nejlepšímu modelu, 4 vyjde u Společné přímky a ΔAIC nikdy není záporné.“
- Evidence `assets/l09-aic.png`: title „AIC pěti kandidátních modelů“, subtitle „odezva vyska_stromu_m, stejných 63 stromů v každém modelu; AIC zaokrouhleno na celá čísla“; rows Jediný průměr 489, Společná přímka 399, Průměry druhů 489, Posun mezi druhy 395, Různé sklony 398.
- Alt text: „Tabulka AIC pěti kandidátních modelů pro výšku stromů ze stejných 63 stromů, zaokrouhleno na celá čísla: Jediný průměr 489, Společná přímka 399, Průměry druhů 489, Posun mezi druhy 395, Různé sklony 398.“
- Provenance: „Rendered by R/render_pollslive_assets.R from the approved L09 teaching data (data/allometrie_stromu.csv, line-ending-normalised SHA-256 pinned in the script) and the five L09 candidate models; AIC rounded to whole numbers, rounded and exact differences guarded in the script; checksum pinned in R/verify_pollslive_assets.R.“

**Q2** `nahodny-prediktor`

- Text: „Minulá lekce: pět kandidátních modelů výšky stromů jsme porovnali také pomocí R² a adjustovaného R². Do modelu Různé sklony přidáme náhodná čísla, která s výškou stromu nesouvisejí. Co se stane?“
- Options unchanged: A „R² i adjustované R² obvykle klesnou.“; B „R² obvykle klesne, adjustované R² vzroste.“; **C „R² neklesne, adjustované R² obvykle klesne.“** (key); D „R² i adjustované R² obvykle vzrostou.“
- Explanation: „R² po přidání koeficientu nikdy neklesne, ani u nesmyslného prediktoru. Adjustované R² za koeficient navíc penalizuje, takže bez skutečného zlepšení obvykle klesne. Stejně to dopadlo s interakcí: Různé sklony mají vyšší R², ale nižší adjustované R² než Posun mezi druhy.“
- Evidence `assets/l09-r2-adjustovane.png`: title „Pět kandidátních modelů pro výšku stromů“, subtitle „odezva vyska_stromu_m, stejných 63 stromů v každém modelu“; columns k, R², adjustované R²: Jediný průměr 1; 0,000; 0,000. Společná přímka 2; 0,768; 0,764. Průměry druhů 3; 0,051; 0,020. Posun mezi druhy 4; 0,793; 0,782. Různé sklony 6; 0,797; 0,779.
- Alt text: „Tabulka pěti kandidátních modelů pro výšku stromů s počtem koeficientů, R² a adjustovaným R²: Jediný průměr 1; 0,000; 0,000. Společná přímka 2; 0,768; 0,764. Průměry druhů 3; 0,051; 0,020. Posun mezi druhy 4; 0,793; 0,782. Různé sklony 6; 0,797; 0,779.“
- Provenance: as now, with „five L09 candidate models“ and the new asset hash.

**Q3** `oblouk-co-s-tim`

- Text: „Minulá lekce: z pěti kandidátů pro výšku stromů měl nejnižší AIC model Posun mezi druhy (průměr kmene a druh). Jeho residua ale tvoří oblouk. Co s tím uděláme?“
- Options unchanged: A „Zvolíme model Různé sklony, protože má nejvyšší R².“; **B „Mezi kandidáty přidáme model se zakřiveným tvarem vztahu.“** (key); C „Nic; AIC už z nabízených kandidátů vybral nejlepší model.“; D „Vyřadíme stromy s největšími residui a model fitujeme znovu.“
- Explanation: „Oblouk znamená, že přímky nevystihují tvar vztahu. AIC vybírá jen z nabídnutých kandidátů a žádný z nich není zakřivený; i Různé sklony jsou přímky. Stromy kvůli tomu nemažeme.“
- Evidence `assets/l09-oblouk-residui.png`: content unchanged; subtitle „vyska_stromu_m ~ prumer_kmene_cm + druh_stromu; oranžová křivka vyhlazuje průběh bodů“ (no „·“). Alt text unchanged; provenance with the new hash.

Consequences: `quiz.json`, the three images, their pinned hashes and provenance strings change; then commit and push (on request), sync render, lesson PR, `_pollslive` activation PR (Ondřej approves the `test` run), release.

### Learning-materials amendment D (maths refresher and assumption checkpoint)

Status: proposed 2026-11-30 after the owner's request („we need to really do a repetition for student about how log, log10 and exp and power works (just mathematically)“ and „a callback to previous model evaluation lessons and let the students question if the model fulfils the new established requirements of lm“). Approved by Ondřej Mottl on 2026-11-30: placement agreed („I agree with the placement“); revisions requested and approved: five earlier models instead of three („I would like 5 models (lessons)“), independence as the fifth assumption („yes“), combined amendment approved („yes“). The base-conversion point stays (no objection to the proposal). The deck amendment for the same content needs a separate approval. 2026-12-01, Ondřej Mottl: the copy of the L04 Old Faithful data under L04's open licence caveat accepted („accept“); the borderline calls (iris shape violated, Old Faithful independence „sporné“, trees normality violated as a consequence of the arch) agreed („agree“); skripta approval not yet given („not yet“), pending his full re-read. 2026-12-01, Ondřej Mottl, after his full re-read and the leak and flow fix pass (render 2026-12-01 12:58, 75 pages): skripta approved („I approve the skripta“), no further revisions; deck proposal requested („propose the deck changes“). The deck proposal below needs its own approval.

Knowledge-state ledger: no lesson from L01 to L09 defines a power, logarithm, e, ln or `exp()`; L01 used only a logarithmic axis, and slovnik has no „logaritmus“ entry. Students know `lm()`, the residual plot, residual histogram, Q–Q plot and Cook's distance with 4/n (L03, L04, L09), heteroskedasticita by name (L04) and the L09 workflow step „Zkontrolujte předpoklady a vlivná pozorování“ without a list of the assumptions.

| Place | Change |
| --- | --- |
| Part „Transformace…“, new section before „Jak logaritmus převádí násobky na stejné kroky?“ | „Jak fungují mocniny, logaritmy a exponenciála?“: powers (10³, 10¹, 10⁰ = 1, 10⁻¹ = 0,1, 10^0,5 ≈ 3,16; kᵃ·kᵇ = kᵃ⁺ᵇ, (kᵃ)ᵇ = kᵃᵇ; an exponent between 0 and 1 gives a multiplier between 1 and k); log10 as the inverse of a power; e ≈ 2,718, ln, `exp()`, `log()` = ln in R; base conversion log10(x) = ln(x)/ln(10) as a linear rescaling; three rules (product → sum, power → product, exp and ln undo each other); exp/ln mirror figure; short R chunk; box „Spočítejte bez kalkulačky“ with a collapsed answer; two-line preview of S = c·A^z → ln S = ln c + z·ln A. |
| „Jak logaritmus převádí násobky…“ | Product rule points to rule 1 instead of being derived again; table and worked example stay. |
| „Kolikrát víc druhů…“ (step exp(β̂₁·ln 2) = 2^β̂₁) and the ecologists' box | Name the rule used. |
| End of part „Co lineární model předpokládá“, new main-text section after „Proč výsledek testu závisí na počtu pozorování?“ | „Splňovaly modely z předchozích lekcí předpoklady lineárního modelu?“: callback to the earlier residual checks and the L09 workflow step 6; rule box with five assumptions and how to check each (shape of the relationship, constant variance, approximately normal residuals with the test read against n, no single decisive observation with Cook and 4/n, independence from the study design); activity judging five earlier models (L03 kosatce, L04 Old Faithful, L06 tučňáci, L08 krabi, L09 Posun mezi druhy) from their diagnostic plots, with a collapsed „Možná odpověď“; the collapsed retrospective box at the old place is replaced, and its remaining models (L05, L07) stay in an optional „check yourselves“ table covering all five assumptions. |
| „Pomohl logaritmus také residuím?“, „Kdy transformaci použít a kdy ne?“ | Model C checked against the same five assumptions (independence left open, leading to the archipelago box); step 2 of the workflow points to the checklist. |
| slovnik | New entry „logaritmus“ (ln and log10). |

Story-map rows for the two new headings (added in the fix pass after the independent review; numbering of the rendered skripta):

| Order | Internal role | Student-facing heading | Speaker note |
| --- | --- | --- | --- |
| 4.7 (new, after 4.6) | Retrieval and consolidation of model checking across lessons; transfer of the new normality and test-against-n knowledge | Splňovaly modely z předchozích lekcí předpoklady lineárního modelu? | Callback to the four L03 areas, Cook's distance and the L09 workflow step 6; rule box with five checks (independence from the design); five earlier models judged from their own diagnostic plots with a collapsed answer; refit code and the L05/L07 self-check table in collapsed boxes. Students judge whether a problem changes the original conclusion. |
| 5.6 (new, before 5.7) | Prerequisite maths refresher, motivated by the lesson question about multipliers | Jak fungují mocniny, logaritmy a exponenciála? | Opens with the lesson question (how many times more species on an island twice the size). Powers, log10 as the inverse, e, ln, `exp()`, base conversion as a linear transformation, three rules cited later as rules 1–3, mirror figure, no-calculator box, short preview of the power law as a straight line. |

### Presentation amendment D (maths refresher and five-check checkpoint)

Status: proposed 2026-12-01 after the skripta approval. Approved by Ondřej Mottl on 2026-12-01 („P1 2, P2 2, P3 merges, P4 yes“): checkpoint as two slides, refresher as two slides, the two recommended merges (no further drops), changes to existing slides as listed; no other revisions requested. It carries learning-materials amendment D and the skripta revisions of 2026-12-01 to the deck where they apply. Headings are those of the current 59-slide deck.

Knowledge-state ledger (deck): as for learning-materials amendment D. At the checkpoint, students have just seen the island line's residual plot with the arch and the fan (heteroskedasticita named on „Co ukazují residua přímky?“), the residual histogram and Q–Q plot, the Shapiro–Wilk test with the simulation over n, and Cook's distance with 4/n. Independence has not yet appeared in the deck; it enters as a callback to the four areas of the lesson on the first line. At the refresher, the previous slide has just established that unit change, centring and z-score are linear transformations that keep the shape; nothing in the deck so far defines a power, log10, e, ln or `exp()`.

New slides (story-map rows):

| Place | Internal role | Student-facing heading | Speaker note |
| --- | --- | --- | --- |
| After „Jak jeden velký ostrov ovlivní celou přímku?“ | Consolidation of the evidence just seen into the five checks, with the island line as the worked example | Kterými kontrolami přímka ostrovů neprošla? | Workflow strip of five numbered checks, each with where we see it: graf residuí (tvar, rozptyl); histogram a Q–Q graf, test až po nich a s ohledem na n; Cookova vzdálenost a 4/n („několik hodnot těsně nad 4/n je běžné; varováním je hodnota mnohonásobně vyšší než ostatní“); uspořádání studie. Pair prompt: how did the island line do on each check? Fragment chips: 1 oblouk, 2 vějíř, 3 dlouhý chvost, 4 Isabela, 5 z grafů nepoznáme (left open until the closing slide). Notes: callback to the four areas of the lesson on the first line and to step 6 of the previous lesson's workflow; check 4 is not an assumption of the model. |
| Next | Transfer: earlier models judged against the same checks | Prošly těmito kontrolami modely z dřívějších lekcí? | One figure with five columns I–V (kosatce, gejzír, tučňáci, krabi s interakcí, stromy) and two rows: residuals against fitted values (with smoother) and Q–Q plot; under each column n, Shapiro–Wilk p and the largest Cook's distance against 4/n (computed). Refits and guards as in the skripta chunk; panels drawn with the shared `R/plot_model_diagnostics.R` so that they match the skripta. Pair prompt: pick one model, go through the five checks, and ask whether the problem changes the conclusion drawn then. Fragment: a row of verdict chips under each column (the skripta answer table) and one takeaway: a failed check does not automatically mean a wrong conclusion. Notes carry the per-model reasons from the skripta; V (stromy) returns at the end of the lecture. |
| After „Odstraní z-skóre šikmost?“ | Prerequisite refresher anchored in the island areas | Mezi kterými mocninami desítky leží plochy ostrovů? | Powers of ten from 10⁻² to 10⁴ on one axis with the smallest island and Isabela placed on it (areas inline); 10⁰ = 1, 10⁻¹ = 0,1, 10^0,5 ≈ 3,16 (an exponent between 0 and 1 gives a value between 1 and 10); product rule for powers. Prompt: to what power must we raise 10 to get Isabela's area? Fragment: that exponent is the decimal logarithm. |
| Next | Refresher: e, ln, `exp()`, the three rules, a quick check | Proč v R píšeme `log()`, a ne `log10()`? | e ≈ 2,718; ln is `log()` in R and `exp()` undoes it; ln(x) = ln(10) · log10(x) is a linear rescaling, so ln and log10 give the same shape (link to the previous block). Rule box with rules 1–3 numbered as in the skripta. Short visible R chunk. Fragment: three items without a calculator for pairs (ln(1), ln(e⁵), log10(2 000) with log10(2) ≈ 0,301), then the answers. |

Changes to existing slides:

| Slide | Change | Source |
| --- | --- | --- |
| „Které slovo patří ke kterému tvaru?“ | Panels 3 and 4 as in the skripta: 3 000 draws each (normal; 50 + 5 · t₃), one shared horizontal axis for 3 and 4 with a rug; other panels unchanged; alt text updated. | Owner comment 2026-12-01 |
| „Co v tabulce chybí a co je neobvyklé?“ (notes) | „Nuly si studenti mají zapamatovat: vrátí se u logaritmu.“ becomes a cue to show the zeros as real values without saying yet why they matter. | Owner comment 2026-12-01 (zero leak) |
| „Co už o ostrovech víme?“ | Left panel shortened, since the checkpoint now carries the residual problems: šikmé proměnné; přímka neprošla kontrolami 1 až 4. | D |
| „Jak logaritmus převádí násobky na stejné kroky?“ | Fragment names rule 1; notes drop the ln versus log10 explanation, which moves to the refresher. | D |
| „Pomohl logaritmus také residuím?“ | Prompt „Projde mocninný vztah pěti kontrolami?“; reveal lists checks 1–4 with model C's numbers (Shapiro–Wilk p computed and read with n in mind; largest Cook's distance against 4/n) and leaves check 5 for the closing slide. | D (skripta „Projde mocninný vztah všemi pěti kontrolami?“) |
| „Kolikrát víc druhů má dvakrát větší ostrov?“ | One line: an exponent between 0 and 1 gives a multiplier between 1 and 2; notes name rules 2 and 3 in the derivation. | D |
| „Desetkrát větší ostrov…“ (alt text, notes) | „širší u větších ostrovů“ becomes „v počtu druhů nejširší u největších ostrovů“ (matches the existing guard); notes add that on the logarithmic scale the band is narrowest near the mean of log area (callback to the lesson on uncertainty). | K3 |
| „Kdy transformaci použít a kdy ne?“ | Step 2: „Odhadněte nejjednodušší model a projděte pět kontrol.“ | D |
| „Co si odnést“ | Bullet 2: „Po každém lineárním modelu projděte pět kontrol; přibližně normální mají být residua, ne odezva nebo prediktor.“ | D |
| Alt texts on interaction slides | Same rule as the skripta: describe the pattern, no verdict words. | Owner decision 2026-12-01 |
| `GENERATED_IMAGES.md` | Slide numbers after renumbering. | — |

No change: the opening order (title, hook, PollsLive retrieval, outcomes) is fixed by the course rule, and the skripta flip was an owner exception for the skripta only; outcomes; PollsLive questions; the AIC slide, which already shows two tables by response; „kapitola“ and „homoskedasticita“ do not occur in the deck.

Pacing: the stage-4 record already flagged the deck as dense (55 slides, about 20 interactions in 90 minutes); it now has 59. The four new slides add an estimated 10–12 minutes (checkpoint about 6, refresher about 5; an estimate, not timed). Recommended trims, with all content kept in the skripta: the unit change („Změní se tvar rozdělení, když plochu převedeme na hektary?“) becomes the first fragment of „Co se změní, když od plochy odečteme průměr?“, and the vote „Které histogramy plochy změní tvar?“ becomes the opening state of „Stejné ostrovy na čtyřech škálách“ (cards first, panels as a fragment). Net 61 slides, about 3–4 minutes saved. Further candidates if needed: „Je Fernandina výjimečnější plochou, nebo výškou?“ and „Stejní savci v kilogramech a po logaritmu“, both fully in the skripta.

Decisions requested: P1 checkpoint as two slides (recommended) or three (separate verdict slide); P2 refresher as two slides (recommended) or three (separate no-calculator slide); P3 trims: the two merges (recommended), the two merges plus the two optional drops, or none; P4 the changes to existing slides as listed.

### Amendment E (assumptions of the linear model: lineups, ranking, self-study links)

Status: proposed 2026-12-01. Owner request: „I would really want to push more on the side of requirements (expectations) of linear model“, with a web search for visualisations. Three read-only subagents (Sonnet, default effort; interactive tools, R approaches, illustrations and textbook framings) searched with generic queries. From the merged shortlist the owner chose the recommended package on 2026-12-01 („As recommended“): (1) lineups of residual plots, (2) the ranking of the assumptions by importance, (3) self-study links. The story maps and ledgers below need two separate approvals (skripta, deck) before drafting. Approved by Ondřej Mottl on 2026-12-01 („As recommended“, after asking for the coordinator's recommendation „E1 yes, E2 yes, E3 both, E4 keep, E5 QQ“). E1 approves the skripta story map and ledger, and E2 approves the deck story map and ledger. The other decisions: E3 drop both slides; E4 keep the course-stance sentence; E5 round B as Q–Q panels. No other revisions were requested.

Sources checked by the coordinator on 2026-12-01:

- Gelman, Hill & Vehtari (2020), *Regression and Other Stories*, Cambridge University Press, Sect. 11.1, pp. 153–155. Read in the authors' free PDF, which is for personal use only and may not be redistributed or used in derivative works, so we cite it and link to <https://avehtari.github.io/ROS-Examples/> without reproducing anything. The book lists the assumptions „in decreasing order of importance“: validity, representativeness, additivity and linearity, independence of errors, equal variance of errors, normality of errors. For estimating the regression line, normality is „typically barely important at all“. The authors „do not recommend diagnostics of the normality of regression residuals“, though a Q–Q plot is relevant when predicting individual data points.
- Buja et al. (2009), *Phil. Trans. R. Soc. A*, DOI 10.1098/rsta.2009.0120. Crossref metadata checked; not read in full. Cited as the source of the lineup idea.
- Li et al. (2024), *JCGS*, DOI 10.1080/10618600.2024.2344612. Crossref metadata checked; CC BY-NC-ND 4.0; not read in full. Background only, not cited in student text.
- Not used: Knief & Forstmeier (2021), checked only at abstract level; tools whose licences do not allow reuse, which appear as links only. Anscombe is already in L02.

Feasibility prototype (2026-12-01, base R, scratchpad only; real panel position from `seed_kurz`; seeds 900723 and 1–4):

- Raw-scale line: the real panel is the most extreme of the 20 on curvature, largest |residual| and Q–Q correlation at every seed tried.
- All 20 panels crowd to the left because Isabela stretches the fitted-value axis. The real panel differs in that the small islands sit tightly just below zero while a few islands lie far above, whereas the decoys spread symmetrically around zero.
- Model C: the real Q–Q panel ranks 11th–18th of 20 on every measure, so it blends in.

Knowledge-state ledger (skripta):

- Round A, opening „Co ukazují residua přímky?“. Students know:
  - the residual plot against fitted values (L03, L04, L09);
  - arch = nelinearita and fan = heteroskedasticita (L04);
  - simulation as an idea (glossary „simulace“; the L10 shape gallery and the populations figure);
  - from the previous section, model = přímka + náhodné odchylky.

  They have not yet seen the islands' residual plot. `simulate()` is new and appears only in a collapsed code box.
- Round B, opening „Pomohl logaritmus také residuím?“. Students know:
  - Q–Q reading and its patterns (Q–Q gallery);
  - the test-against-n simulation;
  - the five checks;
  - round A;
  - model C.
- Ranking box: the five checks have just been listed. Study design and „jednotka pozorování“ come from earlier lessons. Validity and representativeness are written in plain words.
- No new glossary term. „Lineup“ appears only in the source note.

Story map, learning materials (status: complete; no new headings; concept blocks inside existing sections, so `Order` names the place and the heading column holds the box title):

| Order | Internal role | Student-facing heading | Speaker note |
| --- | --- | --- | --- |
| Start of „Co ukazují residua přímky?“, before the three residual plots | Prediction and discovery by contrast with chance | Který graf patří skutečným ostrovům? | Figure: 20 numbered residual-vs-fitted panels on shared axes. One shows the islands; the other 19 show the same line refitted to data simulated from it (line + normal random deviations with the islands' residual SD). Readers pick the odd panel before reading on. Collapsed answer: the panel number (inline R, guarded), described as seen: tight just below zero for the small islands, a few far above. The 19 decoys show the residuals of a line that fits, at 30 islands; they crowd to the left too, so crowding alone is not a problem. Collapsed code box with `simulate()` (optional). One-line source note (Buja et al. 2009). The existing plots and question follow unchanged. |
| Start of „Pomohl logaritmus také residuím?“, before the three plots | The same activity for a model that passes; calibrates chance wobble in Q–Q plots at n = 30 | Najdete skutečný Q–Q graf mocninného vztahu? | 20 numbered Q–Q panels for model C: the real one among 19 simulated from model C. Collapsed answer: the panel number. The real one hides among the decoys. Even a perfect model's residuals wobble at the ends with 30 islands, which is why we look for a systematic pattern and read the test with n in mind (callback to the test simulation). Guard: the real panel is not among the most extreme on the Q–Q measure. |
| „Splňovaly modely…?“, right after the box „Pět kontrol po každém lineárním modelu“ | Prioritising the checks, with a verified external source | Které kontroly jsou nejdůležitější? | The Gelman, Hill & Vehtari order, from most to least important: the data answer our question; the data represent what we want to speak about; shape of the relationship (our check 1); independence (5); equal variance (2); normality of residuals (3), almost unimportant for estimating the line and relevant mainly for predicting single values. The first two, like check 5, cannot be seen in plots: they come from the question and from how the data arose. Course stance (decision E4): we keep check 3 because a long tail often comes with a wrong shape or an influential observation, as with the islands; on its own it is the weakest reason to distrust a slope. Book cited with a link to its web page. |
| End of „Splňovaly modely…?“, after the I–V activity | Optional self-study | Chcete si čtení grafů vyzkoušet? (collapsed) | Three or four English links, each with one line on what to try: a residual-pattern quiz; a Q–Q simulator with the normality test's rejection rate against n; a Cook's distance applet (move one point); Vanhove (2019) on relevance before assumptions. The coordinator opens and checks each link before drafting; no content is reproduced. |

Knowledge-state ledger (deck):

- Round A comes after „Jak by vypadala residua, kdyby přímka seděla?“, which shows the bell of 300 simulated residuals of a fitting line with the islands' SD. The islands' residual plot has not been shown; the scatter with the line has.
- Round B comes before „Pomohl logaritmus také residuím?“. Students have seen:
  - the Q–Q slides;
  - the test simulation over n on „Co přidá test normality residuí?“;
  - the five checks on „Kterými kontrolami přímka ostrovů neprošla?“;
  - model C chosen within its response.

Story map, presentation (status: complete):

| Order | Internal role | Student-facing heading | Speaker note |
| --- | --- | --- | --- |
| New, after „Jak by vypadala residua, kdyby přímka seděla?“ | Prediction vote; discovery by contrast with chance | Který z dvaceti grafů residuí patří skutečným ostrovům? | 4 × 5 numbered panels, shared axes. Pairs decide, then a show of panel numbers by hand. Fragment: the panel number (inline) and what gives it away. Takeaway: the other 19 show the residuals of a line that fits; they are crowded to the left too, but spread evenly above and below zero. Notes: how the decoys were made; source Buja et al. 2009; about 3 min. |
| New, before „Pomohl logaritmus také residuím?“ | The same activity for a passing model; chance wobble at n = 30 | Najdete skutečná residua mocninného vztahu? | 4 × 5 numbered Q–Q panels; vote. Fragment: the panel number. Takeaway: with 30 islands even the residuals of a perfect model wobble, so we look for a systematic pattern, not single points. Notes: callback to the test simulation; about 2–3 min. |

Changes to existing slides:

| Slide | Change |
| --- | --- |
| „Co ukazují residua přímky?“ | Prompt compares with the bell and with the 19 simulated panels. |
| „Kterými kontrolami přímka ostrovů neprošla?“ | Last fragment: „Nejvíc záleží na tvaru vztahu (1) a nezávislosti (5); normalita residuí (3) je pro odhad přímky nejméně důležitá.“ If the slide overflows, the tiny-text line moves to the notes. Notes cite Gelman, Hill & Vehtari 2020, Sect. 11.1. |
| „Pomohl logaritmus také residuím?“ | Notes: the Q–Q panel here is the real one from the previous slide. |
| „Je Fernandina výjimečnější plochou, nebo výškou?“ and „Stejní savci v kilogramech a po logaritmu“ | Dropped (decision E3). Both are fully in the skripta and nothing later depends on them; „Jak daleko od průměru leží Fernandina?“ stays. |
| `GENERATED_IMAGES.md` | Slide numbers after renumbering. |

No self-study links in the deck. No PollsLive change: votes are by hand. No exercise change. Moodle: `knowledge/L10.yaml` gains the lineup and the ranking together with the amendment D content. A lineup-style question can follow later through the usual bank process.

Pacing: two new slides, estimated 5–6 min; the two drops save an estimated 4–5 min. Net 61 slides, about +1 min (estimate, not timed).

Decisions requested: E1 skripta story map and ledger; E2 deck story map and ledger; E3 drop both slides (recommended), only Fernandina, or none; E4 keep the course-stance sentence in the ranking box (recommended) or state the ranking only; E5 round B as Q–Q panels (recommended) or residual-vs-fitted panels.

## Exercise and Moodle (no story-map gate)

- Exercise: a subagent (Sonnet, medium effort) applied E1–E12 with the recorded fallback (larvae U07 → optional N06; trees U08 → U07; N06–N11 → N07–N12), β notation in N06 (D4), clean-session run and harness re-solve (77 of 77 checks); details in the addendum „Pre-teaching review 2026-11-30“ of `2026-10-15-exercise-blueprint.md`. Coordinator accepted two author choices: no β or $c \cdot A^z$ note in the exercise (the power law appears there only in words; the skripta carries the box) and the U07 residual histogram for the interpreted log–log model only. Independent re-check (same `exercise-reviewer.md` subagent, Sonnet at medium effort, 2026-11-30): fresh `--vanilla` run passes, all 12 findings resolved, no stale cross-reference after renumbering, new expected values recomputed (Cook 0,888 for the thickest tree, none above 4/n for log–log; SE of the exponent 0,0898); reviewer timing 92–105 min of direct novice work (about 115–128 min with pauses), so U07 steps 7–8 (Cook, SE) are the in-class fallback if the first group overruns. Verdict: ready for human review. Not tested: timed novice trial, RStudio GUI actions, post-release URL.
- Moodle: brainstorm by a separate read-only subagent (`question-brainstormer.md`, Sonnet at medium effort) saved as `_internal/moodle/ideas/L10_brainstorm.md` (40 ideas); first draft of the bank by a subagent (Sonnet at high effort). Ablation gate, independent key review and owner approval follow; `moodle/knowledge/L10.yaml` is rebuilt after the lesson revision.

## Changes

### Learning-materials changes (`Learning_materials/skripta.qmd`)

Every row of the approved learning-materials amendment implemented (approval by Ondřej Mottl, 2026-11-30). Rendered with `R/render_skripta.R` (R 4.5.1, `QUARTO_R` set, current `_brand` synchronised by the script): HTML and a 66-page PDF (was 59); the PDF was inspected as images (2x2 sheets at 70 dpi, all 17 sheets looked at for the changed parts) and the text of every page was extracted and searched. No deck render was running (the only `quarto` process belonged to an unrelated documentation project).

- **Setup and decimal comma (S1).** A `knitr` hook (`desetinna_carka`, as in L09) sets `OutDec = ","` for every chunk with `echo: false`, so hidden figures and `kable` tables use the comma; visible chunks keep R's decimal point. New helper `R/format_value_cz.R` (the L09 helper plus a `big_mark` switch for a non-breaking thousands space; the deck's `format_cz()` is not suitable: no math mode, ASCII minus, breakable space). All 104 inline `formatC()` spans now use `format_value_cz()` (typographic minus, `math = TRUE` inside LaTeX). The `scales::label_percent()` helpers use the comma and a non-breaking space before `%`, the p-values use `format.pval(decimal.mark = ",")`, and the `fig-cap` with `hladina_testu` and the unformatted inline values (`plocha_min`, `median_plochy`, `fernandina$plocha_km2`) use the helper. Check: HTML and PDF prose contain no decimal point outside code and visible output (the only hits are section numbers and the faraway version 1.0.9).
- **Question boxes (S3, D6).** 21 `box-question` boxes (the amendment estimated 17) now have a collapsed `box-result` „Možná odpověď“ right after them, or after the hidden chunk that computes the answer. „Řešení“ (four boxes) and „Příklad odpovědi“ retitled. „Hlavní otázka“ keeps its open answer box „Odpověď na hlavní otázku“ at the end of the lesson, as in L09. Where the old paragraph also taught a rule, only the answer moved and the rule stays in the running text (for example the AIC rule after „Který model má nejnižší AIC?“ and the closing bold sentence after „Co residua prozrazují?“). Verified by script: every question except „Hlavní otázka“ is followed by a collapsed „Možná odpověď“.
- **Posun mezi druhy and the trees (S5, S6, S10, S14).** „model Posun mezi druhy (aditivní model …)“ at first use, then „model Posun mezi druhy“ (captions, text, code comments, facet labels „Posun mezi druhy“ and „Posun mezi druhy s logaritmem průměru“). The tree data are read once, in a new visible chunk at the start (`nacist-stromy`, objects `data_stromy` and `mod_stromy_posun`); the hidden `readr` read and the two later reads are gone, and the hidden computation chunk of the closing box now follows the visible chunk. The 10-20 m claim gives counts (6 of 63 trees, residual below zero for 6 of them; `stopifnot()` on „most below zero“). ΔAIC of the three tree models is computed (log-diameter model 9,3, Posun mezi druhy 54,1, against the quadratic model).
- **Tails and bold (S8).** „chvosty rozdělení“ unbolded (callback, glossary wrapper); „pákový efekt“ is now a callback („který známe z lekce o první přímce“); **kvadratický člen** is bold with the glossary wrapper at its first introduction in the candidate section.
- **Cook's distance (S7).** The visible chunk draws the 4/n line (`hranice_cook`). The answer is computed and guarded: Isabela 113,3 exceeds 4/n (0,13) and 1, Santa Cruz (0,32) only 4/n, exactly two islands lie above 4/n. A consequence of introducing 4/n: the maximum for the power-law model is 0,14, one island barely above 4/n. The text now says so (guards: one island, below 2 x 4/n and below 1).
- **Test and z-score prompts (S9).** „Předpovězte výsledek“ and „Předpovězte tvar“ became „Co čekáte?“; the simulated shares moved into the answer box; the pending „síla testu“ edit is kept. „předpovídá biologie“ became „plyne z biologie“ in both places.
- **Log identity (S2).** $u$ and $v$ instead of $a$ and $b$.
- **Candidates (S11, S6).** The extreme areas in „Který kandidát…“ are computed (`plocha_min`, `plocha_max`). The AIC table has a ΔAIC column computed within each response group (A 25,7; B 11,5; D 0; C 0; E 36,3), with a callback to the previous lesson and a `stopifnot()` that D and C are the best of their groups.
- **Power law (S2, S4, D3, D4).** Visible `summary()` of model C before `confint()`; text-only equation, then the numeric equation, then $\hat{\beta}_0$ and $\hat{\beta}_1$ with one sentence naming the R rows (`(Intercept)`, `log(plocha_km2)`); SE 0,042 and the interval as estimate ± t x SE (`stopifnot()` that it equals `confint()`); the multiplier $2^{\hat{\beta}_1}$ and the exponent named. The ecological $S = c \cdot A^{z}$ sits in the collapsed box „Doplňující: Jak mocninný vztah zapisují ekologové“ ($c = e^{\hat{\beta}_0}$ = 18,2 computed, $z = \hat{\beta}_1$, Rosenzweig citation unchanged, z is not the z-skóre, guard that the estimate lies in 0,2-0,4). One-sided logarithms use $\hat{\beta}_1$ (increment $\hat{\beta}_1 \cdot \ln(k)$, multiplier $\exp(\hat{\beta}_1 \cdot \Delta x)$), the parabola is $\hat{\beta}_0 + \hat{\beta}_1 x + \hat{\beta}_2 x^2$ with vertex $-\hat{\beta}_1 / (2\hat{\beta}_2)$, and the rule box „Jak číst koeficienty po transformaci“ likewise. Notation follows `terminology.md` (`\hat{\beta}` with braces, numbered in R row order).
- **New figure (S4, D3).** Visible base-R chunk `pas-spolehlivosti-mocninneho-vztahu`: islands on logarithmic axes, model C back-transformed with `exp()`, 95% band from `predict(..., interval = "confidence")`. Computed text (19 of 30 islands outside the band; the band is 3,9 species wide at the smallest and 685,5 at the largest island; narrowest inside the range of areas on the logarithmic axes), all guarded by `stopifnot()`; Czech `fig-cap` and `fig-alt`.
- **Glossary (S15).** New `slovnik` entries `mocninny-vztah`, `standardizace`, `chvosty-rozdeleni`, `shapiro-wilkuv-test` (`glossary_data.yaml`, regenerated `pojmy.yaml` and `docs/`; the uncommitted `vyber-prediktoru` entry preserved; `z-skore` got `standardizace` in `see_also`). Wrapped at the first use in each section: chvosty (2 sections), Shapiro-Wilk (4), mocninný vztah (8, including the Shrnutí), standardizace. Missed first occurrences wrapped (z-skóre, průměr, šikmost in four places); the duplicate `prumer` wrap in the Fernandina section removed. A script over the qmd found no unknown slug, no call in a heading and no duplicate within a `#` or `##` section. `terminology.md` got three rows (mocninný vztah, standardizace, Shapiro-Wilkův test); the rows for chvosty rozdělení and síla testu already existed.
- **YAML (S12).** The TODO is removed.
- **Layout (S13).** The boxes formerly stranded on pp. 20 and 53 are clear (checked on the text of every page ending: no box title or heading is the last line of a page). Remaining, not fixable without changing figures: the Shapiro-Wilk output splits over pp. 30-31, the answer box after „Zůstal v residuích nějaký vzor?“ splits over pp. 55-56, and the lower halves of pp. 14 and 46 are blank (a figure does not fit).

Deviations, with reasons:
- Inside LaTeX the helper wraps values in `\text{}` (as L09 does) instead of using `{,}`: its own header documents that a bare `{,}` becomes a thin space when pandoc converts to Typst. Checked in the PDF (2,904 and 0,389 without a gap).
- A second visible chunk (`cookova-vzdalenost-primky-detail`) draws the Cook's distances with the axis limited to 3 x 4/n, because the 4/n line coincides with the axis next to Isabela's 113,3.
- The tree data are read in a visible chunk at the start of the lesson (not in a hidden one) so that every later visible chunk relies only on objects the student has created.
- Not changed although flagged by `check_terminology.R`: the figure caption „prochází prvním a třetím kvartilem“ (`terminology.md` prefers dolní / horní kvartil). It predates the amendment and lies outside it; decide whether to fix it with the next skripta edit.

Checks:
- `Rscript R/check_prior_practices.R L10` (2026-11-30, after the changes): 53 applied, 5 missing, 11 not triggered. All skripta rows are applied (`show_confidence_band` 23 hits, `report_standard_error` 13, `check_influential_observations` 20); the 5 missing rows are three in the deck and two in the exercise (`report_effect_in_original_units`, a false positive, and `show_groups_in_plot`, not applicable), outside this amendment.
- `Rscript R/check_terminology.R L10`: 36 candidates over five files. In the skripta only false positives remain (extrémně, gradient prostředí, aritmetický průměr next to geometrický průměr, vzorek for physical samples, a code comment in the setup) plus the quartile caption above; „Předpovězte…“, „předpovídá biologie“ and the YAML TODO are gone.
- Not done here: the independent `vision-corrector.md` and `glossary-coverage-reviewer.md` re-reviews (for the coordinator to assign), a look at the HTML in a browser (its markup and text were checked), and the PollsLive checks.

### Presentation changes (`Presentation/presentation.qmd`, `Presentation/Materials/GENERATED_IMAGES.md`)

Every row of the approved presentation amendment implemented (approval Ondřej Mottl, 2026-11-30, „I approve A, B and C“); the deck has 59 slides. Numbers below are those of the new render (old number in brackets where it differs).

- „·“ sweep: 72 occurrences on 57 source lines before, 0 after (deck source, quiz texts, quiz image text and `GENERATED_IMAGES.md` card names). Option cards read „**A)** …“ (2, 15, 31, 32 [old 30, 31]), statistics lines use semicolons (12, 13, 30 [29], 47 [46], 52 [51], 55 [54]), card titles and candidate labels a colon (37 [36], 41 [40]), the candidate labels of the facet figure (43 [42]) likewise. Footers on 9 and 58 [57] shortened (Johnson & Raven 1973, no package version), so they clear the slide number.
- 3–6: PollsLive block as in „PollsLive changes“ below.
- 15: callback without bold („Tento zvon už znáte: normální rozdělení“); the new term is **pravidlo 68–95–99,7**, with a guard that the three rounded shares are 68, 95 and 99,7; notes on 15 and 21 corrected.
- 17, 25 [24] notes: „Q–Q graf (známe od lekce o testování)“ and „Cookovu vzdálenost známe od lekce o první přímce“ (the L07/L09 wording removed).
- 22: reading line with „oblouk (nelinearita)“ and „rozptyl roste doprava (heteroskedasticita, vějíř)“; Q–Q axis title „Teoretický kvantil“ in the shared diagnostic function (also visible on 47 [46]).
- New 24 „Co přidá test normality residuí?“: `shapiro.test()` of the line residuals (p computed, printed as „< 0,001“), the skripta simulation (same code and seed `seed_kurz`; printed shares 6, 11, 36, 84, 100 % for mild and 64, 99, 100, 100, 100 % for strong skewness, identical to a separate run of the skripta chunk), pair prompt and takeaway as approved; the notes carry the síla testu text with computed shares. Guards: p < 0,05; mild skewness at n = 30 below 50 % and at n = 1 000 above 90 %. Placement: directly after the normality question 23 and before the Cook slide (literal „after 23“).
- 25: Cook figure with the dashed line 4/n in both panels (label in the zoomed panel); the text names the line, its value (0,13) and the islands above it (Isabela a Santa Cruz, computed). Guards: Isabela lies above the line, and exactly two islands do (the figure description says that without Isabela one island remains).
- 29 [28]: **centrování** (*centring*, as in the skripta) bold at first introduction.
- 32, 35 [31, 34]: axis expansion and wider panel spacing, so „5 000“ no longer touches the next panel.
- 41 [40]: **mocninný vztah** (*power law*) bold in card C, cards at full text size (no `.text-size-smaller`), note that A–E are new and not the L09 candidates.
- 45 [44]: the four cards sit in columns of 23/23/23/27 % and have the same height; the closing fragment is smaller and clear of the bottom edge.
- 46 [45]: ΔAIC column computed within each response group (AIC minus the lowest AIC of the table; guards that D and C are the lowest), definition line below the tables, relative column widths so the names stay on one line.
- 50 [49]: coefficient table with rows $\hat\beta_0$ `(Intercept)` and $\hat\beta_1$ `log(plocha_km2)` and an SE column (guard on the row order); model formula $\ln(\text{počet druhů}) = \hat\beta_0 + \hat\beta_1 \cdot \ln(\text{plocha})$; násobek $2^{\hat\beta_1}$; the notes give $S = c \cdot A^{z}$ with $c$ computed and the 0,2 to 0,4 range.
- 51 [50]: 95% band of the typical number of species around the back-transformed curve; text „Pás = nejistota typického počtu druhů; 19 z 30 ostrovů leží mimo něj“ with both numbers computed (the amendment's „29“ was a slip; the data have 30 islands; the value matches the skripta). Guards: more than half of the islands outside the band; band widest at the largest area.
- 52 [51]: separators; formulas with $\hat\beta_1$ in the notes only, because the slide text contains no letters.
- 53 [52]: facets „Posun mezi druhy (minulá lekce)“ and „Posun mezi druhy s logaritmem průměru“; „oblouk (nelinearita)“; the 10–20 m band is backed by the data (6 trees, all below zero, plus a guard that the loess smoother is negative over 10–20 m); AIC 395,4 → 350,7 and ΔAIC 44,8 computed; the alt text is computed. The old note „nejnižší stromy leží mírně nad nulou“ was wrong for the smoother (positive only below about 7 m) and was removed.
- `GENERATED_IMAGES.md`: positions G2 36, gallery 37, G3 44, G4 59; gallery card names without „·“.

Deviations: (1) the ΔAIC column is on 46 [45] („Které modely smíme porovnat pomocí AIC?“, the title the amendment names); the slide numbered 44 in the amendment is the multiple-choice slide and got only the layout fix, since it has no ΔAIC to show. (2) The 4/n callback is on the Cook slide, which is 25 in the new numbering (the amendment's „23“ is old 24). (3) „29 ostrovů“ replaced by the computed 19 of 30. (4) „předpovídá biologie“ on 57 [56] step 3 and in a note on 47 was left (not an amendment row); candidate for the next terminology pass.

Render: offline, R 4.5.1, verified client cache, `Rscript R/render_presentation.R`; the final render exited 0 and printed 59 slides; `presentation.html` and `docs/index.html` are byte-identical. The first render ended with a parse error after the outputs were written, because the render pulls the `_brand` sync and rewrote `R/render_presentation.R` while Rscript was still reading it; later renders ran from the synced file. The sync also touched `R/render_skripta.R`, the skripta Typst theme files, `theme/semantic-boxes.lua`, `theme/presentation_components.scss`, `theme/brand_manifest.json` and added `R/format_value_cz.R` (none edited by hand). A Quarto render of another repository (`Documentation/Website`) ran in parallel; no L10 or skripta render did.

Inspected as images (110 dpi PDF pages): 2–6, 9, 12, 13, 15, 22, 24, 25, 29, 31, 32, 35, 37, 41, 43–47, 50–53, 57, 58, which include the former defect slides 9, 22, 32, 35, 41, 45, 47 and 58. Iterations: slide 24 (first draft overflowed; compacted, bar labels shrunk), 46 (overflow; column widths), 50 and 51 (overflow of formula and warning box). Nothing overflows in the final render. Not verified: fragment click states in the HTML, live PollsLive slides. Prior-practice check: 53 applied, 5 missing, 11 not triggered; the deck rows still missing are the three already judged not applicable (`check_predictor_correlation`, `consider_interaction`, `interpret_coefficient_conditionally`).

### PollsLive changes (`pollslive/quiz.json`, `R/render_pollslive_assets.R`, `R/verify_pollslive_assets.R`, three images)

- `quiz.json` carries the approved texts exactly (questions, options, explanations, alt texts, provenance). Q1 options `nula`, `ctyri`, `minus-tri`, `tri`, key `tri` (D); Q2 key `r2-neklesne-adj-klesne` (C); Q3 key `zakriveny-tvar` (B). Key positions D, C, B as before. The Q3 provenance names „the L09 candidate model Posun mezi druhy“ instead of „additive model“.
- `R/render_pollslive_assets.R` rewritten for five models (named list with ASCII keys; Q1 AIC rounded to whole numbers; Q2 table k, R², adjusted R² with three decimals and decimal commas; no „·“). Guards for rounded and exact values: lowest AIC is Posun mezi druhy; Různé sklony 398 − 395 = 3 (exact 2,83); the keyed 3 is unique among the printed ΔAIC; 0 only for the best model; ΔAIC never negative; 399 − 395 = 4 for Společná přímka; printed AIC, R² and adjusted R² vectors equal the alt text; Různé sklony have higher R² and lower adjusted R² than Posun mezi druhy; R² non-decreasing along nested pairs; Různé sklony the highest R² and Posun mezi druhy the lowest AIC (Q3 premises); all five models fitted to the same 63 trees.
- The Q1 subtitle is approved wording but too long for one line; it is broken after the semicolon in the image (text unchanged).
- New SHA-256 (pinned in `R/verify_pollslive_assets.R`; a second render is byte-identical): `l09-aic.png` `1dc6af37237bb45678e607fa6967c20d6680aea6a4305c61ee512e0f1637c65b`; `l09-r2-adjustovane.png` `6bfdb9ccbecd9f94ee00323f52634dc66bd0b61d8e4df0192ed0fe46f4bd7b84`; `l09-oblouk-residui.png` `8502539a1fdc695dab198287de71bebee235bccab27ae815eb6af340a74519cf`.
- Validation: `node pollslive/validate.mjs` passes; `Rscript R/verify_pollslive_assets.R` exits 0; the asset script passes all guards. The static fallback slides 4–6 were inspected: the answer boxes are complete and not cut off.
- Flag for the owner: the exact ΔAIC of Společná přímka is 3,2; „4 vyjde u Společné přímky“ (approved explanation) is true only for the printed whole numbers (399 − 395). The guard documents this; the wording was not changed.
- Consequences: the input checksum changed, so a new activation PR is needed after push and synchronization; nothing was committed or synchronized.

### Independent re-reviews and coordinator follow-up (2026-11-30)

- Skripta: same `vision-corrector.md` subagent (Sonnet at medium effort): every amendment row implemented, earlier findings resolved, no HIGH or MEDIUM finding; ready for human review. Glossary re-check (same `glossary-coverage-reviewer.md` subagent, Haiku at low effort) was partial (grep-based): no calls in headings, no unknown slugs, duplicates resolved; the coordinator confirmed the earlier missed first occurrences (z-skóre, průměr, šikmost) are now wrapped. Left as is: the verb „standardizujeme“ (Fernandina section) is not wrapped; „log-normální“ has no slug (defined in the text).
- Coordinator fixes after the skripta re-review: Q–Q caption „dolním a horním kvartilem“ (terminology); band figure x-axis drawn with `axis()` and labels 0,01 to 1 000 instead of 1e-02; „Odpověď na hlavní otázku podporují tři argumenty…“ (the sentence had lost its antecedent). Final skripta render 2026-11-30 15:44 (R 4.5.1): HTML and 66-page PDF; band page inspected. Accepted cosmetic layout: blank lower halves on pp. 14 and 46, Shapiro–Wilk output split over pp. 30–31, one answer box split over pp. 55–56, band code chunk split from its figure.
- Deck: same `vision-corrector.md` subagent (Sonnet at medium effort): every amendment row implemented, `quiz.json` matches the approved wording exactly, guards cover the stated values, earlier findings resolved; verdict teachable once the quiz is synchronized and activated. Two MEDIUM and several LOW items, fixed by the coordinator: slide 24 y-axis „Odhaleno (podíl souborů)“ (a longer label was clipped) and caption with the computed number of simulated samples per n; slide 25 „Orientační hranici 4/n … známe z dřívějších lekcí“ (the L03 deck has no 4/n; the L03 skripta and the L04 deck do) and its note; slide 50 „ln je v R funkce `log()`“; slide 53 „AIC … tedy o 44,8 nižší“ instead of the ambiguous „ΔAIC modelu Posun mezi druhy“; note on slide 21 „z lekcí o první přímce a o testování“; „předpověď/předpovídá“ removed from slide 57 and two notes. Final offline deck render 2026-11-30 (R 4.5.1): 59 slides, HTML identical to `docs/index.html`, no „·“ and no „předpov“ in the PDF text; slides 24 and 53 inspected after the fixes. Left as is (LOW): slide 51 band clipped at the top of the plot (text consistent), slides 15 and 29 text close to the bottom edge, cramped x ticks in the first panel of slide 22. Q1 explanation „4 vyjde u Společné přímky“ holds for the printed whole numbers only (exact ΔAIC 3,20); kept as approved and flagged to Ondřej.

### Moodle `sebetest` bank (`_internal`, uncommitted on `main`)

- Brainstorm: separate read-only subagent with `question-brainstormer.md` (Sonnet at medium effort), saved as `_internal/moodle/ideas/L10_brainstorm.md` (40 ideas).
- First draft (D7): subagent (Sonnet at high effort, long multi-file authoring with R builders): `moodle/questions/L10/` (`L10.yaml`, `L10.selection.yaml`, `artifacts.R`, `generated/`), new builder `moodle/R/l10_scenarios.R`, no shared builder changed; the four audit families (`poly_9`, `poly_9_zapocet1`, `transformaceA`, `transformaceB`) rebuilt. 101 questions (U1 28, U2 35, U3 38), all nine formats; build and `test_pattern_checks.R` pass.
- `moodle/knowledge/L10.yaml` updated to the revised lesson by a separate subagent (Sonnet at medium effort): β̂ notation, ΔAIC within a response group, back-transformed band, SE of the exponent, Cook with 4/n, síla testu, new terms; 118 entries; `check_knowledge_file.R L10` passes. Not supported by the lesson: equations of a quadratic model with a factor (handled as U3 transfer from L07), interpretation of exp(slope) in a log–log model. `built_from` still names the last committed state; restamp after release.
- Ablation gate (Sonnet solver at medium effort, outputs removed): 8 data families above 0,40 in the first run. Independent key review (`question-reviewer.md`, Sonnet at high effort): 100 of 101 solved to the key; 4 blockers (`shapiro-n-v3` statement 4 key, `cook-ostrov-v3` false feedback, `aic-vs-biologie` missing table and inconsistent v1 key), 9 major (cues in the failing families, rounding in `shapiro-cteni`, cloze cross-reveal, β̂ notation and c/z, drop zones, head arithmetic), 8 minor. The 0/20 of `kandidati-formule` was a scoring artefact (backticks in the keys).
- Fix round 1 (all findings) → verification of the 13 changed families: 58 of 58 keys correct, one new blocker (`cook-ostrov-v2` zone covering the runner-up bar); fresh ablation: 4 families now pass, 5 still above 0,40. Fix round 2 (owner instruction: fix all findings) → 25 of 25 keys correct, no blocker; ablation: `koef-log-log` 0,00, `shapiro-n` 0,44, `transformace-tvar` 0,47, `mocninny-odvozeni` 0,60, `zaver-jednotky` 1,00 (common-source decoys, capital-letter key in v3). Fix round 3 (`zaver-jednotky` independent decoy exponents and lower-case options, `shapiro-n` contrary variant): 99 questions (U1 27, U2 35, U3 37), build and pattern checks pass; verification 9 of 9 keys correct; ablation `shapiro-n` 0,33 (passes), `zaver-jednotky` 1,00 (structural: the multiplier and its interval form the only consistent pair, and the key is the only substantive limitation). Remaining above 0,40 from the last runs: `zaver-jednotky` 1,00, `mocninny-odvozeni` 0,60 (3 variants), `transformace-tvar` 0,47; decision for Ondřej. These rounds go beyond the guide's budget of one review, one ablation run and one fix round, on the owner's instruction to fix all findings.

### Learning-materials changes, amendment D (2026-11-30)

Drafted by a fork of the coordinator (same model, inherited context), because the work is student-facing Czech prose whose statistical claims had to be checked against rendered plots. Line numbers refer to the final `Learning_materials/skripta.qmd` (4 096 lines).

- **Maths refresher**, new section 5.6 „Jak fungují mocniny, logaritmy a exponenciála?“ (2436–2756), placed after the box „Transformace, které mění jen polohu a měřítko“ and before „Jak logaritmus převádí násobky na stejné kroky?“. Bold-led paragraphs, no new heading levels:
  - powers: text-only equation, 10³ example, table of 10⁻² to 10³, 10⁰ = 1, negative exponent as division, 10^0,5 ≈ 3,16, „exponent mezi 0 a 1 dává výsledek mezi 1 a základem“, two power rules (words, numbers, symbols k, m, q);
  - log10 as the inverse of a power (text-only equation, list read from the table, general form, only positive numbers);
  - e ≈ 2,718, ln, exponenciála eˣ = exp(x), `log()` = ln in R, plus a box-warning „Častá chyba: log() v R není desítkový logaritmus“;
  - base conversion ln(x) = ln(10) · log10(x) as a linear transformation, so the base does not change shape or straightness on log axes;
  - three rules (product → sum, power → product, exp and ln undo each other) in the four-stage form, cited later as „pravidlo 1–3“;
  - exp/ln mirror figure; visible R chunk (`collapse: true`); box „Spočítejte bez kalkulačky“ with a collapsed „Možná odpověď“; two-line preview in words of the power law turned into a straight line (no S, c, z symbols, which stay in the collapsed ecologists' box).
  - New bold terms: mocnina, základ, exponent, desítkový logaritmus, číslo e, přirozený logaritmus, exponenciála; glossary call for the new slug `logaritmus`.
- **Log section 5.7** (2757–2834): the product rule now points to rule 1; the general formula and its symbol paragraph are replaced by one sentence; „přirozený logaritmus“ is no longer bold there.
- **Rules named** at the step exp(β̂₁ · ln 2) = 2^β̂₁ (3655: rules 2 and 3) and in the ecologists' box (3685: rules 1, 2 and 3).
- **Assumption checkpoint**, new section 4.7 „Splňovaly modely z předchozích lekcí předpoklady lineárního modelu?“ (1655–1971), at the end of part „Co lineární model předpokládá“:
  - callback to the four areas of the lesson on the first line (L03 „Co musí být rozumné…“: tvar vztahu, rozptýlení, tvar residuí, nezávislost), Cook's distance from the same lesson and the L09 workflow step 6;
  - box-rule „Pět kontrol po každém lineárním modelu“ (1 tvar vztahu, 2 rozptyl, 3 přibližně normální residua with the test read against n, 4 vlivná pozorování with 4/n, 5 nezávislost from the study design), stating that 1, 2, 3 and 5 are the L03 assumptions and 4 is not an assumption;
  - visible chunk refitting the five models with the original data and variables; five three-panel figures (residuals vs fitted values with a loess curve, except for the group model; Q–Q with a quartile line; Cook's distance with 4/n) from the new helper `R/plot_model_diagnostics.R` (ASCII, `cowplot` is locked in renv); a table of n, Shapiro–Wilk p, maximum Cook's distance, 4/n and the count above 4/n, explained in prose because kable captions do not appear in the Typst PDF;
  - activity „Posuďte pět modelů“ with an empty 5 × 5 table and a collapsed „Možná odpověď“ (filled table, one paragraph per model, whether the original conclusion changes);
  - an optional collapsed box „Doplňující: zkontrolujte sami další dva modely“ (L05 crabs and latitude, L07 knotweed) as paragraphs;
  - the old collapsed box „Doplňující: měly modely z předchozích lekcí přibližně normální residua?“ (old 1335–1407) is removed. Its iris and tree Q–Q plots are superseded by the five figures, and its table's claim that L08 showed no Q–Q plot was false (L08 shows one for `mod_interakce`).
  - Executable guards (`spocitat-kontroly-drivejsich-modelu`) protect every claim of the answer: Shapiro–Wilk p above 0,05 for iris, penguins and crabs and below for the geyser and the trees; all Cook's distances below 0,5; residual SD of *I. virginica* more than twice that of *I. setosa*; the two most influential crabs at least 1,5 times the third; most mid-length eruptions above zero.
- **Models and data** (n and coefficients checked against the source lessons): L03 kosatce `delka_listku ~ sirka_listku` from `iris` (n 150); L04 Old Faithful `cekani_min ~ delka_erupce_min` from `old_faithful_2024.csv` (n 117, not R's `faithful`); L06 tučňáci `hmotnost_tela_g ~ druh` from `palmer_penguins.csv` (n 342); L08 krabi modré formy `zadni_sirka_mm ~ delka_krunyre_mm * pohlavi` from `MASS::crabs` (n 100, the lesson's final `mod_interakce`); L09 Posun mezi druhy (n 63, existing `mod_stromy_posun`). The L04 and L06 CSV files are unchanged copies (identical SHA-256) with provenance in `data/README.md`. `palmerpenguins` is installed but not locked in L10 and `datasets::penguins` needs R ≥ 4.5, so the L06 file was copied.
- **Judgement from the rendered plots** (inspected as images): kosatce: shape violated (species wave), spread violated (fan), normality met (p 0,375), influence met, independence not visible; gejzír: shape doubtful (mid-length eruptions above zero, as L04 noted), spread met, normality doubtful (long right tail, p 0,020), influence met, independence doubtful (time-linked eruptions, as L04 noted); tučňáci: shape, spread, normality (p 0,051) and influence met, independence not visible; krabi: all four met (p 0,352; two crabs at Cook 0,15 and 0,14), independence not visible; stromy: shape violated (arch), spread met, normality violated as a consequence of the arch (p 0,004), influence met, independence not visible.
- **Model C loop-back** in 6.5 „Pomohl logaritmus také residuím?“ (3554–3566): box-question „Projde mocninný vztah všemi pěti kontrolami?“ with a collapsed answer (1–4 met, 5 open, pointing to the archipelago box). Step 2 of „Kdy transformaci použít a kdy ne?“ (4053) now points to the five checks, including independence.
- **slovnik**: new entry `logaritmus` (ln, log10, exp, three rules, base conversion, only positive numbers) appended to `glossary_data.yaml`; `Rscript R/render_slovnik.R` regenerated `pojmy.yaml` and `docs/slovnik_pojmu.html`. The earlier uncommitted entries are preserved.
- **Render and inspection**: `R/render_skripta.R` with R 4.5.1, clean (only file-owner warnings from renv); 74 pages (66 before). Pages inspected as images: 29–35, 43–48, 64, 66, 73. Iterations: `\!` before `\left(` garbled four formulas in Typst (all `\!` removed); one overlong text-only equation shortened; diagnostic-table headers and the activity-table column widths adjusted; the optional four-column table turned into paragraphs; the clipped „přirozený logaritmus“ label moved; the R chunk collapsed. The render's `_brand` sync also updated `theme/semantic-boxes.lua` (Typst colour for `box-extra`); this was not edited by hand.
- **Checks**: PDF prose has no decimal point (the only hits are section numbers, the `faraway` version and visible code or R output). `Rscript R/check_prior_practices.R L10`: 53 applied, 5 missing, 11 not triggered, unchanged; all skripta rows applied, and the 5 missing rows are the deck and exercise rows dispositioned above. `Rscript R/check_terminology.R L10`: one new hit („přímky modelu“ in the trees answer) fixed; no hits remain in the new sections; the other hits predate amendment D. No „·“ separator in the new text.
- **Not done** (coordinator or later): independent re-review with `vision-corrector.md` and `glossary-coverage-reviewer.md`; deck amendment (separate approval); `moodle/knowledge/L10.yaml` does not yet contain the refresher or the five checks; the HTML was not inspected visually.

#### Fix pass after the independent review (2026-11-30)

The lesson-vision reviewer (no HIGH findings; maths and the five-model calls confirmed) and the glossary-coverage reviewer reported to the coordinator, who forwarded the findings to the drafter. Applied in `Learning_materials/skripta.qmd` (now 4 128 lines; 4.7 at 1655–1992, 5.6 at 2457–2778):

- MEDIUM 1, independence: the activity asks for splněno, sporné or porušeno, and for check 5 the design („nevíme“ when unknown). Answer column 5 is now kosatce, tučňáci, krabi (interakce) and stromy „nevíme“, gejzír „sporné“, with a legend line. Each model paragraph has one design clause from its source: L03 one row per flower, selection not described; L04 recording only at available times and time-linked eruptions; L06 one row per penguin, selection not described; L08 one row per crab, equal numbers per group, selection not described; L09 each tree once, selection not documented. The closing line now reads „Z diagnostických grafů nezávislost nepoznáme; u gejzíru ji zpochybňuje způsob pozorování…“.
- MEDIUM 2: the refit chunk is now hidden (`echo: false`), and its code is shown through `ref.label` in the collapsed box „Doplňující: kód, který znovu odhadne modely z dřívějších lekcí“ at the end of 4.7. The checklist runs straight into the figures.
- MEDIUM 3: the refresher opens with the lesson question about multipliers; „Tvar rozdělení umí změnit logaritmus“ is removed; the closing preview („Kam pravidla vedou“) is shortened.
- MEDIUM 4: rule 2 is now „exponent × logaritmus umocňovaného čísla“. Rule 3 is now „základ umocněný na logaritmus čísla = toto číslo“, explained as „mocnina a logaritmus téhož základu se navzájem ruší“, with the examples 10^log10(1 000) = 1 000 and e^ln(1 000) = 1 000.
- MEDIUM 5: 7.1 now says that the slope lies between 0 and 1, so 2^β̂₁ lies between 1 and 2, citing the powers section. A guard (`exponent > 0`, `exponent < 1`) was added to the interval guard.
- MEDIUM 6: story-map rows for both headings were added under amendment D. The L05/L07 self-check is a compact three-column table again, as approved; no deviation remains.
- MEDIUM 7: the model C loop-back item 5 now reads „graf ji nerozhodne, rozhoduje uspořádání studie… na konci lekce tuto otázku jen položíme“.
- MEDIUM 9: the penguins paragraph now reads „p = 0,051, tedy těsně nad 0,05; při 342 tučňácích jsou ale odchylky na koncích Q–Q grafu drobné“. A guard p < 0,1 was added. MEDIUM 8: no change, as instructed.
- LOW:
  - „třemi pravidly pro logaritmy“;
  - ln(1 000) = ln(10) × 3 ≈ 6,908;
  - alt text „grafu“;
  - „U každého modelu vidíte stejné tři grafy“;
  - step 2 of „Kdy transformaci použít“ names „(tvar vztahu a rozptyl)“;
  - labels „krabi (interakce)“ in the tables, caption and paragraph, and „krabi (šířka)“ for L05;
  - the power rules are introduced with the common-base condition for the first rule;
  - the iris „slabě těžké chvosty“ sentence points forward to the new section;
  - the ecologists' box now opens with the words-only form;
  - layout: a page break before the power rules (the lead-in no longer ends p. 44), and the activity tables' column widths fixed so „krabi (interakce)“ does not wrap. „5 Transformace“ no longer starts at a page bottom.
- GLOSSARY: wrapped as listed by the reviewer:
  - chvosty-rozdeleni twice;
  - logaritmus in the outcomes, 5.6, 5.7, 6.4 (first prose use in the answer box) and 7.1;
  - kvadraticky-clen and r2 in the model C answer;
  - rozptyl in the check-2 label;
  - interval-spolehlivosti in the geyser paragraph; sklon at its first 4.7 use (iris paragraph); prumer in the penguins paragraph;
  - rozdeleni and transformace moved to their first 5.6 use;
  - kriticka-hodnota in 7.1; mocninny-vztah in 7.3; delta-aic in the trees box; kandidatni-model in step 4; sikmost in „Transformace není rituál“.
- **Checks after the fix pass:**
  - Render with R 4.5.1 is clean, so all `stopifnot` guards passed: 75 pages; 4.7 on pp. 29–36, 5.6 on pp. 44–48.
  - Inspected as images: pp. 29–36, 43–49, 65, 67, 68, 74, and after the last layout fixes pp. 32, 33, 44, 45.
  - `check_prior_practices.R L10`: 53 applied, 5 missing, 11 not triggered (unchanged).
  - `check_terminology.R L10`: no hit in 4.7 or 5.6; the remaining skripta hits predate amendment D.
  - PDF prose has no decimal point.
  - No R line over 80 characters in the new code; no duplicate chunk labels; no „·“ in the new sections.
- 2026-12-01: Roman labels I–V at Ondřej's request: I (kosatce), II (gejzír), III (tučňáci), IV (krabi, interakce), V (stromy). They appear in the figure titles (new `title` argument of `R/plot_model_diagnostics.R`), fig-cap and fig-alt, the numbers table, both activity tables, the answer paragraphs and the code-box comments. The intro states that the Roman numerals keep the models apart from checks 1–5. The activity-table headers lost their numerals so the six columns fit; the question now says that the columns follow checks 1–5. In the self-check table the L05 row reads „krabi, šířka“ to match. Render clean, 75 pages, 4.7 on pp. 29–36 (inspected as images).

#### Owner review comments 2026-12-01

Ondřej Mottl reviewed the skripta on 2026-12-01 and asked for four changes. Applied in `Learning_materials/skripta.qmd`:

1. **Intro order** („the callback is hammered in“). New order:
   - section 1 „Co prozradil oblouk v residuích stromů?“: L09 recall, visible tree read, residual plot, question with collapsed answer, ending on the bold open question „co dělat, když žádný kandidát složený z přímek nestačí?“;
   - a bridge („Tato lekce na ni odpoví… Zakřivené vztahy prozkoumáme na rostlinách Galapág; ke stromům se vrátíme na konci lekce…“);
   - the Galápagos image and paragraph, „Hlavní otázka“ and the ten-times prediction;
   - „Co se v této lekci naučíte“, then „Tvar rozdělení“.

   The opening „Abychom na otázku o ostrovech mohli odpovědět…“ is gone; nothing refers to islands before they are introduced. The `nelinearita` glossary call moved to the bridge. The tree chunks (`nacist-stromy`, `pripravit-residua-stromu`, `zobrazit-oblouk-residui-stromu`) are unchanged, so later reuse of `data_stromy` and `mod_stromy_posun` still works. **Decision recorded:** this departs from checklist item 26 in `_internal/.ai/authoring/lesson-workflow.md` (title → hook → callback → outcomes); it is Ondřej's decision of 2026-12-01 for L10, and the guidance file was not changed. PDF pp. 2–4.
2. **Information leak in „Co v tabulce chybí a co je neobvyklé?“**: „bude důležitá, až budeme hodnoty logaritmovat“ deleted. The sentence now reads „Hodnota není chybou, ale skutečnou nulou.“ The later warning box still refers back to „skutečnými nulami, které jsme našli při prohlídce dat“. PDF p. 9.
3. **Shape gallery in „Jak popsat tvar rozdělení slovy?“**:
   - Panel 3 („souměrné“) is now 3 000 draws from N(50; 10), an unmistakable bell. Panel 4 („těžké chvosty“) is 3 000 draws of 50 + 5·t₃: a narrower peak (IQR about 8 against 14) with values reaching about −10 and 92, where the bell ends at about 13 and 83.
   - Panels 3 and 4 share one horizontal range (`geom_blank`), and a light rug under both shows where the far values lie.
   - Panels 1, 2 and 5 keep exactly their earlier simulated values: the old draws are still consumed, which was verified with `identical()` in a scratch run.
   - Prose updated: the sentence on set sizes now says three sets of 300 and two of 3 000. The caption names the shared axis and the rug; fig-alt describes the new panels; the answer adds that panel 4's values reach further on the same axis.
   - The two later figures that reuse `data_galerie_tvaru` still match their text: the normal-curve overlay and the Q–Q gallery (bell straight with slight end wobble, heavy tails as an S). PDF p. 12, with knock-on figures on pp. 15 and 17.
4. **AIC table split** in „Můžeme porovnat AIC modelu pro počet druhů a pro jeho logaritmus?“:
   - Two tables replace the single one: „počet druhů“ (D 0,0; B 11,5; A 25,7) and „logaritmus počtu druhů“ (C 0,0; E 36,3). Each has its own ΔAIC and caption, plus a lead-in line naming the response and candidates, because kable captions do not appear in the PDF.
   - The lead-in paragraph now speaks of two tables.
   - The guard additionally checks that A, B, D and C, E share their responses.
   - A page break keeps the second table whole. PDF pp. 61–62.

Checks: render with R 4.5.1 clean (all guards passed); 76 pages; the intro pages, data check, gallery, the overlay, the Q–Q gallery and the AIC pages inspected as images. `check_prior_practices.R L10` 53 / 5 / 11 and `check_terminology.R L10` (14 skripta hits, all predating amendment D) are unchanged. 4.7 is now on pp. 29–36 and 5.6 on pp. 44–48.

#### Leak and flow review 2026-12-01

An independent reviewer read the whole 76-page skripta for information leaks and flow. It found no instruction leak and no premature ln, exp or log rule. Ondřej decided I1 and I8 himself. Dispositions:

- **I1, applied (Ondřej: neutral pointer).** The end of 5.6 („Kam pravidla vedou“ with the words-form power law and its log form) is replaced by „Pravidla 1 a 2 využijeme v části o tvaru vztahu.“ The derivation stays in the ecologists' box, whose opening now gives its own words form („Slovy:“) instead of pointing to the removed preview. **This changes the approved amendment-D row for 5.6 (its „two-line preview“), decided by Ondřej on 2026-12-01.**
- **I2, applied.** „Tuto vlastnost využijeme na konci lekce…“ → „Tuto vlastnost ještě využijeme.“ The link in 7.1 stays.
- **I3, applied.**
  - The paragraph ends at „…lineární model předpokládá.“, followed by the neutral lead-in „Co z toho plyne pro odezvu a prediktor?“.
  - The warning box „Častá chyba…“ is shortened to two sentences plus its forward reference to the part on the shape of the relationship.
- **I4, applied.**
  - After the candidates' residual grid: „Kandidáti se liší tím, jak jejich residua leží kolem nuly: u některých zůstávají vějíře nebo oblouky. Residua kandidáta, který vyjde nejlépe, zkontrolujeme podrobně po srovnání AIC.“
  - Opening of 6.5: „…má nejnižší AIC. Podrobně zkontrolujeme residua modelu C stejnými nástroji jako u přímky.“
- **I5, applied.** Heading 4.6 renamed from „Proč výsledek testu závisí na počtu pozorování?“ to **„Jak se výsledek testu mění s počtem pozorování?“**. The sentence „Odpověď na první otázku silně závisí na počtu pozorování“ is replaced by „Jak jeho odpověď souvisí s počtem pozorování, ukážeme simulací…“. No other reference exists in the skripta or deck. The old heading remains in historical records (stage-2 story map, the amendment table above) and in the `source` fields of `_internal/moodle/knowledge/L10.yaml` (entries at about lines 121, 125, 448 and 454), which this pass did not touch.
- **I6, applied.** The last sentence of „Z-skóre u šikmé veličiny klame“ („U silně šikmé veličiny samo z-skóre nestačí.“) is cut; the box stays before 5.5.
- **I7, applied.** The paragraph announcing that the logarithm changes the shape of the relationship is replaced by „Co transformace udělají se vztahem mezi plochou a počtem druhů? K tomu se dostaneme v další části.“ The rule box „Kdy používáme logaritmus a kdy odmocninu?“ keeps only the trees example of allometry.
- **I8, applied (Ondřej: pattern, no verdict).** No alt text contains „porušeno“, „splněno“, „předpoklad“, „vyhovuje“ or similar; all flagged alt texts were checked. The five-model alt texts are rewritten as pure description. They no longer use evaluative words such as „malé“, „velmi malé“, „daleko pod 1“, „neuspořádaný“ or „bez vějíře“, and they contain no data-derived numbers.
- **K1, applied.** „(homoskedasticita)“ removed from check 2; „vějíř (heteroskedasticita)“ stays.
- **K2, applied.**
  - L10 already used „část“ for the H1 parts („v části o tvaru vztahu“, „v části o předpokladech modelu“), as L06 and L09 do; no lesson used „kapitola“. All 14 „kapitola“ references now point to their real target, with „oddíl“ for H2 sections or „část“ for H1 parts, plus „výše“ or „níže“ where useful.
  - Examples: the referent of „Kterou částí to je, zjistíme…“ is now „v části o předpokladech lineárního modelu“ (it was „v další kapitole“, which was wrong); z-skóre in the ecologists' box is now „z části o transformacích“ (it was „z předchozí kapitoly“, also wrong).
  - „Kapitola“ no longer appears. This deviates from the reviewer's suggestion to keep „kapitola“ for H1, because the skripta and course already use „část“ for that level.
- **K3, applied.** The band is now described as „nejužší blízko průměru logaritmu plochy, tedy uprostřed rozsahu… stejně jako pás kolem přímky v lekci o nejistotě“. A new guard checks that the narrowest point lies within one grid step of the mean log area.
- **F1, applied.** „Předtím se ale musíme naučit popisovat tvar…“ is removed from the bridge. After the ten-times estimate: „Než na tuto otázku odpovíme, musíme se naučit popisovat **tvar**: tvar rozdělení hodnot i tvar vztahu.“ The optional island–tree sentence was not added, to avoid pre-empting the result.
- **F2, applied.** Part 5 opens „Vraťme se k přímce pro ostrovy. Selhala ve třech ohledech: …“. The optional closing sentence of 4.7 was not added.
- **F3, applied.** Check 4 now adds „Několik hodnot těsně nad 4/n je naopak běžné, zvlášť u větších souborů.“ This matches the „splněno“ calls and the counts in the numbers table.
- **F4, applied.** The running text after the transformation answer is reduced to the mechanism: „Proč to tak dopadlo? Logaritmus malé hodnoty od sebe roztáhl a velké k sobě stlačil…“. The `sikmost` glossary call moved into the answer box.
- **F5, applied.** The box „Který model má nejnižší AIC?“ is renamed „Je model C mnohem lepší než model A?“. The old title is referenced only in the `source` field of `_internal/moodle/knowledge/L10.yaml` (about line 481), which this pass did not touch.
- **F6, applied.** 5.7 now says „V modelech používáme `log()`; `log10()` se hodí pro popis os.“
- **Wording, applied.** „Tato lekce k tomu přidala…“ → „V této lekci jsme k tomu přidali…“.
- **Not applied, as decided:** I9 (the open „Odpověď na hlavní otázku“ box stays, as in L09); English comments in hidden chunks stay.
- **Layout:** a page break before the logarithm table in 5.7 keeps it whole on p. 49.

Checks:

- Render with R 4.5.1 is clean, so all guards passed, including the new band guard. 75 pages.
- Inspected as images: pp. 4, 11, 17, 18, 21, 22, 28, 29, 30, 36, 40, 41, 44, 46, 48, 49, 51, 52, 54, 59, 60, 61, 64, 66, 67, 71, 73, plus pp. 48–49 again after the page break.
- `check_prior_practices.R L10`: 53 / 5 / 11, unchanged.
- `check_terminology.R L10`: 13 skripta hits, all predating amendment D (one fewer, because a removed sentence contained „extrémně“).
- No decimal point in the PDF prose; no new R line over 80 characters.

### Presentation changes, amendment D (2026-12-01)

Every row of the approved presentation amendment D implemented (approval Ondřej Mottl, 2026-12-01, „P1 2, P2 2, P3 merges, P4 yes“). The deck has 61 slides; numbers below are those of the new render.

| Slide | Change |
| --- | --- |
| 10 „Co v tabulce chybí a co je neobvyklé?“ | Notes only: show the zeros as real values without saying yet why they matter. |
| 13 „Které slovo patří ke kterému tvaru?“ | Panels 3 and 4 with 3 000 draws each (normal; 50 + 5 · t₃) on one shared horizontal range with a rug; panels 1, 2 and 5 keep exactly the same simulated values (the old draws are still consumed); caption names the shared axis; alt text as in the skripta; guard that the heavy-tailed values reach further out on both sides. Slide 17 (Q–Q matching) reuses these data and still reads correctly (d on the line, e with ends bending in opposite directions). |
| 26 „Kterými kontrolami přímka ostrovů neprošla?“ (new) | Table of the five checks (Kontrola, Kde to poznáme, Přímka ostrovů); the island results appear row by row as fragments (oblouk, vějíř, dlouhý chvost with p from slide 24, Isabela with its Cook's distance from slide 25, „z grafů nepoznáme“); one tiny line with the test-against-n and Cook criteria; takeaway strip „Pět kontrol projdeme po každém lineárním modelu: 1 až 4 z grafů, 5 z toho, jak data vznikla.“; notes carry the full „co má platit“ sentences, the callbacks and „kontrola 4 není předpoklad“. |
| 27 „Prošly těmito kontrolami modely z dřívějších lekcí?“ (new) | Models I–V refitted as in the skripta chunk (same data, variables and n: 150, 117, 342, 100, 63); one figure with residual plots (orange loess, none for III) and Q–Q plots in five columns, n, test p and largest Cook's distance with 4/n under each column; the verdict row (identical to the skripta answer table) is revealed as a second, otherwise identical image stacked on top (`.r-stack`); takeaway „Porušená kontrola neznamená hned špatný závěr; ptáme se, co problém mění.“ Guards: iris species wave and fan, geyser mid-length eruptions above zero, tree arch by thirds of fitted height, normality p for all five, all Cook's distances below 0,5. |
| 28 „Co už o ostrovech víme?“ | Left panel: šikmé proměnné; přímka míjí většinu malých ostrovů; přímka neprošla kontrolami 1 až 4. |
| 30 „Co se změní, když od plochy odečteme průměr?“ | Former hectares slide merged: one line „Změní převod na hektary (`plocha_km2 * 100`) tvar histogramu?“ with the answer as the first fragment; centring figure smaller, its reveal moved into the right column and shortened (slope value in the notes). |
| 34 „Mezi kterými mocninami desítky leží plochy ostrovů?“ (new) | All islands on a powers-of-ten axis (10⁻² to 10⁴, ordinary values under each power), Onslow and Isabela labelled; powers, 10^0,5, product rule; pair prompt; fragment names the **desítkový logaritmus** with log10 of Isabela's area. Guards: smallest area exactly 0,01 and unique, largest exponent between 3 and 4. |
| 35 „Proč v R píšeme `log()`, a ne `log10()`?“ (new) | e, **přirozený logaritmus**, `log()` and `exp()`; visible R chunk; base change as a rescaling („mění měřítko, ne tvar“); rule box with rules 1–3 worded as in the skripta; no-calculator items and their answers as two fragments. |
| 36 „Jak logaritmus převádí násobky na stejné kroky?“ | Fragment names rule 1; notes no longer explain ln versus log10. |
| 37 „Stejné ostrovy na čtyřech škálách“ | Former vote slide merged: four compact cards with the vote prompt first, histograms as fragment 1, circles on odmocnina and logaritmus as fragment 2, then the bullets; figure 2,5 in high, y breaks 0, 10, 20; third bullet shortened. |
| 49 „Pomohl logaritmus také residuím?“ | Prompt „Projde mocninný vztah pěti kontrolami? Porovnejte s residui přímky.“; reveal goes through checks 1–5 with the test p, the largest Cook's distance, 4/n and one island just above it; guards as in the skripta. |
| 52 „Kolikrát víc druhů má dvakrát větší ostrov?“ | Line „Exponent leží mezi 0 a 1, proto násobek leží mezi 1 a 2.“ with a guard; notes name rules 1–3 in the derivation. |
| 53 „Desetkrát větší ostrov…“ | Alt text and notes: in species the band is widest at the largest islands; on the log scale narrowest near the mean of log area (new guard within one grid step). |
| 55 „Zmizí oblouk v residuích stromů…“ | Reuses `data_stromy` and `mod_stromy_primka` from slide 27 instead of refitting. |
| 59, 60 | Step 2 „projděte pět kontrol“; summary bullet 2 as approved. |
| `GENERATED_IMAGES.md` | Positions: G2 38, gallery 39, G3 46, G4 61. |

Deviations from the approved wording, all for layout or reuse:

- Slide 27 does not call `R/plot_model_diagnostics.R`. That helper returns three panels per model in one row; the deck needs two rows by five columns. A deck-local function keeps its conventions (loess smoother, none for III, Q–Q line through the quartiles) in the deck's semantic colours, and Cook's distance appears as numbers under each column.
- Slide 26 shows short check names; the full „co má platit“ sentences are in the notes. Slide 27's takeaway drops the sentence about the trees, which moved to the notes. Slide 30 shows the hectares question with inline code instead of a code chunk and no hectare histograms (they are in the skripta). Slide 28 keeps „přímka míjí většinu malých ostrovů“.

Checks:

- Render: `R/render_presentation.R` with R 4.5.1 in offline PollsLive mode. Sync mode refused because the branch has no upstream. The client cache failed Git's ownership check; after verifying that its HEAD equals the pinned `clientRevision` 17a62daf… and its tree is clean, the render ran with a process-only `safe.directory` (`GIT_CONFIG_COUNT`), no global Git change. Final render 2026-12-01 15:41, exit 0, „Printed 61 slides“, `presentation.html` identical to `docs/index.html`.
- Inspected from the PDF: all 61 slides as sheets; 26 and 27 also at full size. Four slides overflowed in the first render (26, 27, 30, 37) and were fixed; 36 and 26 end close to the slide number but are not clipped.
- PDF text: no „·“; decimal points only in R output; no lesson codes; „znovu“ only in the approved PollsLive option on slide 6; no „předpov“, „kapitol“ or „homoskedast“.
- New R lines at most 80 characters; files are UTF-8 without BOM and without U+FFFD.
- Object locality: everything new is assigned on its first-use slide (13, 27, 34, 49, 53); slides 26 and 49 reuse objects from slides 24 and 25; slide 55 reuses the tree model from 27; the removed `plocha_ha` had no later use.
- Heading strip reads as a content sequence; first visible uses of exponent, desítkový logaritmus, e, ln, `exp()` and rules 1–3 are on slides 34–35, before slides 36 and 52 use them; independence first appears on 26 as a callback.
- Furniture: at most 3 component-led slides in any run of 5 (32–36 reaches 3).

Not done: independent review with `vision-corrector.md` (coordinator); the HTML fragment states, including the `.r-stack` overlay on slide 27, were not inspected in a browser (the PDF final state is correct); timing not measured (estimate 10–12 minutes added, 3–4 saved by the merges). Open: slide 27's numbers and verdict lines are about 12–13 px at 1050 × 700, readable on screen but small for the back of a large room.

#### Fix pass after the independent review (2026-12-01)

All 14 items of the coordinator's review applied; slide numbers unchanged (61 slides).

| Item | Slide | Change |
| --- | --- | --- |
| 1 (HIGH) | 27 | Numbers, verdict lines and remaining tick labels at 12,5 pt in a 10-inch figure (about 16 px at 1050 × 700); numbers shortened to „n = 150; p = 0,38“ and „Cook 0,10 (4/n 0,03)“ (three decimals for p below 0,1, so 0,051 stays visible); Q–Q tick labels and residual x tick labels dropped; verdict reveal still a fragment, cells unchanged. |
| 2 | 27 | Column titles „I (kosatce)“ … „V (stromy)“ as in the skripta, with „délka ~ šířka lístku“, „čekání ~ délka erupce“, „hmotnost ~ druh“, „šířka ~ délka * pohlaví“, „výška ~ průměr + druh“ underneath; alt text includes them. |
| 3 | 35 | Retitled „Který logaritmus počítá v R funkce `log()`?“; one visible code block (`collapse: true`); rule 3 with the converse $\ln(e^{q}) = q$; „Pravidla platí pro ln i pro log10.“ in the rule box; notes say why models use the natural logarithm. |
| 4 | 26 | Column 2 „graf residuí: tvar pásu“ and „graf residuí: šířka pásu“. |
| 5 | 58 | „nezávislost ostrovů grafy nerozhodnou“. |
| 6 | 28, 59, 60 | Speaker notes added. |
| 7 | 30 | Heading „Co se změní při převodu jednotek a při centrování?“. |
| 8 | 36 | `exp(log(8))` and the `exp()` sentence removed (also from the notes); `log(0)` and the zeros kept. |
| 9 | 28 | „přímka neprošla kontrolou tvaru vztahu, rozptylu, tvaru residuí ani vlivu“. |
| 10 | 55 | „… o 44,8 nižší (z nezaokrouhlených hodnot)“. |
| 11 | 37 | „**Ve dvojici:** rozhodněte u každé karty, zda změní tvar.“ |
| 12 | 10 (notes) | Ratio computed inline (`plocha_max / plocha_min`). |
| 13 | 26, 34, 36 | 26: shorter tiny line; 34: figure 2,25 in high; 36: shorter after item 8. All three now end clear of the slide number. |
| 14 | 24–28, 33–37, 35–39 | Checked by eye: at most 3 component-led slides in each window (33, 35, 37 and 35, 37, 39); no change needed. |

Checks: offline render as before, final 2026-12-01 15:58, exit 0, 61 slides, HTML identical to `docs/index.html`; slides 26, 27, 34, 35 and 36 inspected at full size, 25–32, 53–60 as sheets. PDF text: no „·“; decimal points only in R output; no lesson codes; „znovu“ only in the approved PollsLive option; no „předpov“, „kapitol“ or „homoskedast“. All guards passed (clean render); new R lines at most 80 characters; UTF-8 without BOM. No new objects outside their first-use slide (`vzorec` is a column of the slide 27 table). Not done: HTML fragment states in a browser.

#### Independent review of the deck (2026-12-01)

Separate read-only reviewer subagent with `.ai/agents/vision-corrector.md` (Sonnet at high effort: a checklist-led review of a scoped set of slides, no authoring), on the 15:41 render. Verdict: ready for human review after slide 27; one HIGH (slide 27 legibility), seven MEDIUM (slide 35 heading, rule citations and density; slide 58 independence bullet pre-empting slide 61, which predates amendment D; slide 26 column 2 echoing the answers; slide 27 models not identified; missing notes on amended slides), nine LOW; no knowledge, information or instruction leak rated HIGH; maths on slides 34–35 and the slide 27 verdicts against the skripta table confirmed. The coordinator sent 14 items to the drafter (table above). Not changed by decision: the outcomes and divider wording (stage-4 approved; the reviewer noted that they pre-state which transformations change shape, so the votes on 33 and 37 are partly recall), lesson codes in notes, the slide 13 alt text.

Re-check by the same reviewer on the 15:58 render: items 1–5 and 7–13 resolved; item 6 resolved for the amended slides 28, 59 and 60, while the unchanged slides 3, 33, 44 and 57 still have no notes (outside this amendment); item 14 left as checked by the drafter. No new problems. Verdict: ready for human review. Not verified by anyone: the HTML fragment sequence in a browser, including the stacked verdict image on slide 27.

### Amendment E changes (2026-12-01)

Drafted by the coordinator after approval E1–E5, as approved; no new headings and no new glossary terms. Deviations from the story map are listed at the end.

Learning materials (`Learning_materials/skripta.qmd`):

| Place | Change |
| --- | --- |
| „Co ukazují residua přímky?“ | Opening paragraph explains the simulation in words: fitted value + normal deviation whose SD equals the residual SD of the line, with the R label *Residual standard error*. Chunk `simulovat-sestavu-primky` holds student-style base R: `set.seed(seed = 900723)`, `simulate()`, `lapply()`, `sample()`, `append()`. A hidden chunk adds guards; the figure shows 20 panels. Box „Který graf patří skutečným ostrovům?“ is followed by a collapsed answer: panel 18 (inline); all 15 smaller islands below zero; crowding to the left common to all panels; Isabela far right. Collapsed box „Doplňující: jak jsme simulované grafy vytvořili“: Buja et al. 2009 with DOI link, the 1-in-20 = 0,05 reasoning, and the code shown through `ref.label`. The existing answer „Co residua prozrazují?“ adds that crowding alone does not matter, as the simulations showed. |
| „Splňovaly modely…?“, after the five-check box | Box „Které kontroly jsou nejdůležitější?“: the Gelman, Hill & Vehtari order with links to the book's page, and the E4 stance sentence. Normality matters mainly for „predikce“ of single new observations (course term, not „předpověď“). Check 4 is absent because it is not an assumption. |
| End of „Splňovaly modely…?“ | Collapsed box „Doplňující: vyzkoušejte si čtení grafů“ with four links, each opened by the coordinator on 2026-12-01 (HTTP 200; page text checked for the features named): Residual Plot Analyzer (Quiz Mode; CC BY-NC-SA, link only); Normal Q-Q Plot Explorer (sample size, simulated 95% bands, rejection rate over repeated samples; no licence stated, link only); GeoGebra leverage, studentized residual and Cook's distance (movable case A; link only); Vanhove (2019). JavaScript behaviour itself was not tested. |
| „Pomohl logaritmus také residuím?“ | Q–Q lineup for model C. The panel is drawn before the simulation, so it differs from the line's: panel 17. Box „Najdete skutečný Q–Q graf mocninného vztahu?“ and a collapsed answer: 1 in 20 by chance; simulated Q–Q plots vary at 30 islands; the Shapiro–Wilk test gives p < 0,05 in 1 of 19 simulated sets (inline). A collapsed code box follows, then the existing three plots. |

Presentation (`Presentation/presentation.qmd`; slide numbers of the 61-slide render):

| Slide | Change |
| --- | --- |
| 22 (new) | „Který z dvaceti grafů residuí patří skutečným ostrovům?“: 4 × 5 panels, pair prompt, reveal of panel 18 and the giveaway, takeaway strip on the crowding common to all panels; notes cover the simulation, vote handling, Buja et al. 2009 and about 3 min. |
| 23 | Prompt compares with the bell and with the simulated panels. |
| 27 | Last fragment „Nejvíc záleží na tvaru vztahu (1) a nezávislosti (5), nejméně na normalitě residuí (3).“ The tiny-text line moved to the notes (first render overflowed, as foreseen in the story map); notes give the ranking source and the stance. |
| 33 | Notes carry „Z-skóre u šikmé veličiny klame“ from the dropped Fernandina slide. |
| 48 (new) | „Najdete skutečná residua mocninného vztahu?“: 4 × 5 Q–Q panels, reveal of panel 17, takeaway on chance wobble at 30 islands; notes give the 1-of-19 Shapiro–Wilk count (inline). |
| 49 | Notes: the Q–Q panel there is the real panel from slide 48. |
| dropped | „Je Fernandina výjimečnější plochou, nebo výškou?“ and „Stejní savci v kilogramech a po logaritmu“ (E3). |
| `GENERATED_IMAGES.md` | G3 now on slide 45; the others unchanged (9, 38, 39, 61). |

Guards (both artifacts):

- Raw-line lineup: all smaller islands below zero; the real panel has the smallest SD of the smaller islands' residuals and the largest |residual| relative to its SD; Isabela is the largest fitted value.
- Model C lineup: the real panel is not among the five panels furthest from a straight Q–Q line; its position differs from the raw-line panel; at least one simulated set has p < 0,05.

The new deck chunks run without warnings in isolation. Deck R warnings: 35 against 34 before; the extra one does not come from the new chunks, and its source was not traced.

Deviations from the approved story map:

- The raw-line answer describes what the plot shows: tight below zero for the small islands, a few far above. It does not use the textbook words „oblouk“ and „vějíř“, which the existing three-panel slide and box name.
- The source note adds the 1-in-20 reasoning.
- The model C answer adds the 1-of-19 Shapiro–Wilk count.
- The slide 27 line was shortened to fit one line; the „pro odhad přímky“ nuance is in the notes.
- Terminology: „residuální směrodatná odchylka“ with the R label; „predikce“ instead of „předpověď“.

#### Independent review of amendment E (2026-12-01)

- **Reviewer:** a separate read-only subagent with `.ai/agents/vision-corrector.md` (Sonnet at high effort, as for amendment D: a checklist review across many rule files, no authoring). It reviewed the skripta render of 21:06 and the deck render of 21:09.
- **Verdict:** ready for human review once the MEDIUM items are decided.
- **Findings:** no HIGH; 5 MEDIUM; 8 LOW.
- **Confirmed:**
  - no knowledge leak;
  - the statistics: simulation from the fitted model, 1 in 20, 1 of 19, crowding;
  - panel numbers consistent between the skripta and the deck;
  - the ranking matches the source;
  - nothing depends on the dropped slides.

Coordinator's resolutions:

| Item | Resolution |
| --- | --- |
| M1 deck 22 and 48 legibility | 2 × 10 grid (`fig-width` 14, `fig-height` 4), so each panel is about twice as tall. Points 2,4 and strip numbers 16. |
| M2 skripta Q–Q answer over-claims | Rewritten: the real residuals cannot be told apart from the simulated ones by eye, which is consistent with the model meeting the assumptions. „dokonce“ removed; the 1 of 19 is tied to the significance level 0,05. |
| M3 ranking box type and numbering | `.box-rule`. Bullets instead of 1–6, with „od nejdůležitějšího po nejméně důležitý“, so the rank and the check numbers no longer clash. |
| M4 slide 27 reads as the global ranking | „Z těchto pěti kontrol záleží nejvíc na …“. |
| M5 slides 21–25 dense run of pair tasks | Slide 23 prompt made a whole-class question (no „Ve dvojici“). |
| L6 alt texts state the giveaway | Skripta and deck alt texts made generic: „panely se liší tím, jak jsou body vlevo rozložené kolem nuly“. |
| L7 authoring comment in student code; chunk options | Comment „Náhodně zvolíme panel pro skutečná residua modelu C“. `message: false` and `warning: false` added to both shown simulation chunks. |
| L8 grammar | „grafem residuí podle odhadnutých hodnot“. |
| L9 unguarded counts and claims; hidden-code style | Guards for 20 panels in both lineups, and for smaller islands on both sides of zero in every decoy (skripta and deck). The deck's hidden code uses `purrr::map`; long lines were wrapped; the RNG stream is unchanged, so the panels stay 18 and 17. |
| L10 duplicate glossary links | A section check against HEAD found three new duplicates (`sklon` in „Splňovaly modely…?“; `qq-graf` and `shapiro-wilkuv-test` in „Pomohl logaritmus…?“). The later occurrence of each was unwrapped. |
| L11 „vůbec“ | Removed. „proto“ is kept because the book says „Thus we do not recommend …“. |
| L12 word order | „Jak moc jste si svou volbou jistí?“; deck „19 panelů ukazuje simulace přímky …“. |
| L13 slide 33 notes unguarded | Hidden chunk computes Fernandina's area rank and z-score, with a guard (rank at most 3, |z| below 1). The notes give both inline. |

Not verified by the reviewer: R guards (it ran no code), HTML fragment states, external links (coordinator-checked), the untraced extra deck warning, and the full glossary-coverage pass. Possible heavier dashed lines in row 1 of the skripta figure: checked in the re-render below.

Final renders after the fixes: skripta 2026-12-01 21:20 (81 pages) and deck 21:22 (61 slides; PollsLive offline, as before). Both exited with 0 and all guards passed. Text checks on both PDFs: no „·“, no „předpov“, no lesson codes, no sequencing words on slides 22, 27 and 48. Checked by eye: deck slides 22, 27 and 48 fit, with panel 18 clearly distinct on 22. Skripta lineup figures sit on the same page as their introduction (pp. 22 and 65), and the ranking box is on p. 33.

Not done:
- a re-check by the reviewer of the fixed versions;
- HTML fragment states in a browser;
- a timed run of the two lineup votes.

Changed sheets sent to the owner for review.

#### Follow-up: deck lineups reduced to 10 panels (2026-12-02)

Owner's request: twenty panels are too many to search on a slide, so the deck uses 10.

| Item | Change |
| --- | --- |
| Deck slide 22 (raw line) | 9 simulated panels plus the real one, in a 2 × 5 grid (`fig-width` 14, `fig-height` 4,4). Title „Který z deseti grafů residuí …“; prompt „9 panelů ukazuje simulace …“. The real panel is now 2. |
| Deck slide 48 (model C, Q–Q) | 9 simulated panels plus the real one, 2 × 5. The real panel is now 1. One of the 9 decoys has Shapiro–Wilk p < 0,05 (p = 0,049). |
| Speaker notes | Chance hit 1 z 10 = 0,1. Slide 22 notes add that the skripta use 20 panels, where 1 z 20 matches the significance level 0,05. |
| Guards | 10 panels in both lineups. For model C, the real panel is not among the three panels furthest from a straight line (it ranks 9 of 10). All other guards are unchanged and pass. |
| Skripta | Unchanged: 20 panels, because the reader has time and 1 z 20 is tied to the significance level 0,05 in the supplementary box. |

The positions 2 and 1 are the draws from the course seed (`set.seed(seed = 900723)`); they were not chosen. Deck re-rendered 2026-12-02 08:26 (61 slides, PollsLive offline), exit 0, all guards pass. No „·“ and no „dvaceti graf“ left in the PDF. Slides 22 and 48 checked by eye: both fit. No independent review for this small change.

#### Owner comments on the skripta, 2026-12-02

Ondřej Mottl commented on the skripta on 2026-12-02. Applied:

| Comment | Change |
| --- | --- |
| „Jak popsat tvar rozdělení slovy?“: rug in only some panels | The rug now runs under all five histograms. The caption and fig-alt say so (skripta p. 12). For consistency the same change was made to the deck's copy of the gallery (slide 13). |
| „Co ukazují residua přímky?“: 10 instead of 20 panels | Both skripta lineups now use 9 simulated panels plus the real one, in a 2 × 5 grid (`fig-height` 4, points 1,5), as in the deck. The code, the guards (10 panels; for model C the real panel is not among the three furthest from a straight line), the captions, alt texts, questions and answers were updated. The real panels are 2 (raw line) and 1 (model C), identical to the deck because the code and seed are the same. The Buja box now says 1 ku 10, tedy 0,1, and that with twenty plots it would be 0,05, the usual significance level. The model C answer says 1 ku 10 and „u 1 z 9 simulovaných souborů“; „Při hladině významnosti 0,05 to nepřekvapí“. The slide 22 notes no longer say that the skripta use 20 panels. |
| Ranking box: tone down; do not say „Kontrolu normality residuí proto nedoporučují“ | The box opens with the course rule („Všech pět kontrol děláme po každém modelu. Problémy, které odhalí, ale nejsou stejně vážné.“), keeps the ranking, and says that normality matters least for the slope and intercept and more for predikce. It closes „Kontrolu normality ale nevynecháváme: dlouhý chvost residuí často prozradí jiný problém.“ The authors' advice against checking normality is no longer mentioned in the skripta or in the slide 27 notes. **This changes the approved E4 wording, by Ondřej's decision of 2026-12-02.** |

Renders: skripta 2026-12-02 09:17 (81 pages), deck 09:20 (61 slides, PollsLive offline); both exit 0, all guards pass. Text checks: no „nedoporuč“, „Dvacet“, „z 19“, „1 ku 20“, „·“ or „předpov“ in either PDF. Inspected as images: skripta pp. 12, 22, 23, 33, 65 and 66; deck slide 13. No independent review for these owner-directed edits.

Found during the checks, not fixed: closing Czech quotes („…“) render as low quotes in the Typst PDF. Quarto 1.11.9 writes the Unicode “ as a straight `"` into the Typst file, and Typst then sets the unpaired quote as an opening „. A minimal test document reproduced this. Straight quotes on both sides render correctly. Counts of low against high quotes in the current skripta PDFs: L01–L05 and L11 balanced; L06 37/7, L07 13/1, L08 7/1, L09 15/1, L10 41/2, L12 9/0. This affects the lessons rendered since about 2026-11-06, and the fix belongs in the shared render chain (`_brand`), so it awaits the owner's decision.

Quote fault fixed in `_brand` on 2026-12-02, at Ondřej's request („fix the quotes in _brand now“). In `_brand/lua/semantic-boxes.lua` (uncommitted, on `main`), Typst output only:
- the quotes “ ” ‘ ’ go to Typst as raw text, exactly as typed;
- a ” that closes an open „ prints as “. Pandoc reads a straight closing quote after „ (the L12 style „slovo") as ”;
- box titles given as a `title` attribute are parsed and handled the same way (the L06 title „druh určuje hmotnost tučňáka“).

HTML output is untouched. A test document gave correct glyphs in body text, emphasis inside quotes, the L12 style, a box title and a table cell, while English “en”, apostrophes and straight-quote `Quoted` text were unchanged. The L10 skripta was re-rendered 2026-12-02 09:45 (81 pages, exit 0; `theme/semantic-boxes.lua` copied from the local `_brand`). The PDF now has 22 „ and 22 “, matching the source. The other affected lessons (L06–L09, L12) get the fix at their next render; renders that download `_brand` from GitHub get it only after `_brand` is pushed.

#### Owner comments on the deck, 2026-12-02

Ondřej Mottl commented on the deck on 2026-12-02. The coordinator answered his four questions and proposed changes and five decisions. Ondřej approved all five as recommended („As recommended“, 2026-12-02), without revisions:

1. the three exact PollsLive questions below (the teaching-content approval of the quiz; the integration map is unchanged);
2. adjusted R² inside each AIC table only, without comparing D with C;
3. the same first learning outcome (the linear model's requirements) also in the skripta;
4. no check numbers in the deck; the skripta keeps its numbering, which follows the order in which the graphs are read;
5. unattended work through implementation, renders and the independent review.

| Comment | Change |
| --- | --- |
| Quiz Q1, Q2: test understanding, not memory of L09 values | New simulated data (`set.seed(seed = 383)`; 40 plants; height ~ fertiliser dose + light). Q1: ΔAIC of model Hnojivo from the AIC table 264, 244, 257, 236 (keyed 8; exact 7,9). Q2 keeps its idea; the image shows the model Hnojivo + světlo (k 3, R² 0,55, adjusted R² 0,53) and the options are value pairs (keyed R² 0,56 and adjusted R² 0,52, the simulated result). |
| Quiz Q3: we have not taught what to do with an arch | Q3 now asks for the order of five shuffled, numbered steps of the L09 workflow (L09 skripta steps 1, 2, 3, 5 and 6, shortened). Keyed 4 → 2 → 5 → 1 → 3; distractors start with the data, choose candidates after the comparison, or look at the data only after the comparison. Card 5 reads „Sestavte biologicky zdůvodněné kandidáty“, shortened from the approved „Sestavte sadu biologicky zdůvodněných kandidátů“ because the longer text did not fit the image; meaning unchanged. |
| Shapiro slide: sample-size simulation not liked | Chart and pair question removed. The slide keeps the `shapiro.test()` output and adds a warning box (test depends on the number of observations; histogram and Q–Q plot first; a large p-value does not mean normal residuals). The simulation stays in the skripta and is mentioned in the notes. |
| Separator before the checks table; rows by importance | New section slide „Kontrola předpokladů lineárního modelu“. Rows: tvar, nezávislost, rozptyl, normalita, vliv, header „Kontrola (od nejdůležitější)“, no numbers. The importance sentence is removed; the notes give the GHV ranking and say that influence is not an assumption and therefore last. |
| Earlier models: three examples and residual histograms | Only I, II and V; a histogram row between the residual and Q–Q rows; verdict lines in importance order without numbers. Title shortened to „Prošly kontrolami dřívější modely?“ so the figure fits. III and IV remain in the skripta (notes say so). |
| Transformation section: state, not ask; before/after histograms | New slides „Jednotky a centrování“ (km², ha, centred area revealed column by column; the intercept after centring as a final fragment), „z-skóre“ (formula, `scale()`, histograms, Fernandina's area z-score 0,43), „Mocniny a desítkový logaritmus“, „Přirozený logaritmus“ (worked examples), „Logaritmus převádí násobky na stejné kroky“ (complete table), „Logaritmus plochy ostrovů“, „Odmocnina plochy ostrovů“, „Přehled transformací“, „Transformace v biologii“. Removed: the Fernandina height calculation, „Odstraní z-skóre šikmost?“ and „Stejné ostrovy na čtyřech škálách“. |
| Four scales: why is logaritmus not marked correct | Both cards were marked in the source. The roughnotation extension (`_extensions/EmilHvitfeldt/roughnotation/rough.js`, `fragmentshown` handler) annotates only `event.fragment`, the first of several fragments revealed in one step, so only „odmocnina“ was circled; the PDF shows no circles. The slide is removed; no other slide reveals two circles in one step. The extension itself is unchanged. |
| „Která křivka tvrdí … co by biolog nepřijal?“: answer unclear | Replaced by „Podle které křivky by největší ostrov měl méně druhů než menší ostrovy?“; notes give D and accept E and A as biologically implausible too. |
| AIC slide: why not compare adjusted R² of D and C | Adjusted R² column in each table (A 0,36, B 0,60, D 0,74; E 0,16, C 0,75); the closing line says the values of D and C look alike but describe the variability of different responses. Guards: D and C within 0,05 of each other; within each table the highest adjusted R² belongs to the lowest-AIC model. Coordinator's check: C's R² for the counts themselves (back-transformed) is 0,71, D's 0,76. |
| „Může být odezva šikmá …?“: unclear | Slide removed; the point is made by the earlier multiple-choice question (its notes no longer refer forward). |
| exp() out of nowhere on „Desetkrát větší ostrov …“ | Warning box removed; the notes now say that the curve is back-transformed with `exp()` and describes a typical island. |
| B/D/E matching too hard | Stated cards B, E and C, each with name, formula and the reading sentence, revealed one by one; D in the notes. |
| Main outcome: requirements of the linear model | New first learning outcome in the deck and in the skripta („po každém lineárním modelu zkontrolovat, zda splňuje své předpoklady … a posoudit, co jejich porušení znamená pro závěr“); „Co si odnést“ opens with a box naming the four requirements in order of importance plus the influence check. |

PollsLive files: `quiz.json` (new IDs `delta-aic-hnojivo`, `nahodny-prediktor`, `poradi-kroku`; keys `osm`, `r2-neklesne-adj-klesne`, `spravne`), `R/render_pollslive_assets.R` (rewritten; guards for the printed and exact AIC, ΔAIC, R² and adjusted R² values, distractor values, and the card order), `R/verify_pollslive_assets.R`, and the images `l09-aic.png` (`73a8dd1c74e7d19391055703b88f31a4b6afdb4c14dcd765c29b205add6f0ec7`), `l09-r2-adjustovane.png` (`a9a9bb3b37830b51b0dd5699ba5a26e13945454ceb5b5135ec4470bbf3a9949f`), `l09-postup.png` (new, `87fb3e085eca37e41f89a620b89e9887cafca03ec2f781b4a7e41e3e35306f1e`); `l09-oblouk-residui.png` deleted. Each image rendered twice byte-identically. Answer key D C B, as before, so the course-wide balance is unchanged. `node pollslive/validate.mjs` passes; `R/verify_pollslive_assets.R` exits 0. The activation in `_pollslive` must be renewed for the new quiz (activation PR, Ondřej approves the `test` run).

Render: deck 2026-12-02 (61 slides, PollsLive offline), exit 0, all guards pass. Inspected as images: slides 4–7, 25, 28, 29, 32–38, 45, 48, 50, 54, 60; overflow fixed on 29 (title, verdict numbers, row labels), 32 and 33 (clipped axis labels), 35 (examples as a list) and 48 (shorter closing line); Q3 image enlarged. Not verified: fragment states in the HTML.

Skripta: the new first learning outcome is the only change; re-rendered 2026-12-02 11:36 (81 pages, exit 0); the bullet checked on p. 4.

Independent review of the deck after these changes: a separate read-only reviewer subagent with the canonical prompt `.ai/agents/vision-corrector.md` (Sonnet at medium effort, because it is a complete-presentation review), 2026-12-02. Verdict: all eleven approved changes implemented correctly, quiz keys and distractors correct and unambiguous, no stale references, no blocker. It could not view the PDF pages (no image renderer); the coordinator inspected the changed slides as images instead.

- Fixed: the warning box on „Co přidá test normality residuí?“ used „nejdřív … potom“ (banned sequencing words), now „O tvaru residuí proto rozhoduje histogram a Q–Q graf, test čteme spolu s nimi“; „Co už o ostrovech víme?“ said „tvaru residuí“, now „normality residuí“ as in the table; the slide with cards B, E and C is titled „Jak číst koeficient po logaritmování?“, because C logs both sides; a guard `aic_c < aic_d` for option A of the AIC question.
- Open, for Ondřej: nine stated slides from „Jednotky a centrování“ to „Transformace v biologii“ have no student task (about 15 minutes); the reviewer recommends one 30-second hands-up prediction before the logarithm histogram.
- Left as is: check numbers differ between the skripta (reading order) and the unnumbered deck table (importance), as approved; the Q2 distractor value pairs are not internally consistent with n = 40 (they encode the misconceptions, the key is unique); the Q3 card 3 shortens L09 step 6; the notes on the last slide say „v příští lekci“ (deliberate, L11 is the count-model lesson in 2026/27); seven section dividers.

Final deck render 2026-12-02 after the fixes: 61 slides, exit 0, `presentation.html` identical to `docs/index.html`.

#### Owner comments on the deck, second round, 2026-12-02

Ondřej Mottl, 2026-12-02: „Add the prediction“ (the reviewer's open item) and four slide comments. Applied:

| Comment | Change |
| --- | --- |
| Add the prediction | „Logaritmus plochy ostrovů“: hands-up prediction (A stejně šikmý; B méně šikmý, ale stále šikmý; C přibližně souměrný) while only the km² histogram shows; the logarithm histogram is revealed as an overlay; notes: about 30 s, correct C. |
| „Z čeho se skládá počet druhů jednoho ostrova?“: purple vertical line from zero to the point on the line | Purple segment from 0 to the fitted value (138) below the orange residual segment; fig-alt updated. |
| „Kterými kontrolami přímka ostrovů neprošla?“: tiny figures of the observed pattern | New column „Vzor“ with four tiny figures, revealed with each verdict: residuals with the orange smoother (arch); residuals with orange lines fitted to the absolute residuals (fan, guard: positive slope); Q–Q plot (tail); Cook's distances with Isabela orange. No figure for independence. To fit: title „Kterými kontrolami přímka neprošla?“, header „Kontrola“ with „(Kontroly od nejdůležitější.)“ in the prompt, row label „nezávislost“. |
| „Prošly kontrolami dřívější modely?“: results one by one; white areas | Verdicts revealed one model at a time (I, then II, then V), as three stacked overlays. White areas removed: the deck's figure device now uses the slide colour as background (`dev.args = list(bg = biostat_background_color)` in the setup chunk, affects every figure's empty areas), and the verdict boxes without a problem are transparent. |
| „Transformace v biologii“: card content centred | Inline `style="text-align: center;"` on the six cards (the shared card rule sets `text-align: left` and outranks `.text-center`) and centred images (`out-extra`). The `_brand` theme is unchanged. |

Render 2026-12-02: 61 slides, exit 0, `presentation.html` identical to `docs/index.html`. Inspected as images: slides 20, 28, 29, 37, 40. Not verified: fragment states in the HTML (the one-by-one verdicts and the prediction reveal). No independent re-review for these owner-directed layout edits.

Follow-up, 2026-12-02 (Ondřej): „Prošly kontrolami dřívější modely?“ shows the names of the five checks once, in a label column left of the results (visible from the start), and under each model only the result (porušeno, sporné, splněno, nevíme), revealed one model at a time. The label column of all figure rows widened from 0,035 to 0,11 so that the model columns stay aligned. Render: 61 slides, exit 0, HTML identical to `docs/index.html`; the four stacked images were extracted from the HTML and inspected.

#### Independent PR review of #10 (2026-12-02)

Two independent reviewer subagents (opus, because the PR changes well over 1 500 source lines) reviewed PR #10 against its description and against all applicable rules. No finding changes what students see in the lecture. Applied before merge at Ondřej Mottl's request („As recommended, apply them, commit and push“):

- `data/README.md`: SHA-256 of `old_faithful_2024.csv` and `palmer_penguins.csv` replaced by the values of the LF bytes stored in the repository (`.gitattributes` uses `eol=lf`), as already used for the other two files.
- `website-release.yml`: also distributes `old_faithful_2024.csv` and `allometrie_stromu.csv`, which the skripta reads in visible code (labels as in L04 and L09).
- `README.md`: „Výsledky učení“ starts with the new outcome on checking the requirements of the linear model.
- `Workflow/STAGE_LOG.md`: new 2026-12-02 row; the 2026-11-30 row is kept as history.
- Glossary coverage after the last skripta prose edits: a separate reviewer (canonical prompt `.ai/agents/glossary-coverage-reviewer.md`, Haiku at low effort, bounded check) reported about 20 candidates. Confirmed and applied: 15 first occurrences linked (pozorování and rozptyl in the outcomes; simulace, šikmost, hladina významnosti, krabicový graf, normální rozdělení, mocninný vztah, test normality, logaritmus in their sections), the duplicate links that the new first outcome had created in the second outcome removed, and two later links that became duplicates unwrapped. Not confirmed: the two figure captions (glossary calls are allowed only in inline R in prose) and „Těžké chvosty“ (already linked at line 560 in the same section). Skripta re-rendered afterwards.

Recorded exception, accepted by Ondřej Mottl on 2026-12-02: the deck contains 16 inline `style=` attributes (margin of the four tiny figures in the checks table, centring of the six gallery cards), contrary to `presentation.md` („Do not add … inline `style=` attributes“). They stay for the lecture on 2026-12-07. Follow-up after teaching: add a centred-card class and a no-margin table-figure class to `_brand` and replace the attributes.

Follow-ups after teaching (maintenance, not part of this PR): move the deck's inline helper functions to `R/` (one function per file, `quarto.md`); bring `R/plot_model_diagnostics.R` in line with the R function rules (`assertthat` instead of `stopifnot()`, no `stats::` prefixes, brand colour names); name the remaining positional arguments in the exercise; rewrite the history-style header of `R/render_pollslive_assets.R`; name the lineup panel count once; rebuild `_internal/moodle/knowledge/L10.yaml` against the merged lesson.
