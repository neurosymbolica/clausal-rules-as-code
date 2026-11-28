% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_queries, [nis2_mutual_assistance_and_supervision_cooperation_profile_keys/1, nis2_mutual_assistance_and_supervision_cooperation_what_if/4, nis2_mutual_assistance_and_supervision_cooperation_eligibility/3, required/1, refusal_permitted/1, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, provenance/2, input_problems/1, duplicate_key/1, no_cooperation_duty/0, no_cross_border_situation/0, no_assistance_duty/0, assistance_required/0, joint_supervisory_action_permitted/0, joint_supervisory_action_not_permitted/0, cooperate_with_data_protection_supervisory_authorities/0, cooperate_with_and_assist_competent_authorities_concerned/0, inform_and_consult_competent_authorities_concerned_via_single_point_of_contact/0, other_competent_authorities_concerned/0, commission/0, enisa/0, unsure/0, authority_addressing_incident_resulting_in_personal_data_breach/0, entity_provides_services_in_more_than_one_member_state/0, entity_network_and_information_systems_located_in_other_member_state/0, authority_applying_supervisory_or_enforcement_measures/0, assistance_request_substantiated/0, requested_authority_lacks_competence/0, requested_assistance_not_proportionate_to_supervisory_tasks/0, request_contrary_to_essential_security_interests/0, member_state_concerned_requested_commission_and_enisa_consultation/0, joint_supervisory_action_commonly_agreed/0, joint_supervisory_action_appropriate/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(clausal_hof, [include/3, exclude/3]).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_kernel, [nis2_mutual_assistance_and_supervision_cooperation_input_problems/2]).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_nis2_mutual_assistance_and_supervision_cooperation, [mutual_assistance_request_outcome/3, nis2_mutual_assistance_and_supervision_cooperation_status/2, nis2_mutual_assistance_and_supervision_cooperation_checklist/2]).

nis2_mutual_assistance_and_supervision_cooperation_profile_keys([authority_addressing_incident_resulting_in_personal_data_breach, entity_provides_services_in_more_than_one_member_state, entity_network_and_information_systems_located_in_other_member_state, authority_applying_supervisory_or_enforcement_measures, assistance_request_substantiated, requested_authority_lacks_competence, requested_assistance_not_proportionate_to_supervisory_tasks, request_contrary_to_essential_security_interests, member_state_concerned_requested_commission_and_enisa_consultation, joint_supervisory_action_commonly_agreed, joint_supervisory_action_appropriate]).

nis2_mutual_assistance_and_supervision_cooperation_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    profile_with_value(Profile, OverriddenKey, NewValue, Hypothesis),
    nis2_mutual_assistance_and_supervision_cooperation_status(Hypothesis, NewStatus).

profile_with_value(Profile, OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)|OtherAttributes]) :-
    clausal_is_list(Profile),
    exclude(attribute_for_key(OverriddenKey), Profile, OtherAttributes).

attribute_for_key(OverriddenKey, attribute(ElementKey, _)) :-
    ElementKey == OverriddenKey.

nis2_mutual_assistance_and_supervision_cooperation_eligibility(Profile, eligible, Checklist) :-
    mutual_assistance_request_outcome(Profile, assistance_required, _),
    eligibility_checklist(Profile, Checklist).
nis2_mutual_assistance_and_supervision_cooperation_eligibility(Profile, ineligible, Checklist) :-
    mutual_assistance_request_outcome(Profile, Outcome, _),
    request_need_not_be_met(Outcome),
    eligibility_checklist(Profile, Checklist).
nis2_mutual_assistance_and_supervision_cooperation_eligibility(Profile, indeterminate, Checklist) :-
    mutual_assistance_request_outcome(Profile, Outcome, _),
    request_still_open(Outcome),
    eligibility_checklist(Profile, Checklist).

request_need_not_be_met(no_cross_border_situation).
request_need_not_be_met(no_assistance_duty).
request_need_not_be_met(refusal_permitted(_)).

request_still_open(indeterminate(_)).
request_still_open(needs_legal_review(_, _)).

eligibility_checklist(Profile, Checklist) :-
    nis2_mutual_assistance_and_supervision_cooperation_checklist(Profile, AllItems),
    include(request_requirement_item, AllItems, Checklist).

request_requirement_item(item(RequirementId, _, _)) :-
    request_requirement(RequirementId).

request_requirement(cross_border_condition).
request_requirement(substantiated_request).
request_requirement(refusal_ground).

required(Duties) :-
    clausal_is_list(Duties).

refusal_permitted(Consultees) :-
    clausal_is_list(Consultees).

indeterminate(MissingKeys) :-
    clausal_is_list(MissingKeys).

needs_legal_review(Reason, Context) :-
    compound(Reason),
    clausal_is_list(Context).

open_textured(KeyName, Citation) :-
    atom(KeyName),
    functor(Citation, cite, 1).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

provenance(Clause, Citations) :-
    nonvar(Clause),
    clausal_is_list(Citations).

input_problems(Problems) :-
    clausal_is_list(Problems).

duplicate_key(KeyName) :-
    atom(KeyName).

no_cooperation_duty.

no_cross_border_situation.

no_assistance_duty.

assistance_required.

joint_supervisory_action_permitted.

joint_supervisory_action_not_permitted.

cooperate_with_data_protection_supervisory_authorities.

cooperate_with_and_assist_competent_authorities_concerned.

inform_and_consult_competent_authorities_concerned_via_single_point_of_contact.

other_competent_authorities_concerned.

commission.

enisa.

unsure.

authority_addressing_incident_resulting_in_personal_data_breach.

entity_provides_services_in_more_than_one_member_state.

entity_network_and_information_systems_located_in_other_member_state.

authority_applying_supervisory_or_enforcement_measures.

assistance_request_substantiated.

requested_authority_lacks_competence.

requested_assistance_not_proportionate_to_supervisory_tasks.

request_contrary_to_essential_security_interests.

member_state_concerned_requested_commission_and_enisa_consultation.

joint_supervisory_action_commonly_agreed.

joint_supervisory_action_appropriate.

test(what_if_breach_turns_on_a_duty) :-
    nis2_mutual_assistance_and_supervision_cooperation_what_if([attribute(authority_addressing_incident_resulting_in_personal_data_breach, false), attribute(entity_provides_services_in_more_than_one_member_state, false), attribute(entity_network_and_information_systems_located_in_other_member_state, false)], authority_addressing_incident_resulting_in_personal_data_breach, true, required).
test(what_if_keeps_no_duty_when_unchanged) :-
    nis2_mutual_assistance_and_supervision_cooperation_what_if([attribute(authority_addressing_incident_resulting_in_personal_data_breach, false), attribute(entity_provides_services_in_more_than_one_member_state, false), attribute(entity_network_and_information_systems_located_in_other_member_state, false)], authority_addressing_incident_resulting_in_personal_data_breach, false, no_cooperation_duty).
test(every_ground_false_is_eligible) :-
    findall(Verdict, nis2_mutual_assistance_and_supervision_cooperation_eligibility([attribute(entity_provides_services_in_more_than_one_member_state, true), attribute(assistance_request_substantiated, true), attribute(requested_authority_lacks_competence, false), attribute(requested_assistance_not_proportionate_to_supervisory_tasks, false), attribute(request_contrary_to_essential_security_interests, false)], Verdict, _), Verdicts),
    Verdicts == [eligible].
test(a_true_ground_is_ineligible) :-
    nis2_mutual_assistance_and_supervision_cooperation_eligibility([attribute(entity_provides_services_in_more_than_one_member_state, true), attribute(assistance_request_substantiated, true), attribute(requested_authority_lacks_competence, true), attribute(member_state_concerned_requested_commission_and_enisa_consultation, false)], ineligible, [_|_]).
test(eligibility_checklist_has_three_cited_items) :-
    nis2_mutual_assistance_and_supervision_cooperation_eligibility([attribute(entity_provides_services_in_more_than_one_member_state, true)], indeterminate, Checklist),
    length(Checklist, 3),
    member(item(cross_border_condition, met, cite(eu_dir_2022_2555_art_37_1)), Checklist).

test(a_true_ground_is_not_eligible, fail) :-
    nis2_mutual_assistance_and_supervision_cooperation_eligibility([attribute(entity_provides_services_in_more_than_one_member_state, true), attribute(assistance_request_substantiated, true), attribute(requested_authority_lacks_competence, true), attribute(member_state_concerned_requested_commission_and_enisa_consultation, false)], eligible, _).
