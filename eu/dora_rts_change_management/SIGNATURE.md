# SIGNATURE — eu/dora_rts_change_management

Shape family: deontic. Predicate prefix: `dora_rts_change_management_`. Layout (kept as scaffolded):

`kernel -> citations -> parameters -> dora_rts_change_management -> queries -> fixtures -> package facade`

There is one determination slice: `dora_rts_change_management.clausal`. The manifest is v2 and there are seven test modes.

## 1. Public query surface

Every public predicate yields EXACTLY ONE solution for every PROFILE (COUNTING rule). Each is total and deterministic. Determinism comes from disjoint clause heads and guarded `once/1` defeaters, with no `!`, `->` or `*->`. Ground results are folded into clause heads (C17), one clause per disjoint route.

### Contract queries (non-negotiable)

- `ict_change_management_duties_required(Profile, Result, Citations)`: `Result` is one of:
  - `required(Duties)`: the duties that apply, in duty order;
  - `simplified_framework_entity`;
  - `indeterminate([Key])`;
  - `input_problems(Problems)`.

  Steps R0, R-G1, R-G2, R1, R2. It reads only the gate and the keys that carry conditions, and never refers. Cites Art 17(1) and Art 17(2) as used, or DORA Art 16(1).
- `ict_change_management_duties_complete(Profile, Result, Citations)`: `Result` is one of:
  - `complete`;
  - `incomplete`;
  - `simplified_framework_entity`;
  - `indeterminate([Key])`;
  - `needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)])`;
  - `input_problems(Problems)`.

  Steps S0, S-G1, S-G2, S1, S2, S3 (parts 1–4), S4. Cites the FIXED CITATIONS, or DORA Art 16(1).
- `ict_change_management_duties_outstanding(Profile, Result, Citations)`: `Result` is one of:
  - `none_outstanding`;
  - `outstanding(Duties)`;
  - `simplified_framework_entity`;
  - `indeterminate([Key])`;
  - `needs_legal_review(...)`;
  - `input_problems(Problems)`.

  Steps M0, M-G1, M-G2, M1, M2, M3. Cites the FIXED CITATIONS, or the paragraph of each outstanding duty, or DORA Art 16(1).
- `dora_rts_change_management_input_problems(Profile, Problems)`: the INPUT CHECK.
  - `Problems` is `[]` when the profile is well-formed.
  - Otherwise the order is: per contract key in key order, `duplicate_key(Key)` else `wrong_type(Key)`; then `unknown_key(Key)` in order of first occurrence (identity `==`).
  - A profile that is not an attribute list gives `[wrong_type(profile)]`.
  - It never fails and never raises.

### Facade (scaffold names kept)

- `decide_dora_rts_change_management(Profile, Verdict)`: `Verdict` is `dora_rts_change_management_verdict(Status, Citations)`, where `Status` and `Citations` are exactly the `Result`/`Citations` of `ict_change_management_duties_complete/3`. Query type #2 eligibility. Cites Art 17(1) and Art 17(2), or DORA Art 16(1).
- `dora_rts_change_management_status(Profile, Status)`: the `Status` of the verdict above, without citations.
- `dora_rts_change_management_checklist(Profile, Checklist)`: query type #7 justification.
  - One `item(Duty, ItemStatus, cite(ParagraphKey))` per OPEN duty, in duty order. `ItemStatus` is `met`, `unmet(not_performed)` or `unknown([Key])`.
  - Built with `formalize_lib:assess/6` over `dora_rts_change_management_requirement/4` with `labels(complete, indeterminate, incomplete)`.
  - Every item, met ones included, carries `cite(...)`.
  - An entity of DORA Art 16(1) gives `[item(article_16_1_entity, met, cite(eu_reg_2022_2554_art_16_1))]`.
  - The checklist is justification only. The verdict always comes from the LIMBS.
- `dora_rts_change_management_what_if(Profile, Key, Value, Verdict)`: re-decides with `Key` overridden to `Value`, via `kit/query_combinators:what_if/5` with the closure `decide_dora_rts_change_management`. Output as for `decide_dora_rts_change_management/2`.
- `dora_rts_change_management_compliance_check(Profile, Action, Verdict)`: query type #13. Is the proposed action allowed in the current state?
  - `Action` is `rely_on_ict_change_management_procedures` (put the entity's change procedures into use as Art 17-compliant), or `put_changed_ict_systems_into_operation`.
  - `Verdict` is `verdict(Bearer, Action, Modality, Fired, Ctd)` from `kit/compliance_lib:compliance_check/7`.
  - Modality is `forbidden` when the complete query gives `incomplete`, `permitted` when it gives `complete` or `simplified_framework_entity`, and `indeterminate` otherwise. The norms are one `nm/2` obligation per duty.
  - Repair (contrary-to-duty) lists the outstanding duties.
  - Cites Art 17(1) and Art 17(2).
- `dora_rts_change_management_fixture(Name, Profile)`: named fixtures (fixtures module). See section 6.

### Result constructors

These are exported and never called as queries: `required/1`, `outstanding/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

## 2. Verdict STATUS atoms (replacing the placeholder `{required, permitted, not_applicable}`)

- Final answers:
  - `required(Duties)`;
  - `complete`;
  - `incomplete`;
  - `none_outstanding`;
  - `outstanding(Duties)`;
  - `simplified_framework_entity`.
- Status compounds (always `Citations = []`):
  - `indeterminate([Key])`;
  - `needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)])`;
  - `input_problems(Problems)`.
- The bare atom `indeterminate` is NEVER written as a result (atom-shadowing trap). It appears only as a checklist label inside `labels/3`.
- `verdict_vocabulary` pins:
  - `complete`, `incomplete`, `none_outstanding`, `simplified_framework_entity`;
  - `required/1`, `outstanding/1`, `indeterminate/1`, `needs_legal_review/2`, `input_problems/1`;
  - the sixteen duty atoms.

  It never pins `true` or `false`.

## 3. Profile keys (root_exports order = input_contract order)

PROFILE is `[attribute(Key, Value), ...]`, read only with `formalize_lib:profile_get/3`, by presence first and then by value. Keys are bare atoms. There are no numeric keys and no date keys (reading (12)), so no unit suffixes are needed.

| # | Key | Type |
|---|---|---|
| 1 | `financial_entity_is_article_16_1_entity` | fact: `true` or `false` (the GATE) |
| 2 | `dora_entity_type` | entity_type: one of 29 atoms |
| 3 | `significant_changes_made_to_ict_systems` | fact: `true` or `false` (the TRIGGER) |
| 4 | `change_procedures_verify_whether_ict_security_requirements_met` | judgement |
| 5 | `change_procedures_ensure_independence_of_approving_functions` | judgement |
| 6 | `change_roles_described_for_specifying_and_planning` | judgement |
| 7 | `change_roles_described_for_designing_adequate_transition` | judgement |
| 8 | `change_roles_described_for_controlled_testing_and_finalisation` | judgement |
| 9 | `change_roles_described_for_effective_quality_assurance` | judgement |
| 10 | `change_purpose_and_scope_documented_and_communicated` | judgement |
| 11 | `change_implementation_timeline_documented_and_communicated` | judgement |
| 12 | `change_expected_outcomes_documented_and_communicated` | judgement |
| 13 | `change_fall_back_procedures_and_responsibilities_identified` | judgement |
| 14 | `emergency_change_procedures_protocols_and_tools_provide_adequate_safeguards` | judgement |
| 15 | `emergency_changes_documented_reevaluated_assessed_and_approved_after_implementation` | judgement |
| 16 | `change_impact_on_ict_security_measures_identified_and_assessed` | judgement |
| 17 | `ict_systems_submitted_to_stringent_testing_simulating_stressed_conditions` | judgement |
| 18 | `clearing_members_clients_and_other_parties_involved_in_testing` | judgement |
| 19 | `users_service_providers_and_other_parties_involved_in_testing` | judgement |

The types are:

- **judgement**: `true`, `false` or `unsure`.
- **fact**: `true` or `false`. In the typed input_contract, `boolean` means these two atoms, never a Python boolean.
- **entity_type**: one of these 29 atoms: `credit_institution`, `institution_exempted_pursuant_to_directive_2013_36`, `payment_institution`, `exempted_payment_institution`, `account_information_service_provider`, `electronic_money_institution`, `exempted_electronic_money_institution`, `investment_firm`, `crypto_asset_service_provider`, `issuer_of_asset_referenced_tokens`, `central_securities_depository`, `central_counterparty`, `trading_venue`, `trade_repository`, `manager_of_alternative_investment_funds`, `management_company`, `data_reporting_service_provider`, `insurance_undertaking`, `reinsurance_undertaking`, `insurance_intermediary`, `reinsurance_intermediary`, `ancillary_insurance_intermediary`, `institution_for_occupational_retirement_provision`, `credit_rating_agency`, `administrator_of_critical_benchmarks`, `crowdfunding_service_provider`, `securitisation_repository`, `ict_third_party_service_provider`, `none_of_the_listed_types`.

The attested wrapper (ruling 2) is NOT used, because this is not a GDPR order.

## 4. Citation-key atoms (citation_vocabulary; canonical lexicon scheme)

- `eu_reg_2024_1774_art_17_1`: Delegated Regulation (EU) 2024/1774 Art 17(1), lead words and all its points.
- `eu_reg_2024_1774_art_17_2`: Delegated Regulation (EU) 2024/1774 Art 17(2), all three subparagraphs and their points.
- `eu_reg_2022_2554_art_16_1`: DORA Art 16(1), first subparagraph.

No shortened or per-point citation atom is ever invented. THE FIXED CITATIONS are `[cite(eu_reg_2024_1774_art_17_1), cite(eu_reg_2024_1774_art_17_2)]`.

## 5. Planned reuse (manifest `uses:`)

- `formalize_lib`:
  - `profile_get/3`, `profile_has/2`, `profile_lacks/2` for all profile reads;
  - `check_tri/4` (Kleene tri-state) for each duty key's checklist status;
  - `assess/6`, `eval_requirements/4`, `has_unmet/1`, `has_unknown/1` for the justification checklist;
  - `not_defeated/3` for the defeasible gate defeater;
  - `memberd/2`, `not_member/2`, `first_applicable/2`, `item/3`, `labels/3`, `attribute/2`.

  Vocabulary atoms `met`, `applicable`, `inapplicable`.
- `kit/query_combinators`: `what_if/5` and `override_key/4` for `dora_rts_change_management_what_if/4`; `failing_ids/4` to cross-check the outstanding list in tests.
- `kit/compliance_lib`: `nm/2`, `compliance_check/7`, `verdict/5`, `collect_ctd/4` for query #13.
- `validate_props` (tests only): `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1`; `declare_vacuous/1` for `prop_boundary_coverage` and `prop_monotone`, since there is no numeric axis.
- `list_item/3` (built-in) for positional reads of the root key order.
- Not used, with reasons:
  - `deadline_lib`, `rolling_window`, `date_time`: no date is read.
  - `currency_vocab`, `vat_category`, `country`: no money and no country.
- Family backbone (`_common`, deontic): the duty-table idiom of applies, open and fails, with guarded `once/1` defeaters. Nothing is re-defined that the kit exports (C14, C15 and R1 lints).

## 6. Package modules (non-slice)

- **kernel.clausal** (shared floor). Since there is only one slice, it holds only what the input check, the queries and the facade all share:
  - `dora_rts_change_management_root_key/2`: the position and key, in root_exports order 1..19;
  - `dora_rts_change_management_key_type/2`: the key and one of `fact`, `entity_type`, `judgement`;
  - `dora_rts_change_management_value_has_type/2`: the type and the value;
  - `dora_rts_change_management_present_pairs/2`: the profile and its `Key-Value` pairs in root order (PAIRS).

  The input check `dora_rts_change_management_input_problems/2` is also authored here: it is cut-free, built with `findall` and identity (`==`) tests, guards `is_list`, and treats variable elements and partial lists as not an attribute list.
- **citations.clausal**: `citation_vocabulary` holding the three keys of section 4, each with its pinned unit identifiers (e.g. `32024R1774#parag_017.001` … `#point_017.001_h`; `#parag_017.002` and its `~1`/`~2` points; `32022R2554#parag_016.001`).
- **parameters.clausal**: there are NO statutory figures (no thresholds, periods or amounts). The file declares only that it is empty, with a comment citing reading (11) and reading (12). There is no `constant_value/2`.
- **queries.clausal**: re-exports the three contract queries from the slice under the package names (thin wrappers only, no logic).
- **fixtures.clausal**: `dora_rts_change_management_fixture(Name, Profile)`. Fixtures:
  - `article_16_1_entity`;
  - `gate_absent`;
  - `credit_institution_all_performed` (complete);
  - `credit_institution_one_false` (incomplete, outstanding of one duty);
  - `central_counterparty_significant_changes_all_performed`;
  - `central_securities_depository_testing_not_performed`;
  - `central_counterparty_no_significant_changes` (thirteen duties);
  - `type_absent_trigger_false` (type never asked);
  - `type_absent_trigger_true`;
  - `judgement_unsure` (needs_legal_review);
  - `absent_duty_with_false_type_governed_duty` (S3 behind rule);
  - `duplicate_and_unknown_keys` (input problems);
  - `not_an_attribute_list`.
- **package facade**: `decide_dora_rts_change_management/2`, `dora_rts_change_management_status/2`, `dora_rts_change_management_checklist/2`, `dora_rts_change_management_what_if/4`, `dora_rts_change_management_compliance_check/3`, plus re-exports of the contract queries, the input check, the fixtures and the result constructors.

## 7. Determination slice — `dora_rts_change_management.clausal`

This slice is self-contained for the legal concept 'ICT change management duties of Article 17'. It owns all value facts, the derived logic, the per-rule tests, the checklist and the verdicts.

### 7.1 Value facts owned here (none live in a shared constants file)

- **Duty table.** `dora_rts_change_management_duty(Position, Duty, ParagraphKey, ProfileKey)` holds 16 rows in DUTY ORDER:

  | Position | Duty | Paragraph key | Profile key |
  |---|---|---|---|
  | 1 | `verification_of_ict_security_requirements` | `eu_reg_2024_1774_art_17_1` | `change_procedures_verify_whether_ict_security_requirements_met` |
  | 2 | `independence_of_change_approval_functions` | `eu_reg_2024_1774_art_17_1` | `change_procedures_ensure_independence_of_approving_functions` |
  | 3 | `roles_for_specifying_and_planning_changes` | `eu_reg_2024_1774_art_17_1` | `change_roles_described_for_specifying_and_planning` |
  | 4 | `roles_for_designing_the_transition` | `eu_reg_2024_1774_art_17_1` | `change_roles_described_for_designing_adequate_transition` |
  | 5 | `roles_for_controlled_testing_and_finalisation` | `eu_reg_2024_1774_art_17_1` | `change_roles_described_for_controlled_testing_and_finalisation` |
  | 6 | `roles_for_quality_assurance` | `eu_reg_2024_1774_art_17_1` | `change_roles_described_for_effective_quality_assurance` |
  | 7 | `documentation_of_purpose_and_scope_of_change` | `eu_reg_2024_1774_art_17_1` | `change_purpose_and_scope_documented_and_communicated` |
  | 8 | `documentation_of_implementation_timeline` | `eu_reg_2024_1774_art_17_1` | `change_implementation_timeline_documented_and_communicated` |
  | 9 | `documentation_of_expected_outcomes` | `eu_reg_2024_1774_art_17_1` | `change_expected_outcomes_documented_and_communicated` |
  | 10 | `fall_back_procedures_and_responsibilities` | `eu_reg_2024_1774_art_17_1` | `change_fall_back_procedures_and_responsibilities_identified` |
  | 11 | `management_of_emergency_changes` | `eu_reg_2024_1774_art_17_1` | `emergency_change_procedures_protocols_and_tools_provide_adequate_safeguards` |
  | 12 | `review_of_emergency_changes_after_implementation` | `eu_reg_2024_1774_art_17_1` | `emergency_changes_documented_reevaluated_assessed_and_approved_after_implementation` |
  | 13 | `impact_of_change_on_ict_security_measures` | `eu_reg_2024_1774_art_17_1` | `change_impact_on_ict_security_measures_identified_and_assessed` |
  | 14 | `stringent_testing_after_significant_changes` | `eu_reg_2024_1774_art_17_2` | `ict_systems_submitted_to_stringent_testing_simulating_stressed_conditions` |
  | 15 | `central_counterparty_involvement_of_parties_in_testing` | `eu_reg_2024_1774_art_17_2` | `clearing_members_clients_and_other_parties_involved_in_testing` |
  | 16 | `central_securities_depository_involvement_of_parties_in_testing` | `eu_reg_2024_1774_art_17_2` | `users_service_providers_and_other_parties_involved_in_testing` |

- **Condition table.** `dora_rts_change_management_duty_condition(Duty, ConditionKey, HoldingValues)`. Duties 1–13 have no rows (they apply always).
  - `stringent_testing_after_significant_changes`: `dora_entity_type` in `[central_counterparty, central_securities_depository]`; `significant_changes_made_to_ict_systems` in `[true]`.
  - `central_counterparty_involvement_of_parties_in_testing`: `dora_entity_type` in `[central_counterparty]`; trigger in `[true]`.
  - `central_securities_depository_involvement_of_parties_in_testing`: `dora_entity_type` in `[central_securities_depository]`; trigger in `[true]`.
- **Condition keys.** `dora_rts_change_management_condition_key/1`: `dora_entity_type`, `significant_changes_made_to_ict_systems`.
- **Value domains.** `dora_rts_change_management_condition_key_value(Key, Value)`: the 29 type atoms, and `true`/`false` for the trigger. These are used for the completion ranges of S3 part 1 (b) and part 3.
- **Referral citation.** `dora_rts_change_management_referral_citation(ProfileKey, cite(ParagraphKey))` for each of the 16 judgement keys, derived from the duty table. There is one referral row per judgement key, whose `inputs` are all nineteen keys.

### 7.2 Rules / requirements (each with its own per-rule test)

**Condition state.** `condition_state(Profile, Duty, Key, State)`:

- `holds`: the key is present and its value is in the holding values;
- `fails`: the key is present and its value is not in them;
- `open`: the key is absent.

**Duty state.**

- `duty_applies/2`: all conditions hold.
- `duty_open/2`: no condition fails.
- `duty_fails/2`: the duty applies and its key is `false`.
- `key_not_true/2`: the key is `false`, `unsure` or absent.

**Gate (defeasible).** The base rule 'Article 17 duties apply' is defeated by the guarded `once/1` defeater `article_16_1_entity_defeater(Profile)`, which holds when the gate is `true` (DORA Art 16(1)). It is used through `formalize_lib:not_defeated/3` and gives the R-G1, S-G1 and M-G1 heads.

**Required query.** `ict_change_management_duties_required/3`:

- R0: input problems.
- R-G1: gate `true`.
- R-G2: gate absent.
- R1: the first absent condition key, in root order, that carries a condition of an open duty.
- R2: `required(Duties)` over the applying duties; `Citations` are the distinct paragraphs.

**Complete query.** `ict_change_management_duties_complete/3`:

- S0, S-G1, S-G2 as above.
- S1: some duty fails gives `incomplete` with the FIXED CITATIONS.
- S2: every open duty's key is `true` gives `complete` with the FIXED CITATIONS.
- S3: `can_still_change_answer/2` implements part 1 (a) and (b); `decides_alone/2` implements part 3; `behind/3` implements part 3. The key named is the first in root order of the absent changeable keys that is not behind another; equivalently (part 4), the first of those that decide alone if any, else the first of them.
- S4: the first unsure judgement key that can still change the answer by part 1 (a) gives `needs_legal_review` with PAIRS (all present pairs in root order).

**Outstanding query.** `ict_change_management_duties_outstanding/3`:

- M0, M-G1, M-G2 as above.
- M1: the first absent key that is either the key of an open duty or a condition key of an open duty whose key is not true.
- M2: the first unsure key of an open duty gives `needs_legal_review`.
- M3: `none_outstanding` with the FIXED CITATIONS, or `outstanding(Failing)` with the distinct paragraphs of the failing duties.

**Checklist requirement.** `dora_rts_change_management_requirement(Duty, Profile, Status, Citation)`:

- argument order is `RequirementId` FIRST, for `assess/6`;
- `Status` comes from `formalize_lib:check_tri/4` on the duty key;
- `Citation` is `cite(ParagraphKey)`;
- there are three disjoint clauses: met, unmet, unknown.

**Selection and style.** Each 'first in root order' selection is done by `findall` over `dora_rts_change_management_root_key/2` positions, then by taking the minimum position. It is cut-free, and exactly one solution comes from a disjoint head per step. Each step's guard is the negation of every earlier step's guard (`\+`).

### 7.3 Verdict atoms of this slice

`required/1`, `complete`, `incomplete`, `none_outstanding`, `outstanding/1`, `simplified_framework_entity`, `indeterminate/1`, `needs_legal_review/2` with `open_textured/2` and `inputs_relied_on/1`, `input_problems/1`. The checklist labels are `labels(complete, indeterminate, incomplete)`.

### 7.4 Predicates shared with another slice (kernel only)

None beyond those already in kernel.clausal (section 6): the root key order, key types, value typing, present PAIRS and the input check. The slice imports them. No slice-specific logic moves to the kernel.

### 7.5 Per-rule tests (seven test modes)

1. **Unit, one per step.** At least one test for each of R0–R2, S0–S4 and M0–M3. Each negative test is paired with a positive test over the same case.
2. **Counting.** `findall` plus `length(..., 1)` for every fixture and every query.
3. **Citation completeness.** Via `prop_citation_complete/3` and `bad_citation/1`.
4. **Totality and determinism.** Over generated profiles: all combinations of the gate, type (`central_counterparty`, `central_securities_depository`, `credit_institution`, absent) and trigger, with duty keys from `{true, false, unsure, absent}` sampled.
6. **Agreement-with-completions oracle.** A brute-force completion check on small profiles: when all completions agree, the step answer equals that agreed answer.
7. **Input check.** Duplicates, `wrong_type` (including `unsure` for the gate, unbound values and numbers), `unknown_key` (including variable keys, the same variable twice, and `7` versus `7.0`), not a list, partial list, and a non-attribute element.
