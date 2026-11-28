% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_kernel, [dora_ict_third_party_contract_policy_assessment_and_exit_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

dora_ict_third_party_contract_policy_assessment_and_exit_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [financial_entity_is_article_16_1_entity, financial_entity_is_microenterprise, ict_services_provided_by_intra_group_service_providers, policy_requires_business_needs_defined_before_arrangement, policy_requires_risk_assessment_before_arrangement, policy_sets_out_process_for_selecting_and_assessing_providers, policy_requires_assessment_of_provider_reputation_abilities_and_resources, policy_requires_assessment_of_provider_ability_to_monitor_technological_developments_and_security_practices, policy_requires_assessment_of_provider_use_of_ict_subcontractors, policy_requires_assessment_of_provider_third_country_location_and_its_risks, policy_requires_assessment_of_provider_consent_to_effective_audits, policy_requires_assessment_of_provider_ethical_and_socially_responsible_conduct, policy_specifies_required_level_of_assurance_on_provider_risk_management, policy_requires_due_diligence_to_assess_risk_mitigation_and_continuity_measures, policy_determines_due_diligence_process_and_assurance_elements, entity_ensures_appropriate_level_of_assurance_on_provider_performance, policy_specifies_measures_on_conflicts_of_interest_before_arrangements, policy_provides_for_ongoing_monitoring_of_conflicts_of_interest, policy_specifies_objective_decisions_on_intra_group_conditions, policy_specifies_written_form_and_article_30_elements, policy_includes_elements_on_article_1_1_a_requirements_and_other_law, policy_specifies_rights_to_access_inspect_audit_and_test, policy_requires_use_of_own_or_appointed_third_party_audit, policy_requires_use_of_pooled_audits_and_testing, policy_requires_use_of_third_party_certifications, policy_requires_use_of_provider_audit_reports, entity_does_not_rely_solely_on_certifications_or_audit_reports, policy_permits_certifications_and_audit_reports_only_under_conditions, policy_ensures_material_changes_in_dated_signed_written_document, policy_specifies_renewal_process, policy_requires_arrangements_to_specify_monitoring_measures_and_indicators, policy_specifies_measures_when_service_levels_not_met, policy_specifies_how_provider_performance_and_quality_are_assessed, policy_ensures_provider_reports, policy_ensures_performance_assessed_with_indicators_audits_and_reviews, policy_ensures_other_relevant_information_received, policy_ensures_notification_of_incidents, policy_ensures_independent_review_and_compliance_audits, policy_specifies_assessment_documented_and_used_to_update_risk_assessment, policy_establishes_measures_for_provider_shortcomings, policy_specifies_monitoring_of_measures_within_defined_timeframe, policy_requires_documented_exit_plan_for_each_arrangement, policy_requires_periodic_review_and_testing_of_exit_plan, exit_plan_takes_into_account_listed_circumstances, exit_plan_realistic_feasible_and_schedule_compatible],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(financial_entity_is_article_16_1_entity, fact).
key_type(financial_entity_is_microenterprise, fact).
key_type(ict_services_provided_by_intra_group_service_providers, fact).
key_type(policy_requires_business_needs_defined_before_arrangement, judgement).
key_type(policy_requires_risk_assessment_before_arrangement, judgement).
key_type(policy_sets_out_process_for_selecting_and_assessing_providers, judgement).
key_type(policy_requires_assessment_of_provider_reputation_abilities_and_resources, judgement).
key_type(policy_requires_assessment_of_provider_ability_to_monitor_technological_developments_and_security_practices, judgement).
key_type(policy_requires_assessment_of_provider_use_of_ict_subcontractors, judgement).
key_type(policy_requires_assessment_of_provider_third_country_location_and_its_risks, judgement).
key_type(policy_requires_assessment_of_provider_consent_to_effective_audits, judgement).
key_type(policy_requires_assessment_of_provider_ethical_and_socially_responsible_conduct, judgement).
key_type(policy_specifies_required_level_of_assurance_on_provider_risk_management, judgement).
key_type(policy_requires_due_diligence_to_assess_risk_mitigation_and_continuity_measures, judgement).
key_type(policy_determines_due_diligence_process_and_assurance_elements, judgement).
key_type(entity_ensures_appropriate_level_of_assurance_on_provider_performance, judgement).
key_type(policy_specifies_measures_on_conflicts_of_interest_before_arrangements, judgement).
key_type(policy_provides_for_ongoing_monitoring_of_conflicts_of_interest, judgement).
key_type(policy_specifies_objective_decisions_on_intra_group_conditions, judgement).
key_type(policy_specifies_written_form_and_article_30_elements, judgement).
key_type(policy_includes_elements_on_article_1_1_a_requirements_and_other_law, judgement).
key_type(policy_specifies_rights_to_access_inspect_audit_and_test, judgement).
key_type(policy_requires_use_of_own_or_appointed_third_party_audit, judgement).
key_type(policy_requires_use_of_pooled_audits_and_testing, judgement).
key_type(policy_requires_use_of_third_party_certifications, judgement).
key_type(policy_requires_use_of_provider_audit_reports, judgement).
key_type(entity_does_not_rely_solely_on_certifications_or_audit_reports, judgement).
key_type(policy_permits_certifications_and_audit_reports_only_under_conditions, judgement).
key_type(policy_ensures_material_changes_in_dated_signed_written_document, judgement).
key_type(policy_specifies_renewal_process, judgement).
key_type(policy_requires_arrangements_to_specify_monitoring_measures_and_indicators, judgement).
key_type(policy_specifies_measures_when_service_levels_not_met, judgement).
key_type(policy_specifies_how_provider_performance_and_quality_are_assessed, judgement).
key_type(policy_ensures_provider_reports, judgement).
key_type(policy_ensures_performance_assessed_with_indicators_audits_and_reviews, judgement).
key_type(policy_ensures_other_relevant_information_received, judgement).
key_type(policy_ensures_notification_of_incidents, judgement).
key_type(policy_ensures_independent_review_and_compliance_audits, judgement).
key_type(policy_specifies_assessment_documented_and_used_to_update_risk_assessment, judgement).
key_type(policy_establishes_measures_for_provider_shortcomings, judgement).
key_type(policy_specifies_monitoring_of_measures_within_defined_timeframe, judgement).
key_type(policy_requires_documented_exit_plan_for_each_arrangement, judgement).
key_type(policy_requires_periodic_review_and_testing_of_exit_plan, judgement).
key_type(exit_plan_takes_into_account_listed_circumstances, judgement).
key_type(exit_plan_realistic_feasible_and_schedule_compatible, judgement).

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
