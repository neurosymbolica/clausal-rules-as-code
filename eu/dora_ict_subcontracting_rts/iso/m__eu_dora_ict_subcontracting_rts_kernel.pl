% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_subcontracting_rts_kernel, [dora_ict_subcontracting_rts_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

dora_ict_subcontracting_rts_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [supports_critical_or_important_function, financial_entity_is_responsible_parent_undertaking, subcontracting_of_critical_or_important_function_services_permitted, provider_subcontracts_critical_or_important_function_services, contract_changes_needed_to_comply_with_subcontracting_standards, financial_entity_considers_material_changes_exceed_risk_tolerance, financial_entity_takes_into_account_size_risk_profile_and_complexity, parent_ensures_subcontracting_conditions_implemented_consistently_across_group, permission_to_subcontract_decided_before_entering_into_arrangement, assessed_provider_due_diligence_selects_and_assesses_subcontractors, assessed_provider_identifies_and_informs_on_all_subcontractors, assessed_provider_subcontracts_enable_entity_compliance, assessed_subcontractor_grants_same_access_and_inspection_rights, assessed_provider_able_to_monitor_ict_risks_of_subcontractors, assessed_entity_able_to_monitor_ict_risks_of_subcontracted_service, assessed_impact_of_possible_subcontractor_failure, assessed_risks_of_location_of_potential_subcontractors, assessed_ict_concentration_risks_at_entity_level, assessed_obstacles_to_audit_inspection_and_access_rights, risk_assessment_of_points_f_to_j_periodically_carried_out, contract_identifies_services_eligible_for_subcontracting_and_conditions, contract_specifies_provider_responsible_for_subcontracted_services, contract_specifies_provider_monitors_all_subcontracted_services, contract_specifies_provider_monitoring_and_reporting_obligations, contract_specifies_provider_assesses_subcontractor_location_risks, contract_specifies_location_of_data_processed_or_stored_by_subcontractor, contract_specifies_provider_sets_subcontractor_monitoring_and_reporting_obligations, contract_specifies_provider_ensures_continuity_throughout_chain, contract_specifies_subcontracts_contain_contingency_plans_and_service_levels, contract_specifies_subcontracts_specify_ict_security_standards, contract_specifies_subcontractor_grants_access_inspection_and_audit_rights, contract_specifies_provider_notifies_material_subcontracting_changes, contract_specifies_financial_entity_right_to_terminate, contract_changes_implemented_in_timely_manner, planned_implementation_timeline_documented, contract_provides_information_on_intended_material_changes_well_in_time, contract_contains_reasonable_notice_period_to_approve_or_object, provider_informed_that_changes_exceed_risk_tolerance, changes_objected_to_and_modifications_requested, recorded_changes_are_material_changes_to_subcontracting_arrangements, provider_implemented_recorded_changes, financial_entity_objected_to_recorded_changes, financial_entity_requested_modifications_to_subcontracting_arrangements, recorded_changes_implemented_before_end_of_notice_period, financial_entity_approved_recorded_changes, provider_subcontracts_critical_or_important_function_service_not_explicitly_permitted],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(supports_critical_or_important_function, judgement).
key_type(financial_entity_is_responsible_parent_undertaking, fact).
key_type(subcontracting_of_critical_or_important_function_services_permitted, fact).
key_type(provider_subcontracts_critical_or_important_function_services, fact).
key_type(contract_changes_needed_to_comply_with_subcontracting_standards, fact).
key_type(financial_entity_considers_material_changes_exceed_risk_tolerance, fact).
key_type(financial_entity_takes_into_account_size_risk_profile_and_complexity, judgement).
key_type(parent_ensures_subcontracting_conditions_implemented_consistently_across_group, judgement).
key_type(permission_to_subcontract_decided_before_entering_into_arrangement, judgement).
key_type(assessed_provider_due_diligence_selects_and_assesses_subcontractors, judgement).
key_type(assessed_provider_identifies_and_informs_on_all_subcontractors, judgement).
key_type(assessed_provider_subcontracts_enable_entity_compliance, judgement).
key_type(assessed_subcontractor_grants_same_access_and_inspection_rights, judgement).
key_type(assessed_provider_able_to_monitor_ict_risks_of_subcontractors, judgement).
key_type(assessed_entity_able_to_monitor_ict_risks_of_subcontracted_service, judgement).
key_type(assessed_impact_of_possible_subcontractor_failure, judgement).
key_type(assessed_risks_of_location_of_potential_subcontractors, judgement).
key_type(assessed_ict_concentration_risks_at_entity_level, judgement).
key_type(assessed_obstacles_to_audit_inspection_and_access_rights, judgement).
key_type(risk_assessment_of_points_f_to_j_periodically_carried_out, judgement).
key_type(contract_identifies_services_eligible_for_subcontracting_and_conditions, judgement).
key_type(contract_specifies_provider_responsible_for_subcontracted_services, judgement).
key_type(contract_specifies_provider_monitors_all_subcontracted_services, judgement).
key_type(contract_specifies_provider_monitoring_and_reporting_obligations, judgement).
key_type(contract_specifies_provider_assesses_subcontractor_location_risks, judgement).
key_type(contract_specifies_location_of_data_processed_or_stored_by_subcontractor, judgement).
key_type(contract_specifies_provider_sets_subcontractor_monitoring_and_reporting_obligations, judgement).
key_type(contract_specifies_provider_ensures_continuity_throughout_chain, judgement).
key_type(contract_specifies_subcontracts_contain_contingency_plans_and_service_levels, judgement).
key_type(contract_specifies_subcontracts_specify_ict_security_standards, judgement).
key_type(contract_specifies_subcontractor_grants_access_inspection_and_audit_rights, judgement).
key_type(contract_specifies_provider_notifies_material_subcontracting_changes, judgement).
key_type(contract_specifies_financial_entity_right_to_terminate, judgement).
key_type(contract_changes_implemented_in_timely_manner, judgement).
key_type(planned_implementation_timeline_documented, judgement).
key_type(contract_provides_information_on_intended_material_changes_well_in_time, judgement).
key_type(contract_contains_reasonable_notice_period_to_approve_or_object, judgement).
key_type(provider_informed_that_changes_exceed_risk_tolerance, judgement).
key_type(changes_objected_to_and_modifications_requested, judgement).
key_type(recorded_changes_are_material_changes_to_subcontracting_arrangements, judgement).
key_type(provider_implemented_recorded_changes, fact).
key_type(financial_entity_objected_to_recorded_changes, fact).
key_type(financial_entity_requested_modifications_to_subcontracting_arrangements, fact).
key_type(recorded_changes_implemented_before_end_of_notice_period, fact).
key_type(financial_entity_approved_recorded_changes, fact).
key_type(provider_subcontracts_critical_or_important_function_service_not_explicitly_permitted, fact).

attribute_list_t(Term, false) :-
    var(Term).
attribute_list_t(Term, true) :-
    Term == [].
attribute_list_t(Term, T) :-
    nonvar(Term),
    Term = [Element|Elements],
    attribute_t(Element, ElementIsAttribute),
    attribute_list_t(Elements, ElementsAreAttributes),
    truth_and(ElementIsAttribute, ElementsAreAttributes, T).
attribute_list_t(Term, false) :-
    nonvar(Term),
    Term \== [],
    Term \= [_|_].

attribute_t(Element, false) :-
    var(Element).
attribute_t(Element, true) :-
    nonvar(Element),
    Element = attribute(_, _).
attribute_t(Element, false) :-
    nonvar(Element),
    Element \= attribute(_, _).

unknown_keys([], _, []).
unknown_keys([attribute(Key, _)|Elements], Known, Problems) :-
    known_t(Key, Known, IsKnown),
    name_unknown_key(IsKnown, Key, Known, Elements, Problems).

known_t(_, [], false).
known_t(Key, [Known|_], true) :-
    Known == Key.
known_t(Key, [Known|Knowns], T) :-
    Known \== Key,
    known_t(Key, Knowns, T).

name_unknown_key(true, _, Known, Elements, Problems) :-
    unknown_keys(Elements, Known, Problems).
name_unknown_key(false, Key, Known, Elements, [unknown_key(Key)|Problems]) :-
    unknown_keys(Elements, [Key|Known], Problems).

key_problems([], _, Problems, Problems).
key_problems([Key|Keys], Profile, LaterProblems, Problems) :-
    key_type(Key, Type),
    key_occurrences(Profile, Key, Occurrences),
    key_problems(Keys, Profile, LaterProblems, KeyProblems),
    name_key_problem(Occurrences, Key, Type, Profile, KeyProblems, Problems).

key_occurrences([], _, none).
key_occurrences([attribute(ElementKey, _)|Elements], Key, Occurrences) :-
    ElementKey == Key,
    key_occurrences(Elements, Key, RestOccurrences),
    one_more_occurrence(RestOccurrences, Occurrences).
key_occurrences([attribute(ElementKey, _)|Elements], Key, Occurrences) :-
    ElementKey \== Key,
    key_occurrences(Elements, Key, Occurrences).

one_more_occurrence(none, one).
one_more_occurrence(one, many).
one_more_occurrence(many, many).

name_key_problem(none, _, _, _, Problems, Problems).
name_key_problem(many, Key, _, _, Problems, [duplicate_key(Key)|Problems]).
name_key_problem(one, Key, Type, Profile, KeyProblems, Problems) :-
    values_in_type_t(Profile, Key, Type, InType),
    name_wrong_type(InType, Key, KeyProblems, Problems).

name_wrong_type(true, _, Problems, Problems).
name_wrong_type(false, Key, Problems, [wrong_type(Key)|Problems]).

values_in_type_t([], _, _, true).
values_in_type_t([attribute(ElementKey, Value)|Elements], Key, Type, T) :-
    ElementKey == Key,
    value_in_type_t(Type, Value, ValueInType),
    values_in_type_t(Elements, Key, Type, RestInType),
    truth_and(ValueInType, RestInType, T).
values_in_type_t([attribute(ElementKey, _)|Elements], Key, Type, T) :-
    ElementKey \== Key,
    values_in_type_t(Elements, Key, Type, T).

value_in_type_t(Type, Value, T) :-
    term_variables(Value, Variables),
    ground_value_in_type_t(Variables, Type, Value, T).

ground_value_in_type_t([_|_], _, _, false).
ground_value_in_type_t([], Type, Value, T) :-
    in_type_t(Type, Value, T).

in_type_t(judgement, Value, T) :-
    in_type_t(one_of([boolean, enum([unsure])]), Value, T).
in_type_t(fact, Value, T) :-
    in_type_t(boolean, Value, T).
in_type_t(boolean, Value, T) :-
    memberd_t(Value, [true, false], T).
in_type_t(enum(Values), Value, T) :-
    memberd_t(Value, Values, T).
in_type_t(one_of(Types), Value, T) :-
    in_some_type_t(Types, Value, T).

truth_and(true, T, T).
truth_and(false, _, false).

in_some_type_t([], _, false).
in_some_type_t([Type|Types], Value, T) :-
    in_type_t(Type, Value, InType),
    in_some_type_t(Types, Value, InAnother),
    truth_or(InType, InAnother, T).

truth_or(true, _, true).
truth_or(false, T, T).
