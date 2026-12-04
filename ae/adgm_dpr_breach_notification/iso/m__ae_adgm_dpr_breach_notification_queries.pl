% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_adgm_dpr_breach_notification_queries, [adgm_dpr_breach_notification_profile_keys/1, adgm_dpr_breach_notification_what_if/4, none_required/0, processor_notifies_controller/0, controller_notifies_commissioner/0, controller_documents_breach/0, controller_communicates_to_data_subject/0, public_communication_instead/0, within_72_hours/0, later_than_72_hours_with_reasons/0, undue_delay/0, later_than_72_hours_although_feasible/0, no_reasons_for_delay/0, complete/0, item_a_nature_of_breach/0, item_b_contact_point/0, item_c_likely_consequences/0, item_d_measures_taken_or_proposed/0, start_of_hour/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_adgm_dpr_breach_notification_kernel, [adgm_dpr_breach_notification_input_problems/2]).
:- use_module(m__ae_adgm_dpr_breach_notification_adgm_dpr_breach_notification, [adgm_breach_notifications_due/3, adgm_breach_commissioner_timing/3, adgm_breach_notice_content/3, adgm_breach_commissioner_period_end/3, notification_period_end_other_reading/4, adgm_dpr_breach_notification_status/2]).

adgm_dpr_breach_notification_profile_keys([processing_within_material_scope, processing_for_personal_household_or_criminal_law_purposes, processing_in_context_of_adgm_establishment, personal_data_breach, actor_role, breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk, protection_measures_applied_to_affected_data, subsequent_measures_make_high_risk_unlikely, communication_involves_disproportionate_effort, notified_without_undue_delay, hours_from_awareness_to_notification, notification_within_72_hours_feasible, notification_accompanied_by_reasons_for_delay, notification_describes_nature_of_breach, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures]).

none_required.

processor_notifies_controller.

controller_notifies_commissioner.

controller_documents_breach.

controller_communicates_to_data_subject.

public_communication_instead.

within_72_hours.

later_than_72_hours_with_reasons.

undue_delay.

later_than_72_hours_although_feasible.

no_reasons_for_delay.

complete.

item_a_nature_of_breach.

item_b_contact_point.

item_c_likely_consequences.

item_d_measures_taken_or_proposed.

start_of_hour.

adgm_dpr_breach_notification_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    adgm_dpr_breach_notification_input_problems(Profile, Problems),
    what_if_route(Problems, Profile, OverriddenKey, NewValue, NewStatus).

what_if_route([wrong_type(profile)], Profile, _, _, NewStatus) :-
    adgm_dpr_breach_notification_status(Profile, NewStatus).
what_if_route(Problems, Profile, OverriddenKey, NewValue, NewStatus) :-
    dif(Problems, [wrong_type(profile)]),
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    adgm_dpr_breach_notification_status(Hypothesis, NewStatus).

override_attribute([], Key, Value, [attribute(Key, Value)]).
override_attribute([attribute(ElementKey, _)|Elements], Key, Value, [attribute(Key, Value)|Remaining]) :-
    ElementKey == Key,
    drop_attribute(Elements, Key, Remaining).
override_attribute([attribute(ElementKey, ElementValue)|Elements], Key, Value, [attribute(ElementKey, ElementValue)|Overridden]) :-
    dif_identity(ElementKey, Key),
    override_attribute(Elements, Key, Value, Overridden).

drop_attribute([], _, []).
drop_attribute([attribute(ElementKey, _)|Elements], Key, Remaining) :-
    ElementKey == Key,
    drop_attribute(Elements, Key, Remaining).
drop_attribute([attribute(ElementKey, ElementValue)|Elements], Key, [attribute(ElementKey, ElementValue)|Remaining]) :-
    dif_identity(ElementKey, Key),
    drop_attribute(Elements, Key, Remaining).

dif_identity(FirstKey, SecondKey) :-
    compare(Order, FirstKey, SecondKey),
    dif(Order, =).

in_scope_processor_profile([attribute(processing_within_material_scope, true), attribute(processing_for_personal_household_or_criminal_law_purposes, false), attribute(processing_in_context_of_adgm_establishment, true), attribute(personal_data_breach, true), attribute(actor_role, processor)]).

test(the_profile_keys_are_the_eighteen_of_the_contract) :-
    adgm_dpr_breach_notification_profile_keys(Keys),
    length(Keys, 18).
test(what_if_no_breach_gives_no_duty) :-
    in_scope_processor_profile(Profile),
    findall(Status, adgm_dpr_breach_notification_what_if(Profile, personal_data_breach, false, Status), Statuses),
    Statuses == [no_duty].
test(what_if_without_override_keeps_the_duty) :-
    in_scope_processor_profile(Profile),
    adgm_dpr_breach_notification_what_if(Profile, actor_role, processor, notification_duties_due).
test(what_if_adds_an_absent_scope_key) :-
    adgm_dpr_breach_notification_what_if([attribute(processing_within_material_scope, true), attribute(processing_for_personal_household_or_criminal_law_purposes, false)], processing_in_context_of_adgm_establishment, false, outside_regulations).
test(what_if_on_a_term_that_is_not_a_profile_stays_malformed) :-
    findall(Status, adgm_dpr_breach_notification_what_if(not_a_profile, actor_role, controller, Status), Statuses),
    Statuses == [malformed_profile].
test(the_reexported_mark_answers) :-
    adgm_breach_commissioner_period_end(date(2026, 12, 1), 10, period_end(date(2026, 12, 4), 11)).
test(the_result_atoms_are_served) :-
    none_required,
    complete,
    start_of_hour,
    item_d_measures_taken_or_proposed.
test(the_result_constructors_build_terms) :-
    DutiesTerm = duties_due([processor_notifies_controller]),
    functor(DutiesTerm, duties_due, 1),
    EndTerm = period_end(date(2026, 12, 4), 11),
    functor(EndTerm, period_end, 2),
    ReadingTerm = drafters_reading(start_of_hour),
    functor(ReadingTerm, drafters_reading, 1).

test(what_if_no_breach_is_not_a_duty, fail) :-
    in_scope_processor_profile(Profile),
    adgm_dpr_breach_notification_what_if(Profile, personal_data_breach, false, notification_duties_due).
