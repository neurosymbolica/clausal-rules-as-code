% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_nis_regulations_incident_reporting_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_uk_nis_regulations_incident_reporting, [incident_significance/3, incident_reporting_steps/2, reporting_step_timeliness/4, incident_notification_content_check/3, incident_notification_period_end/3, notification_period_end_other_reading/4, uk_nis_regulations_incident_reporting_status/2, uk_nis_regulations_incident_reporting_status_values/1]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_kernel, [uk_nis_regulations_incident_reporting_input_problems/2]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_fixtures, [uk_nis_regulations_incident_reporting_profile_for/2]).

test(facade_status_holds_bound) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant_incident, Profile),
    uk_nis_regulations_incident_reporting_status(Profile, notification_due).
test(operator_significant_bound) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant_incident, Profile),
    incident_significance(Profile, significant, [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_2)]).
test(provider_not_significant_bound) :-
    incident_significance([attribute(entity_class, relevant_digital_service_provider), attribute(substantial_impact_on_provision_of_digital_service, false)], not_significant, [cite(uk_si_2018_506_reg_12_3), cite(uk_si_2018_506_reg_12_7)]).
test(provider_step_bound) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_substantial_with_information, Profile),
    incident_reporting_steps(Profile, [step_due(incident_notification, information_commission, hours_after_awareness(72), cite(uk_si_2018_506_reg_12_6_a))]).
test(provider_without_information_bound_empty) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_without_information, Profile),
    incident_reporting_steps(Profile, []).
test(timeliness_bound_on_time_at_the_limit) :-
    uk_nis_regulations_incident_reporting_profile_for(notification_complete_operator, Profile),
    reporting_step_timeliness(Profile, incident_notification, 72, on_time).
test(timeliness_bound_late_for_delay) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_delayed_notification, Profile),
    reporting_step_timeliness(Profile, incident_notification, 1, late(without_undue_delay)).
test(content_bound_all_met) :-
    uk_nis_regulations_incident_reporting_profile_for(notification_complete_provider, Profile),
    incident_notification_content_check(Profile, all_requirements_met, [cite(uk_si_2018_506_reg_12_3), cite(uk_si_2018_506_reg_12_5), cite(uk_si_2018_506_reg_12_6_b)]).
test(content_bound_missing_writing) :-
    uk_nis_regulations_incident_reporting_profile_for(notification_missing_writing_operator, Profile),
    incident_notification_content_check(Profile, requirements_not_met([in_writing]), [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_3_a), cite(uk_si_2018_506_reg_11_3_b_ii), cite(uk_si_2018_506_reg_11_4)]).
test(period_end_bound) :-
    incident_notification_period_end(date(2026, 12, 1), 10, period_end(date(2026, 12, 4), 11)).
test(other_reading_bound) :-
    notification_period_end_other_reading(date(2026, 12, 1), 10, drafters_reading(start_of_hour), period_end(date(2026, 12, 4), 10)).
test(an_atom_is_not_a_profile) :-
    incident_reporting_steps(not_a_profile, input_problems([wrong_type(profile)])).
test(an_unbound_profile_is_not_a_profile) :-
    incident_significance(_, Status, Citations),
    Status == input_problems([wrong_type(profile)]),
    Citations == [].
test(contract_problems_in_contract_order_then_unknown_keys) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(foo, 1), attribute(notification_made_in_writing, unsure), attribute(entity_class, other)], Problems),
    Problems == [wrong_type(entity_class), wrong_type(notification_made_in_writing), unknown_key(foo)].
test(a_duplicate_judgement_key_is_only_a_duplicate) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(notification_gives_duration_of_incident, maybe), attribute(notification_gives_duration_of_incident, true)], Problems),
    Problems == [duplicate_key(notification_gives_duration_of_incident)].
test(a_judgement_key_accepts_unsure) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(notification_sufficient_to_determine_cross_border_significance, unsure)], []).
test(content_check_reports_input_problems) :-
    incident_notification_content_check([attribute(digital_service_provider_has_information_to_assess_impact, unsure)], input_problems([wrong_type(digital_service_provider_has_information_to_assess_impact)]), []).
test(a_float_hour_count_is_wrong_type) :-
    reporting_step_timeliness([], incident_notification, 1.5, input_problems([wrong_type(hours_elapsed)])).
test(an_unbound_hour_count_is_wrong_type) :-
    reporting_step_timeliness([], incident_notification, _, Result),
    Result == input_problems([wrong_type(hours_elapsed)]).
test(a_wrong_step_is_wrong_type) :-
    reporting_step_timeliness([], notification, 3, input_problems([wrong_type(step)])).
test(an_atom_date_is_wrong_type) :-
    incident_notification_period_end('2026-12-01', 10, input_problems([wrong_type(awareness_date)])).
test(a_non_leap_century_day_is_wrong_type) :-
    incident_notification_period_end(date(1900, 2, 29), 10, input_problems([wrong_type(awareness_date)])).
test(a_leap_century_day_is_accepted) :-
    incident_notification_period_end(date(2000, 2, 29), 10, period_end(date(2000, 3, 3), 11)).
test(hour_24_is_wrong_type_and_the_label_stays) :-
    notification_period_end_other_reading(date(2026, 12, 1), 24, drafters_reading(start_of_hour), input_problems([wrong_type(awareness_hour)])).
test(a_negative_hour_is_wrong_type) :-
    incident_notification_period_end(date(2026, 12, 1), -1, input_problems([wrong_type(awareness_hour)])).

test(facade_other_table_status_is_rejected, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant_incident, Profile),
    uk_nis_regulations_incident_reporting_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, notification_due),
    uk_nis_regulations_incident_reporting_status(Profile, Other).
test(operator_significant_bound_opposite_is_rejected, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant_incident, Profile),
    incident_significance(Profile, not_significant, _).

cp_test_names([facade_status_holds_bound, operator_significant_bound, provider_not_significant_bound, provider_step_bound, provider_without_information_bound_empty, timeliness_bound_on_time_at_the_limit, timeliness_bound_late_for_delay, content_bound_all_met, content_bound_missing_writing, period_end_bound, other_reading_bound, an_atom_is_not_a_profile, an_unbound_profile_is_not_a_profile, contract_problems_in_contract_order_then_unknown_keys, a_duplicate_judgement_key_is_only_a_duplicate, a_judgement_key_accepts_unsure, content_check_reports_input_problems, a_float_hour_count_is_wrong_type, an_unbound_hour_count_is_wrong_type, a_wrong_step_is_wrong_type, an_atom_date_is_wrong_type, a_non_leap_century_day_is_wrong_type, a_leap_century_day_is_accepted, hour_24_is_wrong_type_and_the_label_stays, a_negative_hour_is_wrong_type]).
cp_test_fail_names([facade_other_table_status_is_rejected, operator_significant_bound_opposite_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
