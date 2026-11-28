% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_arts_33_34_breach_notification_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_gdpr_arts_33_34_breach_notification_breach_notification_verdict, [decide_breach_notification_verdict/2, breach_notification_verdict_status/2, breach_notification_verdict_checklist/2, breach_notification_verdict_decision_resolvable/1, breach_notification_verdict/4, notification_obligation/2, authority_notification_content_check/2, data_subject_communication_check/2]).
:- use_module(m__uk_uk_gdpr_arts_33_34_breach_notification_fixtures, [uk_gdpr_arts_33_34_breach_notification_profile_for/2]).

subject_verdicts(Subject, Answers) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(Subject, Profile - HoursElapsed),
    findall(Verdict - Citations, breach_notification_verdict(Profile, HoursElapsed, Verdict, Citations), Answers).

subject_obligations(Subject, Answers) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(Subject, Profile - _HoursElapsed),
    findall(Obligation, notification_obligation(Profile, Obligation), Answers).

subject_notification_results(Subject, Answers) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(Subject, Profile - _HoursElapsed),
    findall(Result, authority_notification_content_check(Profile, Result), Answers).

subject_communication_results(Subject, Answers) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(Subject, Profile - _HoursElapsed),
    findall(Result, data_subject_communication_check(Profile, Result), Answers).

test(the_boundary_hour_yields_one_eligible_verdict) :-
    subject_verdicts(in_time_at_the_seventy_two_hour_boundary, Answers),
    Answers == [eligible - [cite(uk_gdpr_art_33_1)]].
test(the_first_hour_after_yields_the_reasons_requirement) :-
    subject_verdicts(one_hour_past_the_boundary_without_reasons, Answers),
    Answers == [notification_requirement_not_met(reasons_for_delay) - [cite(uk_gdpr_art_33_1)]].
test(zero_hours_is_within_the_period) :-
    subject_verdicts(zero_hours_elapsed, Answers),
    Answers == [eligible - [cite(uk_gdpr_art_33_1)]].
test(negative_hours_yields_input_problems) :-
    subject_verdicts(negative_hours_elapsed, Answers),
    Answers == [input_problems([wrong_type(hours_elapsed)]) - []].
test(undue_delay_inside_the_period_is_a_requirement_not_met) :-
    subject_verdicts(unduly_delayed_inside_the_period, Answers),
    Answers == [notification_requirement_not_met(without_undue_delay) - [cite(uk_gdpr_art_33_1)]].
test(justifying_reasons_make_a_late_notification_eligible) :-
    subject_verdicts(late_with_justifying_reasons, Answers),
    Answers == [eligible - [cite(uk_gdpr_art_33_1)]].
test(unjustified_reasons_refer_with_the_timing_context) :-
    subject_verdicts(late_with_unjustifying_reasons, Answers),
    Answers == [needs_legal_review(open_textured(delay_justified_by_reasons, cite(uk_gdpr_art_33_1)), [inputs_relied_on([hours_elapsed - 73, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - false])]) - []].
test(an_unsure_risk_refers_with_the_plain_context) :-
    subject_verdicts(risk_judgement_unsure, Answers),
    Answers == [needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(uk_gdpr_art_33_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]) - []].
test(the_missing_risk_judgement_is_named) :-
    subject_verdicts(risk_judgement_missing, Answers),
    Answers == [indeterminate([breach_unlikely_to_result_in_risk]) - []].
test(an_unlikely_risk_is_ineligible_however_late) :-
    subject_verdicts(risk_unlikely_however_late, Answers),
    Answers == [ineligible - [cite(uk_gdpr_art_33_1)]].
test(the_contradictory_risk_pair_is_reported) :-
    subject_verdicts(contradictory_risk_judgements, Answers),
    Answers == [input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])]) - []].
test(the_contradictory_reasons_pair_is_reported) :-
    subject_verdicts(contradictory_reasons_for_delay, Answers),
    Answers == [input_problems([contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])]) - []].
test(the_facade_carries_a_citation_for_a_final_verdict) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(in_time_at_the_seventy_two_hour_boundary, Request),
    decide_breach_notification_verdict(Request, breach_notification_verdict_verdict(eligible, [cite(uk_gdpr_art_33_1)])).
test(the_status_projection_yields_one_status) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(promptly_notified_inside_the_period, Request),
    findall(Status, breach_notification_verdict_status(Request, Status), Statuses),
    Statuses == [eligible].
test(the_checklist_reports_the_window_and_the_verdict) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(one_hour_past_the_boundary_without_reasons, Request),
    breach_notification_verdict_checklist(Request, Items),
    Items == [item(notification_period, after_period, [cite(uk_gdpr_art_33_1)]), item(notification_to_the_commission, notification_requirement_not_met(reasons_for_delay), [cite(uk_gdpr_art_33_1)])].
test(the_checklist_does_not_assess_an_invalid_hours_argument) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(negative_hours_elapsed, Request),
    breach_notification_verdict_checklist(Request, Items),
    Items == [item(notification_period, not_assessed, [cite(uk_gdpr_art_33_1)]), item(notification_to_the_commission, input_problems([wrong_type(hours_elapsed)]), [])].
test(the_decision_is_resolvable) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(late_with_justifying_reasons, Request),
    breach_notification_verdict_decision_resolvable(Request).
test(the_defaulted_high_risk_list) :-
    subject_obligations(high_risk_communication_defaulted, Answers),
    Answers == [[notify_supervisory_authority(cite(uk_gdpr_art_33_1)), document_breach(cite(uk_gdpr_art_33_5)), communicate_to_data_subject(cite(uk_gdpr_art_34_1)), inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])]].
test(the_stated_no_decision_list_has_no_last_item) :-
    subject_obligations(high_risk_communication_no_decision_stated, Answers),
    Answers == [[notify_supervisory_authority(cite(uk_gdpr_art_33_1)), document_breach(cite(uk_gdpr_art_33_5)), communicate_to_data_subject(cite(uk_gdpr_art_34_1))]].
test(protection_measures_cite_article_34_3_as_a_whole) :-
    subject_obligations(encryption_applied_to_affected_data, Answers),
    Answers == [[notify_supervisory_authority(cite(uk_gdpr_art_33_1)), document_breach(cite(uk_gdpr_art_33_5)), no_communication_required(cite(uk_gdpr_art_34_3)), inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])]].
test(disproportionate_effort_gives_a_public_communication) :-
    subject_obligations(disproportionate_effort_public_communication, Answers),
    Answers == [[notify_supervisory_authority(cite(uk_gdpr_art_33_1)), document_breach(cite(uk_gdpr_art_33_5)), public_communication_or_similar_measure(cite(uk_gdpr_art_34_3_c)), inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])]].
test(a_requirement_of_the_commission_governs) :-
    subject_obligations(commission_required_communication, Answers),
    Answers == [[no_notification_required(cite(uk_gdpr_art_33_1)), document_breach(cite(uk_gdpr_art_33_5)), communicate_to_data_subject(cite(uk_gdpr_art_34_4))]].
test(the_processor_has_one_duty) :-
    subject_obligations(processor_notifies_the_controller, Answers),
    Answers == [[notify_controller(cite(uk_gdpr_art_33_2))]].
test(a_missing_party_role_is_named) :-
    subject_obligations(party_role_missing, Answers),
    Answers == [indeterminate([party_role])].
test(a_missing_high_risk_judgement_is_named) :-
    subject_obligations(in_time_at_the_seventy_two_hour_boundary, Answers),
    Answers == [indeterminate([breach_likely_to_result_in_high_risk])].
test(a_complete_notification_meets_every_requirement) :-
    subject_notification_results(content_complete, Answers),
    Answers == [all_requirements_met].
test(a_notification_gap_may_follow_in_phases) :-
    subject_notification_results(notification_gap_to_follow_in_phases, Answers),
    Answers == [information_to_follow_in_phases([nature_of_breach])].
test(a_notification_gap_not_in_phases_is_not_met) :-
    subject_notification_results(notification_gap_not_in_phases, Answers),
    Answers == [requirements_not_met([nature_of_breach])].
test(a_complete_communication_meets_every_requirement) :-
    subject_communication_results(content_complete, Answers),
    Answers == [all_requirements_met].
test(a_late_communication_is_not_met) :-
    subject_communication_results(communication_unduly_delayed, Answers),
    Answers == [requirements_not_met([without_undue_delay])].

cp_test_names([the_boundary_hour_yields_one_eligible_verdict, the_first_hour_after_yields_the_reasons_requirement, zero_hours_is_within_the_period, negative_hours_yields_input_problems, undue_delay_inside_the_period_is_a_requirement_not_met, justifying_reasons_make_a_late_notification_eligible, unjustified_reasons_refer_with_the_timing_context, an_unsure_risk_refers_with_the_plain_context, the_missing_risk_judgement_is_named, an_unlikely_risk_is_ineligible_however_late, the_contradictory_risk_pair_is_reported, the_contradictory_reasons_pair_is_reported, the_facade_carries_a_citation_for_a_final_verdict, the_status_projection_yields_one_status, the_checklist_reports_the_window_and_the_verdict, the_checklist_does_not_assess_an_invalid_hours_argument, the_decision_is_resolvable, the_defaulted_high_risk_list, the_stated_no_decision_list_has_no_last_item, protection_measures_cite_article_34_3_as_a_whole, disproportionate_effort_gives_a_public_communication, a_requirement_of_the_commission_governs, the_processor_has_one_duty, a_missing_party_role_is_named, a_missing_high_risk_judgement_is_named, a_complete_notification_meets_every_requirement, a_notification_gap_may_follow_in_phases, a_notification_gap_not_in_phases_is_not_met, a_complete_communication_meets_every_requirement, a_late_communication_is_not_met]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
