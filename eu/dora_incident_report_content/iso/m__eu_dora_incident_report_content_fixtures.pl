% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_content_fixtures, [dora_incident_report_content_subject/1, dora_incident_report_content_profile_for/2, dora_incident_report_content_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_content_dora_incident_report_content, [decide_dora_incident_report_content/2]).

dora_incident_report_content_subject(baseline_all_obligations_determined).
dora_incident_report_content_subject(recurring_judgement_unsure).
dora_incident_report_content_subject(recurring_judgement_settled_false).
dora_incident_report_content_subject(cyber_threat_fact_missing).
dora_incident_report_content_subject(cyber_threat_fact_given_false).
dora_incident_report_content_subject(missing_fact_before_referral).
dora_incident_report_content_subject(fact_key_given_unsure).
dora_incident_report_content_subject(duplicate_key_profile).
dora_incident_report_content_subject(aggregation_permitted).
dora_incident_report_content_subject(joint_submission_time_limits_missed).
dora_incident_report_content_subject(secure_channel_resubmission).
dora_incident_report_content_subject(secure_channel_ability_absent).

dora_incident_report_content_profile_for(baseline_all_obligations_determined, Profile) :-
    base_profile(Profile).
dora_incident_report_content_profile_for(recurring_judgement_unsure, Profile) :-
    base_profile(Base),
    replace_value(Base, recurring_incidents_cumulatively_meet_major_conditions, unsure, Profile).
dora_incident_report_content_profile_for(recurring_judgement_settled_false, Profile) :-
    base_profile(Base),
    replace_value(Base, recurring_incidents_cumulatively_meet_major_conditions, false, Profile).
dora_incident_report_content_profile_for(cyber_threat_fact_missing, Profile) :-
    base_profile(Base),
    remove_key(Base, notifying_significant_cyber_threat, Profile).
dora_incident_report_content_profile_for(cyber_threat_fact_given_false, Profile) :-
    base_profile(Base),
    replace_value(Base, notifying_significant_cyber_threat, false, Profile).
dora_incident_report_content_profile_for(missing_fact_before_referral, Profile) :-
    base_profile(Base),
    replace_value(Base, recurring_incidents_cumulatively_meet_major_conditions, unsure, Unsure),
    remove_key(Unsure, providing_information_on_non_major_recurring_incidents, Profile).
dora_incident_report_content_profile_for(fact_key_given_unsure, Profile) :-
    base_profile(Base),
    replace_value(Base, time_limits_met, unsure, Profile).
dora_incident_report_content_profile_for(duplicate_key_profile, Profile) :-
    base_profile(Base),
    append(Base, [attribute(time_limits_met, false)], Profile).
dora_incident_report_content_profile_for(aggregation_permitted, Profile) :-
    base_profile(Base),
    replace_value(Base, covered_entities_include_excluded_type, false, Profile).
dora_incident_report_content_profile_for(joint_submission_time_limits_missed, Profile) :-
    base_profile(Base),
    replace_value(Base, time_limits_met, false, Profile).
dora_incident_report_content_profile_for(secure_channel_resubmission, Profile) :-
    base_profile(Base),
    replace_value(Base, able_to_use_secure_electronic_channel, false, Profile).
dora_incident_report_content_profile_for(secure_channel_ability_absent, Profile) :-
    base_profile(Base),
    remove_key(Base, able_to_use_secure_electronic_channel, Profile).

base_profile([attribute(accurate_data_available, true), attribute(previously_provided_information_changed, true), attribute(competent_authority_requested_individual_report, true), attribute(time_limits_met, true), attribute(regular_activities_recovered, true), attribute(root_cause_analysis_completed, true), attribute(providing_information_on_non_major_recurring_incidents, true), attribute(recurring_incidents_cumulatively_meet_major_conditions, true), attribute(able_to_use_secure_electronic_channel, true), attribute(competent_authority_requires_resubmission, true), attribute(now_able_to_use_secure_electronic_channel, true), attribute(incident_previously_reported_as_major, true), attribute(entity_concluded_criteria_never_fulfilled, true), attribute(reporting_obligation_outsourced, true), attribute(outsourcing_ended, false), attribute(provider_reporting_obligations_outsourced, true), attribute(incident_originates_from_third_party_ict_service_provider, true), attribute(provider_serves_more_than_one_entity_or_group, true), attribute(classified_major_by_each_covered_entity, true), attribute(affected_entities_in_single_member_state, true), attribute(covered_entities_supervised_by_same_authority, true), attribute(authorities_explicitly_permitted_aggregation, true), attribute(covered_entities_include_excluded_type, true), attribute(notifying_significant_cyber_threat, true), attribute(affected_entity_differs_from_submitting_entity, true), attribute(financial_entity_belongs_to_group, true), attribute(geographical_spread_threshold_met, true), attribute(incident_originates_from_third_party_provider_or_other_financial_entity, true), attribute(other_information_not_covered_by_template, true), attribute(competent_authority_reference_code_provided, true), attribute(incident_caused_service_downtime, true), attribute(relevant_clients_or_financial_counterparts_threshold_met, true), attribute(transactions_affected, true), attribute(reputational_impact_threshold_met, true), attribute(duration_and_service_downtime_threshold_met, true), attribute(data_losses_threshold_met, false), attribute(other_incident_type_selected, false), attribute(cybersecurity_related_incident_type_selected, true), attribute(other_threat_technique_selected, true), attribute(infrastructure_components_affected, true), attribute(other_authorities_informed, false), attribute(temporary_actions_taken_or_planned, true), attribute(other_root_cause_type_selected, false), attribute(risk_to_critical_functions_for_resolution, false), attribute(resolvability_affected, false), attribute(major_incident_comprises_recurring_incidents, false), attribute(report_not_provided_by_affected_entity_directly, true), attribute(notifying_entity_differs_from_submitting_entity, true), attribute(second_contact_name_available, true), attribute(second_contact_email_available, true), attribute(second_contact_telephone_available, false), attribute(other_stakeholders_informed_of_threat, true), attribute(indicators_of_compromise_available, true), attribute(other_threat_information_available, false)]).

replace_value([], _, _, []).
replace_value([attribute(ElementKey, _OldValue)|Elements], Key, Value, [attribute(ElementKey, Value)|Replaced]) :-
    ElementKey == Key,
    replace_value(Elements, Key, Value, Replaced).
replace_value([attribute(ElementKey, ElementValue)|Elements], Key, Value, [attribute(ElementKey, ElementValue)|Replaced]) :-
    ElementKey \== Key,
    replace_value(Elements, Key, Value, Replaced).

remove_key([], _, []).
remove_key([attribute(ElementKey, _OldValue)|Elements], Key, Remaining) :-
    ElementKey == Key,
    remove_key(Elements, Key, Remaining).
remove_key([attribute(ElementKey, ElementValue)|Elements], Key, [attribute(ElementKey, ElementValue)|Remaining]) :-
    ElementKey \== Key,
    remove_key(Elements, Key, Remaining).

dora_incident_report_content_assess(Subject, Result) :-
    dora_incident_report_content_profile_for(Subject, Profile),
    decide_dora_incident_report_content(Profile, Result).
