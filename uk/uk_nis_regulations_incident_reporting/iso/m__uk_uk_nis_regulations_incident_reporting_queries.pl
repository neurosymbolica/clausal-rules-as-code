% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_nis_regulations_incident_reporting_queries, [uk_nis_regulations_incident_reporting_profile_keys/1, uk_nis_regulations_incident_reporting_what_if/4, uk_nis_regulations_incident_reporting_deadline/4, significant/0, not_significant/0, on_time/0, all_requirements_met/0, start_of_hour/0, unsure/0, incident_notification/0, operator_of_essential_services/0, relevant_digital_service_provider/0, entity_class/0, significant_impact_on_continuity_of_essential_service/0, substantial_impact_on_provision_of_digital_service/0, digital_service_provider_has_information_to_assess_impact/0, operator_notification_without_undue_delay/0, provider_notification_without_undue_delay/0, notification_made_in_writing/0, notification_gives_name_and_services/0, notification_gives_time_incident_occurred/0, notification_gives_duration_of_incident/0, notification_gives_nature_and_impact_of_incident/0, notification_gives_cross_border_impact_information/0, notification_gives_other_helpful_information/0, notification_in_form_and_manner_determined_by_competent_authority/0, notification_sufficient_to_determine_cross_border_significance/0, indeterminate/1, needs_legal_review/2, open_textured/2, input_problems/1, step_due/4, late/1, requirements_not_met/1, period_end/2, drafters_reading/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_hof, [exclude/3]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_kernel, [uk_nis_regulations_incident_reporting_input_problems/2]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_citations, [implements/1]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_uk_nis_regulations_incident_reporting, [uk_nis_regulations_incident_reporting_status/2, incident_reporting_steps/2, incident_notification_period_end/3]).

uk_nis_regulations_incident_reporting_profile_keys([entity_class, significant_impact_on_continuity_of_essential_service, substantial_impact_on_provision_of_digital_service, digital_service_provider_has_information_to_assess_impact, operator_notification_without_undue_delay, provider_notification_without_undue_delay, notification_made_in_writing, notification_gives_name_and_services, notification_gives_time_incident_occurred, notification_gives_duration_of_incident, notification_gives_nature_and_impact_of_incident, notification_gives_cross_border_impact_information, notification_gives_other_helpful_information, notification_in_form_and_manner_determined_by_competent_authority, notification_sufficient_to_determine_cross_border_significance]).

significant.

not_significant.

on_time.

all_requirements_met.

start_of_hour.

unsure.

incident_notification.

operator_of_essential_services.

relevant_digital_service_provider.

entity_class.

significant_impact_on_continuity_of_essential_service.

substantial_impact_on_provision_of_digital_service.

digital_service_provider_has_information_to_assess_impact.

operator_notification_without_undue_delay.

provider_notification_without_undue_delay.

notification_made_in_writing.

notification_gives_name_and_services.

notification_gives_time_incident_occurred.

notification_gives_duration_of_incident.

notification_gives_nature_and_impact_of_incident.

notification_gives_cross_border_impact_information.

notification_gives_other_helpful_information.

notification_in_form_and_manner_determined_by_competent_authority.

notification_sufficient_to_determine_cross_border_significance.

indeterminate([_MissingKey]).

needs_legal_review(open_textured(_Key, cite(_Citation)), [inputs_relied_on(_Pairs)|_Provenance]).

open_textured(_Key, cite(_Citation)).

input_problems([_Problem|_OtherProblems]).

step_due(incident_notification, _Recipient, hours_after_awareness(_LimitHours), cite(_Citation)).

late(hour_limit).
late(without_undue_delay).

requirements_not_met([_Item|_Items]).

period_end(date(_Year, _Month, _DayOfMonth), _EndHour).

drafters_reading(start_of_hour).

uk_nis_regulations_incident_reporting_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    profile_with_value(Profile, OverriddenKey, NewValue, Hypothesis),
    uk_nis_regulations_incident_reporting_status(Hypothesis, NewStatus).

profile_with_value(Profile, OverriddenKey, NewValue, Hypothesis) :-
    exclude(attribute_has_key(OverriddenKey), Profile, RemainingAttributes),
    append(RemainingAttributes, [attribute(OverriddenKey, NewValue)], Hypothesis).

attribute_has_key(OverriddenKey, attribute(ElementKey, _)) :-
    ElementKey == OverriddenKey.

uk_nis_regulations_incident_reporting_deadline(Profile, AwarenessDate, AwarenessHour, Deadline) :-
    incident_reporting_steps(Profile, Steps),
    incident_notification_period_end(AwarenessDate, AwarenessHour, PeriodEnd),
    deadline_answer(Steps, PeriodEnd, Deadline).

deadline_answer(input_problems(ProfileProblems), input_problems(ArgumentProblems), input_problems(Problems)) :-
    append(ProfileProblems, ArgumentProblems, Problems).
deadline_answer(input_problems(ProfileProblems), period_end(_EndDay, _EndHour), input_problems(ProfileProblems)).
deadline_answer([], input_problems(ArgumentProblems), input_problems(ArgumentProblems)).
deadline_answer([_DueStep], input_problems(ArgumentProblems), input_problems(ArgumentProblems)).
deadline_answer(indeterminate(_MissingKeys), input_problems(ArgumentProblems), input_problems(ArgumentProblems)).
deadline_answer(needs_legal_review(_Reason, _Context), input_problems(ArgumentProblems), input_problems(ArgumentProblems)).
deadline_answer([], period_end(_EndDay, _EndHour), no_notification_due).
deadline_answer([step_due(incident_notification, Recipient, _Limit, Citation)], period_end(EndDay, EndHour), notification_deadline(incident_notification, Recipient, period_end(EndDay, EndHour), if_missed(late(hour_limit)), Citation)) :-
    implements(uk_si_2018_506_reg_11_3_b_i),
    implements(uk_si_2018_506_reg_12_6_a).
deadline_answer(indeterminate(MissingKeys), period_end(_EndDay, _EndHour), indeterminate(MissingKeys)).
deadline_answer(needs_legal_review(Reason, Context), period_end(_EndDay, _EndHour), needs_legal_review(Reason, Context)).

test(what_if_flips_an_insignificant_operator_to_due) :-
    findall(Status, uk_nis_regulations_incident_reporting_what_if([attribute(entity_class, operator_of_essential_services), attribute(significant_impact_on_continuity_of_essential_service, false)], significant_impact_on_continuity_of_essential_service, true, Status), Statuses),
    Statuses == [notification_due].
test(deadline_for_a_due_operator_notification) :-
    uk_nis_regulations_incident_reporting_deadline([attribute(entity_class, operator_of_essential_services), attribute(significant_impact_on_continuity_of_essential_service, true)], date(2026, 12, 1), 10, Deadline),
    Deadline == notification_deadline(incident_notification, designated_competent_authority, period_end(date(2026, 12, 4), 11), if_missed(late(hour_limit)), cite(uk_si_2018_506_reg_11_3_b_i)).
test(deadline_when_nothing_is_due) :-
    uk_nis_regulations_incident_reporting_deadline([attribute(entity_class, operator_of_essential_services), attribute(significant_impact_on_continuity_of_essential_service, false)], date(2026, 12, 1), 10, no_notification_due).
test(deadline_problems_profile_first) :-
    uk_nis_regulations_incident_reporting_deadline([attribute(unknown_flag, true)], date(2027, 2, 29), 3, Deadline),
    Deadline == input_problems([unknown_key(unknown_flag), wrong_type(awareness_date)]).
test(root_names_are_defined) :-
    significant,
    on_time,
    start_of_hour,
    entity_class,
    late(hour_limit),
    drafters_reading(start_of_hour).
