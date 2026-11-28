% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [breach_notification_verdict/4, notification_obligation/2, authority_notification_content_check/2, data_subject_communication_check/2, breach_notification_verdict_status/2, breach_notification_verdict_status_values/1]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_kernel, [je_data_protection_law_2018_art_20_breach_notification_input_problems/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_fixtures, [je_data_protection_law_2018_art_20_breach_notification_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_in_time_at_72_hours, Profile),
    breach_notification_verdict_status(request(Profile, 72), eligible).
test(the_ineligible_verdict_holds_bound) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_unlikely_risk_however_late, Profile),
    breach_notification_verdict(Profile, 500, ineligible, [cite(je_dp_law_2018_art_20_p_1)]).
test(the_late_verdict_holds_with_both_citations_bound) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_late_with_justified_reasons, Profile),
    breach_notification_verdict(Profile, 73, eligible, [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]).
test(the_written_form_failure_holds_bound) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_not_in_writing, Profile),
    breach_notification_verdict(Profile, 200, notification_requirement_not_met(in_writing), [cite(je_dp_law_2018_art_20_p_1)]).
test(the_profile_order_does_not_change_the_verdict) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_in_time_at_72_hours, Profile),
    reverse(Profile, ReversedProfile),
    breach_notification_verdict(ReversedProfile, 72, eligible, [cite(je_dp_law_2018_art_20_p_1)]).
test(an_unbound_hours_argument_is_wrong_type) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_in_time_at_72_hours, Profile),
    breach_notification_verdict(Profile, _, input_problems([wrong_type(hours_elapsed)]), []).
test(an_atom_hours_argument_is_wrong_type) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_in_time_at_72_hours, Profile),
    breach_notification_verdict(Profile, seventy_two, Verdict, Citations),
    Verdict == input_problems([wrong_type(hours_elapsed)]),
    Citations == [].
test(profile_problems_come_before_the_hours_problem) :-
    breach_notification_verdict([attribute(party_role, unsure)], -3, Verdict, Citations),
    Verdict == input_problems([wrong_type(party_role), wrong_type(hours_elapsed)]),
    Citations == [].
test(the_processor_duty_holds_bound) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(obligation_processor, Profile),
    notification_obligation(Profile, [notify_controller(cite(je_dp_law_2018_art_22_p_1_g))]).
test(the_content_check_holds_bound) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(notification_content_all_given, Profile),
    authority_notification_content_check(Profile, all_requirements_met).
test(the_communication_check_holds_bound) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(communication_content_mitigation_omitted, Profile),
    data_subject_communication_check(Profile, requirements_not_met([mitigation_measures])).
test(a_repeated_unknown_key_is_named_once) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(breach_severity, one), attribute(breach_severity, two)], Problems),
    Problems == [unknown_key(breach_severity)].
test(an_unbound_contract_value_is_wrong_type) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(party_role, _)], Problems),
    Problems == [wrong_type(party_role)].
test(an_unknown_key_value_is_never_checked) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(breach_severity, _)], Problems),
    Problems == [unknown_key(breach_severity)].
test(a_crisp_key_does_not_take_unsure) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(notification_made_in_writing, unsure)], Problems),
    Problems == [wrong_type(notification_made_in_writing)].
test(a_partial_list_is_not_a_profile) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(party_role, controller)|_], Problems),
    Problems == [wrong_type(profile)].
test(an_element_that_is_not_an_attribute_is_not_a_profile) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(party_role, controller), party_role - controller], Problems),
    Problems == [wrong_type(profile)].
test(two_different_unbound_keys_are_two_unknown_keys) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(FirstKey, one), attribute(SecondKey, two)], Problems),
    Problems = [unknown_key(FirstNamed), unknown_key(SecondNamed)],
    FirstNamed == FirstKey,
    SecondNamed == SecondKey.
test(the_same_unbound_key_twice_is_one_unknown_key) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(SameKey, one), attribute(SameKey, two)], Problems),
    Problems = [unknown_key(Named)],
    Named == SameKey.
test(a_contradiction_is_refused_by_the_obligation) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true), attribute(breach_likely_to_result_in_high_risk, true)], Obligation),
    Obligation == input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])]).

test(every_other_bound_status_is_rejected, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_in_time_at_72_hours, Profile),
    breach_notification_verdict_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, eligible),
    breach_notification_verdict_status(request(Profile, 72), Other).
test(the_ineligible_profile_rejects_eligible_bound, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_unlikely_risk_however_late, Profile),
    breach_notification_verdict(Profile, 500, eligible, _).
test(the_late_verdict_rejects_a_short_citation_list, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_late_with_justified_reasons, Profile),
    breach_notification_verdict(Profile, 73, eligible, [cite(je_dp_law_2018_art_20_p_1)]).
test(the_processor_has_no_controller_list, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(obligation_processor, Profile),
    notification_obligation(Profile, [_, _, _]).
test(the_content_check_rejects_a_bound_failure, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(notification_content_all_given, Profile),
    authority_notification_content_check(Profile, requirements_not_met(_)).

cp_test_names([status_holds_with_the_verdict_bound, the_ineligible_verdict_holds_bound, the_late_verdict_holds_with_both_citations_bound, the_written_form_failure_holds_bound, the_profile_order_does_not_change_the_verdict, an_unbound_hours_argument_is_wrong_type, an_atom_hours_argument_is_wrong_type, profile_problems_come_before_the_hours_problem, the_processor_duty_holds_bound, the_content_check_holds_bound, the_communication_check_holds_bound, a_repeated_unknown_key_is_named_once, an_unbound_contract_value_is_wrong_type, an_unknown_key_value_is_never_checked, a_crisp_key_does_not_take_unsure, a_partial_list_is_not_a_profile, an_element_that_is_not_an_attribute_is_not_a_profile, two_different_unbound_keys_are_two_unknown_keys, the_same_unbound_key_twice_is_one_unknown_key, a_contradiction_is_refused_by_the_obligation]).
cp_test_fail_names([every_other_bound_status_is_rejected, the_ineligible_profile_rejects_eligible_bound, the_late_verdict_rejects_a_short_citation_list, the_processor_has_no_controller_list, the_content_check_rejects_a_bound_failure]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
