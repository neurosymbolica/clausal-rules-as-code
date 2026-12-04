% SPDX-License-Identifier: EUPL-1.2
:- module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_gg_data_protection_law_2017_s_42_breach_notification, [gg_data_protection_law_2017_s_42_breach_notification_status/2, gg_data_protection_law_2017_s_42_breach_notification_status_values/1, gg_breach_notifications_due/3, gg_breach_authority_notice_time_and_form/3, gg_breach_authority_notice_content/3, gg_breach_authority_notice_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_fixtures, [gg_data_protection_law_2017_s_42_breach_notification_profile_for/2]).

expected_status(processor_aware_of_breach, notification_duties_arise).
expected_status(processor_no_breach, no_notification_duty).
expected_status(shared_key_says_no_breach, not_a_personal_data_breach).
expected_status(shared_key_says_breach, notification_duties_arise).
expected_status(controller_unlikely_any_risk, notification_duties_arise).
expected_status(controller_some_risk_no_high_risk, notification_duties_arise).
expected_status(controller_high_risk_no_exception, notification_duties_arise).
expected_status(controller_high_risk_protected_data, notification_duties_arise).
expected_status(controller_high_risk_disproportionate_effort, notification_duties_arise).
expected_status(controller_risk_unclear, referred_to_lawyer).
expected_status(controller_risk_not_stated, facts_missing).
expected_status(shared_key_unsure_facts_complete, referred_to_lawyer).
expected_status(shared_key_unsure_fact_missing, facts_missing).
expected_status(profile_with_unknown_key, input_rejected).
expected_status(notice_at_72_hours, notification_duties_arise).
expected_status(notice_at_73_hours_practicable, notification_duties_arise).
expected_status(notice_at_73_hours_not_practicable, notification_duties_arise).
expected_status(notice_missing_contact_point, notification_duties_arise).
expected_status(notice_hours_at_upper_bound, notification_duties_arise).
expected_status(notice_hours_above_upper_bound, input_rejected).

status_holds_bound(Subject - Status) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_status(Profile, Status).

test(every_subject_holds_its_status_bound) :-
    findall(Subject - Status, expected_status(Subject, Status), Pairs),
    Pairs = [_|_],
    maplist(status_holds_bound, Pairs).
test(the_data_subject_duty_holds_bound) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_high_risk_no_exception, Profile),
    gg_breach_notifications_due(Profile, duties_due([controller_notifies_authority, controller_keeps_written_record, controller_notifies_data_subject]), [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6), cite(gg_dp_law_2017_s_43_p_1)]).
test(the_risk_referral_holds_bound) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_risk_unclear, Profile),
    gg_breach_notifications_due(Profile, needs_legal_review(open_textured(breach_unlikely_to_result_in_any_risk_to_significant_interests, cite(gg_dp_law_2017_s_42_p_5)), [inputs_relied_on([breach_unlikely_to_result_in_any_risk_to_significant_interests - unsure])]), []).
test(the_shared_key_referral_holds_bound) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(shared_key_unsure_facts_complete, Profile),
    gg_breach_notifications_due(Profile, needs_legal_review(open_textured(personal_data_breach_occurred, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach_occurred - unsure])]), []).
test(a_notice_within_72_hours_holds_bound) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_72_hours, Profile),
    gg_breach_authority_notice_time_and_form(Profile, notice_requirements_met(within_72_hours), [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_2_a), cite(gg_dp_law_2017_s_42_p_2_b)]).
test(a_missing_contact_point_holds_bound) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_missing_contact_point, Profile),
    gg_breach_authority_notice_content(Profile, missing_item(item_b_contact_point), [cite(gg_dp_law_2017_s_42_p_3), cite(gg_dp_law_2017_s_42_p_3_b)]).
test(the_shared_key_false_holds_bound_on_every_profile_query) :-
    gg_breach_notifications_due([attribute(personal_data_breach_occurred, false)], not_a_personal_data_breach, [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)]),
    gg_breach_authority_notice_time_and_form([attribute(personal_data_breach_occurred, false)], not_a_personal_data_breach, [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)]),
    gg_breach_authority_notice_content([attribute(personal_data_breach_occurred, false)], not_a_personal_data_breach, [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)]).
test(a_term_that_is_not_a_list_is_wrong_type) :-
    gg_breach_notifications_due(not_a_profile, input_problems([wrong_type(profile)]), []).
test(an_unbound_profile_is_wrong_type) :-
    gg_breach_authority_notice_time_and_form(_, input_problems([wrong_type(profile)]), []).
test(a_list_with_a_stray_element_is_wrong_type) :-
    gg_breach_authority_notice_content([attribute(party_role, controller), stray], input_problems([wrong_type(profile)]), []).
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    gg_breach_notifications_due([attribute(party_role, _)], input_problems([wrong_type(party_role)]), []).
test(a_repeated_key_is_a_duplicate_only) :-
    gg_breach_notifications_due([attribute(party_role, controller), attribute(party_role, controller)], input_problems([duplicate_key(party_role)]), []).
test(an_unbound_key_is_named_as_given) :-
    gg_breach_notifications_due([attribute(UnnamedKey, true)], Result, Citations),
    Result == input_problems([unknown_key(UnnamedKey)]),
    Citations == [].
test(problems_come_in_contract_order_then_unknown_keys) :-
    gg_breach_notifications_due([attribute(colour, 1), attribute(party_role, banana), attribute(personal_data_breach, maybe)], input_problems([wrong_type(personal_data_breach), wrong_type(party_role), unknown_key(colour)]), []).
test(unsure_on_a_boolean_key_is_wrong_type) :-
    gg_breach_authority_notice_content([attribute(notification_describes_nature_of_breach, unsure)], input_problems([wrong_type(notification_describes_nature_of_breach)]), []).
test(float_hours_are_wrong_type) :-
    gg_breach_authority_notice_time_and_form([attribute(hours_from_awareness_to_notification, 72.0)], input_problems([wrong_type(hours_from_awareness_to_notification)]), []).
test(an_atom_date_is_wrong_type) :-
    gg_breach_authority_notice_period_end('2026-12-01', 10, input_problems([wrong_type(awareness_date)])).
test(a_float_hour_is_wrong_type) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 1), 10.0, input_problems([wrong_type(awareness_hour)])).
test(a_month_out_of_range_is_wrong_type) :-
    notification_period_end_other_reading(date(2026, 13, 1), 10, drafters_reading(start_of_hour), input_problems([wrong_type(awareness_date)])).
test(an_unbound_date_is_wrong_type) :-
    notification_period_end_other_reading(_, 10, drafters_reading(start_of_hour), input_problems([wrong_type(awareness_date)])).
test(the_own_end_holds_bound) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 1), 10, period_end(date(2026, 12, 4), 11)).

test(no_subject_holds_another_bound_status, fail) :-
    expected_status(Subject, Status),
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_status_values(StatusValues),
    member(OtherStatus, StatusValues),
    dif(OtherStatus, Status),
    gg_data_protection_law_2017_s_42_breach_notification_status(Profile, OtherStatus).
test(a_notice_within_72_hours_is_not_late_bound, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_72_hours, Profile),
    gg_breach_authority_notice_time_and_form(Profile, notice_requirements_met(later_than_72_hours_not_practicable), _).
test(the_own_end_is_not_the_start_of_hour_end, fail) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 1), 10, period_end(date(2026, 12, 4), 10)).

cp_test_names([every_subject_holds_its_status_bound, the_data_subject_duty_holds_bound, the_risk_referral_holds_bound, the_shared_key_referral_holds_bound, a_notice_within_72_hours_holds_bound, a_missing_contact_point_holds_bound, the_shared_key_false_holds_bound_on_every_profile_query, a_term_that_is_not_a_list_is_wrong_type, an_unbound_profile_is_wrong_type, a_list_with_a_stray_element_is_wrong_type, an_unbound_value_of_a_contract_key_is_wrong_type, a_repeated_key_is_a_duplicate_only, an_unbound_key_is_named_as_given, problems_come_in_contract_order_then_unknown_keys, unsure_on_a_boolean_key_is_wrong_type, float_hours_are_wrong_type, an_atom_date_is_wrong_type, a_float_hour_is_wrong_type, a_month_out_of_range_is_wrong_type, an_unbound_date_is_wrong_type, the_own_end_holds_bound]).
cp_test_fail_names([no_subject_holds_another_bound_status, a_notice_within_72_hours_is_not_late_bound, the_own_end_is_not_the_start_of_hour_end]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
