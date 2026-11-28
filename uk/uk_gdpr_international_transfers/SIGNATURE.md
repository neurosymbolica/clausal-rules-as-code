# SIGNATURE — uk/uk_gdpr_international_transfers

## Public query surface

The facade is `decide_uk_gdpr_international_transfers(Profile, uk_gdpr_international_transfers_verdict(Status, Citations))`, together with `uk_gdpr_international_transfers_status(Profile, Status)`. Status is the RESULT of `uk_transfer_permitted/3`, the deontic question of Art 44A(1), and Citations is that query's CITATIONS.

The four called-contract questions are exported as written:
- `uk_appropriate_safeguards/3`
- `uk_transfer_condition/3`
- `uk_transfer_permitted/3`
- `uk_approval_regulations_power/3`

The input check is `uk_gdpr_international_transfers_input_problems/2`.

**Totality.** Every query gives exactly ONE solution for every term given as Profile. Determinism follows from mutually exclusive clause heads, findall/sort aggregation, and no `!`, `->` or `*->`.

**No imported figures.** There is no number, date or money anywhere in the domain. The only value facts are atom vocabularies, the key-type table, the citation lists per result, and the referral rows. All of them are owned by the slice.

## Verdict STATUS atoms (replace scaffold `required / permitted / not_applicable`)

- Facade status (from `uk_transfer_permitted/3`):
  - `transfer_permitted`
  - `transfer_not_permitted`
  - a status compound
- `uk_appropriate_safeguards/3`:
  - `subject_to_appropriate_safeguards`
  - `not_subject_to_appropriate_safeguards`
- `uk_transfer_condition/3`:
  - `condition_met_by_approval_regulations`
  - `condition_met_by_appropriate_safeguards`
  - `condition_met_by_derogation`
  - `condition_not_met`
- `uk_approval_regulations_power/3`:
  - `approval_regulations_may_be_made`
  - `approval_regulations_may_not_be_made`
- Status compounds, which are never bare atoms:
  - `indeterminate([Key])`
  - `needs_legal_review(open_textured(Key, cite(Cite)), [inputs_relied_on(Pairs)])`
  - `input_problems(Problems)`
- Problem terms:
  - `duplicate_key(Key)`
  - `wrong_type(Key)`
  - `unknown_key(Key)`
  - `wrong_type(profile)`
- Result constructors, exported and never called as queries:
  - `indeterminate/1`
  - `needs_legal_review/2`
  - `open_textured/2`
  - `inputs_relied_on/1`
  - `provenance/2`
  - `input_problems/1`
  - `unknown_key/1`
  - `wrong_type/1`
  - `duplicate_key/1`
  - `cite/1`

## Profile keys (root_exports order = input_contract order)

PROFILE is `[attribute(Key, Value), ...]`, read only with `profile_get/3`, presence first and then value.

| # | key | type | atoms |
|---|-----|------|-------|
| 1 | `transfer_approved_by_regulations_in_force` | crisp | `true`, `false` |
| 2 | `safeguard_mechanism` | enumeration | `public_body_instrument`, `binding_corporate_rules`, `secretary_of_state_standard_clauses`, `commission_standard_clauses`, `code_of_conduct_with_commitments`, `certification_with_commitments`, `authorised_contractual_clauses`, `authorised_administrative_arrangement`, `article_47a_4_regulations`, `no_safeguards` |
| 3 | `commission_clauses_document_status` | enumeration | `in_force_at_transfer`, `not_in_force_at_transfer`, `treated_as_not_issued` |
| 4 | `controller_or_processor_considers_test_met` | judgement | `true`, `false`, `unsure` |
| 5 | `public_body_parties_consider_test_met` | judgement | `true`, `false`, `unsure` |
| 6 | `derogation_for_specific_situation_relied_on` | crisp | `true`, `false` |
| 7 | `transfer_breaches_article_49a_restriction` | crisp | `true`, `false` |
| 8 | `transfer_complies_with_other_provisions` | judgement | `true`, `false`, `unsure` |
| 9 | `secretary_of_state_considers_test_met` | judgement | `true`, `false`, `unsure` |

There are no numeric keys and no date keys.

OWN KEYS of each query:
- safeguards: keys 2 to 5;
- condition: keys 1 to 7;
- permitted: keys 1 to 8;
- approval power: key 9.

## Citation-key atoms (canonical lexicon scheme; never shortened)

- UK GDPR Art 44A:
  - `uk_gdpr_art_44a_1`, `uk_gdpr_art_44a_1_a`, `uk_gdpr_art_44a_1_b`
  - `uk_gdpr_art_44a_2`, `uk_gdpr_art_44a_2_a`, `uk_gdpr_art_44a_2_b`, `uk_gdpr_art_44a_2_c`
  - `uk_gdpr_art_44a_3`
- UK GDPR Art 45A:
  - `uk_gdpr_art_45a_1`, `uk_gdpr_art_45a_1_a`, `uk_gdpr_art_45a_1_b`
  - `uk_gdpr_art_45a_2`
  - `uk_gdpr_art_45a_4`, `uk_gdpr_art_45a_4_a`, `uk_gdpr_art_45a_4_b`, `uk_gdpr_art_45a_4_c`
  - `uk_gdpr_art_45a_4_c_i`, `uk_gdpr_art_45a_4_c_ii`, `uk_gdpr_art_45a_4_c_iii`, `uk_gdpr_art_45a_4_c_iv`, `uk_gdpr_art_45a_4_c_v`, `uk_gdpr_art_45a_4_c_vi`
- UK GDPR Art 45B:
  - `uk_gdpr_art_45b_1`, `uk_gdpr_art_45b_1_a`, `uk_gdpr_art_45b_1_b`, `uk_gdpr_art_45b_1_c`
  - `uk_gdpr_art_45b_2`, `uk_gdpr_art_45b_2_a`, `uk_gdpr_art_45b_2_b`, `uk_gdpr_art_45b_2_c`, `uk_gdpr_art_45b_2_d`, `uk_gdpr_art_45b_2_e`, `uk_gdpr_art_45b_2_f`
  - `uk_gdpr_art_45b_3`, `uk_gdpr_art_45b_3_a`, `uk_gdpr_art_45b_3_b`, `uk_gdpr_art_45b_3_c`
  - `uk_gdpr_art_45b_4`, `uk_gdpr_art_45b_4_a`, `uk_gdpr_art_45b_4_b`
- UK GDPR Art 46:
  - `uk_gdpr_art_46_1a`, `uk_gdpr_art_46_1a_a`, `uk_gdpr_art_46_1a_a_i`, `uk_gdpr_art_46_1a_a_ii`, `uk_gdpr_art_46_1a_b`, `uk_gdpr_art_46_1a_b_i`, `uk_gdpr_art_46_1a_b_ii`
  - `uk_gdpr_art_46_2`, `uk_gdpr_art_46_2_a`, `uk_gdpr_art_46_2_b`, `uk_gdpr_art_46_2_c`, `uk_gdpr_art_46_2_d`, `uk_gdpr_art_46_2_e`, `uk_gdpr_art_46_2_f`
  - `uk_gdpr_art_46_3`, `uk_gdpr_art_46_3_a`, `uk_gdpr_art_46_3_b`
  - `uk_gdpr_art_46_6`, `uk_gdpr_art_46_6_a`, `uk_gdpr_art_46_6_b`, `uk_gdpr_art_46_6_c`
  - `uk_gdpr_art_46_7`
  - `uk_gdpr_art_46_8`, `uk_gdpr_art_46_8_a`, `uk_gdpr_art_46_8_b`
- Data Protection Act 2018 s.119A:
  - `uk_dpa_2018_s_119a_1`, `uk_dpa_2018_s_119a_2`, `uk_dpa_2018_s_119a_3`, `uk_dpa_2018_s_119a_3_a`
  - `uk_dpa_2018_s_119a_6`, `uk_dpa_2018_s_119a_7`, `uk_dpa_2018_s_119a_7_a`

Deferred units (Art 45A(3), (4)(d), (5); Art 45C; Art 46(1); ss.17A to 17C; 2025 Act s.85(1) and Schedule 7; S.I. 2026/82 reg 2) are recorded in `citations.clausal` as provenance rows only. No query emits them.

## Public predicates

- `uk_appropriate_safeguards(Profile, Result, Citations)`: whether the transfer is made subject to appropriate safeguards. Cites UK GDPR Art 46(1A), (2), (3), (6) to (8) and DPA 2018 s.119A(1) to (3)(a), (6), (7)(a). There is one fixed 32-cite list for both final atoms.
- `uk_transfer_condition(Profile, Result, Citations)`: whether the Art 44A(2) condition is met, on which point, with the Art 44A(3) defeater. The cite list is fixed per final atom: point (a) with Art 45A(1) and (4); point (b) with 44A(3); point (c) with 44A(3); or condition_not_met with 44A(2), (2)(a) to (c) and (3).
- `uk_transfer_permitted(Profile, Result, Citations)`: whether a controller or processor may transfer. Cites UK GDPR Art 44A(1), (1)(a), (1)(b).
- `uk_approval_regulations_power(Profile, Result, Citations)`: whether Art 45A(2) permits regulations approving transfers. Cites UK GDPR Art 45A(1), (2) and Art 45B(1) to (4); the may_not list drops 45A(1), (1)(a), (1)(b).
- `uk_gdpr_international_transfers_input_problems(Profile, Problems)`: the typed input check. Problems is the bare ordered list, [] when the profile is well-formed. Cites the input_contract; no legal cite.
- `decide_uk_gdpr_international_transfers(Profile, Verdict)`: Verdict is `uk_gdpr_international_transfers_verdict(Status, Citations)`, from `uk_transfer_permitted/3`. Cites UK GDPR Art 44A(1).
- `uk_gdpr_international_transfers_status(Profile, Status)`: query type #3, the Status of the facade verdict. Cites UK GDPR Art 44A(1).
- `uk_gdpr_international_transfers_checklist(Profile, Checklist)`: query type #7. The checklist is the four items `item(appropriate_safeguards, Result, Citations)`, `item(transfer_condition, Result, Citations)`, `item(transfer_permitted, Result, Citations)` and `item(approval_regulations_power, Result, Citations)`, in that order. Each item carries its query's cite list (`[]` for a not-final result). Cites Art 44A, 45A, 45B, 46, s.119A as above.
- `uk_gdpr_international_transfers_what_if(Profile, Key, Value, Status)`: the facade Status after replacing or adding `attribute(Key, Value)` via `profile_set/3`. The input check reruns on the new profile. Cites UK GDPR Art 44A(1).
- `uk_gdpr_international_transfers_fixture(Name, Profile)`: the named fixture profiles listed below. No cite.
- `uk_gdpr_international_transfers_fixture_expected(Name, Query, Result)`: the expected result per fixture and query. No cite.

## Planned reuse (manifest `uses:`)

- `formalize_lib`:
  - `profile_get/3`, `profile_has/2`, `profile_lacks/2`: all profile reads.
  - `profile_set/3`: what_if.
  - `not_defeated/3`: the Art 44A(3) defeater, guarded `once/1`, cut-free.
  - `memberd/2`, `not_member/2`: vocabulary membership and the first-occurrence scan.
  - `item/3`, `attribute/2`: constructors.
  - `check_tri/4` and `assess/6` are NOT used. The STATUS RULE is completion-based, not Kleene, so no clone of either is written (no C15 or R1 risk).
- `validate_props`:
  - `run_props/1`
  - `prop_totality/3`
  - `prop_determinism/3`
  - `prop_citation_complete/3`
  - `prop_missing_key_coverage/3`
- Built-in `list_item/3`: positional reads in the root-order scan.
- None of these apply: `deadline_lib`, `rolling_window`, `date_time`, `currency_vocab`, `country`, `compliance_lib`. There are no dates, money, countries or plans. The country is not an input; the caller states the approval.
- Family backbone `_common` (deontic): none needed beyond the kernel constructors.

## Package layout (unchanged)

`kernel -> citations -> parameters -> uk_gdpr_international_transfers -> queries -> fixtures -> package facade`. File and module names are kept.

- `kernel.clausal`: the shared floor only, meaning the result constructors and the root key order. Nothing domain-specific is shared, because there is one slice.
- `citations.clausal`: `citation(Key, Instrument, Unit, Gloss)` rows for every citation atom above, plus provenance rows for the deferred units.
- `parameters.clausal`: declares no statutory figure, because the text has none. It states that, and the lint pragma records it as vacuous.
- `queries.clausal`: the facade status, checklist and what_if, delegating to the slice.
- `fixtures.clausal`: the fixtures below.

## Slice: uk_gdpr_international_transfers.clausal

### Value facts it owns (atom tables; no numbers)

- Key table: `contract_key(Key, Type)` for the nine keys in root order, with Type `crisp`, `enumeration` or `judgement`. Order comes from `contract_key_order([...])`.
- Atom tables:
  - `type_atom(crisp, true)` and `type_atom(crisp, false)`;
  - `type_atom(judgement, A)` for A in true, false, unsure;
  - `enumeration_atom(safeguard_mechanism, A)` for the ten atoms;
  - `enumeration_atom(commission_clauses_document_status, A)` for the three atoms.
- Completion values (unsure excluded):
  - `completion_value(crisp, V)`: true, false;
  - `completion_value(judgement, V)`: true, false;
  - `completion_value(enumeration of Key, V)`: each listed atom.
- Own keys: `own_keys(Query, Keys)` for `safeguards`, `condition`, `permitted`, `approval_power`.
- Referral rows:
  - `referral_row(controller_or_processor_considers_test_met, uk_gdpr_art_46_1a_a_ii, Inputs)`;
  - `referral_row(public_body_parties_consider_test_met, uk_gdpr_art_46_1a_b_ii, Inputs)`;
  - `referral_row(transfer_complies_with_other_provisions, uk_gdpr_art_44a_1_b, Inputs)`;
  - `referral_row(secretary_of_state_considers_test_met, uk_gdpr_art_45a_2, Inputs)`.
  Inputs is the own keys of the query the row belongs to.
- Cite lists: `result_citations(Query, FinalAtom, CiteList)`, exactly as the LIMBS fix them:
  - safeguards: one 32-element list for both atoms;
  - condition: four lists;
  - permitted: one list for both atoms;
  - approval_power: two lists.

### Rules (decision functions on a COMPLETION: every own key bound, no unsure)

The decision functions use one clause per disjoint route, with the verdict folded into the head (C17).

**R1 `safeguards_provided(Completion)`**
- the mechanism is not `no_safeguards` and not `commission_standard_clauses`; or
- the mechanism is `commission_standard_clauses` and the status is `in_force_at_transfer`.

Cites Art 46(1A)(a)(i), 46(2), (3) and s.119A.

**R2 `case_a_holds`**
- R1 holds; and
- `controller_or_processor_considers_test_met` is `true`.

Cites Art 46(1A)(a)(ii), (6) to (8).

**R3 `case_b_holds`**
- the mechanism is `public_body_instrument`; and
- `public_body_parties_consider_test_met` is `true`.

Cites Art 46(1A)(b), 46(2)(a).

**R4 `decision_safeguards(Completion, subject_to_appropriate_safeguards)`**
- R2 holds; or
- R3 holds.

The complement clause gives `not_subject_to_appropriate_safeguards` (R2 and R3 both fail, tested by negation).

**R5 `decision_condition` routes, in order (Art 44A(2), (3))**
- route (a): approval is `true` → `condition_met_by_approval_regulations`;
- route (b): approval is `false`, R4 gives subject, and the route is `not_defeated(point_b, Completion, article_44a_3_defeater)` → `condition_met_by_appropriate_safeguards`;
- route (c): approval is `false`, route (b) does not fire, derogation is `true`, and the route is `not_defeated(point_c, ...)` → `condition_met_by_derogation`;
- otherwise → `condition_not_met`.

**R6 defeater `article_44a_3_defeater(Rule, Completion)`**
- holds for Rule in `point_b` or `point_c`;
- when `transfer_breaches_article_49a_restriction` is `true`;
- called under `once/1`, with no cut.

**R7 `decision_permitted`**
- R5 gives a `condition_met_*` atom and `transfer_complies_with_other_provisions` is `true` → `transfer_permitted`;
- otherwise → `transfer_not_permitted`.

**R8 `decision_approval_power`**
- `secretary_of_state_considers_test_met` is `true` → `approval_regulations_may_be_made`;
- otherwise → `approval_regulations_may_not_be_made`.

**R9 STATUS RULE (the local engine)**
- `completions(Query, Profile, Completions)`: for each own key:
  - absent → each completion value;
  - present unsure → true, false;
  - else the given value.
- `settled(Query, Profile, Atom)`: the sorted findall of decision atoms over completions is `[Atom]`.
- `key_matters(Query, Profile, Key)`: some pair of completions differing only in Key gives different atoms.
- `key_matters_with(Query, Profile, Key, OtherKey, OtherValue)`: the same test with OtherKey fixed to OtherValue.
- `behind(K, L)`: K matters with L fixed to some but not all of L's values, while L matters with K fixed to each of K's values.
- `first_missing(Query, Profile, Key)`: the first absent own key in root order that matters and is behind no absent own key that matters.
- `first_referral(Query, Profile, Key)`: the first present unsure own judgement key in root order that matters.
- `pairs(Query, Profile, Pairs)`: every present own key as `Key-Value`, in root order.
- Exclusive result clauses:
  - settled → `(Atom, CiteList)`;
  - not settled and a first missing key exists → `(indeterminate([Key]), [])`;
  - neither → `(needs_legal_review(open_textured(Key, cite(Cite)), [inputs_relied_on(Pairs)]), [])`.

**R10 INPUT CHECK `uk_gdpr_international_transfers_input_problems/2`**
- `profile_shape_ok`: a proper list (not unbound, not partial) whose every element is a nonvar `attribute(_, _)`. Otherwise the result is `[wrong_type(profile)]`.
- Per contract key in contract order:
  - `duplicate_key(Key)` if it occurs at least twice, with values unread;
  - else `wrong_type(Key)` if its single value is unbound or outside its type atoms.
- Then `unknown_key(Key)` per distinct non-contract key, in first-occurrence order:
  - distinctness uses `==`, so the same variable is one key and distinct variables are two;
  - non-atom keys are kept as given.
- Values of unknown keys are never inspected.
- The check never raises: `memberd/2` is used on ground vocabularies and `==` or `\==` tests are applied before any unification.

**R11 query wrappers**: each of the four questions follows the same sequence:
1. Run the input check.
2. If `Problems \== []`, the result is `(input_problems(Problems), [])`.
3. Otherwise apply R9.

The branches are exclusive via `==` and `\==`, giving one solution.

### Verdict atoms of this slice

All atoms of the four questions and the status compounds listed above.

### Predicates shared with another slice

None. This is the only slice. The kernel keeps only the scaffold floor: the constructors and the root key order.

## Fixtures (named; expected results checked in tests)

- `approved_and_compliant`:
  - profile: approval true, complies true;
  - condition → `condition_met_by_approval_regulations`;
  - permitted → `transfer_permitted`.
- `approved_but_restricted`:
  - profile: approval true, restriction true;
  - condition → `condition_met_by_approval_regulations` (point (a) is not defeated).
- `binding_corporate_rules_route`:
  - profile: approval false, binding_corporate_rules, controller true, derogation false, restriction false, complies true;
  - safeguards → subject;
  - condition → by_appropriate_safeguards;
  - permitted → `transfer_permitted`.
- `commission_clauses_treated_as_not_issued`:
  - profile: commission_standard_clauses, treated_as_not_issued, controller true;
  - safeguards → not_subject.
- `commission_clauses_in_force`:
  - profile: commission_standard_clauses, in_force_at_transfer, controller true;
  - safeguards → subject.
- `public_body_case_b`:
  - profile: public_body_instrument, controller false, public body true;
  - safeguards → subject.
- `derogation_route`:
  - profile: approval false, no_safeguards, derogation true, restriction false;
  - condition → `condition_met_by_derogation`.
- `restriction_defeats`:
  - profile: approval false, restriction true;
  - condition → `condition_not_met`.
- `no_safeguards_only`:
  - profile: no_safeguards;
  - safeguards → not_subject.
- `empty_profile`:
  - safeguards → `indeterminate([safeguard_mechanism])`;
  - condition → `indeterminate([transfer_approved_by_regulations_in_force])`;
  - permitted → `indeterminate([transfer_complies_with_other_provisions])`;
  - approval power → `indeterminate([secretary_of_state_considers_test_met])`.
- `complies_unsure_after_approval`:
  - profile: approval true, complies unsure;
  - permitted → `needs_legal_review(open_textured(transfer_complies_with_other_provisions, cite(uk_gdpr_art_44a_1_b)), [inputs_relied_on([transfer_approved_by_regulations_in_force-true, transfer_complies_with_other_provisions-unsure])])`.
- `secretary_unsure`:
  - approval power → `needs_legal_review(open_textured(secretary_of_state_considers_test_met, cite(uk_gdpr_art_45a_2)), [inputs_relied_on([secretary_of_state_considers_test_met-unsure])])`.
- `secretary_false`:
  - approval power → `approval_regulations_may_not_be_made`.
- `complies_false_settles`:
  - profile: complies false, all else absent;
  - permitted → `transfer_not_permitted`.
- Malformed profiles:
  - `duplicate_and_wrong_type` → `[duplicate_key(safeguard_mechanism), wrong_type(transfer_breaches_article_49a_restriction), unknown_key(colour)]`;
  - `not_a_list` → `[wrong_type(profile)]`;
  - `unbound_value` → `[wrong_type(transfer_approved_by_regulations_in_force)]`;
  - `variable_keys` → `unknown_key` once per distinct variable.

## Tests (seven modes, v2 manifest)

1. Load.
2. Per-rule units (R1 to R8, each positive paired with a negative over the same case).
3. Fixtures against expected results.
4. Status-rule cases (settled, missing-key precedence, behind, referral, PAIRS).
5. Input-check order and totality.
6. Exactly-one-solution counting via `findall`/`length` over every query and fixture.
7. Properties via `validate_props`: totality, determinism, citation completeness, missing-key coverage.
