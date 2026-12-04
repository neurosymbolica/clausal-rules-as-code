% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_queries, [gdpr_common_definitions_roles_and_establishments_profile_keys/1, gdpr_common_definitions_roles_and_establishments_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_kernel, [gdpr_common_definitions_roles_and_establishments_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_gdpr_common_definitions_roles_and_establishments, [party_is_controller/2, party_is_processor/2, genetic_data/2, biometric_data/2, data_concerning_health/2, main_establishment/2, enterprise/2, group_of_undertakings/2, supervisory_authority_concerned/2, cross_border_processing/2, relevant_and_reasoned_objection/2]).

gdpr_common_definitions_roles_and_establishments_profile_keys([data_are_personal_data, party_determines_purposes_and_means, purposes_and_means_determined_by_law, party_provided_for_as_controller_by_law, party_processes_on_behalf_of_controller, data_relate_to_genetic_characteristics_giving_unique_information, data_result_from_technical_processing_allowing_unique_identification, data_relate_to_health_and_reveal_health_status, party_role, established_in_more_than_one_member_state, central_administration_in_union, decisions_taken_in_other_union_establishment, other_establishment_can_have_decisions_implemented, processor_subject_to_specific_obligations, entity_is_person_partnership_or_association, entity_engaged_in_economic_activity, controlling_undertaking_and_controlled_undertakings, party_established_in_authority_member_state, data_subjects_in_authority_member_state_substantially_affected, complaint_lodged_with_authority, processing_in_context_of_establishments_in_more_than_one_member_state, processing_in_context_of_single_union_establishment, substantially_affects_data_subjects_in_more_than_one_member_state, objection_to_draft_decision, objection_concerns_infringement_or_envisaged_action, objection_demonstrates_significance_of_risks]).

gdpr_common_definitions_roles_and_establishments_what_if(definition(Relation, Profile), OverriddenKey, NewValue, Answer) :-
    proper_list_t(Profile, IsList),
    hypothesis_profile(IsList, Profile, OverriddenKey, NewValue, Hypothesis),
    definition_relation_answer(Relation, Hypothesis, Answer).

hypothesis_profile(true, Profile, OverriddenKey, NewValue, Hypothesis) :-
    set_attribute(Profile, OverriddenKey, NewValue, Hypothesis).
hypothesis_profile(false, Profile, _, _, Profile).

proper_list_t(Candidate, false) :-
    var(Candidate).
proper_list_t(Candidate, true) :-
    Candidate == [].
proper_list_t(Candidate, Truth) :-
    nonvar(Candidate),
    Candidate = [_|Remainder],
    proper_list_t(Remainder, Truth).
proper_list_t(Candidate, false) :-
    nonvar(Candidate),
    Candidate \== [],
    Candidate \= [_|_].

set_attribute([], OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)]).
set_attribute([Element|Elements], OverriddenKey, NewValue, [Element|NewElements]) :-
    var(Element),
    set_attribute(Elements, OverriddenKey, NewValue, NewElements).
set_attribute([Element|Elements], OverriddenKey, NewValue, NewElements) :-
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey == OverriddenKey,
    set_attribute(Elements, OverriddenKey, NewValue, NewElements).
set_attribute([Element|Elements], OverriddenKey, NewValue, [Element|NewElements]) :-
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey \== OverriddenKey,
    set_attribute(Elements, OverriddenKey, NewValue, NewElements).
set_attribute([Element|Elements], OverriddenKey, NewValue, [Element|NewElements]) :-
    nonvar(Element),
    Element \= attribute(_, _),
    set_attribute(Elements, OverriddenKey, NewValue, NewElements).

definition_relation_answer(party_is_controller, Profile, Answer) :-
    party_is_controller(Profile, Answer).
definition_relation_answer(party_is_processor, Profile, Answer) :-
    party_is_processor(Profile, Answer).
definition_relation_answer(genetic_data, Profile, Answer) :-
    genetic_data(Profile, Answer).
definition_relation_answer(biometric_data, Profile, Answer) :-
    biometric_data(Profile, Answer).
definition_relation_answer(data_concerning_health, Profile, Answer) :-
    data_concerning_health(Profile, Answer).
definition_relation_answer(main_establishment, Profile, Answer) :-
    main_establishment(Profile, Answer).
definition_relation_answer(enterprise, Profile, Answer) :-
    enterprise(Profile, Answer).
definition_relation_answer(group_of_undertakings, Profile, Answer) :-
    group_of_undertakings(Profile, Answer).
definition_relation_answer(supervisory_authority_concerned, Profile, Answer) :-
    supervisory_authority_concerned(Profile, Answer).
definition_relation_answer(cross_border_processing, Profile, Answer) :-
    cross_border_processing(Profile, Answer).
definition_relation_answer(relevant_and_reasoned_objection, Profile, Answer) :-
    relevant_and_reasoned_objection(Profile, Answer).

test(what_if_turns_a_processor_judgement_to_met) :-
    gdpr_common_definitions_roles_and_establishments_what_if(definition(party_is_processor, [attribute(party_processes_on_behalf_of_controller, false)]), party_processes_on_behalf_of_controller, true, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_8)])).
test(what_if_on_an_unbound_profile_reports_the_problem) :-
    gdpr_common_definitions_roles_and_establishments_what_if(definition(enterprise, _), entity_engaged_in_economic_activity, true, definition_answer(input_problems([wrong_type(profile)]), none, [])).
test(what_if_gives_exactly_one_answer) :-
    findall(Answer, gdpr_common_definitions_roles_and_establishments_what_if(definition(group_of_undertakings, []), controlling_undertaking_and_controlled_undertakings, true, Answer), Answers),
    Answers == [definition_answer(met, none, [cite(eu_reg_2016_679_art_4_19)])].
