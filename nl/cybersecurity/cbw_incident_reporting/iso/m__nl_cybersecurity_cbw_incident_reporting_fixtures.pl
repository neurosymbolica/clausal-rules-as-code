% SPDX-License-Identifier: EUPL-1.2
:- module(m__nl_cybersecurity_cbw_incident_reporting_fixtures, [cbw_incident_reporting_subject/1, cbw_incident_reporting_profile_for/2, cbw_incident_reporting_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_cbw_incident_reporting, [decide_cbw_incident_reporting/2]).

base_entries([attribute(entity_class, essential_entity), attribute(within_dutch_scope_under_article_4, true), attribute(public_body_excluded_by_article_5, false), attribute(root_name_server, false), attribute(excluded_from_regulation_2022_2554_by_article_2_4, false), attribute(exempted_by_ministerial_decision_under_article_32, false), attribute(acts_as_open_trust_service_provider, false), attribute(event_is_incident, true), attribute(severe_operational_disruption_or_financial_loss, true), attribute(considerable_damage_to_other_entities, false), attribute(equivalent_sector_specific_union_reporting_act, attested(false, attestation(host, moment, statement, none))), attribute(significance_criteria_not_pinned_apply, attested(false, attestation(host, moment, statement, none)))]).

subject_case(reportable_essential_entity, [], []).
subject_case(reportable_important_entity, [entity_class - important_entity], []).
subject_case(neither_class_entity, [entity_class - neither], []).
subject_case(outside_dutch_scope, [within_dutch_scope_under_article_4 - false], []).
subject_case(public_body_closed_trust_services, [public_body_excluded_by_article_5 - true], []).
subject_case(public_body_open_trust_services, [public_body_excluded_by_article_5 - true, acts_as_open_trust_service_provider - true], []).
subject_case(root_name_server_entity, [root_name_server - true], []).
subject_case(regulation_2022_2554_exempted_entity, [excluded_from_regulation_2022_2554_by_article_2_4 - true], []).
subject_case(ministerial_exemption_closed_services, [exempted_by_ministerial_decision_under_article_32 - true], []).
subject_case(ministerial_exemption_open_trust_services, [exempted_by_ministerial_decision_under_article_32 - true, acts_as_open_trust_service_provider - true], []).
subject_case(equivalent_union_act_attested, [equivalent_sector_specific_union_reporting_act - attested(true, attestation(host, moment, statement, none))], []).
subject_case(near_miss_event, [event_is_incident - false], []).
subject_case(incident_meeting_neither_point, [severe_operational_disruption_or_financial_loss - false], []).
subject_case(incident_meeting_point_b_only, [severe_operational_disruption_or_financial_loss - false, considerable_damage_to_other_entities - true], []).
subject_case(significance_criteria_attested, [significance_criteria_not_pinned_apply - attested(true, attestation(host, moment, statement, none))], []).
subject_case(union_act_statement_absent, [equivalent_sector_specific_union_reporting_act - omitted], []).
subject_case(point_a_unsure, [severe_operational_disruption_or_financial_loss - unsure], []).
subject_case(point_a_unsure_point_b_met, [severe_operational_disruption_or_financial_loss - unsure, considerable_damage_to_other_entities - true], []).
subject_case(class_absent, [entity_class - omitted], []).
subject_case(class_misspelt, [entity_class - essential], []).
subject_case(reportable_with_every_later_report, [], [attribute(wbni_notification_made_before_article_106, true), attribute(provides_trust_service, true), attribute(incident_affects_trust_service_provision, true), attribute(interim_report_requested, true), attribute(incident_ongoing_when_final_report_due, true)]).
subject_case(reportable_with_standard_reports, [], [attribute(wbni_notification_made_before_article_106, false), attribute(provides_trust_service, false), attribute(interim_report_requested, false), attribute(incident_ongoing_when_final_report_due, false)]).
subject_case(incident_affecting_service_provision, [], [attribute(incident_may_adversely_affect_service_provision, true)]).
subject_case(incident_not_affecting_service_provision, [], [attribute(incident_may_adversely_affect_service_provision, false)]).
subject_case(threat_affecting_recipients, [], [attribute(significant_cyber_threat, true), attribute(recipients_possibly_affected_by_threat, true), attribute(threat_notice_needed, true), attribute(competent_authority_ordered_threat_information, true)]).
subject_case(threat_not_affecting_recipients, [], [attribute(significant_cyber_threat, true), attribute(recipients_possibly_affected_by_threat, false), attribute(threat_notice_needed, true), attribute(competent_authority_ordered_threat_information, true)]).

cbw_incident_reporting_subject(Subject) :-
    subject_case(Subject, _, _).

cbw_incident_reporting_profile_for(Subject, Profile) :-
    subject_case(Subject, Overrides, ExtraEntries),
    base_entries(BaseEntries),
    maplist(apply_override(Overrides), BaseEntries, Entries),
    present_entries(Entries, PresentEntries),
    append(PresentEntries, ExtraEntries, Profile).

apply_override(Overrides, attribute(EntryKey, Default), attribute(EntryKey, Value)) :-
    override_value(Overrides, EntryKey, Default, Value).

override_value([], _, Default, Default).
override_value([EntryKey - Value|_], EntryKey, _, Value).
override_value([OtherKey - _|Overrides], EntryKey, Default, Value) :-
    dif(OtherKey, EntryKey),
    override_value(Overrides, EntryKey, Default, Value).

present_entries([], []).
present_entries([attribute(_, omitted)|Entries], PresentEntries) :-
    present_entries(Entries, PresentEntries).
present_entries([attribute(EntryKey, Value)|Entries], [attribute(EntryKey, Value)|PresentEntries]) :-
    dif(Value, omitted),
    present_entries(Entries, PresentEntries).

cbw_incident_reporting_assess(Subject, Result) :-
    cbw_incident_reporting_profile_for(Subject, Profile),
    decide_cbw_incident_reporting(Profile, Result).

test(the_baseline_has_twelve_keys) :-
    cbw_incident_reporting_profile_for(reportable_essential_entity, Profile),
    length(Profile, 12).
test(an_omitted_key_is_left_out) :-
    cbw_incident_reporting_profile_for(class_absent, Profile),
    length(Profile, 11).
test(each_subject_has_one_profile) :-
    findall(Subject, cbw_incident_reporting_profile_for(Subject, _), Subjects),
    findall(Subject, cbw_incident_reporting_subject(Subject), Registered),
    Subjects == Registered.
