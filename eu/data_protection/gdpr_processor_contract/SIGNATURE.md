# SIGNATURE — eu/data_protection/gdpr_processor_contract

Layout (unchanged): `kernel -> citations -> parameters -> processor_contract_status -> queries -> fixtures -> package facade`. One determination slice: `processor_contract_status.clausal`. Seven test modes; v2 manifest.

## 1. Verdict STATUS atoms (replacing the placeholder `required / permitted / not_applicable`)

Verdict form: `processor_contract_verdict(STATUS, MISSING, CITATIONS)`.

STATUS is exactly one of:

- `eligible` (bare)
- `ineligible` (bare)
- `not_applicable` (bare; new, Q5)
- `indeterminate(MISSING_KEYS)`. The bare atom `indeterminate` is NEVER written.
- `needs_legal_review(REASON, CONTEXT)`, where REASON is one of:
  - `open_textured(INPUT, cite(C))`
  - `deferred_provision(cite(C))`
  - `cross_reference_unresolved(cite(eu_reg_2016_679_art_29), cite(eu_reg_2016_679_art_29))`
- `input_problems(PROBLEMS)`, where each problem is `wrong_type(KEY)`, `unknown_key(KEY)` or `duplicate_key(KEY)`.

MISSING and CITATIONS by status:

| Status | MISSING | CITATIONS |
|---|---|---|
| `ineligible` | Every UNMET key, root_exports order | Parallel `cite(...)` list, duplicates kept |
| `eligible` | `[]` | Distinct cites of every checklist limb read except Art 29, in first-appearance order. Never R1 or R2 cites. |
| `not_applicable` | `[]` | `[cite(eu_reg_2016_679_art_4_8)]` |
| anything else | `[]` | `[]` |

CONTEXT:

- For `open_textured` and `deferred_provision`: `[inputs_relied_on(PAIRS)]`.
- For `cross_reference_unresolved`: `[resolution(cite(eu_reg_2016_679_art_29), not_attempted), inputs_relied_on(PAIRS)]`.
- Either form may be followed by one optional unscored `provenance(CLAUSE, CITATIONS)`.

Atoms never returned: `unknown`, bare `indeterminate`, and any constant bound in a body (statuses are folded into heads, C17).

## 2. Profile keys (34, all root-exported; listed in root_exports = input_contract order)

PROFILE is `[attribute(KEY, VALUE), ...]`, read only with `profile_get/3`. No numbers and no dates (reading 12).

| # | Key | Kind | Values |
|---|---|---|---|
| 1 | contract_binding_on_processor | judgement | true / false / unsure |
| 2 | contract_governed_by_union_or_member_state_law | judgement | true / false / unsure |
| 3 | contract_in_writing | crisp | true / false |
| 4 | contract_sets_out_categories_of_data_subjects | crisp | true / false |
| 5 | contract_sets_out_controller_obligations_and_rights | crisp | true / false |
| 6 | contract_sets_out_duration | crisp | true / false |
| 7 | contract_sets_out_nature_of_processing | crisp | true / false |
| 8 | contract_sets_out_purpose_of_processing | crisp | true / false |
| 9 | contract_sets_out_subject_matter | crisp | true / false |
| 10 | contract_sets_out_type_of_personal_data | crisp | true / false |
| 11 | controller_given_opportunity_to_object | crisp | true / false |
| 12 | processing_on_behalf_of_controller | judgement | true / false / unsure |
| 13 | processing_only_on_controller_instructions | crisp, optional, cut-only | true / false |
| 14 | processing_required_by_union_or_member_state_law | outside fact | attested(true or false, attestation(_, _, _, _)) |
| 15 | processor_determines_purposes_and_means | judgement | true / false / unsure |
| 16 | processor_informed_controller_of_intended_changes | crisp | true / false |
| 17 | processor_provides_sufficient_guarantees | judgement | true / false / unsure |
| 18 | standard_clauses_adopted | outside fact | attested(true or false, attestation(_, _, _, _)) |
| 19 | stipulates_assistance_with_articles_32_to_36_obligations | crisp | true / false |
| 20 | stipulates_assistance_with_data_subject_requests | crisp | true / false |
| 21 | stipulates_conditions_for_engaging_another_processor | crisp | true / false |
| 22 | stipulates_confidentiality_commitment | crisp | true / false |
| 23 | stipulates_deletion_or_return_of_personal_data | crisp | true / false |
| 24 | stipulates_information_and_audit_rights | crisp | true / false |
| 25 | stipulates_notice_of_infringing_instruction | crisp | true / false |
| 26 | stipulates_processing_only_on_documented_instructions | crisp | true / false |
| 27 | stipulates_security_measures | crisp | true / false |
| 28 | subprocessor_authorisation | enumerated | specific_written / general_written / none |
| 29 | subprocessor_authorisation_given_before_engagement | crisp | true / false |
| 30 | subprocessor_contract_governed_by_union_or_member_state_law | judgement | true / false / unsure |
| 31 | subprocessor_contract_in_writing | crisp | true / false |
| 32 | subprocessor_engaged | crisp | true / false |
| 33 | subprocessor_obligations_same | judgement | true / false / unsure |
| 34 | subprocessor_provides_sufficient_guarantees | judgement | true / false / unsure |

Totals: 8 judgements, 23 crisp, 1 enumerated, 2 outside facts.

Absent means not established. A key that a limb does not read never changes any answer.

## 3. Citation-key atoms (citations.clausal; one per load-bearing unit, with unit id)

| Atom | Unit id |
|---|---|
| `eu_reg_2016_679_art_4_1` | point_004_1 |
| `eu_reg_2016_679_art_4_2` | point_004_2 |
| `eu_reg_2016_679_art_4_7` | point_004_7 |
| `eu_reg_2016_679_art_4_8` | point_004_8 |
| `eu_reg_2016_679_art_28_1` | parag_028.001 |
| `eu_reg_2016_679_art_28_2` | parag_028.002 |
| `eu_reg_2016_679_art_28_3` | parag_028.003 |
| `eu_reg_2016_679_art_28_3_a` … `eu_reg_2016_679_art_28_3_h` | point_028.003_a … _h |
| `eu_reg_2016_679_art_28_3_second_subpara` | parag_028.003/2 |
| `eu_reg_2016_679_art_28_4` | parag_028.004 |
| `eu_reg_2016_679_art_28_5` | parag_028.005 (deferred) |
| `eu_reg_2016_679_art_28_6` | parag_028.006 |
| `eu_reg_2016_679_art_28_7` | parag_028.007 |
| `eu_reg_2016_679_art_28_8` | parag_028.008 (deferred) |
| `eu_reg_2016_679_art_28_9` | parag_028.009 |
| `eu_reg_2016_679_art_28_10` | parag_028.010 |
| `eu_reg_2016_679_art_29` | art_029 |

All unit ids are prefixed `02016R0679-20160504#`. Never shorten a citation atom.

`outside_facts:` (manifest):

| Fact | Citation | Target | Fetcher | Effect |
|---|---|---|---|---|
| `standard_clauses_adopted` | `eu_reg_2016_679_art_28_6` | `eu_reg_2016_679_art_28_7` | none | neither enables nor blocks (A2) |
| `processing_required_by_union_or_member_state_law` | `eu_reg_2016_679_art_29` | `eu_reg_2016_679_art_29` | none | enables, Art 29 limb only |

Precedence for each fact: attested, then fetched.

## 4. Public predicates

Spec relations (queries.clausal; each returns exactly ONE solution):

- `decide_processor_contract(Profile, Verdict)`: the whole `processor_contract_verdict/3`. Input problems come first, then R1, R2, then the checklist stage. Query type #13 compliance_check. Cites Arts 4(8), 28(1) to (4), (9), (10), 29.
- `processor_contract_status(Profile, Status)`: the STATUS field. Query type #3 status_determination. Same citations.
- `contract_missing_stipulations(Profile, Missing)`: the MISSING field; `[]` unless `ineligible`, and `[]` with input problems. Cites Art 28(3)(a) to (h), the second subparagraph, and 28(9).
- `contract_checklist(Profile, Items)`: `[checklist_item(Key, cite(C), State), ...]` for every checklist limb read, independent of the gates. State is one of `met`, `unmet`, `open_by_absence`, `open_by_judgement`. The Art 29 limb is never listed. `[]` with input problems. Query type #7 justification; `cite(...)` on every item.
- `processor_contract_outside_facts(Profile, OutsideFacts)`: `[outside_fact(standard_clauses_adopted, Attested or absent)]` only, or `input_problems(Problems)`. Cites Art 28(6), (7).
- `gdpr_processor_contract_input_problems(Profile, Problems)`: the input check. `[]` when the profile is well-formed. INPUT CONTRACT.

Scaffold facade names, kept (package facade; one clause each, delegating, one solution):

- `decide_processor_contract_status(Profile, Verdict)`: the facade name for `decide_processor_contract/2`.
- `processor_contract_status_status(Profile, Status)`: the facade name for `processor_contract_status/2`.
- `processor_contract_status_checklist(Profile, Items)`: the facade name for `contract_checklist/2`.
- `gdpr_processor_contract_what_if(Profile, Key, Value, Verdict)`: replaces (or adds) Key with `profile_set/3`, then runs `decide_processor_contract/2`. One solution. Lets a lawyer see the effect of one changed flag.
- fixtures: `gdpr_processor_contract_fixture(Name, Profile)` and `gdpr_processor_contract_fixture_expected(Name, Verdict)` (fixtures.clausal; §8).

Result constructors (exported, never queried): `processor_contract_verdict/3`, `checklist_item/3`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `deferred_provision/1`, `cross_reference_unresolved/2`, `resolution/2`, `inputs_relied_on/1`, `provenance/2`, `outside_fact/2`, `attested/2`, `attestation/4`, `url/2`, `document/2`.

Root-exported vocabulary atoms: `eligible`, `ineligible`, `not_applicable`, `unsure`, `specific_written`, `general_written`, `none`, `absent`, `not_attempted`, `met`, `unmet`, `open_by_absence`, `open_by_judgement`.

## 5. Planned reuse (manifest `uses:`)

**formalize_lib:**

- `profile_get/3`, `profile_has/2`, `profile_lacks/2` read every key.
- `profile_set/3` serves the what-if query.
- `check_true/4` serves the crisp limbs.
- `eval_requirements/4` runs the domain `requirement/4` closure. The head is `requirement(RequirementId, Profile, Status, Citation)`, RequirementId first.
- `has_unmet/1` and `member_unmet/1` give the stage precedence (i).
- `collect_unknown/2` and `missing_keys/3` give MISSING_KEYS.
- `not_defeated/3` handles the role-gate defeaters.
- `memberd/2` and `not_member/2` are used for lookups.

**Judgement classifier (open question).** Judgements need a fourth state, `open_by_judgement`, that formalize_lib's met / unmet / unknown cannot express. Plan:

- Probe whether `check_tri/4` keeps `unsure` distinguishable from absence.
- If it does, use it and map its result.
- If not, use a local three-route classifier `judgement_limb_state/3` with a `% lint: C15` justification naming this gap (NOTES S3).

**kit.query_combinators:** `diff_checklists/3` in the what-if test mode only. `what_if/5` is NOT used, because its `override_key/4` works on a dict, not an attribute list.

**validate_props:**

- `run_props/1` and `prop_totality/3` check one verdict per fixture.
- `prop_determinism/3` checks exactly one solution (COUNTING).
- `prop_citation_complete/3` checks every item and every ineligible MISSING entry has a cite.
- `prop_missing_key_coverage/3`.
- `bad_citation/1`.

**Considered, not used:**

| Module | Why not |
|---|---|
| kit.compliance_lib | The deny-overrides modality lattice would invent a modality calculus the order does not state. #13 is served by the verdict itself. |
| kit.deadline_lib, date_time, kit.rolling_window | No dates (reading 12). |
| ratio helpers | No numbers. |
| currency_vocab, vat_category, country | Governing law is a judgement, not a country lookup. |

**Idioms:**

- Defeasible logic, cut-free. The default rule 'the checklist governs' is defeated by R1 (not `true`) or R2 (not `false`). Each defeater is a guarded clause whose guards are disjoint.
- `once/1` appears only around a deterministic witness search: picking the first unsure judgement key in root_exports order. It is guarded by the precedence conditions above it, so no route yields twice.
- Open texture is handed to the user: eight tri-state judgements, never derived.

## 6. kernel.clausal — the shared floor (and only that)

Shared by the slice, queries.clausal and the facade:

- `gdpr_processor_contract_key_type(Key, Kind)`: 34 rows in input_contract order. Kind is `judgement`, `crisp`, `enumerated(subprocessor_authorisation)` or `outside_fact`.
- `gdpr_processor_contract_input_problems(Profile, Problems)`, built from these checks:
  - not an attribute list, a partial list, or a compound KEY holding a variable gives `[wrong_type(profile)]`;
  - otherwise, in contract key order, `duplicate_key(K)` (no value read) else `wrong_type(K)`;
  - then `unknown_key(K)` for each non-contract key, in first-occurrence order. Unbound-variable keys are compared with `==` (the same variable is one key). Non-atom ground keys are unknown. The value of an unknown key is never checked.
- `processor_contract_verdict/3` constructor.

Nothing legal lives in the kernel.

## 7. Slice — processor_contract_status.clausal

**Statutory VALUE facts owned:** none numeric (reading 12). The slice owns its limb table `processor_contract_limb(Key, CitationAtom, Kind)` for the checklist limbs, in root_exports order:

| Key | Citation | Kind |
|---|---|---|
| contract_binding_on_processor | art_28_3 | judgement |
| contract_governed_by_union_or_member_state_law | art_28_3 | judgement |
| contract_in_writing | art_28_9 | crisp |
| contract_sets_out_categories_of_data_subjects | art_28_3 | crisp |
| contract_sets_out_controller_obligations_and_rights | art_28_3 | crisp |
| contract_sets_out_duration | art_28_3 | crisp |
| contract_sets_out_nature_of_processing | art_28_3 | crisp |
| contract_sets_out_purpose_of_processing | art_28_3 | crisp |
| contract_sets_out_subject_matter | art_28_3 | crisp |
| contract_sets_out_type_of_personal_data | art_28_3 | crisp |
| controller_given_opportunity_to_object | art_28_2 | crisp; only engaged and general_written |
| processor_informed_controller_of_intended_changes | art_28_2 | crisp; only engaged and general_written |
| processor_provides_sufficient_guarantees | art_28_1 | judgement |
| stipulates_assistance_with_articles_32_to_36_obligations | art_28_3_f | crisp |
| stipulates_assistance_with_data_subject_requests | art_28_3_e | crisp |
| stipulates_conditions_for_engaging_another_processor | art_28_3_d | crisp |
| stipulates_confidentiality_commitment | art_28_3_b | crisp |
| stipulates_deletion_or_return_of_personal_data | art_28_3_g | crisp |
| stipulates_information_and_audit_rights | art_28_3_h | crisp |
| stipulates_notice_of_infringing_instruction | art_28_3_second_subpara | crisp |
| stipulates_processing_only_on_documented_instructions | art_28_3_a | crisp |
| stipulates_security_measures | art_28_3_c | crisp |
| subprocessor_authorisation | art_28_2 | enumerated; only engaged; none = UNMET |
| subprocessor_authorisation_given_before_engagement | art_28_2 | crisp; only engaged and specific_written or general_written |
| subprocessor_contract_governed_by_union_or_member_state_law | art_28_4 | judgement; only engaged |
| subprocessor_contract_in_writing | art_28_9 | crisp; only engaged |
| subprocessor_engaged | art_28_2 | crisp; true or false MET, absent open_by_absence |
| subprocessor_obligations_same | art_28_4 | judgement; only engaged |
| subprocessor_provides_sufficient_guarantees | art_28_4 | judgement; only engaged |

All citation atoms in the table carry the prefix `eu_reg_2016_679_`.

Art 29 limb (verdict only, never in the table output):

- Key `processing_only_on_controller_instructions`, cite `art_29`.
- Absent: not read.
- `true`: MET.
- `false` with outside fact attested `true`: MET.
- `false` with outside fact attested `false`: UNMET.
- `false` with outside fact absent: `open_by_absent_outside_fact`.

**Rules:**

1. `limb_state(Key, Profile, State)`: exactly three or four mutually exclusive clauses per kind (met / unmet / open_by_absence / open_by_judgement). No cut, no if-then-else.
2. `limbs_read(Profile, Keys)`: the gating of the sub-processor limbs.
3. `contract_checklist/2` is built over `eval_requirements/4`.
4. Role stage:
   - R1 `false` gives `not_applicable`.
   - R1 absent gives `indeterminate([processing_on_behalf_of_controller])`.
   - R1 `unsure` gives `open_textured(processing_on_behalf_of_controller, cite(eu_reg_2016_679_art_4_8))`.
   - R2 `true` gives `deferred_provision(cite(eu_reg_2016_679_art_28_10))`.
   - R2 absent gives `indeterminate([processor_determines_purposes_and_means])`.
   - R2 `unsure` gives `open_textured(processor_determines_purposes_and_means, cite(eu_reg_2016_679_art_28_10))`.
5. Checklist stage: precedence (i) to (v) as written in NOTES S4.15. Each status is one clause head, with disjoint guards.
6. PAIRS:
   - present judgement keys read by the stages evaluated, in root_exports order;
   - plus `standard_clauses_adopted-absent` when that fact is absent;
   - plus `processing_required_by_union_or_member_state_law-absent` only in the step (iii) referral;
   - never a crisp key, never a present outside fact.

**Verdict atoms:** as in §1.

**Shared predicates:** none beyond kernel §6. The slice is self-contained.

**Referral rows (manifest `referrals:`)**, with their always-present inputs:

| Row | Always-present inputs |
|---|---|
| `r1_unsure` | processing_on_behalf_of_controller |
| `r2_true` | processing_on_behalf_of_controller, processor_determines_purposes_and_means |
| `r2_unsure` | processing_on_behalf_of_controller, processor_determines_purposes_and_means |
| one `open_textured` row per checklist judgement (6) | the R1 and R2 keys, plus that judgement |
| `art_29_required_by_law_absent` | the R1 and R2 keys, plus the outside fact `processing_required_by_union_or_member_state_law` |

## 8. Fixtures (worked expectations)

**F1 `eligible_no_subprocessor`.** R1 `true`, R2 `false`, every checklist key `true`/MET, `subprocessor_engaged` `false`, `standard_clauses_adopted` absent.

- Verdict: `processor_contract_verdict(eligible, [], CITATIONS)`.
- CITATIONS, each atom prefixed `eu_reg_2016_679_`:
  `[cite(art_28_3), cite(art_28_9), cite(art_28_1), cite(art_28_3_f), cite(art_28_3_e), cite(art_28_3_d), cite(art_28_3_b), cite(art_28_3_g), cite(art_28_3_h), cite(art_28_3_second_subpara), cite(art_28_3_a), cite(art_28_3_c), cite(art_28_2)]`.

**F2 `eligible_specific_written`.** As F1, but `subprocessor_engaged` `true`, `specific_written`, and every sub-processor key MET.

- Verdict: `eligible`, with F1's CITATIONS followed by `cite(eu_reg_2016_679_art_28_4)`.

**F3 `eligible_general_written`.** As F2, but `general_written`.

- `cite(eu_reg_2016_679_art_28_2)` now first appears third, after `art_28_3` and `art_28_9`.

**F4 `ineligible_missing_audit_and_writing`.** As F1, but `stipulates_information_and_audit_rights` `false` and `contract_in_writing` `false`.

- MISSING: `[contract_in_writing, stipulates_information_and_audit_rights]`.
- CITATIONS: `[cite(eu_reg_2016_679_art_28_9), cite(eu_reg_2016_679_art_28_3_h)]`.

**F5 `not_applicable`.** R1 `false`.

- Verdict: `processor_contract_verdict(not_applicable, [], [cite(eu_reg_2016_679_art_4_8)])`.

**F6 `processor_became_controller`.** R2 `true`.

- Status: `needs_legal_review(deferred_provision(cite(eu_reg_2016_679_art_28_10)), [inputs_relied_on([processing_on_behalf_of_controller-true, processor_determines_purposes_and_means-true, standard_clauses_adopted-absent])])`.

**F7 `indeterminate_missing_duration`.** As F1, but `contract_sets_out_duration` absent.

- Status: `indeterminate([contract_sets_out_duration])`.

**F8 `unsure_binding`.** As F1, but `contract_binding_on_processor` `unsure`.

- Status: `needs_legal_review(open_textured(contract_binding_on_processor, cite(eu_reg_2016_679_art_28_3)), [inputs_relied_on(PAIRS)])`.

**F9 `art_29_true`.** F1 plus `processing_only_on_controller_instructions` `true`.

- Verdict: identical to F1.

**F10 `art_29_false_law_true`.** F1 plus conduct `false` and the outside fact attested `true`.

- Verdict: identical to F1.

**F11 `art_29_false_law_false`.** F1 plus conduct `false` and the outside fact attested `false`.

- Status: `ineligible`.
- MISSING: `[processing_only_on_controller_instructions]`.
- CITATIONS: `[cite(eu_reg_2016_679_art_29)]`.

**F12 `art_29_false_law_absent`.** F1 plus conduct `false` and the outside fact absent.

- Status: `needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_29), cite(eu_reg_2016_679_art_29)), [resolution(cite(eu_reg_2016_679_art_29), not_attempted), inputs_relied_on(PAIRS)])`.
- PAIRS includes `processing_required_by_union_or_member_state_law-absent`.

**F13 `input_problems`.** A duplicate `contract_in_writing` plus a key `colour`.

- Verdict: `processor_contract_verdict(input_problems([duplicate_key(contract_in_writing), unknown_key(colour)]), [], [])`.

**Checklist invariant.** For F9 to F12, `contract_checklist/2` and `processor_contract_outside_facts/2` give exactly F1's answers.
