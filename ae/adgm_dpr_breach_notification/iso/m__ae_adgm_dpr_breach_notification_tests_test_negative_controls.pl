% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_adgm_dpr_breach_notification_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_adgm_dpr_breach_notification_adgm_dpr_breach_notification, [adgm_dpr_breach_notification_status/2, adgm_dpr_breach_notification_status_values/1, adgm_breach_notifications_due/3, adgm_breach_commissioner_timing/3, adgm_breach_notice_content/3, adgm_breach_commissioner_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__ae_adgm_dpr_breach_notification_fixtures, [adgm_dpr_breach_notification_profile_for/2]).

status_of(Subject, Status) :-
    adgm_dpr_breach_notification_profile_for(Subject, Profile),
    adgm_dpr_breach_notification_status(Profile, Status).

duties_of(Subject, Result) :-
    adgm_dpr_breach_notification_profile_for(Subject, Profile),
    adgm_breach_notifications_due(Profile, Result, _).

timing_of(Subject, Result) :-
    adgm_dpr_breach_notification_profile_for(Subject, Profile),
    adgm_breach_commissioner_timing(Profile, Result, _).

content_of(Subject, Result) :-
    adgm_dpr_breach_notification_profile_for(Subject, Profile),
    adgm_breach_notice_content(Profile, Result, _).

test(the_status_atoms_are_table_atoms) :-
    adgm_dpr_breach_notification_status_values(StatusValues),
    member(notification_duties_due, StatusValues),
    member(referred_to_lawyer, StatusValues),
    member(no_duty, StatusValues),
    member(outside_regulations, StatusValues),
    member(information_missing, StatusValues),
    member(malformed_profile, StatusValues).
test(processor_route_positive) :-
    status_of(processor_in_scope, notification_duties_due).
test(processor_near_miss_unsure_breach) :-
    status_of(processor_breach_unsure, referred_to_lawyer).
test(no_breach_route_positive) :-
    status_of(no_breach_in_scope, no_duty).
test(no_breach_near_miss_unsure_scope) :-
    status_of(no_breach_scope_unsure, referred_to_lawyer).
test(outside_route_positive) :-
    status_of(outside_establishment, outside_regulations).
test(outside_near_miss_key_absent) :-
    status_of(establishment_key_absent, information_missing).
test(risk_unlikely_route_positive) :-
    duties_of(controller_risk_unlikely, duties_due([controller_documents_breach])).
test(risk_unlikely_near_miss_absent) :-
    duties_of(controller_risk_absent, indeterminate([breach_unlikely_to_result_in_risk])).
test(communication_route_positive) :-
    duties_of(controller_high_risk_communicates, duties_due([controller_notifies_commissioner, controller_documents_breach, controller_communicates_to_data_subject])).
test(communication_near_miss_effort) :-
    duties_of(controller_high_risk_public_communication, duties_due([controller_notifies_commissioner, controller_documents_breach, public_communication_instead])).
test(encryption_route_positive) :-
    duties_of(controller_high_risk_encrypted, duties_due([controller_notifies_commissioner, controller_documents_breach])).
test(effort_referral_route_positive) :-
    status_of(controller_high_risk_effort_unsure, referred_to_lawyer).
test(late_with_reasons_route_positive) :-
    timing_of(timing_73_hours_with_reasons, timing_met(later_than_72_hours_with_reasons)).
test(late_with_reasons_near_miss_feasible) :-
    timing_of(timing_73_hours_although_feasible, timing_not_met([later_than_72_hours_although_feasible])).
test(no_reasons_route_positive) :-
    timing_of(timing_73_hours_no_reasons, timing_not_met([no_reasons_for_delay])).
test(within_72_hours_route_positive) :-
    timing_of(timing_within_72_hours, timing_met(within_72_hours)).
test(within_72_hours_near_miss_73) :-
    adgm_breach_commissioner_timing([attribute(notified_without_undue_delay, true), attribute(hours_from_awareness_to_notification, 73)], indeterminate([notification_within_72_hours_feasible]), []).
test(content_route_positive) :-
    content_of(timing_within_72_hours, complete).
test(content_near_miss_item_d) :-
    content_of(content_missing_item_d, missing_item(item_d_measures_taken_or_proposed)).
test(hours_maximum_positive) :-
    status_of(hours_at_added_maximum, notification_duties_due).
test(hours_maximum_near_miss) :-
    status_of(hours_above_added_maximum, malformed_profile).
test(range_end_positive) :-
    adgm_breach_commissioner_period_end(date(9999, 12, 28), 23, period_end(date(9999, 12, 31), 24)).
test(range_end_near_miss) :-
    adgm_breach_commissioner_period_end(date(9999, 12, 29), 0, input_problems([wrong_type(awareness_date)])).
test(other_reading_midnight_positive) :-
    notification_period_end_other_reading(date(2026, 12, 1), 0, drafters_reading(start_of_hour), period_end(date(2026, 12, 3), 24)).
test(other_reading_midnight_near_miss) :-
    notification_period_end_other_reading(date(2026, 12, 1), 1, drafters_reading(start_of_hour), period_end(date(2026, 12, 4), 1)).

test(processor_near_miss_has_no_duty, fail) :-
    status_of(processor_breach_unsure, notification_duties_due).
test(no_breach_near_miss_is_not_no_duty, fail) :-
    status_of(no_breach_scope_unsure, no_duty).
test(outside_near_miss_is_not_outside, fail) :-
    status_of(establishment_key_absent, outside_regulations).
test(risk_unlikely_near_miss_has_no_documentation_only, fail) :-
    duties_of(controller_risk_absent, duties_due([controller_documents_breach])).
test(communication_near_miss_has_no_direct_communication, fail) :-
    duties_of(controller_high_risk_public_communication, duties_due([controller_notifies_commissioner, controller_documents_breach, controller_communicates_to_data_subject])).
test(encryption_near_miss_is_not_without_communication, fail) :-
    duties_of(controller_high_risk_communicates, duties_due([controller_notifies_commissioner, controller_documents_breach])).
test(effort_referral_near_miss_is_not_referred, fail) :-
    status_of(controller_high_risk_public_communication, referred_to_lawyer).
test(late_with_reasons_near_miss_is_not_met, fail) :-
    timing_of(timing_73_hours_although_feasible, timing_met(_)).
test(no_reasons_near_miss_is_not_failed, fail) :-
    timing_of(timing_73_hours_with_reasons, timing_not_met(_)).
test(within_72_hours_near_miss_is_not_within, fail) :-
    adgm_breach_commissioner_timing([attribute(notified_without_undue_delay, true), attribute(hours_from_awareness_to_notification, 73)], timing_met(within_72_hours), _).
test(content_near_miss_is_not_complete, fail) :-
    content_of(content_missing_item_d, complete).
test(hours_maximum_near_miss_has_no_duty, fail) :-
    status_of(hours_above_added_maximum, notification_duties_due).
test(range_end_near_miss_has_no_mark, fail) :-
    adgm_breach_commissioner_period_end(date(9999, 12, 29), 0, period_end(_, _)).
test(other_reading_never_writes_hour_zero, fail) :-
    notification_period_end_other_reading(date(2026, 12, 1), 0, _, period_end(_, 0)).

cp_test_names([the_status_atoms_are_table_atoms, processor_route_positive, processor_near_miss_unsure_breach, no_breach_route_positive, no_breach_near_miss_unsure_scope, outside_route_positive, outside_near_miss_key_absent, risk_unlikely_route_positive, risk_unlikely_near_miss_absent, communication_route_positive, communication_near_miss_effort, encryption_route_positive, effort_referral_route_positive, late_with_reasons_route_positive, late_with_reasons_near_miss_feasible, no_reasons_route_positive, within_72_hours_route_positive, within_72_hours_near_miss_73, content_route_positive, content_near_miss_item_d, hours_maximum_positive, hours_maximum_near_miss, range_end_positive, range_end_near_miss, other_reading_midnight_positive, other_reading_midnight_near_miss]).
cp_test_fail_names([processor_near_miss_has_no_duty, no_breach_near_miss_is_not_no_duty, outside_near_miss_is_not_outside, risk_unlikely_near_miss_has_no_documentation_only, communication_near_miss_has_no_direct_communication, encryption_near_miss_is_not_without_communication, effort_referral_near_miss_is_not_referred, late_with_reasons_near_miss_is_not_met, no_reasons_near_miss_is_not_failed, within_72_hours_near_miss_is_not_within, content_near_miss_is_not_complete, hours_maximum_near_miss_has_no_duty, range_end_near_miss_has_no_mark, other_reading_never_writes_hour_zero]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
