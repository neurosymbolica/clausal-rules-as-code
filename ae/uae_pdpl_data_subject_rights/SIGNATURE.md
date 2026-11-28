# SIGNATURE — ae/uae_pdpl_data_subject_rights

## Public query surface

The ten contract queries are the authoritative surface. Each has the form `QUERY(Profile, Result, Citations)` and yields EXACTLY ONE solution for every term:

- `pdpl_right_to_information/3`
- `pdpl_prior_information_duty/3`
- `pdpl_right_portability_available/3`
- `pdpl_right_transfer_to_controller/3`
- `pdpl_right_correction_available/3`
- `pdpl_right_erasure_available/3`
- `pdpl_right_restriction_available/3`
- `pdpl_right_retention_for_claims/3`
- `pdpl_right_to_object/3`
- `pdpl_right_automated_decision_objection/3`

The input check is `uae_pdpl_data_subject_rights_input_problems(Profile, Problems)`.

The contract fixes the query names. The `pdpl_` names and the `uae_` and `pdpl` segments are acronyms the contract mandates; they are listed in the C6 allow-list note of the manifest.

The scaffold facade (#2 eligibility and #7 justification) wraps the queries. A bare profile cannot select one of ten rights, so the facade's first argument is a request term, `right_request(QueryName, Profile)`, where `QueryName` is one of the ten query atoms above:

- `decide_uae_pdpl_data_subject_rights(right_request(QueryName, Profile), uae_pdpl_data_subject_rights_verdict(Status, Citations))`
- `uae_pdpl_data_subject_rights_status(right_request(QueryName, Profile), Status)`

`Status` is in `{ eligible, ineligible, indeterminate }`.

### Totality and determinism

- Every query, the input check and every facade predicate yields exactly one solution for every term, and never raises.
- Within a query, a final RESULT always carries the same CITATIONS.
- A non-final RESULT always carries `[]`.

### Imported figures

There are none. The only statutory figure is the commencement date, 2 January 2022 (Art 31). It lives in the slice.

## Verdict STATUS atoms (replace the placeholders)

`eligible`, `ineligible`, `indeterminate`.

| Status | Query RESULTs that map to it |
|---|---|
| `eligible` | `information_right_available`, `prior_information_given` (the duty is met), `portability_right_available`, `transfer_right_available`, `correction_right_available`, `erasure_right_available`, `restriction_right_available`, `retention_right_available`, `objection_right_available`, `automated_decision_objection_available` |
| `ineligible` | `not_in_force`, `controller_may_reject(_)`, `prior_information_not_given(_)`, `portability_right_not_available(_)`, `transfer_right_not_available`, `correction_right_not_available(_)`, `erasure_right_not_available(_)`, `restriction_right_not_available`, `controller_may_continue_processing(_)`, `retention_right_not_available(_)`, `objection_right_not_available`, `automated_decision_objection_not_available(_)` |
| `indeterminate` | `indeterminate([_])`, `needs_legal_review(_, _)`, `input_problems(_)` |

The facade maps a query RESULT to its Status with one clause per RESULT pattern, using `status_of_result/2` in the facade.

## Query RESULT atoms (contract; exact spelling)

### Shared atoms

- `not_in_force` is shared by all ten queries.
- The non-final RESULTs are:
  - `indeterminate([KEY])`;
  - `needs_legal_review(open_textured(KEY, cite(CITATION)), [inputs_relied_on([KEY-unsure])])`. The optional `provenance/2` item is NOT emitted.
  - `input_problems(PROBLEMS)`.

### Atoms per query

- **`pdpl_right_to_information`:** `information_right_available`; `controller_may_reject(A)`, with A one of:
  - `unrelated_request`
  - `excessively_repetitive_request`
  - `judicial_procedures_or_investigations`
  - `information_security_efforts`
  - `third_party_privacy_and_confidentiality`
- **`pdpl_prior_information_duty`:** `prior_information_given`; `prior_information_not_given(A)`, with A one of:
  - `purposes_of_processing`
  - `sectors_or_establishments_shared_with`
  - `cross_border_protection_measures`
- **`pdpl_right_portability_available`:** `portability_right_available`; `portability_right_not_available(A)`, with A one of:
  - `data_not_provided_by_data_subject`
  - `no_consent_or_contract_basis`
  - `not_by_automated_means`
- **`pdpl_right_transfer_to_controller`:** `transfer_right_available`; `transfer_right_not_available`.
- **`pdpl_right_correction_available`:** `correction_right_available`; `correction_right_not_available(A)`, with A one of:
  - `data_not_held_by_controller`
  - `data_accurate_and_complete`
- **`pdpl_right_erasure_available`:** `erasure_right_available`; `erasure_right_not_available(A)`, with A one of:
  - `data_not_held_by_controller`
  - `prejudice_to_legislation_or_public_interest`
  - `no_erasure_ground`
  - `public_health_data_in_private_facilities`
  - `investigation_or_claiming_and_defending_rights`
  - `contradicts_legislation_controller_subject_to`
- **`pdpl_right_restriction_available`:** `restriction_right_available`; `restriction_right_not_available`; `controller_may_continue_processing(A)`, with A one of:
  - `storage_only`
  - `claims_or_judicial_proceedings`
  - `third_party_rights`
  - `public_interest`
- **`pdpl_right_retention_for_claims`:** `retention_right_available`; `retention_right_not_available(A)`, with A one of:
  - `processing_purposes_not_completed`
  - `not_necessary_for_claims_or_defence_of_rights`
- **`pdpl_right_to_object`:** `objection_right_available`; `objection_right_not_available`.
- **`pdpl_right_automated_decision_objection`:** `automated_decision_objection_available`; `automated_decision_objection_not_available(A)`, with A one of:
  - `not_automated_processing_decision`
  - `agreed_in_contract`
  - `required_by_other_legislation`
  - `prior_consent_given`

### Input-problem terms

`unknown_key(KEY)`, `wrong_type(KEY)`, `duplicate_key(KEY)`, `wrong_type(profile)`.

## Profile keys

The profile has forty-three keys. They are listed here in contract order, which is the order of `root_exports` and of `input_contract`. Each line gives the key and its type, where:

- `judgement` means one of `true`, `false`, `unsure`;
- `boolean` means one of `true`, `false`;
- `date` means a ground `date(Year, Month, Day)` of bare integers, a real Gregorian day in years 1 to 9999.

1. `request_date` : date
2. `processing_start_date` : date
3. `request_unrelated_to_listed_information` : judgement
4. `request_excessively_repetitive` : judgement
5. `request_conflicts_with_judicial_procedures_or_investigations` : judgement
6. `request_may_harm_information_security_efforts` : judgement
7. `request_affects_privacy_of_third_parties` : judgement
8. `purposes_information_given_before_processing` : judgement
9. `sharing_information_given_before_processing` : judgement
10. `cross_border_protection_information_given_before_processing` : judgement
11. `data_provided_to_controller_by_data_subject` : boolean
12. `processing_based_on_consent` : boolean
13. `processing_necessary_for_contractual_obligation` : judgement
14. `processing_by_automated_means` : boolean
15. `transfer_technically_feasible` : judgement
16. `personal_data_held_by_controller` : boolean
17. `personal_data_inaccurate_or_incomplete` : judgement
18. `erasure_prejudices_legislation_or_public_interest` : judgement
19. `personal_data_no_longer_necessary_for_purposes` : judgement
20. `consent_for_processing_withdrawn` : boolean
21. `data_subject_objected_to_processing` : boolean
22. `no_legitimate_reasons_to_continue_processing` : judgement
23. `processed_in_violation_and_erasure_necessary` : judgement
24. `erasure_request_concerns_public_health_data_in_private_facilities` : judgement
25. `erasure_request_affects_investigation_or_rights_claims` : judgement
26. `erasure_request_contradicts_legislation_controller_subject_to` : judgement
27. `data_subject_contests_accuracy` : boolean
28. `objection_to_processing_against_agreed_purposes` : judgement
29. `processing_in_violation_of_decree_law_or_legislation` : judgement
30. `processing_limited_to_storage` : boolean
31. `processing_necessary_for_claims_or_judicial_proceedings` : judgement
32. `processing_necessary_to_protect_third_party_rights` : judgement
33. `processing_necessary_to_protect_public_interest` : judgement
34. `processing_purposes_completed` : boolean
35. `data_necessary_for_claims_or_defence_of_rights` : judgement
36. `processing_for_direct_marketing` : boolean
37. `processing_in_violation_of_article_5` : judgement
38. `processing_for_statistical_surveys` : boolean
39. `statistical_processing_necessary_for_public_interest` : judgement
40. `decision_results_from_automated_processing` : boolean
41. `automated_processing_agreed_in_contract` : boolean
42. `automated_processing_required_by_other_legislation` : judgement
43. `prior_consent_to_automated_processing` : boolean

There are no numeric keys and no money. An absent key is never a problem.

## Citation-key atoms

These are the canonical lexicon atoms (`_lexicon/citations.yaml`), declared in `citations.clausal` as `citation_vocabulary`. No shortened atoms are used.

| Article | Citation atoms |
|---|---|
| Art 31 | `uae_pdpl_art_31` |
| Art 1 definitions | `uae_pdpl_art_1_automated_processing`, `uae_pdpl_art_1_profiling` |
| Art 13(1) | `uae_pdpl_art_13_1`, `uae_pdpl_art_13_1_a`, `uae_pdpl_art_13_1_b`, `uae_pdpl_art_13_1_c`, `uae_pdpl_art_13_1_d`, `uae_pdpl_art_13_1_e`, `uae_pdpl_art_13_1_f`, `uae_pdpl_art_13_1_g`, `uae_pdpl_art_13_1_h`, `uae_pdpl_art_13_1_i` |
| Art 13(2) | `uae_pdpl_art_13_2` |
| Art 13(3) | `uae_pdpl_art_13_3`, `uae_pdpl_art_13_3_a`, `uae_pdpl_art_13_3_b`, `uae_pdpl_art_13_3_c`, `uae_pdpl_art_13_3_d` |
| Art 14 | `uae_pdpl_art_14_1`, `uae_pdpl_art_14_2` |
| Art 15(1) | `uae_pdpl_art_15_1` |
| Art 15(2) | `uae_pdpl_art_15_2`, `uae_pdpl_art_15_2_a`, `uae_pdpl_art_15_2_b`, `uae_pdpl_art_15_2_c`, `uae_pdpl_art_15_2_d` |
| Art 15(3) | `uae_pdpl_art_15_3`, `uae_pdpl_art_15_3_a`, `uae_pdpl_art_15_3_b`, `uae_pdpl_art_15_3_c` |
| Art 16(1) | `uae_pdpl_art_16_1`, `uae_pdpl_art_16_1_a`, `uae_pdpl_art_16_1_b`, `uae_pdpl_art_16_1_c` |
| Art 16(2) | `uae_pdpl_art_16_2` |
| Art 16(3) | `uae_pdpl_art_16_3`, `uae_pdpl_art_16_3_a`, `uae_pdpl_art_16_3_b`, `uae_pdpl_art_16_3_c`, `uae_pdpl_art_16_3_d` |
| Art 17 | `uae_pdpl_art_17`, `uae_pdpl_art_17_1`, `uae_pdpl_art_17_2`, `uae_pdpl_art_17_3` |
| Art 18 | `uae_pdpl_art_18_1`, `uae_pdpl_art_18_2`, `uae_pdpl_art_18_2_a`, `uae_pdpl_art_18_2_b`, `uae_pdpl_art_18_2_c` |

The deferred units carry no citation atom in any CITATIONS list. They are named in NOTES.md by unit id only:

- Art 1 Personal Data, Data Subject, Controller and Processor;
- Art 6(2);
- Art 15(3)(d);
- Art 16(4);
- Art 18(3) and (4);
- Art 19;
- Arts 28 and 29.

## Public predicates (one line each)

### The ten queries

- `pdpl_right_to_information(Profile, Result, Citations)`: Art 13(1) right to information, rejectable under Art 13(3) — `uae_pdpl_art_13_1`, `uae_pdpl_art_13_3`, `uae_pdpl_art_31`.
- `pdpl_prior_information_duty(Profile, Result, Citations)`: Art 13(2) duty to give items b, d and g before processing — `uae_pdpl_art_13_2`, `uae_pdpl_art_31`.
- `pdpl_right_portability_available(Profile, Result, Citations)`: Art 14(1) right to receive the data machine-readably — `uae_pdpl_art_14_1`, `uae_pdpl_art_31`.
- `pdpl_right_transfer_to_controller(Profile, Result, Citations)`: Art 14(2) right to request transfer to another Controller — `uae_pdpl_art_14_2`, `uae_pdpl_art_31`.
- `pdpl_right_correction_available(Profile, Result, Citations)`: Art 15(1) right to correction or completion — `uae_pdpl_art_15_1`, `uae_pdpl_art_31`.
- `pdpl_right_erasure_available(Profile, Result, Citations)`: Art 15(2) right to erasure, with the Art 15(3) exceptions — `uae_pdpl_art_15_2`, `uae_pdpl_art_15_3`, `uae_pdpl_art_31`.
- `pdpl_right_restriction_available(Profile, Result, Citations)`: Art 16(1) restriction, with the Art 16(3) continuation — `uae_pdpl_art_16_1`, `uae_pdpl_art_16_3`, `uae_pdpl_art_31`.
- `pdpl_right_retention_for_claims(Profile, Result, Citations)`: Art 16(2) right to have data kept for claims — `uae_pdpl_art_16_2`, `uae_pdpl_art_31`.
- `pdpl_right_to_object(Profile, Result, Citations)`: Art 17 right to object and stop processing — `uae_pdpl_art_17`, `uae_pdpl_art_31`.
- `pdpl_right_automated_decision_objection(Profile, Result, Citations)`: Art 18(1) objection to automated decisions, barred by Art 18(2) — `uae_pdpl_art_18_1`, `uae_pdpl_art_18_2`, `uae_pdpl_art_1_automated_processing`, `uae_pdpl_art_1_profiling`, `uae_pdpl_art_31`.

### Input check and facade

- `uae_pdpl_data_subject_rights_input_problems(Profile, Problems)`: the typed input check, with Problems in scored order — input contract (no article).
- `decide_uae_pdpl_data_subject_rights(Request, Verdict)`: the Request is `right_request(QueryName, Profile)`; the Verdict is `uae_pdpl_data_subject_rights_verdict(Status, Citations)`, with the Citations of the query — the citations of the query selected.
- `uae_pdpl_data_subject_rights_status(Request, Status)`: `eligible`, `ineligible` or `indeterminate` only — as for decide.
- `uae_pdpl_data_subject_rights_checklist(Request, Checklist)`: a list of `item(RequirementId, Status, cite(Key))`, where Status is `met`, `unmet(Reason)` or `unknown([Key])`; it is the #7 justification, and every item is cited, met items included — per item.
- `uae_pdpl_data_subject_rights_what_if(Request, Key, Value, Verdict)`: overrides the attribute through `profile_set/3`, then calls `decide_uae_pdpl_data_subject_rights/2`; an ill-typed override gives an `indeterminate` verdict through `input_problems` — as for decide.
- `uae_pdpl_data_subject_rights_fixture(FixtureName, Request, ExpectedResult)`: named fixture cases, in `fixtures.clausal` — the citation of each fixture's query.

### Result constructors

These are exported but never called as queries:

- `controller_may_reject/1`, `prior_information_not_given/1`, `portability_right_not_available/1`, `correction_right_not_available/1`, `erasure_right_not_available/1`, `controller_may_continue_processing/1`, `retention_right_not_available/1`, `automated_decision_objection_not_available/1`;
- `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`, `inputs_relied_on/1`, `provenance/2`;
- `uae_pdpl_data_subject_rights_verdict/2`, `right_request/2`.

## Planned reuse (manifest `uses:`)

### Modules

- **`formalize_lib`**:
  - `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3`: key reads, presence first, then the value.
  - `check_tri/4`, `check_tri_neg/4`: checklist items on true, false or absent.
  - `or_status/2`, `and_status/2`: disjunctive and conjunctive checklist items.
  - `eval_requirements/4`: builds the checklist from the `requirement/4` closure. There is no hand-rolled `findall` over `item(...)` (R1).
  - `item/3`, `unmet/1`, `unknown/1`, `attribute/2`: constructors.
  - `memberd/2`: deterministic membership in the input check.
  - Vocabulary: `met`.
- **`kit/deadline_lib`**: `month_last_day/3`, used to validate that a date is a real Gregorian day (leap years included). No deadline is computed.
- **`validate_props`**: `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2`, `prop_missing_key_coverage/3`, `bad_citation/1`, used for the property test modes.
- **`kit/query_combinators`**: NOT used for `what_if`. `what_if/5` overrides through `override_key/4` on a Dict, while this profile is an attribute list. The override is therefore `profile_set/3`, and this is recorded so the reinvention lint can see why.
- **`library(datetime)`**: NOT imported. The contract's dates are integer triples, compared on their integers with no arithmetic (see NOTES, Engine decisions).

### Family backbone (`_common`)

None is needed. The `deontic` family's modality engine (`kit/compliance_lib`) is not used: the contract's precedence ladders and the completion rule are fixed in THE LIMBS, and a deny-overrides lattice would not reproduce the first-row-wins tables.

## kernel.clausal (the shared floor)

Kernel predicates are shared by the slice, the queries, the facade and the tests:

- `valid_calendar_date(Date)`:
  - holds when Date is a ground `date(Year, Month, Day)` of three integers;
  - with Year in 1..9999, Month in 1..12, and Day in 1..LastDay, where LastDay comes from `month_last_day/3`;
  - it is guarded so that it fails (never raises) on non-ground or odd terms.
- `calendar_date_before(date(Y1, M1, D1), date(Y2, M2, D2))`:
  - a pure integer lexicographic comparison, with clauses Y1 < Y2; Y1 = Y2, M1 < M2; and Y1 = Y2, M1 = M2, D1 < D2;
  - it is called only after `valid_calendar_date/1` holds.
- The decision-rule engine, which is domain-independent and a kit candidate:
  - `decision_rule(Profile, Keys, TablePredicate, Outcome)`:
    - Keys is the query's key order.
    - TablePredicate is a closure called as `call(TablePredicate, Assignment, Result)`, where Assignment is a list of `Key-Boolean` pairs.
    - Outcome is `settled(Result)`, `missing(Key)` or `referred(Key)`.
  - The helpers are `completion/3`, `open_key/2` (the key is absent or `unsure`), `key_matters/4` and `first_matching/3`.
  - It is implemented with `findall/3` and `sort/2`, using disjoint clauses on the list shapes `[Single]` and `[_, _ | _]`. It returns one solution, with no cut and no if-then-else.

Nothing else goes in the kernel.

## Slice: uae_pdpl_data_subject_rights.clausal

This is the only determination slice. It is self-contained: it owns its value facts, its input check, its ten decision tables, its citation tables, its requirement rows and its checklist. The queries module re-exports its query predicates, and the facade wraps it.

### Value facts owned

The commencement day of Art 31 is declared as:

```
:- constant_value(uae_pdpl_commencement_year, 2022).
:- constant_value(uae_pdpl_commencement_month, 1).
:- constant_value(uae_pdpl_commencement_day, 2).
```

The commencement date is assembled as `date(#uae_pdpl_commencement_year, #uae_pdpl_commencement_month, #uae_pdpl_commencement_day)`, and a date is compared with it through `calendar_date_before/2`.

There are no other figures. No period, deadline, threshold or money amount exists (readings 9, 11 and 18).

The slice also owns these contract tables, as facts:

- `contract_key(Key, Type)`: 43 facts in contract order. Type is `judgement`, `boolean` or `date`.
- `query_keys(QueryName, DateKey, Keys)`: 10 facts.
- `result_citations(QueryName, Result, Citations)`: one fact per final RESULT.
- `referral_citation(Key, CitationKey)`: 27 facts, as listed under THE STATUSES.

### Input check

The input check is `uae_pdpl_data_subject_rights_input_problems/2`. Its clauses are disjoint:

1. **The profile is not a proper list of `attribute(K, V)` terms** (a variable, a partial list, an unbound element, or any other element): `[wrong_type(profile)]`.
2. **Otherwise, the problems are collected as follows:**
   - First, each contract key in contract order:
     - if it occurs more than once (counted with `==`), give `duplicate_key(Key)` and read no value;
     - otherwise, if it occurs once with a value outside its type (an unbound value included), give `wrong_type(Key)`.
   - Then, each key outside the contract, in order of first occurrence, de-duplicated with `==`: `unknown_key(Key)`. This covers non-atoms and unbound variables, which are reported as given. Their values are never checked.

The type tests are:

- judgement: one of `true`, `false`, `unsure`;
- boolean: one of `true`, `false`;
- date: `valid_calendar_date/1`.

The check never fails and never raises.

### Common ladder

Every query `Q(Profile, Result, Citations)` uses four disjoint clauses:

| Step | Condition | Result | Citations |
|---|---|---|---|
| (0) | Problems is not `[]` | `input_problems(Problems)` | `[]` |
| (1) | Problems is `[]`; the date key is present and before commencement | `not_in_force` | `[cite(uae_pdpl_art_31)]` |
| (2) | Problems is `[]`; the date key is absent | `indeterminate([DateKey])` | `[]` |
| (3) | Problems is `[]`; the date key is present and not before commencement | `decision_rule/4`, then the Outcome mapping below | see below |

The step (3) Outcome mapping is:

- `settled(R)`: Result is R, with `result_citations/3`;
- `missing(K)`: Result is `indeterminate([K])`, with `[]`;
- `referred(K)`: Result is `needs_legal_review(open_textured(K, cite(C)), [inputs_relied_on([K-unsure])])`, with C from `referral_citation/2` and Citations `[]`.

The DateKey is `processing_start_date` for `pdpl_prior_information_duty` and `request_date` for every other query.

### Decision tables

Rows are read in order, and the first row that holds wins. Each table has one clause per disjoint route, with the ground RESULT folded into the head (C17).

**Information** (`information_table`). Keys, in order:

- `request_unrelated_to_listed_information`
- `request_excessively_repetitive`
- `request_conflicts_with_judicial_procedures_or_investigations`
- `request_may_harm_information_security_efforts`
- `request_affects_privacy_of_third_parties`

Rows:

- T1: the first key that is true gives `controller_may_reject(A)`, with A in the order `unrelated_request`, `excessively_repetitive_request`, `judicial_procedures_or_investigations`, `information_security_efforts`, `third_party_privacy_and_confidentiality`.
- T2: otherwise, `information_right_available`.

Citations:

- `controller_may_reject(_)`: `[cite(uae_pdpl_art_13_3), cite(ITEM)]`, where ITEM is `uae_pdpl_art_13_3_a` for both item-a grounds, then `_b`, `_c`, `_d`.
- `information_right_available`: `uae_pdpl_art_13_1` with its items a to i, plus `uae_pdpl_art_13_3`.

**Prior information** (`prior_information_table`). Keys, in order:

- `purposes_information_given_before_processing`
- `sharing_information_given_before_processing`
- `cross_border_protection_information_given_before_processing`

Rows:

- T1: the first key that is false gives `prior_information_not_given(A)`, with A one of `purposes_of_processing`, `sectors_or_establishments_shared_with`, `cross_border_protection_measures`.
- T2: otherwise, `prior_information_given`.

Citations:

- `prior_information_not_given(_)`: `[cite(uae_pdpl_art_13_2), cite(uae_pdpl_art_13_1_b | _d | _g)]`, by item.
- `prior_information_given`: `art_13_2`, `13_1_b`, `13_1_d`, `13_1_g`.

**Portability** (`portability_table`). Keys, in order:

- `data_provided_to_controller_by_data_subject`
- `processing_based_on_consent`
- `processing_necessary_for_contractual_obligation`
- `processing_by_automated_means`

Rows:

- T1: data not provided gives `portability_right_not_available(data_not_provided_by_data_subject)`.
- T2: consent and contract both false gives `portability_right_not_available(no_consent_or_contract_basis)`.
- T3: automated means false gives `portability_right_not_available(not_by_automated_means)`.
- T4: otherwise, `portability_right_available`.

Citations: every final RESULT has `[cite(uae_pdpl_art_14_1)]`.

**Transfer** (`transfer_table`). Keys: `transfer_technically_feasible`.

Rows:

- T1: false gives `transfer_right_not_available`.
- T2: otherwise, `transfer_right_available`.

Citations: both RESULTs have `[cite(uae_pdpl_art_14_2)]`.

**Correction** (`correction_table`). Keys, in order:

- `personal_data_held_by_controller`
- `personal_data_inaccurate_or_incomplete`

Rows:

- T1: not held gives `correction_right_not_available(data_not_held_by_controller)`.
- T2: not inaccurate or incomplete gives `correction_right_not_available(data_accurate_and_complete)`.
- T3: otherwise, `correction_right_available`.

Citations: every final RESULT has `[cite(uae_pdpl_art_15_1)]`.

**Erasure** (`erasure_table`). Keys, in order:

- `personal_data_held_by_controller`
- `erasure_prejudices_legislation_or_public_interest`
- `personal_data_no_longer_necessary_for_purposes`
- `consent_for_processing_withdrawn`
- `data_subject_objected_to_processing`
- `no_legitimate_reasons_to_continue_processing`
- `processed_in_violation_and_erasure_necessary`
- `erasure_request_concerns_public_health_data_in_private_facilities`
- `erasure_request_affects_investigation_or_rights_claims`
- `erasure_request_contradicts_legislation_controller_subject_to`

Rows:

- T1: not held gives `erasure_right_not_available(data_not_held_by_controller)`.
- T2: prejudice true gives `erasure_right_not_available(prejudice_to_legislation_or_public_interest)`.
- T3: all five grounds false gives `erasure_right_not_available(no_erasure_ground)`.
- T4: the first exception that is true gives `erasure_right_not_available(A)`, with A one of `public_health_data_in_private_facilities`, `investigation_or_claiming_and_defending_rights`, `contradicts_legislation_controller_subject_to`.
- T5: otherwise, `erasure_right_available`.

Citations:

- T1 and T2: `[cite(uae_pdpl_art_15_2)]`.
- `no_erasure_ground`: `15_2` and its items a to d.
- Exceptions: `[cite(uae_pdpl_art_15_3), cite(uae_pdpl_art_15_3_a | _b | _c)]`.
- Available: `15_2`, `15_2_a` to `_d`, `15_3`, `15_3_a` to `_c`.

**Restriction** (`restriction_table`). Keys, in order:

- `data_subject_contests_accuracy`
- `objection_to_processing_against_agreed_purposes`
- `processing_in_violation_of_decree_law_or_legislation`
- `processing_limited_to_storage`
- `processing_necessary_for_claims_or_judicial_proceedings`
- `processing_necessary_to_protect_third_party_rights`
- `processing_necessary_to_protect_public_interest`

Rows:

- T1: all three Art 16(1) cases false gives `restriction_right_not_available`.
- T2: the first Art 16(3) case that is true gives `controller_may_continue_processing(A)`, with A one of `storage_only`, `claims_or_judicial_proceedings`, `third_party_rights`, `public_interest`.
- T3: otherwise, `restriction_right_available`.

Citations:

- Not available: `16_1`, `16_1_a` to `_c`.
- Continue: `[cite(uae_pdpl_art_16_3), cite(uae_pdpl_art_16_3_a | _b | _c | _d)]`.
- Available: `16_1`, `16_1_a` to `_c`, `16_3`, `16_3_a` to `_d`.

**Retention** (`retention_table`). Keys, in order:

- `processing_purposes_completed`
- `data_necessary_for_claims_or_defence_of_rights`

Rows:

- T1: not completed gives `retention_right_not_available(processing_purposes_not_completed)`.
- T2: not necessary gives `retention_right_not_available(not_necessary_for_claims_or_defence_of_rights)`.
- T3: otherwise, `retention_right_available`.

Citations: every final RESULT has `[cite(uae_pdpl_art_16_2)]`.

**Objection** (`objection_table`). Keys, in order:

- `processing_for_direct_marketing`
- `processing_in_violation_of_article_5`
- `processing_for_statistical_surveys`
- `statistical_processing_necessary_for_public_interest`

Rows:

- T1: direct marketing true gives `objection_right_available`.
- T2: Art 5 violation true gives `objection_right_available`.
- T3: surveys true and public interest false gives `objection_right_available`.
- T4: otherwise, `objection_right_not_available`.

The rows are disjoint routes, so `objection_right_available` comes back once per completion. The completion results are de-duplicated with `sort/2` before the settle test.

Citations: both RESULTs have `art_17`, `17_1`, `17_2`, `17_3`.

**Automated decision** (`automated_decision_table`). Keys, in order:

- `decision_results_from_automated_processing`
- `automated_processing_agreed_in_contract`
- `automated_processing_required_by_other_legislation`
- `prior_consent_to_automated_processing`

Rows:

- T1: not automated gives `automated_decision_objection_not_available(not_automated_processing_decision)`.
- T2: the first bar that is true gives `automated_decision_objection_not_available(A)`, with A one of `agreed_in_contract`, `required_by_other_legislation`, `prior_consent_given`.
- T3: otherwise, `automated_decision_objection_available`.

Citations:

- T1: `[cite(uae_pdpl_art_18_1), cite(uae_pdpl_art_1_automated_processing), cite(uae_pdpl_art_1_profiling)]`.
- Bars: `[cite(uae_pdpl_art_18_2), cite(uae_pdpl_art_18_2_a | _b | _c)]`.
- Available: `18_1`, `18_2`, `18_2_a` to `_c`, `1_automated_processing`, `1_profiling`.

### Writing the tables without duplicate answers

Each table predicate is written so that ONE row fires per assignment. Each 'first that is true' row uses its own disjoint clause, guarded by the earlier keys being false.

### Requirements and checklist (#7)

The checklist is built by `requirement(RequirementId, Profile, Status, Citation)` and assembled with `eval_requirements/4`.

- Each requirement has three mutually exclusive clauses: met, unmet and unknown.
- A key that is absent or `unsure` gives `unknown([Key])`. The `unsure` value is matched by its own clause, and `check_tri/4` and `check_tri_neg/4` are called only on values that are not `unsure`.
- Each query's checklist starts with `in_force_on_date` (`uae_pdpl_art_31`), which is met when the date is on or after commencement.

The items per query:

- **Information:**
  - `no_unrelated_request_ground`, `no_excessively_repetitive_ground` (both cited 13_3_a);
  - `no_judicial_procedures_ground` (13_3_b);
  - `no_information_security_ground` (13_3_c);
  - `no_third_party_privacy_ground` (13_3_d).
- **Prior information:** `purposes_information_given` (13_1_b), `sharing_information_given` (13_1_d), `cross_border_protection_information_given` (13_1_g).
- **Portability:**
  - `data_provided_by_data_subject` (14_1);
  - `consent_or_contract_basis` (14_1), combined with `or_status/2`;
  - `carried_out_by_automated_means` (14_1).
- **Transfer:** `transfer_technically_feasible` (14_2).
- **Correction:** `data_held_by_controller`, `data_inaccurate_or_incomplete` (both 15_1).
- **Erasure:**
  - `data_held_by_controller`, `no_prejudice_to_legislation_or_public_interest` (both 15_2);
  - `erasure_ground_holds` (15_2), combined with `or_status/2` over the five grounds;
  - `no_public_health_exception` (15_3_a), `no_investigation_or_rights_claims_exception` (15_3_b), `no_contradicting_legislation_exception` (15_3_c).
- **Restriction:**
  - `restriction_case_holds` (16_1), combined with `or_status/2`;
  - `no_storage_only_continuation` (16_3_a), `no_claims_continuation` (16_3_b), `no_third_party_rights_continuation` (16_3_c), `no_public_interest_continuation` (16_3_d).
- **Retention:** `processing_purposes_completed`, `data_necessary_for_claims` (both 16_2).
- **Objection:** `objection_ground_holds` (17), built as `or_status/2` of direct marketing, Art 5, and `and_status/2` of surveys with the public interest negated.
- **Automated decision:**
  - `decision_from_automated_processing` (18_1);
  - `no_contract_bar` (18_2_a), `no_legislation_bar` (18_2_b), `no_prior_consent_bar` (18_2_c).

The checklist explains the result; it never decides it. The verdict comes from the query RESULT. Two properties are tested:

- an `eligible` verdict has no `unmet` item;
- an `ineligible` verdict other than through Art 31 has at least one `unmet` item, and `not_in_force` gives `in_force_on_date` as `unmet`.

### Shared with another slice

Nothing beyond the kernel's `valid_calendar_date/1`, `calendar_date_before/2` and the decision-rule engine.

## queries.clausal / fixtures.clausal / facade

- **queries.clausal:** re-exports the ten queries and the input check. It contains no logic.
- **fixtures.clausal:** `uae_pdpl_data_subject_rights_fixture/3` facts, at least one per final RESULT of every query, plus:
  - the date boundaries 2022-01-01 (`not_in_force`) and 2022-01-02 (in force);
  - 2024-02-29 (valid) and 2023-02-29 (`wrong_type`);
  - years 0, -5 and 10000 (`wrong_type`);
  - a settled answer with open keys (objection with `processing_for_direct_marketing` true and all else absent);
  - the first missing key that matters (an erasure profile with only the date);
  - a referral (transfer with feasibility `unsure`);
  - a missing key named before an unsure key;
  - duplicate keys, unknown non-atom and variable keys, and a partial-list profile.
- **Facade** (`uae_pdpl_data_subject_rights.clausal` package facade): decide, status, checklist, what_if and the fixture re-export, as listed above. Each has one clause per QueryName for dispatch, selecting the query with a ground QueryName in the head.

## Test plan (seven modes, v2 manifest)

1. **Load and exports.**
2. **Per-row unit tests** for every decision-table row and atom, each negative test paired with a positive one over the same case.
3. **Ladder and decision rule:**
   - settled with open keys;
   - first missing key that matters (checked on every reduced-table profile);
   - missing key before unsure;
   - referral PAIRS and citation.
4. **Input check:** scored PROBLEMS order, duplicates, unknowns by identity, the `wrong_type(profile)` shapes, and never-fail.
5. **Counting:** `findall` over every query and fixture gives `length(Results, 1)`.
6. **Properties through `validate_props`:** totality, determinism, citation completeness against `citation_vocabulary` with `bad_citation/1`, boundary coverage, and missing-key coverage.
7. **Facade justification:** the verdict mapping, every checklist item cited, the eligible/unmet consistency, and what_if flips.
