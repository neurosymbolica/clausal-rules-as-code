% SPDX-License-Identifier: EUPL-1.2
:- module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_gg_data_protection_law_2017_s_42_breach_notification, [gg_data_protection_law_2017_s_42_breach_notification_status/2, gg_data_protection_law_2017_s_42_breach_notification_status_values/1, gg_breach_notifications_due/3, gg_breach_authority_notice_time_and_form/3, gg_breach_authority_notice_content/3, gg_breach_authority_notice_period_end/3, notification_period_end_other_reading/4, notification_position/3, reporting_obligation/3]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_fixtures, [gg_data_protection_law_2017_s_42_breach_notification_profile_for/2]).

test(the_status_table_has_a_near_miss_atom) :-
    gg_data_protection_law_2017_s_42_breach_notification_status_values(StatusValues),
    StatusValues = [_, _|_].
test(processor_aware_of_breach_is_required) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(processor_aware_of_breach, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_status(Profile, required).
test(processor_no_breach_is_not_required) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(processor_no_breach, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_status(Profile, not_required).
test(shared_key_confirms_breach_is_required) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(shared_key_confirms_breach, Profile),
    gg_breach_notifications_due(Profile, duties_due([processor_notifies_controller]), _).
test(shared_key_denies_breach_is_not_a_personal_data_breach) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(shared_key_denies_breach, Profile),
    gg_breach_notifications_due(Profile, not_a_personal_data_breach, [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)]).
test(shared_key_unsure_is_referred) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(shared_key_unsure_breach, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_status(Profile, needs_legal_review).
test(controller_unlikely_any_risk_keeps_record_only) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_unlikely_any_risk, Profile),
    gg_breach_notifications_due(Profile, duties_due([controller_keeps_written_record]), [cite(gg_dp_law_2017_s_42_p_6), cite(gg_dp_law_2017_s_42_p_5)]).
test(controller_some_risk_notifies_authority) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_some_risk_not_high, Profile),
    gg_breach_notifications_due(Profile, duties_due([controller_notifies_authority, controller_keeps_written_record]), _).
test(controller_role_typed_unsure_is_an_input_problem) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_role_typed_unsure, Profile),
    gg_breach_notifications_due(Profile, input_problems([wrong_type(party_role)]), []).
test(controller_high_risk_not_stated_is_asked) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_high_risk_not_stated, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_status(Profile, indeterminate).
test(no_exception_notifies_data_subject) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_high_risk_no_exception, Profile),
    gg_breach_notifications_due(Profile, duties_due([controller_notifies_authority, controller_keeps_written_record, controller_notifies_data_subject]), [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6), cite(gg_dp_law_2017_s_43_p_1)]).
test(encrypted_notifies_authority_and_records) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_high_risk_encrypted, Profile),
    gg_breach_notifications_due(Profile, duties_due([controller_notifies_authority, controller_keeps_written_record]), _).
test(disproportionate_effort_publishes) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_high_risk_disproportionate_effort, Profile),
    gg_breach_notifications_due(Profile, duties_due([controller_notifies_authority, controller_keeps_written_record, controller_publishes_notice_or_equivalent_step]), [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6), cite(gg_dp_law_2017_s_43_p_3), cite(gg_dp_law_2017_s_43_p_3_c), cite(gg_dp_law_2017_s_43_p_5)]).
test(controller_breach_unsure_is_referred) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_breach_unsure, Profile),
    gg_breach_notifications_due(Profile, needs_legal_review(open_textured(personal_data_breach, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach - unsure])]), []).
test(notice_at_72_hours_meets_requirements) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_72_hours, Profile),
    gg_breach_authority_notice_time_and_form(Profile, notice_requirements_met(within_72_hours), _).
test(notice_at_73_hours_practicable_fails) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_73_hours_practicable, Profile),
    gg_breach_authority_notice_time_and_form(Profile, notice_requirements_not_met([later_than_72_hours_although_practicable]), _).
test(notice_at_73_hours_not_practicable_meets_later) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_73_hours_not_practicable, Profile),
    gg_breach_authority_notice_time_and_form(Profile, notice_requirements_met(later_than_72_hours_not_practicable), _).
test(a_notice_not_in_writing_fails) :-
    gg_breach_authority_notice_time_and_form([attribute(notification_given_in_writing, false), attribute(notification_made_as_soon_as_practicable, true), attribute(hours_from_awareness_to_notification, 10)], notice_requirements_not_met([not_in_writing]), _).
test(notice_at_72_hours_is_complete) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_72_hours, Profile),
    gg_breach_authority_notice_content(Profile, complete, _).
test(notice_without_contact_point_misses_item_b) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_without_contact_point, Profile),
    gg_breach_authority_notice_content(Profile, missing_item(item_b_contact_point), _).
test(own_end_is_the_end_of_the_hour) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 1), 10, period_end(date(2026, 12, 4), 11)).
test(other_end_is_the_start_of_the_hour) :-
    notification_period_end_other_reading(date(2026, 12, 1), 10, drafters_reading(start_of_hour), period_end(date(2026, 12, 4), 10)).
test(seventy_two_hours_are_within) :-
    notification_position(72, within_72_hours, [cite(gg_dp_law_2017_s_42_p_2_b)]).
test(seventy_three_hours_are_after) :-
    notification_position(73, after_72_hours, [cite(gg_dp_law_2017_s_42_p_2_b), cite(gg_dp_law_2017_s_42_p_3_e)]).
test(reporting_for_no_exception_is_section_42_only) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_high_risk_no_exception, Profile),
    reporting_obligation(Profile, duties_due([controller_notifies_authority, controller_keeps_written_record]), [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6)]).
test(reporting_unlikely_risk_is_record_only) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_unlikely_any_risk, Profile),
    reporting_obligation(Profile, duties_due([controller_keeps_written_record]), _).
test(reporting_unsure_risk_is_referred) :-
    reporting_obligation([attribute(personal_data_breach, true), attribute(party_role, controller), attribute(breach_unlikely_to_result_in_any_risk_to_significant_interests, unsure)], needs_legal_review(open_textured(breach_unlikely_to_result_in_any_risk_to_significant_interests, cite(gg_dp_law_2017_s_42_p_5)), [inputs_relied_on([breach_unlikely_to_result_in_any_risk_to_significant_interests - unsure])]), []).

test(processor_no_breach_is_never_required, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(processor_no_breach, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_status(Profile, required).
test(shared_key_denies_breach_has_no_duties, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(shared_key_denies_breach, Profile),
    gg_breach_notifications_due(Profile, duties_due(_), _).
test(shared_key_unsure_settles_no_duty, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(shared_key_unsure_breach, Profile),
    gg_breach_notifications_due(Profile, duties_due(_), _).
test(controller_some_risk_is_not_record_only, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_some_risk_not_high, Profile),
    gg_breach_notifications_due(Profile, duties_due([controller_keeps_written_record]), _).
test(controller_role_typed_unsure_is_not_required, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_role_typed_unsure, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_status(Profile, required).
test(controller_high_risk_not_stated_is_not_settled, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_high_risk_not_stated, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_status(Profile, required).
test(encrypted_does_not_notify_data_subject, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_high_risk_encrypted, Profile),
    gg_breach_notifications_due(Profile, duties_due([controller_notifies_authority, controller_keeps_written_record, controller_notifies_data_subject]), _).
test(no_disproportionate_effort_does_not_publish, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_high_risk_no_exception, Profile),
    gg_breach_notifications_due(Profile, duties_due([controller_notifies_authority, controller_keeps_written_record, controller_publishes_notice_or_equivalent_step]), _).
test(controller_breach_confirmed_is_not_referred, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_unlikely_any_risk, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_status(Profile, needs_legal_review).
test(notice_at_73_hours_practicable_is_not_met, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_73_hours_practicable, Profile),
    gg_breach_authority_notice_time_and_form(Profile, notice_requirements_met(_), _).
test(notice_at_73_hours_not_practicable_is_not_within, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_73_hours_not_practicable, Profile),
    gg_breach_authority_notice_time_and_form(Profile, notice_requirements_met(within_72_hours), _).
test(a_notice_in_writing_is_not_failed_for_writing, fail) :-
    gg_breach_authority_notice_time_and_form([attribute(notification_given_in_writing, true), attribute(notification_made_as_soon_as_practicable, true), attribute(hours_from_awareness_to_notification, 10)], notice_requirements_not_met(_), _).
test(notice_without_contact_point_is_not_complete, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_without_contact_point, Profile),
    gg_breach_authority_notice_content(Profile, complete, _).
test(late_notice_without_reasons_is_not_complete, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_73_hours_practicable, Profile),
    gg_breach_authority_notice_content(Profile, complete, _).
test(own_end_is_not_the_start_of_the_hour, fail) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 1), 10, period_end(date(2026, 12, 4), 10)).
test(other_end_is_not_the_own_end, fail) :-
    notification_period_end_other_reading(date(2026, 12, 1), 10, _, period_end(date(2026, 12, 4), 11)).
test(seventy_two_hours_are_not_after, fail) :-
    notification_position(72, after_72_hours, _).
test(seventy_three_hours_are_not_within, fail) :-
    notification_position(73, within_72_hours, _).
test(reporting_never_names_the_data_subject, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_high_risk_no_exception, Profile),
    reporting_obligation(Profile, duties_due([controller_notifies_authority, controller_keeps_written_record, controller_notifies_data_subject]), _).
test(reporting_unlikely_risk_does_not_notify_authority, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_unlikely_any_risk, Profile),
    reporting_obligation(Profile, duties_due([controller_notifies_authority, controller_keeps_written_record]), _).
test(reporting_unsure_risk_gives_no_partial_list, fail) :-
    reporting_obligation([attribute(personal_data_breach, true), attribute(party_role, controller), attribute(breach_unlikely_to_result_in_any_risk_to_significant_interests, unsure)], duties_due(_), _).

cp_test_names([the_status_table_has_a_near_miss_atom, processor_aware_of_breach_is_required, processor_no_breach_is_not_required, shared_key_confirms_breach_is_required, shared_key_denies_breach_is_not_a_personal_data_breach, shared_key_unsure_is_referred, controller_unlikely_any_risk_keeps_record_only, controller_some_risk_notifies_authority, controller_role_typed_unsure_is_an_input_problem, controller_high_risk_not_stated_is_asked, no_exception_notifies_data_subject, encrypted_notifies_authority_and_records, disproportionate_effort_publishes, controller_breach_unsure_is_referred, notice_at_72_hours_meets_requirements, notice_at_73_hours_practicable_fails, notice_at_73_hours_not_practicable_meets_later, a_notice_not_in_writing_fails, notice_at_72_hours_is_complete, notice_without_contact_point_misses_item_b, own_end_is_the_end_of_the_hour, other_end_is_the_start_of_the_hour, seventy_two_hours_are_within, seventy_three_hours_are_after, reporting_for_no_exception_is_section_42_only, reporting_unlikely_risk_is_record_only, reporting_unsure_risk_is_referred]).
cp_test_fail_names([processor_no_breach_is_never_required, shared_key_denies_breach_has_no_duties, shared_key_unsure_settles_no_duty, controller_some_risk_is_not_record_only, controller_role_typed_unsure_is_not_required, controller_high_risk_not_stated_is_not_settled, encrypted_does_not_notify_data_subject, no_disproportionate_effort_does_not_publish, controller_breach_confirmed_is_not_referred, notice_at_73_hours_practicable_is_not_met, notice_at_73_hours_not_practicable_is_not_within, a_notice_in_writing_is_not_failed_for_writing, notice_without_contact_point_is_not_complete, late_notice_without_reasons_is_not_complete, own_end_is_not_the_start_of_the_hour, other_end_is_not_the_own_end, seventy_two_hours_are_not_after, seventy_three_hours_are_not_within, reporting_never_names_the_data_subject, reporting_unlikely_risk_does_not_notify_authority, reporting_unsure_risk_gives_no_partial_list]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
