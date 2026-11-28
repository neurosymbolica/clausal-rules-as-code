% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [initial_notification_period_end/9, initial_notification_deadline_met/12, intermediate_report_period_end/6, intermediate_report_deadline_met/9, final_report_period_end/4, final_report_deadline_met/7, decide_dora_incident_report_deadlines/2, dora_incident_report_deadlines_status/2, dora_incident_report_deadlines_status_values/1]).
:- use_module(m__eu_dora_incident_report_deadlines_kernel, [dora_incident_report_deadlines_input_problems/2]).
:- use_module(m__eu_dora_incident_report_deadlines_fixtures, [dora_incident_report_deadlines_profile_for/2]).

profile_named(no_exclusion, [attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])]).
profile_named(holidays_only, [attribute(bank_holidays, [])]).

subject_status(initial_working_day_end, ends).
subject_status(initial_submission_on_the_end, met).
subject_status(initial_submission_one_minute_late, not_met).
subject_status(initial_saturday_end_exclusion_unknown, indeterminate).
subject_status(initial_hour_out_of_range, input_problems).
subject_status(intermediate_submission_in_relief, met).
subject_status(intermediate_minute_out_of_range, input_problems).
subject_status(final_submission_holidays_unknown_by_monday_noon, met).
subject_status(final_submission_after_monday_noon, not_met).
subject_status(final_holidays_unknown, indeterminate).

bound_status_holds(Subject) :-
    subject_status(Subject, Status),
    dora_incident_report_deadlines_profile_for(Subject, Case),
    dora_incident_report_deadlines_status(Case, Status).

test(every_bound_status_holds) :-
    findall(Subject, subject_status(Subject, _), Subjects),
    findall(Subject, bound_status_holds(Subject), Holding),
    Holding == Subjects.
test(bound_initial_relief_end_holds) :-
    profile_named(no_exclusion, Profile),
    initial_notification_period_end(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1, ends(period_end(date(2025, 3, 10), 12, 0)), Citations),
    sort(Citations, Sorted),
    Sorted == [cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4)].
test(bound_initial_met_holds) :-
    profile_named(no_exclusion, Profile),
    initial_notification_deadline_met(Profile, date(2025, 3, 3), 10, 0, date(2025, 3, 3), 10, 0, date(2025, 3, 3), 14, 0, met, _).
test(bound_intermediate_end_holds) :-
    profile_named(no_exclusion, Profile),
    intermediate_report_period_end(Profile, date(2025, 3, 3), 10, 0, ends(period_end(date(2025, 3, 6), 10, 0)), _).
test(bound_intermediate_not_met_holds) :-
    profile_named(no_exclusion, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 3, 3), 10, 0, date(2025, 3, 6), 10, 1, not_met, _).
test(bound_final_end_holds) :-
    profile_named(holidays_only, Profile),
    final_report_period_end(Profile, date(2025, 3, 15), ends(period_end(date(2025, 4, 15), 24, 0)), _).
test(bound_final_met_holds_at_the_same_instant) :-
    profile_named(holidays_only, Profile),
    final_report_deadline_met(Profile, date(2025, 3, 15), date(2025, 4, 16), 0, 0, met, _).
test(bound_indeterminate_has_no_citations) :-
    final_report_period_end([], date(2025, 3, 15), indeterminate([bank_holidays]), Citations),
    Citations == [].
test(bound_facade_verdict_holds) :-
    profile_named(holidays_only, Profile),
    decide_dora_incident_report_deadlines(final_report_period_end(Profile, date(2025, 5, 1)), dora_incident_report_deadlines_verdict(ends(period_end(date(2025, 6, 2), 12, 0)), _)).
test(an_unbound_profile_is_one_input_problem) :-
    findall(Result - Citations, final_report_period_end(_, date(2025, 3, 15), Result, Citations), Answers),
    Answers == [input_problems([wrong_type(profile)]) - []].
test(an_atom_profile_is_not_an_attribute_list) :-
    final_report_period_end(foo, date(2025, 3, 15), Result, _),
    Result == input_problems([wrong_type(profile)]).
test(a_partial_profile_is_not_an_attribute_list) :-
    intermediate_report_period_end([attribute(bank_holidays, [])|_], date(2025, 3, 3), 10, 0, Result, _),
    Result == input_problems([wrong_type(profile)]).
test(an_unbound_date_is_wrong_type) :-
    findall(Result, initial_notification_period_end([], _, 10, 0, date(2025, 3, 3), 10, 0, Result, _), Answers),
    Answers == [input_problems([wrong_type(awareness_date)])].
test(a_float_year_is_not_a_date) :-
    final_report_period_end([], date(2024.0, 1, 1), Result, _),
    Result == input_problems([wrong_type(latest_intermediate_report_date)]).
test(a_non_date_term_is_wrong_type) :-
    final_report_period_end([], day(2025, 3, 15), Result, _),
    Result == input_problems([wrong_type(latest_intermediate_report_date)]).
test(a_year_beyond_the_range_is_wrong_type) :-
    final_report_period_end([], date(10000, 1, 1), Result, _),
    Result == input_problems([wrong_type(latest_intermediate_report_date)]).
test(a_negative_hour_is_wrong_type) :-
    intermediate_report_period_end([], date(2025, 3, 3), -1, 0, Result, _),
    Result == input_problems([wrong_type(initial_notification_hour)]).
test(an_atom_minute_is_wrong_type) :-
    intermediate_report_period_end([], date(2025, 3, 3), 10, true, Result, _),
    Result == input_problems([wrong_type(initial_notification_minute)]).
test(every_bad_argument_is_named_once_in_argument_order) :-
    findall(Result, intermediate_report_deadline_met([], foo, 24, 60, _, -1, 1.5, Result, _), Answers),
    Answers == [input_problems([wrong_type(initial_notification_date), wrong_type(initial_notification_hour), wrong_type(initial_notification_minute), wrong_type(intermediate_report_date), wrong_type(intermediate_report_hour), wrong_type(intermediate_report_minute)])].
test(the_final_deadline_arguments_in_order) :-
    final_report_deadline_met([foo], date(2025, 2, 29), date(2025, 3, 1), 23, 60, Result, Citations),
    Result == input_problems([wrong_type(profile), wrong_type(latest_intermediate_report_date), wrong_type(final_report_minute)]),
    Citations == [].
test(an_unbound_key_is_reported_as_itself) :-
    final_report_period_end([attribute(GivenKey, red)], date(2025, 3, 15), Result, _),
    Result == input_problems([unknown_key(GivenKey)]).
test(a_number_key_is_an_unknown_key) :-
    final_report_period_end([attribute(42, red)], date(2025, 3, 15), Result, _),
    Result == input_problems([unknown_key(42)]).
test(an_unknown_key_value_is_never_checked) :-
    dora_incident_report_deadlines_input_problems([attribute(colour, _), attribute(colour, blue)], Problems),
    Problems == [unknown_key(colour)].
test(a_duplicate_key_with_a_bad_value_is_only_duplicate) :-
    dora_incident_report_deadlines_input_problems([attribute(entity_excluded_from_weekend_relief, true), attribute(entity_excluded_from_weekend_relief, maybe)], Problems),
    Problems == [duplicate_key(entity_excluded_from_weekend_relief)].
test(key_problems_follow_the_contract_order) :-
    dora_incident_report_deadlines_input_problems([attribute(bank_holidays, x), attribute(competent_authority_decision_notified, maybe)], Problems),
    Problems == [wrong_type(competent_authority_decision_notified), wrong_type(bank_holidays)].
test(a_holiday_that_does_not_exist_is_wrong_type) :-
    dora_incident_report_deadlines_input_problems([attribute(bank_holidays, [date(2025, 2, 29)])], Problems),
    Problems == [wrong_type(bank_holidays)].
test(an_unbound_fact_value_is_wrong_type_in_a_query) :-
    initial_notification_period_end([attribute(entity_excluded_from_weekend_relief, _)], date(2025, 3, 3), 10, 0, date(2025, 3, 3), 10, 0, Result, _),
    Result == input_problems([wrong_type(entity_excluded_from_weekend_relief)]).

test(every_other_bound_status_is_rejected, fail) :-
    subject_status(Subject, Status),
    dora_incident_report_deadlines_profile_for(Subject, Case),
    dora_incident_report_deadlines_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, Status),
    dora_incident_report_deadlines_status(Case, Other).
test(bound_initial_unrelieved_end_is_rejected, fail) :-
    profile_named(no_exclusion, Profile),
    initial_notification_period_end(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1, ends(period_end(date(2025, 3, 8), 0, 1)), _).
test(bound_initial_not_met_is_rejected_on_the_end, fail) :-
    profile_named(no_exclusion, Profile),
    initial_notification_deadline_met(Profile, date(2025, 3, 3), 10, 0, date(2025, 3, 3), 10, 0, date(2025, 3, 3), 14, 0, not_met, _).
test(an_input_problem_is_never_a_final_answer, fail) :-
    final_report_period_end([], date(2025, 2, 29), ends(_), _).

cp_test_names([every_bound_status_holds, bound_initial_relief_end_holds, bound_initial_met_holds, bound_intermediate_end_holds, bound_intermediate_not_met_holds, bound_final_end_holds, bound_final_met_holds_at_the_same_instant, bound_indeterminate_has_no_citations, bound_facade_verdict_holds, an_unbound_profile_is_one_input_problem, an_atom_profile_is_not_an_attribute_list, a_partial_profile_is_not_an_attribute_list, an_unbound_date_is_wrong_type, a_float_year_is_not_a_date, a_non_date_term_is_wrong_type, a_year_beyond_the_range_is_wrong_type, a_negative_hour_is_wrong_type, an_atom_minute_is_wrong_type, every_bad_argument_is_named_once_in_argument_order, the_final_deadline_arguments_in_order, an_unbound_key_is_reported_as_itself, a_number_key_is_an_unknown_key, an_unknown_key_value_is_never_checked, a_duplicate_key_with_a_bad_value_is_only_duplicate, key_problems_follow_the_contract_order, a_holiday_that_does_not_exist_is_wrong_type, an_unbound_fact_value_is_wrong_type_in_a_query]).
cp_test_fail_names([every_other_bound_status_is_rejected, bound_initial_unrelieved_end_is_rejected, bound_initial_not_met_is_rejected_on_the_end, an_input_problem_is_never_a_final_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
