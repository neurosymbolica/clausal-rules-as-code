% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_arts33_34_breach_notification_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_breach_notification_verdict, [breach_notification_verdict/4, breach_notification_verdict_status/2, breach_notification_verdict_status_values/1, notification_obligation/2, authority_notification_deadline/3, authority_notification_period_end/3, authority_notification_content_check/2, data_subject_communication_check/2]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_fixtures, [gdpr_arts33_34_breach_notification_profile_for/2]).

test(eligible_holds_with_the_verdict_bound) :-
    gdpr_arts33_34_breach_notification_profile_for(on_time_at_the_last_hour, Case),
    breach_notification_verdict_status(Case, eligible).
test(ineligible_holds_with_the_verdict_bound) :-
    gdpr_arts33_34_breach_notification_profile_for(unlikely_to_result_in_risk, Case),
    breach_notification_verdict_status(Case, ineligible).
test(verdict_and_cites_both_bound) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, false)], 10, notification_requirement_not_met(without_undue_delay), [cite(eu_reg_2016_679_art_33_1)]).
test(a_bound_obligation_list) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true), attribute(supervisory_authority_decision_on_communication, no_decision)], [no_notification_required(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), no_communication_required(cite(eu_reg_2016_679_art_34_1))]).
test(a_bound_deadline) :-
    authority_notification_deadline(date(2025, 12, 30), date(2026, 1, 2), 72).
test(a_bound_period_end) :-
    authority_notification_period_end(date(2025, 10, 31), 10, period_end(date(2025, 11, 3), 11)).
test(a_bound_content_result) :-
    gdpr_arts33_34_breach_notification_profile_for(notification_content_in_phases, notification(Profile, _)),
    authority_notification_content_check(Profile, information_to_follow_in_phases([contact_point])).
test(a_bound_communication_result) :-
    gdpr_arts33_34_breach_notification_profile_for(communication_complete, notification(Profile, _)),
    data_subject_communication_check(Profile, all_requirements_met).
test(a_fractional_hour_count_is_refused) :-
    breach_notification_verdict([], 1.5, input_problems([wrong_type(hours_elapsed)]), []).
test(an_atom_hour_count_is_refused) :-
    breach_notification_verdict([], seventy_two, input_problems([wrong_type(hours_elapsed)]), []).
test(an_unbound_hour_count_is_refused) :-
    breach_notification_verdict([], _, Verdict, Cites),
    Verdict == input_problems([wrong_type(hours_elapsed)]),
    Cites == [].
test(hours_stay_seventy_two_for_a_bad_date) :-
    authority_notification_deadline(not_a_date, input_problems([wrong_type(awareness_date)]), 72).
test(a_date_of_the_wrong_arity_is_refused) :-
    authority_notification_deadline(date(2025, 1), input_problems([wrong_type(awareness_date)]), 72).
test(year_zero_is_refused) :-
    authority_notification_deadline(date(0, 1, 1), input_problems([wrong_type(awareness_date)]), 72).
test(year_ten_thousand_is_refused) :-
    authority_notification_deadline(date(10000, 1, 1), input_problems([wrong_type(awareness_date)]), 72).
test(the_thirtieth_of_december_9999_is_refused) :-
    authority_notification_period_end(date(9999, 12, 30), 5, input_problems([wrong_type(awareness_date)])).
test(an_atom_awareness_hour_is_refused) :-
    authority_notification_period_end(date(2025, 1, 1), ten, input_problems([wrong_type(awareness_hour)])).
test(hour_twenty_four_is_refused) :-
    authority_notification_period_end(date(2025, 1, 1), 24, input_problems([wrong_type(awareness_hour)])).
test(hour_twenty_three_is_accepted) :-
    authority_notification_period_end(date(2025, 1, 1), 23, period_end(date(2025, 1, 4), 24)).
test(an_atom_profile_is_refused_by_the_obligation_query) :-
    notification_obligation(not_a_profile, input_problems([wrong_type(profile)])).
test(a_string_value_is_a_wrong_type) :-
    notification_obligation([attribute(party_role, "controller")], input_problems([wrong_type(party_role)])).
test(a_duplicated_key_is_refused_by_the_content_check) :-
    authority_notification_content_check([attribute(notification_gives_contact_point, true), attribute(notification_gives_contact_point, true)], input_problems([duplicate_key(notification_gives_contact_point)])).
test(a_contradictory_pair_is_refused_by_every_profile_query) :-
    Profile = [attribute(breach_unlikely_to_result_in_risk, true), attribute(breach_likely_to_result_in_high_risk, true)],
    Problems = [contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])],
    breach_notification_verdict(Profile, 5, input_problems(Problems), []),
    notification_obligation(Profile, input_problems(Problems)),
    authority_notification_content_check(Profile, input_problems(Problems)),
    data_subject_communication_check(Profile, input_problems(Problems)).
test(a_present_decision_value_true_is_never_defaulted) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true), attribute(supervisory_authority_decision_on_communication, true)], input_problems([wrong_type(supervisory_authority_decision_on_communication)])).

test(ineligible_is_rejected_where_eligible_holds, fail) :-
    gdpr_arts33_34_breach_notification_profile_for(on_time_at_the_last_hour, Case),
    breach_notification_verdict_status(Case, ineligible).
test(every_other_table_status_is_rejected, fail) :-
    gdpr_arts33_34_breach_notification_profile_for(unlikely_to_result_in_risk, Case),
    breach_notification_verdict_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, ineligible),
    breach_notification_verdict_status(Case, Other).
test(a_final_verdict_with_empty_cites_is_rejected, fail) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, false)], 10, notification_requirement_not_met(without_undue_delay), []).
test(a_bound_obligation_list_without_the_default_item_is_rejected, fail) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true)], [no_notification_required(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), no_communication_required(cite(eu_reg_2016_679_art_34_1))]).
test(a_wrong_bound_deadline_is_rejected, fail) :-
    authority_notification_deadline(date(2025, 12, 30), date(2026, 1, 3), 72).
test(a_wrong_bound_end_hour_is_rejected, fail) :-
    authority_notification_period_end(date(2025, 10, 31), 10, period_end(date(2025, 11, 3), 10)).

cp_test_names([eligible_holds_with_the_verdict_bound, ineligible_holds_with_the_verdict_bound, verdict_and_cites_both_bound, a_bound_obligation_list, a_bound_deadline, a_bound_period_end, a_bound_content_result, a_bound_communication_result, a_fractional_hour_count_is_refused, an_atom_hour_count_is_refused, an_unbound_hour_count_is_refused, hours_stay_seventy_two_for_a_bad_date, a_date_of_the_wrong_arity_is_refused, year_zero_is_refused, year_ten_thousand_is_refused, the_thirtieth_of_december_9999_is_refused, an_atom_awareness_hour_is_refused, hour_twenty_four_is_refused, hour_twenty_three_is_accepted, an_atom_profile_is_refused_by_the_obligation_query, a_string_value_is_a_wrong_type, a_duplicated_key_is_refused_by_the_content_check, a_contradictory_pair_is_refused_by_every_profile_query, a_present_decision_value_true_is_never_defaulted]).
cp_test_fail_names([ineligible_is_rejected_where_eligible_holds, every_other_table_status_is_rejected, a_final_verdict_with_empty_cites_is_rejected, a_bound_obligation_list_without_the_default_item_is_rejected, a_wrong_bound_deadline_is_rejected, a_wrong_bound_end_hour_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
