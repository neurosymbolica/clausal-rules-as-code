% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_act_interoperability_smart_contracts_fixtures, [data_act_interoperability_smart_contracts_subject/1, data_act_interoperability_smart_contracts_profile_for/2, data_act_interoperability_smart_contracts_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_act_interoperability_smart_contracts_data_act_interoperability_smart_contracts, [decide_data_act_interoperability_smart_contracts/2]).

data_act_interoperability_smart_contracts_subject(participant_meets_all_points).
data_act_interoperability_smart_contracts_subject(participant_misses_interoperability_means).
data_act_interoperability_smart_contracts_subject(participant_interoperability_presumed).
data_act_interoperability_smart_contracts_subject(participant_without_automation_tools).
data_act_interoperability_smart_contracts_subject(participant_structures_not_public).
data_act_interoperability_smart_contracts_subject(participant_not_offering_data).
data_act_interoperability_smart_contracts_subject(participant_data_space_unsure).
data_act_interoperability_smart_contracts_subject(smart_contract_meets_all_points).
data_act_interoperability_smart_contracts_subject(smart_contract_not_safely_terminable).
data_act_interoperability_smart_contracts_subject(smart_contract_safe_termination_presumed).
data_act_interoperability_smart_contracts_subject(program_not_smart_contract).
data_act_interoperability_smart_contracts_subject(smart_contract_not_used_for_data).
data_act_interoperability_smart_contracts_subject(smart_contract_robustness_unsure).
data_act_interoperability_smart_contracts_subject(smart_contract_archiving_unknown).
data_act_interoperability_smart_contracts_subject(conformity_no_declaration).
data_act_interoperability_smart_contracts_subject(conformity_no_assessment).
data_act_interoperability_smart_contracts_subject(conformity_declared_despite_unmet).
data_act_interoperability_smart_contracts_subject(conformity_assessed_unmet_undeclared).
data_act_interoperability_smart_contracts_subject(conformity_no_responsible_person).

participant_baseline([attribute(participant_in_data_space, true), attribute(participant_offers_data_or_data_services_to_other_participants, true), attribute(dataset_sufficiently_described, true), attribute(dataset_description_presumed_in_conformity, false), attribute(data_structures_description_publicly_available, true), attribute(data_structures_description_consistent, true), attribute(data_structures_description_presumed_in_conformity, false), attribute(access_means_sufficiently_described, true), attribute(access_means_description_presumed_in_conformity, false), attribute(participant_uses_automated_agreement_execution_tools, true), attribute(automated_execution_interoperability_means_provided, true), attribute(automated_execution_interoperability_presumed_in_conformity, false)]).

smart_contract_baseline([attribute(program_is_smart_contract, true), attribute(smart_contract_used_to_execute_agreement_to_make_data_available, true), attribute(responsible_person_identified, true), attribute(conformity_assessment_performed, true), attribute(access_control_mechanisms_designed, true), attribute(very_high_degree_of_robustness, true), attribute(robustness_and_access_control_presumed_in_conformity, false), attribute(termination_mechanism_exists, true), attribute(internal_reset_stop_or_interrupt_functions_included, true), attribute(termination_and_interruption_safe, true), attribute(safe_termination_presumed_in_conformity, false), attribute(archiving_of_transactional_data_logic_and_code_possible, true), attribute(data_archiving_presumed_in_conformity, false), attribute(access_control_rigorous_at_governance_and_contract_layers, true), attribute(rigorous_access_control_presumed_in_conformity, false), attribute(consistent_with_data_sharing_agreement_terms, true), attribute(consistency_presumed_in_conformity, false), attribute(eu_declaration_of_conformity_issued, true)]).

data_act_interoperability_smart_contracts_profile_for(participant_meets_all_points, Profile) :-
    participant_baseline(Profile).
data_act_interoperability_smart_contracts_profile_for(participant_misses_interoperability_means, Profile) :-
    participant_baseline(BaselineProfile),
    with_values(BaselineProfile, [automated_execution_interoperability_means_provided - false], Profile).
data_act_interoperability_smart_contracts_profile_for(participant_interoperability_presumed, Profile) :-
    participant_baseline(BaselineProfile),
    with_values(BaselineProfile, [automated_execution_interoperability_means_provided - false, automated_execution_interoperability_presumed_in_conformity - true], Profile).
data_act_interoperability_smart_contracts_profile_for(participant_without_automation_tools, Profile) :-
    participant_baseline(BaselineProfile),
    with_values(BaselineProfile, [participant_uses_automated_agreement_execution_tools - false, automated_execution_interoperability_means_provided - false], Profile).
data_act_interoperability_smart_contracts_profile_for(participant_structures_not_public, Profile) :-
    participant_baseline(BaselineProfile),
    with_values(BaselineProfile, [data_structures_description_publicly_available - false], Profile).
data_act_interoperability_smart_contracts_profile_for(participant_not_offering_data, Profile) :-
    participant_baseline(BaselineProfile),
    with_values(BaselineProfile, [participant_offers_data_or_data_services_to_other_participants - false], Profile).
data_act_interoperability_smart_contracts_profile_for(participant_data_space_unsure, Profile) :-
    participant_baseline(BaselineProfile),
    with_values(BaselineProfile, [participant_in_data_space - unsure], Profile).
data_act_interoperability_smart_contracts_profile_for(smart_contract_meets_all_points, Profile) :-
    smart_contract_baseline(Profile).
data_act_interoperability_smart_contracts_profile_for(smart_contract_not_safely_terminable, Profile) :-
    smart_contract_baseline(BaselineProfile),
    with_values(BaselineProfile, [termination_and_interruption_safe - false], Profile).
data_act_interoperability_smart_contracts_profile_for(smart_contract_safe_termination_presumed, Profile) :-
    smart_contract_baseline(BaselineProfile),
    with_values(BaselineProfile, [termination_and_interruption_safe - false, safe_termination_presumed_in_conformity - true], Profile).
data_act_interoperability_smart_contracts_profile_for(program_not_smart_contract, Profile) :-
    smart_contract_baseline(BaselineProfile),
    with_values(BaselineProfile, [program_is_smart_contract - false], Profile).
data_act_interoperability_smart_contracts_profile_for(smart_contract_not_used_for_data, Profile) :-
    smart_contract_baseline(BaselineProfile),
    with_values(BaselineProfile, [smart_contract_used_to_execute_agreement_to_make_data_available - false], Profile).
data_act_interoperability_smart_contracts_profile_for(smart_contract_robustness_unsure, Profile) :-
    smart_contract_baseline(BaselineProfile),
    with_values(BaselineProfile, [very_high_degree_of_robustness - unsure], Profile).
data_act_interoperability_smart_contracts_profile_for(smart_contract_archiving_unknown, Profile) :-
    smart_contract_baseline(BaselineProfile),
    without_keys(BaselineProfile, [archiving_of_transactional_data_logic_and_code_possible, data_archiving_presumed_in_conformity], Profile).
data_act_interoperability_smart_contracts_profile_for(conformity_no_declaration, Profile) :-
    smart_contract_baseline(BaselineProfile),
    with_values(BaselineProfile, [eu_declaration_of_conformity_issued - false], Profile).
data_act_interoperability_smart_contracts_profile_for(conformity_no_assessment, Profile) :-
    smart_contract_baseline(BaselineProfile),
    with_values(BaselineProfile, [conformity_assessment_performed - false], Profile).
data_act_interoperability_smart_contracts_profile_for(conformity_declared_despite_unmet, Profile) :-
    smart_contract_baseline(BaselineProfile),
    with_values(BaselineProfile, [archiving_of_transactional_data_logic_and_code_possible - false], Profile).
data_act_interoperability_smart_contracts_profile_for(conformity_assessed_unmet_undeclared, Profile) :-
    smart_contract_baseline(BaselineProfile),
    with_values(BaselineProfile, [archiving_of_transactional_data_logic_and_code_possible - false, eu_declaration_of_conformity_issued - false], Profile).
data_act_interoperability_smart_contracts_profile_for(conformity_no_responsible_person, Profile) :-
    smart_contract_baseline(BaselineProfile),
    with_values(BaselineProfile, [responsible_person_identified - false], Profile).

with_values(Profile, [], Profile).
with_values(Profile, [OverriddenKey - NewValue|Overrides], Result) :-
    replace_value(Profile, OverriddenKey, NewValue, Replaced),
    with_values(Replaced, Overrides, Result).

replace_value([], _, _, []).
replace_value([attribute(OverriddenKey, _)|Elements], OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)|Replaced]) :-
    replace_value(Elements, OverriddenKey, NewValue, Replaced).
replace_value([attribute(OtherKey, OtherValue)|Elements], OverriddenKey, NewValue, [attribute(OtherKey, OtherValue)|Replaced]) :-
    dif(OtherKey, OverriddenKey),
    replace_value(Elements, OverriddenKey, NewValue, Replaced).

without_keys(Profile, [], Profile).
without_keys(Profile, [DroppedKey|DroppedKeys], Result) :-
    drop_key(Profile, DroppedKey, Remaining),
    without_keys(Remaining, DroppedKeys, Result).

drop_key([], _, []).
drop_key([attribute(DroppedKey, _)|Elements], DroppedKey, Remaining) :-
    drop_key(Elements, DroppedKey, Remaining).
drop_key([attribute(OtherKey, OtherValue)|Elements], DroppedKey, [attribute(OtherKey, OtherValue)|Remaining]) :-
    dif(OtherKey, DroppedKey),
    drop_key(Elements, DroppedKey, Remaining).

data_act_interoperability_smart_contracts_assess(Subject, Result) :-
    data_act_interoperability_smart_contracts_profile_for(Subject, Profile),
    decide_data_act_interoperability_smart_contracts(Profile, Result).
