# SIGNATURE — uk/uk_nis_regulations_incident_reporting

Public query surface. The three scored queries are `incident_significance/3`, `incident_reporting_steps/2` and `reporting_step_timeliness/4`, plus the input check `uk_nis_regulations_incident_reporting_input_problems/2`. The facade wraps them as `decide_uk_nis_regulations_incident_reporting(PROFILE, uk_nis_regulations_incident_reporting_verdict(STATUS, CITATIONS))` and `uk_nis_regulations_incident_reporting_status(PROFILE, STATUS)`. PROFILE is `[attribute(KEY, VALUE), ...]`, read only with `profile_get/3`. Every query is TOTAL (an answer for every input, including malformed ones, via `input_problems/1`) and DETERMINISTIC (exactly one solution: disjoint clause heads and guards, no `!`, no `->`, no `*->`). The only statutory figure, the 72-hour limit, is declared once in the slice (`:- constant_value(notification_hour_limit, 72).`) and read as `#notification_hour_limit`; it is never inlined and never re-declared elsewhere.

## 1. Verdict STATUS atoms (replace the scaffold `satisfied` / `not_satisfied`)

- `incident_significance/3` STATUS: `significant` | `not_significant` | `indeterminate([KEY])` | `needs_legal_review(open_textured(KEY, cite(CITE)), [inputs_relied_on(PAIRS)])` | `input_problems(PROBLEMS)`.
- `incident_reporting_steps/2` STEPS: `[]` | `[step_due(incident_notification, designated_competent_authority, hours_after_awareness(72), cite(uk_si_2018_506_reg_11_3_b_i))]` | `[step_due(incident_notification, information_commission, hours_after_awareness(72), cite(uk_si_2018_506_reg_12_6_a))]` | a status compound alone.
- `reporting_step_timeliness/4` RESULT: `on_time` | `late(hour_limit)` | `late(without_undue_delay)` | a status compound.
- The bare atom `indeterminate` is never written (atom-shadowing trap). `needs_legal_review` only with REASON `open_textured/2`.
- Result constructors (exported, never queried): `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`, `step_due/4`, `hours_after_awareness/1`, `late/1`.

## 2. Profile keys (six, all optional, in this order — root_exports and input_contract order)

| # | Key | Type | Values | Read by |
|---|---|---|---|---|
| 1 | `entity_class` | enumeration | `operator_of_essential_services`, `relevant_digital_service_provider` | all |
| 2 | `significant_impact_on_continuity_of_essential_service` | judgement | `true`, `false`, `unsure` | OES; steps with class absent |
| 3 | `substantial_impact_on_provision_of_digital_service` | judgement | `true`, `false`, `unsure` | RDSP; steps with class absent |
| 4 | `digital_service_provider_has_information_to_assess_impact` | crisp | `true`, `false` | RDSP steps; steps with class absent |
| 5 | `operator_notification_without_undue_delay` | judgement | `true`, `false`, `unsure` | OES timeliness; timeliness with class absent |
| 6 | `provider_notification_without_undue_delay` | judgement | `true`, `false`, `unsure` | RDSP timeliness; timeliness with class absent |

No numeric or date profile key: the hour count is the INPUT ARGUMENT `HoursElapsed` (non-negative integer, unit hours, no upper bound). Arguments: `Step` must be the atom `incident_notification`; `HoursElapsed` a non-negative integer. Absence is never a problem.

## 3. Citation-key atoms (canonical lexicon scheme, `_lexicon/citations.yaml`)

Output-bearing (appear in CITATIONS, `open_textured` or `step_due`):

- `uk_si_2018_506_reg_11_1` — OES duty to notify; OES referral citation.
- `uk_si_2018_506_reg_11_2` — OES significance factors.
- `uk_si_2018_506_reg_11_3_b_i` — OES 72-hour limit and undue delay; OES step and OES timeliness referral.
- `uk_si_2018_506_reg_12_3` — RDSP duty to notify; RDSP referral citation.
- `uk_si_2018_506_reg_12_7` — RDSP substantiality parameters.
- `uk_si_2018_506_reg_12_6_a` — RDSP 72-hour limit and undue delay; RDSP step and RDSP timeliness referral.

Provenance-only (checklist and unscored `provenance/2`): `uk_si_2018_506_reg_1_2`, `uk_si_2018_506_reg_1_3_d`, `uk_si_2018_506_reg_1_3_e`, `uk_si_2018_506_reg_11_12`, `uk_si_2018_506_reg_12_1`, `uk_si_2018_506_reg_12_4`.

All are declared in `citations.clausal` (`citation_vocabulary/1`); no other citation atom is written.

## 4. Public predicates (one line each)

- `incident_significance(Profile, Status, Citations)`: impact test for the stated class (limbs 0-3); CITATIONS set-like, `[]` for every non-final STATUS — reg 11(1), 11(2) / reg 12(3), 12(7).
- `incident_reporting_steps(Profile, Steps)`: the single due notification with recipient and 72-hour limit, `[]`, or a status compound (limbs 0, 4-6d) — reg 11(1), 11(3)(b)(i) / reg 12(3), 12(4), 12(6)(a).
- `reporting_step_timeliness(Profile, Step, HoursElapsed, Result)`: timeliness of a notification presupposed due (limbs 0, 7-9) — reg 11(3)(b)(i) / reg 12(6)(a).
- `uk_nis_regulations_incident_reporting_input_problems(Profile, Problems)`: bare PROBLEMS list in contract order — input_contract.
- `decide_uk_nis_regulations_incident_reporting(Profile, Verdict)`: `Verdict = uk_nis_regulations_incident_reporting_verdict(Status, Citations)` from `incident_significance/3` (query type #2) — reg 11(1) / reg 12(3).
- `uk_nis_regulations_incident_reporting_status(Profile, Status)`: STATUS of `incident_significance/3` alone — reg 11(1) / reg 12(3).
- `uk_nis_regulations_incident_reporting_checklist(Profile, Checklist)`: cited `item(RequirementId, Status, cite(Key))` list via `formalize_lib:eval_requirements/4` over `uk_nis_regulations_incident_reporting_requirement/4` — regs 1(3)(e), 11(1), 12(3), 12(4).
- `uk_nis_regulations_incident_reporting_what_if(Profile, Key, Value, Status)`: STATUS after overriding Key with Value, via `query_combinators:what_if/5` with closure `uk_nis_regulations_incident_reporting_status` — as the overridden rule.
- `uk_nis_regulations_incident_reporting_fixture(Name, Profile)`: named fixture profiles (fixtures.clausal) — see section 7.

## 5. Planned reuse (manifest `uses:`)

- `formalize_lib`: `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `eval_requirements/4`, `item/3`, `unmet/1`, `unknown/1`, `attribute/2`, `not_member/2`. Tri-state reads are explicit per value (true/false/unsure/absent clauses) because THE LIMBS need four outcomes, not `check_tri/4`'s three; this is not a clone of `check_tri` (no Kleene status is produced).
- `kit/query_combinators`: `what_if/5` (facade what_if).
- `validate_props`: `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2`, `prop_missing_key_coverage/3` (tests).
- `library(datetime)`: `datetime/7`, `date_diff/3`, `timedelta/3` — ONLY in the local unscored helper `uk_nis_regulations_incident_reporting_hours_elapsed(AwareDatetime, NotifiedDatetime, HoursElapsed)` that turns two native datetimes into whole hours rounded up (`(Days*86400 + Seconds + 3599) // 3600`, failing for a negative interval). Inputs bound first (forward-only). The scored queries take the integer.
- `kit/deadline_lib`: NOT used — its periods are whole days and on-or-before dates; the hour limit is an integer comparison.

## 6. Kernel (`kernel.clausal`) — shared floor only

Shared predicates (the only content of kernel): `uk_nis_regulations_incident_reporting_contract_key(Key, Type)` (the six keys, in order); `uk_nis_regulations_incident_reporting_value_has_type(Type, Value)` (enumeration / judgement / crisp membership, false for unbound); `uk_nis_regulations_incident_reporting_attribute_list(Profile)` (proper list of `attribute/2`, partial list and unbound fail, tested with `var/1` before unifying); key-collection helpers using `==` so that unbound-variable keys are distinct-by-identity. The input check itself lives in the slice (it is the per-rule input contract) but builds on these.

## 7. Slice: `uk_nis_regulations_incident_reporting.clausal`

### Value facts owned

- `:- constant_value(notification_hour_limit, 72).` — reg 11(3)(b)(i), reg 12(6)(a); same for both classes.
- `recipient_for_class(operator_of_essential_services, designated_competent_authority).` and `recipient_for_class(relevant_digital_service_provider, information_commission).` — reg 11(1) with 1(3)(d); reg 12(3).
- `step_citation_for_class(operator_of_essential_services, uk_si_2018_506_reg_11_3_b_i).`, `step_citation_for_class(relevant_digital_service_provider, uk_si_2018_506_reg_12_6_a).`
- `impact_key_for_class/2`: OES -> key 2, citations `[uk_si_2018_506_reg_11_1, uk_si_2018_506_reg_11_2]`, referral `uk_si_2018_506_reg_11_1`; RDSP -> key 3, citations `[uk_si_2018_506_reg_12_3, uk_si_2018_506_reg_12_7]`, referral `uk_si_2018_506_reg_12_3`.
- `delay_key_for_class/2`: OES -> `operator_notification_without_undue_delay`; RDSP -> `provider_notification_without_undue_delay`.

### Input check (limb 0)

1. Profile not an attribute list (unbound, partial, non-list, any element not `attribute(_, _)`): `[wrong_type(profile)]`.
2. Else for each contract key in order: occurs twice or more -> `duplicate_key(Key)` (values unread); occurs once with a value outside its type (unbound included) -> `wrong_type(Key)`; else nothing.
3. Then `unknown_key(Key)` per non-contract key (atom of another name, any term, or unbound variable), deduplicated with `==`, in first-occurrence order; its value is never checked.
4. `reporting_step_timeliness/4` appends `wrong_type(step)` (Step not the atom `incident_notification`, unbound included) then `wrong_type(hours_elapsed)` (not an integer >= 0, unbound included).
Non-empty PROBLEMS: significance -> `input_problems(Problems)`, `[]`; steps -> `input_problems(Problems)`; timeliness -> `input_problems(Problems)`.

### Rules / requirements (THE LIMBS, first matching step decides)

CL = entity_class, SO = key 2, SR = key 3, INF = key 4, WO = key 5, WR = key 6.

`incident_significance/3`:
- (1) CL absent -> `indeterminate([entity_class])`, `[]`.
- (2) OES: SO true -> `significant`, `[cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_2)]`; SO false -> `not_significant`, same; SO absent -> `indeterminate([significant_impact_on_continuity_of_essential_service])`, `[]`; SO unsure -> `needs_legal_review(open_textured(significant_impact_on_continuity_of_essential_service, cite(uk_si_2018_506_reg_11_1)), [inputs_relied_on([significant_impact_on_continuity_of_essential_service-unsure])])`, `[]`.
- (3) RDSP: same shape with SR and `[cite(uk_si_2018_506_reg_12_3), cite(uk_si_2018_506_reg_12_7)]`, referral `cite(uk_si_2018_506_reg_12_3)`.

`incident_reporting_steps/2`:
- (4) CL absent: SO false and (SR false or INF false) -> `[]` (one clause for SR false, one for SR not-false with INF false, so the disjunction yields once); otherwise `indeterminate([entity_class])`.
- (5) OES: SO true -> `[step_due(incident_notification, designated_competent_authority, hours_after_awareness(72), cite(uk_si_2018_506_reg_11_3_b_i))]`; SO false -> `[]`; SO absent -> `indeterminate([significant_impact_on_continuity_of_essential_service])`; SO unsure -> referral as (2).
- (6a) RDSP, SR false or INF false -> `[]` (two disjoint clauses: SR false; SR not false and INF false).
- (6b) else SR absent -> `indeterminate([substantial_impact_on_provision_of_digital_service])`; else INF absent (SR true or unsure) -> `indeterminate([digital_service_provider_has_information_to_assess_impact])`.
- (6c) else SR unsure, INF true -> referral on SR, `cite(uk_si_2018_506_reg_12_3)`, PAIRS `[substantial_impact_on_provision_of_digital_service-unsure]`.
- (6d) else SR true, INF true -> `[step_due(incident_notification, information_commission, hours_after_awareness(72), cite(uk_si_2018_506_reg_12_6_a))]`.

`reporting_step_timeliness/4` (impact keys and INF never read):
- (7) `HoursElapsed > #notification_hour_limit` -> `late(hour_limit)`.
- (8) `HoursElapsed =< #notification_hour_limit`, CL absent: WO true and WR true -> `on_time`; WO false and WR false -> `late(without_undue_delay)`; otherwise -> `indeterminate([entity_class])` (guarded by the negation of the two agreeing pairs).
- (9) within limit, CL present, W = `delay_key_for_class(CL)`, citation = `step_citation_for_class(CL)`: W true -> `on_time`; W false -> `late(without_undue_delay)`; W absent -> `indeterminate([W])`; W unsure -> `needs_legal_review(open_textured(W, cite(Citation)), [inputs_relied_on([W-unsure])])`.

PAIRS rule: the one present judgement key the query reads for CL, with value `unsure`; crisp and enumeration keys never appear. Optional trailing `provenance(Clause, Citations)` is unscored and omitted by default.

Checklist requirements (`uk_nis_regulations_incident_reporting_requirement(RequirementId, Profile, Status, Citation)`, RequirementId first; three disjoint clauses each: met / unmet / unknown): `entity_class_stated` (cite `uk_si_2018_506_reg_1_3_e`), `impact_test_met` (cite reg 11(1) or 12(3) by class), `information_condition_met` (RDSP only; cite `uk_si_2018_506_reg_12_4`; `met` with reason `inapplicable` for an OES).

### Verdict atoms of this slice

`significant`, `not_significant`, `on_time`, `late/1` with `hour_limit` | `without_undue_delay`, `step_due/4`, `[]`, and the shared status compounds.

### Predicates shared with another slice

None beyond the kernel helpers of section 6 (single slice). Nothing else goes in kernel.

## 8. Fixtures and tests (seven modes)

Fixtures (`uk_nis_regulations_incident_reporting_fixture/2`): `operator_significant`, `operator_not_significant`, `operator_impact_unsure`, `provider_substantial_with_information`, `provider_substantial_without_information`, `provider_unsure_information_absent`, `provider_unsure_with_information`, `class_absent_no_duty`, `class_absent_delay_agreeing`, `duplicate_key_profile`, `unknown_variable_key_profile`, `not_attribute_list`.

Test modes: (1) load; (2) per-limb unit tests, one per clause, collected with `findall` and `length(_, 1)` for COUNTING; (3) boundary 72 on_time vs 73 late(hour_limit), 0 within; (4) missing-key coverage (each limb's named key); (5) input-check ordering (duplicate, wrong_type, unknown, step, hours_elapsed); (6) properties via `validate_props` (totality, determinism over the full 4x4x4x3x4x4 grid of key states, citation completeness); (7) what_if / checklist facade consistency with `incident_significance/3`. Every `fail` test is paired with a positive test on the same case.
