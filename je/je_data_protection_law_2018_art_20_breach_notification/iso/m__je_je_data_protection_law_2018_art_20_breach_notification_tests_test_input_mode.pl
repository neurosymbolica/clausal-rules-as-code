% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [breach_notification_verdict/4, breach_notification_verdict_status/2, notification_obligation/2, authority_notification_content_check/2, data_subject_communication_check/2, authority_notification_period_end/3, notification_period_end_other_reading/4, notification_position/3]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_fixtures, [je_data_protection_law_2018_art_20_breach_notification_profile_for/2, je_data_protection_law_2018_art_20_breach_notification_assess/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_kernel, [je_data_protection_law_2018_art_20_breach_notification_input_problems/2]).

test(eligible_bound_holds) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(notification_at_72_hours, breach_notification_verdict_verdict(eligible, [cite(je_dp_law_2018_art_20_p_1)])).
test(ineligible_bound_holds) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false)], 0, indeterminate([notification_made_in_writing]), []),
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, true)], 0, ineligible, [cite(je_dp_law_2018_art_20_p_1)]).
test(reasons_for_delay_bound_holds) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(notification_at_73_hours_without_reasons, breach_notification_verdict_verdict(notification_requirement_not_met(reasons_for_delay), [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)])).
test(in_writing_bound_holds) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(notification_not_in_writing, breach_notification_verdict_verdict(notification_requirement_not_met(in_writing), [cite(je_dp_law_2018_art_20_p_1)])).
test(without_undue_delay_bound_holds) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(notification_unduly_delayed_within_72_hours, breach_notification_verdict_verdict(notification_requirement_not_met(without_undue_delay), [cite(je_dp_law_2018_art_20_p_1)])).
test(justified_late_bound_holds) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(late_notification_with_justified_reasons, breach_notification_verdict_verdict(eligible, [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)])).
test(not_a_personal_data_breach_bound_holds) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(incident_not_a_personal_data_breach, breach_notification_verdict_verdict(not_a_personal_data_breach, [cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)])).
test(status_bound_holds) :-
    breach_notification_verdict_status(case([attribute(breach_unlikely_to_result_in_risk, true)], 9), ineligible).
test(bound_controller_list_holds) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(controller_breach_not_high_risk, Profile),
    notification_obligation(Profile, [notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_6))]).
test(bound_processor_list_holds) :-
    notification_obligation([attribute(party_role, processor)], [notify_controller(cite(je_dp_law_2018_art_22_p_1_g))]).
test(bound_content_result_holds) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(notification_missing_nature_in_phases, Profile),
    authority_notification_content_check(Profile, information_to_follow_in_phases([nature_of_breach])).
test(bound_communication_result_holds) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(communication_unduly_delayed, Profile),
    data_subject_communication_check(Profile, requirements_not_met([without_undue_delay])).
test(bound_own_end_holds_in_a_leap_year) :-
    authority_notification_period_end(date(2032, 2, 27), 10, period_end(date(2032, 3, 1), 11)).
test(bound_other_reading_holds) :-
    notification_period_end_other_reading(date(2032, 2, 29), 5, drafters_reading(start_of_hour), period_end(date(2032, 3, 3), 5)).
test(bound_position_holds) :-
    notification_position(0, within_72_hours, [cite(je_dp_law_2018_art_20_p_1)]).
test(a_term_that_is_not_a_list_is_not_a_profile) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems(not_a_list, Problems),
    Problems == [wrong_type(profile)].
test(an_element_that_is_not_an_attribute_is_not_a_profile) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([party_role - controller], Problems),
    Problems == [wrong_type(profile)].
test(wrong_type_comes_before_unknown_key) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(colour, red), attribute(party_role, boss)], Problems),
    Problems == [wrong_type(party_role), unknown_key(colour)].
test(an_unknown_key_is_named_once) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(colour, red), attribute(colour, blue)], Problems),
    Problems == [unknown_key(colour)].
test(a_crisp_key_refuses_unsure) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(notification_made_in_writing, unsure)], Problems),
    Problems == [wrong_type(notification_made_in_writing)].
test(the_verdict_lists_profile_problems_then_hours) :-
    findall(Verdict - Cites, breach_notification_verdict([attribute(party_role, boss)], -1, Verdict, Cites), Answers),
    Answers == [input_problems([wrong_type(party_role), wrong_type(hours_elapsed)]) - []].
test(the_verdict_refuses_a_profile_that_is_not_a_list) :-
    findall(Verdict - Cites, breach_notification_verdict(not_a_list, 5, Verdict, Cites), Answers),
    Answers == [input_problems([wrong_type(profile)]) - []].
test(the_verdict_refuses_fractional_hours) :-
    findall(Verdict - Cites, breach_notification_verdict([], 72.5, Verdict, Cites), Answers),
    Answers == [input_problems([wrong_type(hours_elapsed)]) - []].
test(an_input_problem_comes_before_a_false_breach_key) :-
    findall(Obligation, notification_obligation([attribute(personal_data_breach_occurred, false), attribute(personal_data_breach_occurred, false)], Obligation), Obligations),
    Obligations == [input_problems([duplicate_key(personal_data_breach_occurred)])].
test(a_contradictory_pair_is_refused_by_the_content_check) :-
    findall(Result, authority_notification_content_check([attribute(delay_justified_by_reasons, true), attribute(notification_accompanied_by_reasons_for_delay, false)], Result), Results),
    Results == [input_problems([contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])])].
test(a_day_that_does_not_exist_is_wrong_type) :-
    findall(PeriodEnd, authority_notification_period_end(date(2025, 2, 29), 5, PeriodEnd), PeriodEnds),
    PeriodEnds == [input_problems([wrong_type(awareness_date)])].
test(both_arguments_wrong_are_both_named) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(2025, 13, 1), 24, Reading, PeriodEnd), Answers),
    Answers == [drafters_reading(start_of_hour) - input_problems([wrong_type(awareness_date), wrong_type(awareness_hour)])].
test(an_unbound_hours_argument_is_wrong_type) :-
    findall(Position - Cites, notification_position(_UnboundHours, Position, Cites), Answers),
    Answers == [input_problems([wrong_type(hours_elapsed)]) - []].
test(negative_hours_have_no_position) :-
    findall(Position - Cites, notification_position(-3, Position, Cites), Answers),
    Answers == [input_problems([wrong_type(hours_elapsed)]) - []].

test(eligible_bound_is_not_ineligible, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(notification_at_72_hours, breach_notification_verdict_verdict(ineligible, _)).

cp_test_names([eligible_bound_holds, ineligible_bound_holds, reasons_for_delay_bound_holds, in_writing_bound_holds, without_undue_delay_bound_holds, justified_late_bound_holds, not_a_personal_data_breach_bound_holds, status_bound_holds, bound_controller_list_holds, bound_processor_list_holds, bound_content_result_holds, bound_communication_result_holds, bound_own_end_holds_in_a_leap_year, bound_other_reading_holds, bound_position_holds, a_term_that_is_not_a_list_is_not_a_profile, an_element_that_is_not_an_attribute_is_not_a_profile, wrong_type_comes_before_unknown_key, an_unknown_key_is_named_once, a_crisp_key_refuses_unsure, the_verdict_lists_profile_problems_then_hours, the_verdict_refuses_a_profile_that_is_not_a_list, the_verdict_refuses_fractional_hours, an_input_problem_comes_before_a_false_breach_key, a_contradictory_pair_is_refused_by_the_content_check, a_day_that_does_not_exist_is_wrong_type, both_arguments_wrong_are_both_named, an_unbound_hours_argument_is_wrong_type, negative_hours_have_no_position]).
cp_test_fail_names([eligible_bound_is_not_ineligible]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
