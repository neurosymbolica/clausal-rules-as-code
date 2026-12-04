# SIGNATURE — eu/data_protection/gdpr_procedural_hearing_and_file

Drafter's plan, not lawyer-reviewed, not legal advice.

## Public query surface

### Called contract (scored, non-negotiable)

There are seven contract predicates. Each takes PROFILE first and yields exactly ONE solution per call. The four facade predicates required by the scaffold are thin wrappers over them, so they never fork answers.

- **`gdpr_procedural_hearing_and_file_input_problems/2`** runs first for every query. If PROBLEMS is non-empty, the query gives RESULT `input_problems(PROBLEMS)` and CITATIONS `[]`.
- **Final answers** carry the fixed CITATIONS for their OUTCOME.
- **Status answers** carry `[]`.

### Determinism

There is no cut and no if-then-else. Every route is a separate clause with disjoint guards (`profile_has/2` against `profile_lacks/2`, and distinct values). Ground outcomes are folded into clause heads (C17). Duplicate keys are caught by the input check before any limb runs, so `profile_get/3` meets each key at most once.

### Statutory figures

Statutory figures are owned by the slice (`gdpr_procedural_hearing_and_file.clausal`). Nothing is imported from the sibling domain.

## Verdict STATUS atoms (replace `required / permitted / not_applicable`)

### Final OUTCOME atoms

| Query | Outcomes |
|---|---|
| `preliminary_findings_check` | `requirements_met`, `requirements_not_met` (inside `checklist_result(OUTCOME, UNMET)`) |
| `time_limit_check` | `time_limit_within_the_bounds`, `time_limit_shorter_than_three_weeks`, `time_limit_longer_than_six_weeks` (bare atom) |
| `complainant_findings_check` | `findings_to_be_provided_to_the_complainant`, `no_provision_under_article_20` (bare atom) |
| `new_elements_hearing_check` | `views_to_be_heard_before_submission`, `no_duty_under_article_22_1` (bare atom) |
| `file_access_check` | `not_in_the_administrative_file`, `excluded_correspondence_or_deliberations`, `excluded_confidential_information`, `objection_access_not_necessary`, `access_to_be_granted`, `access_to_objection_to_be_granted`, `no_access_right_for_the_complainant` (inside `access_result(OUTCOME, BASIS)`) |
| `confidentiality_claim_check` | `requirements_met`, `requirements_not_met`, `requirements_not_met_authority_may_assume_not_confidential` (inside `checklist_result(OUTCOME, UNMET)`) |

### Status compounds (CITATIONS always `[]`)

- `indeterminate([KEY])`. The bare atom `indeterminate` is never written.
- `needs_legal_review(open_textured(INPUT, cite(CITATION)), [inputs_relied_on(PAIRS)])`
- `needs_legal_review(cross_reference_unresolved(cite(eu_reg_2025_2518_art_24_2), cite(more_favourable_national_access_rules_statement)), [resolution(cite(more_favourable_national_access_rules_statement), not_attempted), inputs_relied_on([national_law_grants_more_favourable_access_to_the_file-absent])])`
- `input_problems(PROBLEMS)`, where PROBLEMS holds `duplicate_key(KEY)`, `wrong_type(KEY)`, `unknown_key(KEY)` and, for `time_limit_check` only, `wrong_type(window)`.

### Checklist item atoms (UNMET, in order)

- **preliminary_findings_check**: `findings_of_the_investigation`, `all_the_facts`, `list_of_evidence_relied_upon`, `entire_legal_assessment`, `corrective_measures_considered`, `main_elements_for_the_fine`, `reply_time_limit`, `access_to_the_administrative_file`, `exhaustive_and_sufficiently_clear_allegations`.
- **confidentiality_claim_check**: `clear_identification_of_the_information`, `reasons_for_the_confidentiality_claimed`, `full_version_of_the_information`, `proposed_non_confidential_version`, `required_identification_of_documents_and_persons`, `substantiation_for_each_document_or_part`, `redacted_non_confidential_version`, `concise_description_of_each_redaction`.

### Result constructors

Exported, never called as queries: `checklist_result/2`, `access_result/2`, `outside_fact/2`, `attested/2`, `attestation/4`, `url/2`, `document/2`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `cross_reference_unresolved/2`, `resolution/2`, `inputs_relied_on/1`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

## Profile keys

PROFILE is `[attribute(KEY, VALUE), ...]`. It holds at most 36 keys, in this root_exports / input_contract order. Every key is optional. No dates are used: windows are bare non-negative integers of days, with the unit suffix `_days`.

Types:

- `boolean`: the atoms `true` and `false`.
- `judgement`: `true`, `false` or `unsure`.
- `days`: `non_negative_integer`.
- `outside_fact`: `attested(true|false, attestation(BY, AT, REASON, EVIDENCE))`, the whole term ground.

| # | Key | Type | Read by |
|---|---|---|---|
| 1 | preliminary_findings_include_findings_of_the_investigation | boolean | preliminary_findings_check |
| 2 | preliminary_findings_set_out_all_the_facts | boolean | preliminary_findings_check |
| 3 | preliminary_findings_include_list_of_evidence_relied_upon | boolean | preliminary_findings_check |
| 4 | preliminary_findings_set_out_entire_legal_assessment | boolean | preliminary_findings_check |
| 5 | preliminary_findings_indicate_corrective_measures_considered | boolean | preliminary_findings_check |
| 6 | administrative_fine_considered | boolean (gate) | preliminary_findings_check |
| 7 | preliminary_findings_list_main_elements_for_the_fine | boolean (gated by 6) | preliminary_findings_check |
| 8 | reply_time_limit_set_on_notification | boolean | preliminary_findings_check |
| 9 | file_access_provided_on_notification | boolean | preliminary_findings_check |
| 10 | allegations_presented_exhaustively_and_sufficiently_clearly | judgement | preliminary_findings_check |
| 11 | preliminary_findings_reply_time_limit_days | days | time_limit_check (preliminary_findings_reply) |
| 12 | complainant_views_time_limit_days | days | time_limit_check (complainant_views) |
| 13 | new_elements_views_time_limit_days | days | time_limit_check (new_elements_views) |
| 14 | confidentiality_substantiation_time_limit_days | days | time_limit_check (confidentiality_substantiation) |
| 15 | complaint_received_on_matter_of_preliminary_findings | boolean | complainant_findings_check |
| 16 | complaint_handled_jointly_with_other_complaints | boolean | complainant_findings_check |
| 17 | part_of_complaint_handled_separately | boolean | complainant_findings_check |
| 18 | investigation_scope_modified_in_preliminary_findings | boolean | complainant_findings_check |
| 19 | revised_draft_decision_finds_infringement | boolean | new_elements_hearing_check |
| 20 | lead_authority_determined_new_elements_in_revised_draft | boolean | new_elements_hearing_check |
| 21 | document_kind | document_kind_atom: internal_communication_within_a_supervisory_authority, document_outside_the_administrative_file, correspondence_or_deliberations_between_supervisory_authorities, relevant_and_reasoned_objection_relied_on_for_revised_draft, other_document_in_the_administrative_file | file_access_check |
| 22 | document_contains_confidential_information_under_article_25_1 | judgement | file_access_check |
| 23 | access_to_objection_necessary_to_make_views_known | judgement | file_access_check |
| 24 | access_requester | access_requester_atom: party_under_investigation, complainant | file_access_check |
| 25 | decision_liable_to_affect_complainant_adversely | judgement | file_access_check |
| 26 | national_law_grants_more_favourable_access_to_the_file | outside_fact | file_access_check |
| 27 | confidential_information_clearly_identified | boolean | confidentiality_claim_check |
| 28 | reasons_for_confidentiality_given | boolean | confidentiality_claim_check |
| 29 | full_version_provided | boolean | confidentiality_claim_check |
| 30 | proposed_non_confidential_version_provided_where_possible | judgement | confidentiality_claim_check |
| 31 | identification_required_by_the_authority | boolean (gate) | confidentiality_claim_check |
| 32 | required_identification_provided | boolean (gated by 31) | confidentiality_claim_check |
| 33 | substantiation_time_limit_set | boolean (gate) | confidentiality_claim_check |
| 34 | claims_substantiated_for_each_document_or_part_within_the_time_limit | boolean (gated by 33) | confidentiality_claim_check |
| 35 | redacted_non_confidential_version_proposed_where_possible_within_the_time_limit | judgement (gated by 33) | confidentiality_claim_check |
| 36 | concise_description_of_each_redaction_provided_within_the_time_limit | boolean (gated by 33) | confidentiality_claim_check |

The key counts are: 23 crisp keys, 6 judgement keys, 4 day keys, 2 enumeration keys and 1 outside fact.

The argument `WINDOW` of `time_limit_check` is the type `window`. It is one of `preliminary_findings_reply`, `complainant_views`, `new_elements_views`, `confidentiality_substantiation`. A bad WINDOW is reported as `wrong_type(window)`.

The outside fact (`outside_facts:`) is:

- key: `national_law_grants_more_favourable_access_to_the_file`
- citation: `eu_reg_2025_2518_art_24_2`
- target: `more_favourable_national_access_rules_statement`
- kind: attested (fetcher: none)

## Citation-key atoms (canonical lexicon scheme, `_lexicon/citations.yaml`)

### Emitted by queries (citation_vocabulary)

`eu_reg_2025_2518_art_19_2`, `eu_reg_2025_2518_art_19_4`, `eu_reg_2025_2518_art_19_5`, `eu_reg_2025_2518_art_19_6`, `eu_reg_2025_2518_art_20_1`, `eu_reg_2025_2518_art_20_3`, `eu_reg_2025_2518_art_20_3_a`, `eu_reg_2025_2518_art_20_3_b`, `eu_reg_2025_2518_art_20_3_c`, `eu_reg_2025_2518_art_22_1`, `eu_reg_2025_2518_art_22_2`, `eu_reg_2025_2518_art_24_1`, `eu_reg_2025_2518_art_24_2`, `eu_reg_2025_2518_art_24_3`, `eu_reg_2025_2518_art_24_3_a`, `eu_reg_2025_2518_art_24_3_b`, `eu_reg_2025_2518_art_24_4`, `eu_reg_2025_2518_art_25_1`, `eu_reg_2025_2518_art_25_2`, `eu_reg_2025_2518_art_25_3`, `eu_reg_2025_2518_art_25_4`, `eu_reg_2025_2518_art_25_5`, `eu_reg_2025_2518_art_25_5_a`, `eu_reg_2025_2518_art_25_5_b`, `eu_reg_2025_2518_art_25_5_c`, `eu_reg_2025_2518_art_25_6`.

### Deferred (recorded in citations.clausal, never emitted)

`eu_reg_2025_2518_art_19_1`, `eu_reg_2025_2518_art_19_7`, `eu_reg_2025_2518_art_20_2`, `eu_reg_2025_2518_art_25_7`.

### Referral target (not a citation of the act)

`more_favourable_national_access_rules_statement`.

No shortened citation atom is ever invented.

## Public predicates

### Called contract

- `preliminary_findings_check(Profile, Result, Citations)`: checklist of the notified preliminary findings, read in item order with the fine gate. Cites art_19_2, art_19_4, art_19_5, art_19_6.
- `time_limit_check(Profile, Window, Result, Citations)`: compares the stated window in days with 21 and 42 days (cap only for confidentiality_substantiation). Cites art_19_5, art_20_1, art_22_2 or art_25_5, according to Window.
- `complainant_findings_check(Profile, Result, Citations)`: any one of four facts makes the findings due to the complainant. Cites art_20_1, art_20_3, art_20_3_a, art_20_3_b, art_20_3_c.
- `new_elements_hearing_check(Profile, Result, Citations)`: a revised draft decision that finds an infringement, plus a determination of new elements, means the parties must be heard before submission. Cites art_22_1, adding art_22_2 when the parties must be heard.
- `file_access_check(Profile, Result, Citations)`: five-step access ladder for one document. Cites art_24_1 to art_24_4, art_24_3_a and art_24_3_b, art_25_1 and art_25_2, according to the outcome.
- `confidentiality_claim_check(Profile, Result, Citations)`: Art 25(3) to 25(5) checklist with the Art 25(6) consequence. Cites art_25_3, art_25_4, art_25_5, art_25_5_a, art_25_5_b, art_25_5_c, adding art_25_6 when the authority may assume not confidential.
- `gdpr_procedural_hearing_and_file_input_problems(Profile, Problems)`: typed input check. It never fails and never raises. No citation.

### Scaffold facade

The facade names are kept. The first argument is a QUESTION term naming the query:

- `question(preliminary_findings_check, Profile)`
- `question(time_limit_check, Profile, Window)`
- `question(complainant_findings_check, Profile)`
- `question(new_elements_hearing_check, Profile)`
- `question(file_access_check, Profile)`
- `question(confidentiality_claim_check, Profile)`

The facade predicates are:

- `decide_gdpr_procedural_hearing_and_file(Question, gdpr_procedural_hearing_and_file_verdict(Result, Citations))`: dispatches to the named contract query, with one clause per query name. It carries that query's citations.
- `gdpr_procedural_hearing_and_file_status(Question, Status)`: Status is the bare OUTCOME atom of a final answer, taken from `checklist_result/2` or `access_result/2`, or the status compound itself. It carries that query's citations.
- `gdpr_procedural_hearing_and_file_checklist(Question, Checklist)`: for the two checklist queries, Checklist is a list of `item(ItemAtom, met | unmet | unknown([Key]) | referred(Key), cite(Citation))` in item order. It only explains the answer and is never scored. Cites art_19_2 to art_19_6 or art_25_3 to art_25_6.
- `gdpr_procedural_hearing_and_file_what_if(Question, Key, Value, Verdict)`: re-runs `decide_gdpr_procedural_hearing_and_file/2` with Key overridden to Value, using `kit/query_combinators` `override_key/4` and `what_if/5`. It returns that query's verdict and carries its citations.
- `fixture(Name, Question)` in `fixtures.clausal`. The named profiles are:
  - `findings_complete`
  - `findings_missing_fine_elements`
  - `findings_unsure_allegations`
  - `reply_window_20_days`, `reply_window_21_days`, `reply_window_42_days`, `reply_window_43_days`
  - `substantiation_window_0_days`
  - `complaint_handled_jointly`
  - `complainant_all_false`
  - `revised_draft_no_infringement`
  - `party_other_document`
  - `complainant_adverse_true`
  - `complainant_national_law_attested_true`
  - `complainant_national_law_absent`
  - `internal_note`
  - `objection_unsure_necessity`
  - `claim_late_substantiation`
  - `claim_only_reasons_missing`
  - `bad_profile_not_a_list`

## Planned reuse (manifest `uses:`)

- **`formalize_lib`**: `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `memberd/2`, `not_member/2`. These handle all profile access. No hand-rolled lookup.
- **`kit/query_combinators`**: `override_key/4` and `what_if/5`, for the what_if facade.
- **`validate_props`**, in tests: `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2` (20/21/42/43 and 0/42/43 days), `prop_missing_key_coverage/3`.
- **Not used**, with reasons:
  - `check_tri/4`: unsure must refer here, not be read as unknown.
  - `compliance_lib`: its deny-overrides modality lattice does not fit fixed ordered ladders. The #13 query type is served by `preliminary_findings_check`, `file_access_check` and `confidentiality_claim_check`.
  - `deadline_lib` and `library(datetime)`: no date is computed.
  - `currency_vocab`, `vat_category`, `country`: not relevant.
- **`constant_value/2`**: the window figures are declared once in the slice and read with `#Name`.

## Determination slice: `gdpr_procedural_hearing_and_file.clausal`

This is the one self-contained slice for the right to be heard and access to the file. It owns every rule, value fact, item table, citation table, verdict atom and the input check.

### Statutory VALUE facts (owned here)

- `:- constant_value(three_weeks_days, 21).` Art 19(5), 20(1), 22(2): 'no shorter than three weeks'.
- `:- constant_value(six_weeks_days, 42).` Art 19(5), 20(1), 22(2), 25(5): 'no longer than six weeks'.
- `window_day_key(Window, DayKey)`, four facts:
  - preliminary_findings_reply maps to preliminary_findings_reply_time_limit_days;
  - complainant_views maps to complainant_views_time_limit_days;
  - new_elements_views maps to new_elements_views_time_limit_days;
  - confidentiality_substantiation maps to confidentiality_substantiation_time_limit_days.
- `window_has_floor(Window)`: true for the first three windows only.
- `window_citations(Window, Citations)`: four facts (see the contract).
- `checklist_row(Query, Position, Key, Role, ItemAtom)`:
  - Role is `plain_item`, `gate(GatedKeys)` or `gated_item(GateKey)`;
  - the 9 rows of preliminary_findings_check plus the fine gate, and the 8 items plus 2 gates of confidentiality_claim_check, in contract order.
- `judgement_key(Key)` and `referral_citation(Key, Citation)`: six facts each.
  - allegations_presented_exhaustively_and_sufficiently_clearly maps to art_19_2;
  - document_contains_confidential_information_under_article_25_1 maps to art_25_1;
  - access_to_objection_necessary_to_make_views_known maps to art_24_4;
  - decision_liable_to_affect_complainant_adversely maps to art_24_2;
  - proposed_non_confidential_version_provided_where_possible maps to art_25_3;
  - redacted_non_confidential_version_proposed_where_possible_within_the_time_limit maps to art_25_5_b.
- `article_25_6_item(ItemAtom)`: true for required_identification_of_documents_and_persons, substantiation_for_each_document_or_part, redacted_non_confidential_version and concise_description_of_each_redaction.
- `contract_key(Position, Key, Type)`: 36 facts, the input_contract order.
- `query_reads(Query, Keys)`: the reads lists, which the PAIRS rule uses.
- `outcome_citations(Query, Outcome, Citations)`: the FINAL CITATIONS table, exactly as in THE LIMBS.

### Rules and requirements

**R0. Input check.**

1. Check the shape:
   - the profile must be a proper list (walk the tails with `var/1` guards, no binding);
   - every element must be nonvar `attribute(K, V)`;
   - no K may be a compound that holds a variable.
   - Otherwise PROBLEMS is `[wrong_type(profile)]` alone.
2. For each contract key in contract order:
   - give `duplicate_key(K)` if it occurs twice or more (identity `==`);
   - else give `wrong_type(K)` if its value is outside its type (non-ground values included);
   - the outside-fact value must be the ground `attested(true|false, attestation(_,_,_,_))`.
3. Give `unknown_key(K)` for each key outside the contract, deduplicated by `==`, in order of first occurrence. Its value is never checked.
4. For time_limit_check, append `wrong_type(window)` when WINDOW is unbound or not one of the four atoms.

The check yields exactly one solution and never raises. It reaches its result through disjoint guards, without cut.

**R1. Checklist ladder** (preliminary_findings_check, confidentiality_claim_check). A key is needed in three cases:

- a plain item is always needed;
- a gate is needed unless every key it gates is present with the value true;
- a gated item is needed only when its gate is true.

The ladder then runs in three steps:

1. If a needed key is absent, the result is `indeterminate([FirstNeededAbsentKey])`.
2. Otherwise, if a needed judgement is unsure, the result is `open_textured` on the first such key, with PAIRS.
3. Otherwise the result is `checklist_result(Outcome, Unmet)`:
   - Unmet is the item atoms of the needed items whose value is false, in order;
   - for preliminary_findings_check, Outcome is `requirements_met` when Unmet is `[]`, else `requirements_not_met`;
   - for confidentiality_claim_check, Outcome is `requirements_met` when Unmet is `[]`, else `requirements_not_met_authority_may_assume_not_confidential` when Unmet holds an `article_25_6_item`, else `requirements_not_met`.

In preliminary_findings_check the judgement is the last row.

**R2. time_limit_check.**

- If the day key is absent, the result is `indeterminate([DayKey])`.
- For a window with a floor:
  - D < #three_weeks_days gives `time_limit_shorter_than_three_weeks`;
  - D > #six_weeks_days gives `time_limit_longer_than_six_weeks`;
  - otherwise the result is `time_limit_within_the_bounds`.
- For confidentiality_substantiation:
  - D > 42 gives `time_limit_longer_than_six_weeks`;
  - 0 =< D =< 42 gives `time_limit_within_the_bounds`.

**R3. complainant_findings_check.**

- If any of keys 15 to 18 is true, the result is `findings_to_be_provided_to_the_complainant`.
- Else, if one is absent, the result is `indeterminate([FirstAbsent])`.
- Else the result is `no_provision_under_article_20`.

One clause per route. The 'any true' route has a single witness through a first-true index, so there are no duplicate solutions.

**R4. new_elements_hearing_check.**

- If either key is false, the result is `no_duty_under_article_22_1`.
- Else, if one is absent, the result is `indeterminate([FirstAbsent])`.
- Else the result is `views_to_be_heard_before_submission`.

The false route has a single witness through the first false key.

**R5. file_access_check ladder.** The ladder threads a Pending state, `none` or `pending(FirstUnsureKey)`. ACCESS is `access_to_objection_to_be_granted` for an objection, and `access_to_be_granted` otherwise.

1. **document_kind**:
   - absent gives `indeterminate([document_kind])`;
   - an internal communication or an outside document DECIDES `not_in_the_administrative_file`;
   - correspondence DECIDES `excluded_correspondence_or_deliberations`;
   - an objection or another file document PASSES.
2. **Confidentiality judgement**:
   - absent gives indeterminate;
   - true DECIDES `excluded_confidential_information`;
   - unsure is remembered;
   - false PASSES.
3. **Necessity**, for an objection only:
   - absent gives indeterminate;
   - false DECIDES `objection_access_not_necessary`;
   - unsure is remembered;
   - true PASSES.
4. **Requester and adverse effect**:
   - a party, or adverse effect true, DECIDES ACCESS;
   - else an absent requester names `access_requester`;
   - else (a complainant) absent adverse effect names `decision_liable_to_affect_complainant_adversely`, unsure is remembered, and false PASSES.
5. **National rules**:
   - absent gives THE ABSENT REFERRAL;
   - attested true DECIDES ACCESS with BASIS `[outside_fact(national_law_grants_more_favourable_access_to_the_file, Attested)]`;
   - attested false DECIDES `no_access_right_for_the_complainant` with that BASIS.

How DECIDES resolves:

- with Pending `none`, it gives `access_result(Outcome, Basis)` with the outcome citations;
- with `pending(Key)`, it gives `open_textured(Key, cite(ReferralCitation))` with PAIRS.

**R6. PAIRS.** PAIRS lists Key-Value for each judgement key in `query_reads(Query, _)` that is present in the profile, in contract order.

### Verdict atoms owned

Every OUTCOME atom and item atom listed under Verdict STATUS atoms, and the status compounds.

### Predicates shared with another slice (belong in kernel.clausal)

None. This is the only slice, so `kernel.clausal` stays the shared floor (module header, the formalize_lib import re-export) and gains no domain rule.

## Other layers (keep names; thin)

- **citations.clausal**: one `citation(Key, Instrument, Unit, Text)` fact per emitted and deferred atom, with the pinned unit text verbatim. The unit ids are `32025R2518#parag_019.002` and so on. The combined units of Art 20(3), 24(3) and 25(5) are joined by one space.
- **parameters.clausal**: no statutory figure (they live in the slice). It re-exports the window atom list for hosts.
- **queries.clausal**: re-exports the seven contract predicates and the result constructors.
- **fixtures.clausal**: the named profiles above.
- **Package facade**: the four facade predicates and the fixtures.

## Totality, determinism, tests (seven modes)

Every contract query yields exactly one solution for every term (`findall` plus `length/2` with 1 in the tests), and never raises. The tests are planned per rule in seven modes:

1. **Unit**: one test per outcome atom.
2. **Boundary**: 20, 21, 42 and 43 days, and 0, 42 and 43 days for substantiation.
3. **Missing key**: first-key naming, gate before gated item, necessity not named while the kind is absent, adverse effect not named while the requester is absent.
5. **Input check**:
   - duplicate, wrong type and unknown problems;
   - an unbound key, two distinct variables as keys, a compound key holding a variable giving `[wrong_type(profile)]`;
   - a partial list;
   - a bare true on the outside fact;
   - `wrong_type(window)`.
6. **Counting/determinism**: exactly one solution for each fixture and each query.
7. **Citation completeness**: the set of citations per outcome, and `[]` on every status.

Every negative test is paired with a positive test over the same case.
