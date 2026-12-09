# SIGNATURE — cn/pipl_state_organs

## Public query surface

The package exposes four queries and an input check. These are the contract names, re-exported unchanged by `queries.clausal` and the facade:

- `state_organ_rules_apply/3`
- `statutory_bounds/3`
- `notice_duty/3`
- `storage_and_provision_abroad/3`
- `pipl_state_organs_input_problems/2`

On top of these sit the scaffold facade predicates:

- `decide_pipl_state_organs(Profile, pipl_state_organs_verdict(Status, Citations))`
- `pipl_state_organs_status/2`
- `pipl_state_organs_checklist/2`
- `pipl_state_organs_eligibility/2`
- `pipl_state_organs_what_if/4`
- the fixtures

**Determinism.** Every public predicate is TOTAL and DETERMINISTIC: exactly one solution for every term. The ladders are written as head-folded clauses (C17) whose guards are mutually exclusive and exhaustive. They use no `!`, no `->` and no `*->`.

**Statutory figures.** The order has none. There are no thresholds and no periods. Article 74's date is not computed, because the caller's key `pinned_text_in_force_on_reference_day` carries it. Nothing is imported or declared with `constant_value`.

## Verdict STATUS atoms (replacing `required / permitted / not_applicable`)

**Final RESULT atoms, per query:**

- **state_organ_rules_apply:** `pinned_text_not_applicable`, `applies_to_state_organ`, `applies_to_authorised_organisation`, `section_not_applicable`
- **statutory_bounds:** `pinned_text_not_applicable`, `within_article_34`, `outside_article_34`, `section_not_applicable`
- **notice_duty:** `pinned_text_not_applicable`, `notice_owed`, `notice_not_owed`, `section_not_applicable`
- **storage_and_provision_abroad:** `pinned_text_not_applicable`, `store_within_china`, `provision_abroad_not_permitted`, `security_assessment_required`, `provision_abroad_after_security_assessment`, `section_not_applicable`

**Status compounds (non-final; CITATIONS always `[]`):**

- `input_problems(Problems)`
- `indeterminate([Key])` — exactly one key. The bare atom `indeterminate` is never written.
- `needs_legal_review(open_textured(Key, cite(ArticleKey)), [inputs_relied_on(Pairs)])`

**Facade STATUS.** `pipl_state_organs_status/2` returns the RESULT of `state_organ_rules_apply/3`, the coverage determination.

**Eligibility labels (#2).** These go to `labels/3` in `decide_labeled/3`:

- positive: `section_reaches_body`
- undetermined: `reach_undetermined`
- negative: `section_does_not_reach_body`

Mapping from the coverage RESULT to the label:

| Coverage RESULT | Label |
|---|---|
| `applies_to_state_organ`, `applies_to_authorised_organisation` | `section_reaches_body` |
| `pinned_text_not_applicable`, `section_not_applicable` | `section_does_not_reach_body` |
| `indeterminate/1`, `input_problems/1` | `reach_undetermined` |

## Profile keys

The profile is `[attribute(Key, Value), ...]`. All values are bare atoms. No key is numeric and no key holds a date. The order below is the order of `input_contract` and of `root_exports`:

| Order | Key | Type | Values |
|---|---|---|---|
| 1 | `pinned_text_in_force_on_reference_day` | crisp | `true` / `false` |
| 2 | `handler_category` | enumeration | `state_organ` / `authorised_public_affairs_organisation` / `other_handler` |
| 3 | `processing_for_statutory_duties` | crisp | `true` / `false` |
| 4 | `within_statutory_authority_and_procedure` | crisp | `true` / `false` |
| 5 | `within_necessary_scope_and_limit` | judgement | `true` / `false` / `unsure` |
| 6 | `article_18_1_case` | crisp | `true` / `false` |
| 7 | `notice_would_hinder_statutory_duties` | judgement | `true` / `false` / `unsure` |
| 8 | `provision_abroad_intended` | crisp | `true` / `false` |
| 9 | `provision_abroad_truly_necessary` | judgement | `true` / `false` / `unsure` |
| 10 | `security_assessment_conducted` | crisp | `true` / `false` |

## Citation-key atoms (canonical lexicon scheme, `_lexicon/citations.yaml`)

**Load-bearing (used in answers):**

| Key | Instrument and unit |
|---|---|
| `cn_pipl_art_33_p1` | PIPL 2021 Art 33 (unit `cn-pipl-2021#art_33_p1`) |
| `cn_pipl_art_34_p1` | PIPL 2021 Art 34 (unit `cn-pipl-2021#art_34_p1`) |
| `cn_pipl_art_35_p1` | PIPL 2021 Art 35 (unit `cn-pipl-2021#art_35_p1`) |
| `cn_pipl_art_36_p1` | PIPL 2021 Art 36 (unit `cn-pipl-2021#art_36_p1`) |
| `cn_pipl_art_37_p1` | PIPL 2021 Art 37 (unit `cn-pipl-2021#art_37_p1`) |

**Pinned and quoted in `citations.clausal` only, never in an answer or a checklist item:** the units of Art 3 (p1, p2, p2_i1–i3), Art 73 (p1, p1_i1–i4) and Art 74 (p1). They are spelled exactly as the lexicon spells them. No shortened citation atom is ever invented.

## Public predicates

**The four queries:**

- `state_organ_rules_apply(Profile, Result, Citations)`: whether the Section reaches the body. Steps 0–8 of THE LIMBS. Cites `cn_pipl_art_33_p1` / `cn_pipl_art_37_p1`.
- `statutory_bounds(Profile, Result, Citations)`: authority, procedure and necessity. Steps 0–12. Cites `cn_pipl_art_33_p1`, `cn_pipl_art_34_p1`, `cn_pipl_art_37_p1`.
- `notice_duty(Profile, Result, Citations)`: the duty to inform and its exceptions. Steps 0–12. Cites `cn_pipl_art_33_p1`, `cn_pipl_art_35_p1`, `cn_pipl_art_37_p1`.
- `storage_and_provision_abroad(Profile, Result, Citations)`: territorial storage and provision abroad. Steps 0–14. Cites `cn_pipl_art_33_p1`, `cn_pipl_art_36_p1`, `cn_pipl_art_37_p1`.

**The input check:**

- `pipl_state_organs_input_problems(Profile, Problems)`: the typed input check. It gives `[]` when the profile is well formed. Otherwise it gives:
  - `duplicate_key(Key)`, else `wrong_type(Key)`, in contract order;
  - then `unknown_key(Key)` in first-occurrence order;
  - or `[wrong_type(profile)]` alone.
  It never fails and never raises. It implements the contract's INPUT CHECK.

**The facade:**

- `decide_pipl_state_organs(Profile, Verdict)`: `Verdict = pipl_state_organs_verdict(Status, Citations)`, the `state_organ_rules_apply/3` answer wrapped. Cites per that query.
- `pipl_state_organs_status(Profile, Status)`: projects Status from `decide_pipl_state_organs/2`. Cites PIPL Arts 33, 37.
- `pipl_state_organs_checklist(Profile, Checklist)`: the cited coverage checklist, a list of `item(RequirementId, Status, cite(Key))` (#7). Each item cites `cn_pipl_art_33_p1` or `cn_pipl_art_37_p1`.
- `pipl_state_organs_eligibility(Profile, Decision)`: one of the three labels (#2). It is computed with `decide_labeled/3` over the checklist, and equals the mapping of the coverage RESULT above. Cites PIPL Arts 33, 37.
- `pipl_state_organs_what_if(Profile, Key, Value, Verdict)`: the verdict with Key set to Value. It is a thin wrapper over kit `what_if/5`, passing the closure `decide_pipl_state_organs`, and its citations follow the verdict.

**The fixtures:**

- `pipl_state_organs_fixture(FixtureName, Profile)`: named profiles used by the fixture tests. No citation.
- `pipl_state_organs_fixture_expectation(FixtureName, QueryName, Result, Citations)`: the expected answer of each query for each fixture. Cites per the expected answer.

**Result constructors.** These are exported and are never called as queries:

- `indeterminate/1`
- `needs_legal_review/2`
- `open_textured/2`
- `input_problems/1`
- `unknown_key/1`
- `wrong_type/1`
- `duplicate_key/1`
- `inputs_relied_on/1`

## Planned reuse (manifest `uses:`)

**formalize_lib:**

- `profile_get/3`, the only reader of the profile;
- `profile_lacks/2` and `profile_has/2`, for presence guards;
- `eval_requirements/4`, to build the checklist from the injected `pipl_state_organs_coverage_requirement/4`;
- `decide_labeled/3` with `labels/3`, for the eligibility label;
- `item/3`, `unmet/1`, `unknown/1`, `attribute/2`;
- `memberd/2`, for the deterministic membership used in the input check.

`check_tri/4` is NOT used. No ladder step is a checklist item over a judgement, and the judgements are handled by the ladders' explicit `unsure` steps.

**kit.query_combinators:**

- `what_if/5`, for `pipl_state_organs_what_if/4`.

**validate_props, in the tests:**

- `run_props/1`;
- `prop_totality/3` and `prop_determinism/3`, over the generated profile space: every key absent or holding each of its values, plus malformed profiles;
- `prop_citation_complete/3`: every final non-`pinned_text_not_applicable` result has a non-empty, cited list from the vocabulary;
- `prop_missing_key_coverage/3`.

**Not used** (no hit for this domain): currency_vocab, vat_category, country, date_time, deadline_lib, rolling_window, compliance_lib.

**Local candidate for a kit module:** the typed attribute-list input check, noted in NOTES.md.

## Layer plan

`kernel -> citations -> parameters -> pipl_state_organs -> queries -> fixtures -> package facade`. File and module names are unchanged.

- **`kernel.clausal`** holds what more than one layer shares, and only that:
  - `pipl_state_organs_contract_key(Key, Type)` facts, in the ten-key order above. Type is one of `crisp_value`, `judgement_value` or `handler_category_value`.
  - `pipl_state_organs_value_has_type(Type, Value)`. It holds only when Value is bound and equal (`==`) to an allowed atom.
  - `pipl_state_organs_input_problems/2`. The facade, the queries and the slice all call it as step 0.
- **`citations.clausal`:** citation facts per key, with the unit id, the Chinese verbatim text and the English gloss marked non-authoritative. It also holds `pipl_state_organs_citation_vocabulary/1`.
- **`parameters.clausal`:** no statutory values. It holds only a comment stating why (no thresholds, periods or tables; Article 74 is carried by a caller key).
- **`queries.clausal`:** re-exports the four ladders and the input check, with no logic.
- **`fixtures.clausal`:** fixtures and expectations.
- **Facade:** decide, status, checklist, eligibility and what_if.

### Input check algorithm (`kernel.clausal`)

No cuts are used. Clauses are separated by `var/1`, `nonvar/1`, `\\+` and `==` guards.

1. **Shape.** The profile is an attribute list when it is `[]`, or `[Head|Tail]` where:
   - Head is nonvar and unifies with `attribute(_, _)` without binding;
   - Tail is again an attribute list.
   An unbound profile, a partial list, an unbound element, any other element, or a non-list gives exactly `[wrong_type(profile)]`.
2. **Duplicates and types.** For each contract key, in contract order, count the elements whose key is `==` to it:
   - a count of 2 or more gives `duplicate_key(Key)`, and no value is read;
   - a count of 1 with a value failing `pipl_state_organs_value_has_type/2` (an unbound value included) gives `wrong_type(Key)`;
   - a count of 0 or a well-typed value gives nothing.
3. **Unknown keys.** For each element whose key is not an atom, or is an atom outside the ten, give `unknown_key(Key)` with the key as given. Keys are kept in first-occurrence order and deduplicated by `==`.
4. **Result.** Problems = duplicate and wrong-type problems, then unknown-key problems. The check yields exactly one solution.

## Slice: `pipl_state_organs.clausal`

This slice is self-contained for the Section 33–37 determinations. It is authored from this section alone.

### Value facts it owns

There are no statutory figures. The slice owns these fixed tables:

**Answer citation lists** — `pipl_state_organs_answer_citations(QueryName, Result, Citations)`:

| QueryName | Result | Citations |
|---|---|---|
| `state_organ_rules_apply` | `applies_to_state_organ` | `[cite(cn_pipl_art_33_p1)]` |
| `state_organ_rules_apply` | `section_not_applicable` | `[cite(cn_pipl_art_33_p1), cite(cn_pipl_art_37_p1)]` |
| `state_organ_rules_apply` | `applies_to_authorised_organisation` | `[cite(cn_pipl_art_37_p1)]` |
| `statutory_bounds` | every final result except `pinned_text_not_applicable` | `[cite(cn_pipl_art_33_p1), cite(cn_pipl_art_34_p1), cite(cn_pipl_art_37_p1)]` |
| `notice_duty` | every final result except `pinned_text_not_applicable` | `[cite(cn_pipl_art_33_p1), cite(cn_pipl_art_35_p1), cite(cn_pipl_art_37_p1)]` |
| `storage_and_provision_abroad` | every final result except `pinned_text_not_applicable` | `[cite(cn_pipl_art_33_p1), cite(cn_pipl_art_36_p1), cite(cn_pipl_art_37_p1)]` |

**PAIRS lists** — `pipl_state_organs_pairs_key(QueryName, JudgementKey)`:

| QueryName | JudgementKey |
|---|---|
| `statutory_bounds` | `within_necessary_scope_and_limit` |
| `notice_duty` | `notice_would_hinder_statutory_duties` |
| `storage_and_provision_abroad` | `provision_abroad_truly_necessary` |

`state_organ_rules_apply` has no PAIRS key and never refers.

`Pairs` is the list of `Key-Value` terms for the present judgement keys of that list, in root order. At a referral this is always `[Key-unsure]`.

**Referral citation** (the `cite` inside `open_textured/2`):

| JudgementKey | Citation |
|---|---|
| `within_necessary_scope_and_limit` | `cite(cn_pipl_art_34_p1)` |
| `notice_would_hinder_statutory_duties` | `cite(cn_pipl_art_35_p1)` |
| `provision_abroad_truly_necessary` | `cite(cn_pipl_art_36_p1)` |

### Rules (ladders)

**General rules for every ladder:**

- Each step is one head-folded clause.
- Step 0 for every query: `pipl_state_organs_input_problems(Profile, [First|Rest])` gives `input_problems([First|Rest])` with CITATIONS `[]`.
- Every later step first requires Problems `= []`.
- Abbreviations in the guards: P = `pinned_text_in_force_on_reference_day`, H = `handler_category`, S = `processing_for_statutory_duties`. 'absent' means `profile_lacks`.
- Non-final results get CITATIONS `[]`. So does `pinned_text_not_applicable`.
- The guards listed are exactly mutually exclusive and exhaustive.

**state_organ_rules_apply** (Arts 33, 37):

1. P absent: `indeterminate([P])`.
2. P false: `pinned_text_not_applicable`.
3. P true, H absent: `indeterminate([handler_category])`.
4. P true, H = `state_organ`: `applies_to_state_organ`.
5. P true, H = `other_handler`: `section_not_applicable`.
6. P true, H = `authorised_public_affairs_organisation`, S false: `section_not_applicable`.
7. P true, H authorised, S absent: `indeterminate([processing_for_statutory_duties])`.
8. P true, H authorised, S true: `applies_to_authorised_organisation`.

**statutory_bounds** (Art 34 with Arts 33, 37). Steps 3 onwards also require P true.

1. P absent: `indeterminate([P])`.
2. P false: `pinned_text_not_applicable`.
3. H = `other_handler`: `section_not_applicable`.
4. H not `other_handler` (state, authorised or absent) and S false: `section_not_applicable`.
5. H absent and S not false: `indeterminate([handler_category])`.
6. H in {state, authorised} and S absent: `indeterminate([processing_for_statutory_duties])`.

From here on, H is in {state, authorised} and S is true. Let A = `within_statutory_authority_and_procedure` and N = `within_necessary_scope_and_limit`.

7. A false: `outside_article_34`.
8. A not false and N false: `outside_article_34`.
9. A absent and N not false: `indeterminate([within_statutory_authority_and_procedure])`.
10. A true and N absent: `indeterminate([within_necessary_scope_and_limit])`.
11. A true and N unsure: `needs_legal_review(open_textured(within_necessary_scope_and_limit, cite(cn_pipl_art_34_p1)), [inputs_relied_on([within_necessary_scope_and_limit-unsure])])`.
12. A true and N true: `within_article_34`.

**notice_duty** (Art 35 with Arts 33, 37). Steps 1–6 are as in statutory_bounds, with the `notice_duty` citations. Then, with H in {state, authorised} and S true, let E = `article_18_1_case` and W = `notice_would_hinder_statutory_duties`:

7. E true: `notice_not_owed`.
8. E not true and W true: `notice_not_owed`.
9. E absent and W not true: `indeterminate([article_18_1_case])`.
10. E false and W absent: `indeterminate([notice_would_hinder_statutory_duties])`.
11. E false and W unsure: `needs_legal_review(open_textured(notice_would_hinder_statutory_duties, cite(cn_pipl_art_35_p1)), [inputs_relied_on([notice_would_hinder_statutory_duties-unsure])])`.
12. E false and W false: `notice_owed`.

**storage_and_provision_abroad** (Art 36 with Arts 33, 37):

1. P absent: `indeterminate([P])`.
2. P false: `pinned_text_not_applicable`.

Steps 3 onwards also require P true.

3. H = `other_handler`: `section_not_applicable`.
4. H = authorised and S false: `section_not_applicable`.
5. H absent: `indeterminate([handler_category])`.
6. H = authorised and S absent: `indeterminate([processing_for_statutory_duties])`.

From here on, the body is REACHED: H = `state_organ` (S any or absent), or H = authorised and S true. Let I = `provision_abroad_intended`, T = `provision_abroad_truly_necessary` and C = `security_assessment_conducted`.

7. I false: `store_within_china`.
8. I absent: `indeterminate([provision_abroad_intended])`.

From here on, I is true.

9. T false: `provision_abroad_not_permitted` (the drafter's default, Q8).
10. T absent: `indeterminate([provision_abroad_truly_necessary])`.
11. T in {true, unsure} and C absent: `indeterminate([security_assessment_conducted])`.
12. T unsure and C present: `needs_legal_review(open_textured(provision_abroad_truly_necessary, cite(cn_pipl_art_36_p1)), [inputs_relied_on([provision_abroad_truly_necessary-unsure])])`.
13. T true and C true: `provision_abroad_after_security_assessment`.
14. T true and C false: `security_assessment_required`.

### Coverage checklist (justification, #7)

The checklist uses requirement ids in this order:

1. `profile_well_formed`
2. `pinned_text_in_force`
3. `body_category_within_section`
4. `processing_purpose_within_section`

The slice defines `pipl_state_organs_coverage_requirement(RequirementId, Profile, Status, Citation)`, with RequirementId FIRST, which is the `eval_requirements/4` closure contract. Each requirement has mutually exclusive met / unmet / unknown clauses. `pipl_state_organs_checklist/2` has two clauses:

- Problems = `[First|Rest]`: `[item(profile_well_formed, unknown([First|Rest]), cite(cn_pipl_art_33_p1))]` only.
- Problems = `[]`: `item(profile_well_formed, met, cite(cn_pipl_art_33_p1))` followed by `eval_requirements/4` over the other three ids.

**Statuses of the three items** (when the profile is well formed):

| Item | Citation | Status rules |
|---|---|---|
| `pinned_text_in_force` | `cite(cn_pipl_art_33_p1)` | P true: met. P false: `unmet(pinned_text_not_applicable)`. P absent: `unknown([pinned_text_in_force_on_reference_day])`. |
| `body_category_within_section` | `cite(cn_pipl_art_33_p1)` | P absent: `unknown([pinned_text_in_force_on_reference_day])`. Otherwise H absent: `unknown([handler_category])`. H `state_organ` or authorised: met. H `other_handler`: `unmet(section_not_applicable)`. |
| `processing_purpose_within_section` | `cite(cn_pipl_art_37_p1)` | P absent: `unknown([pinned_text_in_force_on_reference_day])`. Otherwise H absent: `unknown([handler_category])`. H `state_organ` or `other_handler`: met (Art 37's purpose words do not bear on them; the category item carries the result). H authorised with S true: met. H authorised with S false: `unmet(section_not_applicable)`. H authorised with S absent: `unknown([processing_for_statutory_duties])`. |

**Agreement.** `decide_labeled/3` uses `labels(section_reaches_body, reach_undetermined, section_does_not_reach_body)`. Over the whole profile space it equals the mapping of the coverage RESULT, and a property test asserts this.

### Verdict atoms

The slice uses the four RESULT sets listed above, the three status compounds, and the three eligibility labels.

### Shared with another slice

There is only one slice, so the slice puts nothing new in the kernel. It CONSUMES from the kernel:

- `pipl_state_organs_input_problems/2`
- `pipl_state_organs_contract_key/2`
- `pipl_state_organs_value_has_type/2`

### Tests for this slice

The tests cover the seven v2 test modes.

- **Per-step tests.** There is at least one positive test for every numbered step of every ladder. Every negative test is paired with a positive one over the same case.
- **Counting.** `findall` plus `length(..., 1)` is checked on every fixture and every generated profile.
- **Empty profile.** It gives `indeterminate([pinned_text_in_force_on_reference_day])` in all four queries.
- **Irrelevant keys.** A key a query does not read leaves its answer unchanged.
- **Fixed citations.** Settled answers keep the same CITATIONS when an irrelevant key is added.
- **Input check.** Its own cases are:
  - a duplicate key with equal values and with different values;
  - an unbound value;
  - a non-atom key, including an unbound key;
  - an unbound profile;
  - a partial list;
  - an unbound element;
  - a non-attribute element;
  - an unknown key repeated (reported once);
  - the order of the problem terms.
- **Properties.** `validate_props` checks totality, determinism, citation completeness, and checklist/eligibility agreement.
