# SIGNATURE — de/cybersecurity/bsig_entities_and_registration

Package: `de/cybersecurity/bsig_entities_and_registration`. Predicate prefix: `bsig_entities_and_registration_`. Shape family: deontic.

Layers, unchanged:

kernel → citations → parameters → bsig_entities_and_registration → queries → fixtures → package facade

No file, module or layout is renamed.

## 1. Public query surface

### Core queries (the called contract)

Each call yields EXACTLY ONE solution. Each query has two outputs, RESULT and CITATIONS. CITATIONS is a set-like list of `cite/1` terms; it is `[]` for every status compound.

- `bsig_entity_class(Profile, Result, Citations)`
  - The class under § 28 and § 29 [`de_bsig_28_1_1`, `de_bsig_28_1_2`, `de_bsig_28_2_1`, `de_bsig_28_2_2`, `de_bsig_28_8_1`, `de_bsig_29_1_1`].
- `bsig_registration_duty(Profile, Result, Citations)`
  - The registration duties [`de_bsig_33_1_1`, `de_bsig_34_1_1`].
- `bsig_registration_deadline(Profile, Registration, StartDate, Result, Citations)`
  - Result is `register_by(Date)`, where Date is StartDate plus three months, or `no_registration_duty` [`de_bsig_33_1_1` | `de_bsig_34_1_1`, chosen by Registration].
- `bsig_registration_change_deadline(Profile, Registration, EventDate, Result, Citations)`
  - Result is `notify_without_undue_delay_and_at_the_latest_by(Date)`.
  - For section_33, Date is EventDate + 14 days [`de_bsig_33_5_1`].
  - For section_34, Date is EventDate + three months [`de_bsig_34_2_1`].
  - When the limb is not met, Result is `no_registration_duty` [`de_bsig_33_1_1` | `de_bsig_34_1_1`].
- `bsig_registration_content(Profile, Registration, Result, Citations)`
  - Result is `content(Items33)` or `content(Items34)`, or `no_registration_duty` [`de_bsig_33_1_1` | `de_bsig_34_1_1`].
- `bsig_entities_and_registration_input_problems(Profile, Problems)`
  - The typed input check. It never fails and never raises, and yields one solution.

### Scaffold facade (names kept)

- `decide_bsig_entities_and_registration(Profile, bsig_entities_and_registration_verdict(Status, Citations))`
  - The facade verdict: Status and Citations are exactly the Result and Citations of `bsig_entity_class/3` [§ 28, § 29].
- `bsig_entities_and_registration_status(Profile, Status)`
  - Status is the Result of `bsig_entity_class/3`, without citations [§ 28, § 29].
- `bsig_entities_and_registration_checklist(Profile, Checklist)`
  - The label-neutral checklist from `formalize_lib:assess/6` over the requirement ids below.
  - It is called as `requirement(RequirementId, Profile, Status, Citation)`, and each item carries `cite(...)`.
  - It is explanatory only and never replaces THE PARTIAL RULE answers [§ 28 Abs. 1, 2, 3, 8; § 29 Abs. 1; § 33 Abs. 1; § 34 Abs. 1].
- `bsig_entities_and_registration_what_if(Profile, Key, Value, Result)`
  - Result is the class Result after overriding Key with Value.
  - It is built on `kit/query_combinators:what_if/5` with the closure `bsig_entities_and_registration_status`.
  - It inherits the § 28 / § 29 citations of the class query.
- `bsig_entities_and_registration_fixture(Name, Profile)` (fixtures layer)
  - Named test profiles: one per class route A1 to A9, one per duty outcome, and the size and date boundaries. No citation.

### Result constructors

These are exported and never called as queries:
- `register_by/1`
- `notify_without_undue_delay_and_at_the_latest_by/1`
- `content/1`
- `indeterminate/1`
- `needs_legal_review/2`
- `open_textured/2`
- `inputs_relied_on/1`
- `provenance/2`
- `input_problems/1`
- `unknown_key/1`
- `wrong_type/1`
- `duplicate_key/1`
- `cite/1`

### Totality and determinism

Every predicate above is total over every term: wrong input yields `input_problems(...)`, never a failure or an exception. Each predicate is deterministic: exactly one solution.

- No `!`, `->` or `*->`.
- Disjoint clause heads carry the ground verdict (C17).
- Aggregation over completions goes through `findall/3` + `sort/2`, so one answer is not repeated per witness.

## 2. Verdict STATUS atoms (replacing required / permitted / not_applicable)

**Class.** One of:
- `besonders_wichtige_einrichtung`
- `wichtige_einrichtung`
- `einrichtung_der_bundesverwaltung`
- `not_covered`
- `outside_the_act`

**Duty.** One of:
- `registration_duty_section_33`
- `registration_duty_sections_33_and_34`
- `registration_duty_section_34`
- `no_registration_duty`

**Timing and content compounds:**
- `register_by(date(Y, M, D))`
- `notify_without_undue_delay_and_at_the_latest_by(date(Y, M, D))`
- `content(Items)`

**Status compounds.** These are never inside a list:
- `indeterminate([Key])`. The bare atom `indeterminate` is never written.
- `needs_legal_review(open_textured(activities_of_the_einrichtungsart_negligible, cite(de_bsig_28_3_1)), [inputs_relied_on([activities_of_the_einrichtungsart_negligible-unsure])])`
- `input_problems(Problems)`

**Content item atoms.**

Items33, in this order:
1. `name_legal_form_and_commercial_register_number`
2. `address_and_current_contact_details_with_public_ip_address_ranges`
3. `relevant_sector_or_branche`
4. `member_states_in_which_services_of_the_einrichtungsarten_are_provided`
5. `competent_federal_and_land_supervisory_authorities`

Items34, in this order:
1. `name_of_the_einrichtung`
2. `sector_branche_and_einrichtungsart_as_in_anlage_1`
3. `address_of_main_establishment_and_other_establishments_or_of_representative`
4. `current_contact_details_of_the_einrichtung_and_of_its_representative`
5. `member_states_in_which_the_einrichtung_provides_services`
6. `public_ip_address_ranges_of_the_einrichtung`

**Problem terms.**
- `duplicate_key(Key)`
- `wrong_type(Key)`
- `unknown_key(Key)`
- `wrong_type(profile)`
- `wrong_type(registration)`
- `wrong_type(start_date)`
- `wrong_type(event_date)`

**Argument atoms.** REGISTRATION is `section_33` or `section_34`.

## 3. Profile keys (KEY ORDER; all optional; read only with `profile_get/3`)

The profile is `[attribute(Key, Value), ...]`.

| # | Key | Type | Values / meaning |
|---|---|---|---|
| 1 | `excluded_under_section_28_absatz_8` | crisp | `true` / `false` |
| 2 | `operator_of_critical_facility` | crisp | `true` / `false` |
| 3 | `entity_of_the_federal_administration` | crisp | `true` / `false` |
| 4 | `einrichtungsart` | enumeration | one of the 69 atoms: `anlage_1_nummer_1_1_1` … `anlage_1_nummer_7_1_1` (53), `anlage_2_nummer_1_1_1` … `anlage_2_nummer_7_1_1` (14), `domain_name_registry_dienstleister`, `none_of_the_listed_einrichtungsarten` |
| 5 | `qualified_trust_service_provider` | crisp | `true` / `false`; read only with `anlage_1_nummer_6_1_7` |
| 6 | `offers_goods_or_services_for_payment` | crisp | `true` / `false` |
| 7 | `activities_of_the_einrichtungsart_negligible` | judgement | `true` / `false` / `unsure` |
| 8 | `employee_count` | figure | non-negative integer (headcount) |
| 9 | `annual_turnover_euro` | figure | non-negative integer, whole euros |
| 10 | `annual_balance_sheet_total_euro` | figure | non-negative integer, whole euros |
| 11 | `federal_body_named_in_section_29_absatz_3` | crisp | `true` / `false`; read only when key 3 is `true` |
| 12 | `einrichtungsart_named_in_section_60_absatz_1_satz_1` | crisp | `true` / `false` |

Dates are arguments, not profile keys: StartDate and EventDate are ground `date(Year, Month, Day)` terms of bare integers, a real Gregorian day in the years 1 to 9999. No attested wrapper (ruling 2 is not engaged). No Python booleans or strings.

The money keys are `_euro` rather than `_eur_cents`. The names are fixed by the contract, every statutory amount is a whole euro, and the caller rounds up to the whole euro (reading (8)). So integer whole-euro units are exact.

## 4. Citation-key atoms (canonical lexicon scheme, `_lexicon/citations.yaml`)

**Answer keys (in `citation_vocabulary`).**

| Atom | Unit |
|---|---|
| `de_bsig_28_1_1` | sec28-p1-s1 |
| `de_bsig_28_1_2` | sec28-p1-s2 |
| `de_bsig_28_2_1` | sec28-p2-s1 |
| `de_bsig_28_2_2` | sec28-p2-s2 |
| `de_bsig_28_3_1` | sec28-p3-s1; referral only |
| `de_bsig_28_8_1` | sec28-p8-s1 |
| `de_bsig_29_1_1` | sec29-p1-s1 |
| `de_bsig_33_1_1` | sec33-p1-s1 |
| `de_bsig_33_5_1` | sec33-p5-s1 |
| `de_bsig_34_1_1` | sec34-p1-s1 |
| `de_bsig_34_2_1` | sec34-p2-s1 |

**Provision markers.** These are bound to quoted units and NEVER enter an answer:

| Atom | Unit |
|---|---|
| `de_bsig_2_1` | § 2 lead words and the definitions used: Nr. 3, 4, 5, 8, 9, 12, 19, 20, 22, 25, 26, 28, 29, 30, 34, 35, 42, 44, 45 |
| `de_bsig_28_4_1` | sec28-p4-s1 |
| `de_bsig_28_4_2` | sec28-p4-s2 |
| `de_bsig_28_5_1` | sec28-p5-s1 |
| `de_bsig_28_6_1` | sec28-p6-s1 |
| `de_bsig_28_7_1` | sec28-p7-s1 |
| `de_bsig_29_2_1` | sec29-p2-s1 |
| `de_bsig_29_3_1` | sec29-p3-s1 |
| `de_bsig_33_2_1` | sec33-p2-s1 |
| `de_bsig_anlage_1` | Anlage 1 |
| `de_bsig_anlage_2` | Anlage 2 |

No shortened citation atom is invented. Every pinned unit is either bound to one key above or listed in the deferred set, never both.

## 5. Planned reuse (manifest `uses:`)

**`formalize_lib`.**
- `profile_get/3`, `profile_has/2`, `profile_lacks/2`: profile access.
- `memberd/2`, `not_member/2`: input check and unknown-key order.
- `assess/6`, `item/3`, `labels/3`, `assessment/3`: facade checklist, with the requirement closure `bsig_entities_and_registration_requirement`.
- `check_gte/5`, `check_tri_neg/4`: checklist rows for the size floors and the negligible judgement.

**`library(datetime)`.**
- `timedelta/3`, `date_add/3`: the 14-day addition while the result stays ≤ 9999-12-31.
- Native date construction: input-date validation, so that date(2025, 2, 29) is wrong_type.

The terms stay `date(Y, M, D)` of bare integers at the boundary, as the contract fixes.

**`kit/query_combinators`.** `what_if/5` for `bsig_entities_and_registration_what_if/4`.

**`validate_props`.** Used in the tests:
- `run_props/1`
- `prop_totality/3`
- `prop_determinism/3`
- `prop_citation_complete/3`
- `prop_boundary_coverage/2`
- `prop_missing_key_coverage/3`
- `prop_monotone/5`: employees and turnover never lower the class rank within one Einrichtungsart.
- `bad_citation/1`

**Not used: `kit/deadline_lib` `deadline_months_after/3`.** It gives the last day of a period counted from the day after the anchor; the statute means the same day number three months on, clamped. Its `month_last_day/3` is not used either: results reach year 10000, beyond the native date type.

A local integer `days_in_month/3` with the Gregorian leap rule serves the months arithmetic and the year-10000 tail. This is recorded in NOTES as a kit gap.

**Not used.** `kit/compliance_lib`, `kit/rolling_window`, `currency_vocab`, `vat_category`, `country`. No family `_common` predicate is needed.

## 6. Kernel (`kernel.clausal`): shared floor ONLY

There is one determination slice, so nothing is shared between slices. kernel.clausal keeps only the scaffold's shared floor, unchanged apart from replacing TODOs:
- the package's re-export of the result constructors;
- `cite/1`.

No domain logic, value fact or threshold goes into the kernel.

## 7. Slice: `bsig_entities_and_registration.clausal` (self-contained)

### 7.1 VALUE facts owned (declared once with `:- constant_value(Name, Value).`, read as `#Name`)

| Constant | Value | Source |
|---|---|---|
| `medium_employee_floor` | 50 | `>=`; § 28 Abs. 1 S. 1 Nr. 3a, Abs. 2 S. 1 Nr. 3a |
| `medium_turnover_limit_euro` | 10000000 | strictly `>` |
| `medium_balance_sheet_total_limit_euro` | 10000000 | strictly `>` |
| `large_employee_floor` | 250 | `>=`; § 28 Abs. 1 S. 1 Nr. 4a |
| `large_turnover_limit_euro` | 50000000 | strictly `>`; Nr. 4b |
| `large_balance_sheet_total_limit_euro` | 43000000 | strictly `>`; Nr. 4b |
| `registration_period_months` | 3 | § 33 Abs. 1, § 34 Abs. 1 |
| `section_33_change_period_days` | 14 | § 33 Abs. 5 |
| `section_34_change_period_months` | 3 | § 34 Abs. 2 |
| `last_input_year` | 9999 | |
| `first_input_year` | 1 | |

**Tables (facts).**
- `einrichtungsart_atom(Atom, Anlage, Group)`: 69 facts generated from the pinned cells by code. Anlage is `anlage_1`, `anlage_2` or `none`. Group is one of `direct`, `trust`, `telecom`, `other_anlage_1`, `anlage_2`, `registry`, `none`.
- `einrichtungsart_group(Group)`: the 7 groups.
- `figure_band(Key, Band)`:
  - employees: `below_medium`, `medium_to_large`, `large_or_more`;
  - turnover: `up_to_medium_limit`, `above_medium_up_to_large_limit`, `above_large_limit`;
  - balance sheet total: the same three band names.
- `band_of(Key, Value, Band)`: classifies a present figure using the constants.
- `key_order(Position, Key, Type)`: the 12 keys. Type is `crisp`, `enumeration`, `judgement` or `figure`.
- `registration_items(section_33, Items33)` and `registration_items(section_34, Items34)`.
- `class_citations(Class, Citations)`:

  | Class | Citations |
  |---|---|
  | `outside_the_act` | `[cite(de_bsig_28_8_1)]` |
  | `besonders_wichtige_einrichtung` | `[cite(de_bsig_28_1_1)]` |
  | `wichtige_einrichtung` | `[cite(de_bsig_28_2_1)]` |
  | `einrichtung_der_bundesverwaltung` | `[cite(de_bsig_28_1_2), cite(de_bsig_28_2_2), cite(de_bsig_29_1_1)]` |
  | `not_covered` | `[cite(de_bsig_28_1_1), cite(de_bsig_28_2_1)]` |

- `duty_citations(Duty, Citations)`:

  | Duty | Citations |
  |---|---|
  | `registration_duty_section_33` | `[cite(de_bsig_33_1_1)]` |
  | `registration_duty_section_34` | `[cite(de_bsig_34_1_1)]` |
  | `registration_duty_sections_33_and_34` | both |
  | `no_registration_duty` | both |

- `registration_citation(section_33, de_bsig_33_1_1)` and `registration_citation(section_34, de_bsig_34_1_1)`.
- `change_citation(section_33, de_bsig_33_5_1)` and `change_citation(section_34, de_bsig_34_2_1)`.

### 7.2 Rules / requirements

**R0 INPUT CHECK.**
- `profile_is_attribute_list/1`: a proper, fully bound list of `attribute/2`. Otherwise the profile problems are `[wrong_type(profile)]`.
- Per contract key in KEY ORDER, emit at most one of:
  - `duplicate_key(Key)` when the key occurs twice or more (by `==`), without reading the values;
  - else `wrong_type(Key)`, when the value is unbound or outside its type.
- Type rules:
  - crisp: `true` or `false`;
  - judgement: `true`, `false` or `unsure`;
  - enumeration: an `einrichtungsart_atom/3` member;
  - figure: `integer(V)`, `V >= 0`.
- Then `unknown_key(K)` once per non-contract key, in first-occurrence order, deduplicated by `==` (unbound keys kept as the same variable).
- Argument problems follow:
  - `wrong_type(registration)` unless the argument is `section_33` or `section_34`;
  - `wrong_type(start_date)` / `wrong_type(event_date)` unless the argument is a ground `date(Y, M, D)` of integers with 1 ≤ Y ≤ 9999, 1 ≤ M ≤ 12 and 1 ≤ D ≤ `days_in_month(Y, M)`.

**R1 ABSTRACT STATE.** Map the profile to a state of 12 slots. Each slot is `known(Value)` or `absent`:
- `einrichtungsart` is abstracted to its group;
- each figure is abstracted to its band;
- the judgement given as `unsure` is the slot `unsure`.

**R2 COMPLETIONS.** `completion(State, Complete)` enumerates the values for absent slots:
- crisp: `true` / `false`;
- group: the 7 groups;
- band: the 3 bands;
- judgement: `true` / `false`.

An `unsure` slot takes `true` / `false`.

Per query, completion ranges only over the keys that query can turn on:
- class: keys 1–10;
- section_34 limb: keys 1 and 12;
- section_33 limb and duty: keys 1–11, plus 12 for the duty.

This keeps the findall small. The worst case is the duty rule at 2^8 × 7 × 2 × 27 completions.

**R3 SIZE TESTS on bands.**
- `medium_met`: the employee band is `medium_to_large` or `large_or_more`, OR (turnover > medium limit AND balance sheet total > medium limit).
- `large_met`: the employee band is `large_or_more`, OR (turnover is `above_large_limit` AND balance sheet total is `above_large_limit`).

Each test is written as disjoint clauses for met / not met.

**R4 CLASS ANSWER RULE.** Steps A1–A9, as disjoint clauses with ground heads:

| Step | Condition | Result |
|---|---|---|
| A1 | `excluded_under_section_28_absatz_8 = true` | `outside_the_act` |
| A2 | `operator_of_critical_facility = true` | `besonders_wichtige_einrichtung` |
| A3 | `entity_of_the_federal_administration = true` | `einrichtung_der_bundesverwaltung` |
| A4 | DIRECT, or TRUST with qualified `true` | `besonders_wichtige_einrichtung` |
| A5 | TELECOM | MEDIUM met: `besonders_wichtige_einrichtung`; else `wichtige_einrichtung` |
| A6 | TRUST with qualified `false` | ANLAGE LIMB OPEN and LARGE met: `besonders_wichtige_einrichtung`; else `wichtige_einrichtung` |
| A7 | OTHER_ANLAGE_1 | limb not open: `not_covered`; else LARGE: `besonders_wichtige_einrichtung`; else MEDIUM: `wichtige_einrichtung`; else `not_covered` |
| A8 | ANLAGE_2 | OPEN and MEDIUM: `wichtige_einrichtung`; else `not_covered` |
| A9 | REGISTRY or NONE | `not_covered` |

Each step's guard includes the negations of the earlier steps' guards, which keeps the clauses disjoint.

The ANLAGE LIMB is OPEN when payment is `true` and negligible is `false`.

**R5 SECTION 33 LIMB.** Met when all of these hold:
- CLASS ≠ `outside_the_act`;
- CLASS is in {besonders_wichtige, wichtige, bundesverwaltung}, OR the group is REGISTRY;
- NOT (key 3 is `true` AND key 11 is `true`).

**R6 SECTION 34 LIMB.** Met when CLASS ≠ `outside_the_act` AND key 12 is `true`.

**R7 DUTY ANSWER RULE.** Combine R5 and R6 into the four duty atoms.

**R8 DEADLINE, CHANGE DEADLINE and CONTENT ANSWER RULES.** These depend on whether the limb of REGISTRATION is met:
- not met: `no_registration_duty`;
- met: the date or item list, computed once outside the completion loop, since the date is the same in every completion.

**R9 THE PARTIAL RULE.** Applied generically to the closure of an answer rule:

1. `findall` the results over the completions, then `sort`. A singleton means SETTLED: give the result with its fixed citations.
2. **Candidates.** An absent key K is a candidate when two completions that differ only in K differ in result. An unsure judgement is NOT a key candidate.
3. **Behind.** K is behind L when both hold:
   - (i) some value of L makes K unable to change the result;
   - (ii) for every value of K, L can change the result.
4. **Name one key.** Pick the first candidate in KEY ORDER that is not behind a candidate which is not behind it. If every candidate is behind, pick the first candidate. The answer is `indeterminate([Key])`, CITATIONS `[]`.
5. **Referral.** Otherwise, the unsure judgement changes the result: the answer is `needs_legal_review(open_textured(activities_of_the_einrichtungsart_negligible, cite(de_bsig_28_3_1)), [inputs_relied_on([activities_of_the_einrichtungsart_negligible-unsure])])`, CITATIONS `[]`.

The cases are expressed as disjoint clauses over the sorted result list and the candidate list, with no cut.

**R10 DATE ARITHMETIC.**

`days_in_month(Year, Month, Days)`:
- 31 for months 1, 3, 5, 7, 8, 10, 12;
- 30 for months 4, 6, 9, 11;
- 28 or 29 for month 2, by the leap rule: (Y mod 4 = 0 and Y mod 100 ≠ 0) or Y mod 400 = 0.

The rule is valid for year 10000.

`add_three_months(date(Y, M, D), Result)` applies the rule below, using `#registration_period_months`:
- M2 = M + 3 with Y2 = Y when M + 3 ≤ 12;
- M2 = M + 3 − 12 with Y2 = Y + 1 when M + 3 > 12;
- D2 = D when D ≤ `days_in_month(Y2, M2)`, else D2 = `days_in_month(Y2, M2)`.

`add_fourteen_days(date(Y, M, D), Result)` has two clauses:
- Native clause: when the result year ≤ 9999 (the input ≤ 9999-12-17), use `date_add` with `timedelta(#section_33_change_period_days, 0, ...)`, bound inputs only.
- Integer clause: for inputs 9999-12-18 … 9999-12-31, roll into date(10000, 1, D − 17).

No error is raised at either end of the range, and no weekend or holiday shift is applied.

**R11 CHECKLIST REQUIREMENTS** (facade only). They are evaluated through `assess/6`, each returning met / unmet / unknown with `cite(...)`:

| Requirement | Basis | Citation |
|---|---|---|
| `requirement_act_applies` | § 28 Abs. 8 | `de_bsig_28_8_1` |
| `requirement_critical_facility_operator` | | `de_bsig_28_1_1` |
| `requirement_federal_administration` | | `de_bsig_29_1_1` |
| `requirement_einrichtungsart_assigned` | | `de_bsig_28_1_1` |
| `requirement_offers_for_payment` | | `de_bsig_28_2_1` |
| `requirement_activities_not_negligible` | `check_tri_neg` | `de_bsig_28_3_1` |
| `requirement_medium_size` | | `de_bsig_28_2_1` |
| `requirement_large_size` | | `de_bsig_28_1_1` |

The labels are `labels(covered, indeterminate, not_covered)`.

### 7.3 Verdict atoms of this slice

All atoms of § 2 above. Only this slice produces them.

### 7.4 Predicates SHARED with another slice

None. This is the only determination slice, so nothing moves to kernel.clausal. The queries layer re-exports the six contract predicates. The facade wraps `bsig_entity_class/3`.

### 7.5 Tests (seven modes; v2 manifest)

1. **Load.** The module loads, and the exports resolve with their exact arities.
2. **Per-rule unit tests.**
   - A1–A9, B1–B3, C1–C2, D1–D3, E1–E3.
   - Each negative `fail` test is paired with a positive test on the same case.
3. **Boundaries.**
   - employees 49 / 50 / 249 / 250;
   - turnover 10000000 / 10000001 / 50000000 / 50000001;
   - balance sheet total 10000000 / 10000001 / 43000000 / 43000001;
   - the both-figures requirement of the money limb.
4. **Dates.**

   | Input | Operation | Expected |
   |---|---|---|
   | 2025-11-30 | + 3 months | 2026-02-28 |
   | 2023-11-30 | + 3 months | 2024-02-29 |
   | 2026-01-31 | + 3 months | 2026-04-30 |
   | 9999-11-30 | + 3 months | date(10000, 2, 29) |
   | 9999-12-31 | + 3 months | date(10000, 3, 31) |
   | 2026-12-25 | + 14 days | 2027-01-08 |
   | 9999-12-25 | + 14 days | date(10000, 1, 8) |
   | 0004-02-15 | + 14 days | 0004-02-29 |

5. **Partial rule.**
   - An absent `excluded_under_section_28_absatz_8` is always named by the class query.
   - The BEHIND case of the duty query: keys 2 and 3 both absent, key 1 `false`, key 11 absent; it names `entity_of_the_federal_administration`.
   - A settled-before-missing case: the judgement `false` decides.
   - A referral appears only with the judgement `unsure` and nothing missing.
6. **Input check.**
   - duplicate before wrong_type;
   - `unsure` on a crisp key;
   - `50.0`, `-1`, an atom figure;
   - an unknown key with any value, and an unbound key kept as the same variable;
   - partial list, a non-attribute element, an unbound profile;
   - argument order.
7. **Properties via `validate_props`.**
   - totality;
   - determinism: the findall length is 1 for every query, using the fixtures;
   - citation completeness: no provision marker in an answer;
   - status compounds have `[]` citations;
   - monotone size.
