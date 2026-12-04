# SIGNATURE — ae/adgm_dpr_breach_notification

## Public query surface

The package facade answers the eligibility question (query type #2). It asks whether a breach notification duty arises for one actor and one breach. The call is:

`decide_adgm_dpr_breach_notification(Profile, adgm_dpr_breach_notification_verdict(Status, Citations))`

`adgm_dpr_breach_notification_status(Profile, Status)` projects only the status.

How the verdict is built:

- Status is computed from the RESULT of the order's ladder query adgm_breach_notifications_due/3. It is never computed from a separate checklist aggregation, so the facade cannot diverge from THE LIMBS.
- Citations is that query's CITATIONS.
- `adgm_dpr_breach_notification_checklist(Profile, Checklist)` gives the cited justification checklist (query type #7). Every item is item(RequirementId, Status, cite(Key)).
- `adgm_dpr_breach_notification_what_if(Profile, Key, Value, Status)` re-decides after one override.

The five contract queries and the input check are public with exactly the arities of INTERFACE - THE CALLED CONTRACT. The two period-end queries and the timing query serve query type #15.

Profile and figures:

- PROFILE is an attribute list [attribute(Key, Value), ...] over the eighteen keys below.
- No figure is imported. All statutory figures are owned by the slice, which is the only determination.

Guarantees:

- **Totality.** Every public predicate yields exactly ONE solution for every input term, including malformed, unbound and partial terms. None fails and none raises.
- **Determinism.** There are no duplicate solutions, because every ladder is written as clauses with pairwise disjoint guards. There is no cut, no if-then-else and no once/1.

## Verdict STATUS atoms (replace the scaffold placeholders required / permitted / not_applicable)

| Status atom | When (RESULT of adgm_breach_notifications_due/3) |
|---|---|
| `duties_arise` | duties_due(List): positive label |
| `no_duty_arises` | none_required: negative label |
| `outside_regulations` | needs_legal_review(not_governed_here(_), _) |
| `referred_for_legal_review` | needs_legal_review(open_textured(_, _), _) |
| `awaiting_facts` | indeterminate([Key]): indeterminate label |
| `profile_rejected` | input_problems(Problems) |

The eligibility labels are `labels(duties_arise, awaiting_facts, no_duty_arises)`.

No bare atom `indeterminate` is ever written. This avoids the atom-shadowing trap beside indeterminate/1.

## Result constructors (exported, never called as queries)

duties_due/1, timing_met/1, timing_not_met/1, missing_item/1, period_end/2, drafters_reading/1, indeterminate/1, needs_legal_review/2, open_textured/2, not_governed_here/1, input_problems/1, unknown_key/1, wrong_type/1, duplicate_key/1, inputs_relied_on/1, provenance/2. The facade adds adgm_dpr_breach_notification_verdict/2.

**Final atoms**

- Duty atoms, in scored order: processor_notifies_controller, controller_notifies_commissioner, controller_documents_breach, controller_communicates_to_data_subject, public_communication_instead.
- Timing atoms: within_72_hours, later_than_72_hours_with_reasons.
- Failure atoms, in scored order: undue_delay, later_than_72_hours_although_feasible, no_reasons_for_delay.
- Item atoms: item_a_nature_of_breach, item_b_contact_point, item_c_likely_consequences, item_d_measures_taken_or_proposed.
- Other: none_required, complete, and drafters_reading(start_of_hour).

**The five legal duty lists** (exactly these)

1. [processor_notifies_controller]
2. [controller_documents_breach]
3. [controller_notifies_commissioner, controller_documents_breach]
4. [controller_notifies_commissioner, controller_documents_breach, controller_communicates_to_data_subject]
5. [controller_notifies_commissioner, controller_documents_breach, public_communication_instead]

## Profile keys (eighteen, in input_contract order; bare values only)

| # | Key | Type word | Values | Read by |
|---|---|---|---|---|
| 1 | processing_within_material_scope | judgement | true / false / unsure | notifications_due (SM) |
| 2 | processing_for_personal_household_or_criminal_law_purposes | judgement | true / false / unsure | notifications_due (SX) |
| 3 | processing_in_context_of_adgm_establishment | judgement | true / false / unsure | notifications_due (SE) |
| 4 | personal_data_breach | judgement | true / false / unsure | notifications_due (B) |
| 5 | actor_role | enum | controller / processor | notifications_due (R) |
| 6 | breach_unlikely_to_result_in_risk | judgement | true / false / unsure | notifications_due (UR) |
| 7 | breach_likely_to_result_in_high_risk | judgement | true / false / unsure | notifications_due (HR) |
| 8 | protection_measures_applied_to_affected_data | judgement | true / false / unsure | notifications_due (EA) |
| 9 | subsequent_measures_make_high_risk_unlikely | judgement | true / false / unsure | notifications_due (EB) |
| 10 | communication_involves_disproportionate_effort | judgement | true / false / unsure | notifications_due (EC) |
| 11 | notified_without_undue_delay | judgement | true / false / unsure | commissioner_timing (UD) |
| 12 | hours_from_awareness_to_notification | non_negative_integer | integer 0..100000 (ADDED CHECK) | commissioner_timing (H) |
| 13 | notification_within_72_hours_feasible | judgement | true / false / unsure | commissioner_timing (FE) |
| 14 | notification_accompanied_by_reasons_for_delay | boolean | true / false | commissioner_timing (RS) |
| 15 | notification_describes_nature_of_breach | boolean | true / false | notice_content (IA) |
| 16 | notification_gives_contact_point | boolean | true / false | notice_content (IB) |
| 17 | notification_describes_likely_consequences | boolean | true / false | notice_content (IC) |
| 18 | notification_describes_measures | boolean | true / false | notice_content (ID) |

There is no date key and no money key. The only numeric key already carries its unit, hours.

### Period-end arguments (not profile keys)

**awareness_date** (AWARE; type word date)

- A ground date(Year, Month, Day) of three bare integers naming a real Gregorian day.
- Year runs from 1 to 9999, both ends.
- ADDED CHECK: 29, 30 and 31 December 9999 are refused.

**awareness_hour** (AWARENESS_HOUR; type word non_negative_integer)

- A bare integer from 0 to 23, both ends. Above 23 is refused by the ADDED CHECK.

## Citation-key atoms (canonical lexicon scheme; never shortened)

Load-bearing keys (used in an answer):

- **Scope:** adgm_dpr_2021_s_2_1, adgm_dpr_2021_s_2_2, adgm_dpr_2021_s_2_2_a, adgm_dpr_2021_s_2_2_b, adgm_dpr_2021_s_3_1
- **Definition:** adgm_dpr_2021_s_62_1_def_personaldatabreach
- **Section 32:** adgm_dpr_2021_s_32_1, adgm_dpr_2021_s_32_2, adgm_dpr_2021_s_32_3, adgm_dpr_2021_s_32_3_a, adgm_dpr_2021_s_32_3_b, adgm_dpr_2021_s_32_3_c, adgm_dpr_2021_s_32_3_d, adgm_dpr_2021_s_32_4, adgm_dpr_2021_s_32_5
- **Section 33:** adgm_dpr_2021_s_33_1, adgm_dpr_2021_s_33_3, adgm_dpr_2021_s_33_3_a, adgm_dpr_2021_s_33_3_b, adgm_dpr_2021_s_33_3_c

Deferred rows (in citation_vocabulary, marked deferred, never in an answer):

- **Headings:** adgm_dpr_2021_s_2, adgm_dpr_2021_s_3, adgm_dpr_2021_s_32, adgm_dpr_2021_s_33
- **Gaps:** adgm_dpr_2021_s_3_2, adgm_dpr_2021_s_3_3, adgm_dpr_2021_s_3_4, adgm_dpr_2021_s_33_2, adgm_dpr_2021_s_33_4, adgm_dpr_2021_s_64_2
- **Definitions:** adgm_dpr_2021_s_62_1_def_commissionerofdataprotection, adgm_dpr_2021_s_62_1_def_controller, adgm_dpr_2021_s_62_1_def_dataprotectionofficer, adgm_dpr_2021_s_62_1_def_datasubject, adgm_dpr_2021_s_62_1_def_personaldata, adgm_dpr_2021_s_62_1_def_processing, adgm_dpr_2021_s_62_1_def_processor

Each key maps to its pinned unit, for example adgm_dpr_2021_s_32_3_a to adgm-dpr-2021#s32_3_a.

## Public predicates

**Contract queries**

- `adgm_breach_notifications_due(Profile, Result, Citations)`: which duties of ss 32 and 33 the one actor has for the one breach. Result is a duties_due list, none_required or a status. Cites ss 2(1), 2(2), 3(1), 32(1), 32(2), 32(5), 33(1), 33(3) and the s 62(1) definition of Personal Data Breach.
- `adgm_breach_commissioner_timing(Profile, Result, Citations)`: whether a Controller's notification to the Commissioner met the time requirements. Result is timing_met(How), timing_not_met(Failures) or a status. Every final Result has Citations [cite(adgm_dpr_2021_s_32_1)].
- `adgm_breach_notice_content(Profile, Result, Citations)`: complete, or missing_item(Item) for the first missing item, or a status. Cites s 32(3), s 32(3)(a) to (d) and s 32(4).
- `adgm_dpr_breach_notification_input_problems(Profile, Problems)`: the input check. Problems is [] or a list in scored order. Checks the typed input_contract.
- `adgm_breach_commissioner_period_end(Aware, AwarenessHour, PeriodEnd)`: the book's own legal 72-hour mark, period_end(date(Y, M, D), EndHour), or input_problems(Problems). Cites s 32(1) and RULINGS ruling 6. It has no Citations output.
- `notification_period_end_other_reading(Aware, AwarenessHour, Reading, PeriodEnd)`: the start-of-hour end, one hour earlier. Reading is always drafters_reading(start_of_hour). Cites s 32(1) by reading (18). It has no Citations output.

**Facade (scaffold names kept)**

- `decide_adgm_dpr_breach_notification(Profile, Verdict)`: the facade verdict adgm_dpr_breach_notification_verdict(Status, Citations), from adgm_breach_notifications_due/3, eligibility #2. Cites as the underlying Result.
- `adgm_dpr_breach_notification_status(Profile, Status)`: the facade status alone, one of the six status atoms.
- `adgm_dpr_breach_notification_checklist(Profile, Checklist)`: a cited justification checklist of item(RequirementId, Status, cite(Key)) items built with eval_requirements/4, justification #7. Each item cites its own section.
- `adgm_dpr_breach_notification_what_if(Profile, Key, Value, Status)`: replaces or adds attribute(Key, Value) and re-decides the status.
- `adgm_dpr_breach_notification_fixture(Name, Profile)`: the named fixture profiles (scaffold fixture predicate, name kept). See fixtures below.

## Planned reuse (manifest uses:)

**formalize_lib**

- Profile access: profile_get/3, profile_has/2, profile_lacks/2, profile_set/3, attribute/2.
- Checklist: check_tri/4 and check_tri_neg/4 (the latter for processing_for_personal_household_or_criminal_law_purposes and breach_unlikely_to_result_in_risk, the negative-polarity items).
- eval_requirements/4, item/3, unknown/1, unmet/1, and the vocabulary atom met.
- Hand-rolled clones of these are linted (C15, R1), so none is written.

**library(datetime)** (native date/time, the domain axis)

- timedelta/3 and date_add/3 for the calendar-day arithmetic.
- date/4 to construct the native date object from the validated date(Y, M, D) input and to read Y, M and D back for the output term.
- Bounded inputs only, because these predicates run forward only. The ADDED CHECK refuses 29 to 31 December 9999 before date_add/3 is ever called, so no overflow or raise can happen.
- If reading back through date/4 proves unsupported in P2, the fallback is kit/deadline_lib next_day/2 applied N times. That is still kit arithmetic, not a hand day count.

**kit/deadline_lib**

- month_last_day/3 for the Gregorian validity check of awareness_date, including the leap-year rule.
- deadline/4 is not used: it counts days, and this period is counted in hours.

**kit/query_combinators**

- what_if/5, with the closure adgm_dpr_breach_notification_status, for the facade what_if/4.
- If its override does not take attribute lists, the facade overrides with formalize_lib profile_set/3 and calls the status directly.

**validate_props** (tests)

- run_props/1, prop_totality/3, prop_determinism/3, prop_citation_complete/3, prop_boundary_coverage/2, prop_missing_key_coverage/3, prop_consistency/4, bad_citation/1.

**list_item/3** (built-in)

- Not needed. No positional access is planned.

**Not used, with the reason**

- kit.compliance_lib: deontic family, but the order's ladder fixes its own precedence and output shapes. A modality lattice would add solutions and shapes the contract forbids.

## Package layout (unchanged; roles)

The build order is kernel, citations, parameters, adgm_dpr_breach_notification, queries, fixtures, package facade.

- **kernel.clausal.** The shared floor. Generic value-type vocabulary only:
  - `judgement_value/1` (true, false, unsure);
  - `boolean_value/1` (true, false);
  - `identical_member/2`, membership by ==, used so that unbound keys are never unified.

  These are shared by the slice's input check and by the fixtures and validate_props generators. No legal rule lives here.
- **citations.clausal.** citation_vocabulary: every key listed above, with its pinned unit and a deferred marker for the deferred rows.
- **parameters.clausal.** Holds no figure. The slice owns its values, as the slice rule requires. The file stays as a thin pass-through so the layout is unchanged.
- **adgm_dpr_breach_notification.clausal.** The one determination slice (below).
- **queries.clausal.** Re-exports the five contract queries and the input check under their contract names.
- **fixtures.clausal.** Named profiles and period-end argument pairs with expected answers.
- **Package facade.** The decide, status, checklist, what_if and fixture predicates.

## Slice: adgm_dpr_breach_notification.clausal

### Statutory VALUE facts owned (declared once with constant_value, read with #Name)

| Constant | Value | Source |
|---|---|---|
| commissioner_notification_mark_hours | 72 | s 32(1) |
| hours_per_day | 24 | Clock fact used to derive the mark |
| hours_from_awareness_maximum | 100000 | ADDED CHECK on key 12 |
| awareness_hour_maximum | 23 | ADDED CHECK on awareness_hour |
| earliest_awareness_year | 1 | Date representation |
| latest_awareness_year | 9999 | Date representation |

The mark's day count is derived arithmetic: MarkDays is #commissioner_notification_mark_hours // #hours_per_day, which gives 3.

### Rules / requirements

**Key classification.** After the input check passes, each read key is classified as absent or value(V) via profile_get/3 and profile_lacks/2. The check guarantees no duplicates, so each lookup has at most one solution. Every ladder then matches its clauses on the classified tuple, with pairwise disjoint guards.

**Step (0), all three profile queries.** A non-empty Problems gives Result input_problems(Problems) and Citations [].

#### adgm_breach_notifications_due/3

Names: SM, SX, SE are the scope keys, in that order. B is the breach, R the role, UR the risk exception, HR the high risk, and EA, EB, EC the three s 33(3) conditions.

- Out values: SM false, SX true, SE false.
- In values: SM true, SX false, SE true.
- EARLY-UNSURE is the first of SM, SX, SE, B that is unsure.
- 'Not true' means absent, false or unsure.

Steps, first match decides:

1. Scope. Let K be the first scope key, in order, that is absent or has its out value.
   - (1a) K is out and every earlier scope key is in. Result needs_legal_review(not_governed_here(Cites), [inputs_relied_on([K-V])]) with Citations []. Cites are:
     - SM: [cite(adgm_dpr_2021_s_2_1)];
     - SX: [cite(adgm_dpr_2021_s_2_2), cite(adgm_dpr_2021_s_2_2_a), cite(adgm_dpr_2021_s_2_2_b)];
     - SE: [cite(adgm_dpr_2021_s_3_1)].
   - (1b) K is absent. Result indeterminate([K]).
   - (1c) K is out but an earlier scope key is unsure. Refer the first unsure scope key as open_textured.
2. B false.
   - (2a) Every scope key is in. Result none_required, with Citations [def_personaldatabreach, s_32_1, s_32_2, s_33_1].
   - (2b) Otherwise, refer EARLY-UNSURE.
3. B absent: indeterminate([personal_data_breach]).
4. R absent: indeterminate([actor_role]).
5. R is processor.
   - (5a) EARLY-UNSURE exists: refer it.
   - (5b) Otherwise duties_due([processor_notifies_controller]) with Citations [s_32_2].
   - UR, HR, EA, EB and EC are never read for a processor.
6. R is controller.
   - (6a) UR absent: indeterminate.
   - (6b) UR true and EARLY-UNSURE exists: refer EARLY-UNSURE.
   - (6c) UR true: duties_due([controller_documents_breach]) with Citations [s_32_1, s_32_5].
   - (6d) HR absent, EA not true and EB not true: indeterminate([breach_likely_to_result_in_high_risk]).
   - (6e) HR true or unsure, EA absent, EB not true: indeterminate([protection_measures_applied_to_affected_data]).
   - (6f) HR true or unsure, EB absent, EA not true: indeterminate([subsequent_measures_make_high_risk_unlikely]).
   - (6g) HR true or unsure, EC absent, EA not true and EB not true: indeterminate([communication_involves_disproportionate_effort]).
   - (6h) EARLY-UNSURE exists: refer it.
   - (6i) UR unsure: refer UR.
   - (6j) HR unsure, EA not true and EB not true: refer HR.
   - (6k) HR true, EA unsure, EB not true: refer EA.
   - (6l) HR true, EA false, EB unsure: refer EB.
   - (6m) HR true, EA false, EB false, EC unsure: refer EC.
   - (6n) Otherwise, which means UR is false:
     - HR true, EA false, EB false, EC true: three-duty list ending public_communication_instead, with Citations [s_32_1, s_32_5, s_33_1, s_33_3, s_33_3_c].
     - HR true, EA false, EB false, EC false: three-duty list ending controller_communicates_to_data_subject, with Citations [s_32_1, s_32_5, s_33_1].
     - Every other case: [controller_notifies_commissioner, controller_documents_breach], with Citations [s_32_1, s_32_5].

**Referral shape.** needs_legal_review(open_textured(Key, cite(C)), [inputs_relied_on([Key-unsure])]) with Citations []. The citation C for each key:

| Key | Citation |
|---|---|
| SM | s_2_1 |
| SX | s_2_2 |
| SE | s_3_1 |
| B | s_62_1_def_personaldatabreach |
| UR | s_32_1 |
| HR | s_33_1 |
| EA | s_33_3_a |
| EB | s_33_3_b |
| EC | s_33_3_c |
| UD | s_32_1 |
| FE | s_32_1 |

#### adgm_breach_commissioner_timing/3

Names: UD is notified_without_undue_delay, H the hours, FE feasibility, RS reasons. H is compared to the 72-hour figure inclusively: H =< #commissioner_notification_mark_hours is within 72 hours.

1. UD absent: indeterminate([notified_without_undue_delay]).
2. H absent.
   - (2a) UD false, FE false and RS true: timing_not_met([undue_delay]).
   - (2b) Otherwise: indeterminate([hours_from_awareness_to_notification]).
3. H =< 72.
   - (3a) UD unsure: refer UD.
   - (3b) UD true: timing_met(within_72_hours).
   - (3c) UD false: timing_not_met([undue_delay]).
4. H >= 73.
   - (4a) FE absent: indeterminate.
   - (4b) RS absent: indeterminate.
   - (4c) UD unsure: refer UD.
   - (4d) FE unsure: refer FE.
   - (4e) UD true, FE false, RS true: timing_met(later_than_72_hours_with_reasons).
   - (4f) Otherwise: timing_not_met(Failures). Failures lists, in order, undue_delay if UD is false, later_than_72_hours_although_feasible if FE is true, and no_reasons_for_delay if RS is false. It is never empty, because (4e) is the only case with no failure.

Every final Result has Citations [cite(adgm_dpr_2021_s_32_1)].

#### adgm_breach_notice_content/3

The items are walked in text order a, b, c, d, skipping each true item.

- The first false item gives missing_item(Item), with Citations [s_32_3, s_32_3_X] where X is the item letter.
- The first absent item gives indeterminate([Key]).
- If all four items are true, the Result is complete, with Citations [s_32_3, s_32_3_a, s_32_3_b, s_32_3_c, s_32_3_d, s_32_4].
- The query never refers.

#### adgm_dpr_breach_notification_input_problems/2

**Not an attribute list.** The profile gets [wrong_type(profile)] alone if it is:

- unbound;
- a partial list;
- a list with an unbound element;
- a list with any element that is not attribute(_, _);
- not a list at all.

**Contract keys.** Otherwise, for each contract key in contract order:

- duplicate_key(Key) if it occurs more than once, checked by ==. The value is not read.
- Else wrong_type(Key) if its single value is outside its type. An unbound value counts as outside its type. For the hours key the value must be an integer with 0 =< V =< #hours_from_awareness_maximum.

**Unknown keys.** Then unknown_key(Key) is added once for each distinct key outside the eighteen, in order of first occurrence. Distinctness is by ==: two distinct variables are two keys, and the same variable twice is one key.

- An unknown key is reported as given, so an unbound variable stays unbound.
- A non-atom key is an unknown key.
- An unknown key's value is never checked.

The check never fails and never raises.

#### Period-end argument check (local `awareness_date_problems/2`, `awareness_hour_problems/2`)

**awareness_date is good** when every one of these holds:

- ground/1;
- a date/3 compound of integers;
- #earliest_awareness_year =< Y =< #latest_awareness_year;
- 1 =< M =< 12;
- 1 =< D =< LastDay, with LastDay from month_last_day/3;
- not (Y = #latest_awareness_year, M = 12, D >= 29).

Otherwise the problem is wrong_type(awareness_date).

**awareness_hour is good** when it is an integer with 0 =< H =< #awareness_hour_maximum. Otherwise the problem is wrong_type(awareness_hour).

Problems lists the date problem, then the hour problem.

#### adgm_breach_commissioner_period_end/3

- (0) Non-empty Problems gives input_problems(Problems).
- (1) Otherwise period_end(date(Y2, M2, D2), AwarenessHour + 1), where date(Y2, M2, D2) is Aware plus MarkDays (3) days, by date/4, timedelta(MarkDays, 0, Span) and date_add/3.

#### notification_period_end_other_reading/4

Reading is drafters_reading(start_of_hour), folded into every clause head.

- (0) Same check and refusal as the own end, at every hour.
- (1) Hours 1 to 23: period_end(Aware + 3 days, AwarenessHour).
- (2) Hour 0: period_end(Aware + 2 days, #hours_per_day).

#### Facade checklist requirements

The facade checklist uses requirement(RequirementId, Profile, Status, Citation). The requirement head puts RequirementId first, then Profile, Status and Citation, which is the order assess/6 calls it in.

Rows for every actor:

| Requirement id | Check | Key | Citation |
|---|---|---|---|
| processing_within_material_scope | check_tri | SM | s_2_1 |
| processing_not_personal_household_or_criminal_law | check_tri_neg | SX | s_2_2 |
| processing_in_adgm_establishment_context | check_tri | SE | s_3_1 |
| personal_data_breach_occurred | check_tri | B | def_personaldatabreach |

Controllers get these further rows:

| Requirement id | Check | Key | Citation |
|---|---|---|---|
| risk_to_rights_not_excluded | check_tri_neg | UR | s_32_1 |
| high_risk_to_rights_likely | check_tri | HR | s_33_1 |
| protection_measures_applied | check_tri | EA | s_33_3_a |
| subsequent_measures_taken | check_tri | EB | s_33_3_b |
| disproportionate_effort | check_tri | EC | s_33_3_c |

The checklist explains the verdict and never sets the status. A consistency property checks that the status is awaiting_facts exactly when the Result is indeterminate.

### Verdict atoms of the slice

- duties_due/1 with the five lists;
- none_required, timing_met/1, timing_not_met/1, missing_item/1, complete, period_end/2, drafters_reading/1;
- the statuses indeterminate/1, needs_legal_review/2 and input_problems/1.

All ground outputs are folded into clause heads (C17), one clause per disjoint route.

### Predicates SHARED with another slice (kernel.clausal)

None. This is the only determination slice, so nothing legal is shared. kernel.clausal keeps only judgement_value/1, boolean_value/1 and identical_member/2, which are generic value-type helpers also used by fixtures and test generators.

## Worked expectations (fixtures and boundary tests)

**Own end** (adgm_breach_commissioner_period_end)

| Aware | Hour | PeriodEnd |
|---|---|---|
| date(2026, 12, 1) | 10 | period_end(date(2026, 12, 4), 11) |
| date(2026, 12, 1) | 0 | period_end(date(2026, 12, 4), 1) |
| date(2026, 12, 1) | 23 | period_end(date(2026, 12, 4), 24) |
| date(2024, 2, 27) | 5 | period_end(date(2024, 3, 1), 6) — leap year |
| date(2023, 2, 27) | 5 | period_end(date(2023, 3, 2), 6) |
| date(2025, 12, 30) | 8 | period_end(date(2026, 1, 2), 9) — year end |
| date(9999, 12, 28) | 23 | period_end(date(9999, 12, 31), 24) |
| date(9999, 12, 29) | any | input_problems([wrong_type(awareness_date)]) |
| date(2025, 2, 29) | 24 | input_problems([wrong_type(awareness_date), wrong_type(awareness_hour)]) |

**Other reading** (notification_period_end_other_reading)

| Aware | Hour | PeriodEnd |
|---|---|---|
| date(2026, 12, 1) | 10 | period_end(date(2026, 12, 4), 10) |
| date(2026, 12, 1) | 0 | period_end(date(2026, 12, 3), 24) |
| date(1, 1, 1) | 0 | period_end(date(1, 1, 3), 24) |
| date(9999, 12, 29) | 0 | input_problems([wrong_type(awareness_date)]) |

**Timing** (adgm_breach_commissioner_timing)

| UD | H | FE | RS | Result |
|---|---|---|---|---|
| true | 72 | — | — | timing_met(within_72_hours) |
| true | 73 | false | true | timing_met(later_than_72_hours_with_reasons) |
| false | 73 | true | false | timing_not_met([undue_delay, later_than_72_hours_although_feasible, no_reasons_for_delay]) |

## Totality / determinism and test modes

The seven test modes, as manifest v2:

- per-rule unit tests;
- boundary tests: 72 against 73, hours 0, 23 and 24, the 9999 tail, leap days;
- missing-key coverage, with one key named per the behind test;
- referral tests, one per open_textured row and per not_governed_here row;
- input-check tests: duplicates, unbound keys and values, partial lists, the hours cap;
- determinism tests: findall plus length 1 for every query;
- citation completeness: every cite key is in citation_vocabulary, and bad_citation/1 is empty.

Every negative test (test(Name, fail)) is paired with a positive test over the same case.
