# SIGNATURE — eu/dsa_arts_25_26_interface_and_ads_order

This is the authoring plan the later phases execute. THE LIMBS, THE STATUSES, THE INPUT CHECK and READINGS (14) of the order govern. Where this file is silent, the order decides.

## Verdict STATUS atoms

### Facade status (replaces the placeholder `required, permitted, not_applicable`)

`dsa_arts_25_26_interface_and_ads_order_status_values([compliant, not_compliant, not_applicable, unresolved]).`

The statuses map onto query type #2 as follows:
- `compliant` corresponds to eligible.
- `not_compliant` corresponds to ineligible.
- `unresolved` corresponds to indeterminate. The bare atom `indeterminate` is never written, because of the atom-shadowing trap with indeterminate/1.
- `not_applicable` means Section 3 does not apply.

### Query RESULT atoms (pinned)

| Question | Final RESULT atoms |
|---|---|
| Section 3 application | `section_3_applies`, `section_3_not_applicable` |
| Art 25 interface design | `art_25_1_interface_design_prohibited`, `art_25_1_interface_design_not_prohibited` |
| Art 26(1) advertisement transparency | `art_26_1_transparency_compliant`, `art_26_1_transparency_not_compliant`, `art_26_1_transparency_not_required` |
| Art 26(2) commercial communications | `art_26_2_declaration_duties_compliant`, `art_26_2_declaration_duties_not_compliant`, `art_26_2_declaration_duties_not_required` |
| Art 26(3) profiling advertising | `art_26_3_presentation_prohibited`, `art_26_3_presentation_not_prohibited` |

### Answers that are not final (exact functors)

- `indeterminate([KEY])`
- `needs_legal_review(open_textured(KEY, cite(CITE)), [inputs_relied_on(PAIRS)])`
- `needs_legal_review(cross_reference_unresolved(cite(eu_reg_2022_2065_art_19_2), cite(commission_vlop_designation_decision)), [resolution(cite(commission_vlop_designation_decision), not_attempted), inputs_relied_on(PAIRS)])`
- `input_problems(PROBLEMS)`, where each problem is one of `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

Other constructors: `outside_fact/2`, `attested/2`, `attestation/4`, `url/2`, `document/2`, `provenance/2`. Value atoms: `true`, `false`, `unsure`, `absent`, `not_attempted`.

## Profile keys

The fifteen keys, in root_exports and input_contract order. There are no numeric keys and no date keys.

1. `advertisements_presented_to_recipient_on_interface`: crisp `true`/`false`.
2. `interface_deceives_manipulates_or_impairs_free_and_informed_decisions`: judgement `true`/`false`/`unsure`.
3. `practice_covered_by_directive_2005_29_or_regulation_2016_679`: judgement.
4. `recipients_can_identify_that_information_is_advertisement`: judgement.
5. `recipients_can_identify_person_on_whose_behalf_advertisement_is_presented`: judgement.
6. `recipients_can_access_meaningful_information_on_main_parameters`: judgement.
7. `person_who_paid_differs_from_person_on_whose_behalf_advertisement_is_presented`: crisp.
8. `recipients_can_identify_person_who_paid_for_advertisement`: judgement.
9. `advertisements_based_on_profiling_using_special_categories_of_personal_data`: judgement.
10. `commercial_communications_declaration_functionality_provided`: crisp.
11. `recipient_declared_content_contains_commercial_communications`: crisp.
12. `other_recipients_can_identify_declared_commercial_communications`: judgement.
13. `provider_qualifies_as_micro_or_small_enterprise`: crisp.
14. `provider_within_12_months_after_losing_micro_or_small_status`: crisp.
15. `designated_as_very_large_online_platform`: outside fact, `attested(true|false, attestation(By, At, Reason, Evidence))`. Evidence is `url(Url, RetrievedAt)`, `document(UploadId, Sha256)` or `none`.

## Citation-key atoms

These use the canonical lexicon scheme and are pinned by the order. Never shorten them.

- `eu_reg_2022_2065_art_19_1`: Art 19(1)
- `eu_reg_2022_2065_art_19_2`: Art 19(2)
- `eu_reg_2022_2065_art_25_1`: Art 25(1)
- `eu_reg_2022_2065_art_25_2`: Art 25(2)
- `eu_reg_2022_2065_art_26_1`: Art 26(1) lead-in
- `eu_reg_2022_2065_art_26_1_a`: Art 26(1)(a)
- `eu_reg_2022_2065_art_26_1_b`: Art 26(1)(b)
- `eu_reg_2022_2065_art_26_1_c`: Art 26(1)(c)
- `eu_reg_2022_2065_art_26_1_d`: Art 26(1)(d)
- `eu_reg_2022_2065_art_26_2`: Art 26(2)
- `eu_reg_2022_2065_art_26_3`: Art 26(3)
- `commission_vlop_designation_decision`: the cross-reference target only. It gets a citation/2 record (label 'Commission decision designating a very large online platform under Regulation (EU) 2022/2065 Art 33') and an `unverified` entry in citations-sources.yaml, because it is not a pinned unit.

The scaffold key `eu_todo_primary_source` is DELETED.

Each key gets these records:
- A `citation(Key, [label-..., ref-..., verbatim-...])` record in citations.clausal. The verbatim is the pinned unit text, so the yaml status is `verified`. The url is the EUR-Lex CELEX 32022R2065 English text, and the unit id goes in the note.
- An entry in citations-sources.yaml.
- An entry in LEXICON-ENTRIES.yaml for every public atom (RESULT atoms, facade statuses, keys, `unsure`, `absent`, `not_attempted`).

citations.clausal also defines and exports `implements(Key) :- citation(Key, _).`

## Public predicates

- `section_3_application_status(Profile, Result, Basis, Citations)`: Art 19, THE LIMBS steps 0 to 5. The fixed set is [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2)]. Basis is [outside_fact(designated_as_very_large_online_platform, Attested)] only for section_3_not_applicable.
- `art_25_interface_design_status(Profile, Result, Basis, Citations)`: Art 25(1)-(2) with Art 19, steps 0 and 6 to 12. Cites 19(1), 19(2), 25(1) and 25(2).
- `art_26_1_advertisement_transparency_status(Profile, Result, Basis, Citations)`: Art 26(1)(a)-(d) with Art 19, steps 0 and 13 to 22. Cites 19(1), 19(2), 26(1) and 26(1)(a)-(d).
- `art_26_2_commercial_communications_status(Profile, Result, Basis, Citations)`: Art 26(2) with Art 19, steps 0 and 23 to 30. Cites 19(1), 19(2) and 26(2).
- `art_26_3_profiling_advertising_status(Profile, Result, Basis, Citations)`: Art 26(3) with Art 19, steps 0 and 31 to 37. Cites 19(1), 19(2) and 26(3).
- `dsa_arts_25_26_interface_and_ads_order_input_problems(Profile, Problems)`: THE INPUT CHECK. It already lives in kernel.clausal and passes; keep it unchanged. It returns a bare flat list and never fails or raises.
- `decide_dsa_arts_25_26_interface_and_ads_order(Profile, Verdict)`: Verdict is dsa_arts_25_26_interface_and_ads_order_verdict(Status, Citations), with Status in the facade table. Citations are the union of the fixed sets of the final answers, deduplicated and in a fixed order; [] on input problems. The aggregation is:
  - not_compliant if any of the four questions gives prohibited or not_compliant;
  - else not_applicable if Section 3 is section_3_not_applicable;
  - else compliant if all four are final;
  - else unresolved.
  Covers Arts 19, 25 and 26. Exactly one solution.
- `dsa_arts_25_26_interface_and_ads_order_status(Profile, Status)`: the projection of decide. Covers Arts 19, 25 and 26.
- `dsa_arts_25_26_interface_and_ads_order_checklist(Profile, Checklist)`: query #7. There are five rows in fixed order, each `item(RowId, Result, Citations)`. The row ids are section_3_application, art_25_interface_design, art_26_1_advertisement_transparency, art_26_2_commercial_communications and art_26_3_profiling_advertising. Result is that question's RESULT (a final atom or a status compound). Citations is ALWAYS that question's fixed cite set, so every row carries provenance even when the result is not final.
- `dsa_arts_25_26_interface_and_ads_order_what_if(Profile, Key, Value, Verdict)`: replaces or adds attribute(Key, Value) via formalize_lib profile_set/3, then calls decide. Covers Arts 19, 25 and 26.
- `dsa_arts_25_26_interface_and_ads_order_decision_resolvable(Profile)`: true when decide yields a verdict (always, exactly once).
- `dsa_arts_25_26_interface_and_ads_order_status_values(Statuses)`: the facade status table.
- `dsa_arts_25_26_interface_and_ads_order_profile_keys(Keys)` (queries.clausal): the fifteen keys in contract order.
- `citation(Key, Record)` and `implements(Key)` (citations.clausal).
- Fixtures:
  - `dsa_arts_25_26_interface_and_ads_order_subject(Subject)`
  - `dsa_arts_25_26_interface_and_ads_order_profile_for(Subject, Profile)`
  - `dsa_arts_25_26_interface_and_ads_order_assess(Subject, Verdict)`

The manifest `public_interface` must add the five status queries and `implements/1`, and `__init__.clausal` must then be regenerated by auto/pkginit.py, not hand-edited. This is a later phase.

## Planned reuse (manifest `uses:`)

- `formalize_lib`: `profile_get/3` is mandated, and is the only way the profile is read, by presence then value. `profile_set/3` is used for what_if. `not_member/2` is used if needed for citation union.
- `library(reif)`: `memberd_t/3`, already used by the kernel input check.
- `validate_props` (tests only): `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`.
- Not used:
  - deadline_lib and date_time: there is no clock.
  - The ratio helpers: there is no arithmetic.
  - compliance_lib: the order fixes its own step precedence.
  - assess/6: the order's step-ordered answers are not a conjunctive checklist.
- Why not check_tri/4: it folds ABSENT and `unsure` into one unknown status, but this order must name an absent key (indeterminate) and refer an unsure one (open_textured). The slice therefore reads each key with a local `key_state(Profile, Key, State)`, where State is one of `absent`, `true`, `false`, `unsure`. It is built ONLY on profile_get/3 and has complementary clauses with no cut. This is recorded in NOTES as a candidate kit addition.

## Kernel (kernel.clausal) — shared floor

The kernel holds only `dsa_arts_25_26_interface_and_ads_order_input_problems/2` plus its private helpers. It is already authored and passing; leave it unchanged. There is a single determination slice, so no other predicate is shared and nothing else moves here. Replace the kernel's TODO header line with `Source: Regulation (EU) 2022/2065 Arts 19, 25, 26 (input contract of the order)` only when that file is next touched for another reason.

## Slice: dsa_arts_25_26_interface_and_ads_order.clausal

Imports:
- `:- use_module(eu/dsa_arts_25_26_interface_and_ads_order/kernel, [dsa_arts_25_26_interface_and_ads_order_input_problems/2]).`
- `:- use_module(formalize_lib, [profile_get/3, profile_set/3]).`
- `:- use_module(eu/dsa_arts_25_26_interface_and_ads_order/citations, [implements/1]).`

Exports: the five status queries, decide, status, checklist, decision_resolvable, status_values and what_if. what_if may instead stay in queries.clausal as scaffolded; keep it where the scaffold put it.

### Statutory VALUE facts owned here

There are no thresholds, periods or amounts. The ground tables are:
- `dsa_arts_25_26_interface_and_ads_order_status_values([compliant, not_compliant, not_applicable, unresolved]).`
- The fixed citation sets per question (READINGS 14), with ready-made cite terms:
  - `question_citations(section_3_application, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2)]).`
  - `question_citations(art_25_interface_design, [... 19_1, 19_2, 25_1, 25_2])`
  - `question_citations(art_26_1_advertisement_transparency, [... 19_1, 19_2, 26_1, 26_1_a, 26_1_b, 26_1_c, 26_1_d])`
  - `question_citations(art_26_2_commercial_communications, [... 19_1, 19_2, 26_2])`
  - `question_citations(art_26_3_profiling_advertising, [... 19_1, 19_2, 26_3])`
- `open_textured_citation(Key, cite(CiteKey))` rows. Art 25: interface_deceives... maps to art_25_1, practice_covered... to art_25_2. Art 26(1): point a, point b, point d, and payer maps to art_26_1_c. Art 26(2): other_recipients... maps to art_26_2. Art 26(3): profiling maps to art_26_3.
- `final_result(Question, Atom)` rows, listing every final RESULT atom per question. They select the fixed citation set and the facade aggregation.
- `breach_result/1` rows: art_25_1_interface_design_prohibited, art_26_1_transparency_not_compliant, art_26_2_declaration_duties_not_compliant, art_26_3_presentation_prohibited.

### Rules (one clause per disjoint route, ground RESULT in the head, no cut, no if-then-else)

- **Step 0** (every query): run the input check. If Problems is a non-empty list, the answer is `input_problems(Problems)`, [] , []. If Problems is [], go to the query's steps. This uses complementary clauses on `[]` versus `[_|_]`.
- **Key reading.** `key_state/3` gives absent / true / false / unsure through profile_get/3. The designation is read through `designation_state/3`, which gives absent, attested_true(Attested) or attested_false(Attested).
- **Art 19, steps 1 to 5** (`implements(eu_reg_2022_2065_art_19_1)`, `implements(eu_reg_2022_2065_art_19_2)`).
  - Exempt-qualified means either enterprise key is true.
  - Steps 1 to 4 are as in THE LIMBS.
  - Step 5 names the first absent enterprise key.
  - The route guards are written on the joint states (enterprise pair state times designation state) so that exactly one clause fires.
- **Art 25, steps 6 to 12** (`implements(eu_reg_2022_2065_art_25_1)`, `implements(eu_reg_2022_2065_art_25_2)`).
  - The element state is settled_not_prohibited, both_decisive (true and false), missing(Key) or unsure_only.
  - It is then combined with S, the Section 3 result, to pick exactly one step.
- **Art 26(1), steps 13 to 22** (`implements` the 26_1 keys).
  - Item (c) gives met, fails, open_missing(Key) or open_unsure.
  - The items give fail, met, open_missing(Key) (first absent key: a, b, d, then payer-differs unless the payer judgement is true, then the payer judgement only if payer-differs is true) or open_unsure.
  - Step 18 (an S indeterminate with the designation attested false) comes before step 19.
  - Pairs are built per THE PAIRS RULE. The payer judgement is a pair only when payer-differs is not false.
- **Art 26(2), steps 23 to 30** (`implements(eu_reg_2022_2065_art_26_2)`).
  - The duty state is fail, met, open_missing(Key) or open_unsure.
  - Presentation of advertisements is not read.
- **Art 26(3), steps 31 to 37** (`implements(eu_reg_2022_2065_art_26_3)`). It mirrors Art 25 with the elements presentation (crisp) and profiling (judgement).
- **Pairs** (`inputs_relied_on`): a list built from the read judgement keys in root_exports order, followed by `designated_as_very_large_online_platform-absent` for a cross-reference.
- **Facade.** decide calls the five queries once each, then aggregates with complementary clauses:
  - input problems give unresolved with [];
  - else any breach_result gives not_compliant;
  - else section_3_not_applicable gives not_applicable;
  - else all final gives compliant;
  - else unresolved.
  Citations are the ordered union of the question_citations of the final answers. not_applicable cites the Section 3 set.

### Verdict atoms

This slice gives the facade statuses above, and the five RESULT vocabularies through its five status queries.

### Shared with another slice

None. queries.clausal and fixtures.clausal import this slice's public predicates and nothing moves to the kernel.

## queries.clausal

- `dsa_arts_25_26_interface_and_ads_order_profile_keys/1`: the fifteen keys in contract order.
- `dsa_arts_25_26_interface_and_ads_order_what_if/4`: profile_set/3, then decide.

No legal logic lives here.

## fixtures.clausal (subjects to replace todo_baseline_subject)

Each subject is paired with a near-miss control.

| Subject | Expected outcome |
|---|---|
| `large_platform_all_duties_met` | compliant |
| `micro_enterprise_designated_not` | section_3_not_applicable, BASIS carries the attestation; facade not_applicable |
| `micro_enterprise_designation_absent` | cross_reference_unresolved |
| `micro_enterprise_designated` | Section 3 applies through Art 19(2) |
| `deceptive_interface_not_covered` | art_25_1_interface_design_prohibited |
| `deceptive_interface_covered_by_data_protection` | not prohibited (control) |
| `advertisement_payer_differs_unidentified` | art_26_1_transparency_not_compliant |
| `advertisement_payer_same_person` | compliant (control) |
| `no_declaration_functionality` | art_26_2_declaration_duties_not_compliant |
| `declared_content_identifiable` | compliant (control) |
| `sensitive_profiling_advertisement` | art_26_3_presentation_prohibited |
| `profiling_without_special_categories` | not prohibited (control) |
| `interface_judgement_unsure` | open_textured on art_25_1 |
| `enterprise_status_missing` | indeterminate([provider_qualifies_as_micro_or_small_enterprise]) |
| `malformed_value` | input_problems([wrong_type(...)]) |

## Tests (seven modes, later phase)

There is one case per LIMBS step, 0 to 37, with exact RESULT, BASIS and CITATIONS. Other required cases:
- a solution count of exactly 1 for every query (COUNTING);
- input check cases: duplicate, unbound key, unbound value, partial list, attestation with an unbound part;
- fixed-citations invariance under filling a key;
- negative controls paired with positives;
- the input-mode test rewritten against the new status table.
