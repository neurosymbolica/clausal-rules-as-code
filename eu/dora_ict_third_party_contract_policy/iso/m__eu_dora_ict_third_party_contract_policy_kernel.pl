% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_third_party_contract_policy_kernel, [dora_ict_third_party_contract_policy_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

dora_ict_third_party_contract_policy_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [financial_entity_is_article_16_1_entity, financial_entity_is_microenterprise, financial_entity_is_responsible_parent_undertaking, strategy_on_ict_third_party_risk_adopted_and_regularly_reviewed, strategy_includes_policy_on_ict_services_supporting_critical_or_important_functions, strategy_applies_on_individual_and_where_relevant_consolidated_basis, management_body_regularly_reviews_risks_of_contractual_arrangements, policy_takes_into_account_size_risk_profile_and_complexity, policy_implemented_consistently_and_adequate_across_group, management_body_reviews_policy_at_least_yearly_and_updates_it, policy_changes_implemented_in_timely_manner, planned_implementation_timeline_documented, policy_establishes_or_refers_to_methodology_for_services_supporting_critical_or_important_functions, policy_specifies_when_assessment_is_conducted_and_reviewed, policy_assigns_internal_responsibilities_for_contractual_arrangements, policy_ensures_skills_experience_and_knowledge_to_oversee_arrangements, policy_requires_assessment_of_provider_sufficient_resources, policy_identifies_senior_management_role_responsible_for_monitoring, policy_specifies_cooperation_with_control_functions, policy_sets_out_reporting_lines_to_management_body, policy_sets_out_reporting_frequency, policy_ensures_arrangements_consistent_with_ict_risk_management_framework, policy_ensures_arrangements_consistent_with_information_security_policy, policy_ensures_arrangements_consistent_with_ict_business_continuity_policy, policy_ensures_arrangements_consistent_with_incident_reporting_requirements, policy_requires_independent_review_and_inclusion_in_audit_plan, policy_specifies_arrangements_do_not_relieve_obligations_and_responsibilities, policy_specifies_arrangements_do_not_prevent_supervision_or_contravene_restrictions, policy_specifies_arrangements_require_provider_cooperation_with_competent_authorities, policy_specifies_arrangements_require_effective_access_to_data_and_premises, policy_specifies_lifecycle_requirements_on_management_body_responsibilities, policy_specifies_lifecycle_requirements_on_planning_of_contractual_arrangements, policy_specifies_lifecycle_requirements_on_involvement_of_business_units_and_internal_controls, policy_specifies_lifecycle_requirements_on_implementation_monitoring_and_management, policy_specifies_lifecycle_requirements_on_documentation_and_record_keeping, policy_specifies_lifecycle_requirements_on_exit_strategies_and_termination_processes],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(financial_entity_is_article_16_1_entity, fact).
key_type(financial_entity_is_microenterprise, fact).
key_type(financial_entity_is_responsible_parent_undertaking, fact).
key_type(strategy_on_ict_third_party_risk_adopted_and_regularly_reviewed, judgement).
key_type(strategy_includes_policy_on_ict_services_supporting_critical_or_important_functions, judgement).
key_type(strategy_applies_on_individual_and_where_relevant_consolidated_basis, judgement).
key_type(management_body_regularly_reviews_risks_of_contractual_arrangements, judgement).
key_type(policy_takes_into_account_size_risk_profile_and_complexity, judgement).
key_type(policy_implemented_consistently_and_adequate_across_group, judgement).
key_type(management_body_reviews_policy_at_least_yearly_and_updates_it, judgement).
key_type(policy_changes_implemented_in_timely_manner, judgement).
key_type(planned_implementation_timeline_documented, judgement).
key_type(policy_establishes_or_refers_to_methodology_for_services_supporting_critical_or_important_functions, judgement).
key_type(policy_specifies_when_assessment_is_conducted_and_reviewed, judgement).
key_type(policy_assigns_internal_responsibilities_for_contractual_arrangements, judgement).
key_type(policy_ensures_skills_experience_and_knowledge_to_oversee_arrangements, judgement).
key_type(policy_requires_assessment_of_provider_sufficient_resources, judgement).
key_type(policy_identifies_senior_management_role_responsible_for_monitoring, judgement).
key_type(policy_specifies_cooperation_with_control_functions, judgement).
key_type(policy_sets_out_reporting_lines_to_management_body, judgement).
key_type(policy_sets_out_reporting_frequency, judgement).
key_type(policy_ensures_arrangements_consistent_with_ict_risk_management_framework, judgement).
key_type(policy_ensures_arrangements_consistent_with_information_security_policy, judgement).
key_type(policy_ensures_arrangements_consistent_with_ict_business_continuity_policy, judgement).
key_type(policy_ensures_arrangements_consistent_with_incident_reporting_requirements, judgement).
key_type(policy_requires_independent_review_and_inclusion_in_audit_plan, judgement).
key_type(policy_specifies_arrangements_do_not_relieve_obligations_and_responsibilities, judgement).
key_type(policy_specifies_arrangements_do_not_prevent_supervision_or_contravene_restrictions, judgement).
key_type(policy_specifies_arrangements_require_provider_cooperation_with_competent_authorities, judgement).
key_type(policy_specifies_arrangements_require_effective_access_to_data_and_premises, judgement).
key_type(policy_specifies_lifecycle_requirements_on_management_body_responsibilities, judgement).
key_type(policy_specifies_lifecycle_requirements_on_planning_of_contractual_arrangements, judgement).
key_type(policy_specifies_lifecycle_requirements_on_involvement_of_business_units_and_internal_controls, judgement).
key_type(policy_specifies_lifecycle_requirements_on_implementation_monitoring_and_management, judgement).
key_type(policy_specifies_lifecycle_requirements_on_documentation_and_record_keeping, judgement).
key_type(policy_specifies_lifecycle_requirements_on_exit_strategies_and_termination_processes, judgement).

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
