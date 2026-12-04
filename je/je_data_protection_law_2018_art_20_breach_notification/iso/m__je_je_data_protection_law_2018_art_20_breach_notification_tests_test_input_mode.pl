% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [breach_notification_verdict/4, breach_notification_verdict_status/2, breach_notification_verdict_status_values/1, notification_obligation/2, authority_notification_content_check/2, data_subject_communication_check/2, authority_notification_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_kernel, [je_data_protection_law_2018_art_20_breach_notification_input_problems/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_fixtures, [je_data_protection_law_2018_art_20_breach_notification_profile_for/2]).

test(the_eligible_status_holds_when_bound) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(within_period_at_72_hours, Request),
    breach_notification_verdict_status(Request, eligible).
test(the_ineligible_status_holds_when_bound) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(unlikely_to_result_in_risk, Request),
    breach_notification_verdict_status(Request, ineligible).
test(the_breach_key_status_holds_when_bound) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(not_a_personal_data_breach, Request),
    breach_notification_verdict_status(Request, not_a_personal_data_breach).
test(the_verdict_and_cites_hold_when_bound) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_accompanied_by_reasons_for_delay, true), attribute(delay_justified_by_reasons, true)], 73, eligible, [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]).
test(the_processor_obligation_holds_when_bound) :-
    notification_obligation([attribute(party_role, processor)], [notify_controller(cite(je_dp_law_2018_art_22_p_1_g))]).
test(the_communication_result_holds_when_bound) :-
    data_subject_communication_check([attribute(communication_made_without_undue_delay, false), attribute(communication_describes_nature_in_clear_and_plain_language, true), attribute(communication_gives_contact_point, true), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, true)], requirements_not_met([without_undue_delay])).
test(the_period_end_holds_when_bound) :-
    authority_notification_period_end(date(2032, 2, 27), 10, period_end(date(2032, 3, 1), 11)).
test(a_non_list_profile_is_a_profile_problem) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems(not_a_list, [wrong_type(profile)]).
test(an_unbound_profile_is_a_profile_problem) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems(_, [wrong_type(profile)]).
test(a_partial_list_is_a_profile_problem) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(party_role, controller)|_], [wrong_type(profile)]).
test(an_element_that_is_not_an_attribute_is_a_profile_problem) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(party_role, controller), party_role - controller], [wrong_type(profile)]).
test(a_compound_key_with_an_unbound_part_is_a_profile_problem) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(key(_), true)], [wrong_type(profile)]).
test(the_empty_profile_has_no_problem) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([], []).
test(an_unbound_key_is_named_as_given) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(Key, anything)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(two_different_unbound_keys_are_two_keys) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(FirstKey, one), attribute(SecondKey, two)], Problems),
    Problems = [unknown_key(FirstNamed), unknown_key(SecondNamed)],
    FirstNamed == FirstKey,
    SecondNamed == SecondKey.
test(the_same_unbound_key_twice_is_one_key) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(Key, one), attribute(Key, two)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(the_value_of_an_unknown_key_is_never_checked) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(colour, _)], [unknown_key(colour)]).
test(an_unbound_contract_value_is_wrong_type) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(party_role, _)], [wrong_type(party_role)]).
test(a_duplicate_key_is_not_also_wrong_type) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(party_role, chair), attribute(party_role, controller)], [duplicate_key(party_role)]).
test(the_unsure_atom_is_not_a_crisp_value) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(notification_made_in_writing, unsure)], [wrong_type(notification_made_in_writing)]).
test(a_string_is_not_a_judgement) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(breach_unlikely_to_result_in_risk, "true")], [wrong_type(breach_unlikely_to_result_in_risk)]).
test(an_unknown_authority_decision_is_wrong_type) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(supervisory_authority_decision_on_communication, unsure)], [wrong_type(supervisory_authority_decision_on_communication)]).
test(problems_come_in_contract_order_then_unknown_keys) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(zebra, 1), attribute(party_role, chair), attribute(personal_data_breach_occurred, maybe)], [wrong_type(personal_data_breach_occurred), wrong_type(party_role), unknown_key(zebra)]).
test(the_reasons_pair_is_contradictory) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(delay_justified_by_reasons, true), attribute(notification_accompanied_by_reasons_for_delay, false)], [contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])]).
test(the_risk_pair_is_contradictory) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(breach_unlikely_to_result_in_risk, true), attribute(breach_likely_to_result_in_high_risk, true)], [contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])]).
test(a_duplicated_pair_key_gives_no_contradiction) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(breach_unlikely_to_result_in_risk, true), attribute(breach_unlikely_to_result_in_risk, true), attribute(breach_likely_to_result_in_high_risk, true)], [duplicate_key(breach_unlikely_to_result_in_risk)]).
test(an_input_problem_comes_before_a_false_breach_key) :-
    breach_notification_verdict([attribute(personal_data_breach_occurred, false), attribute(party_role, chair)], 5, input_problems([wrong_type(party_role)]), []).
test(every_profile_query_refuses_a_contradictory_pair) :-
    notification_obligation([attribute(breach_unlikely_to_result_in_risk, true), attribute(breach_likely_to_result_in_high_risk, true)], input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])])),
    authority_notification_content_check([attribute(breach_unlikely_to_result_in_risk, true), attribute(breach_likely_to_result_in_high_risk, true)], input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])])),
    data_subject_communication_check([attribute(breach_unlikely_to_result_in_risk, true), attribute(breach_likely_to_result_in_high_risk, true)], input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])])).
test(a_fractional_hour_count_is_wrong_type) :-
    breach_notification_verdict([], 1.5, input_problems([wrong_type(hours_elapsed)]), []).
test(an_unbound_hour_count_is_wrong_type) :-
    breach_notification_verdict([], _, input_problems([wrong_type(hours_elapsed)]), []).
test(profile_problems_come_before_the_hour_problem) :-
    breach_notification_verdict(not_a_list, -2, input_problems([wrong_type(profile), wrong_type(hours_elapsed)]), []).
test(a_day_that_does_not_exist_is_wrong_type) :-
    authority_notification_period_end(date(2025, 2, 29), 5, input_problems([wrong_type(awareness_date)])).
test(a_leap_day_is_a_real_day) :-
    authority_notification_period_end(date(2024, 2, 29), 5, period_end(date(2024, 3, 3), 6)).
test(the_year_zero_is_wrong_type) :-
    authority_notification_period_end(date(0, 1, 1), 5, input_problems([wrong_type(awareness_date)])).
test(the_last_admitted_day_gives_an_end) :-
    authority_notification_period_end(date(9999, 12, 28), 5, period_end(date(9999, 12, 31), 6)).
test(an_unbound_date_is_wrong_type) :-
    authority_notification_period_end(_, 5, input_problems([wrong_type(awareness_date)])).
test(both_bad_arguments_are_named_in_order) :-
    authority_notification_period_end(date(2025, 13, 1), -1, input_problems([wrong_type(awareness_date), wrong_type(awareness_hour)])).
test(the_other_reading_labels_a_refused_call) :-
    notification_period_end_other_reading(date(9999, 12, 31), 0, drafters_reading(start_of_hour), input_problems([wrong_type(awareness_date)])).

test(every_other_table_status_is_rejected, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(within_period_at_72_hours, Request),
    breach_notification_verdict_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, eligible),
    breach_notification_verdict_status(Request, Other).
test(a_wrong_bound_cites_list_is_rejected, fail) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_accompanied_by_reasons_for_delay, true), attribute(delay_justified_by_reasons, true)], 73, eligible, [cite(je_dp_law_2018_art_20_p_1)]).

cp_test_names([the_eligible_status_holds_when_bound, the_ineligible_status_holds_when_bound, the_breach_key_status_holds_when_bound, the_verdict_and_cites_hold_when_bound, the_processor_obligation_holds_when_bound, the_communication_result_holds_when_bound, the_period_end_holds_when_bound, a_non_list_profile_is_a_profile_problem, an_unbound_profile_is_a_profile_problem, a_partial_list_is_a_profile_problem, an_element_that_is_not_an_attribute_is_a_profile_problem, a_compound_key_with_an_unbound_part_is_a_profile_problem, the_empty_profile_has_no_problem, an_unbound_key_is_named_as_given, two_different_unbound_keys_are_two_keys, the_same_unbound_key_twice_is_one_key, the_value_of_an_unknown_key_is_never_checked, an_unbound_contract_value_is_wrong_type, a_duplicate_key_is_not_also_wrong_type, the_unsure_atom_is_not_a_crisp_value, a_string_is_not_a_judgement, an_unknown_authority_decision_is_wrong_type, problems_come_in_contract_order_then_unknown_keys, the_reasons_pair_is_contradictory, the_risk_pair_is_contradictory, a_duplicated_pair_key_gives_no_contradiction, an_input_problem_comes_before_a_false_breach_key, every_profile_query_refuses_a_contradictory_pair, a_fractional_hour_count_is_wrong_type, an_unbound_hour_count_is_wrong_type, profile_problems_come_before_the_hour_problem, a_day_that_does_not_exist_is_wrong_type, a_leap_day_is_a_real_day, the_year_zero_is_wrong_type, the_last_admitted_day_gives_an_end, an_unbound_date_is_wrong_type, both_bad_arguments_are_named_in_order, the_other_reading_labels_a_refused_call]).
cp_test_fail_names([every_other_table_status_is_rejected, a_wrong_bound_cites_list_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
