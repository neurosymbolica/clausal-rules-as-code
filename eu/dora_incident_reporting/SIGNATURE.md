# SIGNATURE — eu/dora_incident_reporting

## 0. Public query surface (summary)

The package answers five legal questions about ONE ICT-related incident of a financial entity to which DORA Art 19 applies:

- `major_ict_incident_status/3` — the eligibility verdict (#2);
- `dora_reporting_steps/2` — the deadline listing (#15);
- `client_information_status/3`;
- `initial_notification_timeliness/5` — deadline check (#15);
- `intermediate_report_timeliness/3` — deadline check (#15).

The input check is `dora_incident_reporting_input_problems/2`.

The scaffold facade keeps its names:

- `decide_dora_incident_reporting/2`
- `dora_incident_reporting_status/2`
- `dora_incident_reporting_checklist/2`
- `dora_incident_reporting_what_if/4`
- fixtures

The facade reports on the major-incident determination.

Claims:

- **Totality.** Every query yields an answer for every term: the input check absorbs any malformed term.
- **Determinism.** Every query yields exactly ONE solution. Ladder clauses are mutually exclusive by their guards, with no `!`, `->` or `*->`, and duplicate keys are caught by the input check before any `profile_get/3`.
- **Figures.** Statutory figures are declared once as `constant_value` in the slice and read with `#Name`.

## 1. Verdict / result atoms (replace the placeholders `satisfied`, `not_satisfied`)

### Final atoms

| Atom | Produced by |
|---|---|
| `major` | `major_ict_incident_status` |
| `not_major` | `major_ict_incident_status` |
| `inform_clients` | `client_information_status` |
| `no_client_information_duty` | `client_information_status` |
| `on_time` | the timeliness queries |
| `late(hour_limit)` | the timeliness queries; `hour_limit` is the only argument of `late/1` |

### Non-final compounds (exactly one of these)

- `indeterminate([KEY])` — always a one-key list. The BARE atom `indeterminate` is never written.
- `needs_legal_review(open_textured(KEY, cite(CITE)), [inputs_relied_on(PAIRS)])` — CONTEXT may be followed by one unscored `provenance(CLAUSE, CITATIONS)`; none is planned.
- `input_problems(PROBLEMS)`.

### Input-problem terms

- `wrong_type(KEY)`, `unknown_key(KEY)`, `duplicate_key(KEY)`;
- `wrong_type(profile)`;
- `wrong_type(hours_to_classification)`, `wrong_type(hours_to_submission)`, `wrong_type(hours_since_awareness)`, `wrong_type(hours_after_initial_notification)`.

### Reporting-step atoms

- STEP atoms: `initial_notification`, `intermediate_report`, `updated_intermediate_report`, `final_report`.
- LIMIT terms: `hours_after_classification_and_awareness(4, 24)`, `hours_after_initial_notification(72)`, `when_regular_activities_recovered`, `months_after_latest_intermediate_report(1)`.
- The step wrapper is `step_due(STEP, LIMIT, cite(KEY))`.

### Result constructors

These are exported, never called as queries:

- `step_due/3`, `hours_after_classification_and_awareness/2`, `hours_after_initial_notification/1`, `months_after_latest_intermediate_report/1`;
- `late/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`;
- `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

The atoms `true` and `false` are NOT pinned in verdict_vocabulary or root_exports.

## 2. Profile keys

PROFILE is `[attribute(KEY, VALUE), ...]`, read only with `formalize_lib:profile_get/3` (presence first, then value). Keys are bare atoms. Every key is optional. The order below is the order of root_exports and of input_contract.

| # | Key | Type | Source | Short name |
|---|---|---|---|---|
| 1 | `critical_services_affected` | judgement | 2024/1772 Art 8(1) with Art 6 | C |
| 2 | `data_losses_malicious_access_threshold_met` | judgement | Art 9(5)(b) | X |
| 3 | `clients_financial_counterparts_and_transactions_threshold_met` | judgement | Art 9(1) | O1 |
| 4 | `reputational_impact_threshold_met` | judgement | Art 9(2) | O2 |
| 5 | `duration_and_service_downtime_threshold_met` | judgement | Art 9(3) | O3 |
| 6 | `geographical_spread_threshold_met` | judgement | Art 9(4) | O4 |
| 7 | `data_losses_impact_threshold_met` | judgement | Art 9(5)(a) ALONE | O5 |
| 8 | `economic_impact_threshold_met` | judgement | Art 9(6) | O6 |
| 9 | `impact_on_financial_interests_of_clients` | judgement | DORA Art 19(3) | CL |
| 10 | `initial_notification_weekend_extension` | fact | 2025/301 Art 5(4) to (6) | WI |
| 11 | `intermediate_report_weekend_extension` | fact | 2025/301 Art 5(4) to (6) | WR |

- A **judgement** value is one of the atoms `true`, `false`, `unsure`.
- A **fact** value is one of the atoms `true`, `false`.
- Absent K is NEVER a missing key.

### Query arguments

These are not profile keys. Each is a non-negative integer, an elapsed-hour count with a partial hour rounded UP (ruling 6):

- `HoursToClassification`
- `HoursToSubmission`
- `HoursSinceAwareness`
- `HoursAfterInitialNotification`

There are no money or date keys. Native datetimes enter only through the helper `dora_incident_reporting_elapsed_hours/3`, which turns two moments into such a count.

## 3. Citation keys

These use the canonical `_lexicon/citations.yaml` scheme and form citation_vocabulary. No shortened atom is invented.

| Citation key | Unit | Emitted by |
|---|---|---|
| `eu_reg_2024_1772_art_8_1` | major / not_major | M1, M2, MK |
| `eu_reg_2022_2554_art_18_1` | recorded classification | MK only |
| `eu_reg_2024_1772_art_6` | referral on C | — |
| `eu_reg_2024_1772_art_9_5_b` | referral on X | — |
| `eu_reg_2024_1772_art_9_1` | referral on O1 | — |
| `eu_reg_2024_1772_art_9_2` | referral on O2 | — |
| `eu_reg_2024_1772_art_9_3` | referral on O3 | — |
| `eu_reg_2024_1772_art_9_4` | referral on O4 | — |
| `eu_reg_2024_1772_art_9_5_a` | referral on O5 | — |
| `eu_reg_2024_1772_art_9_6` | referral on O6 | — |
| `eu_reg_2025_301_art_5_1_a` | initial_notification step | — |
| `eu_reg_2025_301_art_5_1_b` | intermediate_report and updated_intermediate_report steps | — |
| `eu_reg_2025_301_art_5_1_c` | final_report step | — |
| `eu_reg_2022_2554_art_19_3` | client answers and CL referral | — |

The following are cited in NOTES and in comments only; they are not emitted by any answer:

- DORA Art 19(1) and 19(4);
- 2025/301 Art 5(2) and 5(4) to (6).

The timeliness RESULT carries no citation list.

## 4. Public predicates (one line each)

### Determination queries (slice `dora_incident_reporting.clausal`, re-exported by `queries.clausal`)

- `major_ict_incident_status(Profile, Status, Citations)`: major / not_major / non-final status, by limbs M0, MK, M1, M2, M3, M4 — 2024/1772 Art 8(1) with Arts 6 and 9; DORA Art 18(1) (MK).
- `dora_reporting_steps(Profile, Steps)`: the four `step_due/3` terms in fixed order for a major incident, `[]` for not major, else the status compound alone (R0, R1) — DORA Art 19(4); 2025/301 Art 5(1)(a) to (c).
- `client_information_status(Profile, Status, Citations)`: inform_clients / no_client_information_duty / non-final status, by limbs C0 to C7 — DORA Art 19(3), first sentence.
- `initial_notification_timeliness(Profile, HoursToClassification, HoursToSubmission, HoursSinceAwareness, Result)`: on_time / late(hour_limit) / indeterminate([initial_notification_weekend_extension]) / input_problems, by limbs I0 to I2 — 2025/301 Art 5(1)(a), (2), (4) to (6).
- `intermediate_report_timeliness(Profile, HoursAfterInitialNotification, Result)`: the same shape, by limbs N0 to N2, with WR — 2025/301 Art 5(1)(b), (4) to (6).
- `dora_incident_reporting_input_problems(Profile, Problems)`: THE INPUT CHECK; exactly one solution, never fails, never raises — input_contract.
- `dora_incident_reporting_elapsed_hours(StartDatetime, EndDatetime, Hours)`: helper, NOT a scored query. It takes two native `library(datetime)` datetimes (start not after end) and gives whole hours, a partial hour rounded UP — RULINGS ruling 6; reading 7. It is implemented with `date_diff/3` and `timedelta/3`: TotalSeconds = Days*86400 + Seconds, then Hours = (TotalSeconds + 3599) // 3600.

### Package facade (keep the scaffold names)

- `decide_dora_incident_reporting(Profile, dora_incident_reporting_verdict(Status, Citations))`: wraps `major_ict_incident_status/3` — 2024/1772 Art 8(1).
- `dora_incident_reporting_status(Profile, Status)`: the Status of `major_ict_incident_status/3` alone — 2024/1772 Art 8(1).
- `dora_incident_reporting_checklist(Profile, Checklist)`: a cited checklist of `item(Id, Status, cite(Key))` built with `formalize_lib:eval_requirements/4` over the injected `dora_incident_reporting_requirement/4`, in the order below. Each requirement has three mutually exclusive met / unmet / unknown clauses. If input problems exist, Checklist is `input_problems(Problems)`.

  | Requirement id | Status values | Citation |
  |---|---|---|
  | `critical_services` | `met` / `unmet(critical_services_not_affected)` / `unknown([critical_services_affected])` | `eu_reg_2024_1772_art_6` |
  | `threshold_part` | `met` / `unmet(threshold_part_fails)` / `unknown([KEY])` | `eu_reg_2024_1772_art_8_1` |
  | `recorded_classification` | `met` when K is true, `unmet(not_recorded)` otherwise; never unknown | `eu_reg_2022_2554_art_18_1` |

  For `threshold_part`, KEY is the first open threshold key, or the first unsure one.
- `dora_incident_reporting_what_if(Profile, Key, Value, Status)`: replaces Key by Value with `formalize_lib:profile_set/3` (`attribute(Key, Value)`) and returns `dora_incident_reporting_status/2` of the edited profile. Exactly one solution; the edited profile goes through the input check like any other — 2024/1772 Art 8(1).
- `dora_incident_reporting_fixture(Name, Profile)`: named fixtures in `fixtures.clausal`. One per limb:
  - `major_by_malicious_access`
  - `major_by_two_thresholds`
  - `major_by_recorded_classification_with_contrary_critical_services`
  - `not_major_no_critical_services`
  - `not_major_threshold_fails`
  - `indeterminate_names_data_losses_malicious_access`
  - `referral_on_critical_services`
  - `clients_impact_absent_named_first`
  - `clients_inform`
  - `bad_profile_duplicate_and_unknown`

## 5. Planned reuse (manifest `uses:`)

### Imported

- `formalize_lib`:
  - `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3`;
  - `eval_requirements/4` (checklist rows; no hand-rolled findall item builder, to avoid R1);
  - `item/3`, `unmet/1`, `unknown/1`, `attribute/2`;
  - `memberd/2`, `sum_list/2` (0/1 indicator lists for the true and not-false counts of O1 to O6).
- `library(datetime)`: `date_diff/3`, `timedelta/3`, `datetime/7` (datetime/7 in fixtures and tests of the elapsed-hours helper only).

### Considered and NOT used (with reason)

- `check_tri/4`, `check_tri_neg/4`: the three-valued ladder needs presence/unsure/false distinctions in a fixed precedence, not a Kleene fold. They are not cloned either (C15).
- `deadline_lib`: day-based, and the one-month period is not computed (Q13).
- `rolling_window`: counts days, not hours.
- `query_combinators:what_if/5`: it works on dicts; the profile is an attribute list, so `profile_set/3` is used.
- `compliance_lib`: no matching query type.
- `currency_vocab`, `country`: no money or Member State key, because thresholds are judgements.

## 6. Slice: `dora_incident_reporting.clausal` (self-contained)

### 6.1 Statutory VALUE facts owned by this slice

| Constant | Value | Source |
|---|---|---|
| `initial_notification_classification_limit_hours` | 4 | 2025/301 Art 5(1)(a), Art 5(2) |
| `initial_notification_awareness_limit_hours` | 24 | Art 5(1)(a) |
| `late_classification_threshold_hours` | 24 | Art 5(2): 24h limit lifted when HoursToClassification > this |
| `intermediate_report_limit_hours` | 72 | Art 5(1)(b) |
| `final_report_limit_months` | 1 | Art 5(1)(c) |
| `other_thresholds_needed` | 2 | 2024/1772 Art 8(1)(b) |
| `other_thresholds_count` | 6 | reading 4 / Q3 |
| `seconds_per_hour` | 3600 | ruling 6 helper |
| `seconds_per_day` | 86400 | ruling 6 helper |

All are `:- constant_value(Name, Value).` facts. The LIMIT terms of the steps are built from `#initial_notification_classification_limit_hours` and the other constants, never inlined.

#### Tables (facts)

- `dora_incident_reporting_contract_key(Position, Key, Type)`: the twelve keys with type `judgement` or `fact`. This fixes both the root_exports order and the input-check order.
- `dora_incident_reporting_major_key(Key, CitationKey)`: the eight major-incident keys in order C, X, O1 to O6, with their referral citation.
- `dora_incident_reporting_other_threshold_key(Key)`: O1 to O6.
- `dora_incident_reporting_referral_row(Query, Key, CitationKey, InputKeys)`: the referral table. Rows for `major_ict_incident_status` and `dora_reporting_steps` have the 8 major keys as `inputs`. Rows for `client_information_status` have the 8 major keys plus CL; CL's own row has `cite(eu_reg_2022_2554_art_19_3)`. K is in no row.
- `dora_incident_reporting_step_row(Position, Step, Limit, CitationKey)`: the four reporting steps in order.

### 6.2 Rules / requirements (the ladders; first applicable step decides; guards disjoint)

#### Input check (step 0 of every query)

1. If Profile is unbound, a partial list, not a list, or holds an element that is unbound or not `attribute(_, _)`, the result is `[wrong_type(profile)]` and nothing else from the profile.
2. Otherwise, for each contract key in order: `duplicate_key(Key)` if it occurs more than once (values not read), else `wrong_type(Key)` if the value is outside its type (an unbound value counts as outside; `unsure` is outside for a fact key).
3. Then `unknown_key(Key)` for each non-contract key, once, in first-occurrence order. A non-atom or unbound key is reported as given.
4. Key comparison uses `==`, never unification, so an unbound key never matches a contract key.
5. Type tests use `atom/1` plus `memberd/2` on a ground value, guarded by `nonvar/1`.
6. The timeliness queries then append argument problems, in their order, for any argument that is not a non-negative integer (unbound included).

#### Key state

Each key is in exactly one state: `absent`, `value(true)`, `value(false)` or `value(unsure)`. It is read once with `profile_lacks/2` and `profile_get/3`. K false is mapped to the same state as K absent.

#### Threshold part

Let TrueCount be the number of O1 to O6 that are true, and NotFalseCount the number that are true, unsure or absent.

- `met` if X is true or TrueCount >= 2;
- `fails` if X is false and NotFalseCount =< 1;
- `open` otherwise.

#### `major_ict_incident_status`

| Limb | Condition | Status | Citations |
|---|---|---|---|
| M0 | Problems not empty | `input_problems(Problems)` | `[]` |
| MK | K true | `major` | `[cite(eu_reg_2024_1772_art_8_1), cite(eu_reg_2022_2554_art_18_1)]` |
| M1 | not MK, and (C false or threshold fails) | `not_major` | `[cite(eu_reg_2024_1772_art_8_1)]` |
| M2 | not MK, C true and threshold met | `major` | `[cite(eu_reg_2024_1772_art_8_1)]` |
| M3 | first absent open key exists | `indeterminate([Key])` | `[]` |
| M4 | otherwise | `needs_legal_review(open_textured(Key, cite(Cite)), [inputs_relied_on(Pairs)])` | `[]` |

Open keys for M3 and M4, in key order:

- C, if C is not true;
- if the threshold part is not met: X if it is absent or unsure;
- if the threshold part is not met AND NotFalseCount >= 2: each O key that is absent or unsure.

In M4, Key is the first open key (all open keys are unsure at that point) and Pairs are the present major keys in order.

#### `dora_reporting_steps`

| Limb | Condition | Steps |
|---|---|---|
| R0 | input problems | `input_problems(Problems)` |
| R1 | major status not_major | `[]` |
| R1 | major status major | the four `step_due/3` terms in table order |
| R1 | major status non-final | the identical compound |

The steps never read CL, WI or WR.

#### `client_information_status`

| Limb | Condition | Status | Citations |
|---|---|---|---|
| C0 | input problems | `input_problems(Problems)` | `[]` |
| C1 | CL false | `no_client_information_duty` | `[cite(eu_reg_2022_2554_art_19_3)]` |
| C2 | not K true and M1 holds | `no_client_information_duty` | `[cite(eu_reg_2022_2554_art_19_3)]` |
| C3 | CL absent | `indeterminate([impact_on_financial_interests_of_clients])` | `[]` |
| C4 | M3 status | that compound | `[]` |
| C5 | M4 referral, Pairs over the 8 major keys plus CL | that referral | `[]` |
| C6 | major, CL unsure | `needs_legal_review(open_textured(impact_on_financial_interests_of_clients, cite(eu_reg_2022_2554_art_19_3)), [inputs_relied_on(Pairs)])` | `[]` |
| C7 | major, CL true | `inform_clients` | `[cite(eu_reg_2022_2554_art_19_3)]` |

The query never reads WI or WR.

#### `initial_notification_timeliness`

| Limb | Condition | Result |
|---|---|---|
| I0 | input problems | `input_problems(Problems)` |
| I1 | HoursToSubmission =< 4 and (HoursToClassification > 24 or HoursSinceAwareness =< 24) | `on_time` |
| I2 | otherwise, WI absent | `indeterminate([initial_notification_weekend_extension])` |
| I2 | otherwise, WI true | `on_time` |
| I2 | otherwise, WI false | `late(hour_limit)` |

I1 is split into two disjoint clauses with complementary guards (HoursToClassification > 24, and HoursToClassification =< 24 with HoursSinceAwareness =< 24). Its failure guard is the exact negation, so there is no double solution.

#### `intermediate_report_timeliness`

| Limb | Condition | Result |
|---|---|---|
| N0 | input problems | `input_problems(Problems)` |
| N1 | HoursAfterInitialNotification =< 72 | `on_time` |
| N2 | otherwise, WR absent | `indeterminate([intermediate_report_weekend_extension])` |
| N2 | otherwise, WR true | `on_time` |
| N2 | otherwise, WR false | `late(hour_limit)` |

### 6.3 Verdict atoms of this slice

- `major`, `not_major`, `inform_clients`, `no_client_information_duty`, `on_time`, `late(hour_limit)`;
- `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `input_problems/1`;
- `step_due/3` with the four STEP atoms and four LIMIT terms;
- the checklist statuses `met` / `unmet(...)` / `unknown([...])`.

All result terms are built in clause heads (C17).

### 6.4 Per-rule tests owned by the slice

Every negative test is paired with a positive test on the same case. Solutions are counted with `findall` + `length(_, 1)`.

#### Major-incident status

| Limb | Cases |
|---|---|
| MK | (a) K true with C false: `major` plus both citations. (b) K true with all keys absent: `major`, not indeterminate. (c) K true with C unsure: `major`, no referral. |
| K false | Identical to K absent on each of the M1 to M4 fixtures. |
| M1 | (a) C false. (b) X false and five O false, one O unsure, C absent: `not_major` before the missing C. |
| M2 | (a) C true, X true. (b) C true, O1 and O3 true, others absent: no threshold key named. |
| M3 | (a) C unsure, X absent: `indeterminate([data_losses_malicious_access_threshold_met])`. (b) C absent and threshold met: names C. (c) C true, X false, O1 true, O2 unsure, O3 absent: names O3. |
| M4 | (a) C true, X unsure, O1 absent, O2 to O6 false: refers on X with `cite(eu_reg_2024_1772_art_9_5_b)` and PAIRS in key order. (b) C unsure, threshold met: refers on C with `cite(eu_reg_2024_1772_art_6)`. |

#### Reporting steps

- not_major gives `[]`;
- major gives the four steps in exact order;
- an indeterminate status is passed through unchanged;
- a referral is passed through with the same PAIRS;
- K true gives the four steps.

#### Client information

| Limb | Cases |
|---|---|
| C1 | CL false with C unsure. |
| C2 | CL unsure with C false. |
| C3 | CL absent with C absent: names CL. |
| C4 | CL true, C absent: names C. |
| C5 | CL true, C unsure, threshold met: refers on C; PAIRS include CL. |
| C6 | major, CL unsure: refers on CL. |
| C7 | K true, CL true: `inform_clients`, citations exactly `[cite(eu_reg_2022_2554_art_19_3)]`. |

#### Initial notification timeliness

Each row gives (HoursToClassification, HoursToSubmission, HoursSinceAwareness) and the result.

| Counts | Result | Why |
|---|---|---|
| (2, 4, 6) | `on_time` | — |
| (2, 5, 7), WI absent | `indeterminate([initial_notification_weekend_extension])` | — |
| (2, 5, 7), WI false | `late(hour_limit)` | — |
| (2, 5, 7), WI true | `on_time` | — |
| (22, 3, 25), WI false | `late` | Q2: the 24h limit cuts the four hours short |
| (24, 3, 27), WI false | `late` | 24 is not > 24 |
| (25, 4, 29) | `on_time` | Art 5(2) lifts the 24h limit |
| (20, 4, 24) | `on_time` | boundary |

#### Intermediate report timeliness

- 72 gives `on_time`.
- 73 with WR absent, true and false gives indeterminate, on_time and late respectively.
- WI is never read: a profile with only WI present still asks for WR.

#### Input check

- duplicate with equal values gives `duplicate_key` only;
- `unsure` on a fact key gives `wrong_type`;
- an unknown key repeated gives one `unknown_key`;
- a non-atom key `42` gives `unknown_key(42)`;
- an unbound value gives `wrong_type`;
- an unbound profile, a partial list, and `[foo]` each give `[wrong_type(profile)]`;
- `[wrong_type(profile)]` followed by argument problems for `initial_notification_timeliness` with bad counts (-1, 1.5, unbound);
- absent K is never a problem.

#### Elapsed-hours helper

- 4h00m gives 4;
- 4h10m gives 5;
- 72h00m01s gives 73.

### 6.5 Predicates this slice must SHARE (kernel.clausal)

NONE. This is the only determination slice. Every table, constant and ladder above lives in `dora_incident_reporting.clausal`. `kernel.clausal` keeps its scaffold floor unchanged.

`citations.clausal` and `parameters.clausal` carry the citation vocabulary and parameter metadata as scaffolded, filled with the keys of section 3 and the constants of 6.1 by reference only. They do not re-declare constants. The facade modules (`queries.clausal`, `fixtures.clausal`, package facade) import from the slice.
