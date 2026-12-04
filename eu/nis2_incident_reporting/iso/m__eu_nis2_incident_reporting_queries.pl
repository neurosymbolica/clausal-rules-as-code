% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_reporting_queries, [nis2_incident_reporting_profile_keys/1, nis2_incident_reporting_what_if/4, significant/0, not_significant/0, on_time/0, severe_operational_disruption_or_financial_loss/0, considerable_damage_to_other_persons/0, trust_service_provider_incident_affects_trust_services/0, incident_ongoing_at_final_report_due/0, early_warning_without_undue_delay/0, incident_notification_without_undue_delay/0, incident_classified_as_significant/0, early_warning/0, incident_notification/0, unsure/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_reporting_kernel, [nis2_incident_reporting_input_problems/2]).
:- use_module(m__eu_nis2_incident_reporting_nis2_incident_reporting, [nis2_incident_reporting_status/2]).

nis2_incident_reporting_profile_keys([severe_operational_disruption_or_financial_loss, considerable_damage_to_other_persons, trust_service_provider_incident_affects_trust_services, incident_ongoing_at_final_report_due, early_warning_without_undue_delay, incident_notification_without_undue_delay, incident_classified_as_significant]).

nis2_incident_reporting_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    nis2_incident_reporting_status(Hypothesis, NewStatus).

override_attribute([], OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)]).
override_attribute([attribute(Key, _)|Attributes], OverriddenKey, NewValue, Hypothesis) :-
    Key == OverriddenKey,
    override_attribute(Attributes, OverriddenKey, NewValue, Hypothesis).
override_attribute([attribute(Key, Value)|Attributes], OverriddenKey, NewValue, [attribute(Key, Value)|Hypothesis]) :-
    Key \== OverriddenKey,
    override_attribute(Attributes, OverriddenKey, NewValue, Hypothesis).

significant.

not_significant.

on_time.

severe_operational_disruption_or_financial_loss.

considerable_damage_to_other_persons.

trust_service_provider_incident_affects_trust_services.

incident_ongoing_at_final_report_due.

early_warning_without_undue_delay.

incident_notification_without_undue_delay.

incident_classified_as_significant.

early_warning.

incident_notification.

unsure.

test(what_if_a_limb_given_true_makes_the_incident_significant) :-
    nis2_incident_reporting_what_if([attribute(severe_operational_disruption_or_financial_loss, false), attribute(considerable_damage_to_other_persons, false)], severe_operational_disruption_or_financial_loss, true, significant).
test(what_if_a_recorded_false_changes_nothing) :-
    nis2_incident_reporting_what_if([attribute(severe_operational_disruption_or_financial_loss, false), attribute(considerable_damage_to_other_persons, false)], incident_classified_as_significant, false, not_significant).
test(what_if_a_recorded_true_settles_significance) :-
    nis2_incident_reporting_what_if([attribute(severe_operational_disruption_or_financial_loss, false), attribute(considerable_damage_to_other_persons, false)], incident_classified_as_significant, true, significant).
test(what_if_yields_one_solution) :-
    findall(Status, nis2_incident_reporting_what_if([attribute(severe_operational_disruption_or_financial_loss, true)], considerable_damage_to_other_persons, true, Status), Statuses),
    Statuses == [significant].
test(the_profile_key_schema_has_seven_keys) :-
    nis2_incident_reporting_profile_keys(Keys),
    length(Keys, 7).
test(the_result_atoms_are_served) :-
    significant,
    not_significant,
    on_time.
test(the_root_atoms_are_served) :-
    early_warning,
    incident_notification,
    unsure,
    incident_classified_as_significant.

test(what_if_a_limb_given_true_is_not_still_not_significant, fail) :-
    nis2_incident_reporting_what_if([attribute(severe_operational_disruption_or_financial_loss, false), attribute(considerable_damage_to_other_persons, false)], severe_operational_disruption_or_financial_loss, true, not_significant).
test(what_if_on_a_profile_that_is_not_a_list_gives_no_answer, fail) :-
    nis2_incident_reporting_what_if(not_an_attribute_list, severe_operational_disruption_or_financial_loss, true, _).
