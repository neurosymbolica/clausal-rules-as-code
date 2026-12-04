% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_competence_and_lead_authority_queries, [gdpr_competence_and_lead_authority_profile_keys/1, gdpr_competence_and_lead_authority_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_kernel, [gdpr_competence_and_lead_authority_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_gdpr_competence_and_lead_authority, [gdpr_competence_and_lead_authority_status/2]).

gdpr_competence_and_lead_authority_profile_keys([gdpr_applies, processing_by_body_acting_on_article_6_1_c_or_e, member_state_concerned, cross_border_processing, main_or_single_establishment_member_state, seized_authority_member_state, subject_matter_relates_only_to_establishment_in_seized_member_state, substantially_affects_data_subjects_only_in_seized_member_state, lead_authority_decision, interlocutor_member_state]).

gdpr_competence_and_lead_authority_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    gdpr_competence_and_lead_authority_status(Hypothesis, NewStatus).

override_attribute(Profile, OverriddenKey, NewValue, Hypothesis) :-
    attributes_without_key(Profile, OverriddenKey, Kept),
    append(Kept, [attribute(OverriddenKey, NewValue)], Hypothesis).

attributes_without_key(Elements, _, []) :-
    Elements == [].
attributes_without_key(Elements, OverriddenKey, Kept) :-
    nonvar(Elements),
    Elements = [Element|LaterElements],
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey == OverriddenKey,
    attributes_without_key(LaterElements, OverriddenKey, Kept).
attributes_without_key(Elements, OverriddenKey, [Element|Kept]) :-
    nonvar(Elements),
    Elements = [Element|LaterElements],
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey \== OverriddenKey,
    attributes_without_key(LaterElements, OverriddenKey, Kept).

test(the_profile_keys_are_the_ten_contract_keys) :-
    gdpr_competence_and_lead_authority_profile_keys(ProfileKeys),
    length(ProfileKeys, 10).
test(what_if_the_regulation_does_not_apply) :-
    gdpr_competence_and_lead_authority_what_if([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland)], gdpr_applies, does_not_apply, gdpr_does_not_apply).
test(what_if_adds_a_missing_key) :-
    gdpr_competence_and_lead_authority_what_if([attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland)], gdpr_applies, applies, lead_authority_of_the_main_or_single_establishment).
test(what_if_the_processing_is_not_cross_border) :-
    gdpr_competence_and_lead_authority_what_if([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland)], cross_border_processing, not_met, no_lead_processing_not_cross_border).
test(what_if_yields_one_solution) :-
    findall(Status, gdpr_competence_and_lead_authority_what_if([attribute(gdpr_applies, applies), attribute(gdpr_applies, applies)], gdpr_applies, does_not_apply, Status), Statuses),
    Statuses == [gdpr_does_not_apply].

test(what_if_the_regulation_does_not_apply_names_no_lead, fail) :-
    gdpr_competence_and_lead_authority_what_if([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland)], gdpr_applies, does_not_apply, lead_authority_of_the_main_or_single_establishment).
