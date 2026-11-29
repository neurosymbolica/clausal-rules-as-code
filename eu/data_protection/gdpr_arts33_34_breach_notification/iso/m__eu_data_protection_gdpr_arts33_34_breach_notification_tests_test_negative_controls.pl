% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_arts33_34_breach_notification_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_breach_notification_verdict, [breach_notification_verdict_status/2, breach_notification_verdict_status_values/1, notification_obligation/2, authority_notification_deadline/3, authority_notification_content_check/2, data_subject_communication_check/2]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_fixtures, [gdpr_arts33_34_breach_notification_profile_for/2]).

verdict_of(Subject, Verdict) :-
    gdpr_arts33_34_breach_notification_profile_for(Subject, Case),
    breach_notification_verdict_status(Case, Verdict).

obligation_of(Subject, Obligation) :-
    gdpr_arts33_34_breach_notification_profile_for(Subject, notification(Profile, _)),
    notification_obligation(Profile, Obligation).

content_of(Subject, Result) :-
    gdpr_arts33_34_breach_notification_profile_for(Subject, notification(Profile, _)),
    authority_notification_content_check(Profile, Result).

communication_of(Subject, Result) :-
    gdpr_arts33_34_breach_notification_profile_for(Subject, notification(Profile, _)),
    data_subject_communication_check(Profile, Result).

test(the_status_table_holds_eligible_and_ineligible) :-
    breach_notification_verdict_status_values(StatusValues),
    member(eligible, StatusValues),
    member(ineligible, StatusValues).
test(the_last_hour_is_eligible) :-
    verdict_of(on_time_at_the_last_hour, eligible).
test(one_hour_later_needs_reasons) :-
    verdict_of(late_by_one_hour, notification_requirement_not_met(reasons_for_delay)).
test(hour_zero_is_eligible) :-
    verdict_of(hours_elapsed_zero, eligible).
test(a_negative_hour_is_an_input_problem) :-
    verdict_of(hours_elapsed_negative, input_problems([wrong_type(hours_elapsed)])).
test(an_unlikely_risk_is_ineligible) :-
    verdict_of(unlikely_to_result_in_risk, ineligible).
test(a_risk_not_ruled_out_is_eligible) :-
    verdict_of(risk_not_ruled_out, eligible).
test(an_undue_delay_is_not_met) :-
    verdict_of(unduly_delayed_within_the_period, notification_requirement_not_met(without_undue_delay)).
test(a_missing_risk_judgement_is_named) :-
    verdict_of(risk_judgement_missing, indeterminate([breach_unlikely_to_result_in_risk])).
test(an_unsure_risk_judgement_refers) :-
    verdict_of(risk_judgement_unsure, needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(eu_reg_2016_679_art_33_1)), _)).
test(justified_reasons_are_eligible) :-
    verdict_of(late_with_justified_reasons, eligible).
test(unjustified_reasons_refer) :-
    verdict_of(late_with_unjustified_reasons, needs_legal_review(open_textured(delay_justified_by_reasons, cite(eu_reg_2016_679_art_33_1)), _)).
test(the_contradictory_pair_is_refused) :-
    verdict_of(contradictory_risk_judgements, input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])])).
test(an_unsure_high_risk_beside_an_unlikely_risk_is_ineligible) :-
    verdict_of(unlikely_risk_beside_an_unsure_high_risk, ineligible).
test(point_c_gives_the_public_communication) :-
    obligation_of(controller_high_risk_point_c, Obligation),
    member(public_communication_or_similar_measure(cite(eu_reg_2016_679_art_34_3_c)), Obligation).
test(no_exemption_gives_the_communication) :-
    obligation_of(controller_high_risk_no_exemption, Obligation),
    member(communicate_to_data_subject(cite(eu_reg_2016_679_art_34_1)), Obligation).
test(an_absent_decision_is_shown_last) :-
    obligation_of(controller_unlikely_defaulted, Obligation),
    last(Obligation, inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])).
test(a_stated_decision_ends_with_the_article_34_term) :-
    obligation_of(controller_unlikely_decision_stated, Obligation),
    last(Obligation, no_communication_required(cite(eu_reg_2016_679_art_34_1))).
test(the_processor_notifies_the_controller) :-
    obligation_of(processor_notifies_controller, [notify_controller(cite(eu_reg_2016_679_art_33_2))]).
test(the_authority_requirement_governs) :-
    obligation_of(authority_required_communication, Obligation),
    member(communicate_to_data_subject(cite(eu_reg_2016_679_art_34_4)), Obligation).
test(missing_information_may_follow_in_phases) :-
    content_of(notification_content_in_phases, information_to_follow_in_phases([contact_point])).
test(without_phases_the_requirement_is_not_met) :-
    content_of(notification_content_not_in_phases, requirements_not_met([contact_point])).
test(a_missing_contact_point_is_not_met) :-
    communication_of(communication_missing_contact_point, requirements_not_met([contact_point])).
test(a_complete_communication_meets_every_requirement) :-
    communication_of(communication_complete, all_requirements_met).
test(a_real_day_has_a_deadline) :-
    authority_notification_deadline(date(2025, 2, 28), date(2025, 3, 3), 72).
test(a_day_that_does_not_exist_is_an_input_problem) :-
    authority_notification_deadline(date(2025, 2, 30), input_problems([wrong_type(awareness_date)]), 72).

test(one_hour_later_is_not_eligible, fail) :-
    verdict_of(late_by_one_hour, eligible).
test(a_negative_hour_is_not_eligible, fail) :-
    verdict_of(hours_elapsed_negative, eligible).
test(a_risk_not_ruled_out_is_not_ineligible, fail) :-
    verdict_of(risk_not_ruled_out, ineligible).
test(an_undue_delay_is_not_eligible, fail) :-
    verdict_of(unduly_delayed_within_the_period, eligible).
test(a_missing_risk_judgement_is_not_eligible, fail) :-
    verdict_of(risk_judgement_missing, eligible).
test(an_unsure_risk_judgement_is_not_eligible, fail) :-
    verdict_of(risk_judgement_unsure, eligible).
test(unjustified_reasons_are_not_eligible, fail) :-
    verdict_of(late_with_unjustified_reasons, eligible).
test(an_unsure_high_risk_is_not_contradictory, fail) :-
    verdict_of(unlikely_risk_beside_an_unsure_high_risk, input_problems(_)).
test(no_exemption_gives_no_public_communication, fail) :-
    obligation_of(controller_high_risk_no_exemption, Obligation),
    member(public_communication_or_similar_measure(_), Obligation).
test(a_stated_decision_is_not_shown, fail) :-
    obligation_of(controller_unlikely_decision_stated, Obligation),
    last(Obligation, inputs_relied_on(_)).
test(a_controller_does_not_notify_the_controller, fail) :-
    obligation_of(controller_high_risk_no_exemption, Obligation),
    member(notify_controller(_), Obligation).
test(without_a_decision_no_communication_is_required_by_the_authority, fail) :-
    obligation_of(controller_unlikely_defaulted, Obligation),
    member(communicate_to_data_subject(_), Obligation).
test(without_phases_nothing_follows_in_phases, fail) :-
    content_of(notification_content_not_in_phases, information_to_follow_in_phases(_)).
test(a_complete_communication_is_not_unmet, fail) :-
    communication_of(communication_complete, requirements_not_met(_)).
test(a_day_that_does_not_exist_has_no_deadline_date, fail) :-
    authority_notification_deadline(date(2025, 2, 30), date(_, _, _), _).

cp_test_names([the_status_table_holds_eligible_and_ineligible, the_last_hour_is_eligible, one_hour_later_needs_reasons, hour_zero_is_eligible, a_negative_hour_is_an_input_problem, an_unlikely_risk_is_ineligible, a_risk_not_ruled_out_is_eligible, an_undue_delay_is_not_met, a_missing_risk_judgement_is_named, an_unsure_risk_judgement_refers, justified_reasons_are_eligible, unjustified_reasons_refer, the_contradictory_pair_is_refused, an_unsure_high_risk_beside_an_unlikely_risk_is_ineligible, point_c_gives_the_public_communication, no_exemption_gives_the_communication, an_absent_decision_is_shown_last, a_stated_decision_ends_with_the_article_34_term, the_processor_notifies_the_controller, the_authority_requirement_governs, missing_information_may_follow_in_phases, without_phases_the_requirement_is_not_met, a_missing_contact_point_is_not_met, a_complete_communication_meets_every_requirement, a_real_day_has_a_deadline, a_day_that_does_not_exist_is_an_input_problem]).
cp_test_fail_names([one_hour_later_is_not_eligible, a_negative_hour_is_not_eligible, a_risk_not_ruled_out_is_not_ineligible, an_undue_delay_is_not_eligible, a_missing_risk_judgement_is_not_eligible, an_unsure_risk_judgement_is_not_eligible, unjustified_reasons_are_not_eligible, an_unsure_high_risk_is_not_contradictory, no_exemption_gives_no_public_communication, a_stated_decision_is_not_shown, a_controller_does_not_notify_the_controller, without_a_decision_no_communication_is_required_by_the_authority, without_phases_nothing_follows_in_phases, a_complete_communication_is_not_unmet, a_day_that_does_not_exist_has_no_deadline_date]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
