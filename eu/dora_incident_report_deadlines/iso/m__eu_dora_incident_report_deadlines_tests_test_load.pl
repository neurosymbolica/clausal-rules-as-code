% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_kernel, [dora_incident_report_deadlines_input_problems/2, real_gregorian_date/1, argument_problems/2, add_hours_to_moment/5, moment_not_later_than/4, moment_later_than/4, next_working_day/3, end_rounded_down_to_hour/2]).
:- use_module(m__eu_dora_incident_report_deadlines_citations, [citation/2, implements/1, citation_vocabulary/1]).

test(the_deadline_atoms_are_distinct) :-
    dif(met, not_met).
test(the_duty_atoms_are_distinct) :-
    dif(inform_competent_authority_of_inability, explain_reasons_for_delay).
test(the_status_compounds_are_distinct) :-
    dif(indeterminate([bank_holidays]), input_problems([wrong_type(profile)])).
test(the_end_term_carries_date_hour_and_minute) :-
    Result = ends(period_end(date(2025, 12, 4), 10, 30)),
    Result = ends(period_end(EndDate, EndHour, EndMinute)),
    EndDate == date(2025, 12, 4),
    EndHour == 10,
    EndMinute == 30.
test(the_reading_term_carries_start_of_hour) :-
    Reading = drafters_reading(start_of_hour),
    Reading = drafters_reading(ReadingName),
    ReadingName == start_of_hour.
test(the_duty_term_lists_the_two_parts_in_order) :-
    Result = duties([inform_competent_authority_of_inability, explain_reasons_for_delay]),
    Result = duties([FirstDuty, SecondDuty]),
    FirstDuty == inform_competent_authority_of_inability,
    SecondDuty == explain_reasons_for_delay.
test(the_facade_verdict_carries_status_and_citations) :-
    Verdict = dora_incident_report_deadlines_verdict(met, [cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4)]),
    Verdict = dora_incident_report_deadlines_verdict(Status, Citations),
    Status == met,
    Citations == [cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4)].
test(the_weekend_rule_citation_is_recorded) :-
    citation(eu_reg_2025_301_art_5_4, _Record).
test(the_delay_notice_citation_is_recorded) :-
    citation(eu_reg_2025_301_art_5_3, _Record).
test(the_one_month_citation_is_an_answer_key) :-
    citation_vocabulary(eu_reg_1971_1182_art_3_2_c).
test(a_provision_marker_is_implemented) :-
    implements(eu_reg_2025_301_art_5_5).
test(a_well_formed_profile_has_no_problem) :-
    dora_incident_report_deadlines_input_problems([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [date(2025, 12, 8)])], []).
test(an_unknown_key_is_named) :-
    dora_incident_report_deadlines_input_problems([attribute(unexpected, 1)], [unknown_key(unexpected)]).
test(an_hour_out_of_range_is_wrong_type) :-
    argument_problems([argument(awareness_hour, hour, 24)], [wrong_type(awareness_hour)]).
test(a_real_input_day) :-
    real_gregorian_date(date(2024, 2, 29)).
test(seventy_two_hours_from_half_past_ten) :-
    add_hours_to_moment(date(2025, 12, 1), 10, 30, 72, period_end(date(2025, 12, 4), 10, 30)).
test(the_end_at_the_minute_is_not_later) :-
    moment_not_later_than(date(2025, 12, 4), 10, 30, period_end(date(2025, 12, 4), 10, 30)).
test(one_minute_after_the_end_is_later) :-
    moment_later_than(date(2025, 12, 4), 10, 31, period_end(date(2025, 12, 4), 10, 30)).
test(the_next_working_day_after_a_saturday) :-
    next_working_day(date(2025, 12, 6), [], date(2025, 12, 8)).
test(the_other_reading_rounds_down_to_the_hour) :-
    end_rounded_down_to_hour(period_end(date(2025, 12, 4), 10, 30), period_end(date(2025, 12, 4), 10, 0)).

test(a_provision_marker_is_not_an_answer_key, fail) :-
    citation_vocabulary(eu_reg_2025_301_art_5_5).
test(an_invented_citation_is_not_recorded, fail) :-
    citation(eu_todo_primary_source, _Record).
test(a_day_that_does_not_exist_is_not_a_date, fail) :-
    real_gregorian_date(date(2025, 2, 29)).
test(one_minute_after_the_end_is_not_not_later, fail) :-
    moment_not_later_than(date(2025, 12, 4), 10, 31, period_end(date(2025, 12, 4), 10, 30)).

cp_test_names([the_deadline_atoms_are_distinct, the_duty_atoms_are_distinct, the_status_compounds_are_distinct, the_end_term_carries_date_hour_and_minute, the_reading_term_carries_start_of_hour, the_duty_term_lists_the_two_parts_in_order, the_facade_verdict_carries_status_and_citations, the_weekend_rule_citation_is_recorded, the_delay_notice_citation_is_recorded, the_one_month_citation_is_an_answer_key, a_provision_marker_is_implemented, a_well_formed_profile_has_no_problem, an_unknown_key_is_named, an_hour_out_of_range_is_wrong_type, a_real_input_day, seventy_two_hours_from_half_past_ten, the_end_at_the_minute_is_not_later, one_minute_after_the_end_is_later, the_next_working_day_after_a_saturday, the_other_reading_rounds_down_to_the_hour]).
cp_test_fail_names([a_provision_marker_is_not_an_answer_key, an_invented_citation_is_not_recorded, a_day_that_does_not_exist_is_not_a_date, one_minute_after_the_end_is_not_not_later]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
