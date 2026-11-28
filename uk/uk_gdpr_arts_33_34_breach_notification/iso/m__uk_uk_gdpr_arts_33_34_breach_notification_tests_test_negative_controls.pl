% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_arts_33_34_breach_notification_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__uk_uk_gdpr_arts_33_34_breach_notification_breach_notification_verdict, [breach_notification_verdict/4, breach_notification_verdict_status_values/1, notification_obligation/2, authority_notification_content_check/2, data_subject_communication_check/2]).
:- use_module(m__uk_uk_gdpr_arts_33_34_breach_notification_fixtures, [uk_gdpr_arts_33_34_breach_notification_profile_for/2]).

subject_verdict(Subject, Verdict) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(Subject, Profile - HoursElapsed),
    breach_notification_verdict(Profile, HoursElapsed, Verdict, _Citations).

subject_obligation(Subject, Obligation) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(Subject, Profile - _HoursElapsed),
    notification_obligation(Profile, Obligation).

subject_notification_result(Subject, Result) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(Subject, Profile - _HoursElapsed),
    authority_notification_content_check(Profile, Result).

subject_communication_result(Subject, Result) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(Subject, Profile - _HoursElapsed),
    data_subject_communication_check(Profile, Result).

test(the_status_table_holds_both_final_atoms) :-
    breach_notification_verdict_status_values(StatusValues),
    StatusValues == [eligible, ineligible].
test(missing_risk_is_indeterminate) :-
    subject_verdict(risk_judgement_missing, indeterminate([breach_unlikely_to_result_in_risk])).
test(given_risk_is_eligible) :-
    subject_verdict(promptly_notified_inside_the_period, eligible).
test(unlikely_risk_is_ineligible) :-
    subject_verdict(risk_unlikely_however_late, ineligible).
test(risk_not_unlikely_misses_the_reasons_requirement) :-
    subject_verdict(risk_not_unlikely_late_without_reasons, notification_requirement_not_met(reasons_for_delay)).
test(seventy_two_hours_is_eligible) :-
    subject_verdict(in_time_at_the_seventy_two_hour_boundary, eligible).
test(seventy_three_hours_without_reasons_misses_the_reasons_requirement) :-
    subject_verdict(one_hour_past_the_boundary_without_reasons, notification_requirement_not_met(reasons_for_delay)).
test(prompt_notification_is_eligible) :-
    subject_verdict(promptly_notified_inside_the_period, eligible).
test(undue_delay_misses_the_requirement) :-
    subject_verdict(unduly_delayed_inside_the_period, notification_requirement_not_met(without_undue_delay)).
test(justifying_reasons_are_eligible) :-
    subject_verdict(late_with_justifying_reasons, eligible).
test(unjustifying_reasons_refer) :-
    subject_verdict(late_with_unjustifying_reasons, needs_legal_review(open_textured(delay_justified_by_reasons, cite(uk_gdpr_art_33_1)), _Context)).
test(zero_hours_is_eligible) :-
    subject_verdict(zero_hours_elapsed, eligible).
test(negative_hours_is_an_input_problem) :-
    subject_verdict(negative_hours_elapsed, input_problems([wrong_type(hours_elapsed)])).
test(consistent_risk_judgements_are_ineligible) :-
    subject_verdict(consistent_risk_judgements, ineligible).
test(contradictory_risk_judgements_are_refused) :-
    subject_verdict(contradictory_risk_judgements, input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])])).
test(reasons_given_and_justified_are_eligible) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(delay_justified_by_reasons, true), attribute(notification_accompanied_by_reasons_for_delay, true)], 80, eligible, [cite(uk_gdpr_art_33_1)]).
test(justified_reasons_not_given_are_refused) :-
    subject_verdict(contradictory_reasons_for_delay, input_problems([contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])])).
test(the_processor_notifies_the_controller) :-
    subject_obligation(processor_notifies_the_controller, [notify_controller(cite(uk_gdpr_art_33_2))]).
test(a_missing_role_is_named) :-
    subject_obligation(party_role_missing, indeterminate([party_role])).
test(no_high_risk_needs_no_communication) :-
    subject_obligation(high_risk_not_likely, Obligation),
    member(no_communication_required(cite(uk_gdpr_art_34_1)), Obligation).
test(a_high_risk_owes_the_communication) :-
    subject_obligation(high_risk_communication_defaulted, Obligation),
    member(communicate_to_data_subject(cite(uk_gdpr_art_34_1)), Obligation).
test(protection_measures_relieve_under_article_34_3) :-
    subject_obligation(encryption_applied_to_affected_data, Obligation),
    member(no_communication_required(cite(uk_gdpr_art_34_3)), Obligation).
test(disproportionate_effort_gives_a_public_communication) :-
    subject_obligation(disproportionate_effort_public_communication, Obligation),
    member(public_communication_or_similar_measure(cite(uk_gdpr_art_34_3_c)), Obligation).
test(an_absent_decision_is_shown) :-
    subject_obligation(high_risk_communication_defaulted, Obligation),
    last(Obligation, inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])).
test(a_stated_no_decision_ends_with_the_duty) :-
    subject_obligation(high_risk_communication_no_decision_stated, Obligation),
    last(Obligation, communicate_to_data_subject(cite(uk_gdpr_art_34_1))).
test(a_requirement_of_the_commission_governs) :-
    subject_obligation(commission_required_communication, Obligation),
    member(communicate_to_data_subject(cite(uk_gdpr_art_34_4)), Obligation).
test(without_a_decision_an_unlikely_risk_needs_no_communication) :-
    subject_obligation(consistent_risk_judgements, Obligation),
    member(no_communication_required(cite(uk_gdpr_art_34_1)), Obligation).
test(a_complete_notification_meets_every_requirement) :-
    subject_notification_result(content_complete, all_requirements_met).
test(a_notification_gap_follows_in_phases) :-
    subject_notification_result(notification_gap_to_follow_in_phases, information_to_follow_in_phases([nature_of_breach])).
test(a_gap_not_in_phases_is_not_met) :-
    subject_notification_result(notification_gap_not_in_phases, requirements_not_met([nature_of_breach])).
test(a_complete_communication_meets_every_requirement) :-
    subject_communication_result(content_complete, all_requirements_met).
test(a_late_communication_is_not_met) :-
    subject_communication_result(communication_unduly_delayed, requirements_not_met([without_undue_delay])).

test(given_risk_is_not_indeterminate, fail) :-
    subject_verdict(promptly_notified_inside_the_period, indeterminate(_Keys)).
test(risk_not_unlikely_is_not_ineligible, fail) :-
    subject_verdict(risk_not_unlikely_late_without_reasons, ineligible).
test(seventy_three_hours_without_reasons_is_not_eligible, fail) :-
    subject_verdict(one_hour_past_the_boundary_without_reasons, eligible).
test(undue_delay_is_not_eligible, fail) :-
    subject_verdict(unduly_delayed_inside_the_period, eligible).
test(undue_delay_is_not_ineligible, fail) :-
    subject_verdict(unduly_delayed_inside_the_period, ineligible).
test(unjustifying_reasons_are_not_eligible, fail) :-
    subject_verdict(late_with_unjustifying_reasons, eligible).
test(unjustifying_reasons_are_never_ineligible, fail) :-
    subject_verdict(late_with_unjustifying_reasons, ineligible).
test(negative_hours_is_not_eligible, fail) :-
    subject_verdict(negative_hours_elapsed, eligible).
test(contradictory_risk_judgements_are_not_ineligible, fail) :-
    subject_verdict(contradictory_risk_judgements, ineligible).
test(justified_reasons_not_given_are_not_eligible, fail) :-
    subject_verdict(contradictory_reasons_for_delay, eligible).
test(a_missing_role_gets_no_processor_duty, fail) :-
    subject_obligation(party_role_missing, [notify_controller(_Citation)]).
test(a_high_risk_is_not_relieved_under_article_34_1, fail) :-
    subject_obligation(high_risk_communication_defaulted, Obligation),
    member(no_communication_required(_Citation), Obligation).
test(protection_measures_owe_no_communication, fail) :-
    subject_obligation(encryption_applied_to_affected_data, Obligation),
    member(communicate_to_data_subject(_Citation), Obligation).
test(disproportionate_effort_owes_no_direct_communication, fail) :-
    subject_obligation(disproportionate_effort_public_communication, Obligation),
    member(communicate_to_data_subject(_Citation), Obligation).
test(a_stated_no_decision_is_not_shown, fail) :-
    subject_obligation(high_risk_communication_no_decision_stated, Obligation),
    member(inputs_relied_on(_Pairs), Obligation).
test(without_a_decision_an_unlikely_risk_owes_no_communication, fail) :-
    subject_obligation(consistent_risk_judgements, Obligation),
    member(communicate_to_data_subject(_Citation), Obligation).
test(a_notification_gap_does_not_meet_every_requirement, fail) :-
    subject_notification_result(notification_gap_to_follow_in_phases, all_requirements_met).
test(a_gap_not_in_phases_does_not_follow_in_phases, fail) :-
    subject_notification_result(notification_gap_not_in_phases, information_to_follow_in_phases(_Items)).
test(a_late_communication_does_not_meet_every_requirement, fail) :-
    subject_communication_result(communication_unduly_delayed, all_requirements_met).

cp_test_names([the_status_table_holds_both_final_atoms, missing_risk_is_indeterminate, given_risk_is_eligible, unlikely_risk_is_ineligible, risk_not_unlikely_misses_the_reasons_requirement, seventy_two_hours_is_eligible, seventy_three_hours_without_reasons_misses_the_reasons_requirement, prompt_notification_is_eligible, undue_delay_misses_the_requirement, justifying_reasons_are_eligible, unjustifying_reasons_refer, zero_hours_is_eligible, negative_hours_is_an_input_problem, consistent_risk_judgements_are_ineligible, contradictory_risk_judgements_are_refused, reasons_given_and_justified_are_eligible, justified_reasons_not_given_are_refused, the_processor_notifies_the_controller, a_missing_role_is_named, no_high_risk_needs_no_communication, a_high_risk_owes_the_communication, protection_measures_relieve_under_article_34_3, disproportionate_effort_gives_a_public_communication, an_absent_decision_is_shown, a_stated_no_decision_ends_with_the_duty, a_requirement_of_the_commission_governs, without_a_decision_an_unlikely_risk_needs_no_communication, a_complete_notification_meets_every_requirement, a_notification_gap_follows_in_phases, a_gap_not_in_phases_is_not_met, a_complete_communication_meets_every_requirement, a_late_communication_is_not_met]).
cp_test_fail_names([given_risk_is_not_indeterminate, risk_not_unlikely_is_not_ineligible, seventy_three_hours_without_reasons_is_not_eligible, undue_delay_is_not_eligible, undue_delay_is_not_ineligible, unjustifying_reasons_are_not_eligible, unjustifying_reasons_are_never_ineligible, negative_hours_is_not_eligible, contradictory_risk_judgements_are_not_ineligible, justified_reasons_not_given_are_not_eligible, a_missing_role_gets_no_processor_duty, a_high_risk_is_not_relieved_under_article_34_1, protection_measures_owe_no_communication, disproportionate_effort_owes_no_direct_communication, a_stated_no_decision_is_not_shown, without_a_decision_an_unlikely_risk_owes_no_communication, a_notification_gap_does_not_meet_every_requirement, a_gap_not_in_phases_does_not_follow_in_phases, a_late_communication_does_not_meet_every_requirement]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
