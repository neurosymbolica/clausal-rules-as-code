# SIGNATURE — uk/uk_pecr_breach_notification

Shape family: deontic.

Layout:

`kernel -> citations -> parameters -> uk_pecr_breach_notification -> queries -> fixtures -> package facade`

- File names, module names and the package layout are unchanged.
- There is one determination slice: `uk_pecr_breach_notification.clausal`.
- There are seven test modes and a v2 manifest.

## 1. Status / result atoms (replacing the scaffold `required, permitted, not_applicable`)

**Status query RESULT** (`personal_data_breach_notification_status/3`):
- `authority_and_individual_notification_due`
- `authority_notification_due`
- `not_applicable`

**Verdict VERDICT** (`breach_notification_verdict/4`):
- `eligible`
- `ineligible`
- `notification_requirement_not_met(REQUIREMENT)`, where REQUIREMENT is one of:
  - `without_undue_delay`
  - `reasons_for_delay`
  - `within_72_hours_where_feasible`

**Content check RESULT** (both content queries):
- `all_requirements_met`
- `requirements_not_met(ITEMS)`, where:
  - Commission items: `nature_of_breach`, `consequences_of_breach`, `measures_taken_or_proposed`
  - Subscriber/user items: `without_undue_delay`, `nature_of_breach`, `contact_point`, `mitigation_measures_recommendations`

**Statuses that are not final** (every query; CITATIONS are always `[]` with these):
- `indeterminate([KEY])` — a one-key list. The bare atom is never written.
- `needs_legal_review(open_textured(KEY, cite(CITATION_KEY)), [inputs_relied_on(PAIRS) | OptionalProvenance])`, where OptionalProvenance is `[]` or `[provenance(CLAUSE, CITATIONS)]`.
- `input_problems(PROBLEMS)`, where each item is one of:
  - `duplicate_key(KEY)`
  - `wrong_type(KEY)`
  - `unknown_key(KEY)`
  - `contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])`

**Result constructors** (exported, never queries):
- `notification_requirement_not_met/1`
- `requirements_not_met/1`
- `indeterminate/1`
- `needs_legal_review/2`
- `open_textured/2`
- `inputs_relied_on/1`
- `provenance/2`
- `input_problems/1`
- `unknown_key/1`
- `wrong_type/1`
- `duplicate_key/1`
- `contradictory_inputs/1`

The atoms `true` and `false` are never listed in `verdict_vocabulary` or `root_exports`.

## 2. Profile keys

PROFILE is `[attribute(KEY, VALUE), ...]`. It is read only with `profile_get/3`, by presence first and then by value. Every key is optional.

The fifteen keys are listed below in the order of `root_exports`, of `input_contract`, and of every query's decision order. Judgement keys take `true | false | unsure`; boolean keys take `true | false`.

| # | Key | Type | Source |
|---|---|---|---|
| 1 | `breach_provider_of_public_electronic_communications_service` | judgement | reg 5A(1) + reg 5(1) |
| 2 | `personal_data_breach_occurred` | judgement | reg 5A(2) + reg 2(1) |
| 3 | `authority_required_individual_notification` | boolean | reg 5A(7) |
| 4 | `breach_likely_to_adversely_affect_subscriber_or_user` | judgement | reg 5A(3) |
| 5 | `protection_measures_demonstrated_to_authority` | boolean | reg 5A(6)(a)+(b) |
| 6 | `notification_made_without_undue_delay` | judgement | reg 5A(2) |
| 7 | `notification_accompanied_by_reasons_for_delay` | boolean | reg 5A(3A) |
| 8 | `delay_justified_by_reasons` | judgement | reg 5A(2) 'where feasible' + 5A(3A) |
| 9 | `notification_describes_nature_of_breach` | boolean | reg 5A(4)(a) |
| 10 | `notification_describes_consequences_of_breach` | boolean | reg 5A(4)(b) |
| 11 | `notification_describes_measures_taken_or_proposed` | boolean | reg 5A(4)(c) |
| 12 | `communication_made_without_undue_delay` | judgement | reg 5A(3) |
| 13 | `communication_describes_nature_of_breach` | boolean | reg 5A(5)(a) |
| 14 | `communication_gives_contact_point` | boolean | reg 5A(5)(b) |
| 15 | `communication_recommends_mitigation_measures` | boolean | reg 5A(5)(c) |

**Numeric argument (not a profile key).**
- HOURS_ELAPSED is a non-negative integer, unit-suffixed in code as `HoursElapsed`. It counts whole hours with a partial hour rounded UP.
- Its argument name is `hours_elapsed`. That name is used in `wrong_type(hours_elapsed)` and as the first PAIR, `hours_elapsed-HoursElapsed`.
- There are no date keys and no money keys, and no attested outside facts.

## 3. Citation keys

These are canonical lexicon atoms in `citation_vocabulary`. No shortened atom is ever invented.

**Scored in CITATIONS / CITES:**
- `uk_si_2003_2426_reg_5a_2` — notify the Commission; 72 hours where feasible.
- `uk_si_2003_2426_reg_5a_3` — notify the subscriber or user.
- `uk_si_2003_2426_reg_5a_3a` — reasons for delay.
- `uk_si_2003_2426_reg_5a_4` — content of the notification to the Commission.
- `uk_si_2003_2426_reg_5a_5` — content of the notification to the subscriber or user.

**Used in referral REASONs:**
- `uk_si_2003_2426_reg_5a_1` — meaning of service provider.
- `uk_si_2003_2426_reg_2_1` — definition of personal data breach.
- `uk_si_2003_2426_reg_5a_2`
- `uk_si_2003_2426_reg_5a_3`

**Provenance only (unscored `provenance/2`, `citations.clausal` documentation):**
- `uk_si_2003_2426_reg_5_1`
- `uk_si_2003_2426_reg_5a_6`
- `uk_si_2003_2426_reg_5a_7`
- `uk_eur_2013_611_article_2`

Each key carries its pinned unit id in `citations.clausal`, for example `uksi-2003-2426-revised-2026-09-30#regulation-5A-2`.

## 4. Public predicates

**Domain queries (the called contract):**
- `personal_data_breach_notification_status(Profile, Result, Citations)`: which notifications are due (obligation surfacing, query type #14). Limbs A.1–A.3. Cites `uk_si_2003_2426_reg_5a_2` and `uk_si_2003_2426_reg_5a_3`.
- `breach_notification_verdict(Profile, HoursElapsed, Verdict, Cites)`: eligibility and deadline verdict for the notification to the Commission (query types #2 and #15). Limbs V.1–V.3. Cites `uk_si_2003_2426_reg_5a_2` and `uk_si_2003_2426_reg_5a_3a`.
- `authority_notification_content_check(Profile, Result, Citations)`: reg 5A(4)(a)–(c) content of the notification to the Commission. Limb N.1. Cites `uk_si_2003_2426_reg_5a_4`.
- `subscriber_or_user_notification_check(Profile, Result, Citations)`: reg 5A(3) timing and reg 5A(5)(a)–(c) content. Limb S.1. Cites `uk_si_2003_2426_reg_5a_3` and `uk_si_2003_2426_reg_5a_5`.
- `uk_pecr_breach_notification_input_problems(Profile, Problems)`: THE INPUT CHECK against the typed `input_contract`. It never fails and yields one solution. It covers every rule.

**Scaffold facade (names kept):**
- `decide_uk_pecr_breach_notification(case(Profile, HoursElapsed), uk_pecr_breach_notification_verdict(Verdict, Cites))`: facade over `breach_notification_verdict/4` (query type #2). Cites `uk_si_2003_2426_reg_5a_2` and `uk_si_2003_2426_reg_5a_3a`.
- `uk_pecr_breach_notification_status(Profile, Status)`: facade over `personal_data_breach_notification_status/3` (Status is its Result). Cites `uk_si_2003_2426_reg_5a_2` and `uk_si_2003_2426_reg_5a_3`.
- `uk_pecr_breach_notification_checklist(Profile, Checklist)`: cited checklist built with `eval_requirements/4`. Each item is `item(RequirementId, Status, cite(Key))`, met items included. The requirements are:
  - `service_provider`
  - `personal_data_breach`
  - `authority_notification_content`
  - `individual_notification_content`

  Cites:
  - `uk_si_2003_2426_reg_5a_1`
  - `uk_si_2003_2426_reg_2_1`
  - `uk_si_2003_2426_reg_5a_4`
  - `uk_si_2003_2426_reg_5a_3` and `uk_si_2003_2426_reg_5a_5`
- `uk_pecr_breach_notification_what_if(Profile, Key, Value, Result)`: re-runs the status query with Key set to Value. It uses `what_if/5` from `kit/query_combinators` with the closure `uk_pecr_breach_notification_status`. Cites as the status query.
- `uk_pecr_breach_notification_fixture(Name, Profile, HoursElapsed)`: named test cases (fixtures module, section 6).

**Determinism.**
- Each query yields exactly ONE solution: no cut, no `->`.
- Each limb has a ground result folded into a clause head, and the limbs are disjoint.
- Completion answer sets are gathered with `findall` and then `sort`.
- The status chosen depends on whether the sorted answer list has one element or more, through disjoint clauses.
- The first key that matters is found by a recursion over the decision order. Its clauses for `matters` and `does_not_matter` are disjoint and computed from findall results.
- Totality: every PROFILE term, bound or not, gives exactly one RESULT.

## 5. Determination slice — `uk_pecr_breach_notification.clausal`

### 5.1 Value facts owned by this slice

`:- constant_value(notification_period_hours, 72).`

- The figure comes from reg 5A(2) and reg 5A(3A) (inserted by DUAA 2025 s.111(1)).
- It is read as `#notification_period_hours`.
- Boundary: `HoursElapsed =< #notification_period_hours` is in time; 73 is the first late value.

The key tables (facts) are also owned here:
- `contract_key(Key, Type)` for the 15 keys, in order, with Type `judgement` or `boolean`.
- `query_keys(Query, Keys)` for the four decision orders.
- `referral_citation(Key, cite(CitationKey))` for the six judgements.
- `contradictory_pair(delay_justified_by_reasons, true, notification_accompanied_by_reasons_for_delay, false)`, also listed in `contradictory_combinations`.
- `type_value(judgement, V)` for `true`, `false` and `unsure`.
- `type_value(boolean, V)` for `true` and `false`.

### 5.2 Rules / requirements (outcome on a COMPLETE assignment; ground results in heads)

**Status (A)**
- A.1 — provider false, or breach false: `not_applicable`, cited `[cite(uk_si_2003_2426_reg_5a_2)]`.
- A.2 — otherwise, required true, or (likely true and protection false): `authority_and_individual_notification_due`, cited `[cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3)]`.
- A.3 — otherwise: `authority_notification_due`, cited `[cite(uk_si_2003_2426_reg_5a_2)]`.

**Verdict (V)**
- V.1 — provider false, or breach false: `ineligible`, cited `[5a_2]`.
- V.2 — HoursElapsed =< 72:
  - undue-delay judgement true: `eligible`, cited `[5a_2]`.
  - undue-delay judgement false: `notification_requirement_not_met(without_undue_delay)`, cited `[5a_2]`.
- V.3 — HoursElapsed > 72:
  - reasons false: `notification_requirement_not_met(reasons_for_delay)`, cited `[5a_3a]`.
  - reasons true and justified true: `eligible`, cited `[5a_2]`.
  - reasons true and justified false: `notification_requirement_not_met(within_72_hours_where_feasible)`, cited `[5a_2]`.

**Content (N.1 and S.1)**
- Unmet items are gathered in the fixed order with `eval_requirements/4`.
- An empty list gives `all_requirements_met`; otherwise `requirements_not_met(Items)`.
- N.1 is cited `[5a_4]`; S.1 is cited `[5a_3, 5a_5]`.

**Steps for any profile**, implemented once and parameterised by the query's keys and its outcome closure:
0. Input check.
1. SETTLED: all non-excluded completions give one answer.
2. The first absent key in decision order that MATTERS, i.e. two completions differing only in it give different answers: `indeterminate([Key])`.
3. Otherwise the first unsure judgement that matters: `needs_legal_review(open_textured(Key, Cite), [inputs_relied_on(Pairs)])`.

PAIRS are the present keys of the query, in decision order. For the verdict they are prefixed by `hours_elapsed-HoursElapsed`.

**Input check**
- A profile that is not an attribute list gives `[wrong_type(profile)]`. This covers:
  - a variable or a partial list;
  - an element that is not `attribute/2`;
  - an unbound element;
  - a compound key holding a variable.
- Otherwise PROBLEMS are listed in this order:
  1. Per contract key in order: `duplicate_key(K)`, or else `wrong_type(K)`. A value that is or holds a variable is out of type.
  2. `unknown_key(K)` per distinct key outside the contract, by identity (`==`), in order of first occurrence, with its value never checked.
  3. The contradictory pair, when each of its keys occurs once with `true` and `false` respectively.
- The verdict appends `wrong_type(hours_elapsed)` unless HoursElapsed is an integer >= 0.

### 5.3 Verdict atoms of this slice

All atoms and constructors of section 1.

### 5.4 Predicates shared with another slice (-> kernel.clausal)

None are domain-specific. There is one slice, so no predicate is shared.

`kernel.clausal` keeps only the shared floor:
- the re-export of the `formalize_lib` profile access used by the facade, `queries` and `fixtures`;
- the `cite/1` term shape.

`parameters.clausal` holds no statutory figure. The 72-hour figure lives in the slice.

## 6. Fixtures and tests (seven modes)

Fixtures:
- `not_a_provider`
- `no_breach`
- `commission_only` (likely false)
- `encrypted_exception` (likely true, protection true)
- `commission_required`
- `in_time_72_hours` (HoursElapsed 72)
- `late_73_hours_no_reasons`
- `late_justified`
- `late_unjustified`
- `in_time_undue_delay`
- `contradictory_pair`
- `duplicate_key`
- `unknown_variable_key`
- `missing_provider`
- `unsure_breach`
- `complete_authority_content`
- `subscriber_missing_contact_point`

The seven test modes:
1. Per-limb unit tests.
2. The 72/73 boundary.
3. Missing-key coverage.
4. Referral context (PAIRS order).
5. Input-check ordering.
6. Determinism: `findall` gives a length of 1 for each query.
7. Citation completeness.

Each `fail` test is paired with a positive test over the same case.

## 7. Planned reuse (manifest `uses:`)

**`formalize_lib`:**
- `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_keys/2`
- `memberd/2`, `not_member/2`
- `eval_requirements/4` and `item/3` for the content ITEMS and the checklist
- `attribute/2`

**`kit/query_combinators`:**
- `what_if/5` for `uk_pecr_breach_notification_what_if/4`

**`validate_props`:**
- `run_props/1`, `prop_totality/3`, `prop_determinism/3`
- `prop_citation_complete/3`, `prop_boundary_coverage/2`, `prop_missing_key_coverage/3`
- These are used in the tests.

**Built-in `list_item/3`:**
- Positional reads where needed.

**Not used, and why:**
- `kit/deadline_lib` and `library(datetime)`: no dates are computed; the caller gives hours.
- `kit/compliance_lib`: its outcome rule is fixed by THE LIMBS, not by a modality lattice.
- `check_tri/4` and `check_tri_neg/4`: their semantics are not the completion semantics.
- No clone of these is written. The completion engine is local and noted in NOTES as a candidate for promotion to the kit.
