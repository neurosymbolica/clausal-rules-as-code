% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [breach_notification_verdict/4, notification_obligation/2, authority_notification_content_check/2, data_subject_communication_check/2, decide_breach_notification_verdict/2, breach_notification_verdict_status/2, breach_notification_verdict_status_values/1, breach_notification_verdict_checklist/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_kernel, [je_data_protection_law_2018_art_20_breach_notification_input_problems/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_fixtures, [je_data_protection_law_2018_art_20_breach_notification_profile_for/2]).

obligation_of(Subject, Obligation) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(Subject, Profile),
    notification_obligation(Profile, Obligation).

notification_content_of(Subject, Result) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(Subject, Profile),
    authority_notification_content_check(Profile, Result).

communication_content_of(Subject, Result) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(Subject, Profile),
    data_subject_communication_check(Profile, Result).

test(the_status_table_is_the_verdict_vocabulary) :-
    breach_notification_verdict_status_values(StatusValues),
    StatusValues == [eligible, ineligible].
test(exactly_72_hours_yields_one_eligible_verdict) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_in_time_at_72_hours, Profile),
    findall(Verdict - Citations, breach_notification_verdict(Profile, 72, Verdict, Citations), Answers),
    Answers == [eligible - [cite(je_dp_law_2018_art_20_p_1)]].
test(seventy_three_hours_asks_for_the_reasons) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_in_time_at_72_hours, Profile),
    findall(Verdict - Citations, breach_notification_verdict(Profile, 73, Verdict, Citations), Answers),
    Answers == [indeterminate([notification_accompanied_by_reasons_for_delay]) - []].
test(zero_hours_is_within_the_period) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_in_time_at_72_hours, Profile),
    findall(Verdict, breach_notification_verdict(Profile, 0, Verdict, _), Verdicts),
    Verdicts == [eligible].
test(the_facade_verdict_carries_a_citation) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_in_time_at_72_hours, Profile),
    findall(Verdict, decide_breach_notification_verdict(request(Profile, 72), Verdict), Verdicts),
    Verdicts == [breach_notification_verdict_verdict(eligible, [cite(je_dp_law_2018_art_20_p_1)])].
test(the_status_projection_reads_one_status) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_late_without_reasons, Profile),
    findall(Status, breach_notification_verdict_status(request(Profile, 73), Status), Statuses),
    Statuses == [notification_requirement_not_met(reasons_for_delay)].
test(the_undue_delay_referral_carries_the_timing_context) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_undue_delay_unsure, Profile),
    findall(Verdict - Citations, breach_notification_verdict(Profile, 10, Verdict, Citations), Answers),
    Answers == [needs_legal_review(open_textured(notification_made_without_undue_delay, cite(je_dp_law_2018_art_20_p_1)), [inputs_relied_on([hours_elapsed - 10, breach_unlikely_to_result_in_risk - false, notification_made_without_undue_delay - unsure])]) - []].
test(the_unjustified_delay_referral_carries_the_timing_context) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_late_with_unjustified_reasons, Profile),
    breach_notification_verdict(Profile, 73, Verdict, Citations),
    Verdict == needs_legal_review(open_textured(delay_justified_by_reasons, cite(je_dp_law_2018_art_20_p_2)), [inputs_relied_on([hours_elapsed - 73, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - false])]),
    Citations == [].
test(the_risk_referral_carries_no_hours) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_risk_unsure, Profile),
    breach_notification_verdict(Profile, 10, Verdict, Citations),
    Verdict == needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]),
    Citations == [].
test(the_checklist_rows_after_72_hours) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_late_with_justified_reasons, Profile),
    findall(Items, breach_notification_verdict_checklist(request(Profile, 73), Items), Answers),
    Answers == [[item(notification_duty_arises, met, cite(je_dp_law_2018_art_20_p_1)), item(notification_in_writing, met, cite(je_dp_law_2018_art_20_p_1)), item(notification_timing, met, cite(je_dp_law_2018_art_20_p_2))]].
test(the_obligation_with_each_authority_decision) :-
    findall(Subject - Obligation, (member(Subject, [obligation_authority_required_communication, obligation_authority_point_a, obligation_authority_point_b, obligation_authority_point_c]), obligation_of(Subject, Obligation)), Answers),
    Answers == [obligation_authority_required_communication - [no_notification_required(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_8))], obligation_authority_point_a - [notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_8))], obligation_authority_point_b - [notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_8))], obligation_authority_point_c - [notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), public_communication_or_similar_measure(cite(je_dp_law_2018_art_20_p_8))]].
test(the_obligation_with_the_controller_judgements) :-
    findall(Subject - Obligation, (member(Subject, [obligation_no_high_risk, obligation_protection_measures_applied, obligation_unlikely_risk]), obligation_of(Subject, Obligation)), Answers),
    Answers == [obligation_no_high_risk - [notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_6))], obligation_protection_measures_applied - [notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_7))], obligation_unlikely_risk - [no_notification_required(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_6))]].
test(the_obligation_names_the_missing_keys_in_gate_order) :-
    findall(Subject - Obligation, (member(Subject, [obligation_party_role_missing, obligation_authority_decision_missing, obligation_high_risk_not_stated]), obligation_of(Subject, Obligation)), Answers),
    Answers == [obligation_party_role_missing - indeterminate([party_role]), obligation_authority_decision_missing - indeterminate([supervisory_authority_decision_on_communication]), obligation_high_risk_not_stated - indeterminate([breach_likely_to_result_in_high_risk])].
test(the_obligation_refers_an_unsure_condition) :-
    findall(Obligation, obligation_of(obligation_condition_unsure, Obligation), Answers),
    Answers == [needs_legal_review(open_textured(subsequent_measures_ensure_high_risk_no_longer_likely, cite(je_dp_law_2018_art_20_p_7_b)), [inputs_relied_on([breach_unlikely_to_result_in_risk - false, breach_likely_to_result_in_high_risk - true, proportionate_protection_measures_applied_to_affected_data - false, subsequent_measures_ensure_high_risk_no_longer_likely - unsure])])].
test(the_obligation_refers_an_unsure_high_risk) :-
    obligation_of(obligation_high_risk_unsure, Obligation),
    Obligation == needs_legal_review(open_textured(breach_likely_to_result_in_high_risk, cite(je_dp_law_2018_art_20_p_6)), [inputs_relied_on([breach_unlikely_to_result_in_risk - false, breach_likely_to_result_in_high_risk - unsure])]).
test(the_notification_content_results) :-
    findall(Subject - Result, (member(Subject, [notification_content_all_given, notification_content_nature_missing_not_phased, notification_content_nature_missing_in_phases, notification_content_phases_not_stated, notification_content_categories_not_possible, notification_content_categories_possible_omitted, notification_content_nothing_stated]), notification_content_of(Subject, Result)), Answers),
    Answers == [notification_content_all_given - all_requirements_met, notification_content_nature_missing_not_phased - requirements_not_met([nature_of_breach]), notification_content_nature_missing_in_phases - information_to_follow_in_phases([nature_of_breach]), notification_content_phases_not_stated - indeterminate([information_not_possible_to_provide_at_the_same_time]), notification_content_categories_not_possible - all_requirements_met, notification_content_categories_possible_omitted - requirements_not_met([categories_and_approximate_numbers]), notification_content_nothing_stated - indeterminate([notification_describes_nature_of_breach])].
test(the_notification_content_referral) :-
    notification_content_of(notification_content_categories_possible_unsure, Result),
    Result == needs_legal_review(open_textured(categories_and_approximate_numbers_possible, cite(je_dp_law_2018_art_20_p_3_a)), [inputs_relied_on([categories_and_approximate_numbers_possible - unsure])]).
test(the_communication_content_results) :-
    findall(Subject - Result, (member(Subject, [communication_content_all_given, communication_content_unduly_delayed, communication_content_mitigation_not_appropriate, communication_content_mitigation_omitted, communication_content_mitigation_judgement_not_stated]), communication_content_of(Subject, Result)), Answers),
    Answers == [communication_content_all_given - all_requirements_met, communication_content_unduly_delayed - requirements_not_met([without_undue_delay]), communication_content_mitigation_not_appropriate - all_requirements_met, communication_content_mitigation_omitted - requirements_not_met([mitigation_measures]), communication_content_mitigation_judgement_not_stated - indeterminate([mitigation_measures_appropriate])].
test(the_input_problems_of_the_input_fixtures) :-
    findall(Subject - Problems, (member(Subject, [input_contradictory_risk, input_contradictory_reasons, input_duplicate_key, input_unknown_key, input_not_a_list, input_wrong_type]), je_data_protection_law_2018_art_20_breach_notification_profile_for(Subject, Profile), je_data_protection_law_2018_art_20_breach_notification_input_problems(Profile, Problems)), Answers),
    Answers == [input_contradictory_risk - [contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])], input_contradictory_reasons - [contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])], input_duplicate_key - [duplicate_key(party_role)], input_unknown_key - [unknown_key(breach_severity)], input_not_a_list - [wrong_type(profile)], input_wrong_type - [wrong_type(notification_made_in_writing)]].

cp_test_names([the_status_table_is_the_verdict_vocabulary, exactly_72_hours_yields_one_eligible_verdict, seventy_three_hours_asks_for_the_reasons, zero_hours_is_within_the_period, the_facade_verdict_carries_a_citation, the_status_projection_reads_one_status, the_undue_delay_referral_carries_the_timing_context, the_unjustified_delay_referral_carries_the_timing_context, the_risk_referral_carries_no_hours, the_checklist_rows_after_72_hours, the_obligation_with_each_authority_decision, the_obligation_with_the_controller_judgements, the_obligation_names_the_missing_keys_in_gate_order, the_obligation_refers_an_unsure_condition, the_obligation_refers_an_unsure_high_risk, the_notification_content_results, the_notification_content_referral, the_communication_content_results, the_input_problems_of_the_input_fixtures]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
