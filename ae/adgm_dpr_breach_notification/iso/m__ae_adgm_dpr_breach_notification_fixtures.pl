% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_adgm_dpr_breach_notification_fixtures, [adgm_dpr_breach_notification_subject/1, adgm_dpr_breach_notification_profile_for/2, adgm_dpr_breach_notification_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_adgm_dpr_breach_notification_adgm_dpr_breach_notification, [decide_adgm_dpr_breach_notification/2]).

adgm_dpr_breach_notification_subject(processor_in_scope).
adgm_dpr_breach_notification_subject(processor_breach_unsure).
adgm_dpr_breach_notification_subject(no_breach_in_scope).
adgm_dpr_breach_notification_subject(no_breach_scope_unsure).
adgm_dpr_breach_notification_subject(outside_material_scope).
adgm_dpr_breach_notification_subject(outside_personal_household).
adgm_dpr_breach_notification_subject(outside_establishment).
adgm_dpr_breach_notification_subject(establishment_key_absent).
adgm_dpr_breach_notification_subject(controller_risk_unlikely).
adgm_dpr_breach_notification_subject(controller_risk_absent).
adgm_dpr_breach_notification_subject(controller_risk_unsure).
adgm_dpr_breach_notification_subject(controller_no_high_risk).
adgm_dpr_breach_notification_subject(controller_high_risk_communicates).
adgm_dpr_breach_notification_subject(controller_high_risk_public_communication).
adgm_dpr_breach_notification_subject(controller_high_risk_encrypted).
adgm_dpr_breach_notification_subject(controller_high_risk_effort_unsure).
adgm_dpr_breach_notification_subject(timing_within_72_hours).
adgm_dpr_breach_notification_subject(timing_73_hours_no_reasons).
adgm_dpr_breach_notification_subject(timing_73_hours_with_reasons).
adgm_dpr_breach_notification_subject(timing_73_hours_although_feasible).
adgm_dpr_breach_notification_subject(content_missing_item_d).
adgm_dpr_breach_notification_subject(hours_at_added_maximum).
adgm_dpr_breach_notification_subject(hours_above_added_maximum).
adgm_dpr_breach_notification_subject(unknown_key_profile).

in_scope_profile([attribute(processing_within_material_scope, true), attribute(processing_for_personal_household_or_criminal_law_purposes, false), attribute(processing_in_context_of_adgm_establishment, true), attribute(personal_data_breach, true)]).

controller_profile(ExtraAttributes, Profile) :-
    in_scope_profile(ScopeProfile),
    append(ScopeProfile, [attribute(actor_role, controller)|ExtraAttributes], Profile).

controller_no_high_risk_profile(ExtraAttributes, Profile) :-
    controller_profile([attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, false)|ExtraAttributes], Profile).

high_risk_attributes(Protection, Subsequent, Effort, [attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, true), attribute(protection_measures_applied_to_affected_data, Protection), attribute(subsequent_measures_make_high_risk_unlikely, Subsequent), attribute(communication_involves_disproportionate_effort, Effort)]).

adgm_dpr_breach_notification_profile_for(processor_in_scope, Profile) :-
    in_scope_profile(ScopeProfile),
    append(ScopeProfile, [attribute(actor_role, processor)], Profile).
adgm_dpr_breach_notification_profile_for(processor_breach_unsure, [attribute(processing_within_material_scope, true), attribute(processing_for_personal_household_or_criminal_law_purposes, false), attribute(processing_in_context_of_adgm_establishment, true), attribute(personal_data_breach, unsure), attribute(actor_role, processor)]).
adgm_dpr_breach_notification_profile_for(no_breach_in_scope, [attribute(processing_within_material_scope, true), attribute(processing_for_personal_household_or_criminal_law_purposes, false), attribute(processing_in_context_of_adgm_establishment, true), attribute(personal_data_breach, false)]).
adgm_dpr_breach_notification_profile_for(no_breach_scope_unsure, [attribute(processing_within_material_scope, unsure), attribute(processing_for_personal_household_or_criminal_law_purposes, false), attribute(processing_in_context_of_adgm_establishment, true), attribute(personal_data_breach, false)]).
adgm_dpr_breach_notification_profile_for(outside_material_scope, [attribute(processing_within_material_scope, false), attribute(personal_data_breach, true), attribute(actor_role, controller)]).
adgm_dpr_breach_notification_profile_for(outside_personal_household, [attribute(processing_within_material_scope, true), attribute(processing_for_personal_household_or_criminal_law_purposes, true), attribute(personal_data_breach, true)]).
adgm_dpr_breach_notification_profile_for(outside_establishment, [attribute(processing_within_material_scope, true), attribute(processing_for_personal_household_or_criminal_law_purposes, false), attribute(processing_in_context_of_adgm_establishment, false), attribute(personal_data_breach, true)]).
adgm_dpr_breach_notification_profile_for(establishment_key_absent, [attribute(processing_within_material_scope, true), attribute(processing_for_personal_household_or_criminal_law_purposes, false), attribute(personal_data_breach, true)]).
adgm_dpr_breach_notification_profile_for(controller_risk_unlikely, Profile) :-
    controller_profile([attribute(breach_unlikely_to_result_in_risk, true)], Profile).
adgm_dpr_breach_notification_profile_for(controller_risk_absent, Profile) :-
    controller_profile([], Profile).
adgm_dpr_breach_notification_profile_for(controller_risk_unsure, Profile) :-
    controller_profile([attribute(breach_unlikely_to_result_in_risk, unsure), attribute(breach_likely_to_result_in_high_risk, false)], Profile).
adgm_dpr_breach_notification_profile_for(controller_no_high_risk, Profile) :-
    controller_no_high_risk_profile([], Profile).
adgm_dpr_breach_notification_profile_for(controller_high_risk_communicates, Profile) :-
    high_risk_attributes(false, false, false, Attributes),
    controller_profile(Attributes, Profile).
adgm_dpr_breach_notification_profile_for(controller_high_risk_public_communication, Profile) :-
    high_risk_attributes(false, false, true, Attributes),
    controller_profile(Attributes, Profile).
adgm_dpr_breach_notification_profile_for(controller_high_risk_encrypted, Profile) :-
    high_risk_attributes(true, false, false, Attributes),
    controller_profile(Attributes, Profile).
adgm_dpr_breach_notification_profile_for(controller_high_risk_effort_unsure, Profile) :-
    high_risk_attributes(false, false, unsure, Attributes),
    controller_profile(Attributes, Profile).
adgm_dpr_breach_notification_profile_for(timing_within_72_hours, Profile) :-
    controller_no_high_risk_profile([attribute(notified_without_undue_delay, true), attribute(hours_from_awareness_to_notification, 72), attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures, true)], Profile).
adgm_dpr_breach_notification_profile_for(timing_73_hours_no_reasons, Profile) :-
    controller_no_high_risk_profile([attribute(notified_without_undue_delay, true), attribute(hours_from_awareness_to_notification, 73), attribute(notification_within_72_hours_feasible, false), attribute(notification_accompanied_by_reasons_for_delay, false)], Profile).
adgm_dpr_breach_notification_profile_for(timing_73_hours_with_reasons, Profile) :-
    controller_no_high_risk_profile([attribute(notified_without_undue_delay, true), attribute(hours_from_awareness_to_notification, 73), attribute(notification_within_72_hours_feasible, false), attribute(notification_accompanied_by_reasons_for_delay, true)], Profile).
adgm_dpr_breach_notification_profile_for(timing_73_hours_although_feasible, Profile) :-
    controller_no_high_risk_profile([attribute(notified_without_undue_delay, true), attribute(hours_from_awareness_to_notification, 73), attribute(notification_within_72_hours_feasible, true), attribute(notification_accompanied_by_reasons_for_delay, true)], Profile).
adgm_dpr_breach_notification_profile_for(content_missing_item_d, Profile) :-
    controller_no_high_risk_profile([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures, false)], Profile).
adgm_dpr_breach_notification_profile_for(hours_at_added_maximum, Profile) :-
    controller_no_high_risk_profile([attribute(notified_without_undue_delay, true), attribute(hours_from_awareness_to_notification, 100000)], Profile).
adgm_dpr_breach_notification_profile_for(hours_above_added_maximum, Profile) :-
    controller_no_high_risk_profile([attribute(notified_without_undue_delay, true), attribute(hours_from_awareness_to_notification, 100001)], Profile).
adgm_dpr_breach_notification_profile_for(unknown_key_profile, Profile) :-
    controller_no_high_risk_profile([attribute(favourite_colour, blue)], Profile).

adgm_dpr_breach_notification_assess(Subject, Result) :-
    adgm_dpr_breach_notification_profile_for(Subject, Profile),
    decide_adgm_dpr_breach_notification(Profile, Result).

test(every_subject_has_one_profile) :-
    findall(Subject, adgm_dpr_breach_notification_subject(Subject), Subjects),
    findall(Subject, adgm_dpr_breach_notification_profile_for(Subject, _), ProfiledSubjects),
    Subjects == ProfiledSubjects.
test(the_processor_subject_has_a_duty) :-
    adgm_dpr_breach_notification_assess(processor_in_scope, adgm_dpr_breach_notification_verdict(notification_duties_due, _)).

test(the_processor_subject_is_not_without_duty, fail) :-
    adgm_dpr_breach_notification_assess(processor_in_scope, adgm_dpr_breach_notification_verdict(no_duty, _)).
