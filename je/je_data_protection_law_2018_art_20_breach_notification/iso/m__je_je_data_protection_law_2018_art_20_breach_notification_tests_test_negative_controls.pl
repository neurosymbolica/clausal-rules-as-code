% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [breach_notification_verdict/4, notification_obligation/2, authority_notification_content_check/2, data_subject_communication_check/2, breach_notification_verdict_status_values/1]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_fixtures, [je_data_protection_law_2018_art_20_breach_notification_profile_for/2, je_data_protection_law_2018_art_20_breach_notification_assess/2]).

verdict_of(Subject, Status) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(Subject, breach_notification_verdict_verdict(Status, _Citations)).

obligation_of(Subject, Obligation) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(Subject, Profile),
    notification_obligation(Profile, Obligation).

notification_content_of(Subject, Result) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(Subject, Profile),
    authority_notification_content_check(Profile, Result).

communication_content_of(Subject, Result) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(Subject, Profile),
    data_subject_communication_check(Profile, Result).

test(the_status_table_has_a_near_miss_atom) :-
    breach_notification_verdict_status_values(StatusValues),
    StatusValues = [_, _|_].
test(no_duty_positive) :-
    verdict_of(verdict_unlikely_risk_however_late, ineligible).
test(no_duty_near_miss_asks_for_the_risk_judgement) :-
    verdict_of(verdict_risk_judgement_missing, indeterminate([breach_unlikely_to_result_in_risk])).
test(written_form_positive) :-
    verdict_of(verdict_not_in_writing, notification_requirement_not_met(in_writing)).
test(written_form_near_miss_reads_the_timing) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true)], 10, indeterminate([notification_made_without_undue_delay]), []).
test(boundary_positive_at_72_hours) :-
    verdict_of(verdict_in_time_at_72_hours, eligible).
test(boundary_near_miss_at_73_hours) :-
    verdict_of(verdict_late_at_73_hours_reasons_not_stated, indeterminate([notification_accompanied_by_reasons_for_delay])).
test(undue_delay_positive) :-
    verdict_of(verdict_unduly_delayed_within_72_hours, notification_requirement_not_met(without_undue_delay)).
test(undue_delay_near_miss_is_eligible) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_made_without_undue_delay, true)], 10, eligible, [cite(je_dp_law_2018_art_20_p_1)]).
test(no_reasons_positive) :-
    verdict_of(verdict_late_without_reasons, notification_requirement_not_met(reasons_for_delay)).
test(no_reasons_near_miss_with_justified_reasons) :-
    verdict_of(verdict_late_with_justified_reasons, eligible).
test(unjustified_reasons_refer) :-
    verdict_of(verdict_late_with_unjustified_reasons, needs_legal_review(open_textured(delay_justified_by_reasons, cite(je_dp_law_2018_art_20_p_2)), _)).
test(unsure_risk_refers) :-
    verdict_of(verdict_risk_unsure, needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)), _)).
test(contradiction_positive) :-
    verdict_of(input_contradictory_risk, input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])])).
test(contradiction_near_miss_is_ineligible) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, true), attribute(breach_likely_to_result_in_high_risk, false)], 10, ineligible, [cite(je_dp_law_2018_art_20_p_1)]).
test(processor_positive) :-
    obligation_of(obligation_processor, [notify_controller(cite(je_dp_law_2018_art_22_p_1_g))]).
test(processor_near_miss_controller_asks_for_the_risk) :-
    notification_obligation([attribute(party_role, controller)], indeterminate([breach_unlikely_to_result_in_risk])).
test(no_high_risk_positive) :-
    obligation_of(obligation_no_high_risk, [_, _, no_communication_required(cite(je_dp_law_2018_art_20_p_6))]).
test(no_high_risk_near_miss_communicates) :-
    obligation_of(obligation_communicate_to_data_subjects, [_, _, communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_6))]).
test(protection_measures_positive) :-
    obligation_of(obligation_protection_measures_applied, [_, _, no_communication_required(cite(je_dp_law_2018_art_20_p_7))]).
test(subsequent_measures_positive) :-
    obligation_of(obligation_subsequent_measures, [_, _, no_communication_required(cite(je_dp_law_2018_art_20_p_7))]).
test(disproportionate_effort_positive) :-
    obligation_of(obligation_disproportionate_effort, [_, _, public_communication_or_similar_measure(cite(je_dp_law_2018_art_20_p_7_c))]).
test(authority_point_c_positive) :-
    obligation_of(obligation_authority_point_c, [_, _, public_communication_or_similar_measure(cite(je_dp_law_2018_art_20_p_8))]).
test(authority_point_a_near_miss) :-
    obligation_of(obligation_authority_point_a, [_, _, no_communication_required(cite(je_dp_law_2018_art_20_p_8))]).
test(authority_requirement_governs_an_unlikely_risk) :-
    obligation_of(obligation_authority_required_communication, [no_notification_required(_), _, communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_8))]).
test(notification_content_positive) :-
    notification_content_of(notification_content_all_given, all_requirements_met).
test(notification_content_near_miss) :-
    notification_content_of(notification_content_nature_missing_not_phased, requirements_not_met([nature_of_breach])).
test(phases_positive) :-
    notification_content_of(notification_content_nature_missing_in_phases, information_to_follow_in_phases([nature_of_breach])).
test(categories_not_possible_positive) :-
    notification_content_of(notification_content_categories_not_possible, all_requirements_met).
test(categories_possible_near_miss) :-
    notification_content_of(notification_content_categories_possible_omitted, requirements_not_met([categories_and_approximate_numbers])).
test(communication_content_positive) :-
    communication_content_of(communication_content_all_given, all_requirements_met).
test(communication_content_near_miss) :-
    communication_content_of(communication_content_unduly_delayed, requirements_not_met([without_undue_delay])).
test(mitigation_not_appropriate_positive) :-
    communication_content_of(communication_content_mitigation_not_appropriate, all_requirements_met).
test(mitigation_appropriate_near_miss) :-
    communication_content_of(communication_content_mitigation_omitted, requirements_not_met([mitigation_measures])).

test(no_duty_near_miss_is_not_ineligible, fail) :-
    verdict_of(verdict_risk_judgement_missing, ineligible).
test(written_form_near_miss_is_not_a_form_failure, fail) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true)], 10, notification_requirement_not_met(in_writing), _).
test(boundary_near_miss_is_not_eligible, fail) :-
    verdict_of(verdict_late_at_73_hours_reasons_not_stated, eligible).
test(undue_delay_positive_is_not_eligible, fail) :-
    verdict_of(verdict_unduly_delayed_within_72_hours, eligible).
test(justified_reasons_are_not_a_reasons_failure, fail) :-
    verdict_of(verdict_late_with_justified_reasons, notification_requirement_not_met(reasons_for_delay)).
test(unjustified_reasons_are_not_ineligible, fail) :-
    verdict_of(verdict_late_with_unjustified_reasons, ineligible).
test(unjustified_reasons_are_not_eligible, fail) :-
    verdict_of(verdict_late_with_unjustified_reasons, eligible).
test(unsure_risk_is_not_eligible, fail) :-
    verdict_of(verdict_risk_unsure, eligible).
test(contradiction_near_miss_has_no_input_problem, fail) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, true), attribute(breach_likely_to_result_in_high_risk, false)], 10, input_problems(_), _).
test(processor_near_miss_has_no_processor_duty, fail) :-
    notification_obligation([attribute(party_role, controller)], [notify_controller(_)]).
test(no_high_risk_does_not_communicate, fail) :-
    obligation_of(obligation_no_high_risk, [_, _, communicate_to_data_subject(_)]).
test(protection_measures_near_miss_communicates, fail) :-
    obligation_of(obligation_communicate_to_data_subjects, [_, _, no_communication_required(_)]).
test(disproportionate_effort_near_miss_is_not_public, fail) :-
    obligation_of(obligation_communicate_to_data_subjects, [_, _, public_communication_or_similar_measure(_)]).
test(authority_point_a_is_not_public, fail) :-
    obligation_of(obligation_authority_point_a, [_, _, public_communication_or_similar_measure(_)]).
test(no_decision_with_an_unlikely_risk_does_not_communicate, fail) :-
    obligation_of(obligation_unlikely_risk, [_, _, communicate_to_data_subject(_)]).
test(notification_content_near_miss_is_not_met, fail) :-
    notification_content_of(notification_content_nature_missing_not_phased, all_requirements_met).
test(phases_near_miss_is_not_phased, fail) :-
    notification_content_of(notification_content_nature_missing_not_phased, information_to_follow_in_phases(_)).
test(categories_possible_near_miss_is_not_met, fail) :-
    notification_content_of(notification_content_categories_possible_omitted, all_requirements_met).
test(communication_content_near_miss_is_not_met, fail) :-
    communication_content_of(communication_content_unduly_delayed, all_requirements_met).
test(mitigation_appropriate_near_miss_is_not_met, fail) :-
    communication_content_of(communication_content_mitigation_omitted, all_requirements_met).

cp_test_names([the_status_table_has_a_near_miss_atom, no_duty_positive, no_duty_near_miss_asks_for_the_risk_judgement, written_form_positive, written_form_near_miss_reads_the_timing, boundary_positive_at_72_hours, boundary_near_miss_at_73_hours, undue_delay_positive, undue_delay_near_miss_is_eligible, no_reasons_positive, no_reasons_near_miss_with_justified_reasons, unjustified_reasons_refer, unsure_risk_refers, contradiction_positive, contradiction_near_miss_is_ineligible, processor_positive, processor_near_miss_controller_asks_for_the_risk, no_high_risk_positive, no_high_risk_near_miss_communicates, protection_measures_positive, subsequent_measures_positive, disproportionate_effort_positive, authority_point_c_positive, authority_point_a_near_miss, authority_requirement_governs_an_unlikely_risk, notification_content_positive, notification_content_near_miss, phases_positive, categories_not_possible_positive, categories_possible_near_miss, communication_content_positive, communication_content_near_miss, mitigation_not_appropriate_positive, mitigation_appropriate_near_miss]).
cp_test_fail_names([no_duty_near_miss_is_not_ineligible, written_form_near_miss_is_not_a_form_failure, boundary_near_miss_is_not_eligible, undue_delay_positive_is_not_eligible, justified_reasons_are_not_a_reasons_failure, unjustified_reasons_are_not_ineligible, unjustified_reasons_are_not_eligible, unsure_risk_is_not_eligible, contradiction_near_miss_has_no_input_problem, processor_near_miss_has_no_processor_duty, no_high_risk_does_not_communicate, protection_measures_near_miss_communicates, disproportionate_effort_near_miss_is_not_public, authority_point_a_is_not_public, no_decision_with_an_unlikely_risk_does_not_communicate, notification_content_near_miss_is_not_met, phases_near_miss_is_not_phased, categories_possible_near_miss_is_not_met, communication_content_near_miss_is_not_met, mitigation_appropriate_near_miss_is_not_met]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
