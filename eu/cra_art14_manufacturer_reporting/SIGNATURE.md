# SIGNATURE — eu/cra_art14_manufacturer_reporting

## Public query surface

### Contract queries

The three contract queries are named by the order and are non-negotiable:

- `severe_incident_status/3`
- `manufacturer_reporting_steps/4`
- `manufacturer_reporting_step_timeliness/5`

The input check is `cra_art14_manufacturer_reporting_input_problems/2`.

### Facade

The scaffold facade names are kept:

- `decide_cra_art14_manufacturer_reporting/2` gives `cra_art14_manufacturer_reporting_verdict(STATUS, CITATIONS)`. It is the query-type #2 eligibility verdict, over severity.
- `cra_art14_manufacturer_reporting_status/2`
- `cra_art14_manufacturer_reporting_checklist/2`
- `cra_art14_manufacturer_reporting_what_if/4`
- `fixture/2`

Query type #15 (deadline) is served by `manufacturer_reporting_steps/4` (when each step is due) and by `manufacturer_reporting_step_timeliness/5` (the consequence of missing a limit).

### Totality and determinism

Every query and the input check yield EXACTLY ONE solution for every input, including unbound and ill-typed arguments. Each query never fails and never raises.

This is achieved with:

- disjoint clause guards;
- ground outputs folded into the clause heads (C17);
- no `!`, no `->`, no `*->`;
- negation as failure only on ground tests.

No figure is imported from another domain. Every statutory figure is declared in the slice.

## Verdict STATUS atoms

These replace the placeholders `satisfied` and `not_satisfied`.

### Final answers

| Query | Final answers |
|---|---|
| severity | `severe`, `not_severe` |
| steps | a list of `step_due/3`; `[]`; `not_a_reporting_manufacturer(CITATIONS)` |
| timeliness | `on_time`, `late(hour_limit)`, `late(without_undue_delay)` |

### Non-final statuses

These are returned bare:

- `indeterminate([KEY])`, with exactly one key;
- `needs_legal_review(open_textured(KEY, cite(CITATION_KEY)), [inputs_relied_on(PAIRS)])`;
- `input_problems(PROBLEMS)`.

The bare atoms `indeterminate`, `needs_legal_review` and `input_problems` are never written.

### Problem terms

`duplicate_key(KEY)`, `wrong_type(KEY)` and `unknown_key(KEY)`.

`wrong_type` also takes these argument names: `profile`, `event`, `awareness_date`, `step` and `hours_elapsed`.

### Result constructors

These are exported and never called as queries:

`date/3`, `step_due/3`, `not_a_reporting_manufacturer/1`, `hours_after_awareness/1`, `days_after_measure_available/1`, `months_after_notification/1`, `late/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

### Argument atoms

These are not profile keys:

| Kind | Atoms |
|---|---|
| EVENT | `actively_exploited_vulnerability`, `incident_impacting_product_security` |
| STEP | `early_warning`, `notification`, `final_report`, `intermediate_report` |
| LIMIT | `hours_after_awareness(24)`, `hours_after_awareness(72)`, `days_after_measure_available(14)`, `months_after_notification(1)`, `on_request_of_coordinator_csirt` |
| REQUIREMENT inside `late/1` | `hour_limit`, `without_undue_delay` |

## Profile keys

`PROFILE = [attribute(KEY, VALUE), ...]`. It is read only with `profile_get/3`.

There are seven keys, all optional. They are listed in root_exports and input_contract order.

1. `economic_operator_role`: the atoms `manufacturer`, `importer`, `distributor`, `other` or `unsure`. An absent role means manufacturer.
2. `operator_carried_out_substantial_modification`: `true`, `false` or `unsure`.
3. `operator_places_product_under_own_name_or_trademark`: `true`, `false` or `unsure`.
4. `affects_protection_of_sensitive_or_important_data_or_functions`: `true`, `false` or `unsure`.
5. `leads_to_malicious_code_in_product_or_user_systems`: `true`, `false` or `unsure`.
6. `early_warning_without_undue_delay`: `true`, `false` or `unsure`.
7. `notification_without_undue_delay`: `true`, `false` or `unsure`.

### Non-profile inputs

- `AWARENESS_DATE`: a `date(Year, Month, Day)` term of a real calendar day.
- `HOURS_ELAPSED`: a non-negative integer of whole hours, with a partial hour rounded up by the caller.

No key is numeric money, so no unit suffix applies. The unit of the hours is carried in the argument name and in `hours_after_awareness/1`.

## Citation-key atoms

These are the canonical `_lexicon/citations.yaml` scheme, each written once in `citation_vocabulary`. No shortened atom is ever invented.

| Citation key | Article |
|---|---|
| `eu_reg_2024_2847_art_3_13` | Art 3(13), manufacturer |
| `eu_reg_2024_2847_art_3_16` | Art 3(16), importer |
| `eu_reg_2024_2847_art_3_17` | Art 3(17), distributor |
| `eu_reg_2024_2847_art_14_2_a` | Art 14(2)(a), vulnerability early warning, 24 h |
| `eu_reg_2024_2847_art_14_2_b` | Art 14(2)(b), vulnerability notification, 72 h |
| `eu_reg_2024_2847_art_14_2_c` | Art 14(2)(c), vulnerability final report, 14 days |
| `eu_reg_2024_2847_art_14_4_a` | Art 14(4)(a), incident early warning, 24 h |
| `eu_reg_2024_2847_art_14_4_b` | Art 14(4)(b), incident notification, 72 h |
| `eu_reg_2024_2847_art_14_4_c` | Art 14(4)(c), incident final report, one month |
| `eu_reg_2024_2847_art_14_5` | Art 14(5), severity, cited for every `severe` answer |
| `eu_reg_2024_2847_art_14_5_a` | Art 14(5)(a) |
| `eu_reg_2024_2847_art_14_5_b` | Art 14(5)(b) |
| `eu_reg_2024_2847_art_14_6` | Art 14(6), intermediate report |
| `eu_reg_2024_2847_art_19` | Art 19, importers' obligations, pointed to |
| `eu_reg_2024_2847_art_20` | Art 20, distributors' obligations, pointed to |
| `eu_reg_2024_2847_art_21` | Art 21 |
| `eu_reg_2024_2847_art_22_1` | Art 22(1) |

Arts 14(1), 14(3), 22(2), 71(2) and the other points of Art 3 are quoted in `citations.clausal` provenance only. No answer emits them, so no atom is added for them unless the lexicon already has one.

## Public predicates

- `severe_incident_status(Profile, Status, Citations)`: the severity of an incident impacting product security, steps S0 to S4.
  - `severe` gives `[cite(eu_reg_2024_2847_art_14_5)]`.
  - `not_severe` gives `[cite(eu_reg_2024_2847_art_14_5_a), cite(eu_reg_2024_2847_art_14_5_b)]`.
  - Every status compound gives `[]`.
  - It never reads the role keys. Cite: Art 14(5).
- `manufacturer_reporting_steps(Profile, Event, AwarenessDate, Steps)`: steps R0, R1, R1A, R2 and R3. It gives one of:
  - the ordered `step_due/3` list;
  - `[]` (before 11 September 2026, or not severe);
  - `not_a_reporting_manufacturer(Citations)`;
  - a bare status compound.
  - It never reads EW or N. Cite: Art 14(2), (4), (6), Art 71(2), Arts 3(13), (16), (17), 21, 22.
- `manufacturer_reporting_step_timeliness(Profile, Event, Step, HoursElapsed, Result)`: steps T0 to T2. It gives `on_time`, `late(hour_limit)`, `late(without_undue_delay)` or a status compound.
  - It reads only the undue-delay key of `Step`.
  - It never reads A, B, ROLE, M or O, nor the date. Cite: Art 14(2)(a)/(b), 14(4)(a)/(b).
- `cra_art14_manufacturer_reporting_input_problems(Profile, Problems)`: THE INPUT CHECK. It gives an ordered list of problems, or `[]`. Cite: the input_contract.
- `decide_cra_art14_manufacturer_reporting(Profile, cra_art14_manufacturer_reporting_verdict(Status, Citations))`: the facade over `severe_incident_status/3`, the #2 eligibility verdict. Cite: Art 14(5).
- `cra_art14_manufacturer_reporting_status(Profile, Status)`: the projection of the facade verdict's Status. Cite: Art 14(5).
- `cra_art14_manufacturer_reporting_checklist(Profile, Checklist)`: the explanatory cited checklist.
  - It holds `item(severity_limb_a, St, cite(eu_reg_2024_2847_art_14_5_a))` and `item(severity_limb_b, St, cite(eu_reg_2024_2847_art_14_5_b))`, built by `assess/6` / `eval_requirements/4`.
  - It never changes an answer. Cite: Art 14(5)(a), (b).
- `cra_art14_manufacturer_reporting_what_if(Profile, Key, Value, Verdict)`: re-decides the facade with `Key` set to `Value`, through `query_combinators:what_if/5` with the closure `decide_cra_art14_manufacturer_reporting`. Cite: Art 14(5).
- `fixture(FixtureName, Profile)`: the named profiles of `fixtures.clausal` (see below).

## Planned reuse (manifest `uses:`)

- **`formalize_lib`:** `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `check_tri/4`, `or_status/2`, `assess/6`, `eval_requirements/4`, `attribute/2`, `item/3`, `unknown/1`, `unmet/1`, `labels/3`, `memberd/2`, `not_member/2`.
  - `check_tri/4` feeds the checklist rows only. The verdict is computed by the limbs, because the contract separates `unsure` from absent.
- **`kit/deadline_lib`:** `month_last_day/3`, for the real-calendar-day test of `AWARENESS_DATE` (29 February only in a leap year).
  - No period end date is computed. The calendar periods are listed (excluded set `calendar_periods`), so `deadline/4` and `deadline_months_after/3` are deliberately not used.
- **`library(datetime)`:** no import is needed by the logic.
  - The contract fixes the compound `date(Y, M, D)`, and date/3 is not yet registered.
  - The only date logic is a year, month, day integer comparison against the application date. That comparison is written so it never relies on standard order of compounds.
  - Rationale for the required idiom 'native datetime': no date arithmetic is performed, so nothing is hand-rolled that the library would do.
- **`kit/query_combinators`:** `what_if/5`.
- **`validate_props`** (tests only):
  - `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`;
  - `prop_boundary_coverage/2`, for 24/25, 72/73 and 10/11 September 2026;
  - `prop_missing_key_coverage/3`.

## Kernel (`kernel.clausal`) — shared floor

There is only ONE determination slice, so no domain predicate needs to be shared. The kernel keeps only the scaffold floor:

- the module header;
- the re-export of the `formalize_lib` profile access used by the facade and the fixtures.

The kernel holds no statutory value, no citation and no rule. The judgement and role type tests stay in the slice, because only the slice's input check uses them.

## `citations.clausal`

- `citation_vocabulary/1` holds the 17 atoms above.
- `citation_text/2` holds the verbatim pinned unit text, keyed by atom, plus provenance quotes for Art 14(1), 14(3), 22(2) and 71(2).

## `parameters.clausal`

This file is empty of figures. All value facts are owned by the slice, per the slice rule.

## Slice: `cra_art14_manufacturer_reporting.clausal`

### Statutory VALUE facts it owns

```
:- constant_value(early_warning_limit_hours, 24).          % Art 14(2)(a), 14(4)(a)
:- constant_value(notification_limit_hours, 72).           % Art 14(2)(b), 14(4)(b)
:- constant_value(vulnerability_final_report_days, 14).    % Art 14(2)(c)
:- constant_value(incident_final_report_months, 1).        % Art 14(4)(c)
:- constant_value(article_14_application_year, 2026).      % Art 71(2)
:- constant_value(article_14_application_month, 9).
:- constant_value(article_14_application_day, 11).
```

Table facts:

- **`contract_key/2`.** In order, these are `contract_key(economic_operator_role, role)` and then the six keys with type `judgement`. This is the single source of root_exports order and input-check order.
- **`step_limit_hours(early_warning, #early_warning_limit_hours)`** and **`step_limit_hours(notification, #notification_limit_hours)`**.
- **`undue_delay_key(early_warning, early_warning_without_undue_delay)`** and **`undue_delay_key(notification, notification_without_undue_delay)`**.
- **`step_citation(Event, Step, Cite)`.** There are four rows, for the 14(2)(a), (b) and 14(4)(a), (b) citations.
- **`role_failure_citations(importer, [...])`, `(distributor, [...])` and `(other, [...])`.** These hold the fixed, ordered lists of reading (19).
- **`role_citation`.** It gives the citation for each unsure role key:
  - ROLE gives `art_3_13`;
  - M with role importer or distributor gives `art_21`;
  - M with role other gives `art_22_1`;
  - O gives `art_21`.
- **`vulnerability_steps(List)` and `incident_steps(List)`.** These are the two ordered step lists of R2 and R3. The limits are built from the constants: `hours_after_awareness(24)`, `hours_after_awareness(72)`, `days_after_measure_available(14)`, `months_after_notification(1)`, `on_request_of_coordinator_csirt`.

### Rules / requirements (in evaluation order)

**Input check (S0 / R0 / T0).** `cra_art14_manufacturer_reporting_input_problems/2` works as follows.

1. A profile that is not a proper list of `attribute(K, V)`, or contains a var, a partial list or a non-attribute element, gives `[wrong_type(profile)]`.
2. Otherwise, take each contract key in `contract_key/2` order:
   - `duplicate_key(K)` if it occurs twice or more (values unread);
   - else `wrong_type(K)` if the value is unbound or outside its type.
3. Then add `unknown_key(K)` once for each non-contract key, in order of first occurrence. Non-atom and unbound keys are included, as given.

The argument problems are appended after the profile problems:

- steps: `event`, then `awareness_date`. The date must be ground, with integer fields, `1 =< M =< 12` and `1 =< D =< LastDay` via `month_last_day/3`.
- timeliness: `event`, then `step`, then `hours_elapsed` (integer, `>= 0`).

Each query has exactly two top-level routes: problems non-empty, or problems `[]`.

**Severity (S1 to S4)** is the shared internal predicate `severity_outcome(Profile, Outcome)`, also used by R3 and R1A(e)(iii). There are disjoint clauses:

- S1a: A true.
- S1b: A not true and B true.
- S2a: A absent and B not true.
- S2b: A present and not true, and B absent.
- S3a: A unsure and B present and not true.
- S3b: A false and B unsure.
- S4: both false.

`PAIRS` for S3 is `[affects_protection_of_sensitive_or_important_data_or_functions-VA, leads_to_malicious_code_in_product_or_user_systems-VB]`.

**Steps.**

- **R1.** The date is before 11 September 2026, by integer comparison of year, month, day: the answer is `[]`. This is the disjoint complement of 'on or after'.
- **R1A.** The predicate `role_duty(Profile, Event, Outcome)` gives `bears_duty`, `not_bound(Citations)` or `open(StatusCompound)`. Clauses:
  - (a) absent or manufacturer;
  - (b) importer or distributor: `M` true; `M` not true and `O` true; both false;
  - (c) other: `M` true, `M` false;
  - (d) unsure: `M` true;
  - (e)(i) to (iv): exact precedence as in THE LIMBS.
  - In (e)(iv), `PAIRS` is `[economic_operator_role-V, operator_carried_out_substantial_modification-V]` for other, plus `operator_places_product_under_own_name_or_trademark-V` for importer, distributor or unsure.
- **R2.** A vulnerability with `bears_duty` gives `vulnerability_steps`.
- **R3.** An incident with `bears_duty` reads `severity_outcome`:
  - severe gives `incident_steps`;
  - not_severe gives `[]`;
  - indeterminate or a referral gives the same compound. Its `PAIRS` holds the severity keys only, never a role key.

**Timeliness.**

- **T1.** `HoursElapsed > Limit` gives `late(hour_limit)`.
- **T2.** Otherwise (`HoursElapsed =< Limit`), split on K:
  - absent gives `indeterminate([K])`;
  - true gives `on_time`;
  - false gives `late(without_undue_delay)`;
  - unsure gives `needs_legal_review(open_textured(K, Cite), [inputs_relied_on([K-unsure])])`.

**Checklist requirements.** `requirement(severity_limb_a, Profile, Status, Citation)` and `requirement(severity_limb_b, ...)`, with RequirementId first.

### Verdict atoms of this slice

- `severe`, `not_severe`;
- `step_due/3` lists, `[]`, `not_a_reporting_manufacturer/1`;
- `on_time`, `late(hour_limit)`, `late(without_undue_delay)`;
- `indeterminate/1`, `needs_legal_review/2`, `input_problems/1`.

### Shared with another slice

NONE. `severity_outcome/2` is internal to this slice, because R3 and S1 to S4 live in the same file.

### Per-rule tests (the later phase writes these; seven modes)

**Severity.**

- A true with B absent, unsure or false: `severe`, citing art_14_5.
- A and B both true: exactly ONE solution.
- A absent, B false: `indeterminate([affects_...])`.
- A unsure, B absent: `indeterminate([leads_...])`.
- A unsure, B false: referral citing 14_5_a, with PAIRS of both keys.
- A false, B unsure: referral citing 14_5_b.
- Both false: `not_severe`, citing both limbs.

**Steps.**

- `date(2026, 9, 10)` gives `[]`, even with role importer and M false.
- `date(2026, 9, 11)`, vulnerability, empty profile: the four steps, in order.
- Incident, severe: the four incident steps. Incident, not severe: `[]`.
- Incident with A absent: `indeterminate([affects_...])`.
- Role absent equals role manufacturer.
- Importer:
  - M false, O false: `[art_3_16, art_19, art_21]`.
  - M absent, O true: steps.
  - M false, O absent: `indeterminate([operator_places_...])`.
  - M unsure, O false: referral, art_21, with three PAIRS.
- Distributor, both false: `[art_3_17, art_20, art_21]`.
- Other:
  - M false: `[art_3_13, art_22_1]`.
  - M true: steps.
  - M unsure, O absent: referral on M citing art_22_1, with two PAIRS. O is not read.
- Unsure role:
  - M true: steps.
  - M false, O false: referral on economic_operator_role citing art_3_13.
  - M absent: `indeterminate([operator_carried_out_...])`.
- Importer, M unsure, O false, incident with A and B absent: `indeterminate([affects_...])`. This is (e)(iii).
- Importer, M true, incident with A unsure, B false: the R3 referral, with PAIRS of the severity keys only.
- Invalid date `date(2027, 2, 29)`: `input_problems([wrong_type(awareness_date)])`.

**Timeliness.**

- 24 and 25 hours for the early warning; 72 and 73 hours for the notification.
- 25 hours with EW absent: `late(hour_limit)`.
- EW absent within the limit: `indeterminate([early_warning_without_undue_delay])`.
- Unsure gives a referral citing 14_2_a for a vulnerability, or 14_4_a for an incident.
- N is never read for the early warning.

**Input check.**

- Duplicate equal values give `duplicate_key` only.
- A string value gives `wrong_type`.
- An unbound value gives `wrong_type`.
- The key `foo`, repeated, gives one `unknown_key(foo)`.
- A key `42` gives `unknown_key(42)`.
- An unbound profile, a partial list and `[x]` each give `[wrong_type(profile)]`.
- Argument problems follow the profile problems.
- Every query gives exactly one solution, checked with `findall` and `length` = 1.

Each `test(_, fail)` is paired with a positive test over the same case.

## `queries.clausal`

The facade predicates above:

- `decide_cra_art14_manufacturer_reporting/2`
- `cra_art14_manufacturer_reporting_status/2`
- `cra_art14_manufacturer_reporting_checklist/2`, using `assess(Subject, [severity_limb_a, severity_limb_b], Profile, requirement, labels(severe, indeterminate, not_severe), Result)`. This view is explanatory only.
- `cra_art14_manufacturer_reporting_what_if/4`

## `fixtures.clausal`

`fixture/2` rows. Each is listed with its expected answer.

| Fixture | Profile | Expected |
|---|---|---|
| `severe_by_sensitive_data` | A true | `severe` |
| `not_severe_incident` | A false, B false | `not_severe` |
| `severity_open` | A unsure, B absent | `indeterminate` |
| `manufacturer_vulnerability` | empty profile | four steps |
| `importer_not_bound` | importer, M false, O false | `not_a_reporting_manufacturer` |
| `importer_own_trademark` | importer, O true | treated as manufacturer |
| `distributor_not_bound` | distributor, M false, O false | `not_a_reporting_manufacturer` |
| `other_person_modifier` | other, M true | treated as manufacturer |
| `other_person_not_bound` | other, M false | `not_a_reporting_manufacturer` |
| `role_unsure_modifier` | unsure, M true | treated as manufacturer |
| `early_warning_on_time` | EW true | `on_time` |
| `early_warning_undue_delay` | EW false | `late(without_undue_delay)` |
| `notification_unsure` | N unsure | referral |
| `malformed_profile` | duplicate key plus unknown key | `input_problems` |
