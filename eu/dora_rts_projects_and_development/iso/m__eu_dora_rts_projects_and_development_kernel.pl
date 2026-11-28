% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_projects_and_development_kernel, [dora_rts_projects_and_development_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

dora_rts_projects_and_development_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [financial_entity_is_article_16_1_entity, dora_entity_type, has_ict_systems_developed_or_managed_outside_ict_function, ict_project_management_policy_developed_documented_and_implemented, project_policy_specifies_elements_for_effective_management_of_ict_projects, project_policy_contains_ict_project_objectives, project_policy_contains_ict_project_governance_with_roles_and_responsibilities, project_policy_contains_ict_project_planning_timeframe_and_steps, project_policy_contains_ict_project_risk_assessment, project_policy_contains_relevant_milestones, project_policy_contains_change_management_requirements, project_policy_contains_testing_of_all_requirements_and_approval_process, project_policy_ensures_information_and_expertise_from_impacted_business_areas, project_policy_provides_reporting_of_projects_to_management_body, project_reporting_individual_or_aggregated_by_importance_and_size, project_reporting_periodic_and_event_driven_where_necessary, ict_systems_acquisition_development_and_maintenance_policy_developed_documented_and_implemented, acquisition_policy_identifies_security_practices_and_methodologies, acquisition_policy_requires_identification_of_technical_specifications, acquisition_policy_requires_identification_and_approval_of_ict_security_requirements, acquisition_policy_specifies_measures_against_alteration_and_manipulation, ict_systems_testing_and_approval_procedure_developed_documented_and_implemented, testing_commensurate_to_criticality_and_designed_to_verify_adequacy, central_counterparty_involves_listed_parties_in_testing, central_securities_depository_involves_listed_parties_in_testing, procedure_contains_static_and_dynamic_source_code_reviews, procedure_contains_security_testing_of_internet_exposed_systems, source_code_vulnerabilities_and_anomalies_identified_and_analysed, action_plan_adopted_for_source_code_vulnerabilities_and_anomalies, implementation_of_action_plan_monitored, procedure_contains_security_testing_of_software_packages_by_integration_phase, non_production_environments_store_only_anonymised_pseudonymised_or_randomised_data, integrity_and_confidentiality_of_non_production_data_protected, procedure_contains_controls_protecting_source_code_integrity, proprietary_and_third_party_source_code_analysed_and_tested_before_deployment, paragraphs_1_to_8_applied_to_systems_outside_ict_function],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(financial_entity_is_article_16_1_entity, fact).
key_type(dora_entity_type, entity_type).
key_type(has_ict_systems_developed_or_managed_outside_ict_function, fact).
key_type(ict_project_management_policy_developed_documented_and_implemented, judgement).
key_type(project_policy_specifies_elements_for_effective_management_of_ict_projects, judgement).
key_type(project_policy_contains_ict_project_objectives, judgement).
key_type(project_policy_contains_ict_project_governance_with_roles_and_responsibilities, judgement).
key_type(project_policy_contains_ict_project_planning_timeframe_and_steps, judgement).
key_type(project_policy_contains_ict_project_risk_assessment, judgement).
key_type(project_policy_contains_relevant_milestones, judgement).
key_type(project_policy_contains_change_management_requirements, judgement).
key_type(project_policy_contains_testing_of_all_requirements_and_approval_process, judgement).
key_type(project_policy_ensures_information_and_expertise_from_impacted_business_areas, judgement).
key_type(project_policy_provides_reporting_of_projects_to_management_body, judgement).
key_type(project_reporting_individual_or_aggregated_by_importance_and_size, judgement).
key_type(project_reporting_periodic_and_event_driven_where_necessary, judgement).
key_type(ict_systems_acquisition_development_and_maintenance_policy_developed_documented_and_implemented, judgement).
key_type(acquisition_policy_identifies_security_practices_and_methodologies, judgement).
key_type(acquisition_policy_requires_identification_of_technical_specifications, judgement).
key_type(acquisition_policy_requires_identification_and_approval_of_ict_security_requirements, judgement).
key_type(acquisition_policy_specifies_measures_against_alteration_and_manipulation, judgement).
key_type(ict_systems_testing_and_approval_procedure_developed_documented_and_implemented, judgement).
key_type(testing_commensurate_to_criticality_and_designed_to_verify_adequacy, judgement).
key_type(central_counterparty_involves_listed_parties_in_testing, judgement).
key_type(central_securities_depository_involves_listed_parties_in_testing, judgement).
key_type(procedure_contains_static_and_dynamic_source_code_reviews, judgement).
key_type(procedure_contains_security_testing_of_internet_exposed_systems, judgement).
key_type(source_code_vulnerabilities_and_anomalies_identified_and_analysed, judgement).
key_type(action_plan_adopted_for_source_code_vulnerabilities_and_anomalies, judgement).
key_type(implementation_of_action_plan_monitored, judgement).
key_type(procedure_contains_security_testing_of_software_packages_by_integration_phase, judgement).
key_type(non_production_environments_store_only_anonymised_pseudonymised_or_randomised_data, judgement).
key_type(integrity_and_confidentiality_of_non_production_data_protected, judgement).
key_type(procedure_contains_controls_protecting_source_code_integrity, judgement).
key_type(proprietary_and_third_party_source_code_analysed_and_tested_before_deployment, judgement).
key_type(paragraphs_1_to_8_applied_to_systems_outside_ict_function, judgement).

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

in_type_t(fact, Value, T) :-
    in_type_t(boolean, Value, T).
in_type_t(entity_type, Value, T) :-
    in_type_t(enum([credit_institution, institution_exempted_pursuant_to_directive_2013_36, payment_institution, exempted_payment_institution, account_information_service_provider, electronic_money_institution, exempted_electronic_money_institution, investment_firm, crypto_asset_service_provider, issuer_of_asset_referenced_tokens, central_securities_depository, central_counterparty, trading_venue, trade_repository, manager_of_alternative_investment_funds, management_company, data_reporting_service_provider, insurance_undertaking, reinsurance_undertaking, insurance_intermediary, reinsurance_intermediary, ancillary_insurance_intermediary, institution_for_occupational_retirement_provision, credit_rating_agency, administrator_of_critical_benchmarks, crowdfunding_service_provider, securitisation_repository, ict_third_party_service_provider, none_of_the_listed_types]), Value, T).
in_type_t(judgement, Value, T) :-
    in_type_t(one_of([boolean, enum([unsure])]), Value, T).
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
