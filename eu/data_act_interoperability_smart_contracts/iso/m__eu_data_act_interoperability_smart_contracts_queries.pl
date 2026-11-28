% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_act_interoperability_smart_contracts_queries, [data_act_interoperability_smart_contracts_profile_keys/1, data_act_interoperability_smart_contracts_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_act_interoperability_smart_contracts_kernel, [data_act_interoperability_smart_contracts_input_problems/2]).
:- use_module(m__eu_data_act_interoperability_smart_contracts_data_act_interoperability_smart_contracts, [data_act_interoperability_smart_contracts_status/2]).

data_act_interoperability_smart_contracts_profile_keys([participant_in_data_space, participant_offers_data_or_data_services_to_other_participants, dataset_sufficiently_described, dataset_description_presumed_in_conformity, data_structures_description_publicly_available, data_structures_description_consistent, data_structures_description_presumed_in_conformity, access_means_sufficiently_described, access_means_description_presumed_in_conformity, participant_uses_automated_agreement_execution_tools, automated_execution_interoperability_means_provided, automated_execution_interoperability_presumed_in_conformity, program_is_smart_contract, smart_contract_used_to_execute_agreement_to_make_data_available, responsible_person_identified, conformity_assessment_performed, access_control_mechanisms_designed, very_high_degree_of_robustness, robustness_and_access_control_presumed_in_conformity, termination_mechanism_exists, internal_reset_stop_or_interrupt_functions_included, termination_and_interruption_safe, safe_termination_presumed_in_conformity, archiving_of_transactional_data_logic_and_code_possible, data_archiving_presumed_in_conformity, access_control_rigorous_at_governance_and_contract_layers, rigorous_access_control_presumed_in_conformity, consistent_with_data_sharing_agreement_terms, consistency_presumed_in_conformity, eu_declaration_of_conformity_issued]).

data_act_interoperability_smart_contracts_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    data_act_interoperability_smart_contracts_input_problems(Profile, Problems),
    what_if_for(Problems, Profile, OverriddenKey, NewValue, NewStatus).

what_if_for([_|_], Profile, _, _, NewStatus) :-
    data_act_interoperability_smart_contracts_status(Profile, NewStatus).
what_if_for([], Profile, OverriddenKey, NewValue, NewStatus) :-
    attributes_without(Profile, OverriddenKey, Remaining),
    data_act_interoperability_smart_contracts_status([attribute(OverriddenKey, NewValue)|Remaining], NewStatus).

attributes_without([], _, []).
attributes_without([attribute(ElementKey, _)|Elements], OverriddenKey, Remaining) :-
    ElementKey == OverriddenKey,
    attributes_without(Elements, OverriddenKey, Remaining).
attributes_without([attribute(ElementKey, ElementValue)|Elements], OverriddenKey, [attribute(ElementKey, ElementValue)|Remaining]) :-
    ElementKey \== OverriddenKey,
    attributes_without(Elements, OverriddenKey, Remaining).
