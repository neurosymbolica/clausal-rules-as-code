% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_oversight_dora_ctpp_oversight, [ctpp_oversight_duties_required/3, ctpp_lead_overseer_powers/3, ctpp_response_window_status/3, ctpp_periodic_penalty_payment_status/3, ctpp_periodic_penalty_payment_limits/3, ctpp_competent_authority_measure_condition/3, decide_dora_ctpp_oversight/2, dora_ctpp_oversight_status/2, dora_ctpp_oversight_checklist/2, dora_ctpp_oversight_decision_resolvable/1, dora_ctpp_oversight_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_arith, [gcd/3]).
:- use_module(library(clpz)).
:- use_module(clausal_datetime, [timedelta/3, date_add/3]).
:- use_module(clausal_dates, [days_between/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(deadline_lib, [month_last_day/3]).
:- use_module(m__eu_dora_ctpp_oversight_kernel, [dora_ctpp_oversight_input_problems/2]).
:- use_module(m__eu_dora_ctpp_oversight_citations, [implements/1]).

window_period(oversight_plan_statement, PeriodDays, cite(eu_reg_2022_2554_art_33_4)) :-
    implements(eu_reg_2022_2554_art_33_4),
    PeriodDays #= 15.
window_period(recommendation_information, PeriodDays, cite(eu_reg_2022_2554_art_35_3)) :-
    implements(eu_reg_2022_2554_art_35_3),
    PeriodDays #= 30.

window_start_key(oversight_plan_statement, draft_oversight_plan_received_on, cite(eu_reg_2022_2554_art_33_4)).
window_start_key(recommendation_information, recommendation_information_opportunity_given_on, cite(eu_reg_2022_2554_art_35_3)).

penalty_ground_power(information_request, cite(eu_reg_2022_2554_art_35_1_a)).
penalty_ground_power(general_investigation, cite(eu_reg_2022_2554_art_35_1_b)).
penalty_ground_power(inspection, cite(eu_reg_2022_2554_art_35_1_b)).
penalty_ground_power(remediation_report_request, cite(eu_reg_2022_2554_art_35_1_c)).

penalty_ground_compliance(partial, cite(eu_reg_2022_2554_art_35_6)).
penalty_ground_compliance(none, cite(eu_reg_2022_2554_art_35_6)).

duty_citation(transmit_subcontracting_information_to_lead_overseer, cite(eu_reg_2022_2554_art_35_1_d)).
duty_citation(cooperate_in_good_faith_with_lead_overseer, cite(eu_reg_2022_2554_art_35_5)).

power_citation(request_information_and_documentation, cite(eu_reg_2022_2554_art_35_1_a)).
power_citation(conduct_general_investigations_and_inspections, cite(eu_reg_2022_2554_art_35_1_b)).
power_citation(request_remediation_reports, cite(eu_reg_2022_2554_art_35_1_c)).
power_citation(issue_recommendations, cite(eu_reg_2022_2554_art_35_1_d)).
power_citation(recommend_refraining_from_further_subcontracting, cite(eu_reg_2022_2554_art_35_1_d_iv)).

point_four_keys([provider_plans_further_subcontracting_arrangement, envisaged_subcontractor_is_ict_provider_or_subcontractor_in_third_country, subcontracting_concerns_critical_or_important_functions, lead_overseer_deems_clear_and_serious_risk]).

dora_ctpp_oversight_status_values([required, not_applicable, indeterminate, input_problems]).

key_state(Profile, KeyName, absent) :-
    profile_lacks(Profile, KeyName).
key_state(Profile, KeyName, present(Value)) :-
    profile_get(Profile, KeyName, Value).

key_state_pair(Profile, KeyName, KeyName - State) :-
    key_state(Profile, KeyName, State).

date_plus_days(StartDate, DayCount, EndDate) :-
    timedelta(DayCount, 0, DayShift),
    date_add(StartDate, DayShift, EndDate).

penalty_last_day(date(YearNumber, MonthNumber, DayNumber), date(LaterYear, LaterMonth, LaterDay)) :-
    implements(eu_reg_2022_2554_art_35_7),
    MonthIndex #= YearNumber * 12 + MonthNumber - 1 + 6,
    LaterYear #= MonthIndex // 12,
    LaterMonth #= MonthIndex mod 12 + 1,
    month_last_day(LaterYear, LaterMonth, MonthLastDay),
    LaterDay #= min(DayNumber, MonthLastDay).

penalty_first_day(ReceivedOn, FirstDay) :-
    implements(eu_reg_2022_2554_art_35_6),
    OffsetDays #= 30 + 1,
    date_plus_days(ReceivedOn, OffsetDays, FirstDay).

daily_ceiling(TurnoverEuro, YearLengthDays, amount(Numerator, Denominator)) :-
    implements(eu_reg_2022_2554_art_35_8),
    RawNumerator #= TurnoverEuro * 1,
    RawDenominator #= 100 * YearLengthDays,
    gcd(RawNumerator, RawDenominator, Divisor),
    Numerator #= RawNumerator // Divisor,
    Denominator #= RawDenominator // Divisor.

ctpp_oversight_duties_required(Profile, Result, Citations) :-
    dora_ctpp_oversight_input_problems(Profile, Problems),
    duties_answer(Problems, Profile, Result, Citations).

duties_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
duties_answer([], Profile, Result, Citations) :-
    key_state(Profile, provider_designated_as_critical, Designation),
    duties_by_designation(Designation, Profile, Result, Citations).

duties_by_designation(present(false), _, not_designated_as_critical, [cite(eu_reg_2022_2554_art_35_5)]) :-
    implements(eu_reg_2022_2554_art_35_5).
duties_by_designation(absent, _, indeterminate([provider_designated_as_critical]), []).
duties_by_designation(present(true), Profile, Result, Citations) :-
    key_state(Profile, provider_plans_further_subcontracting_arrangement, Plans),
    duties_by_plans(Plans, Result, Citations).

duties_by_plans(absent, indeterminate([provider_plans_further_subcontracting_arrangement]), []).
duties_by_plans(present(PlansValue), required(Duties), Citations) :-
    duties_list(PlansValue, Duties),
    maplist(duty_citation, Duties, Citations).

duties_list(true, [transmit_subcontracting_information_to_lead_overseer, cooperate_in_good_faith_with_lead_overseer]) :-
    implements(eu_reg_2022_2554_art_35_1_d).
duties_list(false, [cooperate_in_good_faith_with_lead_overseer]) :-
    implements(eu_reg_2022_2554_art_35_5).

ctpp_lead_overseer_powers(Profile, Result, Citations) :-
    dora_ctpp_oversight_input_problems(Profile, Problems),
    powers_answer(Problems, Profile, Result, Citations).

powers_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
powers_answer([], Profile, Result, Citations) :-
    key_state(Profile, provider_designated_as_critical, Designation),
    powers_by_designation(Designation, Profile, Result, Citations).

powers_by_designation(present(false), _, not_designated_as_critical, [cite(eu_reg_2022_2554_art_35_1)]) :-
    implements(eu_reg_2022_2554_art_35_1).
powers_by_designation(absent, _, indeterminate([provider_designated_as_critical]), []).
powers_by_designation(present(true), Profile, Result, Citations) :-
    key_state(Profile, oversight_activities_completed, Completion),
    point_four_keys(PointFourKeys),
    maplist(key_state_pair(Profile), PointFourKeys, PointFourStates),
    point_four_outcome(PointFourStates, Outcome),
    powers_by_facts(Completion, Outcome, Result, Citations).

point_four_outcome([], all_true) :-
    implements(eu_reg_2022_2554_art_35_1_d_iv).
point_four_outcome([_ - present(false)|_], some_false) :-
    implements(eu_reg_2022_2554_art_35_1_d_iv).
point_four_outcome([_ - present(true)|RestStates], Outcome) :-
    point_four_outcome(RestStates, Outcome).
point_four_outcome([KeyName - absent|RestStates], Outcome) :-
    point_four_outcome(RestStates, RestOutcome),
    after_absent_fact(RestOutcome, KeyName, Outcome).

after_absent_fact(some_false, _, some_false).
after_absent_fact(all_true, KeyName, missing(KeyName)).
after_absent_fact(missing(_), KeyName, missing(KeyName)).

settled_point_four_outcome(all_true).
settled_point_four_outcome(some_false).

powers_by_facts(absent, _, indeterminate([oversight_activities_completed]), []).
powers_by_facts(present(_), missing(MissingKey), indeterminate([MissingKey]), []).
powers_by_facts(present(CompletedValue), Outcome, powers(Powers), [cite(eu_reg_2022_2554_art_35_1)|PowerCitations]) :-
    settled_point_four_outcome(Outcome),
    implements(eu_reg_2022_2554_art_35_1),
    remediation_powers(CompletedValue, RemediationPowers),
    refraining_powers(Outcome, RefrainingPowers),
    append([[request_information_and_documentation, conduct_general_investigations_and_inspections], RemediationPowers, [issue_recommendations], RefrainingPowers], Powers),
    maplist(power_citation, Powers, PowerCitations).

remediation_powers(true, [request_remediation_reports]) :-
    implements(eu_reg_2022_2554_art_35_1_c).
remediation_powers(false, []) :-
    implements(eu_reg_2022_2554_art_35_1_c).

refraining_powers(all_true, [recommend_refraining_from_further_subcontracting]) :-
    implements(eu_reg_2022_2554_art_35_1_d_iv).
refraining_powers(some_false, []) :-
    implements(eu_reg_2022_2554_art_35_1_d_iv).

ctpp_response_window_status(Profile, Result, Citations) :-
    dora_ctpp_oversight_input_problems(Profile, Problems),
    window_answer(Problems, Profile, Result, Citations).

window_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
window_answer([], Profile, Result, Citations) :-
    key_state(Profile, provider_designated_as_critical, Designation),
    window_by_designation(Designation, Profile, Result, Citations).

window_by_designation(present(false), _, not_designated_as_critical, [cite(eu_reg_2022_2554_art_33_4), cite(eu_reg_2022_2554_art_35_3)]) :-
    implements(eu_reg_2022_2554_art_33_4).
window_by_designation(absent, _, indeterminate([provider_designated_as_critical]), []).
window_by_designation(present(true), Profile, Result, Citations) :-
    key_state(Profile, response_window, Window),
    window_by_kind(Window, Profile, Result, Citations).

window_by_kind(absent, _, indeterminate([response_window]), []).
window_by_kind(present(WindowName), Profile, Result, Citations) :-
    window_start_key(WindowName, StartKey, _),
    key_state(Profile, StartKey, StartState),
    key_state(Profile, assessment_date, AssessmentState),
    window_by_dates(StartState, AssessmentState, WindowName, StartKey, Result, Citations).

window_by_dates(absent, _, _, StartKey, indeterminate([StartKey]), []).
window_by_dates(present(_), absent, _, _, indeterminate([assessment_date]), []).
window_by_dates(present(StartDate), present(AssessmentDate), WindowName, _, Result, [Citation]) :-
    window_period(WindowName, PeriodDays, Citation),
    date_plus_days(StartDate, PeriodDays, LastDay),
    days_between(AssessmentDate, StartDate, DaysSinceStart),
    days_between(AssessmentDate, LastDay, DaysSinceLastDay),
    window_position(DaysSinceStart, DaysSinceLastDay, LastDay, Result).

window_position(DaysSinceStart, _, LastDay, window_not_yet_open(LastDay)) :-
    DaysSinceStart #< 0.
window_position(DaysSinceStart, DaysSinceLastDay, LastDay, window_open(LastDay)) :-
    DaysSinceStart #>= 0,
    DaysSinceLastDay #< 1.
window_position(_, DaysSinceLastDay, LastDay, window_closed(LastDay)) :-
    DaysSinceLastDay #> 0.

ctpp_periodic_penalty_payment_status(Profile, Result, Citations) :-
    dora_ctpp_oversight_input_problems(Profile, Problems),
    penalty_answer(Problems, Profile, Result, Citations).

penalty_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
penalty_answer([], Profile, Result, Citations) :-
    key_state(Profile, provider_designated_as_critical, Designation),
    penalty_by_designation(Designation, Profile, Result, Citations).

penalty_by_designation(present(false), _, not_designated_as_critical, [cite(eu_reg_2022_2554_art_35_6)]) :-
    implements(eu_reg_2022_2554_art_35_6).
penalty_by_designation(absent, _, indeterminate([provider_designated_as_critical]), []).
penalty_by_designation(present(true), Profile, Result, Citations) :-
    key_state(Profile, measure_power, PowerState),
    penalty_by_power(PowerState, Profile, Result, Citations).

penalty_by_power(present(recommendation), _, no_penalty_ground_recommendation, [cite(eu_reg_2022_2554_art_35_6)]) :-
    implements(eu_reg_2022_2554_art_35_6).
penalty_by_power(absent, _, indeterminate([measure_power]), []).
penalty_by_power(present(PowerName), Profile, Result, Citations) :-
    penalty_ground_power(PowerName, _),
    implements(eu_reg_2022_2554_art_35_6),
    key_state(Profile, measure_compliance, ComplianceState),
    penalty_by_compliance(ComplianceState, Profile, Result, Citations).

penalty_by_compliance(present(full), _, no_penalty_ground_full_compliance, [cite(eu_reg_2022_2554_art_35_6)]) :-
    implements(eu_reg_2022_2554_art_35_6).
penalty_by_compliance(absent, _, indeterminate([measure_compliance]), []).
penalty_by_compliance(present(ComplianceName), Profile, Result, Citations) :-
    penalty_ground_compliance(ComplianceName, _),
    implements(eu_reg_2022_2554_art_35_6),
    key_state(Profile, measure_notification_received_on, NotificationState),
    key_state(Profile, assessment_date, AssessmentState),
    penalty_by_dates(NotificationState, AssessmentState, Result, Citations).

penalty_by_dates(absent, _, indeterminate([measure_notification_received_on]), []).
penalty_by_dates(present(_), absent, indeterminate([assessment_date]), []).
penalty_by_dates(present(ReceivedOn), present(AssessmentDate), Result, [cite(eu_reg_2022_2554_art_35_6)]) :-
    penalty_first_day(ReceivedOn, FirstDay),
    days_between(AssessmentDate, FirstDay, DaysSinceFirstDay),
    penalty_timing(DaysSinceFirstDay, FirstDay, Result).

penalty_timing(DaysSinceFirstDay, FirstDay, penalty_waiting_period_running(FirstDay)) :-
    implements(eu_reg_2022_2554_art_35_6),
    DaysSinceFirstDay #< 0.
penalty_timing(DaysSinceFirstDay, _, penalty_decision_required) :-
    implements(eu_reg_2022_2554_art_35_6),
    DaysSinceFirstDay #>= 0.

ctpp_periodic_penalty_payment_limits(Profile, Result, Citations) :-
    dora_ctpp_oversight_input_problems(Profile, Problems),
    limits_answer(Problems, Profile, Result, Citations).

limits_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
limits_answer([], Profile, Result, Citations) :-
    key_state(Profile, provider_designated_as_critical, Designation),
    limits_by_designation(Designation, Profile, Result, Citations).

limits_by_designation(present(false), _, not_designated_as_critical, [cite(eu_reg_2022_2554_art_35_7), cite(eu_reg_2022_2554_art_35_8)]) :-
    implements(eu_reg_2022_2554_art_35_7).
limits_by_designation(absent, _, indeterminate([provider_designated_as_critical]), []).
limits_by_designation(present(true), Profile, Result, Citations) :-
    key_state(Profile, penalty_decision_notified_on, NotificationState),
    key_state(Profile, preceding_business_year_worldwide_turnover, TurnoverState),
    limits_by_figures(NotificationState, TurnoverState, Profile, Result, Citations).

limits_by_figures(absent, _, _, indeterminate([penalty_decision_notified_on]), []).
limits_by_figures(present(_), absent, _, indeterminate([preceding_business_year_worldwide_turnover]), []).
limits_by_figures(present(NotifiedOn), present(TurnoverEuro), Profile, Result, Citations) :-
    turnover_band(TurnoverEuro, Band),
    limits_by_turnover(Band, NotifiedOn, TurnoverEuro, Profile, Result, Citations).

turnover_band(TurnoverEuro, nothing) :-
    TurnoverEuro #= 0.
turnover_band(TurnoverEuro, positive) :-
    TurnoverEuro #> 0.

limits_by_turnover(nothing, NotifiedOn, _, _, penalty_limits(amount(0, 1), LastDay), [cite(eu_reg_2022_2554_art_35_7), cite(eu_reg_2022_2554_art_35_8)]) :-
    implements(eu_reg_2022_2554_art_35_8),
    penalty_last_day(NotifiedOn, LastDay).
limits_by_turnover(positive, NotifiedOn, TurnoverEuro, Profile, Result, Citations) :-
    key_state(Profile, preceding_business_year_length_in_days, YearLengthState),
    limits_by_year_length(YearLengthState, NotifiedOn, TurnoverEuro, Result, Citations).

limits_by_year_length(absent, _, _, indeterminate([preceding_business_year_length_in_days]), []).
limits_by_year_length(present(YearLengthDays), NotifiedOn, TurnoverEuro, penalty_limits(Maximum, LastDay), [cite(eu_reg_2022_2554_art_35_7), cite(eu_reg_2022_2554_art_35_8)]) :-
    daily_ceiling(TurnoverEuro, YearLengthDays, Maximum),
    penalty_last_day(NotifiedOn, LastDay).

ctpp_competent_authority_measure_condition(Profile, Result, Citations) :-
    dora_ctpp_oversight_input_problems(Profile, Problems),
    measure_answer(Problems, Profile, Result, Citations).

measure_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
measure_answer([], Profile, Result, Citations) :-
    key_state(Profile, provider_designated_as_critical, Designation),
    measure_by_designation(Designation, Profile, Result, Citations).

measure_by_designation(present(false), _, not_designated_as_critical, [cite(eu_reg_2022_2554_art_33_5)]) :-
    implements(eu_reg_2022_2554_art_33_5).
measure_by_designation(absent, _, indeterminate([provider_designated_as_critical]), []).
measure_by_designation(present(true), Profile, Result, Citations) :-
    key_state(Profile, annual_oversight_plan_adopted_and_notified, PlanState),
    measure_by_plan(PlanState, Result, Citations).

measure_by_plan(absent, indeterminate([annual_oversight_plan_adopted_and_notified]), []).
measure_by_plan(present(true), lead_overseer_agreement_required, [cite(eu_reg_2022_2554_art_33_5)]) :-
    implements(eu_reg_2022_2554_art_33_5).
measure_by_plan(present(false), no_article_33_5_condition, [cite(eu_reg_2022_2554_art_33_5)]) :-
    implements(eu_reg_2022_2554_art_33_5).

decide_dora_ctpp_oversight(Profile, dora_ctpp_oversight_verdict(Status, Citations)) :-
    ctpp_oversight_duties_required(Profile, Result, Citations),
    result_status(Result, Status).

result_status(required(_), required).
result_status(not_designated_as_critical, not_applicable).
result_status(indeterminate(_), indeterminate).
result_status(input_problems(_), input_problems).

dora_ctpp_oversight_status(Profile, Status) :-
    decide_dora_ctpp_oversight(Profile, dora_ctpp_oversight_verdict(Status, _Citations)).

dora_ctpp_oversight_checklist(Profile, Items) :-
    dora_ctpp_oversight_input_problems(Profile, Problems),
    checklist_for(Problems, Profile, Items).

checklist_for([Problem|Problems], _, [item(input_check, unmet(input_problems([Problem|Problems])), cite(eu_reg_2022_2554_art_35_5))]).
checklist_for([], Profile, [item(designation, DesignationStatus, cite(eu_reg_2022_2554_art_35_5)), item(transmit_subcontracting_information_to_lead_overseer, TransmissionStatus, cite(eu_reg_2022_2554_art_35_1_d)), item(cooperate_in_good_faith_with_lead_overseer, DesignationStatus, cite(eu_reg_2022_2554_art_35_5))]) :-
    key_state(Profile, provider_designated_as_critical, Designation),
    key_state(Profile, provider_plans_further_subcontracting_arrangement, Plans),
    designation_item_status(Designation, DesignationStatus),
    transmission_item_status(Designation, Plans, TransmissionStatus).

designation_item_status(present(true), met) :-
    implements(eu_reg_2022_2554_art_35_5).
designation_item_status(present(false), unmet(not_designated_as_critical)) :-
    implements(eu_reg_2022_2554_art_35_5).
designation_item_status(absent, unknown([provider_designated_as_critical])).

transmission_item_status(present(false), _, unmet(not_designated_as_critical)) :-
    implements(eu_reg_2022_2554_art_35_1_d).
transmission_item_status(absent, _, unknown([provider_designated_as_critical])).
transmission_item_status(present(true), present(true), met) :-
    implements(eu_reg_2022_2554_art_35_1_d).
transmission_item_status(present(true), present(false), unmet(no_planned_further_subcontracting_arrangement)) :-
    implements(eu_reg_2022_2554_art_35_1_d).
transmission_item_status(present(true), absent, unknown([provider_plans_further_subcontracting_arrangement])).

dora_ctpp_oversight_decision_resolvable(Profile) :-
    decide_dora_ctpp_oversight(Profile, _Verdict).

test(duties_not_designated) :-
    findall(Result - Citations, ctpp_oversight_duties_required([attribute(provider_designated_as_critical, false)], Result, Citations), Answers),
    Answers == [not_designated_as_critical - [cite(eu_reg_2022_2554_art_35_5)]].
test(duties_designation_absent) :-
    ctpp_oversight_duties_required([], indeterminate([provider_designated_as_critical]), []).
test(duties_plans_absent) :-
    ctpp_oversight_duties_required([attribute(provider_designated_as_critical, true)], indeterminate([provider_plans_further_subcontracting_arrangement]), []).
test(duties_with_planned_subcontracting) :-
    findall(Result - Citations, ctpp_oversight_duties_required([attribute(provider_designated_as_critical, true), attribute(provider_plans_further_subcontracting_arrangement, true)], Result, Citations), Answers),
    Answers == [required([transmit_subcontracting_information_to_lead_overseer, cooperate_in_good_faith_with_lead_overseer]) - [cite(eu_reg_2022_2554_art_35_1_d), cite(eu_reg_2022_2554_art_35_5)]].
test(duties_without_planned_subcontracting) :-
    ctpp_oversight_duties_required([attribute(provider_designated_as_critical, true), attribute(provider_plans_further_subcontracting_arrangement, false)], required([cooperate_in_good_faith_with_lead_overseer]), [cite(eu_reg_2022_2554_art_35_5)]).
test(duties_unknown_key) :-
    ctpp_oversight_duties_required([attribute(foo, 1)], input_problems([unknown_key(foo)]), []).
test(duties_unbound_profile) :-
    ctpp_oversight_duties_required(_, input_problems([wrong_type(profile)]), []).
test(powers_not_designated) :-
    ctpp_lead_overseer_powers([attribute(provider_designated_as_critical, false)], not_designated_as_critical, [cite(eu_reg_2022_2554_art_35_1)]).
test(powers_completion_absent_named_first) :-
    ctpp_lead_overseer_powers([attribute(provider_designated_as_critical, true)], indeterminate([oversight_activities_completed]), []).
test(powers_first_absent_point_four_fact) :-
    ctpp_lead_overseer_powers([attribute(provider_designated_as_critical, true), attribute(oversight_activities_completed, false), attribute(provider_plans_further_subcontracting_arrangement, true)], indeterminate([envisaged_subcontractor_is_ict_provider_or_subcontractor_in_third_country]), []).
test(powers_false_fact_settles_point_four) :-
    findall(Result - Citations, ctpp_lead_overseer_powers([attribute(provider_designated_as_critical, true), attribute(oversight_activities_completed, false), attribute(subcontracting_concerns_critical_or_important_functions, false)], Result, Citations), Answers),
    Answers == [powers([request_information_and_documentation, conduct_general_investigations_and_inspections, issue_recommendations]) - [cite(eu_reg_2022_2554_art_35_1), cite(eu_reg_2022_2554_art_35_1_a), cite(eu_reg_2022_2554_art_35_1_b), cite(eu_reg_2022_2554_art_35_1_d)]].
test(powers_all_listed) :-
    findall(Result, ctpp_lead_overseer_powers([attribute(provider_designated_as_critical, true), attribute(oversight_activities_completed, true), attribute(provider_plans_further_subcontracting_arrangement, true), attribute(envisaged_subcontractor_is_ict_provider_or_subcontractor_in_third_country, true), attribute(subcontracting_concerns_critical_or_important_functions, true), attribute(lead_overseer_deems_clear_and_serious_risk, true)], Result, _), Answers),
    Answers == [powers([request_information_and_documentation, conduct_general_investigations_and_inspections, request_remediation_reports, issue_recommendations, recommend_refraining_from_further_subcontracting])].
test(window_not_designated_cites_both) :-
    ctpp_response_window_status([attribute(provider_designated_as_critical, false)], not_designated_as_critical, [cite(eu_reg_2022_2554_art_33_4), cite(eu_reg_2022_2554_art_35_3)]).
test(window_kind_absent) :-
    ctpp_response_window_status([attribute(provider_designated_as_critical, true)], indeterminate([response_window]), []).
test(window_start_key_absent) :-
    ctpp_response_window_status([attribute(provider_designated_as_critical, true), attribute(response_window, recommendation_information), attribute(draft_oversight_plan_received_on, date(2025, 3, 10))], indeterminate([recommendation_information_opportunity_given_on]), []).
test(window_assessment_absent) :-
    ctpp_response_window_status([attribute(provider_designated_as_critical, true), attribute(response_window, oversight_plan_statement), attribute(draft_oversight_plan_received_on, date(2025, 3, 10))], indeterminate([assessment_date]), []).
test(window_open_on_last_day) :-
    findall(Result - Citations, ctpp_response_window_status([attribute(provider_designated_as_critical, true), attribute(response_window, oversight_plan_statement), attribute(draft_oversight_plan_received_on, date(2025, 3, 10)), attribute(assessment_date, date(2025, 3, 25))], Result, Citations), Answers),
    Answers == [window_open(date(2025, 3, 25)) - [cite(eu_reg_2022_2554_art_33_4)]].
test(window_closed_after_last_day) :-
    ctpp_response_window_status([attribute(provider_designated_as_critical, true), attribute(response_window, oversight_plan_statement), attribute(draft_oversight_plan_received_on, date(2025, 3, 10)), attribute(assessment_date, date(2025, 3, 26))], window_closed(date(2025, 3, 25)), [cite(eu_reg_2022_2554_art_33_4)]).
test(window_not_yet_open_before_start) :-
    ctpp_response_window_status([attribute(provider_designated_as_critical, true), attribute(response_window, recommendation_information), attribute(recommendation_information_opportunity_given_on, date(2025, 3, 10)), attribute(assessment_date, date(2025, 3, 9))], window_not_yet_open(date(2025, 4, 9)), [cite(eu_reg_2022_2554_art_35_3)]).
test(penalty_not_designated) :-
    ctpp_periodic_penalty_payment_status([attribute(provider_designated_as_critical, false)], not_designated_as_critical, [cite(eu_reg_2022_2554_art_35_6)]).
test(penalty_recommendation_before_compliance) :-
    ctpp_periodic_penalty_payment_status([attribute(provider_designated_as_critical, true), attribute(measure_power, recommendation)], no_penalty_ground_recommendation, [cite(eu_reg_2022_2554_art_35_6)]).
test(penalty_power_absent) :-
    ctpp_periodic_penalty_payment_status([attribute(provider_designated_as_critical, true), attribute(measure_compliance, full)], indeterminate([measure_power]), []).
test(penalty_full_compliance) :-
    ctpp_periodic_penalty_payment_status([attribute(provider_designated_as_critical, true), attribute(measure_power, inspection), attribute(measure_compliance, full)], no_penalty_ground_full_compliance, [cite(eu_reg_2022_2554_art_35_6)]).
test(penalty_notification_named_before_assessment) :-
    ctpp_periodic_penalty_payment_status([attribute(provider_designated_as_critical, true), attribute(measure_power, information_request), attribute(measure_compliance, none)], indeterminate([measure_notification_received_on]), []).
test(penalty_waiting_period_running) :-
    findall(Result, ctpp_periodic_penalty_payment_status([attribute(provider_designated_as_critical, true), attribute(measure_power, general_investigation), attribute(measure_compliance, partial), attribute(measure_notification_received_on, date(2025, 1, 1)), attribute(assessment_date, date(2025, 1, 31))], Result, _), Answers),
    Answers == [penalty_waiting_period_running(date(2025, 2, 1))].
test(penalty_decision_required_on_first_day) :-
    ctpp_periodic_penalty_payment_status([attribute(provider_designated_as_critical, true), attribute(measure_power, remediation_report_request), attribute(measure_compliance, none), attribute(measure_notification_received_on, date(2025, 1, 1)), attribute(assessment_date, date(2025, 2, 1))], penalty_decision_required, [cite(eu_reg_2022_2554_art_35_6)]).
test(limits_not_designated) :-
    ctpp_periodic_penalty_payment_limits([attribute(provider_designated_as_critical, false)], not_designated_as_critical, [cite(eu_reg_2022_2554_art_35_7), cite(eu_reg_2022_2554_art_35_8)]).
test(limits_notification_absent) :-
    ctpp_periodic_penalty_payment_limits([attribute(provider_designated_as_critical, true)], indeterminate([penalty_decision_notified_on]), []).
test(limits_turnover_absent) :-
    ctpp_periodic_penalty_payment_limits([attribute(provider_designated_as_critical, true), attribute(penalty_decision_notified_on, date(2025, 1, 15))], indeterminate([preceding_business_year_worldwide_turnover]), []).
test(limits_zero_turnover_needs_no_days) :-
    ctpp_periodic_penalty_payment_limits([attribute(provider_designated_as_critical, true), attribute(penalty_decision_notified_on, date(2025, 1, 15)), attribute(preceding_business_year_worldwide_turnover, 0)], penalty_limits(amount(0, 1), date(2025, 7, 15)), [cite(eu_reg_2022_2554_art_35_7), cite(eu_reg_2022_2554_art_35_8)]).
test(limits_days_absent) :-
    ctpp_periodic_penalty_payment_limits([attribute(provider_designated_as_critical, true), attribute(penalty_decision_notified_on, date(2025, 1, 15)), attribute(preceding_business_year_worldwide_turnover, 1000)], indeterminate([preceding_business_year_length_in_days]), []).
test(limits_fraction_in_lowest_terms) :-
    findall(Result, ctpp_periodic_penalty_payment_limits([attribute(provider_designated_as_critical, true), attribute(penalty_decision_notified_on, date(2025, 8, 31)), attribute(preceding_business_year_worldwide_turnover, 1000), attribute(preceding_business_year_length_in_days, 366)], Result, _), Answers),
    Answers == [penalty_limits(amount(5, 183), date(2026, 2, 28))].
test(limits_whole_euro_ceiling_and_leap_february) :-
    ctpp_periodic_penalty_payment_limits([attribute(provider_designated_as_critical, true), attribute(penalty_decision_notified_on, date(2023, 8, 31)), attribute(preceding_business_year_worldwide_turnover, 36500000), attribute(preceding_business_year_length_in_days, 365)], penalty_limits(amount(1000, 1), date(2024, 2, 29)), _).
test(measure_not_designated) :-
    ctpp_competent_authority_measure_condition([attribute(provider_designated_as_critical, false)], not_designated_as_critical, [cite(eu_reg_2022_2554_art_33_5)]).
test(measure_plan_absent) :-
    ctpp_competent_authority_measure_condition([attribute(provider_designated_as_critical, true)], indeterminate([annual_oversight_plan_adopted_and_notified]), []).
test(measure_agreement_required) :-
    findall(Result - Citations, ctpp_competent_authority_measure_condition([attribute(provider_designated_as_critical, true), attribute(annual_oversight_plan_adopted_and_notified, true)], Result, Citations), Answers),
    Answers == [lead_overseer_agreement_required - [cite(eu_reg_2022_2554_art_33_5)]].
test(measure_no_condition_yet) :-
    ctpp_competent_authority_measure_condition([attribute(provider_designated_as_critical, true), attribute(annual_oversight_plan_adopted_and_notified, false)], no_article_33_5_condition, [cite(eu_reg_2022_2554_art_33_5)]).
test(facade_required) :-
    dora_ctpp_oversight_status([attribute(provider_designated_as_critical, true), attribute(provider_plans_further_subcontracting_arrangement, false)], required).
test(facade_not_applicable) :-
    dora_ctpp_oversight_status([attribute(provider_designated_as_critical, false)], not_applicable).
test(facade_checklist_rows) :-
    dora_ctpp_oversight_checklist([attribute(provider_designated_as_critical, true), attribute(provider_plans_further_subcontracting_arrangement, true)], [item(designation, met, _), item(transmit_subcontracting_information_to_lead_overseer, met, _), item(cooperate_in_good_faith_with_lead_overseer, met, _)]).
test(facade_resolvable) :-
    dora_ctpp_oversight_decision_resolvable([]).

test(duties_without_planned_subcontracting_lists_no_transmission, fail) :-
    ctpp_oversight_duties_required([attribute(provider_designated_as_critical, true), attribute(provider_plans_further_subcontracting_arrangement, false)], required([transmit_subcontracting_information_to_lead_overseer|_]), _).
test(window_closed_is_not_open, fail) :-
    ctpp_response_window_status([attribute(provider_designated_as_critical, true), attribute(response_window, oversight_plan_statement), attribute(draft_oversight_plan_received_on, date(2025, 3, 10)), attribute(assessment_date, date(2025, 3, 26))], window_open(_), _).
test(penalty_not_required_on_thirtieth_day, fail) :-
    ctpp_periodic_penalty_payment_status([attribute(provider_designated_as_critical, true), attribute(measure_power, remediation_report_request), attribute(measure_compliance, none), attribute(measure_notification_received_on, date(2025, 1, 1)), attribute(assessment_date, date(2025, 1, 31))], penalty_decision_required, _).
