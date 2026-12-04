% SPDX-License-Identifier: EUPL-1.2
:- module(m__nl_cybersecurity_cbw_incident_reporting_queries, [cbw_incident_reporting_profile_keys/1, cbw_incident_reporting_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_kernel, [cbw_incident_reporting_input_problems/2]).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_cbw_incident_reporting, [cbw_incident_reporting_status/2]).

cbw_incident_reporting_profile_keys([entity_class, within_dutch_scope_under_article_4, public_body_excluded_by_article_5, root_name_server, excluded_from_regulation_2022_2554_by_article_2_4, exempted_by_ministerial_decision_under_article_32, acts_as_open_trust_service_provider, event_is_incident, severe_operational_disruption_or_financial_loss, considerable_damage_to_other_entities, wbni_notification_made_before_article_106, provides_trust_service, incident_affects_trust_service_provision, interim_report_requested, incident_ongoing_when_final_report_due, early_warning_without_delay_or_not_possible_earlier, notification_without_delay_or_not_possible_earlier, incident_may_adversely_affect_service_provision, significant_cyber_threat, recipients_possibly_affected_by_threat, threat_notice_needed, competent_authority_ordered_threat_information, equivalent_sector_specific_union_reporting_act, significance_criteria_not_pinned_apply]).

cbw_incident_reporting_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    cbw_incident_reporting_input_problems(Profile, Problems),
    hypothesis_profile(Problems, Profile, OverriddenKey, NewValue, Hypothesis),
    cbw_incident_reporting_status(Hypothesis, NewStatus).

hypothesis_profile([wrong_type(profile)], Profile, _, _, Profile).
hypothesis_profile(Problems, Profile, OverriddenKey, NewValue, Hypothesis) :-
    dif(Problems, [wrong_type(profile)]),
    entries_without_key(Profile, OverriddenKey, KeptEntries),
    append(KeptEntries, [attribute(OverriddenKey, NewValue)], Hypothesis).

entries_without_key([], _, []).
entries_without_key([attribute(EntryKey, _)|Entries], OverriddenKey, KeptEntries) :-
    EntryKey == OverriddenKey,
    entries_without_key(Entries, OverriddenKey, KeptEntries).
entries_without_key([attribute(EntryKey, EntryValue)|Entries], OverriddenKey, [attribute(EntryKey, EntryValue)|KeptEntries]) :-
    EntryKey \== OverriddenKey,
    entries_without_key(Entries, OverriddenKey, KeptEntries).

test(the_schema_has_twenty_four_keys) :-
    cbw_incident_reporting_profile_keys(Keys),
    length(Keys, 24).
test(what_if_moves_neither_into_class) :-
    cbw_incident_reporting_what_if([attribute(entity_class, neither)], entity_class, essential_entity, facts_missing).
test(what_if_replaces_every_entry_of_the_key) :-
    cbw_incident_reporting_what_if([attribute(entity_class, important_entity), attribute(entity_class, essential_entity)], entity_class, neither, report_not_required).
test(what_if_on_a_non_list_is_rejected) :-
    cbw_incident_reporting_what_if(nonsense, entity_class, neither, input_rejected).
