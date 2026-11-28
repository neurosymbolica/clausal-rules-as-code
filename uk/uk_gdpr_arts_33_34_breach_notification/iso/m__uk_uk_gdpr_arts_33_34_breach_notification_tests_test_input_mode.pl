% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_arts_33_34_breach_notification_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_gdpr_arts_33_34_breach_notification_breach_notification_verdict, [breach_notification_verdict/4, breach_notification_verdict_status/2, breach_notification_verdict_status_values/1, notification_obligation/2, authority_notification_content_check/2, data_subject_communication_check/2]).
:- use_module(m__uk_uk_gdpr_arts_33_34_breach_notification_fixtures, [uk_gdpr_arts_33_34_breach_notification_profile_for/2]).

test(eligible_holds_with_the_verdict_bound) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(in_time_at_the_seventy_two_hour_boundary, Request),
    breach_notification_verdict_status(Request, eligible).
test(ineligible_holds_with_verdict_and_citations_bound) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(risk_unlikely_however_late, Profile - HoursElapsed),
    breach_notification_verdict(Profile, HoursElapsed, ineligible, [cite(uk_gdpr_art_33_1)]).
test(the_reasons_requirement_holds_bound) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(one_hour_past_the_boundary_without_reasons, Profile - HoursElapsed),
    breach_notification_verdict(Profile, HoursElapsed, notification_requirement_not_met(reasons_for_delay), [cite(uk_gdpr_art_33_1)]).
test(the_undue_delay_requirement_holds_bound) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(unduly_delayed_inside_the_period, Profile - HoursElapsed),
    breach_notification_verdict(Profile, HoursElapsed, notification_requirement_not_met(without_undue_delay), [cite(uk_gdpr_art_33_1)]).
test(the_processor_list_holds_bound) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(processor_notifies_the_controller, Profile - _HoursElapsed),
    notification_obligation(Profile, [notify_controller(cite(uk_gdpr_art_33_2))]).
test(the_defaulted_list_holds_bound) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(high_risk_not_likely, Profile - _HoursElapsed),
    notification_obligation(Profile, [notify_supervisory_authority(cite(uk_gdpr_art_33_1)), document_breach(cite(uk_gdpr_art_33_5)), no_communication_required(cite(uk_gdpr_art_34_1)), inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])]).
test(the_phases_result_holds_bound) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(notification_gap_to_follow_in_phases, Profile - _HoursElapsed),
    authority_notification_content_check(Profile, information_to_follow_in_phases([nature_of_breach])).
test(the_communication_result_holds_bound) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(communication_unduly_delayed, Profile - _HoursElapsed),
    data_subject_communication_check(Profile, requirements_not_met([without_undue_delay])).
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    breach_notification_verdict(profile, 10, Verdict, Citations),
    Verdict == input_problems([wrong_type(profile)]),
    Citations == [].
test(an_unbound_profile_is_wrong_type_profile) :-
    notification_obligation(_Profile, Obligation),
    Obligation == input_problems([wrong_type(profile)]).
test(an_element_that_is_not_an_attribute_is_wrong_type_profile) :-
    authority_notification_content_check([attribute(party_role, controller), party_role], Result),
    Result == input_problems([wrong_type(profile)]).
test(an_unbound_hours_argument_is_wrong_type) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, true)], _HoursElapsed, Verdict, Citations),
    Verdict == input_problems([wrong_type(hours_elapsed)]),
    Citations == [].
test(a_fractional_hours_argument_is_wrong_type) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false)], 72.5, Verdict, Citations),
    Verdict == input_problems([wrong_type(hours_elapsed)]),
    Citations == [].
test(profile_problems_come_before_the_hours_problem) :-
    breach_notification_verdict(profile, -1, Verdict, _Citations),
    Verdict == input_problems([wrong_type(profile), wrong_type(hours_elapsed)]).
test(an_unknown_key_value_is_not_checked) :-
    data_subject_communication_check([attribute(extra_key, _Value)], Result),
    Result == input_problems([unknown_key(extra_key)]).
test(an_unbound_contract_value_is_wrong_type) :-
    authority_notification_content_check([attribute(notification_gives_contact_point, _Value)], Result),
    Result == input_problems([wrong_type(notification_gives_contact_point)]).
test(a_number_for_an_enumeration_key_is_wrong_type) :-
    notification_obligation([attribute(party_role, 1)], Obligation),
    Obligation == input_problems([wrong_type(party_role)]).
test(a_repeated_key_is_a_duplicate_whatever_its_values) :-
    notification_obligation([attribute(party_role, controller), attribute(party_role, controller)], Obligation),
    Obligation == input_problems([duplicate_key(party_role)]).
test(a_boolean_decision_value_is_wrong_type) :-
    notification_obligation([attribute(party_role, controller), attribute(supervisory_authority_decision_on_communication, true)], Obligation),
    Obligation == input_problems([wrong_type(supervisory_authority_decision_on_communication)]).
test(an_absent_decision_is_not_a_problem) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true)], Obligation),
    Obligation == [no_notification_required(cite(uk_gdpr_art_33_1)), document_breach(cite(uk_gdpr_art_33_5)), no_communication_required(cite(uk_gdpr_art_34_1)), inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])].
test(a_contradictory_pair_is_refused_by_a_query_that_does_not_read_it) :-
    data_subject_communication_check([attribute(breach_unlikely_to_result_in_risk, true), attribute(breach_likely_to_result_in_high_risk, true)], Result),
    Result == input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])]).

test(every_other_table_status_is_rejected_when_bound, fail) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(in_time_at_the_seventy_two_hour_boundary, Request),
    breach_notification_verdict_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, eligible),
    breach_notification_verdict_status(Request, Other).
test(a_final_verdict_with_empty_citations_is_rejected, fail) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(risk_unlikely_however_late, Profile - HoursElapsed),
    breach_notification_verdict(Profile, HoursElapsed, ineligible, []).
test(the_undue_delay_requirement_is_not_the_reasons_requirement, fail) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(one_hour_past_the_boundary_without_reasons, Profile - HoursElapsed),
    breach_notification_verdict(Profile, HoursElapsed, notification_requirement_not_met(without_undue_delay), _Citations).
test(the_defaulted_list_without_its_last_item_is_rejected, fail) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(high_risk_not_likely, Profile - _HoursElapsed),
    notification_obligation(Profile, [notify_supervisory_authority(cite(uk_gdpr_art_33_1)), document_breach(cite(uk_gdpr_art_33_5)), no_communication_required(cite(uk_gdpr_art_34_1))]).
test(the_phases_result_is_not_a_plain_gap, fail) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(notification_gap_to_follow_in_phases, Profile - _HoursElapsed),
    authority_notification_content_check(Profile, requirements_not_met(_Items)).

cp_test_names([eligible_holds_with_the_verdict_bound, ineligible_holds_with_verdict_and_citations_bound, the_reasons_requirement_holds_bound, the_undue_delay_requirement_holds_bound, the_processor_list_holds_bound, the_defaulted_list_holds_bound, the_phases_result_holds_bound, the_communication_result_holds_bound, a_term_that_is_not_a_list_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, an_element_that_is_not_an_attribute_is_wrong_type_profile, an_unbound_hours_argument_is_wrong_type, a_fractional_hours_argument_is_wrong_type, profile_problems_come_before_the_hours_problem, an_unknown_key_value_is_not_checked, an_unbound_contract_value_is_wrong_type, a_number_for_an_enumeration_key_is_wrong_type, a_repeated_key_is_a_duplicate_whatever_its_values, a_boolean_decision_value_is_wrong_type, an_absent_decision_is_not_a_problem, a_contradictory_pair_is_refused_by_a_query_that_does_not_read_it]).
cp_test_fail_names([every_other_table_status_is_rejected_when_bound, a_final_verdict_with_empty_citations_is_rejected, the_undue_delay_requirement_is_not_the_reasons_requirement, the_defaulted_list_without_its_last_item_is_rejected, the_phases_result_is_not_a_plain_gap]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
