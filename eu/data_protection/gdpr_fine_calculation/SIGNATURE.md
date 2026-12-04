# SIGNATURE — eu/data_protection/gdpr_fine_calculation

Public query surface. The scored queries are `fine_starting_amount(PROFILE, RESULT, CITATIONS)`, `fine_legal_maximum_check(PROFILE, RESULT, CITATIONS)`, `fine_adjustment_factor(PROFILE, FACTOR, RESULT, CITATIONS)` and `gdpr_fine_calculation_input_problems(PROFILE, PROBLEMS)`. The scaffold facade is kept: `decide_gdpr_fine_calculation(PROFILE, gdpr_fine_calculation_verdict(RESULT, CITATIONS))` is the verdict of the legal-maximum check, and `gdpr_fine_calculation_status(PROFILE, RESULT)` its RESULT. PROFILE is an attribute list [attribute(KEY, VALUE), ...] read only with formalize_lib profile_get/3. TOTALITY: every query yields exactly one solution for every ground or non-ground PROFILE and every FACTOR (no failure, no exception). DETERMINISM: one solution, never a duplicate (no `!`, `->`, `*->`, `once/1`; disjoint clause guards). Every statutory figure is declared once with `:- constant_value(...)` in the slice gdpr_fine_calculation.clausal and read with `#Name`; nothing is re-declared elsewhere. No float, no ratio: integers in euro cents compared by value.

## 1. Verdict / status atoms (replace placeholders within_limit, exceeds_limit)

Final-answer constructors and atoms:
- `starting_amount(MAXIMUM, SERIOUSNESS, ADJUSTMENT)`
- `legal_maximum(MODE, TIER, BASIS, CAP_IN_EURO_CENTS)`
- `seriousness_range(LEVEL, LOWER_IN_EURO_CENTS, UPPER_IN_EURO_CENTS)`
- `turnover_adjustment_range(ADJUSTED_LOWER_IN_EURO_CENTS, ADJUSTED_UPPER_IN_EURO_CENTS)`
- `amount_within_legal_maximum(MAXIMUM)` (replaces within_limit)
- `amount_exceeds_legal_maximum(MAXIMUM)` (replaces exceeds_limit)
- atom `separate_fine_for_each_infringement`

MODE atoms: single_infringement, gravest_of_several_infringements.
TIER atoms: lower_maximum_tier, higher_maximum_tier.
BASIS atoms: fixed_amount, percentage_of_turnover, fixed_amount_for_non_undertaking.
LEVEL atoms: low_seriousness, medium_seriousness, high_seriousness (plus unsure as an input value only).
ADJUSTMENT atoms: no_turnover_adjustment_above_500_million_euros, no_turnover_adjustment_stated_for_non_undertaking.

EFFECT atoms (fourteen; final answers of fine_adjustment_factor): may_be_mitigating, mitigating, not_mitigating, no_effect_stated, likely_aggravating_or_neutral, may_be_aggravating, may_be_aggravating_or_separate_infringement, neutral, circumstance_does_not_arise, requirement_met, further_adjustment_necessary, increase_may_be_considered, reduction_may_be_considered, no_reduction_for_inability_to_pay.

FACTOR atoms (twelve): action_to_mitigate_damage, degree_of_responsibility, previous_infringements, cooperation_with_supervisory_authority, manner_infringement_became_known, compliance_with_measures_previously_ordered, adherence_to_codes_of_conduct_or_certification, financial_benefit_from_infringement, effectiveness, proportionality, dissuasiveness, inability_to_pay.

Status compounds (never final; CITATIONS []):
- `input_problems(PROBLEMS)` with `duplicate_key(KEY)`, `wrong_type(KEY)`, `unknown_key(KEY)`.
- `indeterminate([KEY])` — exactly one key. The bare atom `indeterminate` is NEVER written (atom-shadowing trap).
- `needs_legal_review(open_textured(INPUT, cite(K)), [inputs_relied_on(PAIRS)])`.
- `needs_legal_review(not_governed_here([cite(eu_reg_2016_679_art_83_4), cite(eu_reg_2016_679_art_83_5), cite(eu_reg_2016_679_art_83_6)]), [inputs_relied_on([infringed_provisions-LIST])])`.

The atoms true and false are never pinned in verdict_vocabulary or root_exports; the atom unknown is never used.

## 2. Profile keys (twenty-three, in contract / root_exports / PAIRS order)

| # | key | type |
|---|-----|------|
| 1 | infringed_provisions | non-empty proper list of atoms |
| 2 | infringements_concern_same_or_linked_processing_operations | judgement |
| 3 | infringements_intentional_or_negligent | judgement |
| 4 | infringer_is_undertaking | judgement |
| 5 | total_worldwide_annual_turnover_in_euros | non-negative integer, whole euros |
| 6 | infringement_seriousness_level | seriousness_level (low_seriousness, medium_seriousness, high_seriousness, unsure) |
| 7 | proposed_fine_amount_in_euro_cents | non-negative integer, euro cents |
| 8 | appropriate_measures_taken_to_mitigate_damage | judgement |
| 9 | controller_or_processor_went_above_and_beyond_its_obligations | judgement |
| 10 | relevant_previous_infringements_established | judgement |
| 11 | cooperation_limited_or_avoided_negative_consequences | judgement |
| 12 | infringement_notified_of_own_motion_before_authority_knew | judgement |
| 13 | notification_required_by_specific_notification_obligation | judgement |
| 14 | measures_previously_ordered_on_same_subject_matter | judgement |
| 15 | previously_ordered_measures_complied_with | judgement |
| 16 | reinforced_commitment_beyond_measures_ordered | judgement |
| 17 | adheres_to_approved_code_of_conduct_or_certification_mechanism | judgement |
| 18 | failure_to_comply_with_code_or_certification_directly_relevant_to_infringement | judgement |
| 19 | financial_benefit_gained_from_infringement | judgement |
| 20 | calculated_amount_is_effective | judgement |
| 21 | calculated_amount_is_proportionate | judgement |
| 22 | calculated_amount_is_dissuasive | judgement |
| 23 | inability_to_pay_criteria_met | judgement |

judgement = the atom true, false or unsure. No dates are read by this domain. Argument name `factor` appears only inside wrong_type(factor); `profile` only inside wrong_type(profile); neither is a profile key and neither is exported.

CLOSED VOCABULARY of provision atoms (not exported):
- lower tier, Art 83(4)(a): article_8, article_11, article_25 ... article_39, article_42, article_43; (b): article_42, article_43; (c): article_41_paragraph_4.
- higher tier, Art 83(5)(a): article_5, article_6, article_7, article_9; (b): article_12 ... article_22; (c): article_44 ... article_49; (d): member_state_law_adopted_under_chapter_ix; (e) and Art 83(6): non_compliance_with_supervisory_authority_order, failure_to_provide_access_to_supervisory_authority.

## 3. Citation keys (canonical lexicon scheme, _lexicon/citations.yaml; never shortened)

Regulation (law): eu_reg_2016_679_art_83_1, eu_reg_2016_679_art_83_2, eu_reg_2016_679_art_83_2_a, eu_reg_2016_679_art_83_2_b, eu_reg_2016_679_art_83_2_c, eu_reg_2016_679_art_83_2_d, eu_reg_2016_679_art_83_2_e, eu_reg_2016_679_art_83_2_f, eu_reg_2016_679_art_83_2_g, eu_reg_2016_679_art_83_2_h, eu_reg_2016_679_art_83_2_i, eu_reg_2016_679_art_83_2_j, eu_reg_2016_679_art_83_2_k, eu_reg_2016_679_art_83_3, eu_reg_2016_679_art_83_4, eu_reg_2016_679_art_83_4_a, eu_reg_2016_679_art_83_4_b, eu_reg_2016_679_art_83_4_c, eu_reg_2016_679_art_83_5, eu_reg_2016_679_art_83_5_a, eu_reg_2016_679_art_83_5_b, eu_reg_2016_679_art_83_5_c, eu_reg_2016_679_art_83_5_d, eu_reg_2016_679_art_83_5_e, eu_reg_2016_679_art_83_6.

Guidelines (guidance, not law): edpb_gl_04_2022_para_39, edpb_gl_04_2022_para_43, edpb_gl_04_2022_para_45, edpb_gl_04_2022_para_60, edpb_gl_04_2022_para_60_bullet1, edpb_gl_04_2022_para_60_bullet2, edpb_gl_04_2022_para_60_bullet3, edpb_gl_04_2022_para_65, edpb_gl_04_2022_para_65_bullet1, edpb_gl_04_2022_para_65_bullet2, edpb_gl_04_2022_para_65_bullet3, edpb_gl_04_2022_para_66, edpb_gl_04_2022_para_66_bullet1, edpb_gl_04_2022_para_66_bullet2, edpb_gl_04_2022_para_66_bullet3, edpb_gl_04_2022_para_66_bullet4, edpb_gl_04_2022_para_75, edpb_gl_04_2022_para_81, edpb_gl_04_2022_para_94, edpb_gl_04_2022_para_96, edpb_gl_04_2022_para_97, edpb_gl_04_2022_para_98, edpb_gl_04_2022_para_99, edpb_gl_04_2022_para_102, edpb_gl_04_2022_para_103, edpb_gl_04_2022_para_105, edpb_gl_04_2022_para_106, edpb_gl_04_2022_para_110, edpb_gl_04_2022_para_113, edpb_gl_04_2022_para_132, edpb_gl_04_2022_para_134, edpb_gl_04_2022_para_135, edpb_gl_04_2022_para_139, edpb_gl_04_2022_para_140, edpb_gl_04_2022_para_141, edpb_gl_04_2022_para_144.

Deferred units (in citation_vocabulary as deferred rows, never emitted): Art 83(7) and Guidelines paras 4, 6, 9, 10, 15, 17, 25, 31, 40, 41, 59, 68, 69, 71, 72, 116, 119 to 121, 130, 131, fn 30, 140 a) to c), annex reading guide bullets 2, 6, 8, 9, 10. Abbreviated segments art and para are the lexicon's canonical spelling; lint allowance is recorded in citations.clausal (`% lint: canonical citation key`).

## 4. Public predicates

- `fine_starting_amount(Profile, Result, Citations)`: Steps 1, 2, 4 — starting_amount/3 or separate_fine_for_each_infringement or a status; Art 83(2)(a)(b)(g), (3), (4), (5), (6); GL paras 39, 43, 45, 60, 65, 66.
- `fine_legal_maximum_check(Profile, Result, Citations)`: Step 4 — amount_within_legal_maximum/1, amount_exceeds_legal_maximum/1, separate_fine_for_each_infringement or a status; Art 83(3) to (6); GL paras 39, 43, 45, 113.
- `fine_adjustment_factor(Profile, Factor, Result, Citations)`: Steps 3 and 5 — one effect atom or a status; Art 83(1), 83(2)(c) to (f), (h) to (k); GL paras 75 to 144 as listed.
- `gdpr_fine_calculation_input_problems(Profile, Problems)`: typed input check, [] when well-formed; input_contract (no provision).
- `decide_gdpr_fine_calculation(Profile, Verdict)`: Verdict = gdpr_fine_calculation_verdict(Result, Citations) from fine_legal_maximum_check; GL para 113, Art 83(4) to (6).
- `gdpr_fine_calculation_status(Profile, Status)`: Status = the Result of fine_legal_maximum_check; same citations.
- `gdpr_fine_calculation_checklist(Profile, Checklist)`: query type #7 — list of item(RequirementId, Status, cite(Key)) via formalize_lib eval_requirements/4 with closure gdpr_fine_calculation_requirement; every item, met included, carries cite(...). Requirement ids and citations: provisions_named (eu_reg_2016_679_art_83_4), provisions_listed_in_article_83 (eu_reg_2016_679_art_83_5), unity_of_processing_under_article_83_3 (eu_reg_2016_679_art_83_3), undertaking_status_stated (eu_reg_2016_679_art_83_4), turnover_stated (eu_reg_2016_679_art_83_4), seriousness_level_stated (edpb_gl_04_2022_para_60), proposed_amount_within_legal_maximum (edpb_gl_04_2022_para_113). Status per item: met / unmet(Reason) / unknown([Key]), three mutually exclusive clauses each. Justification only; not the scored answer.
- `gdpr_fine_calculation_requirement(RequirementId, Profile, Status, Citation)`: the requirement closure for assess/6 and eval_requirements/4 (RequirementId first).
- `gdpr_fine_calculation_what_if(Profile, Key, Value, Verdict)`: re-decides with Key set to Value via query_combinators what_if/5 and closure decide_gdpr_fine_calculation; Art 83(4) to (6).
- `gdpr_fine_calculation_fixture(FixtureName, Profile)` and `gdpr_fine_calculation_fixture_expected(FixtureName, Query, Result, Citations)`: fixtures (section 9).

Query type #23 (calculation): fine_starting_amount (integer euro-cent cap, range and adjusted range). Query type #7 (justification): gdpr_fine_calculation_checklist plus CITATIONS of every final answer.

## 5. Planned reuse (manifest `uses:`)

- formalize_lib: profile_get/3, profile_has/2, profile_lacks/2, profile_set/3, memberd/2, not_member/2, eval_requirements/4, item/3, attribute/2, unmet/1, unknown/1, int_max/3. (No ratio_bps: the percentages are exact integer arithmetic on cents, and the cap is not a ratio of two profile keys.)
- kit/query_combinators: what_if/5.
- validate_props (tests only): run_props/1, prop_totality/3, prop_determinism/3, prop_citation_complete/3, prop_boundary_coverage/2, prop_missing_key_coverage/3, bad_citation/1.
- currency_vocab: the atom eur is referenced in comments and the parameters pin only; no import needed.
- Not used: deadline_lib, compliance_lib, rolling_window, date_time, country (no dates, no plans, no modality lattice).
- Local (domain-specific): typed input check (kernel, flagged in NOTES as a kit candidate), tier and point tables, band table, ceiling-division helper.

## 6. Package layout (unchanged file and module names)

- kernel.clausal — shared floor: the ordered contract key list `gdpr_fine_calculation_contract_key(Position, Key, Type)`, the value-type tests (judgement, seriousness_level, non-negative integer, non-empty proper atom list; all variable-safe with var/1 and is_list/1 guards), `gdpr_fine_calculation_input_problems/2`, `gdpr_fine_calculation_factor_atom/1`, and `gdpr_fine_calculation_pairs(Profile, Keys, Pairs)` (present keys of Keys as KEY-VALUE in contract order). These are shared between the slice and queries.clausal.
- citations.clausal — `gdpr_fine_calculation_citation(Key, UnitId, Instrument, Status)` for every key of section 3 (Status in_force_law or guidance) and deferred rows.
- parameters.clausal — source pins only (consolidated text 02016R0679-20160504; Guidelines version 2.1); NO statutory figures (they live in the slice).
- gdpr_fine_calculation.clausal — the one determination slice (section 7).
- queries.clausal — the facade predicates of section 4 delegating to the slice.
- fixtures.clausal — section 9.
- package facade — re-exports the public predicates and root_exports.

## 7. Slice: gdpr_fine_calculation.clausal

### 7.1 Statutory VALUE facts owned here

```
:- constant_value(lower_tier_fixed_maximum_euro_cents, 1000000000).   % Art 83(4): EUR 10 000 000
:- constant_value(higher_tier_fixed_maximum_euro_cents, 2000000000).  % Art 83(5), (6): EUR 20 000 000
:- constant_value(lower_tier_turnover_percent, 2).                    % Art 83(4)
:- constant_value(higher_tier_turnover_percent, 4).                   % Art 83(5), (6)
:- constant_value(percent_denominator, 100).
:- constant_value(hundredths_of_percent_denominator, 10000).
```

Tables (facts):
- `tier_fixed_maximum(Tier, ConstantName)`, `tier_turnover_percent(Tier, ConstantName)`.
- `provision_tier(ProvisionAtom, Tier)` — one fact per closed-vocabulary atom (article_42, article_43 once each, lower).
- `provision_point_citation(ProvisionAtom, CitationKey)` — article_42 and article_43 have two facts (83_4_a, 83_4_b).
- `seriousness_percent_range(Level, LowPercent, HighPercent, BulletCitation)`: low_seriousness 0 10 para_60_bullet1; medium_seriousness 10 20 para_60_bullet2; high_seriousness 20 100 para_60_bullet3.
- `turnover_band(BandNumber, AboveEuros, NotAboveEuros, MinimumHundredths, MaximumHundredths, ParagraphCitation, BulletCitation)`: 1: 0 (inclusive from 0) 2000000 20 40 para_65 para_65_bullet1; 2: 2000000 10000000 30 200 para_65 para_65_bullet2; 3: 10000000 50000000 150 1000 para_65 para_65_bullet3; 4: 50000000 100000000 800 2000 para_66 para_66_bullet1; 5: 100000000 250000000 1500 5000 para_66 para_66_bullet2; 6: 250000000 500000000 4000 10000 para_66 para_66_bullet3. Guard: T > Above (band 1: T >= 0) and T =< NotAbove — disjoint.
- `factor_key(Factor, Key)`, `factor_citations(Factor, CitationKeys)`, `referral_citation(Key, CitationKey)` — as THE FACTOR CITATIONS and THE REFERRAL CITATIONS.
- `one_key_factor_effect(Factor, Value, Effect)` — the nine-row table (true/false rows).

### 7.2 Rules (the ladders)

Maximum stage `maximum_stage(Profile, LastKey, Outcome)`; Outcome is `stage_final(Maximum, Citations)`, `stage_answer(Result, Citations)` (separate fines) or `stage_status(Result)`. Each step is a clause whose guard excludes every earlier step (no cut):
0. input problems non-empty -> input_problems(Problems).
1. infringed_provisions absent -> indeterminate([infringed_provisions]).
2. |P| >= 2 and (same-or-linked == false or fault == false) -> separate_fine_for_each_infringement, [cite(eu_reg_2016_679_art_83_3), cite(edpb_gl_04_2022_para_45)]. Written as two clauses: same-or-linked false; same-or-linked not false and fault false (disjoint, so one solution when both are false).
3. |P| >= 2: same-or-linked absent -> indeterminate; else fault absent -> indeterminate.
4. infringer_is_undertaking absent.
5. undertaking true or unsure and turnover absent.
6. LastKey absent.
7. some member of P not in the vocabulary (exists, tested with a findall-free `unlisted_present/1` over the sorted set, deterministic) -> not_governed_here referral with infringed_provisions-LIST as given.
8. first unsure in [same-or-linked, fault (|P|>=2 only), infringer_is_undertaking] plus infringement_seriousness_level for fine_starting_amount -> open_textured referral, PAIRS = present keys among those read, in contract order.
9. final: MODE, TIER (higher if any member higher), FIXED, RATE; BASIS and CAP per R6 (`>` strict, tie -> fixed_amount); MAXIMUM CITATIONS: tier paragraph(s) (83_6 only if non_compliance_with_supervisory_authority_order is in P), point citations of members in the deciding tier, and in gravest mode 83_3, para_39, para_43; deduplicated with sort/2.

9A starting amount: LOWER = (LowPercent x Cap + 99) // 100; UPPER = (HighPercent x Cap) // 100. Adjustment by basis (R10). Citations: maximum citations + 83_2, 83_2_a, 83_2_b, 83_2_g, para_60, level bullet + adjustment citations.
9B check: A =< CAP within, A > CAP exceeds; citations: maximum citations + para_113.

Factor ladder `fine_adjustment_factor/4`: input problems including wrong_type(factor) (FACTOR tested with var/1 first and memberd against the twelve atoms) -> nine one-key ladders (absent, unsure, table) -> three multi-key ladders exactly as THE LIMBS steps (1) to (6)/(7), each step a disjoint clause. Referral PAIRS = all present keys of the factor, contract order.

Arithmetic check fixtures (section 9) assert: T 500000001 higher tier low -> CAP 2000000004, LOWER 0, UPPER 200000000; medium -> LOWER 200000001, UPPER 400000000.

### 7.3 Verdict atoms of this slice

All of section 1.

### 7.4 Predicates SHARED with another slice / layer (kernel only)

Only `gdpr_fine_calculation_input_problems/2`, `gdpr_fine_calculation_factor_atom/1`, `gdpr_fine_calculation_contract_key/3` and `gdpr_fine_calculation_pairs/3` (also used by queries.clausal and tests). Everything else is local to the slice.

## 8. Referrals block

- open_textured from fine_starting_amount: inputs maximum = infringements_concern_same_or_linked_processing_operations, infringements_intentional_or_negligent, infringer_is_undertaking, infringement_seriousness_level.
- open_textured from fine_legal_maximum_check: the first three of those.
- open_textured from fine_adjustment_factor: the keys of the factor.
- not_governed_here: infringed_provisions.
PAIRS carries the present ones per THE PAIRS RULE; no always-present minimum.

## 9. Fixtures (fixtures.clausal)

- single_lower_band_three: [article_32], undertaking true, turnover 30000000, medium -> starting_amount(legal_maximum(single_infringement, lower_maximum_tier, fixed_amount, 1000000000), seriousness_range(medium_seriousness, 100000000, 200000000), turnover_adjustment_range(1500000, 20000000)); cites 83_4, 83_4_a, 83_2, 83_2_a, 83_2_b, 83_2_g, para_60, para_60_bullet2, para_65, para_65_bullet3.
- gravest_dynamic: [article_6, article_32, article_6], both Art 83(3) keys true, undertaking true, turnover 1000000000, high -> legal_maximum(gravest_of_several_infringements, higher_maximum_tier, percentage_of_turnover, 4000000000), seriousness_range(high_seriousness, 800000000, 4000000000), no_turnover_adjustment_above_500_million_euros; cites 83_5, 83_5_a, 83_3, para_39, para_43, 83_2, 83_2_a, 83_2_b, 83_2_g, para_60, para_60_bullet3, para_66, para_66_bullet4 (no 83_4_a: article_32 is not in the deciding tier).
- separate_fines: [article_6, article_32], same-or-linked false, other keys absent -> separate_fine_for_each_infringement.
- unlisted_provision: [article_99], undertaking false, low -> not_governed_here referral with infringed_provisions-[article_99].
- order_non_compliance_at_cap: [non_compliance_with_supervisory_authority_order], undertaking false, proposed 2000000000 -> amount_within_legal_maximum(legal_maximum(single_infringement, higher_maximum_tier, fixed_amount_for_non_undertaking, 2000000000)); cites 83_5, 83_6, 83_5_e, para_113. Proposed 2000000001 -> amount_exceeds_legal_maximum(...).
- tie_at_500_million: [article_33], undertaking true, turnover 500000000, low -> fixed_amount 1000000000, range 0 to 100000000, band 6 adjustment 0 to 100000000.
- just_above_500_million: [article_5], turnover 500000001, low -> CAP 2000000004, range 0 to 200000000, no adjustment above 500 million.
- undertaking_unsure: [article_32], undertaking unsure, turnover 30000000, medium -> needs_legal_review(open_textured(infringer_is_undertaking, cite(eu_reg_2016_679_art_83_4)), [inputs_relied_on([infringer_is_undertaking-unsure, infringement_seriousness_level-medium_seriousness])]).
- missing_undertaking: [article_32] alone -> indeterminate([infringer_is_undertaking]).
- factor rows: one fixture per effect atom (fourteen), plus manner_infringement_became_known with N false and O absent -> neutral, compliance with M true, C false, R absent -> may_be_aggravating_or_separate_infringement.
- input rows: duplicate key, unbound key twice (one unknown_key), two distinct unbound keys, unbound profile, float turnover, bad factor.

## 10. Tests (seven modes)

