# SIGNATURE — eu/nis2_incident_reporting

## Public query surface

The public surface is:
- the four contract queries `incident_significance/3`, `incident_reporting_steps/2`, `incident_reporting_steps_settled/3` and `reporting_step_timeliness/4`;
- the input check `nis2_incident_reporting_input_problems/2`;
- the scaffold facade (`decide_nis2_incident_reporting/2`, `nis2_incident_reporting_status/2`, `nis2_incident_reporting_checklist/2`, `nis2_incident_reporting_what_if/4`) and the fixtures.

The facade serves query type **#2 eligibility**: a significance verdict with a cited checklist. It delegates the verdict to `incident_significance/3`. Query type **#15 deadline** is served by `incident_reporting_steps/2` (when each step must happen by), `incident_reporting_steps_settled/3`, and `reporting_step_timeliness/4` (whether a step was on time, and the consequence `late(hour_limit)` or `late(without_undue_delay)`).

Every query is TOTAL and DETERMINISTIC: exactly one solution per call. Clauses are disjoint, with no cut, no `->` and no `once/1`.

## Verdict STATUS atoms (replacing the placeholder satisfied / not_satisfied)

- `incident_significance/3` and the facade STATUS:
  - final atoms: `significant`, `not_significant`;
  - non-final compounds: `indeterminate([KEY])`, `needs_legal_review(open_textured(KEY, cite(CITE)), [inputs_relied_on(PAIRS)])`, `input_problems(PROBLEMS)`.
- `incident_reporting_steps/2` and `incident_reporting_steps_settled/3` STEPS: a list of `step_due(STEP, LIMIT, cite(KEY))`, the list `[]`, or one of the three compounds alone.
  - STEP atoms: `early_warning`, `incident_notification`, `intermediate_report`, `final_report`, `progress_report`, `final_report_after_handling`.
  - LIMIT terms: `hours_after_awareness(24)`, `hours_after_awareness(72)`, `on_request_of_csirt_or_competent_authority`, `months_after_notification(1)`, `at_final_report_due`, `months_after_handling(1)`.
- `reporting_step_timeliness/4` RESULT: `on_time`, `late(hour_limit)`, `late(without_undue_delay)`, or one of the three compounds.
- The bare atom `indeterminate` is NEVER written.
- Problem terms: `duplicate_key(KEY)`, `wrong_type(KEY)`, `unknown_key(KEY)`, `wrong_type(profile)`, `wrong_type(step)`, `wrong_type(hours_elapsed)`.
- Result constructors (exported, never queried): `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`, `step_due/3`, `hours_after_awareness/1`, `months_after_notification/1`, `months_after_handling/1`, `late/1`.

## Profile keys (root_exports order = input_contract order)

PROFILE is `[attribute(KEY, VALUE), ...]`. It is read only with `profile_get/3`, `profile_has/2` and `profile_lacks/2`.

| # | Key | Type | Short name in THE LIMBS | Source |
|---|---|---|---|---|
| 1 | `severe_operational_disruption_or_financial_loss` | judgement: true / false / unsure | A | Art 23(3)(a) |
| 2 | `considerable_damage_to_other_persons` | judgement | B | Art 23(3)(b) |
| 3 | `trust_service_provider_incident_affects_trust_services` | crisp: true / false | TSP | Art 23(4) last sentence |
| 4 | `incident_ongoing_at_final_report_due` | crisp | ONG | Art 23(4)(e) |
| 5 | `early_warning_without_undue_delay` | judgement | EW | Art 23(4)(a) |
| 6 | `incident_notification_without_undue_delay` | judgement | IN | Art 23(4)(b) |
| 7 | `incident_classified_as_significant` | crisp, OPTIONAL | CLS | Art 23(3) |

Absent CLS is never a missing key. There are no numeric profile keys and no date keys. Hours arrive as the integer ARGUMENT `HoursElapsed`, not a profile key. The optional helper takes two native `datetime/7` values.

## Citation-key atoms (canonical lexicon; never shortened, never invented)

- `eu_dir_2022_2555_art_23_3`
- `eu_dir_2022_2555_art_23_3_a`
- `eu_dir_2022_2555_art_23_3_b`
- `eu_dir_2022_2555_art_23_4`
- `eu_dir_2022_2555_art_23_4_a`
- `eu_dir_2022_2555_art_23_4_b`
- `eu_dir_2022_2555_art_23_4_c`
- `eu_dir_2022_2555_art_23_4_d`
- `eu_dir_2022_2555_art_23_4_e`

All are declared in `citations.clausal` as `citation_vocabulary/1` facts.

## Public predicates

- `incident_significance(Profile, Status, Citations)`: Art 23(3) significance, following THE LIMBS steps (0) to (4). Citations is a set-like list of `cite/1`, and `[]` for every non-final Status. Cites `eu_dir_2022_2555_art_23_3`, `_3_a` and `_3_b`.
- `incident_reporting_steps(Profile, Steps)`: the steps due under Art 23(4) (a) to (e) and the last sentence, following steps (0) and (5) to (7). Steps is one ordered list, `[]`, or a status compound alone. Cites `eu_dir_2022_2555_art_23_4`, `_4_a` to `_4_e` and `_3_a` / `_3_b`.
- `incident_reporting_steps_settled(Profile, Steps, WaitingKeys)`: the steps that hold whatever an absent TSP or ONG turns out to be, following steps (S0) to (S2). WaitingKeys holds at most one key atom, and is `[]` beside any compound. Cites as `incident_reporting_steps/2`.
- `reporting_step_timeliness(Profile, Step, HoursElapsed, Result)`: timeliness of one early warning or incident notification against its hour limit and the without-undue-delay judgement, following steps (0), (8) and (9). It presupposes significance. Cites `eu_dir_2022_2555_art_23_4_a`, `_4_b` and `_4`.
- `nis2_incident_reporting_input_problems(Profile, Problems)`: THE INPUT CHECK. Returns the bare ordered list of problem terms, `[]` when the profile is well-formed. No citation (structural).
- `decide_nis2_incident_reporting(Profile, nis2_incident_reporting_verdict(Status, Citations))`: the facade #2 verdict, a single-clause delegation to `incident_significance(Profile, Status, Citations)`. Art 23(3).
- `nis2_incident_reporting_status(Profile, Status)`: projects Status from the facade verdict. Art 23(3).
- `nis2_incident_reporting_checklist(Profile, Checklist)`: the cited checklist for #2, built with `formalize_lib:eval_requirements/4` over the requirement ids `[severe_operational_disruption_or_financial_loss_limb, considerable_damage_to_other_persons_limb, recorded_classification_as_significant]`. Each is an `item(Id, Status, cite(KEY))` with Status `met`, `unmet(Reason)` or `unknown([Key])`. The checklist explains; the verdict comes from THE LIMBS, because the significance test is an OR and the assess/6 aggregation does not fit it. Cites Art 23(3), (3)(a) and (3)(b).
- `nis2_incident_reporting_what_if(Profile, Key, Value, Verdict)`: re-decides the profile with one key overridden, via `query_combinators:what_if/5`. The override uses a profile-replacing closure built on `formalize_lib:profile_set/3`, and the decide closure is `decide_nis2_incident_reporting`. Art 23(3).
- `nis2_incident_reporting_hours_elapsed(AwareDatetime, SubmittedDatetime, HoursElapsed)` (helper, not scored): the whole hours from becoming aware to submission, rounded UP (reading (4)). It uses `date_diff/3` and `timedelta/3` from `library(datetime)`. It fails when submission precedes awareness. Art 23(4)(a) and (b).
- Fixtures: `nis2_incident_reporting_fixture(Name, Profile)` and `nis2_incident_reporting_fixture_expect(Name, Query, Expected)`, defined in `fixtures.clausal`. Fixture names:
  - `limb_a_true_tsp_false_ongoing_true`
  - `limb_b_only_a_unsure`
  - `both_limbs_false`
  - `both_false_recorded_significant`
  - `recorded_false_beside_limb_true`
  - `a_unsure_b_false_tsp_absent`
  - `a_unsure_b_false_tsp_ong_present`
  - `significant_tsp_absent_ong_absent`
  - `notification_hour_25_tsp_absent`
  - `early_warning_hour_24_unsure`
  - `duplicate_and_unknown_key`
  - `profile_not_a_list`

## Planned reuse (manifest `uses:`)

- `formalize_lib`:
  - `profile_get/3`, `profile_has/2`, `profile_lacks/2` (all profile access);
  - `profile_set/3` (what-if override);
  - `eval_requirements/4` (checklist, avoiding the R1 lint);
  - `check_tri/4` (the met / unmet / unknown limb items of the checklist);
  - `attribute/2`, `item/3`, `unmet/1`, `unknown/1`;
  - `not_member/2` and `memberd/2` (input check: duplicate and unknown-key scan).
- `kit/query_combinators`: `what_if/5`.
- `library(datetime)`: `date_diff/3` and `timedelta/3`, for the hours helper only. Native datetime is used for all time logic, and dates are never hand-rolled.
- `validate_props` (tests): `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2` for the 24/25 and 72/73 boundaries, `prop_missing_key_coverage/3`, and `bad_citation/1`.
- NOT used:
  - `kit/compliance_lib`: no modality lattice is needed.
  - `currency_vocab`, `vat_category`, `country`: no money, VAT or country axis.

## Package layout (unchanged)

The chain is: `kernel` -> `citations` -> `parameters` -> `nis2_incident_reporting` -> `queries` -> `fixtures` -> package facade.
- `parameters.clausal` holds NO statutory figure; the figures live in the slice. It keeps only the metadata of the pinned text as informational facts read by no query:
  - `pinned_text(celex_32022L2555, oj_l_333, date(2022, 12, 27))`, written with the `date/4` constructor until `date/3` lands;
  - the raw sha256.
- `queries.clausal` re-exports the five contract predicates and the hours helper.
- The package facade holds the four facade predicates.
- Seven test modes; manifest v2.

## Slice: kernel.clausal (shared floor)

Kernel holds only what more than one file (slice, queries, facade, fixtures and tests) must share.
- `contract_key(Key, Type)` facts, in root_exports order, with Type `judgement` or `crisp`. Seven facts, as in the key table above.
- `contract_key_order(Keys)`: the seven keys as one list.
- `value_of_type(judgement, V)` and `value_of_type(crisp, V)`: membership in the closed value sets `[true, false, unsure]` and `[true, false]`. It is ground-checked, so an unbound value or one holding a variable is outside its type.
- `nis2_incident_reporting_input_problems(Profile, Problems)`: THE INPUT CHECK. Disjoint clauses:
  - (i) not an attribute list (unbound, partial list, non-list, a non-`attribute/2` element, or a non-ground key) gives `[wrong_type(profile)]`;
  - (ii) otherwise, for each contract key in order, `duplicate_key(K)` if it occurs at least twice, else `wrong_type(K)` if present with a value outside its type;
  - then `unknown_key(K)` for each key outside the seven, in first-occurrence order, deduplicated, value never read.
- `pairs_relied_on(Profile, Keys, Pairs)`: the `Key-Value` pairs of the given judgement keys that are present, in the order given (THE PAIRS RULE).

## Slice: nis2_incident_reporting.clausal (the one determination)

### Statutory VALUE facts owned here

```
:- constant_value(early_warning_limit_hours, 24).                          % Art 23(4)(a)
:- constant_value(incident_notification_limit_hours, 72).                  % Art 23(4)(b)
:- constant_value(trust_service_provider_notification_limit_hours, 24).    % Art 23(4) last sentence
:- constant_value(final_report_months_after_notification, 1).              % Art 23(4)(d)
:- constant_value(final_report_months_after_handling, 1).                  % Art 23(4)(e)
:- constant_value(seconds_per_hour, 3600).                                 % rounding helper, reading (4)
```

The figures are read with `#Name` in arithmetic and in LIMIT construction, for example `hours_after_awareness(#incident_notification_limit_hours)`. They are never inlined.

### Rules and requirements (disjoint clauses, verdict folded into heads, C17)

**Significance core.** `significance_route(Profile, Route)` is shared by the three significance-reading queries. Route is one of:
- `limb_true(a)`: A true;
- `limb_true(b)`: B true and A not true;
- `recorded_significant`: no limb true and CLS true;
- `missing(K)`: no limb true, CLS not true, K the first absent of A and B;
- `both_false`: A false, B false and CLS not true;
- `unsure(K)`: no limb true or absent, CLS not true, K the first unsure of A and B.

'CLS not true' covers both absent and false.

**Limb citations.** `limb_citation(severe_operational_disruption_or_financial_loss, eu_dir_2022_2555_art_23_3_a)` and `limb_citation(considerable_damage_to_other_persons, eu_dir_2022_2555_art_23_3_b)`.

**`incident_significance/3`** (steps (0) to (4)):
- input problems give `input_problems(Problems)` with Citations `[]`;
- `limb_true(a)` gives `significant` with `[cite(eu_dir_2022_2555_art_23_3_a)]`;
- `limb_true(b)` gives `significant` with `[cite(eu_dir_2022_2555_art_23_3_b)]`;
- `recorded_significant` gives `significant` with `[cite(eu_dir_2022_2555_art_23_3), cite(eu_dir_2022_2555_art_23_3_a), cite(eu_dir_2022_2555_art_23_3_b)]`;
- `missing(K)` gives `indeterminate([K])` with `[]`;
- `unsure(K)` gives `needs_legal_review(open_textured(K, cite(LimbCite)), [inputs_relied_on(Pairs over A, B)])` with `[]`;
- `both_false` gives `not_significant` with `[cite(eu_dir_2022_2555_art_23_3_a), cite(eu_dir_2022_2555_art_23_3_b)]`.

**`incident_reporting_steps/2`** (steps (5) to (7)):
- Significant routes:
  - first absent of TSP and ONG: `indeterminate([K])` (step (6c));
  - both present: the full step list (step (7)).
- `missing(K)`: `indeterminate([K])` (step (6)).
- `both_false`: `[]` (step (6a)).
- `unsure(K)` (step (6b)):
  - first absent of TSP and ONG: `indeterminate([that key])`;
  - both present: the `needs_legal_review` term as above.

**`full_step_list(Tsp, Ong, Steps)`** (step (7)): four ground clauses, one per TSP and ONG pair. The TSP value selects the incident notification term:
- TSP true: `hours_after_awareness(24)` with `cite(eu_dir_2022_2555_art_23_4)`;
- TSP false: `hours_after_awareness(72)` with `cite(eu_dir_2022_2555_art_23_4_b)`.

ONG true appends the progress report and the final report after handling, both citing `eu_dir_2022_2555_art_23_4_e`.

**`incident_reporting_steps_settled/3`** (steps (S0) to (S2)):
- (S0) input problems give `input_problems(P)` with WaitingKeys `[]`.
- (S1) non-significant routes give exactly the `incident_reporting_steps/2` answer with WaitingKeys `[]`.
- (S2) significant routes use `settled_step_list(TspState, OngState, Steps, WaitingKeys)`. Each state is `present(V)` or `absent`, giving nine disjoint clauses:
  - the early warning, intermediate report and final report are always listed;
  - the incident notification is listed only when TSP is present;
  - the point (e) pair is listed only when ONG is `present(true)`;
  - WaitingKeys is `[trust_service_provider_incident_affects_trust_services]` if TSP is absent, else `[incident_ongoing_at_final_report_due]` if ONG is absent, else `[]`.

**`reporting_step_timeliness/4`** (steps (0), (8), (9)):
- `Step` must be `early_warning` or `incident_notification`; `HoursElapsed` must be an integer >= 0. Their problems follow the profile problems.
- `early_warning`:
  - `HoursElapsed > #early_warning_limit_hours`: `late(hour_limit)`;
  - otherwise read EW by `undue_delay_result(Profile, early_warning_without_undue_delay, eu_dir_2022_2555_art_23_4_a, Result)`.
- `incident_notification`:
  - `> #incident_notification_limit_hours`: `late(hour_limit)`;
  - `> #trust_service_provider_notification_limit_hours` and `=< 72`: TSP absent gives `indeterminate([trust_service_provider_incident_affects_trust_services])`, TSP true gives `late(hour_limit)`, TSP false reads IN;
  - `=< 24`: read IN, with TSP not read.
- `undue_delay_result/4` maps the key value:
  - absent: `indeterminate([Key])`;
  - true: `on_time`;
  - false: `late(without_undue_delay)`;
  - unsure: `needs_legal_review(open_textured(Key, cite(Cite)), [inputs_relied_on([Key-unsure])])`.

**`nis2_incident_reporting_hours_elapsed/3`** (reading (4)):
- `date_diff(Submitted, Aware, Delta)`, then `timedelta(Days, Seconds, Delta)`;
- `TotalSeconds is Days * 86400 + Seconds`, with `TotalSeconds >= 0`;
- `HoursElapsed is (TotalSeconds + #seconds_per_hour - 1) // #seconds_per_hour`.

**Checklist requirements.** `requirement(RequirementId, Profile, Status, Citation)`, RequirementId first:
- `severe_operational_disruption_or_financial_loss_limb`: limb A via `check_tri/4`, citing `eu_dir_2022_2555_art_23_3_a`;
- `considerable_damage_to_other_persons_limb`: limb B via `check_tri/4`, citing `eu_dir_2022_2555_art_23_3_b`;
- `recorded_classification_as_significant`: CLS true gives `met`; CLS false gives `unmet(recorded_not_significant)`; CLS absent gives `unmet(not_recorded)`, never unknown, because absent CLS is not a missing key. Cites `eu_dir_2022_2555_art_23_3`.

### Verdict atoms of this slice

`significant`, `not_significant`, `on_time`, `late(hour_limit)`, `late(without_undue_delay)`, the six STEP atoms, the LIMIT terms, and the three status compounds.

### Shared with another slice

None beyond the kernel predicates listed above (`contract_key/2`, `contract_key_order/1`, `value_of_type/2`, `nis2_incident_reporting_input_problems/2`, `pairs_relied_on/3`). Everything else stays local to this slice.

## Tests (seven modes; outline)

1. **Unit, per rule.** One fixture per THE LIMBS step.
2. **Boundary.** Hour counts 24/25 and 72/73, with TSP true, false and absent.
3. **Totality and determinism.** `findall` length is 1 for every profile, enumerated over the full key space: 4^4 judgement × 3^3 crisp.
4. **Citation completeness.** Every `cite/1` is in `citation_vocabulary/1`.
5. **Missing-key coverage.** Every `indeterminate/1` names a needed key, and never CLS.
6. **Metamorphic, MH1 to MH3.** The settled list is a sub-list of every completion's list; CLS false equals CLS absent.
7. **Input check.** Duplicates, wrong types, unknown keys including non-atom ground keys, non-lists, partial lists and unbound keys.

Every negative test is paired with a positive one over the same case.
