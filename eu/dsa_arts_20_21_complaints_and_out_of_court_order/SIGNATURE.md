# SIGNATURE — eu/dsa_arts_20_21_complaints_and_out_of_court_order

This is the authoring plan for phases P2 and later. Package `eu/dsa_arts_20_21_complaints_and_out_of_court_order`, deontic family, determination-slice layout:

`kernel -> citations -> parameters -> dsa_arts_20_21_complaints_and_out_of_court_order -> queries -> fixtures -> __init__`

No file or module is renamed.

## Public query surface

**The seven contract queries.** They live in the slice file, are named exactly as the order pins them (no prefix, because the contract is non-negotiable), and each has arity 4:

`Q(PROFILE, RESULT, BASIS, CITATIONS)`

- RESULT is one final atom or one status compound itself (never wrapped in a list).
- BASIS is the flat, fixed BASIS list of the final result, or `[]`.
- CITATIONS is the flat, set-like, fixed CITATIONS list of the final result, or `[]` when the answer is not final.

**The input check.** `dsa_arts_20_21_complaints_and_out_of_court_order_input_problems/2` (kernel, already written) returns the bare PROBLEMS list.

**The facade.**
- `decide_dsa_arts_20_21_complaints_and_out_of_court_order(PROFILE, dsa_arts_20_21_complaints_and_out_of_court_order_verdict(STATUS, CITATIONS))`
- `dsa_arts_20_21_complaints_and_out_of_court_order_status(PROFILE, STATUS)`
- the checklist and what-if predicates (listed below).

The facade folds the seven answers into one deontic verdict, with a checklist of seven cited rows.

**Totality and determinism.** Every public predicate yields EXACTLY ONE solution for every ground or non-ground PROFILE term. The input check runs first; every route has a disjoint guard; there is no cut, no if-then-else and no findall over item builders.

**Imported figures.** None. This order computes no statutory figure: no threshold, no period and no amount. So `parameters.clausal` declares no `constant_value` (see its section below).

**Manifest.** `public_interface` must list the seven queries alongside the scaffold names, so that `auto/pkginit.py` re-exports them from `__init__.clausal`. Do not hand-edit `__init__`.

## Verdict status atoms (replacing the placeholder `required` / `permitted` / `not_applicable`)

### Final RESULT atoms of the seven queries

| Query | Final RESULT atoms |
|---|---|
| `section_3_application_status/4` | `section_3_applies`, `section_3_not_applicable` |
| `art_20_1_complaint_access_status/4` | `art_20_1_complaint_access_compliant`, `art_20_1_complaint_access_not_compliant`, `art_20_1_complaint_access_not_required` |
| `art_20_4_complaint_handling_status/4` | `art_20_4_complaint_handling_compliant`, `art_20_4_complaint_handling_not_compliant`, `art_20_4_complaint_handling_not_required` |
| `art_20_5_6_complaint_decision_status/4` | `art_20_5_6_complaint_decision_compliant`, `art_20_5_6_complaint_decision_not_compliant`, `art_20_5_6_complaint_decision_not_required` |
| `art_21_1_out_of_court_information_status/4` | `art_21_1_out_of_court_information_compliant`, `art_21_1_out_of_court_information_not_compliant`, `art_21_1_out_of_court_information_not_required` |
| `art_21_2_out_of_court_engagement_status/4` | `art_21_2_engagement_compliant`, `art_21_2_engagement_not_compliant`, `art_21_2_engagement_not_required` |
| `art_21_5_out_of_court_fees_status/4` | `art_21_5_provider_bears_fees_and_reimburses_expenses`, `art_21_5_recipient_not_required_to_reimburse`, `art_21_5_reimbursement_exemption_not_available`, `art_21_5_fee_rule_not_applicable` |

### Not-final RESULT compounds (exact functors and arities)

- `input_problems(PROBLEMS)`. PROBLEMS is a flat list of `duplicate_key/1`, `wrong_type/1` and `unknown_key/1` terms.
- `indeterminate([KEY])`. Exactly one bare key. The bare atom `indeterminate` is never written.
- `needs_legal_review(open_textured(KEY, cite(CITE)), [inputs_relied_on(PAIRS)])`.
- `needs_legal_review(cross_reference_unresolved(cite(CITATION), cite(TARGET)), [resolution(cite(TARGET), not_attempted), inputs_relied_on(PAIRS)])`.
- Also used: `outside_fact/2`, `attested/2`, `attestation/4`, `url/2`, `document/2`.

### Facade STATUS atoms

The table `dsa_arts_20_21_complaints_and_out_of_court_order_status_values/1` lists:

`[provider_compliant, provider_not_compliant, no_provider_duty_applies, compliance_undetermined, profile_rejected]`

They are taken in this order of precedence, over the five DUTY rows (20(1), 20(4), 20(5)/(6), 21(1), 21(2)):

1. `profile_rejected`: the input check gives a non-empty PROBLEMS.
2. `provider_not_compliant`: some duty row is a `*_not_compliant` atom.
3. `compliance_undetermined`: otherwise, some row (duty row, Section 3 row or fee row) is a not-final compound.
4. `provider_compliant`: otherwise, some duty row is `*_compliant`.
5. `no_provider_duty_applies`: otherwise, every duty row is `*_not_required`.

The Section 3 row and the fee row are informational. They never make the status compliant or not compliant; they only block a final status while they are not final.

## Profile keys (twenty-four, in root_exports / input_contract order)

No key is numeric and no key is a date. The six months and the 12 months are the caller's crisp findings, so there is no `_eur_cents` key and no `date(Y, M, D)` key.

| # | Key | Type |
|---|---|---|
| 1 | `person_concerned_is_recipient_or_notice_submitter` | crisp: `true` / `false` |
| 2 | `decision_is_notice_decision_or_listed_decision_on_illegality_or_terms_grounds` | crisp |
| 3 | `complaint_lodged_within_six_months_after_person_informed` | crisp |
| 4 | `complaint_can_be_lodged_electronically_and_free_of_charge` | crisp |
| 5 | `complaint_system_effective` | judgement: `true` / `false` / `unsure` |
| 6 | `complaint_system_easy_to_access_user_friendly_and_enables_substantiated_complaints` | judgement |
| 7 | `complaint_submitted_through_system` | crisp |
| 8 | `complaint_handled_timely_non_discriminatory_diligent_and_non_arbitrary` | judgement |
| 9 | `complaint_contains_sufficient_grounds_for_reversal` | judgement |
| 10 | `decision_reversed_without_undue_delay` | judgement |
| 11 | `complainant_informed_of_reasoned_decision_without_undue_delay` | judgement |
| 12 | `complainant_informed_of_out_of_court_settlement_and_other_redress` | crisp |
| 13 | `complaint_decision_supervised_by_appropriately_qualified_staff` | judgement |
| 14 | `complaint_decision_not_solely_automated` | crisp |
| 15 | `out_of_court_settlement_information_easily_accessible_clear_and_user_friendly` | judgement |
| 16 | `out_of_court_body_selected_by_person_concerned` | crisp |
| 17 | `same_dispute_already_resolved` | crisp |
| 18 | `provider_engaged_in_good_faith_with_out_of_court_body` | judgement |
| 19 | `out_of_court_decision_outcome` | enumeration: `decided_in_favour_of_recipient` / `decided_in_favour_of_provider` / `not_decided_in_favour_of_either` |
| 20 | `out_of_court_body_found_recipient_manifestly_acted_in_bad_faith` | crisp |
| 21 | `provider_qualifies_as_micro_or_small_enterprise` | crisp |
| 22 | `provider_within_12_months_after_losing_micro_or_small_status` | crisp |
| 23 | `selected_out_of_court_body_certified` | outside fact: `attested(true|false, attestation(BY, AT, REASON, EVIDENCE))` |
| 24 | `designated_as_very_large_online_platform` | outside fact |

For the outside facts, EVIDENCE is `url(URL, RETRIEVED_AT)`, `document(UPLOAD_ID, SHA256)` or `none`.

Keys are read ONLY through `profile_get/3` and `profile_lacks/2` (formalize_lib): presence first, then value.

## Citation-key atoms (canonical lexicon scheme; never shortened)

**Load-bearing** (these appear in CITATIONS sets):
- `eu_reg_2022_2065_art_19_1`, `eu_reg_2022_2065_art_19_2`
- `eu_reg_2022_2065_art_20_1`, `eu_reg_2022_2065_art_20_1_a`, `eu_reg_2022_2065_art_20_1_b`, `eu_reg_2022_2065_art_20_1_c`, `eu_reg_2022_2065_art_20_1_d`
- `eu_reg_2022_2065_art_20_2`, `eu_reg_2022_2065_art_20_3`, `eu_reg_2022_2065_art_20_4`, `eu_reg_2022_2065_art_20_5`, `eu_reg_2022_2065_art_20_6`
- `eu_reg_2022_2065_art_21_1`, `eu_reg_2022_2065_art_21_2`, `eu_reg_2022_2065_art_21_5`

**Referral targets** (appear only inside `cross_reference_unresolved` / `resolution`):
- `commission_vlop_designation_decision`
- `dsc_out_of_court_body_certification`

**Open-textured referral rows** (key -> citation):

| Judgement key | Citation |
|---|---|
| `complaint_system_effective` | `eu_reg_2022_2065_art_20_1` |
| `complaint_system_easy_to_access_user_friendly_and_enables_substantiated_complaints` | `eu_reg_2022_2065_art_20_3` |
| `complaint_handled_timely_non_discriminatory_diligent_and_non_arbitrary` | `eu_reg_2022_2065_art_20_4` |
| `complaint_contains_sufficient_grounds_for_reversal` | `eu_reg_2022_2065_art_20_4` |
| `decision_reversed_without_undue_delay` | `eu_reg_2022_2065_art_20_4` |
| `complainant_informed_of_reasoned_decision_without_undue_delay` | `eu_reg_2022_2065_art_20_5` |
| `complaint_decision_supervised_by_appropriately_qualified_staff` | `eu_reg_2022_2065_art_20_6` |
| `out_of_court_settlement_information_easily_accessible_clear_and_user_friendly` | `eu_reg_2022_2065_art_21_1` |
| `provider_engaged_in_good_faith_with_out_of_court_body` | `eu_reg_2022_2065_art_21_2` |

**Cross-reference rows** (fact -> citation, target):

| Outside fact | Citation | Target |
|---|---|---|
| `designated_as_very_large_online_platform` | `eu_reg_2022_2065_art_19_2` | `commission_vlop_designation_decision` |
| `selected_out_of_court_body_certified` | `eu_reg_2022_2065_art_21_1` | `dsc_out_of_court_body_certification` |

## Fixed CITATIONS and BASIS per final RESULT (READINGS (16))

Every final RESULT of one question carries the SAME CITATIONS set, so the sets are kept per question (`question_citations/2`):

| Question | CITATIONS set |
|---|---|
| `section_3_application` | [19_1, 19_2] |
| `art_20_1_complaint_access` | [19_1, 19_2, 20_1, 20_1_a, 20_1_b, 20_1_c, 20_1_d, 20_2, 20_3] |
| `art_20_4_complaint_handling` | [19_1, 19_2, 20_4] |
| `art_20_5_6_complaint_decision` | [19_1, 19_2, 20_5, 20_6] |
| `art_21_1_out_of_court_information` | [19_1, 19_2, 21_1] |
| `art_21_2_out_of_court_engagement` | [19_1, 19_2, 20_1, 20_1_a, 20_1_b, 20_1_c, 20_1_d, 21_1, 21_2] |
| `art_21_5_out_of_court_fees` | [19_1, 19_2, 20_1, 20_1_a, 20_1_b, 20_1_c, 20_1_d, 21_1, 21_5] |

In the source, each entry is written in full as `cite(eu_reg_2022_2065_art_...)`.

The BASIS table `result_basis_fact/2` is:
- `section_3_not_applicable` -> `designated_as_very_large_online_platform`;
- `art_21_2_engagement_compliant`, `art_21_2_engagement_not_compliant`, `art_21_5_provider_bears_fees_and_reimburses_expenses`, `art_21_5_recipient_not_required_to_reimburse`, `art_21_5_reimbursement_exemption_not_available` -> `selected_out_of_court_body_certified`.

Every other final result has BASIS `[]`. Where BASIS is not empty it is `[outside_fact(KEY, ATTESTED)]`, with ATTESTED copied exactly as supplied.

## Public predicates

### The seven queries and the input check

- `section_3_application_status(Profile, Result, Basis, Citations)`: Section 3 application under limbs (0)-(5). Cites Art 19(1), 19(2).
- `art_20_1_complaint_access_status(Profile, Result, Basis, Citations)`: access duty under limbs (0), (6)-(15). Cites Art 19(1), 19(2), 20(1), 20(1)(a)-(d), 20(2), 20(3).
- `art_20_4_complaint_handling_status(Profile, Result, Basis, Citations)`: handling duties under limbs (0), (16)-(25). Cites Art 19(1), 19(2), 20(4).
- `art_20_5_6_complaint_decision_status(Profile, Result, Basis, Citations)`: decision duties under limbs (0), (26)-(35). Cites Art 19(1), 19(2), 20(5), 20(6).
- `art_21_1_out_of_court_information_status(Profile, Result, Basis, Citations)`: information duty under limbs (0), (36)-(43). Cites Art 19(1), 19(2), 21(1).
- `art_21_2_out_of_court_engagement_status(Profile, Result, Basis, Citations)`: engagement duty under limbs (0), (44)-(54). Cites Art 19(1), 19(2), 20(1), 20(1)(a)-(d), 21(1), 21(2).
- `art_21_5_out_of_court_fees_status(Profile, Result, Basis, Citations)`: fee rule under limbs (0), (55)-(65). Cites Art 19(1), 19(2), 20(1), 20(1)(a)-(d), 21(1), 21(5).
- `dsa_arts_20_21_complaints_and_out_of_court_order_input_problems(Profile, Problems)`: the bare PROBLEMS list ([] when well-formed), per THE INPUT CHECK (kernel; already written). Rests on the typed input contract.

### Facade (slice file)

- `decide_dsa_arts_20_21_complaints_and_out_of_court_order(Profile, Verdict)`: Verdict is `dsa_arts_20_21_complaints_and_out_of_court_order_verdict(Status, Citations)`, with Status per the facade precedence above.
  - Citations is the sorted union of `question_citations/2` over the rows whose result is final.
  - It is `[]` for `profile_rejected`.
  - Cites Arts 19-21 as above.
- `dsa_arts_20_21_complaints_and_out_of_court_order_status(Profile, Status)`: the projection of decide onto Status.
- `dsa_arts_20_21_complaints_and_out_of_court_order_checklist(Profile, Checklist)`: seven `item(RowId, Result, Citations)` rows, in a fixed order.
  - RowId is one of `section_3_application`, `art_20_1_complaint_access`, `art_20_4_complaint_handling`, `art_20_5_6_complaint_decision`, `art_21_1_out_of_court_information`, `art_21_2_out_of_court_engagement`, `art_21_5_out_of_court_fees`.
  - Result is that query's RESULT (an atom or a status compound).
  - Citations is ALWAYS `question_citations(RowId)`, even when the row is not final. This is the provenance requirement of query type #7; the contract queries still give `[]` there.
  - The list is built literally, not by findall.
- `dsa_arts_20_21_complaints_and_out_of_court_order_decision_resolvable(Profile)`: holds when the facade Status is neither `compliance_undetermined` nor `profile_rejected`.
- `dsa_arts_20_21_complaints_and_out_of_court_order_status_values(Values)`: the facade STATUS table.

### queries.clausal

- `dsa_arts_20_21_complaints_and_out_of_court_order_profile_keys(Keys)`: the twenty-four keys in root_exports order. Rests on the input contract.
- `dsa_arts_20_21_complaints_and_out_of_court_order_what_if(Profile, Key, Value, Verdict)`: sets `attribute(Key, Value)` with `profile_set/3`, then calls decide. One solution. Cites as decide.

### fixtures.clausal

- `dsa_arts_20_21_complaints_and_out_of_court_order_subject(Subject)`: the subject registry.
- `dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(Subject, Profile)`: one attribute list per subject.
- `dsa_arts_20_21_complaints_and_out_of_court_order_assess(Subject, Verdict)`: profile_for, then decide.

## Planned reuse (manifest `uses:`)

**Used:**
- `formalize_lib`: `profile_get/3` and `profile_lacks/2` (key state: absent or value), `profile_set/3` (what-if) and `item/3` (checklist row constructor).
- `library(reif)`: `memberd_t/3`. Already in the kernel input check.
- `validate_props` (tests only): `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1`.

**Considered and NOT used** (stated so the reinvention lints are answered):
- `assess/6` and `eval_requirements/4`. Their met/unmet/unknown(Keys) statuses cannot carry the order's referral compounds or its ordered single-key indeterminate. So the seven rows are built literally, not by a findall row-helper.
- `check_tri/4` and `check_tri_neg/4`. P2 confirms how they treat `unsure`. If they merge absent and unsure into `unknown`, they cannot be used, because the limbs separate indeterminate (absent) from open_textured (unsure). The local reader is then a table over the value (`true` -> holds, `false` -> fails, `unsure` -> open), not a profile combinator.
- `kit/compliance_lib` (its deny-overrides lattice does not reproduce the fixed step order).
- `kit/deadline_lib`, `date_time` and `kit/rolling_window` (no dates or periods are computed).
- `kit/query_combinators` `what_if/5` (it may assume dict profiles; `profile_set/3` on the attribute list is used instead).
- `currency_vocab`, `vat_category`, `country` (no use).

## Slice: dsa_arts_20_21_complaints_and_out_of_court_order.clausal (the only determination slice)

**Module exports:** the seven queries, plus the five scaffold facade predicates already listed.

**Imports:**
- `formalize_lib` [`profile_get/3`, `profile_lacks/2`, `item/3`]
- kernel [`dsa_arts_20_21_complaints_and_out_of_court_order_input_problems/2`]
- citations [`implements/1`]

### Statutory VALUE facts it owns (ground tables, in this file)

- `question_citations(RowId, Citations)`: the seven fixed CITATIONS sets above, as ready-made `cite(Key)` lists.
- `result_question(Result, RowId)`: maps each final atom to its question, which yields its CITATIONS.
- `result_basis_fact(Result, Key)`: the six BASIS rows.
- `final_result_class(Result, Class)`: Class is `compliant`, `not_compliant`, `not_required` or `informational` (for the Section 3 and fee results). Used by the facade.
- `open_textured_citation(Key, cite(CitationKey))`: the nine referral rows.
- `outside_fact_reference(Key, cite(CitationKey), cite(TargetKey))`: the two cross-reference rows.
- `judgement_key_order(Query, Keys)`: the judgement keys each query reads, in root_exports order (for THE PAIRS RULE).
- `dsa_arts_20_21_complaints_and_out_of_court_order_status_values/1`: the facade STATUS table.

There are no numeric constants. The six months (Art 20(1), 20(2)) and the 12 months (Art 19(1)) are crisp caller keys, not `constant_value` facts.

### Rules and requirements (each helper opens with `implements(Key)`)

**Key state.** `key_state(Profile, Key, State)` gives State `absent` (via `profile_lacks/2`) or `value(V)` (via `profile_get/3`). Two clauses, disjoint. Duplicates cannot occur, because the input check runs first.

**Art 19** (`implements(eu_reg_2022_2065_art_19_1)` / `implements(eu_reg_2022_2065_art_19_2)`):
- `exempt_state/3` gives `not_exempt` (both enterprise keys false), `exempt` (at least one true) or `open(FirstAbsent)`.
- `designation_state/2` gives `attested_true`, `attested_false(Attested)` or `absent`.
- `section_3_route/3` applies limbs (1) to (5) through disjoint guards over these two summaries.

**Art 20(1) to 20(3).**
- Gate summary over keys 1 to 3: `settled_false`, `all_true` or `missing(FirstAbsent)`. `implements(eu_reg_2022_2065_art_20_1)`, `implements(eu_reg_2022_2065_art_20_2)`.
- Items summary over keys 4 to 6: `fail`, `met` or `open(FirstAbsentOrNone, FirstUnsureOrNone)`. `implements(eu_reg_2022_2065_art_20_1)`, `implements(eu_reg_2022_2065_art_20_3)`.
- `access_route/...` applies limbs (6) to (15) in order. Each clause carries the negation of the earlier guards, so the clauses are disjoint.

**Art 20(4).**
- Gate on key 7.
- Items: the manner (key 8) and the reversal item (keys 9 and 10). Key 10 is read only when key 9 is not false; key 9 is not needed when key 10 is true. Limbs (16) to (25).

**Art 20(5) and 20(6).** Gate on key 7; items over keys 11 to 14; limbs (26) to (35).

**Art 21(1) second subparagraph.** Key 15 with S; limbs (36) to (43).

**Art 21(1) first subparagraph with Art 21(2).**
- The condition requires keys 1, 2 and 16 true, key 17 false and key 23 attested true.
- Not-required triggers: any of keys 1, 2 or 16 false, key 17 true, or key 23 attested false.
- Judgement key 18. Limbs (44) to (54). The certification is referred on before the designation (steps 52 and 53).

**Art 21(1) first subparagraph with Art 21(5).**
- The condition requires keys 1, 2 and 16 true and key 23 attested true.
- Outcome key 19. Key 20 is read only when the outcome is `decided_in_favour_of_provider`.
- Limbs (55) to (65). No judgement is read, so no open_textured referral arises.

**PAIRS builder.**
- Present judgement keys of the query, in root_exports order, each as `Key-Value`. For 20(4), key 10 appears only when key 9 is not false.
- For a cross-reference referral, `KEY-absent` is appended last.
- Steps 14, 24, 34, 42 and 53 use the designation; steps 52 and 64 use the certification; step 4 uses `[designated_as_very_large_online_platform-absent]`.

**Final assembly.** One head per final route, with the ground RESULT, BASIS and CITATIONS folded into the head (C17).
- BASIS: either `[]` or `[outside_fact(Key, Attested)]`, with Attested bound from the designation or certification state.
- CITATIONS: from `question_citations/2`.
- No cut, no `->`, no constant bound in a body.

**Facade.** `classify_row/2` over each RESULT (a final atom via `final_result_class/2`; a compound via its functor: `indeterminate/1` or `needs_legal_review/2` -> `open`). Then the facade status follows the precedence above, through disjoint clauses over the class multiset summary (has_not_compliant, has_open, has_compliant).

### Verdict atoms

All final atoms and status compounds listed above. Facade STATUS: `provider_compliant`, `provider_not_compliant`, `no_provider_duty_applies`, `compliance_undetermined`, `profile_rejected`.

### Shared predicates (kernel)

Only `dsa_arts_20_21_complaints_and_out_of_court_order_input_problems/2`, which every query calls first. Nothing else is shared: queries.clausal and fixtures.clausal call only the slice's public predicates.

## Other files

- **kernel.clausal.** Unchanged: the input check, already conforming (duplicate, then wrong_type, then unknown_key ordering; unbound handling; attestation arguments must be ground).
- **citations.clausal.**
  - One `citation/2` fact per key in the citation lists above, plus `implements(Key) :- citation(Key, _).`, exported.
  - Labels name the paragraph or point, e.g. 'Regulation (EU) 2022/2065 Art 20(1)(c)'.
  - ref: `https://eur-lex.europa.eu/eli/reg/2022/2065/oj`.
  - verbatim: the pinned unit text, once `citations-sources.yaml` marks the key verified.
  - The two target keys carry labels for the Commission's Art 33 decision and the DSC's Art 21(3) certification, with no verbatim.
- **parameters.clausal.** No `constant_value` facts. A header comment records that the order computes no figure, and why (Q2, Q14).
- **queries.clausal.** `profile_keys/1` and `what_if/4`, as above.
- **fixtures.clausal.** Paired subjects, each with a near-miss control. One profile per subject; outside facts as `attested(V, attestation(host, date_text, reason, none))` ground terms. Subjects and the result each targets:

| Subject | Target result |
|---|---|
| `large_provider_fully_compliant` | all compliant; fees: provider bears fees |
| `micro_enterprise_not_designated` | `section_3_not_applicable`, all not required |
| `micro_enterprise_designated` | `section_3_applies` |
| `micro_enterprise_designation_absent` | step 4 referral |
| `complaint_outside_six_months` / `complaint_inside_six_months` | access duty not required / applies |
| `complaint_not_free_of_charge` | access not compliant |
| `complaint_system_effectiveness_unsure` | step 15 referral |
| `reversal_grounds_not_reversed` / `reversal_grounds_reversed` | handling not compliant / compliant |
| `complaint_decision_solely_automated` | decision not compliant |
| `out_of_court_information_unsure` | step 43 referral |
| `same_dispute_resolved` | engagement not required |
| `certification_absent` | step 52 referral |
| `both_outside_facts_absent` | certification referred on first |
| `provider_wins_no_bad_faith` / `provider_wins_bad_faith` | recipient not required to reimburse / exemption not available |
| `outcome_not_decided` | `art_21_5_fee_rule_not_applicable` |
| `person_key_missing` | `indeterminate([person_concerned_is_recipient_or_notice_submitter])` |
| `profile_wrong_type` / `profile_duplicate_key` | `input_problems` |

## Test modes (seven; v2 manifest)

load, input mode, output mode, public interface, queries, negative controls, properties and robustness, written against the subjects above.
- Every query is checked to give exactly ONE solution, by counting with findall and length.
- Each negative test is paired with a positive one.
- The properties cover totality, determinism, citation completeness (every final row's citations come from the canonical vocabulary) and fixed CITATIONS/BASIS invariance when an irrelevant key is filled.
