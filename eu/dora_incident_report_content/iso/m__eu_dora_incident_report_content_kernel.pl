% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_content_kernel, [dora_incident_report_content_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

dora_incident_report_content_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [accurate_data_available, previously_provided_information_changed, competent_authority_requested_individual_report, time_limits_met, regular_activities_recovered, root_cause_analysis_completed, providing_information_on_non_major_recurring_incidents, recurring_incidents_cumulatively_meet_major_conditions, able_to_use_secure_electronic_channel, competent_authority_requires_resubmission, now_able_to_use_secure_electronic_channel, incident_previously_reported_as_major, entity_concluded_criteria_never_fulfilled, reporting_obligation_outsourced, outsourcing_ended, provider_reporting_obligations_outsourced, incident_originates_from_third_party_ict_service_provider, provider_serves_more_than_one_entity_or_group, classified_major_by_each_covered_entity, affected_entities_in_single_member_state, covered_entities_supervised_by_same_authority, authorities_explicitly_permitted_aggregation, covered_entities_include_excluded_type, notifying_significant_cyber_threat, affected_entity_differs_from_submitting_entity, financial_entity_belongs_to_group, geographical_spread_threshold_met, incident_originates_from_third_party_provider_or_other_financial_entity, other_information_not_covered_by_template, competent_authority_reference_code_provided, incident_caused_service_downtime, relevant_clients_or_financial_counterparts_threshold_met, transactions_affected, reputational_impact_threshold_met, duration_and_service_downtime_threshold_met, data_losses_threshold_met, other_incident_type_selected, cybersecurity_related_incident_type_selected, other_threat_technique_selected, infrastructure_components_affected, other_authorities_informed, temporary_actions_taken_or_planned, other_root_cause_type_selected, risk_to_critical_functions_for_resolution, resolvability_affected, major_incident_comprises_recurring_incidents, report_not_provided_by_affected_entity_directly, notifying_entity_differs_from_submitting_entity, second_contact_name_available, second_contact_email_available, second_contact_telephone_available, other_stakeholders_informed_of_threat, indicators_of_compromise_available, other_threat_information_available],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(accurate_data_available, fact).
key_type(previously_provided_information_changed, fact).
key_type(competent_authority_requested_individual_report, fact).
key_type(time_limits_met, fact).
key_type(regular_activities_recovered, fact).
key_type(root_cause_analysis_completed, fact).
key_type(providing_information_on_non_major_recurring_incidents, fact).
key_type(recurring_incidents_cumulatively_meet_major_conditions, judgement).
key_type(able_to_use_secure_electronic_channel, fact).
key_type(competent_authority_requires_resubmission, fact).
key_type(now_able_to_use_secure_electronic_channel, fact).
key_type(incident_previously_reported_as_major, fact).
key_type(entity_concluded_criteria_never_fulfilled, fact).
key_type(reporting_obligation_outsourced, fact).
key_type(outsourcing_ended, fact).
key_type(provider_reporting_obligations_outsourced, fact).
key_type(incident_originates_from_third_party_ict_service_provider, fact).
key_type(provider_serves_more_than_one_entity_or_group, fact).
key_type(classified_major_by_each_covered_entity, fact).
key_type(affected_entities_in_single_member_state, fact).
key_type(covered_entities_supervised_by_same_authority, fact).
key_type(authorities_explicitly_permitted_aggregation, fact).
key_type(covered_entities_include_excluded_type, fact).
key_type(notifying_significant_cyber_threat, fact).
key_type(affected_entity_differs_from_submitting_entity, fact).
key_type(financial_entity_belongs_to_group, fact).
key_type(geographical_spread_threshold_met, judgement).
key_type(incident_originates_from_third_party_provider_or_other_financial_entity, fact).
key_type(other_information_not_covered_by_template, fact).
key_type(competent_authority_reference_code_provided, fact).
key_type(incident_caused_service_downtime, fact).
key_type(relevant_clients_or_financial_counterparts_threshold_met, judgement).
key_type(transactions_affected, fact).
key_type(reputational_impact_threshold_met, judgement).
key_type(duration_and_service_downtime_threshold_met, judgement).
key_type(data_losses_threshold_met, judgement).
key_type(other_incident_type_selected, fact).
key_type(cybersecurity_related_incident_type_selected, fact).
key_type(other_threat_technique_selected, fact).
key_type(infrastructure_components_affected, fact).
key_type(other_authorities_informed, fact).
key_type(temporary_actions_taken_or_planned, fact).
key_type(other_root_cause_type_selected, fact).
key_type(risk_to_critical_functions_for_resolution, judgement).
key_type(resolvability_affected, judgement).
key_type(major_incident_comprises_recurring_incidents, fact).
key_type(report_not_provided_by_affected_entity_directly, fact).
key_type(notifying_entity_differs_from_submitting_entity, fact).
key_type(second_contact_name_available, fact).
key_type(second_contact_email_available, fact).
key_type(second_contact_telephone_available, fact).
key_type(other_stakeholders_informed_of_threat, fact).
key_type(indicators_of_compromise_available, fact).
key_type(other_threat_information_available, fact).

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

test(an_empty_profile_has_no_problem) :-
    dora_incident_report_content_input_problems([], []).
test(a_non_list_is_not_a_profile) :-
    dora_incident_report_content_input_problems(profile_term, [wrong_type(profile)]).
test(an_unbound_profile_is_not_a_profile) :-
    dora_incident_report_content_input_problems(_, [wrong_type(profile)]).
test(an_unsure_fact_is_wrong_type) :-
    dora_incident_report_content_input_problems([attribute(time_limits_met, unsure)], [wrong_type(time_limits_met)]).
test(an_unsure_judgement_is_accepted) :-
    dora_incident_report_content_input_problems([attribute(data_losses_threshold_met, unsure)], []).
test(a_duplicate_comes_before_an_unknown_key) :-
    dora_incident_report_content_input_problems([attribute(unlisted_key, 1), attribute(time_limits_met, true), attribute(time_limits_met, maybe)], [duplicate_key(time_limits_met), unknown_key(unlisted_key)]).
test(an_unbound_value_is_wrong_type) :-
    dora_incident_report_content_input_problems([attribute(outsourcing_ended, _)], [wrong_type(outsourcing_ended)]).

test(an_unsure_judgement_is_not_wrong_type, fail) :-
    dora_incident_report_content_input_problems([attribute(data_losses_threshold_met, unsure)], [wrong_type(data_losses_threshold_met)]).
