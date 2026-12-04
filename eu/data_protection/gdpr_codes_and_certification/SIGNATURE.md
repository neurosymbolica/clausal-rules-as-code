# SIGNATURE — eu/data_protection/gdpr_codes_and_certification

## Overview

The public query surface consists of:
- the four called predicates of the contract: `certification_status/5`, `code_monitoring_status/3`, `accreditation_status/6` and `gdpr_codes_and_certification_input_problems/2`;
- the scaffold facade (`decide_gdpr_codes_and_certification/2`, `gdpr_codes_and_certification_status/2`, `gdpr_codes_and_certification_checklist/2`, `gdpr_codes_and_certification_what_if/4`, fixtures);
- lookup and enumeration helpers for query types #1 and #4.

Every called predicate is total and deterministic: exactly ONE solution for every input, never a duplicate, never an exception. This uses no cut, no `->` and no `*->`. Disjoint clauses carry the ground outputs in their heads (C17).

The package has no imported statutory figure. The two periods (3 and 5 years) are declared once, in the slice file.

The package layout is unchanged:

`kernel -> citations -> parameters -> gdpr_codes_and_certification -> queries -> fixtures -> package facade`

## STATUS atoms (replacing the placeholder `{ required, permitted, not_applicable }`)

STATUS is the RESULT of the underlying query. It is either a final result or a non-final status.

### Final results

**certification_status:** `certification_result(VALIDITY, TRANSFER)`
- VALIDITY is one of:
  - `not_yet_issued`
  - `maximum_period_ended`
  - `not_issued_by_competent_issuer`
  - `criteria_not_approved`
  - `issued_without_informing_supervisory_authority`
  - `withdrawn`
  - `withdrawal_required`
  - `within_maximum_period`
- TRANSFER is one of:
  - `not_relied_on_for_transfers`
  - `transfer_conditions_not_met`
  - `transfer_conditions_met`

**code_monitoring_status:** `code_result(MONITORING, TRANSFER)`
- MONITORING is one of:
  - `article_41_not_applicable`
  - `not_a_code_under_article_40_2`
  - `code_not_approved`
  - `monitoring_mechanisms_missing`
  - `no_accredited_monitoring_body`
  - `monitoring_by_accredited_body([take_appropriate_action_on_infringement, inform_supervisory_authority_of_actions_and_reasons])`
- TRANSFER is as for certification_status.

**accreditation_status:** one bare atom.
- For both bodies:
  - `not_yet_accredited`
  - `accreditation_revoked`
  - `accreditation_conditions_not_met`
  - `revocation_required`
  - `accreditation_conditions_met`
- For `certification_body` only:
  - `maximum_period_ended`
  - `not_accredited_by_entity_named_in_article_43_1`

### Non-final statuses (CITATIONS always `[]`)

- `input_problems(PROBLEMS)`: PROBLEMS is a non-empty list of `duplicate_key/1`, `wrong_type/1` and `unknown_key/1` terms.
- `indeterminate([KEY])`: exactly one key. The bare atom `indeterminate` is never written.
- `needs_legal_review(open_textured(KEY, cite(K)), [inputs_relied_on(PAIRS)])`.

### Exclusions

- The atom `unknown` is never used.
- `true` and `false` are never pinned in verdict_vocabulary or root_exports.

### root_exports (in order)

1. The thirty keys below.
2. The result atoms:
   - certification VALIDITY atoms;
   - TRANSFER atoms;
   - MONITORING atoms with `monitoring_by_accredited_body`;
   - accreditation atoms.
3. The DUTIES atoms: `take_appropriate_action_on_infringement`, `inform_supervisory_authority_of_actions_and_reasons`.
4. The enumeration atoms:
   - `certification_body`, `competent_supervisory_authority`, `other_issuer`;
   - `national_accreditation_body`, `both_named_entities`, `other_entity`.
5. The BODY atom `monitoring_body`. `certification_body` is already listed.
6. `unsure`.

The argument names `profile`, `body`, `issued_on`, `accredited_on` and `check_date` are NOT exported. They appear only inside `wrong_type/1`.

### Result constructors (exported, never queries)

`certification_result/2`, `code_result/2`, `monitoring_by_accredited_body/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

## Profile keys

PROFILE is `[attribute(KEY, VALUE), ...]`, read only via `formalize_lib` `profile_get/3` and `profile_lacks/2`. There are thirty keys, in contract order:

| # | key | type |
|---|---|---|
| 1 | certification_issuer | issuer: certification_body / competent_supervisory_authority / other_issuer |
| 2 | certification_body_accredited | boolean |
| 3 | certification_criteria_approved | boolean |
| 4 | supervisory_authority_informed_before_issue_or_renewal | boolean |
| 5 | certification_withdrawn | boolean |
| 6 | certification_requirements_not_met | judgement |
| 7 | certification_holder_not_subject_to_regulation | boolean |
| 8 | certification_holder_binding_commitments_made | boolean |
| 9 | processing_by_public_authority_or_body | boolean |
| 10 | code_prepared_by_body_representing_controllers_or_processors | judgement |
| 11 | code_approved_by_competent_supervisory_authority | boolean |
| 12 | code_contains_monitoring_mechanisms | boolean |
| 13 | monitoring_body_accredited | boolean |
| 14 | code_adhered_to_by_party_not_subject_to_regulation | boolean |
| 15 | code_has_general_validity | boolean |
| 16 | code_adherent_binding_commitments_made | boolean |
| 17 | monitoring_body_accreditation_revoked | boolean |
| 18 | monitoring_body_independence_and_expertise_demonstrated | judgement |
| 19 | monitoring_body_eligibility_monitoring_and_review_procedures_established | boolean |
| 20 | monitoring_body_complaint_procedures_and_structures_established | boolean |
| 21 | monitoring_body_no_conflict_of_interests_demonstrated | judgement |
| 22 | monitoring_body_actions_infringe_regulation | judgement |
| 23 | certification_body_accreditation_revoked | boolean |
| 24 | certification_body_accrediting_entity | accrediting_entity: competent_supervisory_authority / national_accreditation_body / both_named_entities / other_entity |
| 25 | certification_body_independence_and_expertise_demonstrated | judgement |
| 26 | certification_body_undertook_to_respect_approved_criteria | boolean |
| 27 | certification_body_issuing_review_and_withdrawal_procedures_established | boolean |
| 28 | certification_body_complaint_procedures_and_structures_established | boolean |
| 29 | certification_body_no_conflict_of_interests_demonstrated | judgement |
| 30 | certification_body_actions_infringe_regulation | judgement |

Type meanings:
- `boolean` means the atoms `true` and `false`.
- `judgement` means `true`, `false` or `unsure`.

The profile holds no money or number keys. Dates are ARGUMENTS, not keys. ISSUED_ON, ACCREDITED_ON and CHECK_DATE are `date(Year, Month, Day)` integer terms, with Year from 1 to 9999.

## Citation-key atoms

The canonical lexicon scheme (`_lexicon/citations.yaml`) is used. These are all the atoms of `citation_vocabulary`:

- `eu_reg_2016_679_art_40_2`, `eu_reg_2016_679_art_40_3`, `eu_reg_2016_679_art_40_4`, `eu_reg_2016_679_art_40_5`, `eu_reg_2016_679_art_40_9`
- `eu_reg_2016_679_art_41_1`, `eu_reg_2016_679_art_41_2`, `eu_reg_2016_679_art_41_2_a`, `eu_reg_2016_679_art_41_2_b`, `eu_reg_2016_679_art_41_2_c`, `eu_reg_2016_679_art_41_2_d`, `eu_reg_2016_679_art_41_4`, `eu_reg_2016_679_art_41_5`, `eu_reg_2016_679_art_41_6`
- `eu_reg_2016_679_art_42_2`, `eu_reg_2016_679_art_42_4`, `eu_reg_2016_679_art_42_5`, `eu_reg_2016_679_art_42_7`
- `eu_reg_2016_679_art_43_1`, `eu_reg_2016_679_art_43_1_a`, `eu_reg_2016_679_art_43_1_b`, `eu_reg_2016_679_art_43_2`, `eu_reg_2016_679_art_43_2_a`, `eu_reg_2016_679_art_43_2_b`, `eu_reg_2016_679_art_43_2_c`, `eu_reg_2016_679_art_43_2_d`, `eu_reg_2016_679_art_43_2_e`, `eu_reg_2016_679_art_43_4`, `eu_reg_2016_679_art_43_7`

Art 42(3) is quoted as a source but cited by no answer, so it is not in `citation_vocabulary`. No shortened atoms are invented.

## Public predicates

### Called contract

- `certification_status(Profile, IssuedOn, CheckDate, Result, Citations)`: validity and transfer conditions of one certification at CheckDate. Ladders are in slice §A. The final citations are `[42_2, 42_4, 42_5, 42_7, 43_1]`, all with the `eu_reg_2016_679_art_` prefix (Arts 42(2), 42(4), 42(5), 42(7), 43(1)).
- `code_monitoring_status(Profile, Result, Citations)`: monitoring by an accredited body and transfer conditions of one code. The final citations are `[40_2, 40_3, 40_4, 40_5, 40_9, 41_1, 41_4, 41_6]`.
- `accreditation_status(Profile, Body, AccreditedOn, CheckDate, Result, Citations)`: accreditation conditions of a monitoring body or a certification body.
  - With `monitoring_body`, the final citations are `[41_1, 41_2, 41_2_a, 41_2_b, 41_2_c, 41_2_d, 41_5]`.
  - With `certification_body`, they are `[43_1, 43_1_a, 43_1_b, 43_2, 43_2_a, 43_2_b, 43_2_c, 43_2_d, 43_2_e, 43_4, 43_7]`.
- `gdpr_codes_and_certification_input_problems(Profile, Problems)`: the typed input check. It yields one solution and never raises (INTERFACE - THE INPUT CHECK, no provision).

### Facade (scaffold names kept)

Request is one of:
- `certification(Profile, IssuedOn, CheckDate)`
- `code(Profile)`
- `accreditation(Profile, Body, AccreditedOn, CheckDate)`

The facade predicates are:

- `decide_gdpr_codes_and_certification(Request, Verdict)`: Verdict is `gdpr_codes_and_certification_verdict(Status, Citations)`. It delegates to the matching called query, with the same citations, and gives one solution.
- `gdpr_codes_and_certification_status(Request, Status)`: Status only. It gives one solution.
- `gdpr_codes_and_certification_checklist(Request, Checklist)`: query type #7, justification. Checklist is a list of `item(StepIdentifier, StepStatus, cite(K))` (formalize_lib `item/3`), one item per ladder step of the request's parts, in step order. Every item, met items included, carries `cite(...)` with the provision that step renders.
  - StepStatus is `met` for PASSED.
  - It is `unmet(ResultAtom)` for DECIDES.
  - It is `unknown([Key])` for OPEN BY ABSENCE or OPEN BY JUDGEMENT.
  - An input-problem request gives `[]`. It gives one solution.
- `gdpr_codes_and_certification_what_if(Request, Key, Value, Status)`: replaces or adds `attribute(Key, Value)` in the request's profile with formalize_lib `profile_set/3`, then answers `gdpr_codes_and_certification_status/2` on the result. It gives one solution.

### Lookup and enumeration (query types #1 and #4)

- `gdpr_codes_and_certification_rule(StepIdentifier, Query, Citation, Reads)`: query type #1, factual lookup. For a step identifier, it gives the query or part it belongs to, its `cite(K)`, and the keys it reads (from slice §A). It is a table of ground facts; each row appears once.
- `gdpr_codes_and_certification_result_atom(Query, Part, Atom)`: query type #4, enumeration in output mode. It enumerates every result atom each part can give, each exactly once.
- `gdpr_codes_and_certification_reads_key(Query, Key)`: query type #4. It enumerates the keys each query (or BODY) reads (WHICH QUERY READS WHICH KEYS), each once, in contract order.
- `gdpr_codes_and_certification_referral_citation(Key, cite(K))`: query type #1. It looks up THE REFERRAL CITATIONS for the 8 judgement keys.

### Fixtures

`gdpr_codes_and_certification_fixture(Name, Request, ExpectedStatus)` gives named fixtures. At least one fixture is given per result atom and per status form, including:
- the 29 February start;
- the boundary on the LAST DAY and the day after it;
- a year beyond 9999;
- the unsure-then-absent case and the unsure-then-false case;
- withdrawn with transfer_conditions_met;
- article_41_not_applicable beside accreditation_conditions_met;
- an unbound key and duplicate keys.

## Planned reuse (manifest `uses:`)

- **formalize_lib**:
  - `profile_get/3` and `profile_lacks/2` read keys by presence first, then by value.
  - `profile_set/3` applies the what-if replacement.
  - `item/3` and `unknown/1` build the checklist shape.
  - assess/6 and check_tri are NOT used for verdicts. The ladder semantics (first ground in order, a remembered judgement, absence beating judgement) is not a checklist aggregate. Steps produce one outcome each through disjoint clauses, so there is no findall-row helper (avoids R1). The tri-state steps encode the order's precedence, which check_tri does not express (noted to avoid C15 confusion).
- **kit/deadline_lib**: `month_last_day/3`, for the real-day validity check and for clamping the LAST DAY.
- **validate_props** (tests): `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2`, `prop_missing_key_coverage/3`.
- **kit/query_combinators** (tests and the what-if checklist comparison): `diff_checklists/3`, `changed_deltas/2`.
- **library(datetime)** is not imported for the contract dates. They are plain integer triples, and reading (19) forbids building the LAST DAY (NOTES S4, 'Reconciling the native datetime idiom').

## Kernel (kernel.clausal): shared floor only

There is only one determination slice, so the kernel holds only domain-neutral helpers the slice and the queries both call:

- **`gdpr_codes_and_certification_valid_date(Date)`**: succeeds when Date is `date(Y, M, D)` with integers, 1 =< Y =< 9999, 1 =< M =< 12, and 1 =< D =< LastDay, where LastDay comes from `month_last_day(Y, M, LastDay)`.
  - It fails without raising on a variable or a non-integer (nonvar and integer guards come first).
  - A failure-safe negation is paired with it for the problem lists.
- **`gdpr_codes_and_certification_triple_earlier(DateA, DateB)`**: a lexicographic integer comparison of (Y, M, D).
- **`gdpr_codes_and_certification_period_step(StartDate, CheckDate, Years, Outcome)`**: Outcome is `passed` or `ended`, by two disjoint clauses.
  - If StartYear + Years > 9999, the outcome is `passed`, and the LAST DAY is never built.
  - Otherwise LastDayOfMonth comes from `month_last_day(StartYear + Years, Month, LastDayOfMonth)`, and the LAST DAY is (StartYear + Years, Month, the lesser of Day and LastDayOfMonth). The outcome is `ended` if CheckDate is later than the LAST DAY, else `passed`.
- **The ladder walker** `gdpr_codes_and_certification_walk(Steps, Remembered, Outcome)`. Steps are terms `passed`, `decides(Atom)`, `open_by_absence(Key)` and `open_by_judgement(Key)`. Remembered starts as `none`. Outcome is `answered(Atom)`, `final`, `open_by_absence(Key)` or `open_by_judgement(Key)`.
  - The rules are HOW A LADDER IS READ (i) to (v), in disjoint clauses.
  - A decides step after a remembered judgement gives `open_by_judgement(Remembered)`.
  - The first judgement is kept.
- **`gdpr_codes_and_certification_all_step(Profile, Keys, DecidesAtom, Step)`**: the ALL step.
  - Any key false gives `decides(DecidesAtom)`.
  - Otherwise the first absent key gives `open_by_absence(Key)`.
  - Otherwise the first unsure key gives `open_by_judgement(Key)`.
  - Otherwise the step is `passed`.
  - It uses identity-safe member tests on values.
- **`gdpr_codes_and_certification_combine_parts(PartOutcomes, FinalResult, FinalCitations, Result, Citations)`**: ONE QUERY, ITS PARTS.
  - The first OPEN BY ABSENCE part gives `indeterminate([Key])` with `[]`.
  - Otherwise the first OPEN BY JUDGEMENT part gives `needs_legal_review(...)` with `[]`.
  - Otherwise it gives the final compound with its citations.
- **`gdpr_codes_and_certification_pairs(Profile, ReadKeys, Pairs)`**: THE PAIRS RULE. One `Key-Value` per present read key, in root_exports order.
- **The input check**: `gdpr_codes_and_certification_input_problems/2` and its helpers.
  - `contract_key_type/2`: thirty facts mapping key to boolean, judgement, issuer or accrediting_entity.
  - Attribute-list recognition: proper list, no unbound element, every element `attribute(K, V)`, no compound key holding a variable. Otherwise the result is `[wrong_type(profile)]`.
  - Per-key duplicate or type checks in contract order.
  - `unknown_key` by first occurrence. Distinctness is decided with `==`.
  - Value typing requires `atom(Value)` and membership in the type's atom set, so an unbound value, `attested(_)` and other compounds are wrong_type.

The file `citations.clausal` holds the `citation_vocabulary` facts above. The file `parameters.clausal` keeps its scaffold role and declares no statutory figure: the figures live in the slice.

## Determination slice: gdpr_codes_and_certification.clausal

### Statutory VALUE facts owned here

- `:- constant_value(certification_maximum_period_years, 3).` (Art 42(7))
- `:- constant_value(certification_body_accreditation_maximum_period_years, 5).` (Art 43(4))
- `monitoring_body_duty(1, take_appropriate_action_on_infringement).` and `monitoring_body_duty(2, inform_supervisory_authority_of_actions_and_reasons).` (Art 41(4)). These build the DUTIES list in text order.
- `referral_citation/2`, eight rows:
  - certification_requirements_not_met → `eu_reg_2016_679_art_42_7`
  - code_prepared_by_body_representing_controllers_or_processors → `eu_reg_2016_679_art_40_2`
  - monitoring_body_independence_and_expertise_demonstrated → `eu_reg_2016_679_art_41_2_a`
  - monitoring_body_no_conflict_of_interests_demonstrated → `eu_reg_2016_679_art_41_2_d`
  - monitoring_body_actions_infringe_regulation → `eu_reg_2016_679_art_41_5`
  - certification_body_independence_and_expertise_demonstrated → `eu_reg_2016_679_art_43_2_a`
  - certification_body_no_conflict_of_interests_demonstrated → `eu_reg_2016_679_art_43_2_e`
  - certification_body_actions_infringe_regulation → `eu_reg_2016_679_art_43_7`
- `final_citations/2` per query, and per BODY for accreditation (lists above).
- `reads_key/2` (WHICH QUERY READS WHICH KEYS).

### §A Rules, as steps (each a predicate giving exactly one step term, by disjoint clauses)

#### Certification VALIDITY (Art 42(5), 42(7), 43(1))

| Step | Identifier | Rule | Cite |
|---|---|---|---|
| V1 | certification_check_date_before_issue | CheckDate earlier than IssuedOn gives `decides(not_yet_issued)` | 42_7 |
| V2 | certification_maximum_period | the period step with 3 years: `ended` gives `decides(maximum_period_ended)` | 42_7 |
| V3 | certification_issuer | absent gives `open_by_absence(certification_issuer)`; other_issuer gives `decides(not_issued_by_competent_issuer)`; else `passed` | 42_5 |
| V4 | certification_body_accredited | only when the issuer is certification_body: false decides not_issued_by_competent_issuer, absent is open by absence; any other issuer, or the issuer absent, is `passed` | 42_5 |
| V5 | certification_criteria_approved | false gives `decides(criteria_not_approved)`; absent is open by absence | 42_5 |
| V6 | supervisory_authority_informed_before_issue_or_renewal | only when the issuer is certification_body: false decides issued_without_informing_supervisory_authority; absent is open by absence | 43_1 |
| V7 | certification_withdrawn | true gives `decides(withdrawn)`; absent is open by absence | 42_7 |
| V8 | certification_requirements_not_met | true gives `decides(withdrawal_required)`; unsure is open by judgement; absent is open by absence | 42_7 |

The final atom of this part is `within_maximum_period`.

#### Certification TRANSFER (Art 42(2))

| Step | Identifier | Rule | Cite |
|---|---|---|---|
| T1 | certification_holder_not_subject_to_regulation | false gives `decides(not_relied_on_for_transfers)`; absent is open by absence | 42_2 |
| T2 | certification_transfer_conditions | ALL of [certification_criteria_approved, certification_holder_binding_commitments_made] → transfer_conditions_not_met | 42_2 |

The final atom of this part is `transfer_conditions_met`.

#### Code MONITORING (Art 41(6), 40(2), 40(5), 40(4), 41(1), 41(4))

| Step | Identifier | Rule | Cite |
|---|---|---|---|
| M1 | processing_by_public_authority_or_body | true gives `decides(article_41_not_applicable)` | 41_6 |
| M2 | code_prepared_by_body_representing_controllers_or_processors | false gives `decides(not_a_code_under_article_40_2)`; unsure is open by judgement | 40_2 |
| M3 | code_approved_by_competent_supervisory_authority | false gives `decides(code_not_approved)` | 40_5 |
| M4 | code_contains_monitoring_mechanisms | false gives `decides(monitoring_mechanisms_missing)` | 40_4 |
| M5 | monitoring_body_accredited | false gives `decides(no_accredited_monitoring_body)` | 41_1 |

In every step, absent is open by absence. The final answer of this part is `monitoring_by_accredited_body(DUTIES)` (41_4).

#### Code TRANSFER (Art 40(3), 40(9))

| Step | Identifier | Rule | Cite |
|---|---|---|---|
| C1 | code_adhered_to_by_party_not_subject_to_regulation | false gives `decides(not_relied_on_for_transfers)` | 40_3 |
| C2 | code_transfer_conditions | ALL of [code_approved_by_competent_supervisory_authority, code_has_general_validity, code_adherent_binding_commitments_made] → transfer_conditions_not_met | 40_3, with 40_9 for the general validity key |

The final atom of this part is `transfer_conditions_met`.

#### Monitoring-body accreditation (Art 41(2), 41(5))

Art 41(6) is NOT read in this ladder.

| Step | Identifier | Rule | Cite |
|---|---|---|---|
| MB1 | monitoring_body_check_date_before_accreditation | CheckDate earlier than AccreditedOn gives `decides(not_yet_accredited)` | 41_2 |
| MB2 | monitoring_body_accreditation_revoked | true gives `decides(accreditation_revoked)` | 41_5 |
| MB3 | monitoring_body_accreditation_points | ALL of points (a), (b), (c), (d), in contract order → accreditation_conditions_not_met | 41_2 |
| MB4 | monitoring_body_actions_infringe_regulation | true gives `decides(revocation_required)`; unsure is open by judgement | 41_5 |

The final atom is `accreditation_conditions_met`. There is no period step: Art 41 states none.

#### Certification-body accreditation (Art 43(1), 43(2), 43(4), 43(7))

| Step | Identifier | Rule | Cite |
|---|---|---|---|
| CB1 | certification_body_check_date_before_accreditation | CheckDate earlier than AccreditedOn gives `decides(not_yet_accredited)` | 43_4 |
| CB2 | certification_body_accreditation_maximum_period | the period step with 5 years: `ended` gives `decides(maximum_period_ended)` | 43_4 |
| CB3 | certification_body_accreditation_revoked | true gives `decides(accreditation_revoked)` | 43_7 |
| CB4 | certification_body_accrediting_entity | absent is open by absence; other_entity gives `decides(not_accredited_by_entity_named_in_article_43_1)`; the other three values pass | 43_1 |
| CB5 | certification_body_accreditation_points | ALL of points (a) to (e), in contract order → accreditation_conditions_not_met | 43_2 |
| CB6 | certification_body_actions_infringe_regulation | true gives `decides(revocation_required)`; unsure is open by judgement | 43_7 |

The final atom is `accreditation_conditions_met`.

#### Step 0 of every query

- **PROBLEMS_A** (certification_status) is the profile problems, then `wrong_type(issued_on)`, then `wrong_type(check_date)`.
- **PROBLEMS_C** (accreditation_status) is the profile problems, then `wrong_type(body)`, then `wrong_type(accredited_on)`, then `wrong_type(check_date)`.
- **Body and date arguments.** An unbound BODY or date is a problem and is never enumerated. BODY is tested with `atom/1` before membership.
- **When PROBLEMS is non-empty** the result is `input_problems(PROBLEMS)` with citations `[]`. The ladders are evaluated only on the empty-problems clause, so no step ever sees an ill-typed value.

### Verdict atoms of this slice

All the STATUS atoms above. No other atom is produced.

### Referral rows (the stated minimum of keys present in every firing profile; PAIRS carries the rest)

- **certification_requirements_not_met:** [certification_issuer, certification_criteria_approved, certification_withdrawn, certification_requirements_not_met, certification_holder_not_subject_to_regulation]
- **code_prepared_by_body_representing_controllers_or_processors:** [processing_by_public_authority_or_body, code_prepared_by_body_representing_controllers_or_processors, code_approved_by_competent_supervisory_authority, code_adhered_to_by_party_not_subject_to_regulation]
- **monitoring_body_independence_and_expertise_demonstrated**, **monitoring_body_no_conflict_of_interests_demonstrated** and **monitoring_body_actions_infringe_regulation:** [monitoring_body_accreditation_revoked, the four Art 41(2) keys, monitoring_body_actions_infringe_regulation]
- **certification_body_independence_and_expertise_demonstrated**, **certification_body_no_conflict_of_interests_demonstrated** and **certification_body_actions_infringe_regulation:** [certification_body_accreditation_revoked, certification_body_accrediting_entity, the five Art 43(2) keys, certification_body_actions_infringe_regulation]

### Shared with the kernel (and only these)

The slice calls these kernel predicates:
- `gdpr_codes_and_certification_valid_date/1`
- `gdpr_codes_and_certification_triple_earlier/2`
- `gdpr_codes_and_certification_period_step/4`
- `gdpr_codes_and_certification_walk/3`
- `gdpr_codes_and_certification_all_step/4`
- `gdpr_codes_and_certification_combine_parts/5`
- `gdpr_codes_and_certification_pairs/3`
- `gdpr_codes_and_certification_input_problems/2`

Everything legal (the figures, steps, atoms and citations) stays in this slice.

### Tests (seven modes, v2 manifest)

- **Per-step unit tests.** Every step outcome, with each negative test paired with a positive test on the same case.
- **Ladder-precedence tests.** Covered cases:
  - unsure then false;
  - unsure then absent;
  - an ALL step with false beside absent;
- **Part-combination tests.** Absence in TRANSFER beats a judgement in VALIDITY.
- **Date boundaries.** Covered cases:
  - the LAST DAY versus the day after;
  - a 29 February start;
  - year 9998 + 3;
  - an invalid 2023-02-29;
  - year 0 and year 10000.
- **Input-check tests.** Duplicates, an attested value, unbound keys and values, two distinct unbound keys, a partial list, a non-attribute element, and an unknown key with a variable value.
- **Unread-key invariance.** A key a query does not read must not change its answer.
- **Counting.** `findall` with `length(_, 1)` on every query and fixture.
- **Property runs** via validate_props: totality, determinism and citation completeness over generated profiles.
