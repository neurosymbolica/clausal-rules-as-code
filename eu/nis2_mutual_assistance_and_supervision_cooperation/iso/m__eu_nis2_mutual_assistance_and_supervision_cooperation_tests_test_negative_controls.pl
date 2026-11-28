% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_nis2_mutual_assistance_and_supervision_cooperation, [supervision_cooperation_duties/3, mutual_assistance_request_outcome/3, joint_supervisory_action_status/3, nis2_mutual_assistance_and_supervision_cooperation_status_values/1]).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_fixtures, [nis2_mutual_assistance_and_supervision_cooperation_profile_for/2]).

test(the_status_table_holds_both_final_duty_answers) :-
    nis2_mutual_assistance_and_supervision_cooperation_status_values(StatusValues),
    member(required, StatusValues),
    member(no_cooperation_duty, StatusValues).
test(measures_applied_gives_the_inform_duty) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(cross_border_with_measures, Profile),
    supervision_cooperation_duties(Profile, required(Duties), _),
    member(inform_and_consult_competent_authorities_concerned_via_single_point_of_contact, Duties).
test(near_miss_no_measures_gives_two_duties) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(cross_border_without_measures, Profile),
    supervision_cooperation_duties(Profile, required([cooperate_with_data_protection_supervisory_authorities, cooperate_with_and_assist_competent_authorities_concerned]), _).
test(breach_gives_the_data_protection_duty) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(domestic_breach_only, Profile),
    supervision_cooperation_duties(Profile, required([cooperate_with_data_protection_supervisory_authorities]), [cite(eu_dir_2022_2555_art_31_3)]).
test(near_miss_no_breach_gives_no_cooperation_duty) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(domestic_without_breach, Profile),
    supervision_cooperation_duties(Profile, no_cooperation_duty, _).
test(systems_limb_gives_the_cooperation_duty) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(systems_limb_only, Profile),
    supervision_cooperation_duties(Profile, required([cooperate_with_and_assist_competent_authorities_concerned]), [cite(eu_dir_2022_2555_art_37_1)]).
test(near_miss_systems_false_gives_no_cooperation_duty) :-
    supervision_cooperation_duties([attribute(authority_addressing_incident_resulting_in_personal_data_breach, false), attribute(entity_provides_services_in_more_than_one_member_state, false), attribute(entity_network_and_information_systems_located_in_other_member_state, false), attribute(authority_applying_supervisory_or_enforcement_measures, false)], no_cooperation_duty, _).
test(breach_absent_is_indeterminate) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(breach_key_absent, Profile),
    supervision_cooperation_duties(Profile, indeterminate([authority_addressing_incident_resulting_in_personal_data_breach]), []).
test(near_miss_breach_given_is_required) :-
    supervision_cooperation_duties([attribute(authority_addressing_incident_resulting_in_personal_data_breach, false), attribute(entity_provides_services_in_more_than_one_member_state, true), attribute(authority_applying_supervisory_or_enforcement_measures, true)], required([cooperate_with_and_assist_competent_authorities_concerned, inform_and_consult_competent_authorities_concerned_via_single_point_of_contact]), _).
test(domestic_has_no_cross_border_situation) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(domestic_without_breach, Profile),
    mutual_assistance_request_outcome(Profile, no_cross_border_situation, [cite(eu_dir_2022_2555_art_37_1)]).
test(near_miss_one_limb_true_asks_for_substantiation) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(systems_limb_only, Profile),
    mutual_assistance_request_outcome(Profile, indeterminate([assistance_request_substantiated]), []).
test(unsubstantiated_request_gives_no_assistance_duty) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(request_not_substantiated, Profile),
    mutual_assistance_request_outcome(Profile, no_assistance_duty, [cite(eu_dir_2022_2555_art_37_1_c)]).
test(near_miss_substantiated_permits_refusal) :-
    mutual_assistance_request_outcome([attribute(entity_provides_services_in_more_than_one_member_state, true), attribute(assistance_request_substantiated, true), attribute(requested_authority_lacks_competence, true), attribute(member_state_concerned_requested_commission_and_enisa_consultation, false)], refusal_permitted([other_competent_authorities_concerned]), _).
test(no_ground_requires_assistance) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(request_must_be_met, Profile),
    mutual_assistance_request_outcome(Profile, assistance_required, _).
test(near_miss_security_ground_permits_refusal) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(refusal_security_without_commission, Profile),
    mutual_assistance_request_outcome(Profile, refusal_permitted([other_competent_authorities_concerned]), _).
test(member_state_request_adds_commission_and_enisa) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(refusal_lacks_competence_with_commission, Profile),
    mutual_assistance_request_outcome(Profile, refusal_permitted([other_competent_authorities_concerned, commission, enisa]), _).
test(near_miss_no_member_state_request_consults_authorities_only) :-
    mutual_assistance_request_outcome([attribute(entity_provides_services_in_more_than_one_member_state, true), attribute(assistance_request_substantiated, true), attribute(requested_authority_lacks_competence, true), attribute(requested_assistance_not_proportionate_to_supervisory_tasks, false), attribute(request_contrary_to_essential_security_interests, false), attribute(member_state_concerned_requested_commission_and_enisa_consultation, false)], refusal_permitted([other_competent_authorities_concerned]), _).
test(unsure_proportionality_is_referred) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(unsure_proportionality_referred, Profile),
    mutual_assistance_request_outcome(Profile, needs_legal_review(open_textured(requested_assistance_not_proportionate_to_supervisory_tasks, cite(eu_dir_2022_2555_art_37_1)), _), []).
test(near_miss_proportionality_false_requires_assistance) :-
    mutual_assistance_request_outcome([attribute(entity_provides_services_in_more_than_one_member_state, true), attribute(assistance_request_substantiated, true), attribute(requested_authority_lacks_competence, false), attribute(requested_assistance_not_proportionate_to_supervisory_tasks, false), attribute(request_contrary_to_essential_security_interests, false), attribute(member_state_concerned_requested_commission_and_enisa_consultation, false)], assistance_required, _).
test(consultation_absent_is_named_before_referral) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(consultation_absent_with_unsure_ground, Profile),
    mutual_assistance_request_outcome(Profile, indeterminate([member_state_concerned_requested_commission_and_enisa_consultation]), []).
test(near_miss_consultation_given_is_referred) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(unsure_proportionality_referred, Profile),
    mutual_assistance_request_outcome(Profile, needs_legal_review(_, _), []).
test(agreed_and_appropriate_joint_action_is_permitted) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(joint_action_agreed_and_appropriate, Profile),
    joint_supervisory_action_status(Profile, joint_supervisory_action_permitted, [cite(eu_dir_2022_2555_art_37_2)]).
test(near_miss_not_agreed_is_not_permitted) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(joint_action_not_agreed, Profile),
    joint_supervisory_action_status(Profile, joint_supervisory_action_not_permitted, _).
test(unsure_appropriateness_is_referred) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(joint_action_appropriateness_unsure, Profile),
    joint_supervisory_action_status(Profile, needs_legal_review(open_textured(joint_supervisory_action_appropriate, cite(eu_dir_2022_2555_art_37_2)), _), []).
test(an_unknown_key_is_refused) :-
    joint_supervisory_action_status([attribute(joint_supervisory_action_commonly_agreed, true), attribute(colour, blue)], input_problems([unknown_key(colour)]), []).
test(near_miss_known_key_is_judged) :-
    joint_supervisory_action_status([attribute(joint_supervisory_action_commonly_agreed, true), attribute(joint_supervisory_action_appropriate, true)], joint_supervisory_action_permitted, _).

test(near_miss_no_measures_has_no_inform_duty, fail) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(cross_border_without_measures, Profile),
    supervision_cooperation_duties(Profile, required(Duties), _),
    member(inform_and_consult_competent_authorities_concerned_via_single_point_of_contact, Duties).
test(near_miss_no_breach_is_not_required, fail) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(domestic_without_breach, Profile),
    supervision_cooperation_duties(Profile, required(_), _).
test(near_miss_systems_false_is_not_required, fail) :-
    supervision_cooperation_duties([attribute(authority_addressing_incident_resulting_in_personal_data_breach, false), attribute(entity_provides_services_in_more_than_one_member_state, false), attribute(entity_network_and_information_systems_located_in_other_member_state, false), attribute(authority_applying_supervisory_or_enforcement_measures, false)], required(_), _).
test(near_miss_breach_given_is_not_indeterminate, fail) :-
    supervision_cooperation_duties([attribute(authority_addressing_incident_resulting_in_personal_data_breach, false), attribute(entity_provides_services_in_more_than_one_member_state, true), attribute(authority_applying_supervisory_or_enforcement_measures, true)], indeterminate(_), _).
test(near_miss_one_limb_true_is_cross_border, fail) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(systems_limb_only, Profile),
    mutual_assistance_request_outcome(Profile, no_cross_border_situation, _).
test(near_miss_substantiated_is_not_no_assistance_duty, fail) :-
    mutual_assistance_request_outcome([attribute(entity_provides_services_in_more_than_one_member_state, true), attribute(assistance_request_substantiated, true), attribute(requested_authority_lacks_competence, true), attribute(member_state_concerned_requested_commission_and_enisa_consultation, false)], no_assistance_duty, _).
test(near_miss_security_ground_is_not_assistance_required, fail) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(refusal_security_without_commission, Profile),
    mutual_assistance_request_outcome(Profile, assistance_required, _).
test(near_miss_no_member_state_request_does_not_consult_the_commission, fail) :-
    mutual_assistance_request_outcome([attribute(entity_provides_services_in_more_than_one_member_state, true), attribute(assistance_request_substantiated, true), attribute(requested_authority_lacks_competence, true), attribute(requested_assistance_not_proportionate_to_supervisory_tasks, false), attribute(request_contrary_to_essential_security_interests, false), attribute(member_state_concerned_requested_commission_and_enisa_consultation, false)], refusal_permitted([other_competent_authorities_concerned, commission, enisa]), _).
test(near_miss_proportionality_false_is_not_referred, fail) :-
    mutual_assistance_request_outcome([attribute(entity_provides_services_in_more_than_one_member_state, true), attribute(assistance_request_substantiated, true), attribute(requested_authority_lacks_competence, false), attribute(requested_assistance_not_proportionate_to_supervisory_tasks, false), attribute(request_contrary_to_essential_security_interests, false), attribute(member_state_concerned_requested_commission_and_enisa_consultation, false)], needs_legal_review(_, _), _).
test(near_miss_consultation_given_is_not_indeterminate, fail) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(unsure_proportionality_referred, Profile),
    mutual_assistance_request_outcome(Profile, indeterminate(_), _).
test(near_miss_not_agreed_gets_no_permission, fail) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(joint_action_not_agreed, Profile),
    joint_supervisory_action_status(Profile, joint_supervisory_action_permitted, _).
test(near_miss_not_appropriate_gets_no_permission, fail) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(joint_action_not_appropriate, Profile),
    joint_supervisory_action_status(Profile, joint_supervisory_action_permitted, _).
test(near_miss_appropriate_true_is_not_referred, fail) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(joint_action_agreed_and_appropriate, Profile),
    joint_supervisory_action_status(Profile, needs_legal_review(_, _), _).
test(near_miss_known_key_is_not_refused, fail) :-
    joint_supervisory_action_status([attribute(joint_supervisory_action_commonly_agreed, true), attribute(joint_supervisory_action_appropriate, true)], input_problems(_), _).

cp_test_names([the_status_table_holds_both_final_duty_answers, measures_applied_gives_the_inform_duty, near_miss_no_measures_gives_two_duties, breach_gives_the_data_protection_duty, near_miss_no_breach_gives_no_cooperation_duty, systems_limb_gives_the_cooperation_duty, near_miss_systems_false_gives_no_cooperation_duty, breach_absent_is_indeterminate, near_miss_breach_given_is_required, domestic_has_no_cross_border_situation, near_miss_one_limb_true_asks_for_substantiation, unsubstantiated_request_gives_no_assistance_duty, near_miss_substantiated_permits_refusal, no_ground_requires_assistance, near_miss_security_ground_permits_refusal, member_state_request_adds_commission_and_enisa, near_miss_no_member_state_request_consults_authorities_only, unsure_proportionality_is_referred, near_miss_proportionality_false_requires_assistance, consultation_absent_is_named_before_referral, near_miss_consultation_given_is_referred, agreed_and_appropriate_joint_action_is_permitted, near_miss_not_agreed_is_not_permitted, unsure_appropriateness_is_referred, an_unknown_key_is_refused, near_miss_known_key_is_judged]).
cp_test_fail_names([near_miss_no_measures_has_no_inform_duty, near_miss_no_breach_is_not_required, near_miss_systems_false_is_not_required, near_miss_breach_given_is_not_indeterminate, near_miss_one_limb_true_is_cross_border, near_miss_substantiated_is_not_no_assistance_duty, near_miss_security_ground_is_not_assistance_required, near_miss_no_member_state_request_does_not_consult_the_commission, near_miss_proportionality_false_is_not_referred, near_miss_consultation_given_is_not_indeterminate, near_miss_not_agreed_gets_no_permission, near_miss_not_appropriate_gets_no_permission, near_miss_appropriate_true_is_not_referred, near_miss_known_key_is_not_refused]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
