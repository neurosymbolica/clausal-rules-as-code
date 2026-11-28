% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_nis2_mutual_assistance_and_supervision_cooperation, [supervision_cooperation_duties/3, mutual_assistance_request_outcome/3, joint_supervisory_action_status/3, nis2_mutual_assistance_and_supervision_cooperation_status/2, nis2_mutual_assistance_and_supervision_cooperation_status_values/1]).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_kernel, [nis2_mutual_assistance_and_supervision_cooperation_input_problems/2]).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_fixtures, [nis2_mutual_assistance_and_supervision_cooperation_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(cross_border_with_measures, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_status(Profile, required).
test(bound_all_three_duties) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(cross_border_with_measures, Profile),
    supervision_cooperation_duties(Profile, required([cooperate_with_data_protection_supervisory_authorities, cooperate_with_and_assist_competent_authorities_concerned, inform_and_consult_competent_authorities_concerned_via_single_point_of_contact]), [cite(eu_dir_2022_2555_art_31_3), cite(eu_dir_2022_2555_art_37_1), cite(eu_dir_2022_2555_art_37_1_a)]).
test(bound_data_protection_duty_only) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(domestic_breach_only, Profile),
    supervision_cooperation_duties(Profile, required([cooperate_with_data_protection_supervisory_authorities]), [cite(eu_dir_2022_2555_art_31_3)]).
test(bound_no_cooperation_duty) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(domestic_without_breach, Profile),
    supervision_cooperation_duties(Profile, no_cooperation_duty, [cite(eu_dir_2022_2555_art_31_3), cite(eu_dir_2022_2555_art_37_1)]).
test(bound_second_limb_missing) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(second_limb_absent, Profile),
    supervision_cooperation_duties(Profile, indeterminate([entity_network_and_information_systems_located_in_other_member_state]), []).
test(bound_measures_missing) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(measures_absent, Profile),
    supervision_cooperation_duties(Profile, indeterminate([authority_applying_supervisory_or_enforcement_measures]), []).
test(bound_assistance_required) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(request_must_be_met, Profile),
    mutual_assistance_request_outcome(Profile, assistance_required, [cite(eu_dir_2022_2555_art_37_1), cite(eu_dir_2022_2555_art_37_1_c)]).
test(bound_refusal_permitted_without_commission) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(refusal_security_without_commission, Profile),
    mutual_assistance_request_outcome(Profile, refusal_permitted([other_competent_authorities_concerned]), [cite(eu_dir_2022_2555_art_37_1), cite(eu_dir_2022_2555_art_37_1_c)]).
test(bound_first_absent_ground) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(ground_absent, Profile),
    mutual_assistance_request_outcome(Profile, indeterminate([requested_assistance_not_proportionate_to_supervisory_tasks]), []).
test(bound_unsure_substantiation_referred) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(unsure_substantiation_referred, Profile),
    mutual_assistance_request_outcome(Profile, needs_legal_review(open_textured(assistance_request_substantiated, cite(eu_dir_2022_2555_art_37_1_c)), [inputs_relied_on([entity_provides_services_in_more_than_one_member_state - true, assistance_request_substantiated - unsure, requested_authority_lacks_competence - false, requested_assistance_not_proportionate_to_supervisory_tasks - false, request_contrary_to_essential_security_interests - false])]), []).
test(bound_joint_action_permitted) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(joint_action_agreed_and_appropriate, Profile),
    joint_supervisory_action_status(Profile, joint_supervisory_action_permitted, [cite(eu_dir_2022_2555_art_37_2)]).
test(bound_joint_action_not_appropriate) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(joint_action_not_appropriate, Profile),
    joint_supervisory_action_status(Profile, joint_supervisory_action_not_permitted, [cite(eu_dir_2022_2555_art_37_2)]).
test(an_unbound_profile_is_not_an_attribute_list) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems(_Profile, [wrong_type(profile)]).
test(a_partial_list_is_not_an_attribute_list) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems([attribute(joint_supervisory_action_commonly_agreed, true)|_Rest], [wrong_type(profile)]).
test(an_unbound_element_is_not_an_attribute) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems([attribute(joint_supervisory_action_commonly_agreed, true), _Element], [wrong_type(profile)]).
test(a_pair_element_is_not_an_attribute) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems([attribute(colour, blue), colour - blue], [wrong_type(profile)]).
test(an_empty_profile_has_no_problem) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems([], []).
test(an_unbound_key_is_named_as_given) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems([attribute(Key, true)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(two_distinct_unbound_keys_are_two_keys) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems([attribute(FirstKey, true), attribute(SecondKey, true)], Problems),
    Problems = [unknown_key(FirstNamed), unknown_key(SecondNamed)],
    FirstNamed == FirstKey,
    SecondNamed == SecondKey.
test(the_same_unbound_key_twice_is_one_key) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems([attribute(Key, true), attribute(Key, false)], Problems),
    length(Problems, 1).
test(an_integer_and_a_float_key_are_two_keys) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems([attribute(7, true), attribute(7.0, true)], [unknown_key(7), unknown_key(7.0)]).
test(a_compound_key_is_unknown) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems([attribute(colour(blue), true)], [unknown_key(colour(blue))]).
test(an_unknown_key_with_an_unbound_value_is_unknown_only) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems([attribute(colour, _Value)], [unknown_key(colour)]).
test(an_unknown_key_repeated_is_named_once) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems([attribute(colour, blue), attribute(colour, red)], [unknown_key(colour)]).
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems([attribute(joint_supervisory_action_commonly_agreed, _Value)], [wrong_type(joint_supervisory_action_commonly_agreed)]).
test(a_number_value_is_wrong_type) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems([attribute(joint_supervisory_action_appropriate, 1.0)], [wrong_type(joint_supervisory_action_appropriate)]).
test(unsure_is_wrong_type_for_a_crisp_key) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(crisp_key_given_unsure, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_input_problems(Profile, [wrong_type(requested_authority_lacks_competence)]).
test(unsure_is_in_type_for_a_judgement_key) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems([attribute(assistance_request_substantiated, unsure)], []).
test(duplicate_then_wrong_type_then_unknown) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(duplicate_and_unknown_keys, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_input_problems(Profile, [duplicate_key(authority_addressing_incident_resulting_in_personal_data_breach), wrong_type(assistance_request_substantiated), unknown_key(colour)]).
test(a_duplicate_with_a_bad_value_is_never_also_wrong_type) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems([attribute(joint_supervisory_action_commonly_agreed, maybe), attribute(joint_supervisory_action_commonly_agreed, true)], [duplicate_key(joint_supervisory_action_commonly_agreed)]).
test(duties_query_refuses_an_unbound_profile) :-
    supervision_cooperation_duties(_Profile, input_problems([wrong_type(profile)]), []).
test(request_query_refuses_an_unknown_key) :-
    mutual_assistance_request_outcome([attribute(entity_provides_services_in_more_than_one_member_state, false), attribute(entity_network_and_information_systems_located_in_other_member_state, false), attribute(colour, blue)], input_problems([unknown_key(colour)]), []).
test(a_key_the_query_does_not_read_is_still_checked) :-
    supervision_cooperation_duties([attribute(authority_addressing_incident_resulting_in_personal_data_breach, true), attribute(joint_supervisory_action_appropriate, maybe)], input_problems([wrong_type(joint_supervisory_action_appropriate)]), []).
test(joint_query_refuses_a_non_list) :-
    joint_supervisory_action_status(profile, input_problems([wrong_type(profile)]), []).

test(every_other_bound_status_is_rejected, fail) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(cross_border_with_measures, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, required),
    nis2_mutual_assistance_and_supervision_cooperation_status(Profile, Other).

cp_test_names([status_holds_with_the_verdict_bound, bound_all_three_duties, bound_data_protection_duty_only, bound_no_cooperation_duty, bound_second_limb_missing, bound_measures_missing, bound_assistance_required, bound_refusal_permitted_without_commission, bound_first_absent_ground, bound_unsure_substantiation_referred, bound_joint_action_permitted, bound_joint_action_not_appropriate, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, an_unbound_element_is_not_an_attribute, a_pair_element_is_not_an_attribute, an_empty_profile_has_no_problem, an_unbound_key_is_named_as_given, two_distinct_unbound_keys_are_two_keys, the_same_unbound_key_twice_is_one_key, an_integer_and_a_float_key_are_two_keys, a_compound_key_is_unknown, an_unknown_key_with_an_unbound_value_is_unknown_only, an_unknown_key_repeated_is_named_once, an_unbound_value_of_a_contract_key_is_wrong_type, a_number_value_is_wrong_type, unsure_is_wrong_type_for_a_crisp_key, unsure_is_in_type_for_a_judgement_key, duplicate_then_wrong_type_then_unknown, a_duplicate_with_a_bad_value_is_never_also_wrong_type, duties_query_refuses_an_unbound_profile, request_query_refuses_an_unknown_key, a_key_the_query_does_not_read_is_still_checked, joint_query_refuses_a_non_list]).
cp_test_fail_names([every_other_bound_status_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
