# SIGNATURE — eu/nis2_incident_report_content

## 0 Public query surface (summary)

The called contract has four queries plus the input check. These names are FIXED by the contract and are called by the scorer:

- `report_content_requirement/4`
- `report_content_items/3`
- `report_recipient/3`
- `onward_transmission_duties/3`
- `nis2_incident_report_content_input_problems/2`

The scaffold facade names are kept as thin projections of the contract queries. They add no rule:

- `decide_nis2_incident_report_content/2`
- `nis2_incident_report_content_status/2`
- `nis2_incident_report_content_checklist/2`
- `nis2_incident_report_content_what_if/4`
- the fixtures

Every public predicate yields EXACTLY ONE solution for every input term, and it never fails and never raises. This must hold without `!`, `->` or `*->`. It is achieved with mutually exclusive guarded clauses (`var/1`, `atom/1`, `is_list/1`, `==`, `\+`) and ground outputs folded into clause heads (C17). There are no floats, strings or records. Booleans are the atoms `true` and `false`.

There are no imported figures and no `constant_value`: this order has no numeric threshold and no period, because time is deferred.

## 1 Verdict STATUS atoms (replacing the scaffold placeholders)

The placeholders `{ required, permitted, not_applicable }` are replaced by the atoms below. These form verdict_vocabulary; `true` and `false` are never pinned there.

- Content qualifiers, which are also the QUALIFIER of `item/2`: `required`, `required_where_applicable`, `required_where_available`, `not_named_for_this_step`.
- Recipient roles: `csirt`, `competent_authority`.
- Onward duties:
  - the duty atoms `competent_authority_forwards_notification_to_csirt` and `single_point_of_contact_provided_with_relevant_information`;
  - the bare atom `no_onward_transmission_duty`.
- Result compounds: `items(ITEMS)`, `item(CONTENT_ITEM, QUALIFIER)`, `duties(DUTIES)`.
- Status compounds:
  - `indeterminate([KEY])`, always with exactly one key. The bare atom `indeterminate` is NEVER written.
  - `needs_legal_review(open_textured(KEY, cite(CITATION_KEY)), [inputs_relied_on(PAIRS)])`, optionally followed by an unscored `provenance(CLAUSE, CITATIONS)`.
  - `input_problems(PROBLEMS)`.
- Problem terms: `duplicate_key(KEY)`, `wrong_type(KEY)`, `unknown_key(KEY)`, plus the argument problems `wrong_type(step)`, `wrong_type(content_item)` and `wrong_type(profile)`.
- Result constructors: these are exported, never called as queries.

Every status compound has CITATIONS `[]`.

## 2 Profile keys (root_exports / input_contract order)

PROFILE is `[attribute(KEY, VALUE), ...]`, read only with `profile_get/3`, by presence first and then by value. Both keys are booleans or tri-state judgements; there are no numeric keys and no dates.

1. `member_state_provides_notification_to_competent_authority`. FACT key, type `boolean` (the atoms `true` and `false`; `unsure` is `wrong_type`). Source: Art 23(1), first sentence, and the Art 23(4) lead words.
2. `significant_incident_cross_border_or_cross_sectoral`. JUDGEMENT key, type `one_of(boolean, unsure)` (the atoms `true`, `false`, `unsure`). Source: Art 23(1), sixth sentence. This is the open-textured idiom: `unsure` is handed to the user or lawyer, and no crisp test is invented.

No attested wrapper is used. Absence is never a problem.

## 3 Argument atoms (input enumerations)

- **STEP**, six atoms in this order: `early_warning`, `incident_notification`, `intermediate_report`, `final_report`, `progress_report`, `final_report_after_handling`.
- **CONTENT_ITEM**, twelve atoms in this order, which is the scored order of `items/1`:
  1. `suspected_unlawful_or_malicious_acts`
  2. `possible_cross_border_impact`
  3. `update_of_early_warning_information`
  4. `initial_assessment_including_severity_and_impact`
  5. `indicators_of_compromise`
  6. `relevant_status_updates`
  7. `detailed_description_including_severity_and_impact`
  8. `type_of_threat_or_root_cause`
  9. `applied_and_ongoing_mitigation_measures`
  10. `cross_border_impact`
  11. `information_enabling_determination_of_cross_border_impact`
  12. `contact_person`

## 4 Citation-key atoms (canonical lexicon, citations.clausal)

These are written as `cite(KEY)`. Never shorten them.

| Key | Source |
|---|---|
| `eu_dir_2022_2555_art_23_1` | Art 23(1): first, third, fifth and sixth sentences |
| `eu_dir_2022_2555_art_23_4` | Art 23(4): lead words and second subparagraph |
| `eu_dir_2022_2555_art_23_4_a` | point (a) |
| `eu_dir_2022_2555_art_23_4_b` | point (b) |
| `eu_dir_2022_2555_art_23_4_c` | point (c) |
| `eu_dir_2022_2555_art_23_4_d` | point (d) |
| `eu_dir_2022_2555_art_23_4_d_i` | point (d)(i) |
| `eu_dir_2022_2555_art_23_4_d_ii` | point (d)(ii) |
| `eu_dir_2022_2555_art_23_4_d_iii` | point (d)(iii) |
| `eu_dir_2022_2555_art_23_4_d_iv` | point (d)(iv) |
| `eu_dir_2022_2555_art_23_4_e` | point (e) |

Art 23(2), 23(3), 23(5) to (10) and 23(11) are deferred, and no limb emits them.

## 5 Public predicates (one line each)

- `report_content_requirement(Step, ContentItem, Result, Citations)`: the cell of THE CONTENT TABLE (required / required_where_applicable / required_where_available / not_named_for_this_step).
  - Argument problems come first: `input_problems([wrong_type(step)?, wrong_type(content_item)?])`, in that order, with `[]` citations.
  - Citations are `cite(eu_dir_2022_2555_art_23_4)`, then the step keys, then the item key only when the cell is named, each key once.
  - Sources: Art 23(4)(a) to (e), (d)(i) to (iv), and Art 23(1), third sentence.
- `report_content_items(Step, Result, Citations)`: `items(ITEMS)`, holding `item(ContentItem, Qualifier)` for every named cell in item order, with `items([])` for progress_report.
  - Citations are art_23_4, the step keys and each listed item's key, each once.
  - `input_problems([wrong_type(step)])` is returned when STEP is at fault.
  - Sources: Art 23(4)(a) to (e), and Art 23(1), third sentence.
- `report_recipient(Profile, Result, Citations)`: steps (C0) to (C3) of THE LIMBS.
  - (C0) input problems.
  - (C1) `indeterminate([member_state_provides_notification_to_competent_authority])` when the key is absent.
  - (C2) `true` gives `competent_authority`.
  - (C3) `false` gives `csirt`.
  - Citations for a final answer: `[cite(eu_dir_2022_2555_art_23_1), cite(eu_dir_2022_2555_art_23_4)]`. Sources: Art 23(1), first sentence; Art 23(4), lead words.
- `onward_transmission_duties(Profile, Result, Citations)`: steps (D0) to (D4) of THE LIMBS.
  - (D0) input problems.
  - (D1) the fact key is absent: indeterminate.
  - (D2) the judgement key is absent: indeterminate.
  - (D3) the judgement is unsure: `needs_legal_review(open_textured(significant_incident_cross_border_or_cross_sectoral, cite(eu_dir_2022_2555_art_23_1)), [inputs_relied_on([member_state_provides_notification_to_competent_authority-Value, significant_incident_cross_border_or_cross_sectoral-unsure])])`.
  - (D4) `duties(...)` in fixed order, or `no_onward_transmission_duty`, with citations `[cite(eu_dir_2022_2555_art_23_1)]`.
  - Source: Art 23(1), fifth and sixth sentences.
- `nis2_incident_report_content_input_problems(Profile, Problems)`: the bare PROBLEMS list, `[]` when well-formed.
  - For each contract key in order, `duplicate_key` (whose values are not read), else `wrong_type`.
  - Then `unknown_key(Key)` in order of first occurrence, deduplicated by `==`, with the value never checked.
  - `[wrong_type(profile)]` when the profile is not a proper list of `attribute/2` terms: an unbound profile, a partial list or an unbound element.
  - Source: input_contract.
- `decide_nis2_incident_report_content(Profile, nis2_incident_report_content_verdict(Status, Citations))`: the obligation verdict. Status and Citations are exactly the RESULT and CITATIONS of `onward_transmission_duties/3`. Source: Art 23(1), fifth and sixth sentences.
- `nis2_incident_report_content_status(Profile, Status)`: the status determination. Status is exactly the RESULT of `report_recipient/3` (`csirt`, `competent_authority` or a status compound). Source: Art 23(1), first sentence; Art 23(4).
- `nis2_incident_report_content_checklist(Profile, Checklist)`: the justification view. A list of formalize_lib `item(RequirementId, Status, cite(eu_dir_2022_2555_art_23_1))` built with `eval_requirements/4` over the requirement ids `[competent_authority_forwarding, single_point_of_contact_information]`. The checklist is `[]` when the input check reports problems. Source: Art 23(1), fifth and sixth sentences.
- `nis2_incident_report_content_what_if(Profile, Key, Value, Result)`: recomputes the `onward_transmission_duties` RESULT with every `attribute(Key, _)` replaced by `attribute(Key, Value)`. It uses `what_if/5` from kit/query_combinators with the closure `nis2_incident_report_content_duties_result`.
  - An override that makes the profile ill-formed gives `input_problems(...)`.
  - Phase P2 must verify that `what_if/5` handles an attribute list; if it does not, use `profile_set/3`.
  - Source: Art 23(1).
- `nis2_incident_report_content_fixture(FixtureName, Profile)` and `nis2_incident_report_content_fixture_expectation(FixtureName, Query, Expected)`: the fixtures (see section 9).

## 6 Planned reuse (manifest `uses:`)

- `formalize_lib`:
  - `profile_get/3`, `profile_has/2` and `profile_lacks/2` for reading.
  - `check_true/4` for the fact key and `check_tri/4` for the judgement key, in the checklist requirements. Phase P2 must verify that check_tri maps `unsure` and absent to `unknown([Key])`; otherwise write three local clauses (met, unmet, unknown).
  - `eval_requirements/4` for the checklist. This avoids the R1 lint; never hand-roll a findall over item rows.
  - the constructors `attribute/2`, `item/3`, `unmet/1`, `unknown/1`.
- `kit/query_combinators`: `what_if/5`.
- `validate_props` (tests only): `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`.
- `list_item/3` (built in): not needed. Item order is walked recursively over the item-order list.
- Deliberately NOT used:
  - `kit/deadline_lib`, `library(datetime)` and `kit/rolling_window`: no clock (reading (12)).
  - `kit/compliance_lib`: there is no permitted/forbidden lattice, because the outputs are content qualifiers.
  - `country`: no Member State is identified.
  - currency_vocab and vat_category.
- Caution: `profile_get/3` unifies. The queries read keys ONLY after the input check returns `[]`. At that point no variable key remains, since a variable key would be an unknown_key problem, and no duplicates remain. So `profile_get` cannot match a variable key or yield twice.

## 7 Layout

kernel -> citations -> parameters -> nis2_incident_report_content -> queries -> fixtures -> package facade.

### 7.1 kernel.clausal (the shared floor — ONLY what is shared)

- `nis2_incident_report_content_input_problems/2`. It is shared by the slice's profile queries, the facade, what_if and the checklist.
  - Helpers, all `==`-based: `nis2_incident_report_content_contract_key/2` (key and type, in contract order), `nis2_incident_report_content_value_has_type/2`, the duplicate count, and first-occurrence deduplication of unknown keys.
  - The term-identity rule: the same variable twice is one key; two distinct variables are two keys. `7` and `7.0` are two keys.
- `nis2_incident_report_content_duties_result/2`. A 2-argument projection of `onward_transmission_duties/3`, used as the what_if closure. It lives in the queries file and is listed here only because the facade shares it.

### 7.2 citations.clausal

The eleven citation keys of section 4 as citation_vocabulary facts, each with its pinned unit id (for example `32022L2555#point_023.004_d_iii`) and the source sha256.

### 7.3 parameters.clausal

No statutory figure. Art 23(4) has time words, but they are deferred. The file states that and declares no `constant_value`.

## 8 Determination slice — nis2_incident_report_content.clausal

This slice is self-contained, and a later phase authors it from this section alone.

**Value facts it owns (the content table; they live here, not in a shared constants file):**

- `nis2_incident_report_content_step_order(Steps)`: the six step atoms in order.
- `nis2_incident_report_content_item_order(Items)`: the twelve item atoms in order.
- `nis2_incident_report_content_cell(Step, ContentItem, Qualifier)`: all 72 rows written out explicitly, one per pair, so that every pair has exactly one row. The legend for the table below is R = `required`, WA = `required_where_applicable`, WV = `required_where_available`, and — = `not_named_for_this_step`.

| item | early_warning | incident_notification | intermediate_report | final_report | progress_report | final_report_after_handling |
|---|---|---|---|---|---|---|
| suspected_unlawful_or_malicious_acts | WA | — | — | — | — | — |
| possible_cross_border_impact | WA | — | — | — | — | — |
| update_of_early_warning_information | — | WA | — | — | — | — |
| initial_assessment_including_severity_and_impact | — | WA | — | — | — | — |
| indicators_of_compromise | — | WV | — | — | — | — |
| relevant_status_updates | — | — | R | — | — | — |
| detailed_description_including_severity_and_impact | — | — | — | R | — | R |
| type_of_threat_or_root_cause | — | — | — | R | — | R |
| applied_and_ongoing_mitigation_measures | — | — | — | R | — | R |
| cross_border_impact | — | — | — | WA | — | WA |
| information_enabling_determination_of_cross_border_impact | R | R | R | R | — | R |
| contact_person | — | — | — | — | — | — |

The named-cell counts are 3, 4, 2, 5, 0 and 5, which matches (B1).

- `nis2_incident_report_content_step_citation(Step, CitationKeys)`:

| Step | Citation keys |
|---|---|
| early_warning | [art_23_4_a] |
| incident_notification | [art_23_4_b] |
| intermediate_report | [art_23_4_c] |
| final_report | [art_23_4_d] |
| progress_report | [art_23_4_e] |
| final_report_after_handling | [art_23_4_d, art_23_4_e] |

  All keys are written in full as `eu_dir_2022_2555_...`.
- `nis2_incident_report_content_item_citation(ContentItem, CitationKey)`: eleven rows, one for each item except `contact_person`, as in THE CONTENT TABLE. There is no row for contact_person, because it is never named, so its key is never needed.

**Rules:**

1. **Argument check.** `nis2_incident_report_content_step_at_fault/1` and `..._content_item_at_fault/1` are guarded by `atom/1` and `memberd/2` membership. An unbound argument, a string, a number or a compound is at fault and must never unify into a step. The problem list is built in argument order, with one solution.
2. **report_content_requirement (A0, A1).**
   - (A0) runs when either argument is at fault.
   - (A1) gives the cell. Its citations are art_23_4, then the step keys, then the item key when the qualifier is not `not_named_for_this_step`, with deduplication.
3. **report_content_items (B0, B1).** (B0) is `[wrong_type(step)]`. (B1) walks the item-order list recursively and keeps `item(I, Q)` where the cell is not `not_named_for_this_step`. Its citations are art_23_4, the step keys and the listed items' keys, each once.
4. **report_recipient (C0 to C3).** One clause per disjoint route. Results such as `competent_authority` and `csirt` are folded into the heads.
5. **onward_transmission_duties (D0 to D4).** Four (D4) routes:
   - true/true gives `duties([competent_authority_forwards_notification_to_csirt, single_point_of_contact_provided_with_relevant_information])`;
   - true/false gives `duties([competent_authority_forwards_notification_to_csirt])`;
   - false/true gives `duties([single_point_of_contact_provided_with_relevant_information])`;
   - false/false gives `no_onward_transmission_duty`.

   The referral row is `nis2_incident_report_content_referral(onward_transmission_duties, significant_incident_cross_border_or_cross_sectoral, eu_dir_2022_2555_art_23_1, [member_state_provides_notification_to_competent_authority, significant_incident_cross_border_or_cross_sectoral])`. PAIRS are built from its `inputs` in root_exports order.
6. **Checklist requirements**, in the order `requirement(RequirementId, Profile, Status, Citation)`, RequirementId first:
   - `competent_authority_forwarding`, through `check_true` on the fact key;
   - `single_point_of_contact_information`, through `check_tri` on the judgement key.

   Both cite `cite(eu_dir_2022_2555_art_23_1)`.

**Verdict atoms of this slice:** all the atoms of section 1.

**Predicates it must SHARE (and so take from kernel):** only `nis2_incident_report_content_input_problems/2`. Everything else is local.

## 9 Queries, fixtures and tests

**Queries file:** the projections used by the facade (`..._duties_result/2`, and the recipient projection).

**Fixtures** (profile, then the expected answer):

| Fixture | Profile | Expected |
|---|---|---|
| csirt_cross_border | fact `false`, judgement `true` | `duties([single_point_of_contact_provided_with_relevant_information])`, `csirt` |
| competent_authority_domestic | `true` / `false` | `duties([competent_authority_forwards_notification_to_csirt])`, `competent_authority` |
| both_true | `true` / `true` | both duties |
| both_false | `false` / `false` | `no_onward_transmission_duty` |
| missing_member_state_choice | judgement `unsure` only | `indeterminate([member_state_provides_notification_to_competent_authority])` |
| missing_judgement | fact only | duties `indeterminate([significant_incident_cross_border_or_cross_sectoral])`; recipient final |
| unsure_judgement | fact `true`, judgement `unsure` | `needs_legal_review` with PAIRS `[...-true, ...-unsure]` |
| fact_key_unsure | fact `unsure` | `input_problems([wrong_type(member_state_provides_notification_to_competent_authority)])` |
| duplicate_fact_key | fact key twice | `[duplicate_key(member_state_provides_notification_to_competent_authority)]` |
| unknown_key_with_variable_value | an unknown key with a variable value | `[unknown_key(...)]` |
| not_attribute_list | not an attribute list | `[wrong_type(profile)]` |
| unbound_profile | unbound profile | `[wrong_type(profile)]` |

**Tests:**

- **Per-rule tests:**
  - all 72 `report_content_requirement` pairs, with result and citation set;
  - all six `report_content_items` steps, with exact list order;
  - bad arguments (variable, string, number, compound, misspelt atom; both at fault);
  - report_recipient for true, false and absent;
  - onward_transmission_duties over all 12 key combinations;
  - the input-check edge cases of THE INPUT CHECK.
- **Every negative test is paired with a positive one.**
- **Solution counting:** `findall` plus `length(_, 1)` for every query.
- **Properties** (validate_props):
  - totality and determinism, with exactly one solution per call;
  - citation completeness: every final answer has non-empty canonical `cite/1` keys, and every status has `[]`;
  - missing-key coverage;
  - the completion meaning over every profile of both keys;
  - the items list equals the named cells of report_content_requirement, and the items citations equal the union of those cells' citations.
