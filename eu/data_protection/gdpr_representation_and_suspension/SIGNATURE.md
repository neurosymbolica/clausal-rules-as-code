# SIGNATURE — eu/data_protection/gdpr_representation_and_suspension

## Public query surface

The primary surface is the five called-contract queries plus the input check.
The names are fixed by the INTERFACE.

- Each takes PROFILE first. PROFILE is an attribute list `[attribute(KEY, VALUE), ...]` read only with `formalize_lib:profile_get/3`.
- Each yields EXACTLY ONE solution.
- RESULT is returned bare, never wrapped.

The scaffold facade wraps these behind one QUESTION term:

- `question(QUERY, PROFILE, ACTION)`, with QUERY one of the five query atoms;
- ACTION is the atom `none` for the three Art 81 queries.

The facade gives:

- `decide_gdpr_representation_and_suspension(QUESTION, gdpr_representation_and_suspension_verdict(STATUS, CITATIONS))`;
- `gdpr_representation_and_suspension_status(QUESTION, STATUS)`.

**Totality:** every query and the input check are total over all terms.

**Determinism (one solution):** each ladder is written as head-folded clauses with
mutually exclusive guards. There is no cut, no `->` and no `*->`.

- Positive guards use `memberd/2`.
- Negative guards use `not_member/2`.
- First-absent selection uses an ordered two-clause scan.

**Figures:** no statutory figure, date or money appears, so nothing is imported and no
`constant_value/2` is declared.

## Verdict STATUS atoms

These replace the placeholders `required`, `permitted` and `not_applicable`.

### Final RESULT atoms

There are ten. Each pair is listed as positive / negative, and for #2 eligibility
positive maps to eligible and negative to ineligible.

| Query | Positive (eligible) | Negative (ineligible) |
|---|---|---|
| `mandated_representation` | `may_act_on_mandate` | `may_not_act_on_mandate` |
| `representation_without_mandate` | `may_act_without_mandate` | `may_not_act_without_mandate` |
| `court_contact_duty` | `contact_duty_applies` | `contact_duty_does_not_apply` |
| `court_suspension_option` | `may_suspend_proceedings` | `suspension_not_available` |
| `court_declining_jurisdiction_option` | `may_decline_jurisdiction` | `declining_jurisdiction_not_available` |

### Status compounds

A non-final STATUS is exactly one of these. Each maps to #2 indeterminate.

- **`indeterminate([KEY])`:** one bare key, never an outside fact. The bare atom `indeterminate` is never written.
- **`needs_legal_review(cross_reference_unresolved(cite(CITATION), cite(TARGET)), [resolution(cite(TARGET), not_attempted), inputs_relied_on([KEY-absent])])`:** an absent outside fact.
- **`needs_legal_review(open_textured(KEY, cite(CITATION)), [inputs_relied_on(PAIRS)])`:** an unsure judgement.
- **`input_problems(PROBLEMS)`:** comes before all the others.
  - Problem terms: `duplicate_key/1`, `wrong_type/1`, `unknown_key/1`.
  - `wrong_type` also covers `wrong_type(profile)` and `wrong_type(action)`.

### Other bare atoms

- **In root_exports:** `unsure`, `absent`, `not_attempted`.
- **NOT in root_exports:** `profile` and `action`. They appear only inside `wrong_type/1`.

**root_exports** (35 atoms): the eighteen keys, the ten RESULT atoms, the four ACTION
atoms, plus `unsure`, `absent` and `not_attempted`.

## Profile keys

There are eighteen keys, in this fixed order. This order is used for root_exports,
input_contract, problem order and first-missing selection.

No numeric or date keys exist.

| # | key | type | read by |
|---|---|---|---|
| 1 | body_is_not_for_profit | crisp boolean | mandated, without_mandate |
| 2 | body_properly_constituted_under_member_state_law | judgement (true/false/unsure) | mandated, without_mandate |
| 3 | body_statutory_objectives_in_public_interest | judgement | mandated, without_mandate |
| 4 | body_active_in_protection_of_data_subjects_rights_and_freedoms | judgement | mandated, without_mandate |
| 5 | data_subject_mandated_the_body | crisp boolean | mandated |
| 6 | member_state_law_provides_for_mandated_compensation_claims | outside fact | mandated (ACTION compensation only) |
| 7 | member_state_law_provides_for_the_action_without_mandate | outside fact | without_mandate (ACTION not compensation) |
| 8 | body_considers_data_subject_rights_infringed_by_processing | crisp boolean | without_mandate |
| 9 | court_is_competent_court | crisp boolean | contact, suspension |
| 10 | court_has_information_on_proceedings_pending_in_another_member_state | crisp boolean | contact |
| 11 | other_proceedings_pending_in_court_of_another_member_state | crisp boolean | suspension, declining |
| 12 | other_proceedings_concern_same_controller_or_processor | crisp boolean | contact, suspension, declining |
| 13 | other_proceedings_concern_same_subject_matter | judgement | contact, suspension, declining |
| 14 | court_is_court_first_seized | crisp boolean | suspension, declining |
| 15 | other_proceedings_pending_at_first_instance | crisp boolean | declining |
| 16 | party_applied_for_court_to_decline_jurisdiction | crisp boolean | declining |
| 17 | court_first_seized_has_jurisdiction_over_the_actions | outside fact | declining |
| 18 | law_of_court_first_seized_permits_consolidation | outside fact | declining |

**Value types**

- **Outside fact:** `attested(true|false, attestation(BY, AT, REASON, EVIDENCE))`. Each of the four arguments must be ground, and nothing else of them is inspected.
- **Boolean:** the atoms `true` and `false`, never a Python boolean.

**ACTION type** (second input of the two Art 80 queries only):

- `lodge_complaint_under_article_77`
- `exercise_rights_under_article_78`
- `exercise_right_under_article_79`
- `receive_compensation_under_article_82`

## Citation-key atoms

These follow the canonical lexicon scheme of `_lexicon/citations.yaml`. They are used
verbatim as `cite(KEY)`, and no shortened atom is ever invented.

| citation key | unit |
|---|---|
| `eu_reg_2016_679_art_80_1` | `02016R0679-20160504#parag_080.001` |
| `eu_reg_2016_679_art_80_2` | `02016R0679-20160504#parag_080.002` |
| `eu_reg_2016_679_art_81_1` | `02016R0679-20160504#parag_081.001` |
| `eu_reg_2016_679_art_81_2` | `02016R0679-20160504#parag_081.002` |
| `eu_reg_2016_679_art_81_3` | `02016R0679-20160504#parag_081.003` |

These are lexicon-fixed and exempt from C6 as vocabulary keys.

**Referral TARGET atoms** (one per outside fact):

| outside fact | CITATION | TARGET |
|---|---|---|
| member_state_law_provides_for_mandated_compensation_claims | eu_reg_2016_679_art_80_1 | member_state_law_on_mandated_compensation_claims_statement |
| member_state_law_provides_for_the_action_without_mandate | eu_reg_2016_679_art_80_2 | member_state_law_on_action_without_mandate_statement |
| court_first_seized_has_jurisdiction_over_the_actions | eu_reg_2016_679_art_81_3 | court_first_seized_jurisdiction_statement |
| law_of_court_first_seized_permits_consolidation | eu_reg_2016_679_art_81_3 | consolidation_under_law_of_court_first_seized_statement |

## Public predicates

### Called contract

- `mandated_representation(Profile, Action, Result, Basis, Citations)`: Art 80(1). Whether the body may act on the data subject's mandate for Action.
  - Basis: `[outside_fact(member_state_law_provides_for_mandated_compensation_claims, Attested)]` when Action is compensation and the key is present; else `[]`.
  - Citations: `[cite(eu_reg_2016_679_art_80_1)]` on a final answer.
- `representation_without_mandate(Profile, Action, Result, Basis, Citations)`: Art 80(2). Whether the body may act without a mandate.
  - Basis: `[outside_fact(member_state_law_provides_for_the_action_without_mandate, Attested)]` when present and Action is not compensation; else `[]`.
  - Citations: `[cite(eu_reg_2016_679_art_80_2)]` on a final answer.
- `court_contact_duty(Profile, Result, Citations)`: Art 81(1). Whether the court must contact the court of the other Member State.
  - Citations: `[cite(eu_reg_2016_679_art_81_1)]` on a final answer.
- `court_suspension_option(Profile, Result, Citations)`: Art 81(2). Whether the court may suspend.
  - Citations: `[cite(eu_reg_2016_679_art_81_2)]` on a final answer.
- `court_declining_jurisdiction_option(Profile, Result, Basis, Citations)`: Art 81(3). Whether the court may decline jurisdiction.
  - Basis: `outside_fact/2` for each present key of 17 and 18, in that order.
  - Citations: `[cite(eu_reg_2016_679_art_81_3)]` on a final answer.
- `gdpr_representation_and_suspension_input_problems(Profile, Problems)`: the typed input check.
  - Order: duplicate_key / wrong_type per contract key in key order, then unknown_key in first-occurrence order.
  - `[wrong_type(profile)]` alone for a non-attribute-list.
  - Never fails, never raises, one solution. Covers Arts 80-81 input contract.

### Scaffold facade

- `decide_gdpr_representation_and_suspension(Question, Verdict)`: Verdict = `gdpr_representation_and_suspension_verdict(Status, Citations)`.
  - Dispatches `question(Query, Profile, Action)` to the named query, one clause per Query atom.
  - Status and Citations are the query's Result and Citations.
  - An unknown Query atom gives `input_problems([wrong_type(question)])`.
  - Cites the query's article.
- `gdpr_representation_and_suspension_status(Question, Status)`: Status only. Same citation.
- `gdpr_representation_and_suspension_checklist(Question, Checklist)`: query type #2/#7. A list of `item(RequirementId, Status, cite(Citation))`, one per requirement the query reads for Action.
  - Status is one of `met`, `unmet(value_false)`, `unmet(attested_false)`, `unknown([Key])` (absent) or `unknown([Key])` with the referral in the verdict (unsure).
  - Built with `formalize_lib:eval_requirements/4` over the slice's `requirement/4` (RequirementId first).
  - Every item, met included, carries the query's citation.
  - Representation without a mandate, for the compensation action, yields the single item `item(article_80_2_names_no_compensation_action, unmet(not_named_in_article_80_2), cite(eu_reg_2016_679_art_80_2))`.
  - The checklist justifies the verdict but never decides it. The verdict always comes from the ladder.
- `gdpr_representation_and_suspension_what_if(Question, Key, Value, Status)`: Status of Question with attribute(Key, Value) put in place of any existing entry for Key.
  - Uses `formalize_lib:profile_set/3`, so it never adds a duplicate, then `gdpr_representation_and_suspension_status/2`.
  - Citation: that of the query.
- `gdpr_representation_and_suspension_fixture(Name, Question, ExpectedStatus)`: named golden cases (see Fixtures).

### Result constructors

These are exported and never called as queries:

- statuses: `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `cross_reference_unresolved/2`, `resolution/2`, `inputs_relied_on/1`;
- outside facts: `outside_fact/2`, `attested/2`, `attestation/4`, `url/2`, `document/2`;
- input problems: `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

## Planned reuse (manifest `uses:`)

### formalize_lib

Used:

- Profile access: `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3`.
- Guards: `memberd/2`, `not_member/2`.
- Checklist: `eval_requirements/4`, `item/3`, `unmet/1`, `unknown/1`, `attribute/2`.

Not used, by design:

- `check_tri/4` and `check_tri_neg/4`: the ladder, not a Kleene combination, decides precedence.
- `assess/6`: the verdict comes from the ladder, not from labels.

### validate_props

Used by the property tests:

- `run_props/1`
- `prop_totality/3`
- `prop_determinism/3`
- `prop_citation_complete/3`
- `prop_missing_key_coverage/3`

### Not used

These modules have no date, money, plan, deadline or country logic to serve:

- `kit/query_combinators`: `what_if/4` uses `profile_set/3` so the attribute list stays an attribute list.
- `kit/compliance_lib`
- `deadline_lib`
- `rolling_window`
- `date_time`
- `currency_vocab`
- `vat_category`
- `country`

### Family backbone

local (see NOTES Reuse notes).

## kernel.clausal (shared floor)

This file holds only what the slice, queries, facade and fixtures all need.

- `contract_key(Key, Type)`: eighteen facts in key order, with Type one of `crisp`, `judgement` or `outside_fact`.
- `contract_keys(Keys)`: the ordered list.
- `action_atom(Action)`: four facts.
- `key_state(Profile, Key, State)`: State is one of the following, with one solution, used only after the input check passes (no duplicates):
  - `absent`, via `profile_lacks/2`;
  - `value(V)` for crisp and judgement keys;
  - `attested_value(V, Attested)` for outside facts.
- `first_absent(Profile, Keys, Key)`: an ordered scan with two exclusive clauses (head absent / head present then recurse). It is never called on outside-fact keys.
- `absent_referral(OutsideKey, Result)`: builds THE ABSENT REFERRAL from the `outside_fact_row/3` fact, `outside_fact_row(Key, Citation, Target)`, which is kernel-held because the input check and the slice share it.
- `well_typed(Type, Value)`: exclusive clauses.
  - Crisp: true / false.
  - Judgement: true / false / unsure.
  - Outside fact: `attested(V, attestation(By, At, Reason, Evidence))` with V true or false and each argument ground.
  - Every test is guarded by `nonvar/1` first so nothing is ever bound.
- `gdpr_representation_and_suspension_input_problems/2`: lives here because every query calls it first.
  - Shape test without binding: `is_list` over a proper, non-partial list; every element `nonvar` and `attribute/2`.
  - Variable keys are compared with `==`.

## Slice: gdpr_representation_and_suspension.clausal

This file is self-contained for Arts 80-81.

### Value facts

- No numeric threshold, period or table exists. The statutory value facts it owns are vocabulary facts:
  - `query_citation(Query, Citation)`: five rows.
  - `query_reads(Query, Action, Keys)`: the key list per query, and per Action for the Art 80 queries (see WHICH QUERY READS WHICH KEY).
  - `judgement_referral(Query, JudgementKey, Citation)`: nine rows.
    - The three body judgements: x `mandated_representation` / `eu_reg_2016_679_art_80_1`, and x `representation_without_mandate` / `eu_reg_2016_679_art_80_2`.
    - `other_proceedings_concern_same_subject_matter`: x `court_contact_duty` / `art_81_1`, `court_suspension_option` / `art_81_2`, and `court_declining_jurisdiction_option` / `art_81_3`.
  - With the four `outside_fact_row/3` rows in kernel, these make the thirteen referral rows.
- **Requirement ids** (checklist, `requirement(RequirementId, Profile, Status, Citation)`): one per key read, named `requirement_` plus the key.

### mandated_representation

The ladder runs in this order. Each clause is guarded by the negation of the earlier
steps.

| Step | Condition | Result | Citations | Basis |
|---|---|---|---|---|
| 0 | Problems of the profile, plus `wrong_type(action)` | `input_problems` | `[]` | `[]` |
| 1 | `false` among the values of keys 1-5, or (Action compensation and key 6 attested false) | `may_not_act_on_mandate` | `[cite(art_80_1)]` | compensation basis rule |
| 2 | Action compensation and key 6 absent | referral on key 6 | `[]` | `[]` |
| 3 | First absent of keys 1-5 | `indeterminate([Key])` | `[]` | `[]` |
| 4 | First unsure of keys 2-4 | `open_textured(Key, cite(eu_reg_2016_679_art_80_1))` | `[]` | `[]` |
| 5 | Otherwise | `may_act_on_mandate` | `[cite(art_80_1)]` | compensation basis rule |

- **Step 4 PAIRS:** `[key2-V2, key3-V3, key4-V4]`.
- **Compensation basis rule:** the basis holds key 6 when Action is compensation and key 6 is present.

### representation_without_mandate

| Step | Condition | Result | Citations | Basis |
|---|---|---|---|---|
| 0 | Problems | `input_problems` | `[]` | `[]` |
| 1 | Action compensation | `may_not_act_without_mandate` | `[cite(art_80_2)]` | `[]` |
| 2 | `false` among keys 1-4 and 8, or key 7 attested false | `may_not_act_without_mandate` | `[cite(art_80_2)]` | key 7 if present |
| 3 | First absent of keys 1, 2, 3, 4, 8 | `indeterminate([Key])` | `[]` | `[]` |
| 4 | Key 7 absent | referral on key 7 | `[]` | `[]` |
| 5 | First unsure of keys 2-4 | `open_textured(Key, cite(eu_reg_2016_679_art_80_2))` | `[]` | `[]` |
| 6 | Otherwise | `may_act_without_mandate` | `[cite(art_80_2)]` | key 7 |

Step 5 PAIRS are the same three keys as for mandated_representation.

### court_contact_duty

Keys 9, 10, 12, 13.

| Step | Condition | Result | Citations |
|---|---|---|---|
| 0 | Problems | `input_problems` | `[]` |
| 1 | Any false | `contact_duty_does_not_apply` | `[cite(art_81_1)]` |
| 2 | First absent | `indeterminate([Key])` | `[]` |
| 3 | Key 13 unsure | `open_textured(other_proceedings_concern_same_subject_matter, cite(eu_reg_2016_679_art_81_1))` | `[]` |
| 4 | Otherwise | `contact_duty_applies` | `[cite(art_81_1)]` |

Step 3 PAIRS: `[other_proceedings_concern_same_subject_matter-unsure]`.

### court_suspension_option

Keys 9, 11, 12, 13, 14.

| Step | Condition | Result | Citations |
|---|---|---|---|
| 0 | Problems | `input_problems` | `[]` |
| 1 | Any of 9, 11, 12, 13 false, or 14 true | `suspension_not_available` | `[cite(art_81_2)]` |
| 2 | First absent | `indeterminate([Key])` | `[]` |
| 3 | Key 13 unsure | `open_textured(..., cite(eu_reg_2016_679_art_81_2))` | `[]` |
| 4 | Otherwise | `may_suspend_proceedings` | `[cite(art_81_2)]` |

### court_declining_jurisdiction_option

Keys 11-18. Key 9 is NOT read.

| Step | Condition | Result | Citations | Basis |
|---|---|---|---|---|
| 0 | Problems | `input_problems` | `[]` | `[]` |
| 1 | Any of 11, 12, 13, 15, 16 false, 14 true, or 17/18 attested false | `declining_jurisdiction_not_available` | `[cite(art_81_3)]` | present of 17, 18 in order |
| 2 | First absent of 11, 12, 13, 14, 15, 16 | `indeterminate([Key])` | `[]` | `[]` |
| 3 | First absent of 17, 18 | referral on that key | `[]` | `[]` |
| 4 | Key 13 unsure | `open_textured(..., cite(eu_reg_2016_679_art_81_3))` | `[]` | `[]` |
| 5 | Otherwise | `may_decline_jurisdiction` | `[cite(art_81_3)]` | both |

### Shared predicates

The slice shares nothing beyond kernel: `key_state/3`, `first_absent/3`,
`absent_referral/2` and `outside_fact_row/3`.

### Style

- Ground results are folded into clause heads (C17), one clause per route.
- Use full-word CamelCase variables (`Profile`, `Action`, `Attested`, `MissingKey`).
- Write one goal per line.

## queries.clausal

This file re-exports the five called-contract queries and the input check from the
slice and kernel. It adds no logic.

## Fixtures (fixtures.clausal)

`gdpr_representation_and_suspension_fixture/3`. At least one fixture per ladder step per
query, including:

- **Mandate and compensation:**
  - a full mandate for the Art 77 complaint (may_act_on_mandate);
  - compensation attested true (basis copied);
  - a mandate with key 6 attested false for a complaint (ignored: may_act_on_mandate).
- **Without a mandate:**
  - compensation (may_not_act_without_mandate, basis []);
  - key 7 absent with key 8 absent (indeterminate([body_considers_data_subject_rights_infringed_by_processing])).
- **Courts:**
  - contact on information without pendency (contact_duty_applies);
  - the court first seized (suspension_not_available);
  - declining with key 9 false (ignored).
- **Input problems:**
  - a duplicate key;
  - a bare true on an outside fact;
  - attested on a judgement;
  - an unbound value;
  - a variable key;
  - a partial list;
  - a bad ACTION after the profile problems.

## Tests (seven modes)

1. **unit:** per ladder step.
3. **input check:** each problem form and its ordering.
4. **counting:** `findall` length 1 for every query over every fixture.
5. **irrelevance:** a key a query does not read, varied, leaves the answer unchanged.
6. **properties:** `validate_props` totality, determinism, citation completeness and missing-key coverage over the generated completions.
7. **fixtures/golden** and what_if round-trips.

Every `fail` test is paired with a positive test over the same case.
