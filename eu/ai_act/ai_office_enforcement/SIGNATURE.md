# SIGNATURE — eu/ai_act/ai_office_enforcement

## Public query surface

### The thirteen contract queries

Each query has the shape `QUERY(Profile, AssessmentDate, Result, Citations)` and gives exactly one solution. There is no BASIS argument.

- `Profile` is an attribute list `[attribute(Key, Value), ...]`, read only with `profile_get/3`.
- `AssessmentDate` is `date(Year, Month, Day)` with integers, a real calendar day, Year from 1 to 9999.
- `Result` is one result atom of the query, or one status compound itself (no list or wrapper around it):
  - `indeterminate([Key])`;
  - `needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)])`;
  - `input_problems(Problems)`.
- `Citations` is a flat set-like list of `cite(CitationKey)`. It is `[]` when the answer is not final.

### Precedence inside every query

1. Step (0): the profile problems, then `wrong_type(assessment_date)`, give `input_problems(Problems)`.
2. Step (1): a date before 2 August 2026 gives `not_applicable_on_date`.
3. Otherwise THE STATUS RULE runs over completions of THE QUERY'S KEYS:
   - S1, settled: the ladder answer.
   - S2, missing key: `indeterminate([FirstMatteringAbsentKeyNotBehindAnother])`.
   - S3, referral: `needs_legal_review` on the first mattering unsure judgement.

### Constructors

The result constructors are exported and never called as queries:
`date/3`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

### Totality and determinism

- Every query yields one solution for every term, through step (0).
- The input check never fails and never raises.
- No figure is imported from a sibling order. Art 99 amounts belong to the order penalties and are not used.

## Verdict STATUS atoms (replace the placeholders `required / permitted / not_applicable`)

The atom common to every query is `not_applicable_on_date`.

| Query | Result atoms |
|---|---|
| (A) `information_request_content/4` | `request_does_not_state_what_article_75a_3_requires`, `request_content_complete_and_copy_still_to_be_sent`, `request_meets_article_75a_3` |
| (B) `inspection_information/4` | `provider_not_informed_as_article_75a_4_requires`, `prior_information_of_the_market_surveillance_authority_missing`, `inspection_information_duties_met` |
| (C) `inspection_power/4` | `officials_may_enter`, `no_power_to_enter_under_article_75a_4_a`, `officials_may_examine`, `no_power_to_examine_under_article_75a_4_b`, `officials_may_take_or_obtain_copies_or_extracts`, `officials_may_ask_for_explanations_and_record_the_answers`, `no_power_to_ask_under_article_75a_4_d`, `officials_may_seal`, `no_power_to_seal_under_article_75a_4_e` |
| (D) `investigation_step/4` | `operator_to_be_notified_of_the_investigation`, `notification_duty_under_article_75a_2_met`, `may_adopt_a_decision_to_start_an_investigation`, `no_investigation_decision_under_article_75a_2` |
| (E) `commitments_decision/4` | `no_commitments_to_decide_on`, `commitments_to_be_rejected_in_a_reasoned_decision`, `commitments_may_be_made_binding_by_decision` |
| (F) `commitment_proceedings_reopening/4` | `no_commitment_decision_to_reopen`, `may_reopen_the_proceedings`, `no_ground_to_reopen_under_article_75b` |
| (G) `non_compliance_procedure/4` | `proceeding_to_be_closed_by_decision`, `preliminary_findings_to_be_communicated_first`, `preliminary_findings_to_explain_the_measures`, `non_compliance_decision_to_be_adopted` |
| (H) `measures_description_duty/4` | `no_measures_ordered_in_the_decision`, `description_of_the_measures_taken_now_due`, `description_due_upon_implementation_of_the_measures` |
| (I) `fine_tier/4` | `subject_to_administrative_fines_as_referred_to_in_article_99_5`, `subject_to_administrative_fines_as_referred_to_in_article_99_4` |
| (J) `periodic_penalty_payment/4` | `no_periodic_penalty_payment_under_article_75c_5`, `periodic_penalty_payment_may_be_imposed` |
| (K) `limitation_period_start/4` | `five_years_from_the_day_the_infringement_is_committed`, `five_years_from_the_day_the_infringement_ceases`, `five_years_from_the_day_the_decision_becomes_final` |
| (L) `file_access/4` | `access_under_the_terms_of_a_negotiated_disclosure`, `not_covered_by_the_right_of_access_to_the_file` |
| (M) `decision_publication/4` | `no_publication_duty_under_article_75d_4`, `publication_states_what_article_75d_4_requires`, `publication_does_not_state_what_article_75d_4_requires` |

Checklist item status vocabulary (from `formalize_lib`): `met`, `unmet(Reason)`, `unknown(Keys)`.

## Profile keys (forty, in root_exports / input_contract order)

The key list order is load-bearing. It is the decision order, the input-check order and the PAIRS order.

| # | Key | Type |
|---|---|---|
| 1 | `information_request_form` | enum: `simple_request`, `request_by_decision` |
| 2 | `request_states_the_legal_basis` | boolean |
| 3 | `request_states_the_purpose` | boolean |
| 4 | `request_specifies_the_information_required` | boolean |
| 5 | `request_sets_the_period_for_providing_the_information` | boolean |
| 6 | `request_indicates_that_a_reply_is_voluntary_but_must_be_correct_and_not_misleading` | boolean |
| 7 | `request_indicates_the_fines_of_article_99_5` | boolean |
| 8 | `request_indicates_the_right_of_review_by_the_court_of_justice` | boolean |
| 9 | `copy_of_the_request_sent_to_the_market_surveillance_authority` | boolean |
| 10 | `provider_informed_of_the_subject_matter_and_purpose_of_the_investigation` | boolean |
| 11 | `provider_informed_of_the_relevant_fines_of_article_99_5` | boolean |
| 12 | `provider_informed_of_the_right_of_review_by_the_court_of_justice` | boolean |
| 13 | `market_surveillance_authority_informed_before_the_inspection` | boolean |
| 14 | `inspection_act` | enum: `enter_premises_land_or_property`, `examine_books_data_and_other_material`, `take_or_obtain_copies_or_extracts`, `ask_for_explanations_and_record_the_answers`, `seal_premises_books_or_records` |
| 15 | `premises_land_or_property_of_the_operator_concerned_located_in_the_union` | boolean |
| 16 | `material_relevant_to_the_execution_of_the_officials_tasks` | judgement |
| 17 | `person_asked_is_subject_to_the_inspection_or_its_representative_or_staff` | boolean |
| 18 | `explanations_relate_to_the_subject_matter_and_purpose_of_the_inspection` | judgement |
| 19 | `sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection` | judgement |
| 20 | `investigation_started` | boolean |
| 21 | `operator_notified_of_the_investigation` | boolean |
| 22 | `reasonable_grounds_to_suspect_non_compliance` | judgement |
| 23 | `commitments_offered_during_proceedings_under_article_75a_2` | boolean |
| 24 | `ai_office_considers_the_commitments_unable_to_ensure_effective_compliance` | boolean |
| 25 | `commitments_made_binding_by_decision` | boolean |
| 26 | `material_change_in_the_facts_on_which_the_decision_was_based` | judgement |
| 27 | `operator_acts_contrary_to_its_commitments` | boolean |
| 28 | `decision_based_on_incomplete_incorrect_or_misleading_information` | boolean |
| 29 | `ai_office_finding` | enum: `non_compliance_found`, `no_grounds_for_a_non_compliance_decision` |
| 30 | `preliminary_findings_communicated_to_the_operator` | boolean |
| 31 | `preliminary_findings_explain_the_measures` | boolean |
| 32 | `non_compliance_decision_orders_measures` | boolean |
| 33 | `measures_implemented` | boolean |
| 34 | `conduct_to_be_fined` | enum: `infringement_of_an_applicable_provision_other_than_article_5`, `failure_to_comply_with_a_decision_or_measure_of_the_ai_office`, `failure_to_comply_with_a_binding_commitment`, `supply_of_incorrect_incomplete_or_misleading_information_in_reply_to_a_request` |
| 35 | `conduct_to_be_compelled` | enum: `submission_to_an_investigation`, `compliance_with_an_information_request_ordered_by_decision`, `submission_to_an_inspection_ordered_by_decision`, `correct_or_complete_answers_or_explanations_in_an_inspection_ordered_by_decision`, `compliance_with_corrective_actions_under_article_16_of_regulation_2019_1020`, `compliance_with_binding_commitments`, `compliance_with_a_non_compliance_decision`, `other_conduct` |
| 36 | `limitation_subject` | enum: `power_to_act_on_a_single_infringement`, `power_to_act_on_a_continuing_or_repeated_infringement`, `power_to_enforce_a_decision` |
| 37 | `file_item` | enum: `confidential_information`, `internal_document_of_the_ai_office_the_board_or_another_authority`, `correspondence_between_the_ai_office_and_those_authorities`, `other_item_of_the_file` |
| 38 | `decision_adopted_under` | enum: `decision_under_article_75b`, `decision_under_article_75c`, `decision_under_another_provision` |
| 39 | `publication_states_the_names_of_the_parties` | boolean |
| 40 | `publication_states_the_main_content_including_any_penalties` | boolean |

The types are:
- **boolean**: the atoms `true` and `false`.
- **judgement**: `true`, `false` or `unsure`.
- **enum**: one atom of the key's list.

There are no numeric keys and no money. ASSESSMENT_DATE is an argument, not a key.

## Citation-key atoms (canonical lexicon `_lexicon/citations.yaml`; never shortened further)

- `eu_reg_2024_1689_art_113`
- `eu_reg_2024_1689_art_75a_2`
- `eu_reg_2024_1689_art_75a_3`
- `eu_reg_2024_1689_art_75a_4`, `eu_reg_2024_1689_art_75a_4_a`, `eu_reg_2024_1689_art_75a_4_b`, `eu_reg_2024_1689_art_75a_4_c`, `eu_reg_2024_1689_art_75a_4_d`, `eu_reg_2024_1689_art_75a_4_e`
- `eu_reg_2024_1689_art_75b`, `eu_reg_2024_1689_art_75b_a`, `eu_reg_2024_1689_art_75b_b`, `eu_reg_2024_1689_art_75b_c`
- `eu_reg_2024_1689_art_75c_1`, `eu_reg_2024_1689_art_75c_2`, `eu_reg_2024_1689_art_75c_3`
- `eu_reg_2024_1689_art_75c_4`, `eu_reg_2024_1689_art_75c_4_a`, `eu_reg_2024_1689_art_75c_4_b`, `eu_reg_2024_1689_art_75c_4_c`
- `eu_reg_2024_1689_art_75c_5`, `eu_reg_2024_1689_art_75c_5_a`, `eu_reg_2024_1689_art_75c_5_b`, `eu_reg_2024_1689_art_75c_5_c`, `eu_reg_2024_1689_art_75c_5_d`, `eu_reg_2024_1689_art_75c_5_e`, `eu_reg_2024_1689_art_75c_5_f`, `eu_reg_2024_1689_art_75c_5_g`
- `eu_reg_2024_1689_art_75c_8`, `eu_reg_2024_1689_art_75c_9`
- `eu_reg_2024_1689_art_75d_2`, `eu_reg_2024_1689_art_75d_4`

These keys come verbatim from the contract. The lexicon scheme fixes the `reg` and `art` segments; a C6 waiver is recorded in `citations.clausal` as `% lint: canonical-citation-lexicon`.

### Referral rows

Each row has the shape `referral(Query, JudgementKey, Citation, Inputs)`, where `Inputs` are the judgement keys among the query's keys, in root_exports order. PAIRS follow THE PAIRS RULE: the present judgement keys among the query's keys, with their values as given, in root_exports order.

| Query | Judgement key | Citation | Inputs |
|---|---|---|---|
| `inspection_power` | `material_relevant_to_the_execution_of_the_officials_tasks` | `eu_reg_2024_1689_art_75a_4_b` | the three inspection judgements |
| `inspection_power` | `explanations_relate_to_the_subject_matter_and_purpose_of_the_inspection` | `eu_reg_2024_1689_art_75a_4_d` | the three inspection judgements |
| `inspection_power` | `sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection` | `eu_reg_2024_1689_art_75a_4_e` | the three inspection judgements |
| `investigation_step` | `reasonable_grounds_to_suspect_non_compliance` | `eu_reg_2024_1689_art_75a_2` | `[reasonable_grounds_to_suspect_non_compliance]` |
| `commitment_proceedings_reopening` | `material_change_in_the_facts_on_which_the_decision_was_based` | `eu_reg_2024_1689_art_75b_a` | `[material_change_in_the_facts_on_which_the_decision_was_based]` |

The three inspection judgements are `material_relevant_to_the_execution_of_the_officials_tasks`, `explanations_relate_to_the_subject_matter_and_purpose_of_the_inspection` and `sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection`.

## Public predicates (one line each)

- `information_request_content(Profile, AssessmentDate, Result, Citations)`: the content and copy of a request for information. Art 75a(3) second to fifth sentences + `eu_reg_2024_1689_art_75a_3`.
- `inspection_information(Profile, AssessmentDate, Result, Citations)`: information to the provider and prior information to the market surveillance authority. Art 75a(4) second and third sentences + `eu_reg_2024_1689_art_75a_4`.
- `inspection_power(Profile, AssessmentDate, Result, Citations)`: whether the officials may do the act asked about. Art 75a(4)(a) to (e) + `eu_reg_2024_1689_art_75a_4` with the point of the act.
- `investigation_step(Profile, AssessmentDate, Result, Citations)`: permission to start an investigation and the duty to notify. Art 75a(2) + `eu_reg_2024_1689_art_75a_2`.
- `commitments_decision(Profile, AssessmentDate, Result, Citations)`: make commitments binding (may) or reject them (shall). Art 75b + `eu_reg_2024_1689_art_75b`.
- `commitment_proceedings_reopening(Profile, AssessmentDate, Result, Citations)`: reopening on grounds (a) to (c). Art 75b + `eu_reg_2024_1689_art_75b`, `_a`, `_b`, `_c`.
- `non_compliance_procedure(Profile, AssessmentDate, Result, Citations)`: obligation surfacing (#14), giving the next due step. Art 75c(1), (2), (9) + `eu_reg_2024_1689_art_75c_1`, `_2`, `_9`.
- `measures_description_duty(Profile, AssessmentDate, Result, Citations)`: obligation and timing (#14, #15), the owner's description duty. Art 75c(3) second sentence + `eu_reg_2024_1689_art_75c_3`.
- `fine_tier(Profile, AssessmentDate, Result, Citations)`: factual lookup (#1), the Art 99 paragraph to which the fine is referred. Art 75c(4) + `eu_reg_2024_1689_art_75c_4` (with `_a`, `_b`, `_c` for Art 99(4)).
- `periodic_penalty_payment(Profile, AssessmentDate, Result, Citations)`: whether the conduct can be compelled. Art 75c(5) + `eu_reg_2024_1689_art_75c_5`, `_a` to `_g`.
- `limitation_period_start(Profile, AssessmentDate, Result, Citations)`: deadline (#15), the period length and the day it starts. No end day. Art 75c(8) + `eu_reg_2024_1689_art_75c_8`.
- `file_access(Profile, AssessmentDate, Result, Citations)`: whether the item is covered by the right of access. Art 75d(2) + `eu_reg_2024_1689_art_75d_2`.
- `decision_publication(Profile, AssessmentDate, Result, Citations)`: the publication duty and its content. Art 75d(4) + `eu_reg_2024_1689_art_75d_4`.
- `ai_office_enforcement_input_problems(Profile, Problems)`: the input check. It gives the bare flat list, in this order:
  1. per contract key, in contract order: `duplicate_key(Key)`, else `wrong_type(Key)`;
  2. then `unknown_key(Key)`, in order of first occurrence.

  A profile that is not an attribute list gives `[wrong_type(profile)]`. No citation (the input contract of this order).

### Facade (scaffold names kept)

In every facade predicate, `Request = ai_office_enforcement_request(QueryName, Profile, AssessmentDate)`, and `QueryName` is one of the thirteen query names.

- `decide_ai_office_enforcement(Request, Verdict)`: status determination (#3). Dispatches to the named query. `Verdict = ai_office_enforcement_verdict(QueryName, Result, Citations)`. One solution. Cites as the query.
- `ai_office_enforcement_status(Request, Result)`: the Result of the decision alone. Cites as the query.
- `ai_office_enforcement_checklist(Request, Checklist)`: justification (#7). `Checklist` is a list of `item(StepId, Status, cite(CitationKey))`:
  - one item per ladder step reached, in step order;
  - `Status` is `met`, `unmet(test_failed)` or `unknown([Key])`;
  - the citation is the step's set, and Art 113 for step (1).
- `ai_office_enforcement_what_if(Request, Key, Value, Verdict)`: re-decides with `attribute(Key, Value)` replacing any entry for Key, using `formalize_lib` `profile_set/3`. Cites as the query.
- `ai_office_enforcement_fixture(FixtureName, Request, ExpectedResult, ExpectedCitations)`: named fixtures, at least two per result atom. Their profile fields are listed in the fixtures section below.

## Planned reuse (manifest `uses:`)

- **formalize_lib**:
  - `profile_get/3` (all reads, presence first then value);
  - `profile_set/3` (what_if);
  - `profile_keys/2`;
  - `memberd/2`, `not_member/2`;
  - `not_defeated/3` (defeaters of the ladder);
  - `item/3`, `unknown/1`, `unmet/1`;
  - `first_applicable/2`, if its row form fits the ladder; otherwise the head-folded clauses below.
- **kit/deadline_lib**: `month_last_day/3`, for the calendar-validity check of ASSESSMENT_DATE (integers). No period arithmetic is used.
- **validate_props**: `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2` (1 and 2 August 2026), `prop_missing_key_coverage/3`, `bad_citation/1`.
- **kit/query_combinators**: `what_if/5` (the facade what_if, with closure `decide_ai_office_enforcement`).
- **Not used**:
  - `library(datetime)`: no date arithmetic. Dates are compared as integers only.
  - `compliance_lib`, `rolling_window`, `currency_vocab`, `vat_category`, `country`: no money, no countries, no plans.

## Layout

The package files are, in order:
- `kernel.clausal`
- `citations.clausal`
- `parameters.clausal`
- `ai_office_enforcement.clausal`
- `queries.clausal`
- `fixtures.clausal`
- the package facade

### kernel.clausal (shared floor only)

The kernel holds only predicates SHARED by the slice, `queries.clausal` and the facade.

**The input contract.**
- `contract_key(Key, Type)`: forty rows in contract order.
- `type_accepts(Type, Value)` for `boolean`, `judgement` and `enum(Atoms)`.
- `ai_office_enforcement_input_problems/2` (cut-free):
  - an attribute-list well-formedness test that is safe on variables and partial lists;
  - duplicate detection that reads no value of a repeated key;
  - unknown keys with variable identity kept (`==`-based first occurrence).

**The date.**
- `valid_assessment_date(Date)`: a ground `date(Y, M, D)` of integers, `1 =< Y =< 9999`, `1 =< M =< 12`, `1 =< D =< LastDay` from `month_last_day/3`.
- `date_earlier(date(Y1, M1, D1), date(Y2, M2, D2))`: three disjoint integer clauses (year less; same year and month less; same year and month, day less).

**The status-rule engine (S1 to S3).** It is generic over a ladder closure `Ladder(CompleteProfile, AssessmentDate, Result, Citations)`:
- `query_completions/4`: every completion over the query's keys, keeping given values and branching unsure judgements to true and false;
- `key_matters/5` with witnesses;
- `key_behind/5`;
- `first_missing_key/4`, `first_referral/4` and `status_answer/6`.

The engine uses `findall`, `sort` and `forall` only; there is no cut and no if-then-else. Its routes are disjoint clauses selected by mutually exclusive guards, as follows:
- `settled`: one distinct answer;
- `missing`: an absent mattering key exists;
- `referral`: otherwise.

Each guard is wrapped in `once/1` so that each query has one solution. Citation sets are compared after `sort/2`.

**The PAIRS builder**: `inputs_relied_on_pairs(QueryKeys, Profile, Pairs)`.

### citations.clausal

`citation_vocabulary/1`: the thirty-two keys above, with their unit ids, for example `eu_reg_2024_1689_art_75a_4_b` maps to `02024R1689-20260727#point_075A.004_b`.

### parameters.clausal

It keeps its scaffold module and declares nothing statutory. The single statutory figure lives in the slice (self-contained slice rule). The file re-exports nothing domain-specific.

## Slice: ai_office_enforcement.clausal

### Statutory value facts (owned here)

- `:- constant_value(ai_office_enforcement_application_date, date(2026, 8, 2)).` Art 113, second paragraph, read as the date of Arts 75a to 75d (Q2). Strict 'before'.
- `:- constant_value(ai_office_enforcement_limitation_period_years, 5).` Art 75c(8). It is documentary only: it is spelled into the result atoms and never used in arithmetic, and no end day is computed (Q5).
- `query_keys(QueryName, Keys)`: thirteen rows, the decision order from THE STATUSES.
- `referral_row/4`: the five rows above.
- `step_citations(QueryName, ResultAtom, Citations)`: the one fixed citation set per result atom (reading 18).

### Rules (defeasible ladder, head-folded, cut-free)

Each query is a ladder over a complete profile, `ladder_QUERY(Profile, AssessmentDate, Result, Citations)`:
- one clause per step, with the ground Result and Citations folded into the head (C17);
- step (k) fires when its test is met and the earlier steps are defeated;
- `not_defeated/3` takes defeater rows `defeats(StepEarlier, StepLater)`, each guarded by `once/1`;
- step (1) is `date_earlier(AssessmentDate, ApplicationDate)`.

The ladders, after step (1):

**(A) Request for information**
- Incomplete: any of the five common items is false, or a simple request lacks the voluntary-reply notice, or a request by decision lacks the right of review. Gives `request_does_not_state_what_article_75a_3_requires`.
- Copy not yet sent: `request_content_complete_and_copy_still_to_be_sent`.
- Otherwise: `request_meets_article_75a_3`.

**(B) Inspection information**
- Any of the three provider items is false: `provider_not_informed_as_article_75a_4_requires`.
- The market surveillance authority was not informed beforehand: `prior_information_of_the_market_surveillance_authority_missing`.
- Otherwise: `inspection_information_duties_met`.

**(C) Inspection power**: ten steps by `inspection_act`. Only the asked act's keys are read.

**(D) Investigation**
- Started and not notified: `operator_to_be_notified_of_the_investigation`.
- Started: `notification_duty_under_article_75a_2_met`.
- Grounds true: `may_adopt_a_decision_to_start_an_investigation`.
- Otherwise: `no_investigation_decision_under_article_75a_2`.

**(E) Commitments**
- None offered: `no_commitments_to_decide_on`.
- Considered unable: `commitments_to_be_rejected_in_a_reasoned_decision`.
- Otherwise: `commitments_may_be_made_binding_by_decision`.

**(F) Reopening**
- No binding decision: `no_commitment_decision_to_reopen`.
- Any ground true: `may_reopen_the_proceedings`.
- Otherwise: `no_ground_to_reopen_under_article_75b`.

**(G) Non-compliance procedure**
- No grounds: `proceeding_to_be_closed_by_decision`.
- Preliminary findings not communicated: `preliminary_findings_to_be_communicated_first`.
- Measures not explained: `preliminary_findings_to_explain_the_measures`.
- Otherwise: `non_compliance_decision_to_be_adopted`.

**(H) Description of the measures**
- No measures ordered: `no_measures_ordered_in_the_decision`.
- Implemented: `description_of_the_measures_taken_now_due`.
- Otherwise: `description_due_upon_implementation_of_the_measures`.

**(I) Fines**: supply of incorrect, incomplete or misleading information gives `subject_to_administrative_fines_as_referred_to_in_article_99_5`. Otherwise `subject_to_administrative_fines_as_referred_to_in_article_99_4`.

**(J) Periodic penalty payments**: `other_conduct` gives `no_periodic_penalty_payment_under_article_75c_5`. Otherwise `periodic_penalty_payment_may_be_imposed`.

**(K) Limitation periods**: one result per `limitation_subject` atom.

**(L) File access**: `other_item_of_the_file` gives access; otherwise not covered.

**(M) Publication**
- Another provision: `no_publication_duty_under_article_75d_4`.
- Both items true: `publication_states_what_article_75d_4_requires`.
- Otherwise: `publication_does_not_state_what_article_75d_4_requires`.

**Open-textured judgements** are never given a crisp test. An unsure value is branched by the kernel's completions and, if it matters, handed to the user as `needs_legal_review(open_textured(Key, cite(CitationKey)), ...)`.

### Verdict atoms

As in the table above; the slice owns all thirteen sets plus `not_applicable_on_date`.

### Public wrappers

Each of the thirteen `QUERY/4` predicates runs three guarded routes, in order:
1. input problems;
2. the date gate;
3. `status_answer/6` over `ladder_QUERY`.

### Shared with kernel (and only this)

The slice uses, and does not define:
- `ai_office_enforcement_input_problems/2`
- `valid_assessment_date/1`
- `date_earlier/2`
- `status_answer/6`
- `inputs_relied_on_pairs/3`

It owns no predicate another slice needs.

### Per-rule tests (seven modes)

1. **Positive, per result atom.** Every result atom from a complete profile, with the exact citation set.
2. **Negative, paired.** Each `fail` test is paired with a positive test over the same case.
3. **Boundary.** `date(2026, 8, 1)` gives `not_applicable_on_date`; `date(2026, 8, 2)` applies. Also `date(1, 1, 1)`, `date(9999, 12, 31)`, `date(2024, 2, 29)` (valid) and `date(2025, 2, 29)` (wrong type).
4. **Missing key (S2).** An empty profile names the first mattering, not-behind key. A key behind another is not named, for example `operator_notified_of_the_investigation` while `investigation_started` is absent.
5. **Referral (S3).** Unsure judgements, with PAIRS in root_exports order, for example `reasonable_grounds_to_suspect_non_compliance` unsure with `investigation_started` false.
6. **Input check.** The following cases, with problem order asserted:
   - duplicate keys, with equal or unequal values;
   - a wrong type, including an unbound value;
   - unknown keys, including variables and the same variable twice;
   - a non-list profile, a partial list, an unbound profile;
   - `wrong_type(assessment_date)` after the profile problems.
7. **Properties (validate_props).** Totality, determinism (exactly one solution, `findall` length 1), citation completeness (every final answer cites only vocabulary keys) and checklist provenance.

### Fixtures (fixtures.clausal)

Each fixture records a name, a request, an expected result and expected citations. At least these:
- `simple_request_complete_copy_sent`: `request_meets_article_75a_3`.
- `request_by_decision_missing_review`: `request_does_not_state_what_article_75a_3_requires`.
- `inspection_authority_not_informed`: `prior_information_of_the_market_surveillance_authority_missing`.
- `enter_premises_outside_union`: `no_power_to_enter_under_article_75a_4_a`.
- `copies_any_profile`: `officials_may_take_or_obtain_copies_or_extracts`.
- `investigation_started_not_notified`: `operator_to_be_notified_of_the_investigation`.
- `commitments_considered_unable`: `commitments_to_be_rejected_in_a_reasoned_decision`.
- `reopen_on_misleading_information`: `may_reopen_the_proceedings`.
- `finding_without_preliminary_findings`: `preliminary_findings_to_be_communicated_first`.
- `measures_not_yet_implemented`: `description_due_upon_implementation_of_the_measures`.
- `misleading_reply`: `subject_to_administrative_fines_as_referred_to_in_article_99_5`.
- `simple_request_reply_compelled`: `no_periodic_penalty_payment_under_article_75c_5`.
- `continuing_infringement`: `five_years_from_the_day_the_infringement_ceases`.
- `correspondence_item`: `not_covered_by_the_right_of_access_to_the_file`.
- `investigation_decision_publication`: `no_publication_duty_under_article_75d_4`.
- `before_application_date`: `not_applicable_on_date`.
- `unsure_sealing`: `needs_legal_review(open_textured(sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection, cite(eu_reg_2024_1689_art_75a_4_e)), [inputs_relied_on([sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection-unsure])])`.
