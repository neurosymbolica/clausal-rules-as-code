# SIGNATURE — eu/data_protection/gdpr_accountability_security

## Public query surface (summary)

The facade gives an eligibility verdict over the seven duties:

- `decide_gdpr_accountability_security(Profile, gdpr_accountability_security_verdict(Status, Citations))`
- `gdpr_accountability_security_status(Profile, Status)`
- the cited checklist `gdpr_accountability_security_checklist(Profile, Checklist)`
- `gdpr_accountability_security_what_if(Profile, Key, Value, Verdict)`

The CALLED CONTRACT queries are:

- `duty_status/5`
- `non_binding_items/3`
- `joint_controller_arrangement/3`
- `joint_controller_arrangement_content/4`
- `gdpr_accountability_security_input_problems/2`

The contract names are kept exactly, without the package prefix, because the contract fixes them. PROFILE is an attribute list `[attribute(Key, Value), ...]` read only with `profile_get/3`.

Totality and determinism:

- Every query yields exactly ONE solution for every PROFILE when DUTY/TOPIC is a listed atom.
- An unlisted DUTY/TOPIC fails on a well-formed profile.
- The input check always yields exactly one solution and never raises.

No statutory figures: the domain has no thresholds, periods or money. Nothing is imported or declared with `constant_value`.

## Verdict STATUS atoms (replace scaffold placeholders)

The facade (`gdpr_accountability_security_status/2`, `decide_...`) uses labels `labels(all_duties_met, duties_unresolved, a_duty_not_met)`. Its Status is one of:

- `all_duties_met` — every one of the seven duties is `met`.
- `a_duty_not_met` — at least one duty is `not_met`.
- `duties_unresolved` — none is `not_met`, but at least one is referred.
- `input_problems(Problems)` — the input check failed (given first).

The bare atom `indeterminate` is never used (atom-shadowing trap).

Contract RESULT atoms:

- `duty_status`: `met`, `not_met`, `indeterminate([Key])`, `needs_legal_review(Reason, Context)`, `input_problems(Problems)`.
- `joint_controller_arrangement`: `not_joint_controllers`, `arrangement_not_required`, `arrangement_in_place`, `arrangement_missing`, plus the status compounds.
- `joint_controller_arrangement_content`: `content_requirements_met`, `content_requirements_not_met`, plus the status compounds.
- `non_binding_items` ITEMS: a list of `non_binding_item(Name, cite(Key))`, or `input_problems(Problems)` alone.

Reason constructors produced: `open_textured/2`, `cross_reference_unresolved/2`.

Result constructors (exported, never queried): `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `cross_reference_unresolved/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`, `resolution/2`, `inputs_relied_on/1`, `provenance/2`, `outside_fact/2`, `attested/2`, `attestation/4`, `url/2`, `document/2`, `non_binding_item/2`.

## Profile keys (seventeen, root_exports / input_contract order)

| # | key | kind | values |
|---|-----|------|--------|
| 1 | accountability_demonstrated | outside fact | attested(true\|false, attestation(By, At, Reason, Evidence)), ground |
| 2 | controller_measures_implemented_and_reviewed | outside fact | as above |
| 3 | data_protection_policies_implemented | outside fact | as above |
| 4 | by_design_measures_implemented | outside fact | as above |
| 5 | by_default_only_necessary_data_processed | outside fact | as above |
| 6 | security_level_appropriate_to_risk | outside fact | as above |
| 7 | authorised_persons_process_only_on_instructions | outside fact | as above |
| 8 | controllers_jointly_determine_purposes_and_means | judgement (tri-state) | true, false, unsure |
| 9 | responsibilities_set_by_union_or_member_state_law | crisp | true, false |
| 10 | arrangement_between_controllers_exists | crisp | true, false |
| 11 | arrangement_reflects_roles_and_relationships | outside fact | attested(...) |
| 12 | essence_of_arrangement_made_available | crisp | true, false |
| 13 | by_default_amount_collected_limited_to_necessary | outside fact, OPTIONAL cut-only | attested(...) |
| 14 | by_default_extent_of_processing_limited_to_necessary | outside fact, OPTIONAL cut-only | attested(...) |
| 15 | by_default_storage_period_limited_to_necessary | outside fact, OPTIONAL cut-only | attested(...) |
| 16 | by_default_accessibility_limited_to_necessary | outside fact, OPTIONAL cut-only | attested(...) |
| 17 | by_default_not_accessible_to_indefinite_number_without_intervention | crisp, OPTIONAL cut-only | true, false |

There are no numeric or date keys. The completion test applies to keys 1-12 only (reading 7(e)).

## Citation-key atoms (canonical lexicon, never shortened)

- Art 5(1) principles: `eu_reg_2016_679_art_5_1_a`, `eu_reg_2016_679_art_5_1_b`, `eu_reg_2016_679_art_5_1_c`, `eu_reg_2016_679_art_5_1_d`, `eu_reg_2016_679_art_5_1_e`, `eu_reg_2016_679_art_5_1_f`
- Art 5(2): `eu_reg_2016_679_art_5_2`
- Art 24: `eu_reg_2016_679_art_24_1`, `eu_reg_2016_679_art_24_2`
- Art 25: `eu_reg_2016_679_art_25_1`, `eu_reg_2016_679_art_25_2`
- Art 26: `eu_reg_2016_679_art_26_1`, `eu_reg_2016_679_art_26_2`
- Art 32(1) and examples: `eu_reg_2016_679_art_32_1`, `eu_reg_2016_679_art_32_1_a`, `eu_reg_2016_679_art_32_1_b`, `eu_reg_2016_679_art_32_1_c`, `eu_reg_2016_679_art_32_1_d`
- Art 32(2) and 32(4): `eu_reg_2016_679_art_32_2`, `eu_reg_2016_679_art_32_4`

These are declared in `citations.clausal` (citation_vocabulary).

## Referral target atoms (outside_facts: block; cite(TARGET))

Only `arrangement_roles_statement` is fixed by the contract. The others are planned here; if the manifest already names them, the manifest wins.

| outside fact | target |
|--------------|--------|
| accountability_demonstrated | accountability_statement |
| controller_measures_implemented_and_reviewed | controller_measures_statement |
| data_protection_policies_implemented | data_protection_policies_statement |
| by_design_measures_implemented | by_design_measures_statement |
| by_default_only_necessary_data_processed | by_default_measures_statement |
| security_level_appropriate_to_risk | security_level_statement |
| authorised_persons_process_only_on_instructions | processing_on_instructions_statement |
| arrangement_reflects_roles_and_relationships | arrangement_roles_statement |
| by_default_amount_collected_limited_to_necessary | by_default_amount_statement |
| by_default_extent_of_processing_limited_to_necessary | by_default_extent_statement |
| by_default_storage_period_limited_to_necessary | by_default_storage_period_statement |
| by_default_accessibility_limited_to_necessary | by_default_accessibility_statement |

The four aspect targets are declared for completeness; they are never referred.

## Public predicates (one line each)

- `duty_status(Profile, Duty, Result, Basis, Citations)`: steps (0), (B for data_protection_by_default), (1)-(3) — Art 5(2), 24(1), 24(2), 25(1), 25(2), 32(1)+(2), 32(4).
- `non_binding_items(Profile, Topic, Items)`: fixed item lists for accountability_principles and security_measures — Art 5(1)(a)-(f), Art 32(1)(a)-(d).
- `joint_controller_arrangement(Profile, Result, Citations)`: steps (1)-(6) — Art 26(1).
- `joint_controller_arrangement_content(Profile, Result, Basis, Citations)`: steps (1)-(5) — Art 26(2).
- `gdpr_accountability_security_input_problems(Profile, Problems)`: the typed input check. No citation; it is a contract check.
- `decide_gdpr_accountability_security(Profile, Verdict)`: Verdict = `gdpr_accountability_security_verdict(Status, Citations)`. It runs `assess/6` over the seven duties; Citations are the set of item citations — Art 5(2), 24, 25, 32.
- `gdpr_accountability_security_status(Profile, Status)`: the Status of the decide verdict — same citations.
- `gdpr_accountability_security_checklist(Profile, Checklist)`: a list of `item(Duty, met | unmet(statement_not_met) | unknown([Key]), cite(FirstCitationOfDuty))`, in duty order; `[]` on input problems (#7 justification).
- `gdpr_accountability_security_what_if(Profile, Key, Value, Verdict)`: does `profile_set(Profile, attribute(Key, Value), Changed)`, then `decide_gdpr_accountability_security(Changed, Verdict)`.
- `fixture(Name, Profile)`: named fixture profiles, listed under the fixtures section below.

## Package layout (kept as scaffolded)

`kernel.clausal` -> `citations.clausal` -> `parameters.clausal` -> `gdpr_accountability_security.clausal` -> `queries.clausal` -> `fixtures.clausal` -> package facade. The file and module names are unchanged.

### kernel.clausal (shared floor)

It holds only what the slice, the queries file and the facade all need:

- `contract_key(Key, Kind)` for the seventeen keys in root_exports order. Kind is one of `outside_fact`, `judgement`, `crisp`.
- `key_value_in_type(Kind, Value)` with these clauses:
  - outside_fact: `Value = attested(Truth, attestation(_, _, _, _))`, with Truth `true` or `false`, and `ground(Value)`;
  - judgement: `true`, `false`, `unsure`;
  - crisp: `true`, `false`.
- `gdpr_accountability_security_input_problems/2`. It is safe for an unbound profile, a partial list or an unbound element: the profile is classified by `var/1` / `[]` / `[_|_]` tail checks before any unification. It works as follows:
  - for each contract key in order, count the elements whose key is `==` that key;
  - more than one gives `duplicate_key`;
  - exactly one with its value out of type gives `wrong_type`;
  - then `unknown_key` for each non-contract key, including non-atoms and variables, deduplicated by `==` in first-occurrence order.
- The export list of the result constructors.

### citations.clausal

`citation_vocabulary/1` facts for the 21 citation keys above. It holds no logic.

### parameters.clausal

It contains no statutory figures (no thresholds, periods or amounts). It stays as a documented empty parameter module, so that no figure is ever inlined.

### gdpr_accountability_security.clausal (the single determination slice)

**Value facts it owns:**

- `duty_key(Duty, Key)` — seven rows: accountability / accountability_demonstrated, controller_measures / controller_measures_implemented_and_reviewed, data_protection_policies / data_protection_policies_implemented, data_protection_by_design / by_design_measures_implemented, data_protection_by_default / by_default_only_necessary_data_processed, security_of_processing / security_level_appropriate_to_risk, processing_on_instructions / authorised_persons_process_only_on_instructions.
- `duty_citations(Duty, Citations)` — the per-duty cite lists of THE LIMBS. Security_of_processing is `[cite(eu_reg_2016_679_art_32_1), cite(eu_reg_2016_679_art_32_2)]`.
- `outside_fact_reference(Key, cite(FirstCitation), cite(Target))` — twelve rows, from the targets table.
- `by_default_cut_key(Position, Key, Kind)` — the five reading-(7) keys in root_exports order, positions 1-5. Kind is `outside_fact` for positions 1-4 and `crisp` for 5.
- `non_binding_item_list(accountability_principles, Items)` and `non_binding_item_list(security_measures, Items)` — the two fixed lists, in contract order.

**Rules / requirements:**

1. **duty_status step (0).** `input_problems(P)` with `P \== []`, BASIS `[]`, CITATIONS `[]`. DUTY is not read.
2. **duty_status step (B)** (data_protection_by_default only). There are five disjoint clauses. Clause i fires when key i is false, and each of keys 1..i-1 is absent or true.
   - Absence is tested with `profile_lacks/2`, presence with `profile_get/3`.
   - The aspect statement form gives BASIS `[outside_fact(K, Attested)]`; the crisp form gives BASIS `[]`.
   - CITATIONS `[cite(eu_reg_2016_679_art_25_2)]`.
   - A helper `no_by_default_cut(Profile)` holds when none of the five is false. It is written as a conjunction of per-key `not_false` clauses (absent or true): one solution, no negation-as-failure over the list.
3. **duty_status steps (1)-(3).** The guard is: problems `[]`, `duty_key(Duty, Key)`, and for data_protection_by_default also `no_by_default_cut`.
   - (1) Key absent: `needs_legal_review(cross_reference_unresolved(cite(C), cite(T)), [resolution(cite(T), not_attempted), inputs_relied_on([Key-absent])])`, `[]`, `[]`.
   - (2) `attested(true, _)`: `met`, `[outside_fact(Key, Value)]`, the duty's citations.
   - (3) `attested(false, _)`: `not_met`, with the same BASIS and CITATIONS as (2).
   - An unlisted Duty makes `duty_key` fail, so there is no solution.
4. **non_binding_items.** (0) gives Items `input_problems(P)`. Otherwise problems `[]` and `non_binding_item_list(Topic, Items)`; an unlisted Topic fails.
5. **joint_controller_arrangement.** Six disjoint routes over J/L/A, exactly per the contract (in the contract table J is `controllers_jointly_determine_purposes_and_means`, L is `responsibilities_set_by_union_or_member_state_law`, A is `arrangement_between_controllers_exists`).
   - The unsure routes give `needs_legal_review(open_textured(J, cite(eu_reg_2016_679_art_26_1)), [inputs_relied_on([J-unsure])])`.
   - The final atoms are folded into the clause heads (C17).
6. **joint_controller_arrangement_content.** Five disjoint routes over E/R (in the contract table E is `essence_of_arrangement_made_available`, R is `arrangement_reflects_roles_and_relationships`):
   - E false;
   - R false, with E true or absent;
   - E absent, with R true or absent;
   - E true and R absent, which is the referral to `arrangement_roles_statement`;
   - E true and R true.
7. **Facade requirement.** `requirement(Duty, Profile, Status, Citation)` has three exclusive clauses mapping `duty_status`: `met` to `met`; `not_met` to `unmet(statement_not_met)`; `needs_legal_review(_, _)` to `unknown([Key])`. The kit calls it RequirementId-first, through `assess(gdpr_accountability_security, [accountability, controller_measures, data_protection_policies, data_protection_by_design, data_protection_by_default, security_of_processing, processing_on_instructions], Profile, requirement, labels(all_duties_met, duties_unresolved, a_duty_not_met), Result)`.

**Verdict atoms:** the slice owns all the RESULT atoms and the facade labels listed above.

**Shared predicates:** the slice exports nothing to another slice (it is the only one). From the kernel it consumes `contract_key/2` and `gdpr_accountability_security_input_problems/2`.

**Style:** clauses are mutually exclusive by value pattern. There is no `!`, `->`, `*->`, `once/1` or `\+` over multi-solution goals. One goal per line. CamelCase full-word variables (`Profile`, `AttestedValue`, `JudgementValue`, `DutyCitations`).

### queries.clausal

It re-exports the five contract predicates and holds the facade-side wrappers: checklist extraction from `assessment/3` and citation collection via `sort/2`, so each `cite` is written once.

### fixtures.clausal

It holds the `fixture(Name, Profile)` facts:

- `all_duties_attested_true`
- `security_attested_false`
- `by_default_overall_true_amount_aspect_false`
- `by_default_two_cut_keys_false`, which checks that only the first decides
- `by_default_crisp_accessibility_false`
- `accountability_statement_absent`
- `joint_controllers_law_absent`
- `joint_controllers_unsure_law_false_arrangement_absent`
- `joint_controllers_arrangement_missing`
- `arrangement_content_essence_false`
- `arrangement_content_roles_absent`
- `duplicate_key_profile`
- `unbound_attestation_part`
- `partial_list_profile` (built in a test, because a fixture fact cannot hold an open tail safely)
- `unknown_key_profile`
- `empty_profile`

## Planned reuse (manifest `uses:`)

- `formalize_lib`: `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3`, `assess/6`, `labels/3`, `assessment/3`, `item/3`, `unmet/1`, `unknown/1`.
- `validate_props` (tests): `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1`.
- Not used, with the reason:
  - `kit/compliance_lib` — there is no modality combination; the order only reports attested statements.
  - `query_combinators` `what_if/5` — it expects a dict; the attribute-list profile uses `profile_set/3` instead.
  - `currency_vocab`, `vat_category`, `country` — no such values.
- Local, recurring candidate: the attested outside-fact reader and the ground-term input check (see NOTES.md).

## Test plan (seven modes)

1. Per-rule unit tests: each step of each query, with a positive and a negative test over the same case.
2. Counting: `findall` + `length(_, 1)` for every query, fixture and listed DUTY/TOPIC, plus `length(_, 0)` for an unlisted DUTY/TOPIC on a well-formed profile.
3. Input check: duplicates, wrong types, unbound value, unbound attestation part, non-atom and variable keys, partial list, unbound profile, non-attribute element, unknown keys in first-occurrence order.
4. Precedence: input problems before everything; a false cut key before an absent overall statement; E false before R; R false before E absent; missing L or A named before the `unsure` referral.
5. Citation completeness: every cite is in citation_vocabulary (`prop_citation_complete`, `bad_citation`).
6. Optional-key invariance: adding absent or true reading-(7) keys never changes any answer.
7. Facade / what-if: verdict labels, cited checklist (#2 and #7), and a what_if flip from `all_duties_met` to `a_duty_not_met`.
