% SPDX-License-Identifier: EUPL-1.2
:- module(m__it_cybersecurity_nis2_decree_incident_notification_queries, [nis2_decree_incident_notification_profile_keys/1, nis2_decree_incident_notification_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__it_cybersecurity_nis2_decree_incident_notification_kernel, [nis2_decree_incident_notification_input_problems/2]).
:- use_module(m__it_cybersecurity_nis2_decree_incident_notification_nis2_decree_incident_notification, [nis2_decree_incident_notification_status/2]).

nis2_decree_incident_notification_profile_keys([entity_class, under_italian_jurisdiction, excluded_by_article_4, exempted_from_regulation_2022_2554, dora_sector_entity, domain_name_registration_services_only, perimeter_listed_system_only, perimeter_entity_incident_notified_under_dl_105, recipient_information_appropriate_and_possible, event_is_incident, serious_operational_disruption_or_financial_loss, considerable_material_or_non_material_loss_to_others, trust_service_provider, incident_affects_trust_services, interim_report_requested, incident_ongoing_at_final_report, step_without_undue_delay, significant_cyber_threat_to_recipients, threat_nature_information_appropriate, public_administration_or_annex_iv_entity, repeated_specific_violation_within_five_years, article_25_obligations_apply_to_entity, acn_terms_under_article_31_differ]).

nis2_decree_incident_notification_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    clausal_is_list(Profile),
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    nis2_decree_incident_notification_status(Hypothesis, NewStatus).

override_attribute([], AttributeKey, AttributeValue, [attribute(AttributeKey, AttributeValue)]).
override_attribute([attribute(ElementKey, _)|Elements], AttributeKey, AttributeValue, [attribute(AttributeKey, AttributeValue)|Elements]) :-
    ElementKey == AttributeKey.
override_attribute([attribute(ElementKey, ElementValue)|Elements], AttributeKey, AttributeValue, [attribute(ElementKey, ElementValue)|Overridden]) :-
    ElementKey \== AttributeKey,
    override_attribute(Elements, AttributeKey, AttributeValue, Overridden).

test(what_if_class_neither_takes_the_entity_out) :-
    nis2_decree_incident_notification_what_if([attribute(entity_class, essential_entity)], entity_class, neither, Status),
    Status == not_notifiable(not_in_class).
test(what_if_adds_a_missing_class) :-
    nis2_decree_incident_notification_what_if([], entity_class, neither, not_notifiable(not_in_class)).
test(what_if_unknown_key_is_an_input_problem) :-
    nis2_decree_incident_notification_what_if([], colour, blue, input_problems([unknown_key(colour)])).
test(profile_keys_are_twenty_three) :-
    nis2_decree_incident_notification_profile_keys(ProfileKeys),
    length(ProfileKeys, 23).

test(what_if_keeps_the_class_question_open, fail) :-
    nis2_decree_incident_notification_what_if([], entity_class, neither, indeterminate(_)).
