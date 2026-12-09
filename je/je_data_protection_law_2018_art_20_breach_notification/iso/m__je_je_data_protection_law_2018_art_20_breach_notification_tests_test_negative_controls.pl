% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [breach_notification_verdict/4, breach_notification_verdict_status_values/1, notification_obligation/2, authority_notification_content_check/2, data_subject_communication_check/2, authority_notification_period_end/3, notification_position/3]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_fixtures, [je_data_protection_law_2018_art_20_breach_notification_profile_for/2, je_data_protection_law_2018_art_20_breach_notification_assess/2]).

test(the_status_table_has_a_near_miss_atom) :-
    breach_notification_verdict_status_values(StatusValues),
    StatusValues = [_, _|_].
test(eligible_and_ineligible_are_table_atoms) :-
    breach_notification_verdict_status_values(StatusValues),
    member(eligible, StatusValues),
    member(ineligible, StatusValues).
test(seventy_two_hours_is_eligible) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(notification_at_72_hours, breach_notification_verdict_verdict(eligible, _)).
test(seventy_three_hours_without_reasons_lacks_reasons) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(notification_at_73_hours_without_reasons, breach_notification_verdict_verdict(notification_requirement_not_met(reasons_for_delay), _)).
test(an_unlikely_risk_is_ineligible) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, true)], 10, ineligible, [cite(je_dp_law_2018_art_20_p_1)]).
test(a_likely_risk_prompt_written_is_eligible) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_made_without_undue_delay, true)], 10, eligible, _).
test(not_in_writing_fails_the_form) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(notification_not_in_writing, breach_notification_verdict_verdict(notification_requirement_not_met(in_writing), _)).
test(in_writing_late_without_reasons_lacks_reasons) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_accompanied_by_reasons_for_delay, false)], 100, notification_requirement_not_met(reasons_for_delay), _).
test(unduly_delayed_within_72_hours_fails) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(notification_unduly_delayed_within_72_hours, breach_notification_verdict_verdict(notification_requirement_not_met(without_undue_delay), _)).
test(a_prompt_notification_is_eligible) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(prompt_written_notification, breach_notification_verdict_verdict(eligible, _)).
test(justified_reasons_are_eligible) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(late_notification_with_justified_reasons, breach_notification_verdict_verdict(eligible, _)).
test(unjustified_reasons_refer) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(late_notification_with_unjustified_reasons, breach_notification_verdict_verdict(needs_legal_review(open_textured(delay_justified_by_reasons, cite(je_dp_law_2018_art_20_p_2)), _), [])).
test(a_false_breach_key_is_not_a_personal_data_breach) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(incident_not_a_personal_data_breach, breach_notification_verdict_verdict(not_a_personal_data_breach, _)).
test(a_true_breach_key_is_eligible) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(incident_confirmed_as_personal_data_breach, breach_notification_verdict_verdict(eligible, _)).
test(a_processor_notifies_the_controller) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(processor_aware_of_breach, Profile),
    notification_obligation(Profile, [notify_controller(cite(je_dp_law_2018_art_22_p_1_g))]).
test(protection_measures_remove_the_communication) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(controller_protection_measures_applied, Profile),
    notification_obligation(Profile, [_, _, no_communication_required(cite(je_dp_law_2018_art_20_p_7))]).
test(without_protection_measures_the_data_subjects_are_told) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(controller_high_risk_must_communicate, Profile),
    notification_obligation(Profile, [_, _, communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_6))]).
test(disproportionate_effort_gives_a_public_communication) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(controller_disproportionate_effort, Profile),
    notification_obligation(Profile, [_, _, public_communication_or_similar_measure(cite(je_dp_law_2018_art_20_p_7_c))]).
test(no_high_risk_owes_no_communication_under_20_6) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(controller_breach_not_high_risk, Profile),
    notification_obligation(Profile, [_, _, no_communication_required(cite(je_dp_law_2018_art_20_p_6))]).
test(a_required_communication_cites_20_8) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(controller_authority_required_communication, Profile),
    notification_obligation(Profile, [_, _, communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_8))]).
test(missing_items_may_follow_in_phases) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(notification_missing_nature_in_phases, Profile),
    authority_notification_content_check(Profile, information_to_follow_in_phases([nature_of_breach])).
test(without_phases_items_are_not_met) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(notification_missing_nature_no_phases, Profile),
    authority_notification_content_check(Profile, requirements_not_met([nature_of_breach])).
test(a_complete_notification_meets_every_requirement) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(complete_authority_notification, Profile),
    authority_notification_content_check(Profile, all_requirements_met).
test(a_complete_communication_meets_every_requirement) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(complete_data_subject_communication, Profile),
    data_subject_communication_check(Profile, all_requirements_met).
test(an_unduly_delayed_communication_lists_the_delay) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(communication_unduly_delayed, Profile),
    data_subject_communication_check(Profile, requirements_not_met([without_undue_delay])).
test(seventy_two_hours_are_within) :-
    notification_position(72, within_72_hours, [cite(je_dp_law_2018_art_20_p_1)]).
test(seventy_three_hours_are_after) :-
    notification_position(73, after_72_hours, [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]).
test(the_own_end_of_hour_10_is_hour_11) :-
    authority_notification_period_end(date(2025, 10, 31), 10, period_end(date(2025, 11, 3), 11)).

test(seventy_three_hours_without_reasons_is_not_eligible, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(notification_at_73_hours_without_reasons, breach_notification_verdict_verdict(eligible, _)).
test(a_likely_risk_is_not_ineligible, fail) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_made_without_undue_delay, true)], 10, ineligible, _).
test(in_writing_does_not_fail_the_form, fail) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_accompanied_by_reasons_for_delay, false)], 100, notification_requirement_not_met(in_writing), _).
test(a_prompt_notification_is_not_unduly_delayed, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(prompt_written_notification, breach_notification_verdict_verdict(notification_requirement_not_met(without_undue_delay), _)).
test(unjustified_reasons_are_not_eligible, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(late_notification_with_unjustified_reasons, breach_notification_verdict_verdict(eligible, _)).
test(unjustified_reasons_are_never_ineligible, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(late_notification_with_unjustified_reasons, breach_notification_verdict_verdict(ineligible, _)).
test(a_true_breach_key_is_not_that, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(incident_confirmed_as_personal_data_breach, breach_notification_verdict_verdict(not_a_personal_data_breach, _)).
test(a_controller_does_not_notify_the_controller, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(controller_high_risk_must_communicate, Profile),
    notification_obligation(Profile, [notify_controller(_)]).
test(without_protection_measures_communication_is_owed, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(controller_high_risk_must_communicate, Profile),
    notification_obligation(Profile, [_, _, no_communication_required(_)]).
test(without_disproportionate_effort_no_public_communication, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(controller_high_risk_must_communicate, Profile),
    notification_obligation(Profile, [_, _, public_communication_or_similar_measure(_)]).
test(a_required_communication_is_not_waived, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(controller_authority_required_communication, Profile),
    notification_obligation(Profile, [_, _, no_communication_required(_)]).
test(without_phases_items_do_not_follow, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(notification_missing_nature_no_phases, Profile),
    authority_notification_content_check(Profile, information_to_follow_in_phases(_)).
test(an_incomplete_notification_does_not_meet_every_requirement, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(notification_categories_possible_not_given, Profile),
    authority_notification_content_check(Profile, all_requirements_met).
test(an_unduly_delayed_communication_does_not, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(communication_unduly_delayed, Profile),
    data_subject_communication_check(Profile, all_requirements_met).
test(seventy_three_hours_are_not_within, fail) :-
    notification_position(73, within_72_hours, _).
test(the_own_end_of_hour_10_is_not_hour_10, fail) :-
    authority_notification_period_end(date(2025, 10, 31), 10, period_end(_, 10)).

cp_test_names([the_status_table_has_a_near_miss_atom, eligible_and_ineligible_are_table_atoms, seventy_two_hours_is_eligible, seventy_three_hours_without_reasons_lacks_reasons, an_unlikely_risk_is_ineligible, a_likely_risk_prompt_written_is_eligible, not_in_writing_fails_the_form, in_writing_late_without_reasons_lacks_reasons, unduly_delayed_within_72_hours_fails, a_prompt_notification_is_eligible, justified_reasons_are_eligible, unjustified_reasons_refer, a_false_breach_key_is_not_a_personal_data_breach, a_true_breach_key_is_eligible, a_processor_notifies_the_controller, protection_measures_remove_the_communication, without_protection_measures_the_data_subjects_are_told, disproportionate_effort_gives_a_public_communication, no_high_risk_owes_no_communication_under_20_6, a_required_communication_cites_20_8, missing_items_may_follow_in_phases, without_phases_items_are_not_met, a_complete_notification_meets_every_requirement, a_complete_communication_meets_every_requirement, an_unduly_delayed_communication_lists_the_delay, seventy_two_hours_are_within, seventy_three_hours_are_after, the_own_end_of_hour_10_is_hour_11]).
cp_test_fail_names([seventy_three_hours_without_reasons_is_not_eligible, a_likely_risk_is_not_ineligible, in_writing_does_not_fail_the_form, a_prompt_notification_is_not_unduly_delayed, unjustified_reasons_are_not_eligible, unjustified_reasons_are_never_ineligible, a_true_breach_key_is_not_that, a_controller_does_not_notify_the_controller, without_protection_measures_communication_is_owed, without_disproportionate_effort_no_public_communication, a_required_communication_is_not_waived, without_phases_items_do_not_follow, an_incomplete_notification_does_not_meet_every_requirement, an_unduly_delayed_communication_does_not, seventy_three_hours_are_not_within, the_own_end_of_hour_10_is_not_hour_10]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
