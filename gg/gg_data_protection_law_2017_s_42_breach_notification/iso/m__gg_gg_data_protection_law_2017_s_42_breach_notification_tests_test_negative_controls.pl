% SPDX-License-Identifier: EUPL-1.2
:- module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_gg_data_protection_law_2017_s_42_breach_notification, [gg_data_protection_law_2017_s_42_breach_notification_status_values/1, gg_breach_notifications_due/3, gg_breach_authority_notice_time_and_form/3, gg_breach_authority_notice_content/3, gg_breach_authority_notice_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_fixtures, [gg_data_protection_law_2017_s_42_breach_notification_profile_for/2]).

notifications_result(Subject, Result) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile),
    gg_breach_notifications_due(Profile, Result, _).

notice_result(Subject, Result) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile),
    gg_breach_authority_notice_time_and_form(Profile, Result, _).

content_result(Subject, Result) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile),
    gg_breach_authority_notice_content(Profile, Result, _).

test(the_status_table_has_a_near_miss_atom) :-
    gg_data_protection_law_2017_s_42_breach_notification_status_values(StatusValues),
    StatusValues = [_, _|_].
test(processor_route_positive) :-
    notifications_result(processor_aware_of_breach, duties_due([processor_notifies_controller])).
test(processor_route_near_miss_answer) :-
    notifications_result(processor_no_breach, none_required).
test(shared_key_false_positive) :-
    notifications_result(shared_key_says_no_breach, not_a_personal_data_breach).
test(shared_key_true_answer) :-
    notifications_result(shared_key_says_breach, duties_due([processor_notifies_controller])).
test(record_only_positive) :-
    notifications_result(controller_unlikely_any_risk, duties_due([controller_keeps_written_record])).
test(record_only_near_miss_answer) :-
    notifications_result(controller_some_risk_no_high_risk, duties_due([controller_notifies_authority, controller_keeps_written_record])).
test(data_subject_notice_positive) :-
    notifications_result(controller_high_risk_no_exception, duties_due([controller_notifies_authority, controller_keeps_written_record, controller_notifies_data_subject])).
test(data_subject_notice_near_miss_answer) :-
    notifications_result(controller_high_risk_protected_data, duties_due([controller_notifies_authority, controller_keeps_written_record])).
test(published_notice_positive) :-
    notifications_result(controller_high_risk_disproportionate_effort, duties_due([controller_notifies_authority, controller_keeps_written_record, controller_publishes_notice_or_equivalent_step])).
test(risk_referral_positive) :-
    notifications_result(controller_risk_unclear, needs_legal_review(open_textured(breach_unlikely_to_result_in_any_risk_to_significant_interests, cite(gg_dp_law_2017_s_42_p_5)), [inputs_relied_on([breach_unlikely_to_result_in_any_risk_to_significant_interests - unsure])])).
test(risk_referral_near_miss_answer) :-
    notifications_result(controller_risk_not_stated, indeterminate([breach_unlikely_to_result_in_any_risk_to_significant_interests])).
test(shared_key_unsure_positive) :-
    notifications_result(shared_key_unsure_facts_complete, needs_legal_review(open_textured(personal_data_breach_occurred, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach_occurred - unsure])])).
test(shared_key_unsure_near_miss_answer) :-
    notifications_result(shared_key_unsure_fact_missing, indeterminate([breach_unlikely_to_result_in_any_risk_to_significant_interests])).
test(within_72_hours_positive) :-
    notice_result(notice_at_72_hours, notice_requirements_met(within_72_hours)).
test(within_72_hours_near_miss_answer) :-
    notice_result(notice_at_73_hours_practicable, notice_requirements_not_met([later_than_72_hours_although_practicable])).
test(late_not_practicable_positive) :-
    notice_result(notice_at_73_hours_not_practicable, notice_requirements_met(later_than_72_hours_not_practicable)).
test(content_complete_positive) :-
    content_result(notice_at_72_hours, complete).
test(content_complete_near_miss_answer) :-
    content_result(notice_at_73_hours_practicable, missing_item(item_e_reasons_for_delay)).
test(content_late_with_reasons_is_complete) :-
    content_result(notice_at_73_hours_not_practicable, complete).
test(missing_contact_point_positive) :-
    content_result(notice_missing_contact_point, missing_item(item_b_contact_point)).
test(hours_upper_bound_positive) :-
    notice_result(notice_hours_at_upper_bound, notice_requirements_met(later_than_72_hours_not_practicable)).
test(hours_upper_bound_near_miss_answer) :-
    notice_result(notice_hours_above_upper_bound, input_problems([wrong_type(hours_from_awareness_to_notification)])).
test(unknown_key_positive) :-
    notifications_result(profile_with_unknown_key, input_problems([unknown_key(breach_severity)])).
test(own_end_of_the_last_hour_positive) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 1), 23, period_end(date(2026, 12, 4), 24)).
test(other_end_of_the_last_hour_answer) :-
    notification_period_end_other_reading(date(2026, 12, 1), 23, drafters_reading(start_of_hour), period_end(date(2026, 12, 4), 23)).
test(date_range_positive) :-
    gg_breach_authority_notice_period_end(date(9999, 12, 28), 5, period_end(date(9999, 12, 31), 6)).
test(date_range_near_miss_answer) :-
    gg_breach_authority_notice_period_end(date(9999, 12, 29), 5, input_problems([wrong_type(awareness_date)])).

test(processor_route_near_miss_has_no_duty, fail) :-
    notifications_result(processor_no_breach, duties_due([processor_notifies_controller])).
test(shared_key_true_is_not_a_cut, fail) :-
    notifications_result(shared_key_says_breach, not_a_personal_data_breach).
test(record_only_near_miss_has_more_duties, fail) :-
    notifications_result(controller_some_risk_no_high_risk, duties_due([controller_keeps_written_record])).
test(data_subject_notice_near_miss_protected_data, fail) :-
    notifications_result(controller_high_risk_protected_data, duties_due([controller_notifies_authority, controller_keeps_written_record, controller_notifies_data_subject])).
test(published_notice_near_miss_no_effort, fail) :-
    notifications_result(controller_high_risk_no_exception, duties_due([controller_notifies_authority, controller_keeps_written_record, controller_publishes_notice_or_equivalent_step])).
test(risk_referral_near_miss_is_not_referred, fail) :-
    notifications_result(controller_risk_not_stated, needs_legal_review(_, _)).
test(shared_key_unsure_near_miss_is_not_referred, fail) :-
    notifications_result(shared_key_unsure_fact_missing, needs_legal_review(_, _)).
test(within_72_hours_near_miss_at_73, fail) :-
    notice_result(notice_at_73_hours_practicable, notice_requirements_met(_)).
test(late_not_practicable_near_miss_practicable, fail) :-
    notice_result(notice_at_73_hours_practicable, notice_requirements_met(later_than_72_hours_not_practicable)).
test(content_complete_near_miss_late, fail) :-
    content_result(notice_at_73_hours_practicable, complete).
test(missing_contact_point_is_not_complete, fail) :-
    content_result(notice_missing_contact_point, complete).
test(hours_upper_bound_near_miss_is_refused, fail) :-
    notice_result(notice_hours_above_upper_bound, notice_requirements_met(_)).
test(unknown_key_gets_no_duty, fail) :-
    notifications_result(profile_with_unknown_key, duties_due(_)).
test(other_end_of_the_last_hour_is_earlier, fail) :-
    notification_period_end_other_reading(date(2026, 12, 1), 23, _, period_end(date(2026, 12, 4), 24)).
test(date_range_near_miss_gives_no_end, fail) :-
    gg_breach_authority_notice_period_end(date(9999, 12, 29), 5, period_end(_, _)).

cp_test_names([the_status_table_has_a_near_miss_atom, processor_route_positive, processor_route_near_miss_answer, shared_key_false_positive, shared_key_true_answer, record_only_positive, record_only_near_miss_answer, data_subject_notice_positive, data_subject_notice_near_miss_answer, published_notice_positive, risk_referral_positive, risk_referral_near_miss_answer, shared_key_unsure_positive, shared_key_unsure_near_miss_answer, within_72_hours_positive, within_72_hours_near_miss_answer, late_not_practicable_positive, content_complete_positive, content_complete_near_miss_answer, content_late_with_reasons_is_complete, missing_contact_point_positive, hours_upper_bound_positive, hours_upper_bound_near_miss_answer, unknown_key_positive, own_end_of_the_last_hour_positive, other_end_of_the_last_hour_answer, date_range_positive, date_range_near_miss_answer]).
cp_test_fail_names([processor_route_near_miss_has_no_duty, shared_key_true_is_not_a_cut, record_only_near_miss_has_more_duties, data_subject_notice_near_miss_protected_data, published_notice_near_miss_no_effort, risk_referral_near_miss_is_not_referred, shared_key_unsure_near_miss_is_not_referred, within_72_hours_near_miss_at_73, late_not_practicable_near_miss_practicable, content_complete_near_miss_late, missing_contact_point_is_not_complete, hours_upper_bound_near_miss_is_refused, unknown_key_gets_no_duty, other_end_of_the_last_hour_is_earlier, date_range_near_miss_gives_no_end]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
