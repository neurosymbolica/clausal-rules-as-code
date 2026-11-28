% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_nis_regulations_incident_reporting_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_uk_nis_regulations_incident_reporting, [incident_significance/3, incident_reporting_steps/2, reporting_step_timeliness/4, uk_nis_regulations_incident_reporting_status/2, uk_nis_regulations_incident_reporting_status_values/1]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_fixtures, [uk_nis_regulations_incident_reporting_profile_for/2]).

test(the_status_table_has_a_near_miss_atom) :-
    uk_nis_regulations_incident_reporting_status_values(StatusValues),
    StatusValues == [significant, not_significant].
test(operator_significant_is_significant) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    uk_nis_regulations_incident_reporting_status(Profile, significant).
test(operator_not_significant_is_not_significant) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_not_significant, Profile),
    uk_nis_regulations_incident_reporting_status(Profile, not_significant).
test(provider_substantial_is_significant) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_substantial_with_information, Profile),
    uk_nis_regulations_incident_reporting_status(Profile, significant).
test(operator_unsure_refers) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_impact_unsure, Profile),
    incident_significance(Profile, needs_legal_review(open_textured(significant_impact_on_continuity_of_essential_service, cite(uk_si_2018_506_reg_11_1)), _), []).
test(absent_class_is_asked_for) :-
    incident_significance([attribute(significant_impact_on_continuity_of_essential_service, true)], indeterminate([entity_class]), []).
test(operator_significant_owes_a_notification) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    incident_reporting_steps(Profile, [step_due(incident_notification, designated_competent_authority, hours_after_awareness(72), cite(uk_si_2018_506_reg_11_3_b_i))]).
test(operator_not_significant_owes_nothing) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_not_significant, Profile),
    incident_reporting_steps(Profile, []).
test(provider_with_information_owes_a_notification) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_substantial_with_information, Profile),
    incident_reporting_steps(Profile, [step_due(incident_notification, information_commission, hours_after_awareness(72), cite(uk_si_2018_506_reg_12_6_a))]).
test(provider_unsure_information_absent_asks_for_information) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_unsure_information_absent, Profile),
    incident_reporting_steps(Profile, indeterminate([digital_service_provider_has_information_to_assess_impact])).
test(provider_unsure_with_information_refers) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_unsure_with_information, Profile),
    incident_reporting_steps(Profile, needs_legal_review(open_textured(substantial_impact_on_provision_of_digital_service, cite(uk_si_2018_506_reg_12_3)), _)).
test(absent_class_with_no_duty_either_way_owes_nothing) :-
    uk_nis_regulations_incident_reporting_profile_for(class_absent_no_duty, Profile),
    incident_reporting_steps(Profile, []).
test(absent_class_with_a_possible_duty_asks_for_the_class) :-
    uk_nis_regulations_incident_reporting_profile_for(class_absent_duty_possible, Profile),
    incident_reporting_steps(Profile, indeterminate([entity_class])).
test(at_the_limit_is_on_time) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_substantial_with_information, Profile),
    reporting_step_timeliness(Profile, incident_notification, 72, on_time).
test(one_hour_past_the_limit_is_late) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_substantial_with_information, Profile),
    reporting_step_timeliness(Profile, incident_notification, 73, late(hour_limit)).
test(undue_delay_within_the_limit_is_late) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_substantial_without_information, Profile),
    reporting_step_timeliness(Profile, incident_notification, 10, late(without_undue_delay)).
test(operator_unsure_delay_refers_with_the_operator_citation) :-
    reporting_step_timeliness([attribute(entity_class, operator_of_essential_services), attribute(operator_notification_without_undue_delay, unsure)], incident_notification, 10, needs_legal_review(open_textured(operator_notification_without_undue_delay, cite(uk_si_2018_506_reg_11_3_b_i)), _)).
test(absent_class_agreeing_judgements_are_on_time) :-
    uk_nis_regulations_incident_reporting_profile_for(class_absent_delay_agreeing, Profile),
    reporting_step_timeliness(Profile, incident_notification, 10, on_time).
test(absent_class_both_false_is_late) :-
    reporting_step_timeliness([attribute(operator_notification_without_undue_delay, false), attribute(provider_notification_without_undue_delay, false)], incident_notification, 10, late(without_undue_delay)).
test(absent_class_differing_judgements_ask_for_the_class) :-
    reporting_step_timeliness([attribute(operator_notification_without_undue_delay, true), attribute(provider_notification_without_undue_delay, false)], incident_notification, 10, indeterminate([entity_class])).
test(a_duplicate_key_is_an_input_problem) :-
    uk_nis_regulations_incident_reporting_profile_for(duplicate_key_profile, Profile),
    incident_significance(Profile, input_problems([duplicate_key(entity_class)]), []).

test(operator_not_significant_near_miss_is_not_significant_status, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_not_significant, Profile),
    uk_nis_regulations_incident_reporting_status(Profile, significant).
test(provider_not_substantial_near_miss_is_not_significant_status, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_not_substantial, Profile),
    uk_nis_regulations_incident_reporting_status(Profile, significant).
test(operator_decided_impact_does_not_refer, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    incident_significance(Profile, needs_legal_review(_, _), _).
test(present_class_is_not_asked_for, fail) :-
    incident_significance([attribute(entity_class, operator_of_essential_services), attribute(significant_impact_on_continuity_of_essential_service, true)], indeterminate([entity_class]), _).
test(operator_not_significant_owes_no_notification, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_not_significant, Profile),
    incident_reporting_steps(Profile, [step_due(_, _, _, _)]).
test(provider_without_information_owes_no_notification, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_substantial_without_information, Profile),
    incident_reporting_steps(Profile, [step_due(_, _, _, _)]).
test(provider_not_substantial_owes_no_notification, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_not_substantial, Profile),
    incident_reporting_steps(Profile, [step_due(_, _, _, _)]).
test(provider_unsure_with_information_asks_for_nothing, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_unsure_with_information, Profile),
    incident_reporting_steps(Profile, indeterminate(_)).
test(absent_class_with_a_possible_duty_is_not_empty, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(class_absent_duty_possible, Profile),
    incident_reporting_steps(Profile, []).
test(one_hour_past_the_limit_is_not_on_time, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_substantial_with_information, Profile),
    reporting_step_timeliness(Profile, incident_notification, 73, on_time).
test(at_the_limit_is_not_late_by_hours, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_substantial_with_information, Profile),
    reporting_step_timeliness(Profile, incident_notification, 72, late(hour_limit)).
test(no_undue_delay_within_the_limit_is_not_late, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_substantial_with_information, Profile),
    reporting_step_timeliness(Profile, incident_notification, 10, late(_)).
test(operator_unsure_delay_does_not_cite_the_provider, fail) :-
    reporting_step_timeliness([attribute(entity_class, operator_of_essential_services), attribute(operator_notification_without_undue_delay, unsure)], incident_notification, 10, needs_legal_review(open_textured(_, cite(uk_si_2018_506_reg_12_6_a)), _)).
test(absent_class_differing_judgements_are_not_on_time, fail) :-
    reporting_step_timeliness([attribute(operator_notification_without_undue_delay, true), attribute(provider_notification_without_undue_delay, false)], incident_notification, 10, on_time).
test(a_single_class_key_is_no_input_problem, fail) :-
    incident_significance([attribute(entity_class, operator_of_essential_services)], input_problems(_), _).

cp_test_names([the_status_table_has_a_near_miss_atom, operator_significant_is_significant, operator_not_significant_is_not_significant, provider_substantial_is_significant, operator_unsure_refers, absent_class_is_asked_for, operator_significant_owes_a_notification, operator_not_significant_owes_nothing, provider_with_information_owes_a_notification, provider_unsure_information_absent_asks_for_information, provider_unsure_with_information_refers, absent_class_with_no_duty_either_way_owes_nothing, absent_class_with_a_possible_duty_asks_for_the_class, at_the_limit_is_on_time, one_hour_past_the_limit_is_late, undue_delay_within_the_limit_is_late, operator_unsure_delay_refers_with_the_operator_citation, absent_class_agreeing_judgements_are_on_time, absent_class_both_false_is_late, absent_class_differing_judgements_ask_for_the_class, a_duplicate_key_is_an_input_problem]).
cp_test_fail_names([operator_not_significant_near_miss_is_not_significant_status, provider_not_substantial_near_miss_is_not_significant_status, operator_decided_impact_does_not_refer, present_class_is_not_asked_for, operator_not_significant_owes_no_notification, provider_without_information_owes_no_notification, provider_not_substantial_owes_no_notification, provider_unsure_with_information_asks_for_nothing, absent_class_with_a_possible_duty_is_not_empty, one_hour_past_the_limit_is_not_on_time, at_the_limit_is_not_late_by_hours, no_undue_delay_within_the_limit_is_not_late, operator_unsure_delay_does_not_cite_the_provider, absent_class_differing_judgements_are_not_on_time, a_single_class_key_is_no_input_problem]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
