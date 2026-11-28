% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_nis2_mutual_assistance_and_supervision_cooperation, [supervision_cooperation_duties/3, mutual_assistance_request_outcome/3, joint_supervisory_action_status/3, decide_nis2_mutual_assistance_and_supervision_cooperation/2, nis2_mutual_assistance_and_supervision_cooperation_status/2, nis2_mutual_assistance_and_supervision_cooperation_checklist/2]).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_kernel, [nis2_mutual_assistance_and_supervision_cooperation_input_problems/2]).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_fixtures, [nis2_mutual_assistance_and_supervision_cooperation_profile_for/2]).

duties_answers(Subject, Answers) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(Subject, Profile),
    findall(Result - Citations, supervision_cooperation_duties(Profile, Result, Citations), Answers).

request_answers(Subject, Answers) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(Subject, Profile),
    findall(Result - Citations, mutual_assistance_request_outcome(Profile, Result, Citations), Answers).

joint_answers(Subject, Answers) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(Subject, Profile),
    findall(Result - Citations, joint_supervisory_action_status(Profile, Result, Citations), Answers).

cited_item(item(_, _, cite(_))).

test(duties_read_out_for_both_limbs) :-
    duties_answers(cross_border_both_limbs, Answers),
    Answers == [required([cooperate_with_and_assist_competent_authorities_concerned]) - [cite(eu_dir_2022_2555_art_37_1)]].
test(duties_read_out_for_the_systems_limb) :-
    duties_answers(systems_limb_only, Answers),
    Answers == [required([cooperate_with_and_assist_competent_authorities_concerned]) - [cite(eu_dir_2022_2555_art_37_1)]].
test(duties_read_out_without_measures) :-
    duties_answers(cross_border_without_measures, Answers),
    Answers == [required([cooperate_with_data_protection_supervisory_authorities, cooperate_with_and_assist_competent_authorities_concerned]) - [cite(eu_dir_2022_2555_art_31_3), cite(eu_dir_2022_2555_art_37_1)]].
test(duties_read_out_breach_key_named_first) :-
    duties_answers(breach_key_absent, Answers),
    Answers == [indeterminate([authority_addressing_incident_resulting_in_personal_data_breach]) - []].
test(duties_read_out_both_cross_border_keys_absent) :-
    findall(Result - Citations, supervision_cooperation_duties([attribute(authority_addressing_incident_resulting_in_personal_data_breach, true)], Result, Citations), Answers),
    Answers == [indeterminate([entity_provides_services_in_more_than_one_member_state]) - []].
test(duties_read_out_first_limb_absent_second_false) :-
    findall(Result, supervision_cooperation_duties([attribute(authority_addressing_incident_resulting_in_personal_data_breach, false), attribute(entity_network_and_information_systems_located_in_other_member_state, false)], Result, _), Results),
    Results == [indeterminate([entity_provides_services_in_more_than_one_member_state])].
test(duties_read_out_measures_not_asked_when_not_cross_border) :-
    findall(Result, supervision_cooperation_duties([attribute(authority_addressing_incident_resulting_in_personal_data_breach, true), attribute(entity_provides_services_in_more_than_one_member_state, false), attribute(entity_network_and_information_systems_located_in_other_member_state, false)], Result, _), Results),
    Results == [required([cooperate_with_data_protection_supervisory_authorities])].
test(request_read_out_no_cross_border_situation) :-
    request_answers(domestic_without_breach, Answers),
    Answers == [no_cross_border_situation - [cite(eu_dir_2022_2555_art_37_1)]].
test(request_read_out_not_substantiated) :-
    request_answers(request_not_substantiated, Answers),
    Answers == [no_assistance_duty - [cite(eu_dir_2022_2555_art_37_1_c)]].
test(request_read_out_substantiation_absent) :-
    request_answers(substantiation_absent, Answers),
    Answers == [indeterminate([assistance_request_substantiated]) - []].
test(request_read_out_refusal_with_commission_and_enisa) :-
    request_answers(refusal_lacks_competence_with_commission, Answers),
    Answers == [refusal_permitted([other_competent_authorities_concerned, commission, enisa]) - [cite(eu_dir_2022_2555_art_37_1), cite(eu_dir_2022_2555_art_37_1_c)]].
test(request_read_out_unsure_proportionality) :-
    request_answers(unsure_proportionality_referred, Answers),
    Answers == [needs_legal_review(open_textured(requested_assistance_not_proportionate_to_supervisory_tasks, cite(eu_dir_2022_2555_art_37_1)), [inputs_relied_on([entity_provides_services_in_more_than_one_member_state - true, assistance_request_substantiated - true, requested_authority_lacks_competence - false, requested_assistance_not_proportionate_to_supervisory_tasks - unsure, request_contrary_to_essential_security_interests - false, member_state_concerned_requested_commission_and_enisa_consultation - false])]) - []].
test(request_read_out_consultation_named_before_referral) :-
    request_answers(consultation_absent_with_unsure_ground, Answers),
    Answers == [indeterminate([member_state_concerned_requested_commission_and_enisa_consultation]) - []].
test(request_read_out_unsure_security_ground) :-
    findall(Result, mutual_assistance_request_outcome([attribute(entity_network_and_information_systems_located_in_other_member_state, true), attribute(assistance_request_substantiated, true), attribute(requested_authority_lacks_competence, false), attribute(requested_assistance_not_proportionate_to_supervisory_tasks, false), attribute(request_contrary_to_essential_security_interests, unsure), attribute(member_state_concerned_requested_commission_and_enisa_consultation, true)], Result, _), Results),
    Results == [needs_legal_review(open_textured(request_contrary_to_essential_security_interests, cite(eu_dir_2022_2555_art_37_1)), [inputs_relied_on([entity_network_and_information_systems_located_in_other_member_state - true, assistance_request_substantiated - true, requested_authority_lacks_competence - false, requested_assistance_not_proportionate_to_supervisory_tasks - false, request_contrary_to_essential_security_interests - unsure, member_state_concerned_requested_commission_and_enisa_consultation - true])])].
test(request_read_out_true_ground_beats_absent_ground) :-
    findall(Result, mutual_assistance_request_outcome([attribute(entity_provides_services_in_more_than_one_member_state, true), attribute(assistance_request_substantiated, true), attribute(request_contrary_to_essential_security_interests, true), attribute(member_state_concerned_requested_commission_and_enisa_consultation, false)], Result, _), Results),
    Results == [refusal_permitted([other_competent_authorities_concerned])].
test(joint_read_out_not_agreed) :-
    joint_answers(joint_action_not_agreed, Answers),
    Answers == [joint_supervisory_action_not_permitted - [cite(eu_dir_2022_2555_art_37_2)]].
test(joint_read_out_agreement_absent) :-
    joint_answers(joint_agreement_absent, Answers),
    Answers == [indeterminate([joint_supervisory_action_commonly_agreed]) - []].
test(joint_read_out_unsure_appropriateness) :-
    joint_answers(joint_action_appropriateness_unsure, Answers),
    Answers == [needs_legal_review(open_textured(joint_supervisory_action_appropriate, cite(eu_dir_2022_2555_art_37_2)), [inputs_relied_on([joint_supervisory_action_commonly_agreed - true, joint_supervisory_action_appropriate - unsure])]) - []].
test(joint_read_out_empty_profile) :-
    findall(Result - Citations, joint_supervisory_action_status([], Result, Citations), Answers),
    Answers == [indeterminate([joint_supervisory_action_commonly_agreed]) - []].
test(input_problems_read_out) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(not_an_attribute_list, Profile),
    findall(Problems, nis2_mutual_assistance_and_supervision_cooperation_input_problems(Profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(the_baseline_profile_yields_exactly_one_status) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(cross_border_with_measures, Profile),
    findall(Status, nis2_mutual_assistance_and_supervision_cooperation_status(Profile, Status), Statuses),
    Statuses == [required].
test(the_verdict_carries_a_citation) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(cross_border_with_measures, Profile),
    decide_nis2_mutual_assistance_and_supervision_cooperation(Profile, nis2_mutual_assistance_and_supervision_cooperation_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(the_checklist_cites_every_item) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(request_must_be_met, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_checklist(Profile, Items),
    length(Items, 7),
    maplist(cited_item, Items),
    member(item(refusal_ground, unmet(no_refusal_ground), cite(eu_dir_2022_2555_art_37_1)), Items).

cp_test_names([duties_read_out_for_both_limbs, duties_read_out_for_the_systems_limb, duties_read_out_without_measures, duties_read_out_breach_key_named_first, duties_read_out_both_cross_border_keys_absent, duties_read_out_first_limb_absent_second_false, duties_read_out_measures_not_asked_when_not_cross_border, request_read_out_no_cross_border_situation, request_read_out_not_substantiated, request_read_out_substantiation_absent, request_read_out_refusal_with_commission_and_enisa, request_read_out_unsure_proportionality, request_read_out_consultation_named_before_referral, request_read_out_unsure_security_ground, request_read_out_true_ground_beats_absent_ground, joint_read_out_not_agreed, joint_read_out_agreement_absent, joint_read_out_unsure_appropriateness, joint_read_out_empty_profile, input_problems_read_out, the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, the_checklist_cites_every_item]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
