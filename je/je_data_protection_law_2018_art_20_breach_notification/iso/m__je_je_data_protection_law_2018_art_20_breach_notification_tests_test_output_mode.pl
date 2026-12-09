% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [decide_breach_notification_verdict/2, breach_notification_verdict/4, breach_notification_verdict_checklist/2, notification_obligation/2, authority_notification_content_check/2, data_subject_communication_check/2, authority_notification_period_end/3, notification_period_end_other_reading/4, notification_position/3]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_fixtures, [je_data_protection_law_2018_art_20_breach_notification_profile_for/2, je_data_protection_law_2018_art_20_breach_notification_assess/2]).

test(the_unjustified_late_notification_refers_with_the_timing_context) :-
    findall(Result, je_data_protection_law_2018_art_20_breach_notification_assess(late_notification_with_unjustified_reasons, Result), Results),
    Results == [breach_notification_verdict_verdict(needs_legal_review(open_textured(delay_justified_by_reasons, cite(je_dp_law_2018_art_20_p_2)), [inputs_relied_on([hours_elapsed - 73, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - false])]), [])].
test(the_unsure_breach_key_refers_on_itself) :-
    findall(Result, je_data_protection_law_2018_art_20_breach_notification_assess(incident_unsure_as_personal_data_breach, Result), Results),
    Results == [breach_notification_verdict_verdict(needs_legal_review(open_textured(personal_data_breach_occurred, cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach_occurred - unsure])]), [])].
test(a_missing_key_stands_before_the_unsure_breach_key) :-
    findall(Result, je_data_protection_law_2018_art_20_breach_notification_assess(incident_unsure_with_timing_judgement_missing, Result), Results),
    Results == [breach_notification_verdict_verdict(indeterminate([notification_made_without_undue_delay]), [])].
test(an_empty_profile_asks_for_the_risk_judgement) :-
    findall(Result, je_data_protection_law_2018_art_20_breach_notification_assess(profile_with_no_facts, Result), Results),
    Results == [breach_notification_verdict_verdict(indeterminate([breach_unlikely_to_result_in_risk]), [])].
test(the_contradictory_risk_pair_is_an_input_problem) :-
    findall(Result, je_data_protection_law_2018_art_20_breach_notification_assess(contradictory_risk_judgements, Result), Results),
    Results == [breach_notification_verdict_verdict(input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])]), [])].
test(an_unsure_risk_inside_72_hours_refers_on_the_risk) :-
    findall(Verdict - Cites, breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, unsure), attribute(notification_made_in_writing, true), attribute(notification_made_without_undue_delay, false)], 5, Verdict, Cites), Answers),
    Answers == [needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]) - []].
test(an_unsure_undue_delay_carries_the_hours) :-
    findall(Verdict - Cites, breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_made_without_undue_delay, unsure)], 40, Verdict, Cites), Answers),
    Answers == [needs_legal_review(open_textured(notification_made_without_undue_delay, cite(je_dp_law_2018_art_20_p_1)), [inputs_relied_on([hours_elapsed - 40, breach_unlikely_to_result_in_risk - false, notification_made_without_undue_delay - unsure])]) - []].
test(the_facade_decision_carries_the_cites) :-
    findall(Result, decide_breach_notification_verdict(case([attribute(breach_unlikely_to_result_in_risk, true)], 200), Result), Results),
    Results == [breach_notification_verdict_verdict(ineligible, [cite(je_dp_law_2018_art_20_p_1)])].
test(the_checklist_rows_of_a_prompt_notification) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(prompt_written_notification, Profile),
    findall(Items, breach_notification_verdict_checklist(case(Profile, 10), Items), AllItems),
    AllItems == [[item(personal_data_breach, met, cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)), item(notification_duty, met, cite(je_dp_law_2018_art_20_p_1)), item(in_writing, met, cite(je_dp_law_2018_art_20_p_1)), item(timing, met, cite(je_dp_law_2018_art_20_p_1))]].
test(the_high_risk_controller_list) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(controller_high_risk_must_communicate, Profile),
    findall(Obligation, notification_obligation(Profile, Obligation), Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_6))]].
test(the_disproportionate_effort_list) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(controller_disproportionate_effort, Profile),
    findall(Obligation, notification_obligation(Profile, Obligation), Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), public_communication_or_similar_measure(cite(je_dp_law_2018_art_20_p_7_c))]].
test(the_authority_decision_governs) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(controller_authority_required_communication, Profile),
    findall(Obligation, notification_obligation(Profile, Obligation), Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_8))]].
test(an_unlikely_risk_without_decision_owes_no_communication) :-
    findall(Obligation, notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true), attribute(supervisory_authority_decision_on_communication, no_decision)], Obligation), Obligations),
    Obligations == [[no_notification_required(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_6))]].
test(the_unsure_processor_is_referred_on_the_breach_key) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(processor_unsure_of_breach, Profile),
    findall(Obligation, notification_obligation(Profile, Obligation), Obligations),
    Obligations == [needs_legal_review(open_textured(personal_data_breach_occurred, cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach_occurred - unsure])])].
test(a_high_risk_waits_on_the_first_absent_condition) :-
    findall(Obligation, notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, true)], Obligation), Obligations),
    Obligations == [indeterminate([proportionate_protection_measures_applied_to_affected_data])].
test(the_categories_not_possible_are_not_missing) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(notification_categories_not_possible, Profile),
    findall(Result, authority_notification_content_check(Profile, Result), Results),
    Results == [all_requirements_met].
test(the_categories_possible_but_not_given_are_missing) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(notification_categories_possible_not_given, Profile),
    findall(Result, authority_notification_content_check(Profile, Result), Results),
    Results == [requirements_not_met([categories_and_approximate_numbers])].
test(the_plain_language_judgement_refers) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(communication_plain_language_unsure, Profile),
    findall(Result, data_subject_communication_check(Profile, Result), Results),
    Results == [needs_legal_review(open_textured(communication_describes_nature_in_clear_and_plain_language, cite(je_dp_law_2018_art_20_p_6_b)), [inputs_relied_on([communication_made_without_undue_delay - true, communication_describes_nature_in_clear_and_plain_language - unsure])])].
test(a_false_breach_key_ends_the_communication_check) :-
    findall(Result, data_subject_communication_check([attribute(personal_data_breach_occurred, false)], Result), Results),
    Results == [not_a_personal_data_breach].
test(the_own_end_crosses_a_year_end) :-
    findall(PeriodEnd, authority_notification_period_end(date(2025, 12, 30), 10, PeriodEnd), PeriodEnds),
    PeriodEnds = [period_end(date(2026, 1, 2), 11)].
test(the_other_reading_of_hour_0_across_a_year_end) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(2025, 12, 30), 0, Reading, PeriodEnd), Answers),
    Answers = [drafters_reading(start_of_hour) - period_end(date(2026, 1, 1), 24)].
test(a_large_number_of_hours_is_after) :-
    findall(Position - Cites, notification_position(100000000, Position, Cites), Answers),
    Answers == [after_72_hours - [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]].

cp_test_names([the_unjustified_late_notification_refers_with_the_timing_context, the_unsure_breach_key_refers_on_itself, a_missing_key_stands_before_the_unsure_breach_key, an_empty_profile_asks_for_the_risk_judgement, the_contradictory_risk_pair_is_an_input_problem, an_unsure_risk_inside_72_hours_refers_on_the_risk, an_unsure_undue_delay_carries_the_hours, the_facade_decision_carries_the_cites, the_checklist_rows_of_a_prompt_notification, the_high_risk_controller_list, the_disproportionate_effort_list, the_authority_decision_governs, an_unlikely_risk_without_decision_owes_no_communication, the_unsure_processor_is_referred_on_the_breach_key, a_high_risk_waits_on_the_first_absent_condition, the_categories_not_possible_are_not_missing, the_categories_possible_but_not_given_are_missing, the_plain_language_judgement_refers, a_false_breach_key_ends_the_communication_check, the_own_end_crosses_a_year_end, the_other_reading_of_hour_0_across_a_year_end, a_large_number_of_hours_is_after]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
