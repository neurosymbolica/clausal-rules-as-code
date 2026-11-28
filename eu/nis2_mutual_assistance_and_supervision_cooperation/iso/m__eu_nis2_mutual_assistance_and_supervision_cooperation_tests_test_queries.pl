% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_queries, [nis2_mutual_assistance_and_supervision_cooperation_profile_keys/1, nis2_mutual_assistance_and_supervision_cooperation_what_if/4, nis2_mutual_assistance_and_supervision_cooperation_eligibility/3, required/1, refusal_permitted/1, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, provenance/2, input_problems/1, duplicate_key/1, no_cooperation_duty/0, no_cross_border_situation/0, no_assistance_duty/0, assistance_required/0, joint_supervisory_action_permitted/0, joint_supervisory_action_not_permitted/0, cooperate_with_data_protection_supervisory_authorities/0, cooperate_with_and_assist_competent_authorities_concerned/0, inform_and_consult_competent_authorities_concerned_via_single_point_of_contact/0, other_competent_authorities_concerned/0, commission/0, enisa/0, unsure/0, authority_addressing_incident_resulting_in_personal_data_breach/0, joint_supervisory_action_appropriate/0]).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_kernel, [nis2_mutual_assistance_and_supervision_cooperation_input_problems/2]).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_fixtures, [nis2_mutual_assistance_and_supervision_cooperation_profile_for/2]).

cited_item(item(_, _, cite(_))).

request_subject(request_not_substantiated).
request_subject(request_must_be_met).
request_subject(refusal_lacks_competence_with_commission).
request_subject(refusal_security_without_commission).
request_subject(substantiation_absent).
request_subject(ground_absent).
request_subject(unsure_substantiation_referred).
request_subject(unsure_proportionality_referred).
request_subject(consultation_absent_with_unsure_ground).
request_subject(domestic_without_breach).

eligibility_count(Subject, Count) :-
    request_subject(Subject),
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(Subject, Profile),
    findall(Verdict - Checklist, nis2_mutual_assistance_and_supervision_cooperation_eligibility(Profile, Verdict, Checklist), Answers),
    length(Answers, Count).

test(profile_keys_are_the_contract_keys) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_keys(ProfileKeys),
    ProfileKeys == [authority_addressing_incident_resulting_in_personal_data_breach, entity_provides_services_in_more_than_one_member_state, entity_network_and_information_systems_located_in_other_member_state, authority_applying_supervisory_or_enforcement_measures, assistance_request_substantiated, requested_authority_lacks_competence, requested_assistance_not_proportionate_to_supervisory_tasks, request_contrary_to_essential_security_interests, member_state_concerned_requested_commission_and_enisa_consultation, joint_supervisory_action_commonly_agreed, joint_supervisory_action_appropriate].
test(what_if_supplying_the_missing_measures_key_settles_the_duties) :-
    nis2_mutual_assistance_and_supervision_cooperation_what_if([attribute(authority_addressing_incident_resulting_in_personal_data_breach, false), attribute(entity_provides_services_in_more_than_one_member_state, true)], authority_applying_supervisory_or_enforcement_measures, false, required).
test(what_if_baseline_is_indeterminate) :-
    nis2_mutual_assistance_and_supervision_cooperation_what_if([attribute(authority_addressing_incident_resulting_in_personal_data_breach, false)], authority_addressing_incident_resulting_in_personal_data_breach, false, indeterminate).
test(what_if_replaces_every_attribute_of_the_key) :-
    nis2_mutual_assistance_and_supervision_cooperation_what_if([attribute(authority_addressing_incident_resulting_in_personal_data_breach, true), attribute(authority_addressing_incident_resulting_in_personal_data_breach, false), attribute(entity_provides_services_in_more_than_one_member_state, false), attribute(entity_network_and_information_systems_located_in_other_member_state, false)], authority_addressing_incident_resulting_in_personal_data_breach, false, no_cooperation_duty).
test(what_if_keeps_other_input_problems) :-
    nis2_mutual_assistance_and_supervision_cooperation_what_if([attribute(colour, blue)], authority_addressing_incident_resulting_in_personal_data_breach, true, input_problems).
test(what_if_yields_exactly_one_status) :-
    findall(Status, nis2_mutual_assistance_and_supervision_cooperation_what_if([attribute(entity_provides_services_in_more_than_one_member_state, true)], authority_addressing_incident_resulting_in_personal_data_breach, true, Status), Statuses),
    Statuses == [indeterminate].
test(eligibility_yields_one_verdict_per_request_subject) :-
    findall(Count, eligibility_count(_, Count), Counts),
    sort(Counts, [1]).
test(request_must_be_met_is_eligible) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(request_must_be_met, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_eligibility(Profile, eligible, Checklist),
    length(Checklist, 3),
    maplist(cited_item, Checklist),
    member(item(refusal_ground, unmet(no_refusal_ground), cite(eu_dir_2022_2555_art_37_1)), Checklist).
test(domestic_request_is_ineligible) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(domestic_without_breach, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_eligibility(Profile, ineligible, Checklist),
    member(item(cross_border_condition, unmet(no_cross_border_situation), cite(eu_dir_2022_2555_art_37_1)), Checklist).
test(unsubstantiated_request_is_ineligible) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(request_not_substantiated, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_eligibility(Profile, ineligible, Checklist),
    member(item(substantiated_request, unmet(request_not_substantiated), cite(eu_dir_2022_2555_art_37_1_c)), Checklist).
test(unsure_substantiation_is_indeterminate) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(unsure_substantiation_referred, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_eligibility(Profile, indeterminate, Checklist),
    member(item(substantiated_request, unknown([assistance_request_substantiated]), cite(eu_dir_2022_2555_art_37_1_c)), Checklist).
test(the_input_check_is_re_exported) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems([attribute(colour, blue)], [unknown_key(colour)]).
test(the_input_check_accepts_a_well_formed_profile) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(request_must_be_met, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_input_problems(Profile, []).
test(constructors_recognise_their_terms) :-
    required([cooperate_with_data_protection_supervisory_authorities]),
    refusal_permitted([other_competent_authorities_concerned]),
    indeterminate([joint_supervisory_action_appropriate]),
    needs_legal_review(open_textured(joint_supervisory_action_appropriate, cite(eu_dir_2022_2555_art_37_2)), [inputs_relied_on([])]),
    open_textured(joint_supervisory_action_appropriate, cite(eu_dir_2022_2555_art_37_2)),
    inputs_relied_on([joint_supervisory_action_appropriate - unsure]),
    provenance(joint_outcome, [cite(eu_dir_2022_2555_art_37_2)]),
    input_problems([unknown_key(colour)]),
    duplicate_key(joint_supervisory_action_appropriate).
test(root_atoms_are_defined) :-
    no_cooperation_duty,
    no_cross_border_situation,
    no_assistance_duty,
    assistance_required,
    joint_supervisory_action_permitted,
    joint_supervisory_action_not_permitted,
    cooperate_with_data_protection_supervisory_authorities,
    cooperate_with_and_assist_competent_authorities_concerned,
    inform_and_consult_competent_authorities_concerned_via_single_point_of_contact,
    other_competent_authorities_concerned,
    commission,
    enisa,
    unsure,
    authority_addressing_incident_resulting_in_personal_data_breach,
    joint_supervisory_action_appropriate.

test(what_if_breach_true_is_not_no_cooperation_duty, fail) :-
    nis2_mutual_assistance_and_supervision_cooperation_what_if([attribute(authority_addressing_incident_resulting_in_personal_data_breach, false), attribute(entity_provides_services_in_more_than_one_member_state, false), attribute(entity_network_and_information_systems_located_in_other_member_state, false)], authority_addressing_incident_resulting_in_personal_data_breach, true, no_cooperation_duty).
test(unsure_substantiation_is_not_eligible, fail) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(unsure_substantiation_referred, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_eligibility(Profile, eligible, _).
test(a_profile_with_input_problems_gets_no_verdict, fail) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(crisp_key_given_unsure, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_eligibility(Profile, _, _).
test(open_textured_needs_a_cite_term, fail) :-
    open_textured(joint_supervisory_action_appropriate, eu_dir_2022_2555_art_37_2).

cp_test_names([profile_keys_are_the_contract_keys, what_if_supplying_the_missing_measures_key_settles_the_duties, what_if_baseline_is_indeterminate, what_if_replaces_every_attribute_of_the_key, what_if_keeps_other_input_problems, what_if_yields_exactly_one_status, eligibility_yields_one_verdict_per_request_subject, request_must_be_met_is_eligible, domestic_request_is_ineligible, unsubstantiated_request_is_ineligible, unsure_substantiation_is_indeterminate, the_input_check_is_re_exported, the_input_check_accepts_a_well_formed_profile, constructors_recognise_their_terms, root_atoms_are_defined]).
cp_test_fail_names([what_if_breach_true_is_not_no_cooperation_duty, unsure_substantiation_is_not_eligible, a_profile_with_input_problems_gets_no_verdict, open_textured_needs_a_cite_term]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
