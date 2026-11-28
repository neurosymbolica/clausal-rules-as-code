# SIGNATURE — eu/eprivacy_subscriber_features

This is the public query surface of the package. It has six contract queries, each `QUERY(PROFILE, RESULT, CITATIONS)`, the input check `eprivacy_subscriber_features_input_problems(PROFILE, PROBLEMS)`, and the package facade.

The facade gives the eligibility view (query type #2):

- `decide_eprivacy_subscriber_features(PROFILE, eprivacy_subscriber_features_verdict(STATUS, CITATIONS))`
- `eprivacy_subscriber_features_status(PROFILE, STATUS)`
- `eprivacy_subscriber_features_checklist(PROFILE, CHECKLIST)`
- `eprivacy_subscriber_features_what_if(PROFILE, KEY, VALUE, VERDICT)`

Every public predicate is total and deterministic. Each yields exactly ONE solution for every term, never fails and never raises; a solution yielded twice is a wrong answer. No figure is imported or declared: the provisions read contain no numbers.

## Verdict STATUS atoms (replacing the placeholder `{ required, permitted, not_applicable }`)

### Facade eligibility STATUS

The facade STATUS is one of: `eligible`, `ineligible`, `indeterminate`, `rejected_input`.

- **`eligible`**: at least one contract query gives a positive final RESULT. CITATIONS is the set union of the citations of the positive items.
- **`ineligible`**: all six contract queries give a negative final RESULT. CITATIONS is the set union of all six items' citations.
- **`indeterminate`**: any other case. CITATIONS is `[]`.
- **`rejected_input`**: the input check is non-empty. CITATIONS is `[]`. The problem list is read from `eprivacy_subscriber_features_input_problems/2`, so no record is placed in a scalar position.

The facade labels are `labels(eligible, indeterminate, ineligible)`.

### Contract RESULT atoms per query (final answers)

| Query | Final RESULT atoms |
|---|---|
| (A) `non_itemised_billing_status` | `non_itemised_bills_right`, `not_applicable` |
| (B) `calling_line_identification_status` | `offer_required_free_of_charge`, `offer_required_free_for_reasonable_use`, `offer_required`, `public_information_required`, `not_required`, `not_applicable` |
| (C) `line_identification_override_status` | `override_allowed`, `override_not_allowed`, `not_applicable` |
| (D) `automatic_call_forwarding_status` | `stop_possibility_required_free_of_charge`, `not_applicable` |
| (E) `directory_inclusion_status` | `inclusion_permitted`, `inclusion_not_permitted`, `national_law_decides`, `not_applicable` |
| (F) `directory_charge_status` | `free_of_charge_required`, `charge_not_regulated`, `national_law_decides`, `not_applicable` |

The positive atoms (checklist item `met`) are:

- `non_itemised_bills_right`
- `offer_required_free_of_charge`
- `offer_required_free_for_reasonable_use`
- `offer_required`
- `public_information_required`
- `override_allowed`
- `stop_possibility_required_free_of_charge`
- `inclusion_permitted`
- `free_of_charge_required`

The negative atoms (checklist item `unmet(Result)`) are:

- `not_applicable`
- `not_required`
- `override_not_allowed`
- `inclusion_not_permitted`
- `national_law_decides`
- `charge_not_regulated`

### Status compounds (never final)

- `indeterminate([Key])`: always a one-key list. The bare atom `indeterminate` is never written as a RESULT; it appears only as the facade STATUS atom, which lives in a different predicate and position.
- `needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)])`.
- `input_problems(Problems)`.

The status compounds always come with CITATIONS `[]`.

The result constructors are exported and never called as queries:

- `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`;
- `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`;
- `inputs_relied_on/1`, `provenance/2`.

The atoms `true` and `false` are never pinned in `verdict_vocabulary` or `root_exports`.

## Profile keys (twenty-five, in root_exports / input_contract / decision order)

PROFILE is `[attribute(Key, Value), ...]`, read only with `profile_get/3`. Every value is a bare atom. There are no numeric keys and no dates, so there are no unit suffixes and no `date(Y, M, D)` terms.

| # | Key | Type | Read by |
|---|---|---|---|
| 1 | `subscriber_of_publicly_available_service` | judgement (true/false/unsure) | A, D, E, F |
| 2 | `line_identification_provider_of_publicly_available_service` | judgement | B |
| 3 | `line_identification_facility` | enum: `per_call_prevention_by_calling_user`, `per_line_prevention_by_calling_subscriber`, `incoming_prevention_by_called_subscriber`, `anonymous_call_rejection`, `connected_line_prevention`, `public_information` | B |
| 4 | `calling_line_identification_presentation_offered` | boolean (true/false) | B |
| 5 | `connected_line_identification_presentation_offered` | boolean | B |
| 6 | `call_route` | enum: `within_community`, `outgoing_to_third_country`, `incoming_from_third_country`, `outside_community` | B |
| 7 | `calling_line_identification_presented_before_call_established` | boolean | B |
| 8 | `override_provider_of_public_network_or_service` | judgement | C |
| 9 | `override_ground` | enum: `malicious_or_nuisance_call_tracing`, `emergency_call_response`, `other_ground` | C |
| 10 | `override_object` | enum: `calling_line_identification_elimination`, `location_data_consent_denial_or_absence` | C |
| 11 | `override_subscriber_applied_for_tracing` | boolean | C |
| 12 | `override_calls_malicious_or_nuisance` | judgement | C |
| 13 | `override_on_temporary_basis` | judgement | C |
| 14 | `override_organisation_recognised_for_emergency_calls` | boolean | C |
| 15 | `override_for_responding_to_emergency_calls` | judgement | C |
| 16 | `override_on_per_line_basis` | boolean | C |
| 17 | `automatic_forwarding_by_third_party_to_subscriber_terminal` | judgement | D |
| 18 | `public_directory_of_subscribers` | judgement | E, F |
| 19 | `directory_subscriber_is_natural_person` | boolean | E, F |
| 20 | `directory_subscriber_informed_before_inclusion` | judgement | E |
| 21 | `directory_subscriber_chose_inclusion_of_these_data` | boolean | E |
| 22 | `directory_data_relevant_for_directory_purpose` | judgement | E |
| 23 | `directory_purpose` | enum: `contact_details_search_by_name`, `other_purpose` | E |
| 24 | `directory_additional_consent_given` | boolean | E |
| 25 | `directory_item` | enum: `information_before_inclusion`, `non_inclusion`, `verification`, `correction`, `withdrawal`, `inclusion` | F |

The table holds ten judgements, nine booleans and six enums (twenty-three enum atoms). Two kinds of value are always `wrong_type`:

- `unsure` given to a boolean;
- a value of the form `attested(...)` given to any key.

## Citation-key atoms (canonical lexicon scheme; never shortened)

- `eu_dir_2002_58_art_2_a` — Art 2, second paragraph, point (a), user
- `eu_dir_2002_58_art_2_c` — Art 2, second paragraph, point (c), location data
- `eu_dir_2002_58_art_2_f` — Art 2, second paragraph, point (f), consent
- `eu_dir_2002_58_art_7_1` — Art 7(1)
- `eu_dir_2002_58_art_8_1` — Art 8(1)
- `eu_dir_2002_58_art_8_2` — Art 8(2)
- `eu_dir_2002_58_art_8_3` — Art 8(3)
- `eu_dir_2002_58_art_8_4` — Art 8(4)
- `eu_dir_2002_58_art_8_5` — Art 8(5)
- `eu_dir_2002_58_art_8_6` — Art 8(6)
- `eu_dir_2002_58_art_10` — Art 10, title and introductory words
- `eu_dir_2002_58_art_10_a` — Art 10(a)
- `eu_dir_2002_58_art_10_b` — Art 10(b)
- `eu_dir_2002_58_art_11` — Art 11
- `eu_dir_2002_58_art_12_1` — Art 12(1)
- `eu_dir_2002_58_art_12_2` — Art 12(2)
- `eu_dir_2002_58_art_12_3` — Art 12(3)
- `eu_dir_2002_58_art_12_4` — Art 12(4)

The Art 2 definition keys (`_2_a`, `_2_c`, `_2_f`) are registered in `citations.clausal` and carried in rule comments. They appear in no RESULT's CITATIONS, because THE LIMBS fix the sets. The deferred units (Art 2 first paragraph, Art 7(2)) get no citation key.

## Public predicates

Each line gives the predicate, its description and its citations.

### Contract queries

- `non_itemised_billing_status(Profile, Result, Citations)`: the Art 7(1) right to non-itemised bills, via limbs A.1 and A.2 — cite `eu_dir_2002_58_art_7_1`.
- `calling_line_identification_status(Profile, Result, Citations)`: the Art 8 facility owed or public information due, via limbs B.1 to B.6 — cite `eu_dir_2002_58_art_8_1` to `eu_dir_2002_58_art_8_6`.
- `line_identification_override_status(Profile, Result, Citations)`: whether an override falls within Art 10(a) or (b), via limbs C.1 to C.4 — cite `eu_dir_2002_58_art_10`, `eu_dir_2002_58_art_10_a`, `eu_dir_2002_58_art_10_b`.
- `automatic_call_forwarding_status(Profile, Result, Citations)`: the Art 11 stop possibility, via limbs D.1 and D.2 — cite `eu_dir_2002_58_art_11`.
- `directory_inclusion_status(Profile, Result, Citations)`: whether these data may be included in a public directory, via limbs E.1 to E.5 — cite `eu_dir_2002_58_art_12_1` to `eu_dir_2002_58_art_12_4`.
- `directory_charge_status(Profile, Result, Citations)`: the charge rule for one directory item, via limbs F.1 to F.4 — cite `eu_dir_2002_58_art_12_1`, `eu_dir_2002_58_art_12_2`, `eu_dir_2002_58_art_12_4`.

### Input check

- `eprivacy_subscriber_features_input_problems(Profile, Problems)`: THE INPUT CHECK. It returns the bare ordered problem list, `[]` when the profile is well-formed. It cites no article; it implements the typed input contract.

### Facade

- `decide_eprivacy_subscriber_features(Profile, Verdict)`: `Verdict = eprivacy_subscriber_features_verdict(Status, Citations)`, the eligibility verdict over the six-item checklist — citations as the met or all items carry.
- `eprivacy_subscriber_features_status(Profile, Status)`: projects the Status out of the facade verdict — same citations.
- `eprivacy_subscriber_features_checklist(Profile, Checklist)`: a list of six `item(QueryId, Status, cite(CitationList))` items in the order A to F.
  - `QueryId` is one of `non_itemised_billing`, `calling_line_identification`, `line_identification_override`, `automatic_call_forwarding`, `directory_inclusion`, `directory_charge`.
  - `Status` is `met`, `unmet(Result)` or `unknown([Key])`. A referral gives `unknown([Key])` with the referred key.
  - `CitationList` is the query's fixed CITATIONS for a final RESULT. For a non-final RESULT it is the query's anchor citation: `eu_dir_2002_58_art_7_1`, `eu_dir_2002_58_art_8_1`, `eu_dir_2002_58_art_10`, `eu_dir_2002_58_art_11`, `eu_dir_2002_58_art_12_1` and `eu_dir_2002_58_art_12_1` respectively.
  - On input problems the checklist is `[]`.
- `eprivacy_subscriber_features_what_if(Profile, Key, Value, Verdict)`: replaces (or adds) `attribute(Key, Value)` with `profile_set/3`, then runs `decide_eprivacy_subscriber_features/2`. It returns that verdict — citations as the decide predicate.

### Fixtures

- `eprivacy_subscriber_features_fixture(Name, Profile)`: named worked profiles, at least one per limb and per status compound.
- `eprivacy_subscriber_features_fixture_expected(Name, Query, Result, Citations)`: the expected answer per fixture and query.

## Planned reuse (manifest `uses:`)

### formalize_lib

Imported predicates:

- profile access: `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3`;
- list helpers: `memberd/2`, `not_member/2`, `member_matching/2`;
- checklist engine: `eval_requirements/4`, `not_defeated/3`;
- constructors: `item/3`, `unmet/1`, `unknown/1`, `attribute/2`, `labels/3`.

How they are used:

- The checklist is built by `eval_requirements/4` with the closure `eprivacy_subscriber_features_requirement`. The kit calls it as `requirement(RequirementId, Profile, Status, Citation)`, RequirementId first. This avoids the R1 lint.
- Limb defeaters use `not_defeated/3` where a limb is a guarded exception.
- `check_tri/4` is NOT used for the contract queries. Their three-step resolver needs the completion semantics of THE LIMBS, not Kleene evaluation, so there is no C15 clone either.

### validate_props (tests only)

Imported predicates:

- `run_props/1`
- `prop_totality/3`
- `prop_determinism/3`
- `prop_citation_complete/3`
- `prop_missing_key_coverage/3`
- `bad_citation/1`

### Not used

These modules are not used, and the reason is stated so the manifest stays honest:

- `currency_vocab`, `vat_category`: no money.
- `date_time`, `kit.deadline_lib`, `kit.rolling_window`: no dates or periods.
- `country`: Member State recognition is a caller boolean.
- `kit.compliance_lib`: THE LIMBS fix a first-limb-wins order, not a deny-overrides lattice.
- `kit.query_combinators`: what-if uses `profile_set/3` on the attribute list.

The local generic resolver is noted in NOTES.md as a promotion candidate.

## kernel.clausal (shared floor)

The kernel holds only what the slice, `queries.clausal`, the facade and the tests all read.

### Contract tables

- `eprivacy_subscriber_features_contract_key(Index, Key, Type)`: twenty-five facts in contract order. `Type` is `judgement`, `boolean` or `enumeration(AtomList)`.
- `eprivacy_subscriber_features_value_of_type(Type, Value)`: the type test.
  - It tests `atom(Value)` first, so an unbound value or an `attested(...)` value is never unified into the type.
  - Membership is tested with `memberd/2` on the ground atom.

### The input check

`eprivacy_subscriber_features_input_problems(Profile, Problems)` works in this order:

1. **Profile shape.** The profile must be a proper list, not partial and with no unbound element, in which every element is `attribute(_, _)`. Otherwise the answer is `[wrong_type(profile)]`.
2. **Contract keys.** For each contract key in order, it counts occurrences by `==` on atom keys:
   - more than one occurrence gives `duplicate_key(Key)`, and no value is read;
   - exactly one occurrence with a value not of its type gives `wrong_type(Key)`.
3. **Unknown keys.** It gives `unknown_key(Key)` for each key that is not a contract atom, in order of first occurrence, deduplicated with `==`:
   - non-atom keys, numbers, strings and compounds are kept exactly as given;
   - an unbound variable key is reported as that same variable.

The check is cut-free, uses no if-then-else, never fails and never raises.

### The generic three-step resolver

`eprivacy_subscriber_features_resolve(Profile, QueryKeys, OutcomeClosure, ReferralTable, Result, Citations)` works as follows.

- **Domains.**
  - An absent key takes every value of its type: true/false for judgements and booleans, every atom for an enum.
  - An unsure judgement takes true or false.
  - Every other key keeps its given value.
- **Completions.** `findall` over the cartesian product produces each completion as an ordered `Key-Value` list. The largest query, C, has at most 3x2x2^7 = 768 completions.
- **Answers.** `call(OutcomeClosure, Completion, Result, Citations)` gives the answer for a completion. It has exactly one solution per complete assignment.
- **Step 1, settled.** The sorted set of `answer(Result, Citations)` has exactly one element.
- **Step 2, first missing key.** It scans the absent keys in decision order. Key K matters if two completions agree on every other key, differ only on K, and give different answers.
  - The first key that matters gives `indeterminate([K])`.
  - The scan is a recursion with two mutually exclusive clauses, `matters` and `does_not_matter`. The latter is negation as failure over the former, guarded by `once/1`.
- **Step 3, referral.** It scans the unsure judgements in decision order in the same way. The first that matters gives `needs_legal_review(open_textured(K, cite(C)), [inputs_relied_on(Pairs)])`.
  - `C` comes from `ReferralTable`.
  - `Pairs` is every present query key in decision order, with its value as given, unsure included.
  - No provenance element is emitted.
- **Step 0, input problems.** The input check precedes all steps. A non-empty list gives `input_problems(Problems)` with `[]`.

The rationale is that the resolver is domain-independent and is called by six queries and by the tests. It is the only predicate placed in the kernel.

## Slice: eprivacy_subscriber_features.clausal

This slice is self-contained for the six determinations. It authors from this section alone.

### Value facts owned by the slice

The slice owns no numbers, thresholds or periods, so `parameters.clausal` declares no `constant_value`. The value facts all live here.

**1. Decision orders.** `eprivacy_subscriber_features_query_keys(Query, KeyList)`, exactly as THE LIMBS list them:

- `non_itemised_billing_status`: [1]
- `calling_line_identification_status`: [2, 3, 4, 5, 6, 7]
- `line_identification_override_status`: [8, 9, 10, 11, 12, 13, 14, 15, 16]
- `automatic_call_forwarding_status`: [1, 17]
- `directory_inclusion_status`: [1, 18, 19, 20, 21, 22, 23, 24]
- `directory_charge_status`: [1, 18, 19, 25]

The numbers refer to the profile key table, given here by key number.

**2. Fixed citation sets.** `eprivacy_subscriber_features_result_citations(Query, Result, Citations)`, one fact per final RESULT, compared as a set:

- **A.**
  - `not_applicable` and `non_itemised_bills_right` both cite [`eu_dir_2002_58_art_7_1`].
- **B.**
  - `not_applicable` and `not_required` both cite [`eu_dir_2002_58_art_8_1`, `eu_dir_2002_58_art_8_2`, `eu_dir_2002_58_art_8_3`, `eu_dir_2002_58_art_8_4`, `eu_dir_2002_58_art_8_5`, `eu_dir_2002_58_art_8_6`].
  - `public_information_required` cites [`eu_dir_2002_58_art_8_6`].
  - `offer_required_free_of_charge` cites [`eu_dir_2002_58_art_8_1`, `eu_dir_2002_58_art_8_4`, `eu_dir_2002_58_art_8_5`].
  - `offer_required_free_for_reasonable_use` cites [`eu_dir_2002_58_art_8_2`, `eu_dir_2002_58_art_8_5`].
  - `offer_required` cites [`eu_dir_2002_58_art_8_3`, `eu_dir_2002_58_art_8_5`].
- **C.**
  - `not_applicable`, `override_allowed` and `override_not_allowed` all cite [`eu_dir_2002_58_art_10`, `eu_dir_2002_58_art_10_a`, `eu_dir_2002_58_art_10_b`].
- **D.**
  - `not_applicable` and `stop_possibility_required_free_of_charge` both cite [`eu_dir_2002_58_art_11`].
- **E.**
  - `not_applicable` and `inclusion_not_permitted` both cite [`eu_dir_2002_58_art_12_1`, `eu_dir_2002_58_art_12_2`].
  - `national_law_decides` cites [`eu_dir_2002_58_art_12_3`, `eu_dir_2002_58_art_12_4`].
  - `inclusion_permitted` cites [`eu_dir_2002_58_art_12_1`, `eu_dir_2002_58_art_12_2`, `eu_dir_2002_58_art_12_3`].
- **F.**
  - `not_applicable` and `free_of_charge_required` both cite [`eu_dir_2002_58_art_12_1`, `eu_dir_2002_58_art_12_2`].
  - `national_law_decides` cites [`eu_dir_2002_58_art_12_4`].
  - `charge_not_regulated` cites [`eu_dir_2002_58_art_12_2`].

**3. Referral citations.** `eprivacy_subscriber_features_referral_citation(Query, JudgementKey, Citation)`:

- **A:** `subscriber_of_publicly_available_service` cites `eu_dir_2002_58_art_7_1`.
- **B:** `line_identification_provider_of_publicly_available_service` cites `eu_dir_2002_58_art_8_1`.
- **C:**
  - `override_provider_of_public_network_or_service` cites `eu_dir_2002_58_art_10`.
  - `override_calls_malicious_or_nuisance` cites `eu_dir_2002_58_art_10_a`.
  - `override_on_temporary_basis` cites `eu_dir_2002_58_art_10_a`.
  - `override_for_responding_to_emergency_calls` cites `eu_dir_2002_58_art_10_b`.
- **D:** `subscriber_of_publicly_available_service` and `automatic_forwarding_by_third_party_to_subscriber_terminal` both cite `eu_dir_2002_58_art_11`.
- **E:**
  - `subscriber_of_publicly_available_service`, `public_directory_of_subscribers` and `directory_subscriber_informed_before_inclusion` cite `eu_dir_2002_58_art_12_1`.
  - `directory_data_relevant_for_directory_purpose` cites `eu_dir_2002_58_art_12_2`.
- **F:** `subscriber_of_publicly_available_service` and `public_directory_of_subscribers` both cite `eu_dir_2002_58_art_12_1`.

**4. Route tables (reading 8, Art 8(5)).**

- `paragraph_one_route(within_community)` and `paragraph_one_route(outgoing_to_third_country)`.
- `called_side_route(within_community)` and `called_side_route(incoming_from_third_country)`.

### Rules: complete-profile OUTCOME RULE per query

Each outcome predicate takes a complete `Key-Value` assignment. Constant results are folded into the heads (C17), and the clauses are mutually exclusive. Every 'else' route is a single defeater clause whose failing-condition disjunction is wrapped in `once/1`, so it answers exactly once. The citations are looked up from the fixed table.

- **A, `billing_outcome/3`**
  - A.1: subscriber false gives `not_applicable`.
  - A.2: subscriber true gives `non_itemised_bills_right`.
- **B, `line_identification_outcome/3`**
  - B.1: provider false gives `not_applicable`.
  - B.2: facility `public_information` gives `public_information_required` if calling OR connected presentation is offered. When both are false it gives `not_required`.
  - B.3: per_call or per_line facility gives `offer_required_free_of_charge` if calling presentation is offered and `paragraph_one_route(Route)`. Otherwise it gives `not_required` (once-guarded defeater).
  - B.4: incoming_prevention gives `offer_required_free_for_reasonable_use` if calling presentation is offered and `called_side_route(Route)`. Otherwise `not_required`.
  - B.5: anonymous_call_rejection gives `offer_required` if calling presentation is offered, the CLI is presented before the call is established, and `called_side_route(Route)`. Otherwise `not_required`.
  - B.6: connected_line_prevention gives `offer_required_free_of_charge` if connected presentation is offered and `called_side_route(Route)`. Otherwise `not_required`.
- **C, `override_outcome/3`**
  - C.1: provider false gives `not_applicable`.
  - C.2: tracing gives `override_allowed` if the object is `calling_line_identification_elimination`, the subscriber applied, the calls are malicious or nuisance calls, and the override is temporary. Otherwise `override_not_allowed`.
  - C.3: emergency gives `override_allowed` if the organisation is recognised, the override is for responding, and it is per line, for either object. Otherwise `override_not_allowed`.
  - C.4: `other_ground` gives `override_not_allowed`.
- **D, `forwarding_outcome/3`**
  - D.1: subscriber false, or forwarding false, gives `not_applicable` (once-guarded disjunction).
  - D.2: otherwise `stop_possibility_required_free_of_charge`.
- **E, `directory_inclusion_outcome/3`**
  - E.1: subscriber false or public directory false gives `not_applicable`.
  - E.2: not a natural person gives `national_law_decides`.
  - E.3: informed false, or chose false, or relevant false gives `inclusion_not_permitted`.
  - E.4: `other_purpose` and additional consent false gives `national_law_decides`.
  - E.5: otherwise `inclusion_permitted`.
- **F, `directory_charge_outcome/3`**
  - F.1: as E.1, giving `not_applicable`.
  - F.2: not a natural person gives `national_law_decides`.
  - F.3: item `inclusion` gives `charge_not_regulated`.
  - F.4: the other five items give `free_of_charge_required`.

Each public query is the kernel resolver applied to its key list, its outcome closure and its referral table.

### Requirement rows for the facade checklist

`eprivacy_subscriber_features_requirement(QueryId, Profile, Status, Citation)` has three mutually exclusive clauses per query (met, unmet, unknown). Each clause runs the contract query and classifies its RESULT by the positive and negative atom tables.

### Verdict atoms produced by the slice

The slice produces exactly the per-query final RESULT atoms listed above, plus the three status compounds. The facade eligibility atoms are produced in the package facade, not in the slice.

### Shared with another slice

There is no other slice. The slice relies on the kernel's contract tables, input check and resolver. It defines no predicate that another slice needs.

## Tests (seven test modes, v2 manifest)

- **Per-limb unit tests.** Every limb A.1 to F.4 is reached by a complete profile, including each 'else' route of B.2 to B.6 and C.2 to C.3 with several failing conditions. These assert one solution with `findall` plus `length/2`.
- **Status tests.**
  - settled despite absent or unsure keys, for example B with provider false and nothing else;
  - `indeterminate` naming only the first key that matters;
  - a missing key reported before an unsure judgement;
  - referral `CONTEXT` with `Pairs` in decision order.
- **Input-check tests.** These cover duplicate keys (no `wrong_type`), `unsure` on a boolean, `attested(...)`, an unbound value, an unbound key as the same variable, non-atom keys, a partial list, a non-attribute element, unknown-key first-occurrence order, and precedence over every query.
- **Fixed-citation and lexicon completeness.** Uses `prop_citation_complete/3` and `bad_citation/1`.
- **Totality and determinism.** Run over the generated profile space of each query with `prop_totality/3` and `prop_determinism/3`.
- **Facade and what-if tests.** Each has a negative test paired with a positive test over the same case.
- **Golden fixtures.** These compare against `eprivacy_subscriber_features_fixture_expected/4`.
