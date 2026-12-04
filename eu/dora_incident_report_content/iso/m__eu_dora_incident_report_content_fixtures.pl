% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_content_fixtures, [dora_incident_report_content_subject/1, dora_incident_report_content_profile_for/2, dora_incident_report_content_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_hof, [exclude/3]).
:- use_module(m__eu_dora_incident_report_content_dora_incident_report_content, [decide_dora_incident_report_content/2]).

settled_baseline_profile([attribute(time_limits_met, true), attribute(regular_activities_recovered, true), attribute(root_cause_analysis_completed, true), attribute(providing_information_on_non_major_recurring_incidents, false), attribute(able_to_use_secure_electronic_channel, true), attribute(incident_previously_reported_as_major, false), attribute(reporting_obligation_outsourced, false), attribute(outsourcing_ended, false), attribute(provider_reporting_obligations_outsourced, false), attribute(notifying_significant_cyber_threat, false)]).

subject_variant(settled_baseline, [], []).
subject_variant(joint_may_combine_by_root_cause, [], [attribute(regular_activities_recovered, false), attribute(root_cause_analysis_completed, true)]).
subject_variant(joint_near_miss_neither_recovered, [], [attribute(regular_activities_recovered, false), attribute(root_cause_analysis_completed, false)]).
subject_variant(joint_time_limits_missed, [], [attribute(time_limits_met, false)]).
subject_variant(joint_time_limits_absent, [time_limits_met], []).
subject_variant(recurring_aggregated_form, [], [attribute(providing_information_on_non_major_recurring_incidents, true), attribute(recurring_incidents_cumulatively_meet_major_conditions, true)]).
subject_variant(recurring_near_miss_conditions_not_met, [], [attribute(providing_information_on_non_major_recurring_incidents, true), attribute(recurring_incidents_cumulatively_meet_major_conditions, false)]).
subject_variant(recurring_unsure_referred, [], [attribute(providing_information_on_non_major_recurring_incidents, true), attribute(recurring_incidents_cumulatively_meet_major_conditions, unsure)]).
subject_variant(recurring_providing_absent, [providing_information_on_non_major_recurring_incidents], [attribute(recurring_incidents_cumulatively_meet_major_conditions, unsure)]).
subject_variant(secure_resubmit, [], [attribute(able_to_use_secure_electronic_channel, false), attribute(competent_authority_requires_resubmission, true), attribute(now_able_to_use_secure_electronic_channel, true)]).
subject_variant(secure_near_miss_not_yet_able, [], [attribute(able_to_use_secure_electronic_channel, false), attribute(competent_authority_requires_resubmission, true), attribute(now_able_to_use_secure_electronic_channel, false)]).
subject_variant(secure_able_absent, [able_to_use_secure_electronic_channel], [attribute(competent_authority_requires_resubmission, true)]).
subject_variant(reclassification_notify, [], [attribute(incident_previously_reported_as_major, true), attribute(entity_concluded_criteria_never_fulfilled, true)]).
subject_variant(reclassification_near_miss_not_concluded, [], [attribute(incident_previously_reported_as_major, true), attribute(entity_concluded_criteria_never_fulfilled, false)]).
subject_variant(outsourcing_inform, [], [attribute(reporting_obligation_outsourced, true)]).
subject_variant(outsourcing_ended_informed, [], [attribute(reporting_obligation_outsourced, false), attribute(outsourcing_ended, true)]).
subject_variant(outsourcing_ended_absent, [outsourcing_ended], []).
subject_variant(aggregation_permitted, [], [attribute(provider_reporting_obligations_outsourced, true), attribute(incident_originates_from_third_party_ict_service_provider, true), attribute(provider_serves_more_than_one_entity_or_group, true), attribute(classified_major_by_each_covered_entity, true), attribute(affected_entities_in_single_member_state, true), attribute(covered_entities_supervised_by_same_authority, true), attribute(authorities_explicitly_permitted_aggregation, true), attribute(covered_entities_include_excluded_type, false)]).
subject_variant(aggregation_near_miss_excluded_type, [], [attribute(provider_reporting_obligations_outsourced, true), attribute(incident_originates_from_third_party_ict_service_provider, true), attribute(provider_serves_more_than_one_entity_or_group, true), attribute(classified_major_by_each_covered_entity, true), attribute(affected_entities_in_single_member_state, true), attribute(covered_entities_supervised_by_same_authority, true), attribute(authorities_explicitly_permitted_aggregation, true), attribute(covered_entities_include_excluded_type, true)]).
subject_variant(aggregation_near_miss_permission_absent, [], [attribute(provider_reporting_obligations_outsourced, true), attribute(incident_originates_from_third_party_ict_service_provider, true), attribute(provider_serves_more_than_one_entity_or_group, true), attribute(classified_major_by_each_covered_entity, true), attribute(affected_entities_in_single_member_state, true), attribute(covered_entities_supervised_by_same_authority, true), attribute(covered_entities_include_excluded_type, false)]).
subject_variant(cyber_threat_notified, [], [attribute(notifying_significant_cyber_threat, true)]).
subject_variant(cyber_field_second_contact_available, [], [attribute(notifying_significant_cyber_threat, true), attribute(second_contact_name_available, true)]).
subject_variant(cyber_field_second_contact_unavailable, [], [attribute(notifying_significant_cyber_threat, true), attribute(second_contact_name_available, false)]).
subject_variant(field_geographical_spread_unsure, [], [attribute(geographical_spread_threshold_met, unsure)]).
subject_variant(field_geographical_spread_met, [], [attribute(geographical_spread_threshold_met, true)]).
subject_variant(field_reference_code_provided, [], [attribute(competent_authority_reference_code_provided, true)]).
subject_variant(field_reference_code_not_provided, [], [attribute(competent_authority_reference_code_provided, false)]).
subject_variant(duties_intermediate_with_estimates, [], [attribute(accurate_data_available, false), attribute(previously_provided_information_changed, true), attribute(competent_authority_requested_individual_report, true)]).
subject_variant(duties_intermediate_near_miss_accurate, [], [attribute(accurate_data_available, true), attribute(previously_provided_information_changed, false), attribute(competent_authority_requested_individual_report, false)]).
subject_variant(refused_fact_given_unsure, [], [attribute(time_limits_met, unsure)]).
subject_variant(refused_undeclared_key, [], [attribute(undeclared_extra_key, true)]).

dora_incident_report_content_subject(Subject) :-
    subject_variant(Subject, _, _).

dora_incident_report_content_profile_for(Subject, Profile) :-
    subject_variant(Subject, DroppedKeys, SetAttributes),
    settled_baseline_profile(BaselineProfile),
    foldl(drop_key, DroppedKeys, BaselineProfile, KeptProfile),
    foldl(set_attribute, SetAttributes, KeptProfile, Profile).

drop_key(Key, ProfileIn, ProfileOut) :-
    exclude(attribute_has_key(Key), ProfileIn, ProfileOut).

set_attribute(attribute(Key, Value), ProfileIn, ProfileOut) :-
    exclude(attribute_has_key(Key), ProfileIn, KeptAttributes),
    append(KeptAttributes, [attribute(Key, Value)], ProfileOut).

attribute_has_key(Key, attribute(ElementKey, _)) :-
    ElementKey == Key.

dora_incident_report_content_assess(Subject, Result) :-
    dora_incident_report_content_profile_for(Subject, Profile),
    decide_dora_incident_report_content(Profile, Result).
