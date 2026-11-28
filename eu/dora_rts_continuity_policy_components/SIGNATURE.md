# SIGNATURE — eu/dora_rts_continuity_policy_components

This is the authoring plan for the later phases.

- The package layout is kept as scaffolded: kernel -> citations -> parameters -> dora_rts_continuity_policy_components -> queries -> fixtures -> package facade.
- Predicate prefix: `dora_rts_continuity_policy_components_`.
- Code style:
  - cut-free: no `!`, `->` or `*->`;
  - every query is deterministic, yielding exactly ONE solution;
  - ground verdicts are folded into clause heads, one clause per disjoint route;
  - defeaters are guarded with `once/1`.

## 1. Public query surface

### The called contract (scored)

- `rts_continuity_policy_components_duties_required(Profile, Result, Citations)`
- `rts_continuity_policy_components_duties_complete(Profile, Result, Citations)`
- `rts_continuity_policy_components_duties_outstanding(Profile, Result, Citations)`
- `dora_rts_continuity_policy_components_input_problems(Profile, Problems)`

### Facade

The facade names are kept from the scaffold.

- `decide_dora_rts_continuity_policy_components(Profile, dora_rts_continuity_policy_components_verdict(Status, Citations))` delegates to the complete query.
- `dora_rts_continuity_policy_components_status(Profile, Status)` is the same as `decide`, without the citations.

### Totality and determinism

- Every predicate yields exactly one solution for every term, including an unbound one.
- The input check never fails and never raises.
- No public predicate returns a float, a string or a record.

## 2. Verdict STATUS atoms

These replace the placeholders `required / permitted / not_applicable`.

### Final answers

- `required(Duties)`: from the required query. `Duties` is a non-empty list in duty order.
- `complete`, `incomplete`: from the complete query.
- `none_outstanding`, `outstanding(Duties)`: from the outstanding query. `Duties` is a non-empty list in duty order.
- `simplified_framework_entity`: from every query, when the gate is true.

### Status compounds

Every status compound has Citations `[]`.

- `indeterminate([Key])`: exactly one bare key. The bare atom `indeterminate` is never written.
- `needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)])`.
  - It may optionally be followed by one unscored `provenance(Clause, Citations)`.
  - `Pairs` are the `Key-Value` pairs present in the profile, in root_exports order.
- `input_problems(Problems)`, made of:
  - `duplicate_key(Key)`;
  - `wrong_type(Key)`;
  - `unknown_key(Key)`;
  - `wrong_type(profile)`.

### Result constructors

These are exported and never called as queries: `required/1`, `outstanding/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

### Facade vocabularies

- Eligibility facade (query type #2): labels `labels(complete, indeterminate, incomplete)`.
- Compliance facade (query type #13): verdict atoms `permitted`, `forbidden`, `simplified_framework_entity`.

## 3. Profile keys (29, root_exports and input_contract order)

There are no numeric keys and no date keys: reading (8) computes no hours, and reading (17) reads no date. The profile is read only through `profile_get/3`.

| # | Key | Type |
|---|---|---|
| 1 | `financial_entity_is_article_16_1_entity` | fact: `true` or `false` |
| 2 | `dora_entity_type` | entity_type enum, 29 atoms (listed below) |
| 3 | `continuity_policy_describes_objectives` | judgement |
| 4 | `continuity_policy_describes_scope_including_limitations_and_exclusions` | judgement |
| 5 | `continuity_policy_describes_timeframe` | judgement |
| 6 | `continuity_policy_describes_activation_and_deactivation_criteria` | judgement |
| 7 | `continuity_policy_provides_for_governance_and_organisation` | judgement |
| 8 | `continuity_policy_provides_for_alignment_on_failure_scenarios` | judgement |
| 9 | `continuity_policy_provides_for_alignment_on_recovery_objectives` | judgement |
| 10 | `continuity_policy_provides_for_severe_disruption_plans_and_risk_based_prioritisation` | judgement |
| 11 | `continuity_policy_provides_for_development_testing_and_review_of_response_and_recovery_plans` | judgement |
| 12 | `continuity_policy_provides_for_review_of_effectiveness` | judgement |
| 13 | `continuity_policy_aligned_to_communication_policy` | judgement |
| 14 | `continuity_policy_aligned_to_communication_and_crisis_communication_actions` | judgement |
| 15 | `central_counterparty_maximum_recovery_time_not_longer_than_two_hours` | judgement |
| 16 | `central_counterparty_policy_takes_into_account_external_links_and_interdependencies` | judgement |
| 17 | `central_counterparty_continuity_arrangements_based_on_disaster_scenarios` | judgement |
| 18 | `central_counterparty_identical_secondary_processing_site` | judgement |
| 19 | `central_counterparty_secondary_business_site` | judgement |
| 20 | `central_counterparty_need_for_additional_processing_sites_considered` | judgement |
| 21 | `central_counterparty_end_of_day_procedures_and_payments_completed` | judgement |
| 22 | `central_securities_depository_policy_takes_into_account_links_and_interdependencies` | judgement |
| 23 | `central_securities_depository_recovery_time_objective_not_longer_than_two_hours` | judgement |
| 24 | `trading_venue_trading_resumable_within_or_close_to_two_hours` | judgement |
| 25 | `trading_venue_data_loss_close_to_zero` | judgement |
| 26 | `crisis_communication_plans_in_place` | judgement |
| 27 | `communication_policies_for_internal_staff_and_external_stakeholders` | judgement |
| 28 | `staff_communication_policies_differentiate_between_staff` | judgement |
| 29 | `person_tasked_with_communication_strategy_and_public_and_media_function` | judgement |

- **judgement** = `true`, `false` or `unsure`.
- **fact** = `true` or `false`; `unsure` is `wrong_type`.

The entity_type enum has 29 atoms:

- credit_institution
- institution_exempted_pursuant_to_directive_2013_36
- payment_institution
- exempted_payment_institution
- account_information_service_provider
- electronic_money_institution
- exempted_electronic_money_institution
- investment_firm
- crypto_asset_service_provider
- issuer_of_asset_referenced_tokens
- central_securities_depository
- central_counterparty
- trading_venue
- trade_repository
- manager_of_alternative_investment_funds
- management_company
- data_reporting_service_provider
- insurance_undertaking
- reinsurance_undertaking
- insurance_intermediary
- reinsurance_intermediary
- ancillary_insurance_intermediary
- institution_for_occupational_retirement_provision
- credit_rating_agency
- administrator_of_critical_benchmarks
- crowdfunding_service_provider
- securitisation_repository
- ict_third_party_service_provider
- none_of_the_listed_types

Booleans are the atoms `true` and `false`, never Python booleans or strings. They are never pinned in verdict_vocabulary or root_exports.

## 4. Citation-key atoms (citations.clausal; canonical lexicon scheme)

The point keys of RTS Art 24(1):

- `eu_reg_2024_1774_art_24_1_a_i`
- `eu_reg_2024_1774_art_24_1_a_ii`
- `eu_reg_2024_1774_art_24_1_a_iii`
- `eu_reg_2024_1774_art_24_1_a_iv`
- `eu_reg_2024_1774_art_24_1_b_i`
- `eu_reg_2024_1774_art_24_1_b_ii_1`
- `eu_reg_2024_1774_art_24_1_b_ii_2`
- `eu_reg_2024_1774_art_24_1_b_iii`
- `eu_reg_2024_1774_art_24_1_b_iv`
- `eu_reg_2024_1774_art_24_1_b_v`
- `eu_reg_2024_1774_art_24_1_b_vi_1`
- `eu_reg_2024_1774_art_24_1_b_vi_2`

The point keys of RTS Art 24(2) to (4):

- `eu_reg_2024_1774_art_24_2_a`
- `eu_reg_2024_1774_art_24_2_b`
- `eu_reg_2024_1774_art_24_2_c_i`
- `eu_reg_2024_1774_art_24_2_c_ii`
- `eu_reg_2024_1774_art_24_2_c_iii`
- `eu_reg_2024_1774_art_24_2_c_iv`
- `eu_reg_2024_1774_art_24_3_a`
- `eu_reg_2024_1774_art_24_3_b`
- `eu_reg_2024_1774_art_24_4_a`
- `eu_reg_2024_1774_art_24_4_b`

The paragraph keys:

- `eu_reg_2024_1774_art_24_1`
- `eu_reg_2024_1774_art_24_2`
- `eu_reg_2024_1774_art_24_3`
- `eu_reg_2024_1774_art_24_4`
- `eu_reg_2022_2554_art_14_1`
- `eu_reg_2022_2554_art_14_2`
- `eu_reg_2022_2554_art_14_3`

The gate key: `eu_reg_2022_2554_art_16_1`.

No shortened citation atom is invented. The deferred provisions (DORA Art 4(1), Art 15, Art 15(d); RTS Arts 1 and 28) get no citation atom because no answer cites them. They are recorded only in NOTES.md and the manifest's deferred set.

THE FIXED CITATIONS (`dora_rts_continuity_policy_components_fixed_citations/1`) are the seven paragraph keys, wrapped in `cite/1`.

## 5. Public predicates

### The called contract

- `rts_continuity_policy_components_duties_required(Profile, Result, Citations)`: which duties apply.
  - Steps run R0, R-G1, R-G2, R1, R2.
  - It reads only the gate and the type, and never refers.
  - Citations: the paragraph of each listed duty. Cites RTS Art 24(1) to (4), DORA Art 14(1) to (3), and Art 16(1) for the gate.
- `rts_continuity_policy_components_duties_complete(Profile, Result, Citations)`: whether all applying duties are performed.
  - Steps run S0, S-G1, S-G2, S1, S2, S3, S4.
  - S1 is a failing duty, giving `incomplete` with the fixed seven.
  - S2 is no open duty that is not true, giving `complete` with the fixed seven.
  - S3 is an absent key that can still change the answer, filtered by BEHIND.
  - S4 is an unsure key that can still change the answer, which refers.
- `rts_continuity_policy_components_duties_outstanding(Profile, Result, Citations)`: the list of duties not performed.
  - Steps run M0, M-G1, M-G2, M1, M2, M3.
  - M1 is an absent key that can still change the list; a false key does not stop the query.
  - M2 is an unsure key of an open duty.
  - M3 gives `none_outstanding` (fixed seven) or `outstanding(List)`, citing each listed duty's citations, each written once.
- `dora_rts_continuity_policy_components_input_problems(Profile, Problems)`: the input check. See the input-check rules in section 6.

### Facade

- `decide_dora_rts_continuity_policy_components(Profile, Verdict)`: `Verdict = dora_rts_continuity_policy_components_verdict(Result, Citations)`. Result and Citations are those of the complete query (RTS Art 24; DORA Art 14; DORA Art 16(1)).
- `dora_rts_continuity_policy_components_status(Profile, Status)`: the Result of the complete query.
- `dora_rts_continuity_policy_components_checklist(Profile, Checklist)`: the justification for query type #7.
  - It is built with `assess/6` over the requirement ids of the duties that APPLY, using `labels(complete, indeterminate, incomplete)`.
  - Every `item(DutyAtom, Status, cite(PointKey))` carries cite provenance, met items included.
  - Gate true gives the single item `item(article_16_1_gate, unmet(simplified_framework_entity), cite(eu_reg_2022_2554_art_16_1))`.
  - It is an explanation only. The verdict comes from the limbs, never from assess.
- `dora_rts_continuity_policy_components_what_if(Profile, Key, Value, Verdict)`: overrides one key with `what_if/5` from `kit/query_combinators`, then decides with the closure `decide_dora_rts_continuity_policy_components`.
- `dora_rts_continuity_policy_components_compliance_check(Profile, Action, Verdict)`: query type #13.
  - Action is `adopt_policy_omitting(DutyAtom)` or `adopt_policy_including_all_applying_duties`.
  - It uses `compliance_check/7` from `kit/compliance_lib`.
  - The norms are each applying duty as an obligation: `nm(DutyAtom, obligatory)`.
  - Omitting an applying duty is `forbidden`; omitting a duty that does not apply is `permitted`.
  - Gate true gives `simplified_framework_entity`.
  - Type absent with a type duty gives `indeterminate([dora_entity_type])`.
- `dora_rts_continuity_policy_components_eligibility(Profile, Verdict)`: query type #2.
  - `Verdict = eligibility(Decision, Checklist)`, where Decision is in `{complete, incomplete, indeterminate, simplified_framework_entity}`.
  - The Checklist is the cited checklist above.
- `dora_rts_continuity_policy_components_fixture(Name, Profile)`: the fixtures. Named profiles cover:
  - `gate_true`, `gate_absent`;
  - `credit_institution_all_true`;
  - `central_counterparty_end_of_day_false`;
  - `central_securities_depository_unsure_recovery_time_objective`;
  - `trading_venue_type_absent_with_trading_venue_key_false`;
  - `always_duty_absent_type_absent`;
  - `duplicate_and_unknown_keys`;
  - `not_a_list`.

## 6. Slice: dora_rts_continuity_policy_components.clausal

The slice is self-contained for its legal concept. It owns its value facts, its derived logic, its per-rule tests, its checklist and its verdict.

### Statutory VALUE facts owned here

There is no shared constants file.

- **Duty table.**
  - It has 27 rows of `dora_rts_continuity_policy_components_duty(Position, DutyAtom, ProfileKey, Condition, Citations)`.
  - Position runs 1 to 27 in DUTY ORDER.
  - Condition is `always` or `entity_type(Atom)`, with Atom one of central_counterparty, central_securities_depository, trading_venue.
  - Citations is the list of `cite/1` terms from the duty table. The last element is the PARAGRAPH, and the first element is the referral citation.
  - Rows:
    - 1–12 are RTS Art 24(1) and `always`.
    - 13–19 are `entity_type(central_counterparty)`. Row 19 is end-of-day, with Citations `[cite(eu_reg_2024_1774_art_24_2)]` only.
    - 20–21 are `entity_type(central_securities_depository)`.
    - 22–23 are `entity_type(trading_venue)`.
    - 24–27 are DORA Art 14 and `always`.
- **Key order.** `dora_rts_continuity_policy_components_key_position(Key, Position)` gives positions 1 to 29, in root_exports order.
- **Key types.** `dora_rts_continuity_policy_components_key_type(Key, judgement|fact|entity_type)`.
- **Entity types.** `dora_rts_continuity_policy_components_entity_type_atom(Atom)`, 29 rows.
- **Fixed citations.** `dora_rts_continuity_policy_components_fixed_citations(List)`.
- **No numeric constant.** There is no `constant_value`: the figures of 2 hours and 'close to zero' are policy content judged by the caller (reading 8).

### Rules / requirements (derived predicates, cut-free, three-way disjoint clauses)

- `condition_state(Profile, Condition, State)`, with State in `holds | fails | open`.
  - `always` always holds.
  - `entity_type(Atom)` holds when the type is present and equal to Atom.
  - It fails when the type is present and different.
  - It is open when the type is absent.
- `duty_applies/2`: the condition holds.
- `duty_open/2`: the condition does not fail.
- `duty_fails/2`: the duty applies and its key is `false`.
- `key_state(Profile, Key, State)`, with State in `true | false | unsure | absent`.
  - It calls `profile_get/3` for presence and value; absence is tested with `profile_lacks/2`.
- **Gate as a defeater.**
  - `gate_defeats(Profile)` is `once(profile_get(Profile, financial_entity_is_article_16_1_entity, true))`.
  - Every duty is defeasible: `not_defeated(DutyAtom, Profile, gate_defeater)` from formalize_lib, with the defeater guarded by `once/1`.
- **Complete query, S3 predicates.**
  - `key_can_change_complete/2`:
    - (a) the key of an open duty D, where no other duty with a false key has D's condition;
    - (b) `dora_entity_type`, when some type-duty key is not true.
  - `key_decides_alone/2`: the key of an applying duty, or the type when some type-duty key is false.
  - `key_behind/3`: Y decides alone and X does not.
  - `first_named_key/3`: the minimum Position among candidates that are not behind any other candidate. It is computed with findall plus a min over positions, never with a cut.
- **Outstanding query.** `key_can_change_list/2`: the key of an open duty, or the type when some type-duty key is not true.
- **Referral.**
  - `referral_citation(Key, Citation)` is the first citation of the duty's row.
  - `inputs_relied_on_pairs(Profile, Pairs)` gives every present `Key-Value` pair, in key_position order.
- **Input check.**
  - It has an attribute-list well-formedness guard: no unbound, partial or non-attribute element; any failure gives `[wrong_type(profile)]`.
  - It then walks the 29 contract keys: `duplicate_key` first (values unread), else `wrong_type`. Values are compared with `==` against the allowed atoms, so an unbound value is `wrong_type`.
  - It then gives `unknown_key` for non-contract keys, in first-occurrence order, with key identity by `==`. Distinct variables are distinct keys; `7` and `7.0` are distinct keys.
- **Requirement predicate for assess/6.**
  - `dora_rts_continuity_policy_components_requirement(DutyAtom, Profile, Status, Citation)` has exactly three clauses: met when the key is true, `unmet(...)` when false, `unknown([Key])` when unsure or absent.
  - Citation is the duty's first cite.
  - It is built on `check_tri/4`.

### Verdict atoms of this slice

- `required/1`
- `complete`
- `incomplete`
- `none_outstanding`
- `outstanding/1`
- `simplified_framework_entity`
- `indeterminate/1`
- `needs_legal_review/2`
- `input_problems/1`

### Per-rule tests

The tests are in `tests/`, across seven modes:

1. load
2. per-duty unit tests
3. limbs, one test per step
4. input check
5. counting: `findall` + `length/2` == 1 for every query and fixture
6. properties via `validate_props`: `prop_totality`, `prop_determinism`, `prop_citation_complete`, `prop_missing_key_coverage`
7. mutations

Key cases:

- A CCP with an always-duty absent and type absent, where a CCP key is false, names `dora_entity_type`.
- The same case with no false type key names the first always-duty key.
- A false key with others absent gives `incomplete` in the complete query and `indeterminate` in the outstanding query.
- The unsure and absent precedence.
- `ict_third_party_service_provider` is answered like any type.
- Every negative test is paired with a positive test over the same case.

### Shared with other slices (kernel.clausal)

There is only one determination slice, so no domain predicate is shared. kernel.clausal stays the floor and only re-exports the formalize_lib profile accessors that the slice and the queries both use. The duty table stays in the slice.

## 7. Planned reuse (manifest `uses:`)

- **formalize_lib**:
  - profile access: `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_keys/2`;
  - list helpers: `memberd/2`, `not_member/2`;
  - checklist engine: `check_tri/4`, `assess/6`, `eval_requirements/4`, `not_defeated/3`, `item/3`, `labels/3`, `assessment/3`, `unmet/1`, `unknown/1`;
  - helpers: `int_min/3`, `has_unmet/1`, `has_unknown/1`.
- **kit/compliance_lib**: `compliance_check/7`, `nm/2`, `verdict/5`, for query type #13.
- **kit/query_combinators**: `what_if/5`, for the facade what_if.
- **validate_props**: `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1`, in tests only.
- **Not used, with reasons**:
  - kit/deadline_lib, date_time and rolling_window: no date or period is computed (readings 8 and 17).
  - currency_vocab, vat_category and country: not relevant.
- **Family backbone (`_common`, deontic)**: none is imported.
  - NOTES.md records it as a candidate kit module (`duty_table_lib`).
