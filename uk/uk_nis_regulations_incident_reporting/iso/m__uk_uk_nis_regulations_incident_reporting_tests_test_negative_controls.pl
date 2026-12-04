% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_nis_regulations_incident_reporting_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_uk_nis_regulations_incident_reporting, [uk_nis_regulations_incident_reporting_status/2, uk_nis_regulations_incident_reporting_status_values/1, incident_significance/3, incident_reporting_steps/2, reporting_step_timeliness/4, incident_notification_content_check/3, incident_notification_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_fixtures, [uk_nis_regulations_incident_reporting_profile_for/2]).

test(the_status_table_names_both_verdicts) :-
    uk_nis_regulations_incident_reporting_status_values(StatusValues),
    StatusValues == [notification_due, notification_not_due].
test(significance_positive) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant_incident, Profile),
    incident_significance(Profile, significant, _).
test(significance_near_miss_answers_not_significant) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_insignificant_incident, Profile),
    incident_significance(Profile, not_significant, _).
test(operator_step_positive) :-
    uk_nis_regulations_incident_reporting_status([attribute(entity_class, operator_of_essential_services), attribute(significant_impact_on_continuity_of_essential_service, true)], notification_due).
test(operator_step_near_miss_not_due) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_insignificant_incident, Profile),
    incident_reporting_steps(Profile, []).
test(provider_step_positive) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_substantial_with_information, Profile),
    incident_reporting_steps(Profile, [step_due(incident_notification, information_commission, hours_after_awareness(72), cite(uk_si_2018_506_reg_12_6_a))]).
test(provider_step_near_miss_not_due) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_without_information, Profile),
    uk_nis_regulations_incident_reporting_status(Profile, notification_not_due).
test(provider_referral_positive) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_unsure_with_information, Profile),
    incident_reporting_steps(Profile, needs_legal_review(open_textured(substantial_impact_on_provision_of_digital_service, cite(uk_si_2018_506_reg_12_3)), _)).
test(provider_referral_near_miss_names_the_information) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_unsure_information_absent, Profile),
    incident_reporting_steps(Profile, indeterminate([digital_service_provider_has_information_to_assess_impact])).
test(class_absent_positive_names_the_class) :-
    uk_nis_regulations_incident_reporting_profile_for(class_absent_needs_class, Profile),
    incident_reporting_steps(Profile, indeterminate([entity_class])).
test(class_absent_near_miss_owes_nothing) :-
    uk_nis_regulations_incident_reporting_profile_for(class_absent_nothing_due, Profile),
    incident_reporting_steps(Profile, []).
test(hour_limit_positive_on_time) :-
    uk_nis_regulations_incident_reporting_profile_for(notification_complete_provider, Profile),
    reporting_step_timeliness(Profile, incident_notification, 72, on_time).
test(hour_limit_near_miss_late) :-
    uk_nis_regulations_incident_reporting_profile_for(notification_complete_provider, Profile),
    reporting_step_timeliness(Profile, incident_notification, 73, late(hour_limit)).
test(undue_delay_positive_on_time) :-
    uk_nis_regulations_incident_reporting_profile_for(notification_complete_operator, Profile),
    reporting_step_timeliness(Profile, incident_notification, 10, on_time).
test(undue_delay_near_miss_late) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_delayed_notification, Profile),
    reporting_step_timeliness(Profile, incident_notification, 10, late(without_undue_delay)).
test(operator_content_positive) :-
    uk_nis_regulations_incident_reporting_profile_for(notification_complete_operator, Profile),
    incident_notification_content_check(Profile, all_requirements_met, _).
test(operator_content_near_miss_lists_writing) :-
    uk_nis_regulations_incident_reporting_profile_for(notification_missing_writing_operator, Profile),
    incident_notification_content_check(Profile, requirements_not_met([in_writing]), _).
test(provider_content_positive) :-
    uk_nis_regulations_incident_reporting_profile_for(notification_complete_provider, Profile),
    incident_notification_content_check(Profile, all_requirements_met, _).
test(provider_content_near_miss_lists_items) :-
    uk_nis_regulations_incident_reporting_profile_for(notification_missing_items_provider, Profile),
    incident_notification_content_check(Profile, requirements_not_met([in_writing, duration_of_incident]), _).
test(period_end_positive) :-
    incident_notification_period_end(date(9999, 12, 28), 0, period_end(date(9999, 12, 31), 1)).
test(period_end_near_miss_refused) :-
    incident_notification_period_end(date(9999, 12, 29), 0, input_problems([wrong_type(awareness_date)])).
test(other_reading_positive_same_hour) :-
    notification_period_end_other_reading(date(2026, 12, 1), 1, drafters_reading(start_of_hour), period_end(date(2026, 12, 4), 1)).
test(other_reading_near_miss_hour_zero) :-
    notification_period_end_other_reading(date(2026, 12, 1), 0, drafters_reading(start_of_hour), period_end(date(2026, 12, 3), 24)).
test(input_check_positive_reports) :-
    uk_nis_regulations_incident_reporting_profile_for(malformed_profile, Profile),
    incident_significance(Profile, input_problems([unknown_key(unknown_flag)]), []).
test(input_check_near_miss_answers) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_impact_absent, Profile),
    incident_significance(Profile, indeterminate([significant_impact_on_continuity_of_essential_service]), []).

test(significance_near_miss_is_not_significant, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_insignificant_incident, Profile),
    incident_significance(Profile, significant, _).
test(operator_step_near_miss_has_no_step, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_insignificant_incident, Profile),
    incident_reporting_steps(Profile, [_]).
test(provider_step_near_miss_is_not_due, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_without_information, Profile),
    uk_nis_regulations_incident_reporting_status(Profile, notification_due).
test(provider_referral_near_miss_does_not_refer, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_unsure_information_absent, Profile),
    incident_reporting_steps(Profile, needs_legal_review(_, _)).
test(class_absent_near_miss_does_not_ask_for_the_class, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(class_absent_nothing_due, Profile),
    incident_reporting_steps(Profile, indeterminate(_)).
test(hour_limit_near_miss_is_not_on_time, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(notification_complete_provider, Profile),
    reporting_step_timeliness(Profile, incident_notification, 73, on_time).
test(undue_delay_near_miss_is_not_on_time, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_delayed_notification, Profile),
    reporting_step_timeliness(Profile, incident_notification, 10, on_time).
test(operator_content_near_miss_is_not_met, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(notification_missing_writing_operator, Profile),
    incident_notification_content_check(Profile, all_requirements_met, _).
test(provider_content_near_miss_is_not_met, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(notification_missing_items_provider, Profile),
    incident_notification_content_check(Profile, all_requirements_met, _).
test(period_end_near_miss_has_no_end, fail) :-
    incident_notification_period_end(date(9999, 12, 29), 0, period_end(_, _)).
test(other_reading_near_miss_never_hour_zero, fail) :-
    notification_period_end_other_reading(date(2026, 12, 1), 0, _, period_end(_, 0)).
test(input_check_near_miss_has_no_problem, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_impact_absent, Profile),
    incident_significance(Profile, input_problems(_), _).

cp_test_names([the_status_table_names_both_verdicts, significance_positive, significance_near_miss_answers_not_significant, operator_step_positive, operator_step_near_miss_not_due, provider_step_positive, provider_step_near_miss_not_due, provider_referral_positive, provider_referral_near_miss_names_the_information, class_absent_positive_names_the_class, class_absent_near_miss_owes_nothing, hour_limit_positive_on_time, hour_limit_near_miss_late, undue_delay_positive_on_time, undue_delay_near_miss_late, operator_content_positive, operator_content_near_miss_lists_writing, provider_content_positive, provider_content_near_miss_lists_items, period_end_positive, period_end_near_miss_refused, other_reading_positive_same_hour, other_reading_near_miss_hour_zero, input_check_positive_reports, input_check_near_miss_answers]).
cp_test_fail_names([significance_near_miss_is_not_significant, operator_step_near_miss_has_no_step, provider_step_near_miss_is_not_due, provider_referral_near_miss_does_not_refer, class_absent_near_miss_does_not_ask_for_the_class, hour_limit_near_miss_is_not_on_time, undue_delay_near_miss_is_not_on_time, operator_content_near_miss_is_not_met, provider_content_near_miss_is_not_met, period_end_near_miss_has_no_end, other_reading_near_miss_never_hour_zero, input_check_near_miss_has_no_problem]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
