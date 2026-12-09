% SPDX-License-Identifier: EUPL-1.2
:- module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_gg_data_protection_law_2017_s_42_breach_notification, [gg_data_protection_law_2017_s_42_breach_notification_status/2, gg_data_protection_law_2017_s_42_breach_notification_status_values/1, gg_breach_notifications_due/3, gg_breach_authority_notice_time_and_form/3, gg_breach_authority_notice_content/3, gg_breach_authority_notice_period_end/3, notification_period_end_other_reading/4, notification_position/3, reporting_obligation/3]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_kernel, [gg_data_protection_law_2017_s_42_breach_notification_input_problems/2]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_fixtures, [gg_data_protection_law_2017_s_42_breach_notification_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(processor_aware_of_breach, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_status(Profile, required).
test(processor_duty_with_result_and_citations_bound) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(processor_aware_of_breach, Profile),
    gg_breach_notifications_due(Profile, duties_due([processor_notifies_controller]), [cite(gg_dp_law_2017_s_42_p_1), cite(gg_dp_law_2017_s_42_p_1_a), cite(gg_dp_law_2017_s_42_p_1_b)]).
test(no_breach_with_result_and_citations_bound) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(processor_no_breach, Profile),
    gg_breach_notifications_due(Profile, none_required, [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach), cite(gg_dp_law_2017_s_42_p_1), cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6), cite(gg_dp_law_2017_s_43_p_1)]).
test(reporting_no_breach_cites_no_section_43) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(processor_no_breach, Profile),
    reporting_obligation(Profile, none_required, [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach), cite(gg_dp_law_2017_s_42_p_1), cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6)]).
test(time_and_form_with_result_bound) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_72_hours, Profile),
    gg_breach_authority_notice_time_and_form(Profile, notice_requirements_met(within_72_hours), [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_2_a), cite(gg_dp_law_2017_s_42_p_2_b)]).
test(content_with_result_bound) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_without_contact_point, Profile),
    gg_breach_authority_notice_content(Profile, missing_item(item_b_contact_point), [cite(gg_dp_law_2017_s_42_p_3), cite(gg_dp_law_2017_s_42_p_3_b)]).
test(shared_key_referral_with_result_bound) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(shared_key_unsure_breach, Profile),
    gg_breach_notifications_due(Profile, needs_legal_review(open_textured(personal_data_breach_occurred, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach_occurred - unsure])]), []).
test(an_unbound_profile_is_wrong_type) :-
    gg_breach_notifications_due(_, input_problems([wrong_type(profile)]), []).
test(a_partial_list_is_wrong_type) :-
    gg_breach_notifications_due([attribute(party_role, processor)|_], input_problems([wrong_type(profile)]), []).
test(a_list_with_a_stray_item_is_wrong_type) :-
    reporting_obligation([attribute(party_role, processor), stray], input_problems([wrong_type(profile)]), []).
test(an_unbound_key_is_named_as_given) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(UnboundKey, true)], Problems),
    Problems = [unknown_key(NamedKey)],
    NamedKey == UnboundKey.
test(two_distinct_unbound_keys_are_two_keys) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(FirstKey, true), attribute(SecondKey, true)], Problems),
    Problems = [unknown_key(FirstNamed), unknown_key(SecondNamed)],
    FirstNamed == FirstKey,
    SecondNamed == SecondKey.
test(the_same_unbound_key_twice_is_one_key) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(SameKey, true), attribute(SameKey, false)], Problems),
    Problems = [unknown_key(NamedKey)],
    NamedKey == SameKey.
test(an_unbound_value_is_wrong_type) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(personal_data_breach, _)], [wrong_type(personal_data_breach)]).
test(an_unknown_key_value_is_never_checked) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(colour, _)], [unknown_key(colour)]).
test(a_duplicate_key_is_never_also_wrong_type) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(party_role, nobody), attribute(party_role, controller)], [duplicate_key(party_role)]).
test(problems_follow_the_contract_order_then_unknown_keys) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(zeta, 1), attribute(party_role, nobody), attribute(personal_data_breach, maybe)], [wrong_type(personal_data_breach), wrong_type(party_role), unknown_key(zeta)]).
test(float_hours_are_wrong_type) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(hours_from_awareness_to_notification, 72.0)], [wrong_type(hours_from_awareness_to_notification)]).
test(an_unsure_boolean_is_wrong_type) :-
    gg_breach_authority_notice_content([attribute(notification_gives_contact_point, unsure)], input_problems([wrong_type(notification_gives_contact_point)]), []).
test(a_bad_shared_key_is_wrong_type) :-
    gg_breach_authority_notice_time_and_form([attribute(personal_data_breach_occurred, maybe)], input_problems([wrong_type(personal_data_breach_occurred)]), []).
test(an_input_problem_comes_before_a_false_shared_key) :-
    reporting_obligation([attribute(personal_data_breach_occurred, false), attribute(party_role, unsure)], input_problems([wrong_type(party_role)]), []).
test(unbound_period_arguments_are_both_named) :-
    gg_breach_authority_notice_period_end(_, _, input_problems([wrong_type(awareness_date), wrong_type(awareness_hour)])).
test(a_day_that_does_not_exist_is_wrong_type) :-
    gg_breach_authority_notice_period_end(date(2026, 2, 29), 10, input_problems([wrong_type(awareness_date)])).
test(a_month_out_of_range_is_wrong_type) :-
    gg_breach_authority_notice_period_end(date(2026, 13, 1), 10, input_problems([wrong_type(awareness_date)])).
test(a_float_hour_is_wrong_type) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 1), 10.0, input_problems([wrong_type(awareness_hour)])).
test(hour_24_is_wrong_type) :-
    notification_period_end_other_reading(date(2026, 12, 1), 24, drafters_reading(start_of_hour), input_problems([wrong_type(awareness_hour)])).
test(the_last_day_countable_is_28_december_9999) :-
    gg_breach_authority_notice_period_end(date(9999, 12, 28), 23, period_end(date(9999, 12, 31), 24)).
test(december_31_of_9999_is_refused_for_every_hour) :-
    notification_period_end_other_reading(date(9999, 12, 31), 0, drafters_reading(start_of_hour), input_problems([wrong_type(awareness_date)])).
test(the_reading_is_given_even_for_bad_arguments) :-
    notification_period_end_other_reading(nonsense, nonsense, Reading, _),
    Reading == drafters_reading(start_of_hour).
test(an_unbound_hours_elapsed_is_wrong_type) :-
    notification_position(_, input_problems([wrong_type(hours_elapsed)]), []).
test(negative_hours_elapsed_are_wrong_type) :-
    notification_position(-1, input_problems([wrong_type(hours_elapsed)]), []).
test(float_hours_elapsed_are_wrong_type) :-
    notification_position(72.0, input_problems([wrong_type(hours_elapsed)]), []).
test(an_atom_hours_elapsed_is_wrong_type) :-
    notification_position(seventy_two, input_problems([wrong_type(hours_elapsed)]), []).
test(hours_elapsed_above_the_bound_are_wrong_type) :-
    notification_position(100001, input_problems([wrong_type(hours_elapsed)]), []).
test(hours_elapsed_at_the_bound_are_after) :-
    notification_position(100000, after_72_hours, [cite(gg_dp_law_2017_s_42_p_2_b), cite(gg_dp_law_2017_s_42_p_3_e)]).
test(zero_hours_elapsed_are_within) :-
    notification_position(0, within_72_hours, [cite(gg_dp_law_2017_s_42_p_2_b)]).

test(every_other_bound_status_is_rejected, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(processor_aware_of_breach, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, required),
    gg_data_protection_law_2017_s_42_breach_notification_status(Profile, Other).

cp_test_names([status_holds_with_the_verdict_bound, processor_duty_with_result_and_citations_bound, no_breach_with_result_and_citations_bound, reporting_no_breach_cites_no_section_43, time_and_form_with_result_bound, content_with_result_bound, shared_key_referral_with_result_bound, an_unbound_profile_is_wrong_type, a_partial_list_is_wrong_type, a_list_with_a_stray_item_is_wrong_type, an_unbound_key_is_named_as_given, two_distinct_unbound_keys_are_two_keys, the_same_unbound_key_twice_is_one_key, an_unbound_value_is_wrong_type, an_unknown_key_value_is_never_checked, a_duplicate_key_is_never_also_wrong_type, problems_follow_the_contract_order_then_unknown_keys, float_hours_are_wrong_type, an_unsure_boolean_is_wrong_type, a_bad_shared_key_is_wrong_type, an_input_problem_comes_before_a_false_shared_key, unbound_period_arguments_are_both_named, a_day_that_does_not_exist_is_wrong_type, a_month_out_of_range_is_wrong_type, a_float_hour_is_wrong_type, hour_24_is_wrong_type, the_last_day_countable_is_28_december_9999, december_31_of_9999_is_refused_for_every_hour, the_reading_is_given_even_for_bad_arguments, an_unbound_hours_elapsed_is_wrong_type, negative_hours_elapsed_are_wrong_type, float_hours_elapsed_are_wrong_type, an_atom_hours_elapsed_is_wrong_type, hours_elapsed_above_the_bound_are_wrong_type, hours_elapsed_at_the_bound_are_after, zero_hours_elapsed_are_within]).
cp_test_fail_names([every_other_bound_status_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
