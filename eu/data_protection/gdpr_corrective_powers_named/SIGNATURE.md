# SIGNATURE — eu/data_protection/gdpr_corrective_powers_named

Public query surface. The CALLED CONTRACT is three queries, each yielding EXACTLY ONE solution for every input (the scorer collects every solution; a duplicate is a refutation):

- `corrective_powers_named(Profile, Result, Citations)`
- `corrective_power_named(Profile, Measure, Result, Citations)`
- `gdpr_corrective_powers_named_input_problems(Profile, Problems)`

The scaffold facade wraps the first: `decide_gdpr_corrective_powers_named(Profile, gdpr_corrective_powers_named_verdict(Status, Citations))` and `gdpr_corrective_powers_named_status(Profile, Status)`, with `Status` = the `Result` of `corrective_powers_named/3`. PROFILE is an attribute list `[attribute(Key, Value), ...]` over nine keys, read with `profile_get/3`. Totality and determinism: every query has one clause per disjoint route; no `!`, `->`, `*->`; ground outputs folded into clause heads (C17). No figure is imported or declared: the order has no number, date or threshold.

## 1. Verdict STATUS atoms (replacing `required / permitted / not_applicable`)

Final results:

- `powers_named(Powers, authority_discretion)` — `corrective_powers_named/3`; `Powers` a list of `power(Measure, Addressees)` in point order (a) to (j), possibly `[]`.
- `named(Addressees, authority_discretion)` — `corrective_power_named/4`.
- `not_named` — bare atom, `corrective_power_named/4`.

Status results (not final, `Citations` always `[]`):

- `indeterminate([Key])` — exactly one missing key. The bare atom `indeterminate` is NEVER written.
- `needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)])`.
- `input_problems(Problems)` — non-empty list of `duplicate_key/1`, `wrong_type/1`, `unknown_key/1`.

Marker atom: `authority_discretion` (second argument of every final naming answer, `[]` lists included). Never used: the reserved atom `unknown`; `true` / `false` are never pinned in `verdict_vocabulary` or `root_exports`.

Result constructors (exported, never called as queries): `powers_named/2`, `power/2`, `named/2`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

## 2. Profile keys (nine, in root_exports / input_contract order)

| # | Key | Type | Read by point(s) |
|---|---|---|---|
| 1 | `intended_processing_likely_to_infringe` | judgement (`true`/`false`/`unsure`) | (a), (f) |
| 2 | `processing_has_infringed` | judgement | (b), (f), (i) |
| 3 | `data_subject_request_to_exercise_rights_made` | boolean (`true`/`false`) | (c) |
| 4 | `processing_not_in_compliance` | judgement | (d), (f) |
| 5 | `personal_data_breach_occurred` | boolean | (e) |
| 6 | `rectification_erasure_or_restriction_ground_met` | judgement | (g) |
| 7 | `certification_issued_or_applied_for` | boolean | (h) |
| 8 | `certification_requirements_not_met` | judgement | (h) |
| 9 | `data_flows_to_third_country_or_international_organisation` | boolean | (j) |

No numeric key, no date key, no list key, no outside-fact key; `attested(...)` for any key is `wrong_type(Key)`. Typed input_contract types: `boolean` = the atoms `true`, `false`; `judgement` = `true`, `false`, `unsure`; `measure` = the ten measure atoms. The argument name `measure` (in `wrong_type(measure)`) and `profile` (in `wrong_type(profile)`) are NOT keys and NOT exported.

root_exports: the nine keys; `not_named`, `authority_discretion`; the ten measure atoms; `controller`, `processor`, `certification_body`; `unsure`.

Measure atoms (point order): `warning`, `reprimand`, `order_to_comply_with_data_subject_requests`, `order_to_bring_processing_into_compliance`, `order_to_communicate_personal_data_breach`, `limitation_or_ban_on_processing`, `order_of_rectification_erasure_or_restriction`, `withdrawal_or_refusal_of_certification`, `administrative_fine`, `suspension_of_data_flows`.

## 3. Citation-key atoms (canonical lexicon scheme; never shortened)

- `eu_reg_2016_679_art_58_2` — GDPR Art 58(2) chapeau
- `eu_reg_2016_679_art_58_2_a` … `eu_reg_2016_679_art_58_2_j` — GDPR Art 58(2) points (a) to (j), one each (ten atoms)

Eleven atoms in `citation_vocabulary`. Art 58(4) to (6) are deferred and get no citation atom (NOTES S2).

Referral citations (fixed per judgement key, whichever point refers):

| Judgement key | `cite(...)` in `open_textured/2` |
|---|---|
| `intended_processing_likely_to_infringe` | `eu_reg_2016_679_art_58_2_a` |
| `processing_has_infringed` | `eu_reg_2016_679_art_58_2_b` |
| `processing_not_in_compliance` | `eu_reg_2016_679_art_58_2_d` |
| `rectification_erasure_or_restriction_ground_met` | `eu_reg_2016_679_art_58_2_g` |
| `certification_requirements_not_met` | `eu_reg_2016_679_art_58_2_h` |

Citations of final answers: `corrective_power_named/4` gives `[cite(eu_reg_2016_679_art_58_2), cite(PointCitation)]` for NAMED and NOT NAMED alike; `corrective_powers_named/3` gives all eleven, whichever points are named. Every status result gives `[]`.

## 4. Public predicates

Query-type coverage: #1 factual lookup = `corrective_power_named/4` and the point table `gdpr_corrective_powers_named_point/4`; #4 enumeration = `corrective_powers_named/3` (every qualifying power, in point order) and `gdpr_corrective_powers_named_measure/1` (output mode, the ten measures); #7 justification = `gdpr_corrective_powers_named_checklist/2` (one `item/3` per point, each with `cite(...)`). Open-textured judgements are handed to the user (`needs_legal_review`), never replaced by a crisp test.

- `corrective_powers_named(Profile, Result, Citations)`: the powers Art 58(2) names for the situation, or the first missing key / first unsure judgement / input problems — GDPR Art 58(2)(a)-(j).
- `corrective_power_named(Profile, Measure, Result, Citations)`: whether Art 58(2) names one given power and against whom; reads only that point's keys — GDPR Art 58(2) + the point of Measure.
- `gdpr_corrective_powers_named_input_problems(Profile, Problems)`: the input check; `[]` or the ordered problem list; never fails, never raises — input contract (no provision).
- `decide_gdpr_corrective_powers_named(Profile, Verdict)`: `Verdict = gdpr_corrective_powers_named_verdict(Result, Citations)` from `corrective_powers_named/3` — GDPR Art 58(2).
- `gdpr_corrective_powers_named_status(Profile, Status)`: `Status` = the `Result` of `corrective_powers_named/3` — GDPR Art 58(2).
- `gdpr_corrective_powers_named_checklist(Profile, Checklist)`: ten `item(Measure, PointStatus, cite(PointCitation))` in point order; `PointStatus` is `met` (named), `unmet(situation_not_described)` (not named), `unknown([Key])` (open by absence), `referred(open_textured(Key, cite(K)))` (open by judgement). With input problems: `[]`. — GDPR Art 58(2)(a)-(j).
- `gdpr_corrective_powers_named_what_if(Profile, Key, Value, Status)`: `profile_set(Profile, attribute(Key, Value), Updated)` then `gdpr_corrective_powers_named_status(Updated, Status)` — GDPR Art 58(2).
- `gdpr_corrective_powers_named_point(Measure, Point, Addressees, PointCitation)`: lookup fact table, ten rows, point order — GDPR Art 58(2)(a)-(j).
- `gdpr_corrective_powers_named_measure(Measure)`: enumerates the ten measure atoms in point order — GDPR Art 58(2).
- `gdpr_corrective_powers_named_fixture(Name, Profile)`: named test profiles (section 8).

## 5. Planned reuse (manifest `uses:`)

- `formalize_lib`: `profile_get/3` (sole value reader of the decision layer), `profile_set/3` (what-if), `item/3`, `attribute/2`; vocabulary `met`. Not used: `check_tri/4` (its unknown/unmet statuses do not carry the open_textured referral and point order this contract fixes; the point tables are domain-specific) and `assess/6` (the checklist is not a met/unmet conjunction).
- `validate_props` (tests only): `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1`.
- No `_common` deontic backbone predicate is needed: the order names powers and imposes no duty, so `kit/compliance_lib` modality resolution does not apply. No date, currency, country or deadline module is used.
- Local, likely to recur (noted in NOTES S5): the typed input checker and the PAIRS builder.

## 6. Kernel (kernel.clausal) — the shared floor

Only what the slice AND the queries/facade layer both call:

- `gdpr_corrective_powers_named_contract_key(Key, Type)` — nine facts in contract order (`judgement` / `boolean`).
- `gdpr_corrective_powers_named_input_problems(Profile, Problems)` — the input check:
  - shape first: `[wrong_type(profile)]` for an unbound profile, a partial list, a list with an unbound element or any element not `attribute(_, _)`; walks with `var/1` / `nonvar/1` guards, never binds the input;
  - then for each contract key in contract order: `duplicate_key(Key)` if it occurs more than once (values not read), else `wrong_type(Key)` if its present value is unbound or outside its type;
  - then `unknown_key(Key)` for each key outside the nine (non-atoms and unbound variables included), first-occurrence order, compared with `==` via a local `strict_member/2` (never unify, never `findall`, which would copy variables);
  - each helper has mutually exclusive clauses (guarded by `var/1`, `nonvar/1`, `==`, `\==`, `\+`) so exactly one solution.
- `gdpr_corrective_powers_named_measure_problems(Measure, Problems)` — `[]` for a measure atom; `[wrong_type(measure)]` for anything else (unbound never enumerated: `var/1` guard first).
- `gdpr_corrective_powers_named_key_reading(Profile, Key, Reading)` — `Reading` = the value via `profile_get/3`, or `absent` when `\+ profile_get(Profile, Key, _)`. Called only after a clean input check (no duplicates), so exactly one solution.
- `gdpr_corrective_powers_named_pairs(Profile, Keys, Pairs)` — THE PAIRS RULE: `Key-Value` for each key of `Keys` present, in the given (root_exports) order; absent keys give no pair.
- `gdpr_corrective_powers_named_all_keys(Keys)` — the nine keys in order.

The kernel holds no legal content.

## 7. Determination slice — gdpr_corrective_powers_named.clausal

Self-contained for Art 58(2). Owns every legal value fact, every point rule, both verdict queries, the checklist and its per-rule tests.

### 7.1 Value facts it owns (no shared constants file)

No numeric figure, period or date: no `constant_value`. Fact tables:

- `gdpr_corrective_powers_named_point(Measure, Point, Addressees, PointCitation)`, ten rows, point order: `warning, point_a, [controller, processor], eu_reg_2016_679_art_58_2_a`; `reprimand, point_b, [controller, processor], ..._b`; `order_to_comply_with_data_subject_requests, point_c, [controller, processor], ..._c`; `order_to_bring_processing_into_compliance, point_d, [controller, processor], ..._d`; `order_to_communicate_personal_data_breach, point_e, [controller], ..._e`; `limitation_or_ban_on_processing, point_f, [], ..._f`; `order_of_rectification_erasure_or_restriction, point_g, [], ..._g`; `withdrawal_or_refusal_of_certification, point_h, [certification_body], ..._h`; `administrative_fine, point_i, [], ..._i`; `suspension_of_data_flows, point_j, [], ..._j`.
- `gdpr_corrective_powers_named_point_keys(Point, Keys)`: the keys each point reads (NOTES S1), for the PAIRS of `corrective_power_named/4`.
- `gdpr_corrective_powers_named_one_key_point(Point, Key)`: (a), (b), (c), (d), (e), (g), (i), (j) with their key.
- `gdpr_corrective_powers_named_referral_citation(Key, CitationKey)`: five rows (section 3).
- helper facts `reading_not_true(false)`, `reading_not_true(unsure)`, `reading_not_true(absent)`; `reading_not_false(true)`, `reading_not_false(absent)`, `reading_not_false(unsure)`; `reading_settled_false(false)`; etc. (facts, never negation over unbound terms).

### 7.2 Rules (point outcomes)

`gdpr_corrective_powers_named_point_outcome(Profile, Point, Outcome)`, `Outcome` in `named`, `not_named`, `open_by_absence(Key)`, `open_by_judgement(Key)`; exactly one solution per point. Readings come from `gdpr_corrective_powers_named_key_reading/3`; outcomes are folded into heads of table predicates over readings:

- R1 one-key points (a, b, c, d, e, g, i, j): `true` -> `named`; `false` -> `not_named`; `absent` -> `open_by_absence(Key)`; `unsure` -> `open_by_judgement(Key)` (crisp keys never reach `unsure`: input check).
- R2 point (f), `point_f_outcome(IntendedReading, InfringedReading, ComplianceReading, Outcome)` (64 combinations, disjoint clauses):
  - `true,_,_` -> named; `NotTrue,true,_` -> named; `NotTrue,NotTrue,true` -> named (first true settles; one witness only);
  - `false,false,false` -> not_named;
  - none true, some absent: first absent in order (intended, infringed, compliance) -> `open_by_absence(Key)`;
  - none true, none absent, some unsure: first unsure -> `open_by_judgement(Key)`.
- R3 point (h), `point_h_outcome(IssuedReading, RequirementsReading, Outcome)` (12 combinations): `false,_` -> not_named; `true|absent, false` -> not_named; `true,true` -> named; `absent, true|absent|unsure` -> `open_by_absence(certification_issued_or_applied_for)`; `true,absent` -> `open_by_absence(certification_requirements_not_met)`; `true,unsure` -> `open_by_judgement(certification_requirements_not_met)`.

### 7.3 Verdicts

`corrective_power_named(Profile, Measure, Result, Citations)`:
0. kernel input check ++ measure check non-empty -> `input_problems(ProblemsB)`, `[]` (measure problem last).
1. clean, outcome `named` -> `named(Addressees, authority_discretion)`, `[cite(eu_reg_2016_679_art_58_2), cite(PointCitation)]`.
2. `not_named` -> `not_named`, same two citations.
3. `open_by_absence(Key)` -> `indeterminate([Key])`, `[]`.
4. `open_by_judgement(Key)` -> `needs_legal_review(open_textured(Key, cite(K)), [inputs_relied_on(Pairs)])`, Pairs over the point's keys, `[]`.
Only the point's keys are read; other keys never change the answer.

`corrective_powers_named(Profile, Result, Citations)`:
0. input problems -> `input_problems(Problems)`, `[]`.
1. outcomes of points a..j built as an explicit ordered list; first `open_by_absence(Key)` (scan with disjoint clauses) -> `indeterminate([Key])`, `[]`.
2. no absence; first `open_by_judgement(Key)` -> `needs_legal_review(...)`, Pairs over all nine keys, `[]`.
3. all settled -> `powers_named(Powers, authority_discretion)`, `power(Measure, Addressees)` for each `named` point in order; the eleven citations.

`gdpr_corrective_powers_named_checklist/2` per section 4 (each item carries its point `cite`).

### 7.4 Shared predicates

The slice shares NOTHING legal; it calls only the kernel predicates of section 6.

### 7.5 Per-rule tests (in the slice's test file)

One positive + one negative per route of R1 to R3 (every one of the 12 point (h) and the boundary combinations of the 64 point (f) cases), single-solution counts (`findall` + `length(_, 1)`) for all three queries, citation-set checks, PAIRS order and presence, input-check edge cases (section 8). Properties via `validate_props`: totality and determinism over all 4^5 x 3^4 readings for both verdicts (with absence), citation completeness, missing-key coverage.

## 8. Fixtures (`gdpr_corrective_powers_named_fixture/2`) and expected results

'Rest false' means every other key present with value `false`.

1. `all_false` -> `powers_named([], authority_discretion)`, eleven citations.
2. `infringement_found` (`processing_has_infringed true`, `processing_not_in_compliance true`, rest false) -> `powers_named([power(reprimand, [controller, processor]), power(order_to_bring_processing_into_compliance, [controller, processor]), power(limitation_or_ban_on_processing, []), power(administrative_fine, [])], authority_discretion)`.
3. `all_true` -> all ten powers in point order.
4. `intended_missing` (only `intended_processing_likely_to_infringe` absent, rest false) -> `indeterminate([intended_processing_likely_to_infringe])`.
5. `intended_unsure` (that key `unsure`, rest false) -> `needs_legal_review(open_textured(intended_processing_likely_to_infringe, cite(eu_reg_2016_679_art_58_2_a)), [inputs_relied_on(<nine pairs>)])`.
6. `unsure_but_request_missing` (intended `unsure`, request key absent, rest false) -> `indeterminate([data_subject_request_to_exercise_rights_made])` (absence before referral).
7. `certification_both_absent` (rest false) -> `indeterminate([certification_issued_or_applied_for])`.
8. `certification_requirements_unsure` (issued `true`, requirements `unsure`, rest false) -> referral on `certification_requirements_not_met`, `cite(eu_reg_2016_679_art_58_2_h)`, nine pairs.
9. `limitation_single_witness` (`processing_has_infringed true` only), `corrective_power_named(_, limitation_or_ban_on_processing, ...)` -> `named([], authority_discretion)`, `[cite(eu_reg_2016_679_art_58_2), cite(eu_reg_2016_679_art_58_2_f)]`, exactly one solution.
10. `warning_only` (`intended_processing_likely_to_infringe true` only), measure `warning` -> `named([controller, processor], authority_discretion)`.
11. `certification_issued_absent_requirements_false`, measure `withdrawal_or_refusal_of_certification` -> `not_named`.
12. `unknown_key_bad_measure` (`[attribute(foo, true)]`, measure `bogus`) -> `input_problems([unknown_key(foo), wrong_type(measure)])`.
13. `duplicate_key` (`processing_has_infringed` twice, `true` and `false`) -> `[duplicate_key(processing_has_infringed)]`.
14. `breach_unsure` -> `[wrong_type(personal_data_breach_occurred)]`; `attested_value` (`processing_has_infringed attested(x)`) -> `[wrong_type(processing_has_infringed)]`.
15. `not_a_list` (`foo`, an unbound variable, `[a|_]`, `[attribute(k, v), x]`) -> `[wrong_type(profile)]`.
16. `variable_keys` (`[attribute(K, true), attribute(L, true), attribute(K, false)]`) -> `[unknown_key(K), unknown_key(L)]` with the same variables.

## 9. Test modes and manifest

v2 manifest, seven test modes as scaffolded (load, per-rule, fixtures, properties, citations, input check, facade). Layout unchanged: kernel -> citations -> parameters (no figures; states that the order has none) -> gdpr_corrective_powers_named -> queries -> fixtures -> package facade. `referrals:` rows: for `corrective_powers_named`, the rows of the four keys `intended_processing_likely_to_infringe`, `processing_has_infringed`, `processing_not_in_compliance`, `rectification_erasure_or_restriction_ground_met` list the seven keys other than the two certification keys as `inputs`; the row of `certification_requirements_not_met` lists all nine; for `corrective_power_named`, each row lists the keys of its point. All point to THE PAIRS RULE.
