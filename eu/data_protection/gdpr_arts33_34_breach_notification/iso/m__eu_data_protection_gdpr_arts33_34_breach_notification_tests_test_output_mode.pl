% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_arts33_34_breach_notification_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_breach_notification_verdict, [decide_breach_notification_verdict/2, breach_notification_verdict_status/2, notification_obligation/2, authority_notification_deadline/3, authority_notification_period_end/3, authority_notification_content_check/2, data_subject_communication_check/2]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_fixtures, [gdpr_arts33_34_breach_notification_subject/1, gdpr_arts33_34_breach_notification_profile_for/2]).

verdict_of(Subject, Verdict, Cites) :-
    gdpr_arts33_34_breach_notification_profile_for(Subject, Case),
    decide_breach_notification_verdict(Case, breach_notification_verdict_verdict(Verdict, Cites)).

obligation_of(Subject, Obligation) :-
    gdpr_arts33_34_breach_notification_profile_for(Subject, notification(Profile, _)),
    notification_obligation(Profile, Obligation).

test(the_last_hour_is_eligible) :-
    findall(Verdict - Cites, verdict_of(on_time_at_the_last_hour, Verdict, Cites), Answers),
    Answers == [eligible - [cite(eu_reg_2016_679_art_33_1)]].
test(one_hour_late_without_reasons) :-
    findall(Verdict - Cites, verdict_of(late_by_one_hour, Verdict, Cites), Answers),
    Answers == [notification_requirement_not_met(reasons_for_delay) - [cite(eu_reg_2016_679_art_33_1)]].
test(hour_zero_is_eligible) :-
    findall(Verdict, verdict_of(hours_elapsed_zero, Verdict, _), Answers),
    Answers == [eligible].
test(a_negative_hour_count_is_an_input_problem) :-
    findall(Verdict - Cites, verdict_of(hours_elapsed_negative, Verdict, Cites), Answers),
    Answers == [input_problems([wrong_type(hours_elapsed)]) - []].
test(an_unlikely_risk_is_ineligible) :-
    findall(Verdict - Cites, verdict_of(unlikely_to_result_in_risk, Verdict, Cites), Answers),
    Answers == [ineligible - [cite(eu_reg_2016_679_art_33_1)]].
test(an_undue_delay_inside_the_period) :-
    findall(Verdict, verdict_of(unduly_delayed_within_the_period, Verdict, _), Answers),
    Answers == [notification_requirement_not_met(without_undue_delay)].
test(a_missing_risk_judgement_is_named) :-
    findall(Verdict - Cites, verdict_of(risk_judgement_missing, Verdict, Cites), Answers),
    Answers == [indeterminate([breach_unlikely_to_result_in_risk]) - []].
test(an_unsure_risk_judgement_refers) :-
    findall(Verdict - Cites, verdict_of(risk_judgement_unsure, Verdict, Cites), Answers),
    Answers == [needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]) - []].
test(late_with_justified_reasons_is_eligible) :-
    findall(Verdict, verdict_of(late_with_justified_reasons, Verdict, _), Answers),
    Answers == [eligible].
test(late_with_unjustified_reasons_refers_with_the_timing_context) :-
    findall(Verdict - Cites, verdict_of(late_with_unjustified_reasons, Verdict, Cites), Answers),
    Answers == [needs_legal_review(open_textured(delay_justified_by_reasons, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on([hours_elapsed - 100, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - false])]) - []].
test(the_contradictory_pair_is_refused) :-
    findall(Verdict - Cites, verdict_of(contradictory_risk_judgements, Verdict, Cites), Answers),
    Answers == [input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])]) - []].
test(an_unsure_high_risk_beside_an_unlikely_risk_is_ineligible) :-
    findall(Verdict, verdict_of(unlikely_risk_beside_an_unsure_high_risk, Verdict, _), Answers),
    Answers == [ineligible].
test(the_unbound_key_comes_back_as_a_variable) :-
    findall(Verdict - Cites, verdict_of(unbound_variable_as_key, Verdict, Cites), Answers),
    Answers = [input_problems([unknown_key(Found)]) - []],
    var(Found).
test(every_subject_reads_out_one_verdict) :-
    findall(Subject, gdpr_arts33_34_breach_notification_subject(Subject), Subjects),
    findall(Subject - Status, (gdpr_arts33_34_breach_notification_subject(Subject), gdpr_arts33_34_breach_notification_profile_for(Subject, Case), breach_notification_verdict_status(Case, Status)), Pairs),
    length(Subjects, Count),
    length(Pairs, Count).
test(the_point_c_substitute_duty) :-
    findall(Obligation, obligation_of(controller_high_risk_point_c, Obligation), Answers),
    Answers == [[notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), public_communication_or_similar_measure(cite(eu_reg_2016_679_art_34_3_c))]].
test(the_communication_with_no_exemption) :-
    findall(Obligation, obligation_of(controller_high_risk_no_exemption, Obligation), Answers),
    Answers == [[notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), communicate_to_data_subject(cite(eu_reg_2016_679_art_34_1))]].
test(the_defaulted_decision_is_shown) :-
    findall(Obligation, obligation_of(controller_unlikely_defaulted, Obligation), Answers),
    Answers == [[no_notification_required(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), no_communication_required(cite(eu_reg_2016_679_art_34_1)), inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])]].
test(a_stated_no_decision_is_not_shown) :-
    findall(Obligation, obligation_of(controller_unlikely_decision_stated, Obligation), Answers),
    Answers == [[no_notification_required(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), no_communication_required(cite(eu_reg_2016_679_art_34_1))]].
test(the_processor_list) :-
    findall(Obligation, obligation_of(processor_notifies_controller, Obligation), Answers),
    Answers == [[notify_controller(cite(eu_reg_2016_679_art_33_2))]].
test(the_authority_requirement) :-
    findall(Obligation, obligation_of(authority_required_communication, Obligation), Answers),
    Answers == [[no_notification_required(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), communicate_to_data_subject(cite(eu_reg_2016_679_art_34_4))]].
test(an_unsure_point_a_refers_after_the_default_pair) :-
    findall(Obligation, notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, true), attribute(appropriate_protection_measures_applied_to_affected_data, unsure), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, false), attribute(communication_would_involve_disproportionate_effort, false)], Obligation), Answers),
    Answers == [needs_legal_review(open_textured(appropriate_protection_measures_applied_to_affected_data, cite(eu_reg_2016_679_art_34_3_a)), [inputs_relied_on([breach_unlikely_to_result_in_risk - false, breach_likely_to_result_in_high_risk - true, supervisory_authority_decision_on_communication - no_decision, appropriate_protection_measures_applied_to_affected_data - unsure])])].
test(the_deadline_reads_out) :-
    findall(Deadline - Hours, authority_notification_deadline(date(2032, 2, 27), Deadline, Hours), Answers),
    Answers = [date(Year, Month, Day) - 72],
    Year == 2032,
    Month == 3,
    Day == 1.
test(the_period_end_reads_out) :-
    findall(PeriodEnd, authority_notification_period_end(date(2025, 12, 30), 23, PeriodEnd), Answers),
    Answers = [period_end(date(Year, Month, Day), EndHour)],
    Year == 2026,
    Month == 1,
    Day == 2,
    EndHour == 24.
test(the_notification_content_in_phases) :-
    gdpr_arts33_34_breach_notification_profile_for(notification_content_in_phases, notification(Profile, _)),
    findall(Result, authority_notification_content_check(Profile, Result), Answers),
    Answers == [information_to_follow_in_phases([contact_point])].
test(the_notification_content_not_in_phases) :-
    gdpr_arts33_34_breach_notification_profile_for(notification_content_not_in_phases, notification(Profile, _)),
    findall(Result, authority_notification_content_check(Profile, Result), Answers),
    Answers == [requirements_not_met([contact_point])].
test(the_communication_missing_its_contact_point) :-
    gdpr_arts33_34_breach_notification_profile_for(communication_missing_contact_point, notification(Profile, _)),
    findall(Result, data_subject_communication_check(Profile, Result), Answers),
    Answers == [requirements_not_met([contact_point])].
test(the_complete_communication) :-
    gdpr_arts33_34_breach_notification_profile_for(communication_complete, notification(Profile, _)),
    findall(Result, data_subject_communication_check(Profile, Result), Answers),
    Answers == [all_requirements_met].

cp_test_names([the_last_hour_is_eligible, one_hour_late_without_reasons, hour_zero_is_eligible, a_negative_hour_count_is_an_input_problem, an_unlikely_risk_is_ineligible, an_undue_delay_inside_the_period, a_missing_risk_judgement_is_named, an_unsure_risk_judgement_refers, late_with_justified_reasons_is_eligible, late_with_unjustified_reasons_refers_with_the_timing_context, the_contradictory_pair_is_refused, an_unsure_high_risk_beside_an_unlikely_risk_is_ineligible, the_unbound_key_comes_back_as_a_variable, every_subject_reads_out_one_verdict, the_point_c_substitute_duty, the_communication_with_no_exemption, the_defaulted_decision_is_shown, a_stated_no_decision_is_not_shown, the_processor_list, the_authority_requirement, an_unsure_point_a_refers_after_the_default_pair, the_deadline_reads_out, the_period_end_reads_out, the_notification_content_in_phases, the_notification_content_not_in_phases, the_communication_missing_its_contact_point, the_complete_communication]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
