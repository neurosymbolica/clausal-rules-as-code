% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_nis_regulations_incident_reporting_queries, [uk_nis_regulations_incident_reporting_profile_keys/1, uk_nis_regulations_incident_reporting_what_if/4, entity_class/0, significant_impact_on_continuity_of_essential_service/0, substantial_impact_on_provision_of_digital_service/0, digital_service_provider_has_information_to_assess_impact/0, operator_notification_without_undue_delay/0, provider_notification_without_undue_delay/0, incident_notification/0, operator_of_essential_services/0, relevant_digital_service_provider/0, unsure/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_kernel, [uk_nis_regulations_incident_reporting_input_problems/2]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_uk_nis_regulations_incident_reporting, [uk_nis_regulations_incident_reporting_status/2]).

uk_nis_regulations_incident_reporting_profile_keys([entity_class, significant_impact_on_continuity_of_essential_service, substantial_impact_on_provision_of_digital_service, digital_service_provider_has_information_to_assess_impact, operator_notification_without_undue_delay, provider_notification_without_undue_delay]).

entity_class.

significant_impact_on_continuity_of_essential_service.

substantial_impact_on_provision_of_digital_service.

digital_service_provider_has_information_to_assess_impact.

operator_notification_without_undue_delay.

provider_notification_without_undue_delay.

incident_notification.

operator_of_essential_services.

relevant_digital_service_provider.

unsure.

uk_nis_regulations_incident_reporting_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    attributes_without_key(Profile, OverriddenKey, KeptAttributes),
    append(KeptAttributes, [attribute(OverriddenKey, NewValue)], Hypothesis),
    uk_nis_regulations_incident_reporting_status(Hypothesis, NewStatus).

attributes_without_key([], _, []).
attributes_without_key([attribute(Key, _)|Attributes], OverriddenKey, Kept) :-
    Key == OverriddenKey,
    attributes_without_key(Attributes, OverriddenKey, Kept).
attributes_without_key([attribute(Key, Value)|Attributes], OverriddenKey, [attribute(Key, Value)|Kept]) :-
    Key \== OverriddenKey,
    attributes_without_key(Attributes, OverriddenKey, Kept).

test(the_profile_schema_has_the_six_contract_keys) :-
    uk_nis_regulations_incident_reporting_profile_keys(ProfileKeys),
    length(ProfileKeys, 6).
test(the_profile_schema_starts_with_the_class) :-
    uk_nis_regulations_incident_reporting_profile_keys([entity_class|_]).
test(the_root_atoms_hold) :-
    entity_class,
    incident_notification,
    operator_of_essential_services,
    relevant_digital_service_provider,
    unsure.
test(adding_the_impact_judgement_settles_the_operator) :-
    uk_nis_regulations_incident_reporting_what_if([attribute(entity_class, operator_of_essential_services)], significant_impact_on_continuity_of_essential_service, true, NewStatus),
    NewStatus == significant.
test(overriding_a_present_key_replaces_it) :-
    findall(NewStatus, uk_nis_regulations_incident_reporting_what_if([attribute(entity_class, operator_of_essential_services), attribute(significant_impact_on_continuity_of_essential_service, true)], significant_impact_on_continuity_of_essential_service, false, NewStatus), Answers),
    Answers == [not_significant].
