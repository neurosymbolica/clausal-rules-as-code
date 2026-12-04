% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_nis_regulations_incident_reporting_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_queries, [uk_nis_regulations_incident_reporting_profile_keys/1, uk_nis_regulations_incident_reporting_what_if/4, uk_nis_regulations_incident_reporting_deadline/4, significant/0, unsure/0, incident_notification/0, late/1, drafters_reading/1, step_due/4]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_kernel, [uk_nis_regulations_incident_reporting_input_problems/2]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_fixtures, [uk_nis_regulations_incident_reporting_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    uk_nis_regulations_incident_reporting_profile_keys(ProfileKeys),
    ProfileKeys == [entity_class, significant_impact_on_continuity_of_essential_service, substantial_impact_on_provision_of_digital_service, digital_service_provider_has_information_to_assess_impact, operator_notification_without_undue_delay, provider_notification_without_undue_delay, notification_made_in_writing, notification_gives_name_and_services, notification_gives_time_incident_occurred, notification_gives_duration_of_incident, notification_gives_nature_and_impact_of_incident, notification_gives_cross_border_impact_information, notification_gives_other_helpful_information, notification_in_form_and_manner_determined_by_competent_authority, notification_sufficient_to_determine_cross_border_significance].
test(re_exported_input_check_accepts_a_fixture) :-
    uk_nis_regulations_incident_reporting_profile_for(notification_complete_provider, Profile),
    uk_nis_regulations_incident_reporting_input_problems(Profile, []).
test(what_if_replaces_a_present_key_without_duplicating_it) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_without_information, Profile),
    findall(Status, uk_nis_regulations_incident_reporting_what_if(Profile, digital_service_provider_has_information_to_assess_impact, true, Status), Statuses),
    Statuses == [notification_due].
test(what_if_unsure_impact_refers) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant_incident, Profile),
    uk_nis_regulations_incident_reporting_what_if(Profile, significant_impact_on_continuity_of_essential_service, unsure, Status),
    Status == needs_legal_review(open_textured(significant_impact_on_continuity_of_essential_service, cite(uk_si_2018_506_reg_11_1)), [inputs_relied_on([significant_impact_on_continuity_of_essential_service - unsure])]).
test(what_if_changing_the_class_changes_the_test) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant_incident, Profile),
    uk_nis_regulations_incident_reporting_what_if(Profile, entity_class, relevant_digital_service_provider, Status),
    Status == indeterminate([substantial_impact_on_provision_of_digital_service]).
test(what_if_with_a_bad_value_reports_it) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant_incident, Profile),
    uk_nis_regulations_incident_reporting_what_if(Profile, entity_class, other, Status),
    Status == input_problems([wrong_type(entity_class)]).
test(deadline_for_a_due_provider_notification) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_substantial_with_information, Profile),
    findall(Deadline, uk_nis_regulations_incident_reporting_deadline(Profile, date(2026, 12, 31), 23, Deadline), Deadlines),
    Deadlines == [notification_deadline(incident_notification, information_commission, period_end(date(2027, 1, 3), 24), if_missed(late(hour_limit)), cite(uk_si_2018_506_reg_12_6_a))].
test(deadline_passes_on_a_missing_key) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_impact_absent, Profile),
    uk_nis_regulations_incident_reporting_deadline(Profile, date(2026, 12, 1), 10, Deadline),
    Deadline == indeterminate([significant_impact_on_continuity_of_essential_service]).
test(deadline_passes_on_a_referral) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_impact_unsure, Profile),
    uk_nis_regulations_incident_reporting_deadline(Profile, date(2026, 12, 1), 10, Deadline),
    Deadline == needs_legal_review(open_textured(significant_impact_on_continuity_of_essential_service, cite(uk_si_2018_506_reg_11_1)), [inputs_relied_on([significant_impact_on_continuity_of_essential_service - unsure])]).
test(deadline_classless_nothing_due) :-
    uk_nis_regulations_incident_reporting_profile_for(class_absent_nothing_due, Profile),
    uk_nis_regulations_incident_reporting_deadline(Profile, date(2026, 12, 1), 10, no_notification_due).
test(deadline_argument_problem_on_a_good_profile) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant_incident, Profile),
    uk_nis_regulations_incident_reporting_deadline(Profile, date(2026, 12, 1), 24, Deadline),
    Deadline == input_problems([wrong_type(awareness_hour)]).
test(deadline_all_problems_profile_first) :-
    uk_nis_regulations_incident_reporting_profile_for(malformed_profile, Profile),
    uk_nis_regulations_incident_reporting_deadline(Profile, date(2027, 2, 29), 24, Deadline),
    Deadline == input_problems([unknown_key(unknown_flag), wrong_type(awareness_date), wrong_type(awareness_hour)]).
test(root_names_and_constructors_are_defined) :-
    significant,
    unsure,
    incident_notification,
    late(hour_limit),
    late(without_undue_delay),
    drafters_reading(start_of_hour),
    step_due(incident_notification, information_commission, hours_after_awareness(72), cite(uk_si_2018_506_reg_12_6_a)).

test(late_has_no_third_requirement, fail) :-
    late(on_time).

cp_test_names([profile_keys_are_the_contract_keys, re_exported_input_check_accepts_a_fixture, what_if_replaces_a_present_key_without_duplicating_it, what_if_unsure_impact_refers, what_if_changing_the_class_changes_the_test, what_if_with_a_bad_value_reports_it, deadline_for_a_due_provider_notification, deadline_passes_on_a_missing_key, deadline_passes_on_a_referral, deadline_classless_nothing_due, deadline_argument_problem_on_a_good_profile, deadline_all_problems_profile_first, root_names_and_constructors_are_defined]).
cp_test_fail_names([late_has_no_third_requirement]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
