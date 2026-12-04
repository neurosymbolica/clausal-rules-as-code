# SIGNATURE — ch/swiss_fadp_art24_breach_notification

## 0 Public query surface

The facade answers the headline obligation, DSG Art 24(1): the controller's report to the Commissioner.

`decide_swiss_fadp_art24_breach_notification(PROFILE, swiss_fadp_art24_breach_notification_verdict(STATUS, CITATIONS))`

- STATUS and CITATIONS are exactly RESULT and CITATIONS of `swiss_controller_report_to_commissioner/3` on the same PROFILE.
- `swiss_fadp_art24_breach_notification_status(PROFILE, STATUS)` projects STATUS.
- The eight contract queries (A) to (H) are exported unchanged.

Guarantees:

- **Totality.** Every query yields exactly ONE solution for every term it is given. The input check also catches malformed and partial profiles.
- **Determinism.** No cut and no if-then-else are used. Exclusivity comes from mutually exclusive clause heads and guards over `key_state/3`.
- **No numeric figures.** No statutory number is read, so there are no imported or declared figures. The CHF 250 000 of DSG Arts 60 and 61 is deferred and NOT declared.

### 0.1 Verdict STATUS atoms (replacing the placeholders required, permitted, not_applicable)

Facade STATUS is exactly one of:

- `authority_notification_required`
- `authority_notification_not_required`
- `indeterminate([KEY])`
- `needs_legal_review(open_textured(KEY, cite(CITE)), [inputs_relied_on(PAIRS)])`
- `input_problems(PROBLEMS)`

Other final atoms of the contract, each owned by its own query:

- `report_to_controller_required`, `report_to_controller_not_required`
- `information_of_data_subject_required`, `information_of_data_subject_not_required`, `information_of_data_subject_may_be_restricted_deferred_or_omitted`
- `same`, `differs`, `not_comparable`
- `all_requirements_met`, and the final compound `requirements_not_met(ITEMS)`

The bare atom `indeterminate` is NEVER written.

### 0.2 Profile keys (root_exports and input_contract order)

PROFILE is `[attribute(KEY, VALUE), ...]` and is read only with `profile_get/3` and `profile_lacks/2`. Judgement keys take `true`, `false` or `unsure`. Crisp keys take `true` or `false`. No key is numeric or a date.

| # | Key | Kind | Unit |
|---|---|---|---|
| 1 | `breach_of_data_security` | judgement | DSG 5 h |
| 2 | `breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights` | judgement | DSG 24(1) |
| 3 | `information_necessary_for_protection_of_data_subject` | judgement | DSG 24(4) |
| 4 | `commissioner_requested_information_of_data_subject` | crisp | DSG 24(4) |
| 5 | `article_26_ground_or_statutory_secrecy_obligation_applies` | judgement | DSG 24(5)(a) |
| 6 | `information_impossible_or_requires_disproportionate_effort` | judgement | DSG 24(5)(b) |
| 7 | `information_ensured_comparably_by_public_announcement` | judgement | DSG 24(5)(c) |
| 8 | `personal_data_breach` | judgement | GDPR 33(1) |
| 9 | `breach_unlikely_to_result_in_risk` | judgement | GDPR 33(1) |
| 10 | `report_states_nature_of_breach` | crisp | DSV 15(1)(a) |
| 11 | `report_states_time_and_duration_so_far_as_possible` | judgement | DSV 15(1)(b) |
| 12 | `report_states_categories_and_approximate_number_of_personal_data_so_far_as_possible` | judgement | DSV 15(1)(c) |
| 13 | `report_states_categories_and_approximate_number_of_data_subjects_so_far_as_possible` | judgement | DSV 15(1)(d) |
| 14 | `report_states_consequences_including_risks` | crisp | DSV 15(1)(e) |
| 15 | `report_states_measures_taken_or_planned` | crisp | DSV 15(1)(f) |
| 16 | `report_states_contact_person` | crisp | DSV 15(1)(g) |
| 17 | `data_subject_information_states_nature_of_breach` | crisp | DSV 15(3)+(1)(a) |
| 18 | `data_subject_information_states_consequences_including_risks` | crisp | DSV 15(3)+(1)(e) |
| 19 | `data_subject_information_states_measures_taken_or_planned` | crisp | DSV 15(3)+(1)(f) |
| 20 | `data_subject_information_states_contact_person` | crisp | DSV 15(3)+(1)(g) |
| 21 | `data_subject_information_in_simple_and_understandable_language` | judgement | DSV 15(3) |

There are twelve judgement keys (1, 2, 3, 5, 6, 7, 8, 9, 11, 12, 13, 21) and nine crisp keys (4, 10, 14, 15, 16, 17, 18, 19, 20).

### 0.3 Citation-key atoms

The atoms are canonical, from `_lexicon/citations.yaml`, and never shortened:

- DSG: `ch_fadp_art_5_h`, `ch_fadp_art_24_1`, `ch_fadp_art_24_2`, `ch_fadp_art_24_3`, `ch_fadp_art_24_4`, `ch_fadp_art_24_5`, `ch_fadp_art_24_5_a`, `ch_fadp_art_24_5_b`, `ch_fadp_art_24_5_c`.
- DSV: `ch_fadp_ord_art_15_1`, `ch_fadp_ord_art_15_1_a`, `ch_fadp_ord_art_15_1_b`, `ch_fadp_ord_art_15_1_c`, `ch_fadp_ord_art_15_1_d`, `ch_fadp_ord_art_15_1_e`, `ch_fadp_ord_art_15_1_f`, `ch_fadp_ord_art_15_1_g`, `ch_fadp_ord_art_15_3`.
- EU: `eu_reg_2016_679_art_33_1`.

The deferred units (DSV 15(2), DSG 60, DSG 61) carry NO answer citation. `citations.clausal` records their pins only if the lexicon already holds atoms for them. Their atoms are copied from the lexicon, never invented. `citation_vocabulary` lists exactly the atoms above plus any such lexicon-provided deferred atoms.

### 0.4 Public predicates (one line each)

Contract queries:

- `swiss_controller_report_to_commissioner(Profile, Result, Citations)`: Art 24(1) duty, limbs 1 to 4. Cites `ch_fadp_art_5_h` and `ch_fadp_art_24_1`.
- `swiss_processor_report_to_controller(Profile, Result, Citations)`: Art 24(3) duty, limbs 5 to 8. Cites `ch_fadp_art_5_h` and `ch_fadp_art_24_3`.
- `swiss_information_of_data_subject(Profile, Result, Citations)`: Art 24(4) and (5), limbs 9 to 13.
  - Not-required answer cites `ch_fadp_art_5_h` and `ch_fadp_art_24_4`.
  - The other two final answers add `ch_fadp_art_24_5`.
- `eu_controller_notification_to_supervisory_authority(Profile, Result, Citations)`: GDPR Art 33(1), limbs 14 to 17. Cites `eu_reg_2016_679_art_33_1`.
- `compare_swiss_eu_authority_notification(Profile, SwissResult, EuResult, Difference, ChangedBy)`: the comparison, limbs 18 to 20 (query type #5). ChangedBy is `[cite(ch_fadp_art_24_1), cite(eu_reg_2016_679_art_33_1)]` when Difference is `differs`.
- `swiss_fadp_art24_breach_notification_input_problems(Profile, Problems)`: the bare PROBLEMS list of THE INPUT CHECK. Typed against the 21-key `input_contract`.
- `breach_report_content_check(Profile, Result, Citations)`: limbs 21 to 23. Cites `ch_fadp_art_24_2`, `ch_fadp_ord_art_15_1`, and `ch_fadp_ord_art_15_1_a` to `_g`.
- `data_subject_information_content_check(Profile, Result, Citations)`: limbs 24 to 26. Cites `ch_fadp_ord_art_15_1_a`, `_e`, `_f`, `_g` and `ch_fadp_ord_art_15_3`.

Facade predicates (scaffold names kept):

- `decide_swiss_fadp_art24_breach_notification(Profile, Verdict)`: Verdict is `swiss_fadp_art24_breach_notification_verdict(Status, Citations)`, taken from `swiss_controller_report_to_commissioner/3` (query type #14, headline obligation). Cites DSG 5 h and 24(1).
- `swiss_fadp_art24_breach_notification_status(Profile, Status)`: the Status of the decide verdict, one solution. Cites DSG 5 h and 24(1).
- `swiss_fadp_art24_breach_notification_checklist(Profile, Checklist)`: the justification of the verdict (query type #7). Checklist is a flat list of `item(RequirementId, Status, cite(Key))`. Details:
  - Built with `eval_requirements/4` over `requirement/4` (RequirementId first).
  - Items, in order: `item(breach_of_data_security, S1, cite(ch_fadp_art_5_h))`, then `item(breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, S2, cite(ch_fadp_art_24_1))`.
  - S is `met`, `unmet(Reason)` or `unknown([Key])`, through `check_tri/4`.
  - Absent and unsure both map to `unknown([Key])`. P2 verifies that `check_tri/4` treats `unsure` that way. If it does not, the requirement body maps the three states with three disjoint clauses that still delegate to `check_tri/4` for true and false, so no C15 clone is written.
  - With input problems the checklist is the single item `item(input_check, unmet(input_problems(Problems)), cite(ch_fadp_art_24_1))`.
  - The checklist is a justification view only. The verdict always comes from the limbs, never from `assess/6`.
- `swiss_fadp_art24_breach_notification_obligations(Profile, Obligations)`: what must be done (query type #14). Obligations is a flat list of four `obligation(Duty, Result, Citations)` terms, in this fixed order:
  1. `controller_report_to_commissioner`
  2. `processor_report_to_controller`
  3. `controller_information_of_data_subject`
  4. `controller_notification_to_supervisory_authority`

  Each Result and Citations is copied from its query. The predicate yields one solution. It is a list-valued argument, never read as a scalar.
- `swiss_fadp_art24_breach_notification_what_if(Profile, Key, Value, Verdict)`: the decide verdict on Profile with Key set to Value. Implementation:
  - Uses `what_if/5` of `kit/query_combinators` with the closure `decide_swiss_fadp_art24_breach_notification`.
  - P2 verifies that its `override_key/4` handles attribute lists. If not, it uses `profile_set/3` of formalize_lib and then decide.
  - The overridden profile passes through the input check, so a bad Value gives `input_problems`.
- `swiss_fadp_art24_breach_notification_fixture(Name, Profile)`: the named test profiles of section 3. Keep the scaffold's fixture predicate name if it differs.

Result constructors (exported, never called as queries): `requirements_not_met/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

### 0.5 Planned reuse (manifest `uses:`)

- **formalize_lib:**
  - `profile_get/3`, `profile_lacks/2` (key reading by presence, then value);
  - `profile_keys/2` (key scan of a well-shaped list in the input check);
  - `profile_set/3` (what-if fallback);
  - `eval_requirements/4`, `check_tri/4` (checklist);
  - `item/3`, `attribute/2`, `unknown/1`, `unmet/1` (vocabulary).
- **kit/query_combinators:** `what_if/5` (facade what-if).
- **validate_props (tests only):** `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1`.
- **Considered and not used:**
  - `kit/deadline_lib` and `library(datetime)`: no deadline is computed and no date is read.
  - `kit/compliance_lib`: no deny-overrides lattice is needed. Each duty is one limb ladder.
  - `ratio_bps` and `check_gte`: no figures.
  - `or_status/2` and `and_status/2`: P2 checks their status vocabulary. If it is not met, unmet or unknown over tri-state atoms, the local head-folded fold below is used.

## 1 Layout (unchanged)

`kernel -> citations -> parameters -> swiss_fadp_art24_breach_notification -> queries -> fixtures -> package facade`

- **kernel.clausal** (shared floor). Only predicates used by the slice AND by queries or the facade:
  - `key_state(Profile, Key, State)`: State is `absent`, `true`, `false`, `unsure` or `other`. Five disjoint clauses: `profile_lacks/2` for `absent`; `profile_get/3` plus a value guard for the rest. It is called only after the input check passed, so no key is duplicated and `profile_get/3` yields once.
  - `key_occurs_identically(Key, Keys)`: membership by `==`, for the input check.
- **citations.clausal.** `citation_vocabulary/1` and the pin metadata (unit id, file sha256, fetch date 2026-11-14, German authoritative).
- **parameters.clausal.** No statutory figure. The TODO is replaced by a comment stating that the order reads no number (reading 3: 'so rasch als möglich'). The CHF 250 000 fine is deferred.
- **queries.clausal.** The eight contract queries, each delegating to the slice.
- **fixtures.clausal.** Section 3.
- **Facade.** Section 0.4.

## 2 Determination slice: swiss_fadp_art24_breach_notification.clausal

This slice is self-contained. It owns every value fact and rule of the order.

### 2.1 VALUE facts it owns

There are no thresholds, periods or money figures. The statutory value facts are tables:

- **`contract_key(Key, Kind)`.** 21 rows in root_exports order. Kind is `judgement` or `crisp`. Used by the input check and the input_contract.
- **`answer_citations(QueryId, FinalResultClass, Citations)`.** The fixed lists of Q10:
  - controller: `[cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_1)]`;
  - processor: `[cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_3)]`;
  - information, not-required: `[cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_4)]`;
  - information, required or may-be-restricted: `[cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_4), cite(ch_fadp_art_24_5)]`;
  - EU: `[cite(eu_reg_2016_679_art_33_1)]`;
  - report content: the nine DSG 24(2) and DSV 15(1) cites;
  - information content: the five DSV cites;
  - comparison CHANGED_BY: `[cite(ch_fadp_art_24_1), cite(eu_reg_2016_679_art_33_1)]`.
- **`referral_row(QueryId, Key, CitationKey)`.** The firing referral rows:

  | Query | Key | Citation |
  |---|---|---|
  | controller | `breach_of_data_security` | `ch_fadp_art_5_h` |
  | controller | high-risk key | `ch_fadp_art_24_1` |
  | processor | `breach_of_data_security` | `ch_fadp_art_5_h` |
  | information | `breach_of_data_security` | `ch_fadp_art_5_h` |
  | information | `information_necessary_for_protection_of_data_subject` | `ch_fadp_art_24_4` |
  | information | letter a key | `ch_fadp_art_24_5_a` |
  | information | letter b key | `ch_fadp_art_24_5_b` |
  | information | letter c key | `ch_fadp_art_24_5_c` |
  | EU | `personal_data_breach` | `eu_reg_2016_679_art_33_1` |
  | EU | `breach_unlikely_to_result_in_risk` | `eu_reg_2016_679_art_33_1` |
  | report content | key 11 | `ch_fadp_ord_art_15_1_b` |
  | report content | key 12 | `ch_fadp_ord_art_15_1_c` |
  | report content | key 13 | `ch_fadp_ord_art_15_1_d` |
  | information content | key 21 | `ch_fadp_ord_art_15_3` |

  Crisp keys have no referral row.
- **`query_inputs(QueryId, Keys)`.** The `inputs` of each query in root_exports order, per THE PAIRS RULE.
- **`content_item(QueryId, Key, Item)`.** In ITEMS order.
  - Report content: key 10 `nature_of_breach`, 11 `time_and_duration`, 12 `categories_and_approximate_number_of_personal_data`, 13 `categories_and_approximate_number_of_data_subjects`, 14 `consequences_including_risks`, 15 `measures_taken_or_planned`, 16 `contact_person`.
  - Information content: key 17 `nature_of_breach`, 18 `consequences_including_risks`, 19 `measures_taken_or_planned`, 20 `contact_person`, 21 `simple_and_understandable_language`.

### 2.2 Rules

All status outputs are folded into clause heads (C17). There is no `!`, `->` or `*->`. Disjointness is by guards on `key_state/3` results.

**R0 THE INPUT CHECK: `swiss_fadp_art24_breach_notification_input_problems/2`.**

- **Shape.** The profile is shaped when it is a proper list (`is_list/1`) whose every element is nonvar and of the form `attribute(_, _)`. Otherwise PROBLEMS is `[wrong_type(profile)]`. Two disjoint clauses decide this, so unbound, partial and odd-element profiles never raise.
- **Contract keys.** For each contract key, in `contract_key/2` order:
  - `duplicate_key(Key)` if it occurs more than once (by `==`); its values are not read;
  - else `wrong_type(Key)` if its single value is unbound or outside its kind;
  - else nothing.
- **Unknown keys.** Then `unknown_key(Key)` once per non-contract key, by `==` identity, in order of first occurrence. Its value is never checked.
- **Result.** Exactly one solution, built with findall over disjoint per-key classification clauses.

**R1 Gate.** Each query has two disjoint top clauses:

- PROBLEMS non-empty: Result is `input_problems(PROBLEMS)` and Citations is `[]`; the comparison gives `input_problems` on both sides, `not_comparable` and `[]`.
- PROBLEMS = `[]`: the limbs below.

**R2 Controller report (limbs 1 to 4).** States S1 (breach) and S2 (high risk) come from `key_state/3`. The decision table, with mutually exclusive clauses:

1. S1 = false, or S1 is not false and S2 = false: `authority_notification_not_required`.
2. Both true: `authority_notification_required`.
3. Else, if S1 is absent: `indeterminate([breach_of_data_security])`.
4. Else, if S2 is absent: `indeterminate([breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights])`.
5. Else, if S1 is unsure: referral on `breach_of_data_security`.
6. Else S2 is unsure: referral on the high-risk key.

**R3 Processor report (limbs 5 to 8).** S1 = false gives not required. S1 = true gives required. Absent gives `indeterminate([breach_of_data_security])`. Unsure gives a referral citing `ch_fadp_art_5_h`.

**R4 Information of the data subject (limbs 9 to 13).**

- **`ground_state(Profile, State)`.** One clause per State:
  - `met`: necessary is true; OR necessary is not true and commissioner is true. The two routes are disjoint, so there is no double witness.
  - `failed`: both false.
  - `open`: otherwise.
- **`exception_state(Profile, State)`.** A left-to-right Kleene-OR fold over the three Art 24(5) key states, with head-folded clauses: `held` if any is true, `all_failed` if all are false, `open` otherwise. The first true decides, so there is one witness.
- **Decision steps:**
  1. S1 = false, or ground `failed`: not required.
  2. S1 true, ground `met`, exception `held`: may be restricted, deferred or omitted.
  3. S1 true, ground `met`, exception `all_failed`: required.
  4. NEEDED, in root_exports order:
     - `breach_of_data_security` if absent;
     - if the ground is not met: key 3 if absent, then key 4 if absent;
     - if the exception is not held: each of keys 5 to 7 that is absent.
     If NEEDED is non-empty, give `indeterminate([First])`.
  5. Otherwise the first unsure key, in root_exports order, among:
     - S1;
     - key 3, if the ground is not met;
     - keys 5 to 7, if the exception is not held.
     Give a referral with that key's `referral_row`.

  NEEDED is computed by findall over a disjoint `needed_key/2` and the first element taken, so the step gives one solution.

**R5 EU notification (limbs 14 to 17).** Mirrors R2, with polarity:

- `personal_data_breach` = false, or `breach_unlikely_to_result_in_risk` = true: not required.
- `personal_data_breach` true and `breach_unlikely_to_result_in_risk` false: required.
- Else the first absent key, then the first unsure key. The referral cites `eu_reg_2016_679_art_33_1`.

**R6 Comparison (limbs 18 to 20).**

- Call R2 and R5 once each and copy both Results unchanged, PAIRS included.
- `difference/3` decides Difference:
  - `same`: both are final atoms and equal;
  - `differs`: both are final atoms and unequal;
  - `not_comparable`: either is a compound.
- CHANGED_BY is the fixed pair for `differs`, else `[]`.

**R7 Report content (limbs 21 to 23).**

- **Absent first.** The first absent key of keys 10 to 16 gives `indeterminate([Key])`, even if another key is false or unsure.
- **Then unsure.** Else the first unsure key gives a referral with its `referral_row`.
- **Else final.** ITEMS is the findall of `content_item` items whose key is false, in table order. `[]` gives `all_requirements_met`; otherwise `requirements_not_met(ITEMS)`. Both carry the same nine cites.

**R8 Information content (limbs 24 to 26).** Same as R7 over keys 17 to 21, with the five cites. The referral exists for key 21 only.

**R9 PAIRS.** `pairs_relied_on(QueryId, Profile, Pairs)` is the findall of `Key-Value` over `query_inputs(QueryId, Keys)` for each key that is present, in order. Absent keys are omitted and the unsure key is included. CONTEXT is exactly `[inputs_relied_on(Pairs)]`, with no provenance element.

### 2.3 Verdict atoms

The atoms are those of section 0.1. Each query uses only its own atoms.

### 2.4 Predicates shared with another slice

There is no other slice. The only kernel predicates are `key_state/3` and `key_occurs_identically/2`. They are used here and by the facade checklist and obligations. Nothing else moves to the kernel.

### 2.5 Tests (per-rule; the seven scaffold test modes kept)

Each limb has a positive test and a paired negative test over the same case. Answer counts are checked with `findall` plus `length(Answers, 1)` on every query and every fixture (the COUNTING rule).

Input-check cases:

- unbound profile, partial list, `[foo]`;
- an unbound key used twice versus two distinct unbound keys;
- a duplicate key with equal values gives `duplicate_key` only;
- an unknown key with an unbound value gives `unknown_key` only;
- `unsure` on a crisp key gives `wrong_type`;
- a string `"true"` gives `wrong_type`.

Property runs use `validate_props`: totality, determinism, citation completeness, and missing-key coverage. ITEMS order is asserted exactly. Citations are compared as sorted sets.

## 3 Fixtures (worked examples, expected answers)

| Name | Profile (other keys absent) | Expected |
|---|---|---|
| `ransomware_high_risk` | breach true, high risk true | controller `authority_notification_required` |
| `lost_laptop_encrypted` | breach true, high risk false | controller not required; processor required |
| `no_breach` | breach false | controller, processor and information all not required |
| `breach_unknown_risk_unsure` | breach absent, high risk unsure | controller `indeterminate([breach_of_data_security])` |
| `risk_unsure` | breach true, high risk unsure | controller needs_legal_review(open_textured(high-risk key, cite(ch_fadp_art_24_1)), [inputs_relied_on([breach_of_data_security-true, high-risk key-unsure])]) |
| `commissioner_request_with_announcement` | breach true, necessary false, commissioner true, announcement true | information may be restricted, deferred or omitted (Q1) |
| `information_required` | breach true, necessary true, keys 5 to 7 false | information required |
| `information_commissioner_missing` | breach true, necessary unsure, commissioner absent | `indeterminate([commissioner_requested_information_of_data_subject])` |
| `swiss_no_eu_yes` | breach true, high risk false, personal_data_breach true, unlikely false | compare: not_required / required / differs / the two threshold cites |
| `compare_not_comparable` | breach absent, personal_data_breach false | swiss `indeterminate([breach_of_data_security])`, eu not required, `not_comparable`, `[]` |
| `report_missing_contact` | keys 10 to 15 true, 16 false | `requirements_not_met([contact_person])` |
| `report_two_missing` | 10 false, 16 false, 11 to 15 true | `requirements_not_met([nature_of_breach, contact_person])` |
| `report_absent_beats_unsure` | 10 absent, 11 unsure, rest true | `indeterminate([report_states_nature_of_breach])` |
| `information_language_unsure` | 17 to 20 true, 21 unsure | referral citing `ch_fadp_ord_art_15_3` |
| `bad_crisp_value` | commissioner `unsure` | every query `input_problems([wrong_type(commissioner_requested_information_of_data_subject)])` |
