% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_content_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_content_nis2_incident_report_content, [report_content_requirement/4, report_content_items/3, report_recipient/3, onward_transmission_duties/3, nis2_incident_report_content_status/2]).
:- use_module(m__eu_nis2_incident_report_content_kernel, [nis2_incident_report_content_input_problems/2]).
:- use_module(m__eu_nis2_incident_report_content_fixtures, [nis2_incident_report_content_profile_for/2]).

test(bound_both_duties) :-
    nis2_incident_report_content_profile_for(both_duties, Profile),
    onward_transmission_duties(Profile, duties([competent_authority_forwards_notification_to_csirt, single_point_of_contact_provided_with_relevant_information]), [cite(eu_dir_2022_2555_art_23_1)]).
test(bound_forwarding_only) :-
    nis2_incident_report_content_profile_for(competent_authority_domestic, Profile),
    onward_transmission_duties(Profile, duties([competent_authority_forwards_notification_to_csirt]), [cite(eu_dir_2022_2555_art_23_1)]).
test(bound_single_point_of_contact_only) :-
    nis2_incident_report_content_profile_for(csirt_cross_border, Profile),
    onward_transmission_duties(Profile, duties([single_point_of_contact_provided_with_relevant_information]), [cite(eu_dir_2022_2555_art_23_1)]).
test(bound_no_duty) :-
    nis2_incident_report_content_profile_for(no_duty, Profile),
    nis2_incident_report_content_status(Profile, no_onward_transmission_duty).
test(bound_referral) :-
    nis2_incident_report_content_profile_for(unsure_judgement, Profile),
    onward_transmission_duties(Profile, needs_legal_review(open_textured(significant_incident_cross_border_or_cross_sectoral, cite(eu_dir_2022_2555_art_23_1)), [inputs_relied_on([member_state_provides_notification_to_competent_authority - true, significant_incident_cross_border_or_cross_sectoral - unsure])]), []).
test(bound_missing_judgement) :-
    nis2_incident_report_content_profile_for(missing_judgement, Profile),
    onward_transmission_duties(Profile, indeterminate([significant_incident_cross_border_or_cross_sectoral]), []).
test(bound_missing_member_state_choice) :-
    nis2_incident_report_content_profile_for(missing_member_state_choice, Profile),
    onward_transmission_duties(Profile, indeterminate([member_state_provides_notification_to_competent_authority]), []).
test(bound_recipient_competent_authority) :-
    nis2_incident_report_content_profile_for(competent_authority_domestic, Profile),
    report_recipient(Profile, competent_authority, [cite(eu_dir_2022_2555_art_23_1), cite(eu_dir_2022_2555_art_23_4)]).
test(bound_recipient_csirt) :-
    nis2_incident_report_content_profile_for(no_duty, Profile),
    report_recipient(Profile, csirt, [cite(eu_dir_2022_2555_art_23_1), cite(eu_dir_2022_2555_art_23_4)]).
test(bound_requirement_cell) :-
    report_content_requirement(final_report, cross_border_impact, required_where_applicable, [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_d), cite(eu_dir_2022_2555_art_23_4_d_iv)]).
test(bound_progress_report_items) :-
    report_content_items(progress_report, items([]), [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_e)]).
test(an_unbound_profile_is_not_an_attribute_list) :-
    nis2_incident_report_content_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_not_an_attribute_list) :-
    nis2_incident_report_content_input_problems([attribute(member_state_provides_notification_to_competent_authority, true)|_], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_element_is_not_an_attribute) :-
    nis2_incident_report_content_input_problems([_], Problems),
    Problems == [wrong_type(profile)].
test(a_foreign_element_gives_wrong_type_profile_alone) :-
    nis2_incident_report_content_input_problems([attribute(member_state_provides_notification_to_competent_authority, unsure), stray_element], Problems),
    Problems == [wrong_type(profile)].
test(an_empty_profile_has_no_problem) :-
    nis2_incident_report_content_input_problems([], Problems),
    Problems == [].
test(an_unbound_key_is_named_as_given) :-
    nis2_incident_report_content_input_problems([attribute(FreeKey, true)], Problems),
    Problems = [unknown_key(NamedKey)],
    NamedKey == FreeKey.
test(two_distinct_unbound_keys_are_two_keys) :-
    nis2_incident_report_content_input_problems([attribute(FirstKey, true), attribute(SecondKey, false)], Problems),
    Problems = [unknown_key(NamedFirst), unknown_key(NamedSecond)],
    NamedFirst == FirstKey,
    NamedSecond == SecondKey.
test(the_same_unbound_key_twice_is_one_key) :-
    nis2_incident_report_content_input_problems([attribute(SharedKey, true), attribute(SharedKey, false)], Problems),
    Problems = [unknown_key(NamedKey)],
    NamedKey == SharedKey.
test(seven_and_seven_point_zero_are_two_keys) :-
    nis2_incident_report_content_input_problems([attribute(7, true), attribute(7.0, true), attribute(7, false)], Problems),
    Problems == [unknown_key(7), unknown_key(7.0)].
test(an_unknown_key_value_is_not_checked) :-
    nis2_incident_report_content_input_problems([attribute(reporting_member_state, _)], Problems),
    Problems == [unknown_key(reporting_member_state)].
test(an_unbound_contract_value_is_wrong_type) :-
    nis2_incident_report_content_input_problems([attribute(member_state_provides_notification_to_competent_authority, _)], Problems),
    Problems == [wrong_type(member_state_provides_notification_to_competent_authority)].
test(a_number_value_is_wrong_type) :-
    nis2_incident_report_content_input_problems([attribute(significant_incident_cross_border_or_cross_sectoral, 1)], Problems),
    Problems == [wrong_type(significant_incident_cross_border_or_cross_sectoral)].
test(a_string_value_is_wrong_type) :-
    nis2_incident_report_content_input_problems([attribute(significant_incident_cross_border_or_cross_sectoral, "true")], Problems),
    Problems == [wrong_type(significant_incident_cross_border_or_cross_sectoral)].
test(unsure_is_in_type_for_the_judgement) :-
    nis2_incident_report_content_input_problems([attribute(significant_incident_cross_border_or_cross_sectoral, unsure)], Problems),
    Problems == [].
test(a_duplicate_key_is_never_also_wrong_type) :-
    nis2_incident_report_content_input_problems([attribute(member_state_provides_notification_to_competent_authority, maybe), attribute(member_state_provides_notification_to_competent_authority, maybe)], Problems),
    Problems == [duplicate_key(member_state_provides_notification_to_competent_authority)].
test(problems_in_contract_order_then_unknown_keys) :-
    nis2_incident_report_content_input_problems([attribute(reporting_member_state, deu), attribute(significant_incident_cross_border_or_cross_sectoral, maybe), attribute(member_state_provides_notification_to_competent_authority, true), attribute(member_state_provides_notification_to_competent_authority, true)], Problems),
    Problems == [duplicate_key(member_state_provides_notification_to_competent_authority), wrong_type(significant_incident_cross_border_or_cross_sectoral), unknown_key(reporting_member_state)].
test(every_present_key_is_checked_even_if_not_read) :-
    report_recipient([attribute(member_state_provides_notification_to_competent_authority, true), attribute(significant_incident_cross_border_or_cross_sectoral, maybe)], input_problems([wrong_type(significant_incident_cross_border_or_cross_sectoral)]), []).
test(an_unbound_step_is_at_fault) :-
    report_content_requirement(_, contact_person, Result, Citations),
    Result == input_problems([wrong_type(step)]),
    Citations == [].
test(a_number_step_is_at_fault) :-
    report_content_requirement(7, contact_person, input_problems([wrong_type(step)]), []).
test(an_unbound_content_item_is_at_fault) :-
    report_content_requirement(early_warning, _, Result, []),
    Result == input_problems([wrong_type(content_item)]).
test(a_compound_step_is_at_fault_for_items) :-
    report_content_items(early_warning(now), input_problems([wrong_type(step)]), []).
test(an_unbound_step_is_at_fault_for_items) :-
    findall(Result - Citations, report_content_items(_, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(step)]) - []].

cp_test_names([bound_both_duties, bound_forwarding_only, bound_single_point_of_contact_only, bound_no_duty, bound_referral, bound_missing_judgement, bound_missing_member_state_choice, bound_recipient_competent_authority, bound_recipient_csirt, bound_requirement_cell, bound_progress_report_items, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, an_unbound_element_is_not_an_attribute, a_foreign_element_gives_wrong_type_profile_alone, an_empty_profile_has_no_problem, an_unbound_key_is_named_as_given, two_distinct_unbound_keys_are_two_keys, the_same_unbound_key_twice_is_one_key, seven_and_seven_point_zero_are_two_keys, an_unknown_key_value_is_not_checked, an_unbound_contract_value_is_wrong_type, a_number_value_is_wrong_type, a_string_value_is_wrong_type, unsure_is_in_type_for_the_judgement, a_duplicate_key_is_never_also_wrong_type, problems_in_contract_order_then_unknown_keys, every_present_key_is_checked_even_if_not_read, an_unbound_step_is_at_fault, a_number_step_is_at_fault, an_unbound_content_item_is_at_fault, a_compound_step_is_at_fault_for_items, an_unbound_step_is_at_fault_for_items]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
