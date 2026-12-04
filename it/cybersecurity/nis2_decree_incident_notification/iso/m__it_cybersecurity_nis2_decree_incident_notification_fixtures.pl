% SPDX-License-Identifier: EUPL-1.2
:- module(m__it_cybersecurity_nis2_decree_incident_notification_fixtures, [nis2_decree_incident_notification_subject/1, nis2_decree_incident_notification_profile_for/2, nis2_decree_incident_notification_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__it_cybersecurity_nis2_decree_incident_notification_nis2_decree_incident_notification, [decide_nis2_decree_incident_notification/2]).

base_profile([attribute(entity_class, essential_entity), attribute(under_italian_jurisdiction, true), attribute(excluded_by_article_4, false), attribute(exempted_from_regulation_2022_2554, false), attribute(dora_sector_entity, false), attribute(domain_name_registration_services_only, false), attribute(perimeter_listed_system_only, false), attribute(perimeter_entity_incident_notified_under_dl_105, false), attribute(recipient_information_appropriate_and_possible, true), attribute(event_is_incident, true), attribute(serious_operational_disruption_or_financial_loss, true), attribute(considerable_material_or_non_material_loss_to_others, false), attribute(trust_service_provider, false), attribute(incident_affects_trust_services, false), attribute(interim_report_requested, false), attribute(incident_ongoing_at_final_report, false), attribute(significant_cyber_threat_to_recipients, false), attribute(public_administration_or_annex_iv_entity, false), attribute(article_25_obligations_apply_to_entity, attested(true, attestation(host, recorded_at, stated_by_caller, none))), attribute(acn_terms_under_article_31_differ, attested(false, attestation(host, recorded_at, stated_by_caller, none)))]).

subject_case(notifiable_essential_entity, [], []).
subject_case(notifiable_important_entity, [entity_class - important_entity], []).
subject_case(neither_class_entity, [entity_class - neither], []).
subject_case(outside_italian_jurisdiction, [under_italian_jurisdiction - false], []).
subject_case(article_4_security_body, [excluded_by_article_4 - true], []).
subject_case(exempted_from_regulation_2022_2554_entity, [exempted_from_regulation_2022_2554 - true], []).
subject_case(dora_sector_entity_of_annex_i, [dora_sector_entity - true], []).
subject_case(domain_registration_only_entity, [domain_name_registration_services_only - true], []).
subject_case(perimeter_listed_system_incident, [perimeter_listed_system_only - true], []).
subject_case(obligations_not_yet_applicable_entity, [article_25_obligations_apply_to_entity - attested(false, attestation(host, recorded_at, stated_by_caller, none))], []).
subject_case(near_miss_event, [event_is_incident - false], []).
subject_case(incident_without_significant_impact, [serious_operational_disruption_or_financial_loss - false], []).
subject_case(incident_with_losses_to_others_only, [serious_operational_disruption_or_financial_loss - false, considerable_material_or_non_material_loss_to_others - true], []).
subject_case(perimeter_notified_incident, [perimeter_entity_incident_notified_under_dl_105 - true], []).
subject_case(class_not_stated, [], [entity_class]).
subject_case(application_not_stated, [], [article_25_obligations_apply_to_entity]).
subject_case(acn_terms_stated_to_differ, [acn_terms_under_article_31_differ - attested(true, attestation(host, recorded_at, stated_by_caller, none))], []).
subject_case(acn_terms_not_stated, [], [acn_terms_under_article_31_differ]).
subject_case(event_unsure, [event_is_incident - unsure], []).
subject_case(disruption_unsure, [serious_operational_disruption_or_financial_loss - unsure], []).
subject_case(trust_service_provider_affected, [trust_service_provider - true, incident_affects_trust_services - true], []).
subject_case(ongoing_incident_with_interim_report, [interim_report_requested - true, incident_ongoing_at_final_report - true], []).
subject_case(public_administration_without_repetition, [public_administration_or_annex_iv_entity - true, repeated_specific_violation_within_five_years - false], []).
subject_case(public_administration_with_repetition, [public_administration_or_annex_iv_entity - true, repeated_specific_violation_within_five_years - true], []).
subject_case(important_public_administration_with_repetition, [entity_class - important_entity, public_administration_or_annex_iv_entity - true, repeated_specific_violation_within_five_years - true], []).
subject_case(recipient_communication_not_appropriate, [recipient_information_appropriate_and_possible - false], []).
subject_case(threat_to_recipients, [significant_cyber_threat_to_recipients - true, threat_nature_information_appropriate - true], []).

nis2_decree_incident_notification_subject(Subject) :-
    subject_case(Subject, _, _).

nis2_decree_incident_notification_profile_for(Subject, Profile) :-
    subject_case(Subject, KeysSet, KeysRemoved),
    base_profile(Base),
    set_attributes(Base, KeysSet, WithSet),
    remove_attributes(WithSet, KeysRemoved, Profile).

set_attributes(Profile, [], Profile).
set_attributes(Profile, [Key - Value|Pairs], Result) :-
    set_attribute(Profile, Key, Value, Next),
    set_attributes(Next, Pairs, Result).

set_attribute([], Key, Value, [attribute(Key, Value)]).
set_attribute([attribute(ElementKey, _)|Elements], Key, Value, [attribute(Key, Value)|Elements]) :-
    ElementKey == Key.
set_attribute([attribute(ElementKey, ElementValue)|Elements], Key, Value, [attribute(ElementKey, ElementValue)|Rest]) :-
    ElementKey \== Key,
    set_attribute(Elements, Key, Value, Rest).

remove_attributes(Profile, [], Profile).
remove_attributes(Profile, [Key|Keys], Result) :-
    remove_attribute(Profile, Key, Next),
    remove_attributes(Next, Keys, Result).

remove_attribute([], _, []).
remove_attribute([attribute(ElementKey, _)|Elements], Key, Elements) :-
    ElementKey == Key.
remove_attribute([attribute(ElementKey, ElementValue)|Elements], Key, [attribute(ElementKey, ElementValue)|Rest]) :-
    ElementKey \== Key,
    remove_attribute(Elements, Key, Rest).

nis2_decree_incident_notification_assess(Subject, Result) :-
    nis2_decree_incident_notification_profile_for(Subject, Profile),
    decide_nis2_decree_incident_notification(Profile, Result).
