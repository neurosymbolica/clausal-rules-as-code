% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [dora_incident_report_deadlines_status/2, dora_incident_report_deadlines_status_values/1, intermediate_report_period_end/6, initial_notification_deadline_met/12, final_report_period_end/4, notification_period_end_other_reading/7, delay_notice_duty_content/3]).
:- use_module(m__eu_dora_incident_report_deadlines_fixtures, [dora_incident_report_deadlines_subject/1, dora_incident_report_deadlines_request_for/2, dora_incident_report_deadlines_expected_status/2]).

relief_open_profile([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])]).

subject_holds_bound(Subject) :-
    dora_incident_report_deadlines_subject(Subject),
    dora_incident_report_deadlines_request_for(Subject, Request),
    dora_incident_report_deadlines_expected_status(Subject, Expected),
    dora_incident_report_deadlines_status(Request, Expected).

test(every_subject_holds_with_its_expected_result_bound) :-
    findall(Subject, dora_incident_report_deadlines_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    SubjectSet = [_|_],
    findall(Subject, subject_holds_bound(Subject), HeldSubjects),
    sort(HeldSubjects, SubjectSet).
test(a_bound_relieved_end_holds) :-
    relief_open_profile(Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 10, 0, ends(period_end(date(2025, 12, 8), 12, 0)), [cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4)]).
test(a_bound_status_compound_carries_no_citation) :-
    final_report_period_end([], date(2025, 1, 31), indeterminate([bank_holidays]), []).
test(an_unbound_profile_is_wrong_type) :-
    intermediate_report_period_end(_Profile, date(2025, 12, 1), 10, 30, input_problems([wrong_type(profile)]), []).
test(a_partial_list_profile_is_wrong_type) :-
    delay_notice_duty_content([attribute(bank_holidays, [])|_Rest], input_problems([wrong_type(profile)]), []).
test(a_list_with_an_unbound_element_is_wrong_type) :-
    delay_notice_duty_content([attribute(bank_holidays, []), _Element], input_problems([wrong_type(profile)]), []).
test(an_element_that_is_not_an_attribute_is_wrong_type) :-
    delay_notice_duty_content([foo], input_problems([wrong_type(profile)]), []).
test(an_unbound_key_is_named_as_given) :-
    delay_notice_duty_content([attribute(GivenKey, 1)], input_problems([unknown_key(NamedKey)]), []),
    NamedKey == GivenKey.
test(two_distinct_unbound_keys_are_two_unknown_keys) :-
    delay_notice_duty_content([attribute(FirstKey, 1), attribute(SecondKey, 2)], input_problems([unknown_key(FirstNamed), unknown_key(SecondNamed)]), []),
    FirstNamed == FirstKey,
    SecondNamed == SecondKey.
test(the_same_unbound_key_twice_is_one_unknown_key) :-
    findall(Problems, (delay_notice_duty_content([attribute(SameKey, 1), attribute(SameKey, 2)], input_problems(Problems), []), Problems = [unknown_key(NamedKey)], NamedKey == SameKey), Answers),
    Answers = [_].
test(a_number_key_is_an_unknown_key) :-
    delay_notice_duty_content([attribute(42, x)], input_problems([unknown_key(42)]), []).
test(the_value_of_an_unknown_key_is_never_checked) :-
    delay_notice_duty_content([attribute(foo, _AnyValue)], input_problems([unknown_key(foo)]), []).
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    delay_notice_duty_content([attribute(bank_holidays, _Holidays)], input_problems([wrong_type(bank_holidays)]), []).
test(a_fact_key_given_another_atom_is_wrong_type) :-
    delay_notice_duty_content([attribute(entity_excluded_from_weekend_relief, yes)], input_problems([wrong_type(entity_excluded_from_weekend_relief)]), []).
test(a_duplicate_key_is_never_also_wrong_type) :-
    delay_notice_duty_content([attribute(bank_holidays, []), attribute(bank_holidays, wrong)], input_problems([duplicate_key(bank_holidays)]), []).
test(profile_problems_follow_the_contract_order_then_unknown_keys) :-
    delay_notice_duty_content([attribute(zebra, 1), attribute(bank_holidays, wrong), attribute(entity_excluded_from_weekend_relief, maybe)], input_problems([wrong_type(entity_excluded_from_weekend_relief), wrong_type(bank_holidays), unknown_key(zebra)]), []).
test(an_absent_key_is_not_a_problem) :-
    delay_notice_duty_content([], duties(_Duties), [cite(eu_reg_2025_301_art_5_3)]).
test(an_unbound_hour_is_wrong_type) :-
    intermediate_report_period_end([], date(2025, 12, 1), _ClockHour, 30, input_problems([wrong_type(initial_notification_hour)]), []).
test(a_float_hour_is_wrong_type) :-
    intermediate_report_period_end([], date(2025, 12, 1), 5.0, 30, input_problems([wrong_type(initial_notification_hour)]), []).
test(an_atom_hour_is_wrong_type) :-
    intermediate_report_period_end([], date(2025, 12, 1), true, 30, input_problems([wrong_type(initial_notification_hour)]), []).
test(hour_twenty_four_and_minute_sixty_are_wrong_type) :-
    intermediate_report_period_end([], date(2025, 12, 1), 24, 60, input_problems([wrong_type(initial_notification_hour), wrong_type(initial_notification_minute)]), []).
test(a_float_year_is_not_a_date) :-
    final_report_period_end([], date(2024.0, 1, 1), input_problems([wrong_type(latest_intermediate_report_date)]), []).
test(an_unbound_date_is_wrong_type) :-
    final_report_period_end([], _CalendarDate, input_problems([wrong_type(latest_intermediate_report_date)]), []).
test(profile_problems_come_before_argument_problems) :-
    intermediate_report_period_end(not_a_list, date(2025, 12, 1), 24, 0, input_problems([wrong_type(profile), wrong_type(initial_notification_hour)]), []).
test(deadline_arguments_are_named_in_argument_order) :-
    initial_notification_deadline_met([], date(2025, 2, 29), 9, 0, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 13, 60, input_problems([wrong_type(awareness_date), wrong_type(initial_notification_minute)]), []).
test(the_other_reading_keeps_its_reading_on_input_problems) :-
    notification_period_end_other_reading([], date(2025, 12, 1), 10, 60, drafters_reading(start_of_hour), input_problems([wrong_type(initial_notification_minute)]), []).

test(a_bound_saturday_end_is_rejected_when_relieved, fail) :-
    relief_open_profile(Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 10, 0, ends(period_end(date(2025, 12, 6), 10, 0)), _Citations).
test(every_other_bound_status_functor_is_rejected, fail) :-
    dora_incident_report_deadlines_status_values(StatusValues),
    member(OtherFunctor, StatusValues),
    dif(OtherFunctor, ends),
    relief_open_profile(Profile),
    dora_incident_report_deadlines_status(final_report_period_end(Profile, date(2025, 1, 31)), Status),
    functor(Status, OtherFunctor, _Arity).
test(a_status_compound_is_not_bound_with_citations, fail) :-
    final_report_period_end([], date(2025, 1, 31), indeterminate([bank_holidays]), [_|_]).

cp_test_names([every_subject_holds_with_its_expected_result_bound, a_bound_relieved_end_holds, a_bound_status_compound_carries_no_citation, an_unbound_profile_is_wrong_type, a_partial_list_profile_is_wrong_type, a_list_with_an_unbound_element_is_wrong_type, an_element_that_is_not_an_attribute_is_wrong_type, an_unbound_key_is_named_as_given, two_distinct_unbound_keys_are_two_unknown_keys, the_same_unbound_key_twice_is_one_unknown_key, a_number_key_is_an_unknown_key, the_value_of_an_unknown_key_is_never_checked, an_unbound_value_of_a_contract_key_is_wrong_type, a_fact_key_given_another_atom_is_wrong_type, a_duplicate_key_is_never_also_wrong_type, profile_problems_follow_the_contract_order_then_unknown_keys, an_absent_key_is_not_a_problem, an_unbound_hour_is_wrong_type, a_float_hour_is_wrong_type, an_atom_hour_is_wrong_type, hour_twenty_four_and_minute_sixty_are_wrong_type, a_float_year_is_not_a_date, an_unbound_date_is_wrong_type, profile_problems_come_before_argument_problems, deadline_arguments_are_named_in_argument_order, the_other_reading_keeps_its_reading_on_input_problems]).
cp_test_fail_names([a_bound_saturday_end_is_rejected_when_relieved, every_other_bound_status_functor_is_rejected, a_status_compound_is_not_bound_with_citations]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
