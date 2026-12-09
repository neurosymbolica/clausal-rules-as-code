# SIGNATURE — eu/dora_tlpt

## Public query surface

The public query surface is the six contract predicates plus the scaffold facade.

**The facade:**
- `decide_dora_tlpt(Profile, dora_tlpt_verdict(Status, Citations))` and `dora_tlpt_status(Profile, Status)` give the eligibility-style answer on the TLPT DUTY. `Status` and `Citations` are exactly the `RESULT` and `CITATIONS` of `tlpt_duty/3`.
- `dora_tlpt_checklist/2` is the cited justification.
- `dora_tlpt_what_if/4` re-decides the duty with one key overridden.
- `dora_tlpt_compliance_check/3` answers query type #13.

**The profile.** `Profile` is an attribute list `[attribute(Key, Value), ...]` of the 29 keys below. It is read only with `formalize_lib:profile_get/3`, and only after the input check returns `[]`. There are no dates.

**Figures** are non-negative integers:
- whole euro, rounded up, suffix `_eur`;
- or whole basis points, rounded up, suffix `_basis_points`.

Floats are `wrong_type`. All thresholds are integer `constant_value`s owned by the slice `dora_tlpt.clausal` and read with `#Name`.

**Totality and determinism.**
- Every public predicate yields EXACTLY ONE solution for every term, `Profile` unbound included.
- The input check never fails and never raises.
- Steps are mutually exclusive clauses; there is no `!`, no `->` and no `*->`.
- Ground result constants are folded into clause heads (C17).

## Verdict status atoms

These replace the scaffold placeholders `eligible` / `ineligible`.

**`tlpt_identification_basis`:**
- `excluded_from_tlpt(article_16_1_entity)`
- `excluded_from_tlpt(microenterprise)`
- `listed_for_tlpt(POINT)`, where `POINT` is one of `point_a`, `point_b`, `point_c`, `point_d`, `point_e`, `point_f`, `point_g`
- `not_listed_for_tlpt`

**`tlpt_duty`** (this is also the facade `Status`):
- `no_tlpt_duty(article_16_1_entity)`
- `no_tlpt_duty(microenterprise)`
- `no_tlpt_duty(not_identified)`
- `tlpt_required(at_least_every_three_years)`
- `tlpt_required(frequency_set_by_competent_authority)`

**`tlpt_tester_requirements_required`:**
- `required(DUTIES)`

**`tlpt_tester_requirements_complete`:**
- `complete`
- `incomplete`

**`tlpt_tester_requirements_outstanding`:**
- `none_outstanding`
- `outstanding(DUTIES)`

**Status compounds:**
- `indeterminate([KEY])` (exactly one key; the bare atom `indeterminate` is never written).
- `input_problems(PROBLEMS)`, where `PROBLEMS` holds `duplicate_key(KEY)`, `wrong_type(KEY)` and `unknown_key(KEY)` terms.
- `needs_legal_review(open_textured(INPUT, cite(CITATION)), [inputs_relied_on(PAIRS)])`. This arises ONLY in the complete and outstanding queries.

**The nine duty atoms, in DUTY ORDER:**
1. `use_testers_of_highest_suitability_and_reputability`
2. `use_testers_with_capabilities_and_specific_expertise`
3. `use_testers_certified_or_adhering_to_codes_of_conduct`
4. `use_testers_providing_independent_assurance_or_audit_report`
5. `use_testers_covered_by_professional_indemnity_insurances`
6. `obtain_approval_for_use_of_internal_testers`
7. `have_resources_and_conflicts_of_interest_verified_by_competent_authority`
8. `use_external_threat_intelligence_provider`
9. `ensure_contracts_with_external_testers_protect_tlpt_results`

**Compliance-check verdict atoms (facade, #13):**
- `permitted`
- `not_permitted`
- or the status compound passed through.

**Result constructors** (exported, never called as queries): `excluded_from_tlpt/1`, `listed_for_tlpt/1`, `no_tlpt_duty/1`, `tlpt_required/1`, `required/1`, `outstanding/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

## Profile keys

These are listed in root_exports and input_contract order. Here `boolean` means the atoms `true` / `false`, and `judgement` means `true` / `false` / `unsure`.

| # | key | type | provision |
|---|-----|------|-----------|
| 1 | `financial_entity_is_article_16_1_entity` | boolean | DORA Art 26(1) |
| 2 | `financial_entity_is_microenterprise` | boolean | DORA Art 26(1) |
| 3 | `dora_entity_type` | one of the 28 shared type atoms or `none_of_the_listed_types` | RTS Art 2(2) |
| 4 | `credit_institution_is_or_is_part_of_g_sii_or_o_sii` | boolean | RTS Art 2(2)(a) |
| 5 | `payment_transactions_total_value_eur_first_preceding_calendar_year` | non_negative_integer (EUR) | RTS Art 2(2)(b), (c) |
| 6 | `payment_transactions_total_value_eur_second_preceding_calendar_year` | non_negative_integer (EUR) | RTS Art 2(2)(b), (c) |
| 7 | `outstanding_electronic_money_eur_first_preceding_calendar_year` | non_negative_integer (EUR) | RTS Art 2(2)(c) |
| 8 | `outstanding_electronic_money_eur_second_preceding_calendar_year` | non_negative_integer (EUR) | RTS Art 2(2)(c) |
| 9 | `trading_venue_has_electronic_trading_system` | boolean | RTS Art 2(2)(f) |
| 10 | `trading_venue_has_highest_national_turnover_share_in_both_preceding_years` | boolean | RTS Art 2(2)(f)(i) |
| 11 | `trading_venue_union_turnover_share_exceeds_5_percent_in_both_preceding_years` | boolean | RTS Art 2(2)(f)(ii) |
| 12 | `insurance_undertaking_activities` | `life_only` / `life_and_non_life` / `non_life_only` | RTS Art 2(2)(g)(iii) |
| 13 | `gross_written_premium_eur` | non_negative_integer (EUR) | RTS Art 2(2)(g) |
| 14 | `technical_provisions_eur` | non_negative_integer (EUR) | RTS Art 2(2)(g) |
| 15 | `total_assets_share_of_member_state_insurance_sector_basis_points` | non_negative_integer (bp) | RTS Art 2(2)(g) |
| 16 | `identified_by_tlpt_authority_as_required_to_perform_tlpt` | boolean | DORA Art 26(1), (8) |
| 17 | `tlpt_frequency_changed_by_competent_authority` | boolean | DORA Art 26(1), second sentence |
| 18 | `tlpt_tester_kind` | `external_testers` / `internal_testers` | DORA Art 27(2), (3) |
| 19 | `testers_are_of_highest_suitability_and_reputability` | judgement | DORA Art 27(1)(a) |
| 20 | `testers_possess_capabilities_and_demonstrate_specific_expertise` | judgement | DORA Art 27(1)(b) |
| 21 | `testers_are_certified_by_accreditation_body_in_member_state` | boolean | DORA Art 27(1)(c) |
| 22 | `testers_adhere_to_formal_codes_of_conduct_or_ethical_frameworks` | boolean | DORA Art 27(1)(c) |
| 23 | `testers_provided_independent_assurance_or_audit_report` | boolean | DORA Art 27(1)(d) |
| 24 | `testers_are_duly_and_fully_covered_by_professional_indemnity_insurances` | judgement | DORA Art 27(1)(e) |
| 25 | `use_of_internal_testers_approved_by_authority` | boolean | DORA Art 27(2)(a) |
| 26 | `competent_authority_verified_resources_and_avoidance_of_conflicts_of_interest` | boolean | DORA Art 27(2)(b) |
| 27 | `threat_intelligence_provider_is_external_to_financial_entity` | boolean | DORA Art 27(2)(c) |
| 28 | `contracts_with_external_testers_require_sound_management_of_tlpt_results` | judgement | DORA Art 27(3) |
| 29 | `contracts_with_external_testers_require_that_processing_of_tlpt_results_creates_no_risks` | judgement | DORA Art 27(3) |

**THE SHARED TYPE SET** (28 atoms, in order): `credit_institution`, `institution_exempted_pursuant_to_directive_2013_36`, `payment_institution`, `exempted_payment_institution`, `account_information_service_provider`, `electronic_money_institution`, `exempted_electronic_money_institution`, `investment_firm`, `crypto_asset_service_provider`, `issuer_of_asset_referenced_tokens`, `central_securities_depository`, `central_counterparty`, `trading_venue`, `trade_repository`, `manager_of_alternative_investment_funds`, `management_company`, `data_reporting_service_provider`, `insurance_undertaking`, `reinsurance_undertaking`, `insurance_intermediary`, `reinsurance_intermediary`, `ancillary_insurance_intermediary`, `institution_for_occupational_retirement_provision`, `credit_rating_agency`, `administrator_of_critical_benchmarks`, `crowdfunding_service_provider`, `securitisation_repository`, `ict_third_party_service_provider`. Outside the set is the atom `none_of_the_listed_types`.

The atoms `true` and `false` are never pinned in `verdict_vocabulary` or `root_exports`. No attested wrapper is used (ruling 2).

## Citation keys

These are canonical lexicon keys, always written as `cite(KEY)`. No shortened forms are used.

**DORA Art 26:**
- `eu_reg_2022_2554_art_26_1` — DORA Art 26(1)
- `eu_reg_2022_2554_art_26_8` — DORA Art 26(8), third subparagraph, (a) to (c)

**TLPT RTS Art 2:**
- `eu_reg_2025_1190_art_2_1` — RTS Art 2(1)
- `eu_reg_2025_1190_art_2_2` — RTS Art 2(2), lead words
- `eu_reg_2025_1190_art_2_2_a` to `eu_reg_2025_1190_art_2_2_g` — RTS Art 2(2), points (a) to (g). Point (g) also covers THE SECOND LIST and the closing words.

**DORA Art 27:**
- `eu_reg_2022_2554_art_27_1` — paragraph 1
- `eu_reg_2022_2554_art_27_1_a` to `eu_reg_2022_2554_art_27_1_e` — points (a) to (e) of paragraph 1
- `eu_reg_2022_2554_art_27_2` — paragraph 2
- `eu_reg_2022_2554_art_27_2_a` to `eu_reg_2022_2554_art_27_2_c` — points (a) to (c) of paragraph 2
- `eu_reg_2022_2554_art_27_3` — paragraph 3

## Public predicates

**The six contract predicates:**
- `tlpt_identification_basis(Profile, Result, Citations)`: carve-outs, then type, then the point of RTS Art 2(2), by steps (A0) to (A8). Cites Art 26(1) / Art 2(2) plus the point / Art 26(8), Art 2(1) and Art 2(2).
- `tlpt_duty(Profile, Result, Citations)`: the Art 26(1) duty and its frequency, by steps (B0) to (B8). Cites Art 26(1), plus Art 26(8) for `not_identified` and for `tlpt_required`.
- `dora_tlpt_input_problems(Profile, Problems)`: THE INPUT CHECK.
  - Problems are listed in contract key order: `duplicate_key`, otherwise `wrong_type`. Then `unknown_key` follows, in first-occurrence order, by `==`.
  - A malformed profile gives `[wrong_type(profile)]`.
- `tlpt_tester_requirements_required(Profile, Result, Citations)`: the Art 27 duties for the stated kind, by steps (D0) to (D2). Cites the point key of each listed duty and its paragraph key.
- `tlpt_tester_requirements_complete(Profile, Result, Citations)`: steps (E0) to (E4). Cites Art 27(1), (2) and (3) for both final answers.
- `tlpt_tester_requirements_outstanding(Profile, Result, Citations)`: steps (F0) to (F3).
  - `none_outstanding` cites Art 27(1), (2) and (3).
  - `outstanding(DUTIES)` cites the point key of each failed duty and its paragraph key.

**The facade predicates:**
- `decide_dora_tlpt(Profile, Verdict)`: `Verdict = dora_tlpt_verdict(Result, Citations)`, from `tlpt_duty/3`. Query type #2; DORA Art 26(1), (8).
- `dora_tlpt_status(Profile, Status)`: `Status` is the `Result` of `tlpt_duty/3`. DORA Art 26(1).
- `dora_tlpt_checklist(Profile, Checklist)`: query type #7.
  - Built with `formalize_lib:eval_requirements/4` over the injected `dora_tlpt_requirement/4`.
  - The three Art 26(1) conditions come first:
    - `not_article_16_1_entity`: `check_false`, `cite(eu_reg_2022_2554_art_26_1)`;
    - `not_microenterprise`: `check_false`, `cite(eu_reg_2022_2554_art_26_1)`;
    - `identified_by_tlpt_authority`: `check_true`, `cite(eu_reg_2022_2554_art_26_8)`.
  - The nine tester duties follow, each an `item(Duty, Status, cite(PointKey))`:
    - duties 1, 2 and 5 use `check_tri`;
    - duty 3 uses `or_status`;
    - duty 9 uses `and_status`;
    - a duty that does not apply to the stated kind has status `inapplicable`.
  - Each item carries its `cite(...)`; met items do too.
- `dora_tlpt_what_if(Profile, Key, Value, Result)`: `formalize_lib:profile_set/3` replaces `attribute(Key, _)` with `attribute(Key, Value)`, then `dora_tlpt_status/2` runs. The result can be `input_problems` if `Value` is ill-typed. DORA Art 26(1).
- `dora_tlpt_compliance_check(Profile, Action, Verdict)`: query type #13. It answers one solution per call.
  - `Action` `use_testers_for_tlpt`:
    - `permitted` when the tester requirements are `complete`;
    - `not_permitted` when they are `incomplete`;
    - otherwise the status compound;
    - DORA Art 27(1) to (3).
  - `Action` `omit_tlpt`:
    - `permitted` on `no_tlpt_duty(_)`;
    - `not_permitted` on `tlpt_required(_)`;
    - otherwise the status compound;
    - DORA Art 26(1).
  - Any other `Action` gives `input_problems([unknown_key(Action)])`.
- `dora_tlpt_fixture(Name, Profile)`: the named fixtures, which the tests and evals use.

## Package layout

The layout is unchanged: kernel, citations, parameters, `dora_tlpt`, queries, fixtures, package facade.

- **`kernel.clausal`** is the shared floor. It holds only generic predicates that more than one module calls:
  - `dora_tlpt_identical_member(Term, List)`, membership by `==`;
  - `dora_tlpt_attribute_list(Profile)`, the well-formedness test: a proper list of `attribute(_, _)` with no unbound element and no partial tail;
  - `dora_tlpt_non_negative_integer(Value)`: `integer(Value)` and `Value >= 0`, so floats are rejected;
  - `dora_tlpt_first_in_order(Order, Candidates, First)`.
  - These are used by the slice, by queries (the facade guards) and by fixtures (sanity checks).
- **`citations.clausal`** holds `citation_vocabulary` with the 21 keys above, together with their unit ids.
- **`parameters.clausal`** holds NO statutory figure. The value facts live in the slice, so this file keeps only its scaffold role: re-export or metadata, no `constant_value`.
- **`queries.clausal`** holds the facade: `decide`, `status`, `checklist`, `what_if` and `compliance_check`.
- **`fixtures.clausal`** holds `dora_tlpt_fixture/2`.
- **The package facade** re-exports the six contract predicates, the facade predicates and the result constructors.

## Determination slice — dora_tlpt.clausal

The slice is self-contained for the TLPT identification, the duty and the Art 27 tester requirements.

### Value facts owned (constant_value, read with #Name)

**Thresholds:**
- `point_b_payment_transactions_threshold_eur` = 150000000000 (RTS Art 2(2)(b))
- `point_c_payment_transactions_threshold_eur` = 150000000000 (RTS Art 2(2)(c))
- `point_c_outstanding_electronic_money_threshold_eur` = 40000000000 (RTS Art 2(2)(c))
- `point_g_subset_gross_written_premium_threshold_eur` = 1500000000 (RTS Art 2(2)(g)(i))
- `point_g_subset_technical_provisions_threshold_eur` = 10000000000 (RTS Art 2(2)(g)(ii))
- `point_g_subset_total_assets_share_threshold_basis_points` = 350 (RTS Art 2(2)(g)(iii))
- `point_g_second_list_gross_written_premium_threshold_eur` = 3000000000 (RTS Art 2(2), closing criterion (a))
- `point_g_second_list_technical_provisions_threshold_eur` = 30000000000 (RTS Art 2(2), closing criterion (b))
- `point_g_second_list_total_assets_share_threshold_basis_points` = 1000 (RTS Art 2(2), closing criterion (c))

Every comparison is strict, `Figure > #Threshold`.

**Tables** (facts in the slice):
- `dora_tlpt_contract_key(Position, Key, Type)`: the 29 rows, positions 1 to 29. `Type` is one of `boolean`, `judgement`, `non_negative_integer`, `entity_type`, `insurance_activities`, `tester_kind`.
- `dora_tlpt_entity_type_atom(Atom)`: the 28 shared atoms plus `none_of_the_listed_types`.
- `dora_tlpt_insurance_activities_atom(Atom)`: `life_only`, `life_and_non_life`, `non_life_only`.
- `dora_tlpt_tester_kind_atom(Atom)`: `external_testers`, `internal_testers`.
- `dora_tlpt_list_point(Type, Point, PointKeys)`: the eight rows of THE LIST TABLE, with keys in root_exports order. For example, `insurance_undertaking` has `[insurance_undertaking_activities, gross_written_premium_eur, technical_provisions_eur, total_assets_share_of_member_state_insurance_sector_basis_points]`, and `reinsurance_undertaking` has the same list without the activities key. `central_securities_depository` and `central_counterparty` have `[]`.
- `dora_tlpt_point_citation(Point, CitationKey)`: 7 rows.
- `dora_tlpt_figure_thresholds(Key, Thresholds)`: the thresholds each figure is compared with, which give the completion representatives `{0} ∪ {T, T+1}`.
- `dora_tlpt_tester_duty(Order, Duty, PointCitation, ParagraphCitation, Keys, Join, AppliesTo)`: the 9 rows.
  - `Join` is `single`, `any_of` (duty 3) or `all_of` (duty 9).
  - `AppliesTo` is `both`, `internal_testers` or `external_testers`.
  - For duty 9, `ParagraphCitation` is `eu_reg_2022_2554_art_27_3` and `PointCitation` is the same key, so it is written once.
- `dora_tlpt_referral_citation(JudgementKey, CitationKey)`: 5 rows.

### Rules / requirements

**R1 Input check** (`dora_tlpt_input_problems/2`).
- A malformed profile gives `[wrong_type(profile)]`.
- Otherwise, for each contract key in position order:
  - more than one occurrence by `==` gives `duplicate_key(Key)`;
  - otherwise, a single value outside its type (an unbound value included) gives `wrong_type(Key)`;
  - otherwise nothing is listed.
- Then `unknown_key(Key)` is given for each distinct (by `==`) non-contract key, in first-occurrence order. Its value is never inspected.
- Exactly one solution: the clauses are guarded by `dora_tlpt_attribute_list/1` and its negation.

**R2 Point met** (`dora_tlpt_point_met(Type, Assignment)` and `dora_tlpt_point_not_met/2`). These are evaluated on a full assignment of the point's keys:
- (a) `true`;
- (b) both years above the threshold;
- (c) each year, payments OR e-money above the threshold;
- (d) and (e) always met;
- (f) electronic system AND (national OR Union share);
- (g) IN THE SUBSET AND ON THE SECOND LIST, with (g)(iii) only for an insurance undertaking whose activities are `life_only` or `life_and_non_life`.

**R3 Completion engine** (local; see the NOTES reuse note). For a set of absent keys and an outcome closure it provides:
- `dora_tlpt_completions/3`;
- `dora_tlpt_settled/3`, which gives the outcome or `unsettled`;
- `dora_tlpt_can_still_change/4`;
- `dora_tlpt_decides_alone/4`;
- `dora_tlpt_key_named/4`: the first key in root_exports order among the changers that are not BEHIND a decides-alone changer.

It is finite: booleans and judgements range over `true` / `false`, enumerations over their atoms, figures over their representatives. It is deterministic: `findall` plus `dora_tlpt_first_in_order`.

**R4 `tlpt_identification_basis`**, steps (A0) to (A8), as mutually exclusive clauses:
- (A0) problems;
- (A1) to (A4) the carve-outs, with Article 16(1) first;
- (A5) type absent;
- (A6) the type has no `dora_tlpt_list_point`;
- (A7) unsettled: the key named;
- (A8) settled, met or not met.

The present point keys keep their values. Keys outside the type's point are never read.

**R5 `tlpt_duty`**, steps (B0) to (B8):
- (B0) problems;
- (B1) to (B4) the carve-outs;
- (B5) identified `false`;
- (B6) identified absent;
- (B7) frequency absent;
- (B8) frequency `true` or `false`.

**R6 Duty state** (`dora_tlpt_duty_state(Profile, Duty, State)`, with `State` one of `met`, `failed`, `open`):
- single-key duties: `true` is met, `false` is failed, and absent or `unsure` is open;
- duty 3 (OR): any `true` is met, both `false` is failed, otherwise open;
- duty 9 (AND): any `false` is failed, both `true` is met, otherwise open.

**R7 `tlpt_tester_requirements_required`**, steps (D0) to (D2). The DUTIES list comes from the duty table filtered by `AppliesTo`, in Order.

**R8 `tlpt_tester_requirements_complete`**, steps (E0) to (E4):
- (E1) and (E2) as stated in the limbs;
- (E3) the key named, via R3 with the complete-outcome closure over the absent tester keys and the unsure judgements;
- (E4) the first unsure judgement, in root_exports order, that can still change the answer, giving `open_textured(Key, cite(Referral))` with `PAIRS` = the present tester keys in root_exports order.

**R9 `tlpt_tester_requirements_outstanding`**, steps (F0) to (F3):
- (F1) the final list of failed applicable duties (with the kind absent: the failed paragraph 1 duties), with the citations rule;
- (F2) the first absent changer in root_exports order;
- (F3) the referral, as in (E4).

**R10 Consistency property** (tests). The (E1)/(E2) and (F1) guards hold exactly when R3 reports the query SETTLED. This is checked exhaustively over the tester-key space with `validate_props:prop_consistency` and `prop_determinism`.

### Verdict atoms produced by the slice

The slice produces every atom and compound of the section *Verdict status atoms* except the facade's `permitted` / `not_permitted`.

### Predicates shared with another slice

There is no other determination slice. The only shared floor is `kernel.clausal`:
- `dora_tlpt_identical_member/2`
- `dora_tlpt_attribute_list/1`
- `dora_tlpt_non_negative_integer/1`
- `dora_tlpt_first_in_order/3`

The queries facade and the fixtures also need them. Nothing statutory sits in the kernel.

### Per-rule tests (seven test modes)

- **Unit tests**, one per step (A0) to (A8), (B0) to (B8), (D0) to (D2), (E0) to (E4) and (F0) to (F3). Each negative test is paired with a positive test over the same case.
- **Boundary tests** at T and T+1 for every threshold, using `prop_boundary_coverage`.
- **Missing-key coverage**, using `prop_missing_key_coverage`. This includes:
  - Article 16(1) absent with microenterprise `true`;
  - identified absent with frequency absent;
  - a paragraph 1 key absent with the kind absent.
- **Input-check tests:**
  - duplicates with unequal values;
  - unbound keys, one variable used twice and two distinct variables;
  - floats `1500000000.0`, negative integers and `unsure` for crisp keys;
  - a partial list, an unbound profile, and a non-attribute element.
- **Determinism:** `findall` and `length(Solutions, 1)` for every public predicate, through `prop_totality` and `prop_determinism`.
- **Citation completeness:** `prop_citation_complete` against `citation_vocabulary`.
- **Monotonicity:** `prop_monotone`. Raising a figure never turns `listed_for_tlpt` into `not_listed_for_tlpt`.

## Planned reuse (manifest `uses:`)

**Used:**
- `formalize_lib`:
  - `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3`, `profile_keys/2`;
  - `check_true/4`, `check_false/4`, `check_tri/4`, `or_status/2`, `and_status/2`;
  - `eval_requirements/4`, `item/3`, `unmet/1`, `unknown/1`;
  - `missing_keys/3`, `all_present/2`.
- `validate_props`:
  - `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_consistency/4`, `prop_citation_complete/3`, `prop_boundary_coverage/2`, `prop_missing_key_coverage/3`, `prop_monotone/5`.
- `currency_vocab`: the atom `eur` is used in the unit notes of figure keys. No import is needed.
- `list_item`: a built-in, used for positional reads of the key table where needed.

**Not used** (and why):
- `ratio_bps/4`: the share is a caller figure, not computed.
- `kit.deadline_lib` and `date_time`: no dates are read (Q4, Q17).
- `kit.compliance_lib`: each action has a single norm, so there is no modality conflict to resolve. The #13 check is a thin local mapping over the contract queries.
- `kit.query_combinators` (`what_if/5`): its `override_key` acts on dicts, but the profile is an attribute list. `what_if` is built with `profile_set/3` instead.
- `kit.rolling_window`, `country`, `vat_category`.

**New local candidate for the kit:** the completion / settledness / key-named engine (R3).
