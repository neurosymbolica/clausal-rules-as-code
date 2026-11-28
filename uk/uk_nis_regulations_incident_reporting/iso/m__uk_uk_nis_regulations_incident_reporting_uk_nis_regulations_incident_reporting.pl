% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_nis_regulations_incident_reporting_uk_nis_regulations_incident_reporting, [decide_uk_nis_regulations_incident_reporting/2, uk_nis_regulations_incident_reporting_status/2, uk_nis_regulations_incident_reporting_checklist/2, uk_nis_regulations_incident_reporting_decision_resolvable/1, uk_nis_regulations_incident_reporting_status_values/1, incident_significance/3, incident_reporting_steps/2, reporting_step_timeliness/4, significant/0, not_significant/0, on_time/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(error), [must_be/2]).
:- use_module(library(clpz)).
:- use_module(clausal_datetime, [timedelta/3, date_add/3, date_diff/3, datetime/7]).
:- use_module(formalize_lib, [profile_get/3]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_kernel, [uk_nis_regulations_incident_reporting_input_problems/2]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_citations, [implements/1]).

uk_nis_regulations_incident_reporting_status_values([significant, not_significant]).

undue_delay_key(operator_of_essential_services, operator_notification_without_undue_delay, cite(uk_si_2018_506_reg_11_3_b_i)).
undue_delay_key(relevant_digital_service_provider, provider_notification_without_undue_delay, cite(uk_si_2018_506_reg_12_6_a)).

significant.

not_significant.

on_time.

profile_value(Profile, Key, State) :-
    findall(Value, profile_get(Profile, Key, Value), Values),
    values_state(Values, State).

values_state([], absent).
values_state([Value], Value).

incident_significance(Profile, input_problems([Problem|Problems]), []) :-
    uk_nis_regulations_incident_reporting_input_problems(Profile, [Problem|Problems]).
incident_significance(Profile, Status, Citations) :-
    implements(uk_si_2018_506_reg_1_2),
    implements(uk_si_2018_506_reg_1_2_definition_of_incident),
    uk_nis_regulations_incident_reporting_input_problems(Profile, []),
    profile_value(Profile, entity_class, EntityClass),
    significance_for_class(EntityClass, Profile, Status, Citations).

significance_for_class(absent, _, indeterminate([entity_class]), []) :-
    implements(uk_si_2018_506_reg_1_2_definition_of_operator_of_essential_service).
significance_for_class(operator_of_essential_services, Profile, Status, Citations) :-
    implements(uk_si_2018_506_reg_11_1),
    profile_value(Profile, significant_impact_on_continuity_of_essential_service, Judgement),
    operator_significance(Judgement, Status, Citations).
significance_for_class(relevant_digital_service_provider, Profile, Status, Citations) :-
    implements(uk_si_2018_506_reg_12_3),
    implements(uk_si_2018_506_reg_1_3_e),
    implements(uk_si_2018_506_reg_1_3_e_i),
    implements(uk_si_2018_506_reg_1_3_e_ii),
    profile_value(Profile, substantial_impact_on_provision_of_digital_service, Judgement),
    provider_significance(Judgement, Status, Citations).

operator_significance(true, significant, [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_2)]) :-
    implements(uk_si_2018_506_reg_11_2),
    implements(uk_si_2018_506_reg_11_2_a),
    implements(uk_si_2018_506_reg_11_2_b),
    implements(uk_si_2018_506_reg_11_2_c),
    implements(uk_si_2018_506_reg_11_12).
operator_significance(false, not_significant, [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_2)]) :-
    implements(uk_si_2018_506_reg_11_2),
    implements(uk_si_2018_506_reg_11_2_a),
    implements(uk_si_2018_506_reg_11_2_b),
    implements(uk_si_2018_506_reg_11_2_c),
    implements(uk_si_2018_506_reg_11_12).
operator_significance(absent, indeterminate([significant_impact_on_continuity_of_essential_service]), []) :-
    implements(uk_si_2018_506_reg_11_1).
operator_significance(unsure, needs_legal_review(open_textured(significant_impact_on_continuity_of_essential_service, cite(uk_si_2018_506_reg_11_1)), [inputs_relied_on([significant_impact_on_continuity_of_essential_service - unsure])]), []) :-
    implements(uk_si_2018_506_reg_11_1).

provider_significance(true, significant, [cite(uk_si_2018_506_reg_12_3), cite(uk_si_2018_506_reg_12_7)]) :-
    implements(uk_si_2018_506_reg_12_7),
    implements(uk_si_2018_506_reg_12_7_a),
    implements(uk_si_2018_506_reg_12_7_a_i),
    implements(uk_si_2018_506_reg_12_7_a_ii),
    implements(uk_si_2018_506_reg_12_7_a_iii),
    implements(uk_si_2018_506_reg_12_7_a_iv),
    implements(uk_si_2018_506_reg_12_7_a_v),
    implements(uk_si_2018_506_reg_12_7_b),
    implements(uk_si_2018_506_reg_12_1),
    implements(uk_si_2018_506_reg_12_1_a),
    implements(uk_si_2018_506_reg_12_1_b),
    implements(uk_si_2018_506_reg_12_1_c).
provider_significance(false, not_significant, [cite(uk_si_2018_506_reg_12_3), cite(uk_si_2018_506_reg_12_7)]) :-
    implements(uk_si_2018_506_reg_12_7),
    implements(uk_si_2018_506_reg_12_7_a),
    implements(uk_si_2018_506_reg_12_7_a_i),
    implements(uk_si_2018_506_reg_12_7_a_ii),
    implements(uk_si_2018_506_reg_12_7_a_iii),
    implements(uk_si_2018_506_reg_12_7_a_iv),
    implements(uk_si_2018_506_reg_12_7_a_v),
    implements(uk_si_2018_506_reg_12_7_b),
    implements(uk_si_2018_506_reg_12_1),
    implements(uk_si_2018_506_reg_12_1_a),
    implements(uk_si_2018_506_reg_12_1_b),
    implements(uk_si_2018_506_reg_12_1_c).
provider_significance(absent, indeterminate([substantial_impact_on_provision_of_digital_service]), []) :-
    implements(uk_si_2018_506_reg_12_3).
provider_significance(unsure, needs_legal_review(open_textured(substantial_impact_on_provision_of_digital_service, cite(uk_si_2018_506_reg_12_3)), [inputs_relied_on([substantial_impact_on_provision_of_digital_service - unsure])]), []) :-
    implements(uk_si_2018_506_reg_12_3).

incident_reporting_steps(Profile, input_problems([Problem|Problems])) :-
    uk_nis_regulations_incident_reporting_input_problems(Profile, [Problem|Problems]).
incident_reporting_steps(Profile, Steps) :-
    uk_nis_regulations_incident_reporting_input_problems(Profile, []),
    profile_value(Profile, entity_class, EntityClass),
    steps_for_class(EntityClass, Profile, Steps).

steps_for_class(absent, Profile, Steps) :-
    implements(uk_si_2018_506_reg_11_1),
    profile_value(Profile, significant_impact_on_continuity_of_essential_service, OperatorJudgement),
    profile_value(Profile, substantial_impact_on_provision_of_digital_service, ProviderJudgement),
    profile_value(Profile, digital_service_provider_has_information_to_assess_impact, Information),
    provider_excluded(ProviderJudgement, Information, ProviderExcluded),
    absent_class_steps(OperatorJudgement, ProviderExcluded, Steps).
steps_for_class(operator_of_essential_services, Profile, Steps) :-
    implements(uk_si_2018_506_reg_11_1),
    profile_value(Profile, significant_impact_on_continuity_of_essential_service, Judgement),
    operator_steps(Judgement, Steps).
steps_for_class(relevant_digital_service_provider, Profile, Steps) :-
    implements(uk_si_2018_506_reg_12_3),
    profile_value(Profile, substantial_impact_on_provision_of_digital_service, Judgement),
    profile_value(Profile, digital_service_provider_has_information_to_assess_impact, Information),
    provider_steps(Judgement, Information, Steps).

provider_excluded(false, _, true) :-
    implements(uk_si_2018_506_reg_12_3).
provider_excluded(true, false, true) :-
    implements(uk_si_2018_506_reg_12_4).
provider_excluded(unsure, false, true) :-
    implements(uk_si_2018_506_reg_12_4).
provider_excluded(absent, false, true) :-
    implements(uk_si_2018_506_reg_12_4).
provider_excluded(Judgement, Information, false) :-
    implements(uk_si_2018_506_reg_12_4),
    member(Judgement, [true, unsure, absent]),
    member(Information, [true, absent]).

absent_class_steps(false, true, []) :-
    implements(uk_si_2018_506_reg_11_1).
absent_class_steps(false, false, indeterminate([entity_class])) :-
    implements(uk_si_2018_506_reg_11_1).
absent_class_steps(true, _, indeterminate([entity_class])) :-
    implements(uk_si_2018_506_reg_11_1).
absent_class_steps(unsure, _, indeterminate([entity_class])) :-
    implements(uk_si_2018_506_reg_11_1).
absent_class_steps(absent, _, indeterminate([entity_class])) :-
    implements(uk_si_2018_506_reg_11_1).

operator_steps(true, [step_due(incident_notification, designated_competent_authority, hours_after_awareness(LimitHours), cite(uk_si_2018_506_reg_11_3_b_i))]) :-
    implements(uk_si_2018_506_reg_11_3_b_i),
    implements(uk_si_2018_506_reg_11_3),
    implements(uk_si_2018_506_reg_1_3_d),
    LimitHours #= 72.
operator_steps(false, []) :-
    implements(uk_si_2018_506_reg_11_1).
operator_steps(absent, indeterminate([significant_impact_on_continuity_of_essential_service])) :-
    implements(uk_si_2018_506_reg_11_1).
operator_steps(unsure, needs_legal_review(open_textured(significant_impact_on_continuity_of_essential_service, cite(uk_si_2018_506_reg_11_1)), [inputs_relied_on([significant_impact_on_continuity_of_essential_service - unsure])])) :-
    implements(uk_si_2018_506_reg_11_1).

provider_steps(false, _, []) :-
    implements(uk_si_2018_506_reg_12_3).
provider_steps(true, false, []) :-
    implements(uk_si_2018_506_reg_12_4).
provider_steps(unsure, false, []) :-
    implements(uk_si_2018_506_reg_12_4).
provider_steps(absent, false, []) :-
    implements(uk_si_2018_506_reg_12_4).
provider_steps(absent, true, indeterminate([substantial_impact_on_provision_of_digital_service])) :-
    implements(uk_si_2018_506_reg_12_3).
provider_steps(absent, absent, indeterminate([substantial_impact_on_provision_of_digital_service])) :-
    implements(uk_si_2018_506_reg_12_3).
provider_steps(true, absent, indeterminate([digital_service_provider_has_information_to_assess_impact])) :-
    implements(uk_si_2018_506_reg_12_4).
provider_steps(unsure, absent, indeterminate([digital_service_provider_has_information_to_assess_impact])) :-
    implements(uk_si_2018_506_reg_12_4).
provider_steps(unsure, true, needs_legal_review(open_textured(substantial_impact_on_provision_of_digital_service, cite(uk_si_2018_506_reg_12_3)), [inputs_relied_on([substantial_impact_on_provision_of_digital_service - unsure])])) :-
    implements(uk_si_2018_506_reg_12_3).
provider_steps(true, true, [step_due(incident_notification, information_commission, hours_after_awareness(LimitHours), cite(uk_si_2018_506_reg_12_6_a))]) :-
    implements(uk_si_2018_506_reg_12_6_a),
    implements(uk_si_2018_506_reg_12_6),
    LimitHours #= 72.

reporting_step_timeliness(Profile, Step, HoursElapsed, input_problems([Problem|Problems])) :-
    timeliness_problems(Profile, Step, HoursElapsed, [Problem|Problems]).
reporting_step_timeliness(Profile, Step, HoursElapsed, Result) :-
    timeliness_problems(Profile, Step, HoursElapsed, []),
    hours_position(HoursElapsed, Position),
    timeliness_by_position(Position, Profile, Result).

timeliness_problems(Profile, Step, HoursElapsed, Problems) :-
    uk_nis_regulations_incident_reporting_input_problems(Profile, ProfileProblems),
    step_truth(Step, StepIsValid),
    step_problems(StepIsValid, StepProblems),
    hours_truth(HoursElapsed, HoursAreValid),
    hours_problems(HoursAreValid, HoursProblems),
    append([ProfileProblems, StepProblems, HoursProblems], Problems).

step_truth(Step, false) :-
    var(Step).
step_truth(Step, true) :-
    nonvar(Step),
    Step == incident_notification.
step_truth(Step, false) :-
    nonvar(Step),
    Step \== incident_notification.

step_problems(true, []).
step_problems(false, [wrong_type(step)]).

hours_truth(HoursElapsed, Truth) :-
    catch(integer_sign_truth(HoursElapsed, Truth), error(_, _), Truth = false).

integer_sign_truth(HoursElapsed, true) :-
    must_be(integer, HoursElapsed),
    HoursElapsed #>= 0.
integer_sign_truth(HoursElapsed, false) :-
    must_be(integer, HoursElapsed),
    HoursElapsed #< 0.

hours_problems(true, []).
hours_problems(false, [wrong_type(hours_elapsed)]).

hours_position(HoursElapsed, beyond_limit) :-
    implements(uk_si_2018_506_reg_11_3_b_i),
    HoursElapsed #> 72.
hours_position(HoursElapsed, within_limit) :-
    implements(uk_si_2018_506_reg_11_3_b_i),
    HoursElapsed #< 73.

timeliness_by_position(beyond_limit, _, late(hour_limit)) :-
    implements(uk_si_2018_506_reg_12_6_a).
timeliness_by_position(within_limit, Profile, Result) :-
    implements(uk_si_2018_506_reg_11_3_b),
    profile_value(Profile, entity_class, EntityClass),
    timeliness_for_class(EntityClass, Profile, Result).

timeliness_for_class(absent, Profile, Result) :-
    implements(uk_si_2018_506_reg_11_3_b_i),
    profile_value(Profile, operator_notification_without_undue_delay, OperatorJudgement),
    profile_value(Profile, provider_notification_without_undue_delay, ProviderJudgement),
    absent_class_timeliness(OperatorJudgement, ProviderJudgement, Result).
timeliness_for_class(operator_of_essential_services, Profile, Result) :-
    implements(uk_si_2018_506_reg_11_3_b_i),
    undue_delay_key(operator_of_essential_services, Key, Citation),
    profile_value(Profile, Key, Judgement),
    undue_delay_result(Judgement, Key, Citation, Result).
timeliness_for_class(relevant_digital_service_provider, Profile, Result) :-
    implements(uk_si_2018_506_reg_12_6_a),
    undue_delay_key(relevant_digital_service_provider, Key, Citation),
    profile_value(Profile, Key, Judgement),
    undue_delay_result(Judgement, Key, Citation, Result).

absent_class_timeliness(true, true, on_time) :-
    implements(uk_si_2018_506_reg_11_3_b_i).
absent_class_timeliness(false, false, late(without_undue_delay)) :-
    implements(uk_si_2018_506_reg_11_3_b_i).
absent_class_timeliness(OperatorJudgement, ProviderJudgement, indeterminate([entity_class])) :-
    implements(uk_si_2018_506_reg_11_3_b_i),
    dif(OperatorJudgement - ProviderJudgement, true - true),
    dif(OperatorJudgement - ProviderJudgement, false - false).

undue_delay_result(true, _, _, on_time) :-
    implements(uk_si_2018_506_reg_11_3_b_i).
undue_delay_result(false, _, _, late(without_undue_delay)) :-
    implements(uk_si_2018_506_reg_11_3_b_i).
undue_delay_result(absent, Key, _, indeterminate([Key])) :-
    implements(uk_si_2018_506_reg_11_3_b_i).
undue_delay_result(unsure, Key, Citation, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on([Key - unsure])])) :-
    implements(uk_si_2018_506_reg_11_3_b_i).

notification_latest_at(AwareAt, LatestAt) :-
    implements(uk_si_2018_506_reg_12_6_a),
    LimitSeconds #= 72 * 3600,
    timedelta(0, LimitSeconds, NotificationPeriod),
    date_add(AwareAt, NotificationPeriod, LatestAt).

decide_uk_nis_regulations_incident_reporting(Profile, uk_nis_regulations_incident_reporting_verdict(Status, Citations)) :-
    incident_significance(Profile, Status, Citations).

uk_nis_regulations_incident_reporting_status(Profile, Status) :-
    decide_uk_nis_regulations_incident_reporting(Profile, uk_nis_regulations_incident_reporting_verdict(Status, _Citations)).

uk_nis_regulations_incident_reporting_checklist(Profile, [item(impact_test, Status, Citations), item(notification_step, Steps, [])]) :-
    incident_significance(Profile, Status, Citations),
    incident_reporting_steps(Profile, Steps).

uk_nis_regulations_incident_reporting_decision_resolvable(Profile) :-
    decide_uk_nis_regulations_incident_reporting(Profile, _Verdict).

test(operator_true_is_significant_once) :-
    findall(Status - Citations, incident_significance([attribute(entity_class, operator_of_essential_services), attribute(significant_impact_on_continuity_of_essential_service, true)], Status, Citations), Answers),
    Answers == [significant - [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_2)]].
test(provider_false_is_not_significant) :-
    findall(Status - Citations, incident_significance([attribute(entity_class, relevant_digital_service_provider), attribute(substantial_impact_on_provision_of_digital_service, false)], Status, Citations), Answers),
    Answers == [not_significant - [cite(uk_si_2018_506_reg_12_3), cite(uk_si_2018_506_reg_12_7)]].
test(absent_class_asks_for_class_first) :-
    findall(Status - Citations, incident_significance([attribute(significant_impact_on_continuity_of_essential_service, true), attribute(substantial_impact_on_provision_of_digital_service, true)], Status, Citations), Answers),
    Answers == [indeterminate([entity_class]) - []].
test(provider_unsure_refers) :-
    incident_significance([attribute(entity_class, relevant_digital_service_provider), attribute(substantial_impact_on_provision_of_digital_service, unsure)], Status, []),
    Status == needs_legal_review(open_textured(substantial_impact_on_provision_of_digital_service, cite(uk_si_2018_506_reg_12_3)), [inputs_relied_on([substantial_impact_on_provision_of_digital_service - unsure])]).
test(input_problem_comes_first) :-
    findall(Status - Citations, incident_significance([attribute(entity_class, banana)], Status, Citations), Answers),
    Answers == [input_problems([wrong_type(entity_class)]) - []].
test(operator_step_is_due_to_the_competent_authority) :-
    findall(Steps, incident_reporting_steps([attribute(entity_class, operator_of_essential_services), attribute(significant_impact_on_continuity_of_essential_service, true)], Steps), Answers),
    Answers == [[step_due(incident_notification, designated_competent_authority, hours_after_awareness(72), cite(uk_si_2018_506_reg_11_3_b_i))]].
test(provider_step_is_due_to_the_information_commission) :-
    findall(Steps, incident_reporting_steps([attribute(entity_class, relevant_digital_service_provider), attribute(substantial_impact_on_provision_of_digital_service, true), attribute(digital_service_provider_has_information_to_assess_impact, true)], Steps), Answers),
    Answers == [[step_due(incident_notification, information_commission, hours_after_awareness(72), cite(uk_si_2018_506_reg_12_6_a))]].
test(provider_without_information_owes_nothing) :-
    findall(Steps, incident_reporting_steps([attribute(entity_class, relevant_digital_service_provider), attribute(substantial_impact_on_provision_of_digital_service, unsure), attribute(digital_service_provider_has_information_to_assess_impact, false)], Steps), Answers),
    Answers == [[]].
test(provider_unsure_with_information_absent_names_information) :-
    findall(Steps, incident_reporting_steps([attribute(entity_class, relevant_digital_service_provider), attribute(substantial_impact_on_provision_of_digital_service, unsure)], Steps), Answers),
    Answers == [indeterminate([digital_service_provider_has_information_to_assess_impact])].
test(provider_both_absent_names_impact_first) :-
    findall(Steps, incident_reporting_steps([attribute(entity_class, relevant_digital_service_provider)], Steps), Answers),
    Answers == [indeterminate([substantial_impact_on_provision_of_digital_service])].
test(absent_class_with_no_duty_either_way_is_empty) :-
    findall(Steps, incident_reporting_steps([attribute(significant_impact_on_continuity_of_essential_service, false), attribute(digital_service_provider_has_information_to_assess_impact, false)], Steps), Answers),
    Answers == [[]].
test(absent_class_otherwise_asks_for_class) :-
    findall(Steps, incident_reporting_steps([attribute(significant_impact_on_continuity_of_essential_service, false)], Steps), Answers),
    Answers == [indeterminate([entity_class])].
test(seventy_two_hours_is_on_time) :-
    findall(Result, reporting_step_timeliness([attribute(entity_class, operator_of_essential_services), attribute(operator_notification_without_undue_delay, true)], incident_notification, 72, Result), Answers),
    Answers == [on_time].
test(seventy_three_hours_is_late) :-
    findall(Result, reporting_step_timeliness([], incident_notification, 73, Result), Answers),
    Answers == [late(hour_limit)].
test(undue_delay_is_late_within_the_limit) :-
    reporting_step_timeliness([attribute(entity_class, relevant_digital_service_provider), attribute(provider_notification_without_undue_delay, false)], incident_notification, 10, late(without_undue_delay)).
test(unsure_delay_refers_with_its_citation) :-
    reporting_step_timeliness([attribute(entity_class, relevant_digital_service_provider), attribute(provider_notification_without_undue_delay, unsure)], incident_notification, 10, Result),
    Result == needs_legal_review(open_textured(provider_notification_without_undue_delay, cite(uk_si_2018_506_reg_12_6_a)), [inputs_relied_on([provider_notification_without_undue_delay - unsure])]).
test(absent_class_with_agreeing_keys_is_settled) :-
    reporting_step_timeliness([attribute(operator_notification_without_undue_delay, true), attribute(provider_notification_without_undue_delay, true)], incident_notification, 5, on_time).
test(absent_class_with_differing_keys_asks_for_class) :-
    findall(Result, reporting_step_timeliness([attribute(operator_notification_without_undue_delay, unsure), attribute(provider_notification_without_undue_delay, true)], incident_notification, 5, Result), Answers),
    Answers == [indeterminate([entity_class])].
test(absent_delay_key_is_named) :-
    reporting_step_timeliness([attribute(entity_class, operator_of_essential_services)], incident_notification, 0, indeterminate([operator_notification_without_undue_delay])).
test(bad_arguments_follow_profile_problems) :-
    findall(Result, reporting_step_timeliness(not_a_profile, notification, -1, Result), Answers),
    Answers == [input_problems([wrong_type(profile), wrong_type(step), wrong_type(hours_elapsed)])].
test(unbound_hours_is_a_wrong_type) :-
    reporting_step_timeliness([], incident_notification, _, input_problems([wrong_type(hours_elapsed)])).
test(a_fraction_hour_count_is_a_wrong_type) :-
    reporting_step_timeliness([], incident_notification, 5/2, input_problems([wrong_type(hours_elapsed)])).
test(latest_moment_is_three_days_later) :-
    datetime(2026, 10, 1, 9, 30, 0, AwareAt),
    notification_latest_at(AwareAt, LatestAt),
    date_diff(LatestAt, AwareAt, Difference),
    timedelta(Days, Seconds, Difference),
    Days =:= 3,
    Seconds =:= 0.
test(checklist_has_both_rows) :-
    uk_nis_regulations_incident_reporting_checklist([attribute(entity_class, operator_of_essential_services), attribute(significant_impact_on_continuity_of_essential_service, false)], Items),
    Items == [item(impact_test, not_significant, [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_2)]), item(notification_step, [], [])].
test(facade_status_projects_the_verdict) :-
    uk_nis_regulations_incident_reporting_status([attribute(entity_class, relevant_digital_service_provider), attribute(substantial_impact_on_provision_of_digital_service, true)], significant).

test(operator_true_is_not_not_significant, fail) :-
    incident_significance([attribute(entity_class, operator_of_essential_services), attribute(significant_impact_on_continuity_of_essential_service, true)], not_significant, _).
test(seventy_three_hours_is_not_on_time, fail) :-
    reporting_step_timeliness([attribute(entity_class, operator_of_essential_services), attribute(operator_notification_without_undue_delay, true)], incident_notification, 73, on_time).
