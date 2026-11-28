% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_deadlines_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_deadlines_nis2_incident_report_deadlines, [report_period_end/6, report_deadline_met/8, decide_nis2_incident_report_deadlines/2]).

citation_form([]).
citation_form([cite(Key)|Citations]) :-
    atom(Key),
    citation_form(Citations).

test(one_end_for_each_step) :-
    Profile = [attribute(trust_service_provider_incident_affects_trust_services, false), attribute(public_holidays, [])],
    findall(Step - Result, (member(Step, [early_warning, incident_notification, final_report, progress_report, final_report_after_handling]), report_period_end(Profile, Step, date(2025, 3, 14), 10, Result, _)), Pairs),
    Pairs == [early_warning - ends(period_end(date(2025, 3, 15), 10)), incident_notification - ends(period_end(date(2025, 3, 17), 10)), final_report - ends(period_end(date(2025, 4, 14), 24)), progress_report - ends(period_end(date(2025, 4, 14), 24)), final_report_after_handling - ends(period_end(date(2025, 4, 14), 24))].
test(an_unbound_step_is_named_not_enumerated) :-
    findall(Result - Citations, report_period_end([], _Step, date(2025, 3, 14), 10, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(step)]) - []].
test(the_early_warning_flips_after_hour_nine) :-
    findall(Hour, (between(0, 23, Hour), report_deadline_met([], early_warning, date(2025, 3, 14), 10, date(2025, 3, 15), Hour, met, _)), MetHours),
    numlist(0, 9, MetHours).
test(every_hour_of_the_action_day_has_one_answer) :-
    findall(Hour - Result, (between(0, 23, Hour), report_deadline_met([], early_warning, date(2025, 3, 14), 10, date(2025, 3, 15), Hour, Result, _)), Pairs),
    length(Pairs, 24).
test(the_notification_asks_for_the_key_only_before_the_72_hour_end) :-
    findall(Hour, (between(0, 23, Hour), report_deadline_met([], incident_notification, date(2025, 3, 14), 10, date(2025, 3, 17), Hour, indeterminate([trust_service_provider_incident_affects_trust_services]), [])), BetweenHours),
    numlist(0, 9, BetweenHours),
    findall(Hour, (between(0, 23, Hour), report_deadline_met([], incident_notification, date(2025, 3, 14), 10, date(2025, 3, 17), Hour, not_met, _)), LateHours),
    numlist(10, 23, LateHours).
test(a_month_step_reads_holidays_only_after_the_earliest_last_day) :-
    findall(Day - Result, (between(13, 16, Day), report_deadline_met([], final_report, date(2025, 3, 12), 0, date(2025, 4, Day), 12, Result, _)), Pairs),
    Pairs == [13 - met, 14 - met, 15 - indeterminate([public_holidays]), 16 - indeterminate([public_holidays])].
test(final_citations_are_a_set_of_cite_terms) :-
    report_period_end([attribute(public_holidays, [])], progress_report, date(2025, 3, 14), 10, ends(_), Citations),
    citation_form(Citations),
    sort(Citations, CitationSet),
    length(Citations, Count),
    length(CitationSet, Count).
test(the_notification_deadline_cites_both_limits) :-
    report_deadline_met([], incident_notification, date(2025, 3, 14), 10, date(2025, 3, 15), 9, met, Citations),
    sort(Citations, CitationSet),
    CitationSet == [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_b)].
test(the_verdict_term_carries_a_citation) :-
    decide_nis2_incident_report_deadlines(period_end_case([], early_warning, date(2025, 3, 14), 10), nis2_incident_report_deadlines_verdict(ends(_), [_FirstCitation|_OtherCitations])).
test(an_end_past_year_9999_is_read_out) :-
    findall(Result, report_period_end([attribute(public_holidays, [])], final_report, date(9999, 12, 15), 0, Result, _), Results),
    Results == [ends(period_end(date(10000, 1, 17), 24))].

cp_test_names([one_end_for_each_step, an_unbound_step_is_named_not_enumerated, the_early_warning_flips_after_hour_nine, every_hour_of_the_action_day_has_one_answer, the_notification_asks_for_the_key_only_before_the_72_hour_end, a_month_step_reads_holidays_only_after_the_earliest_last_day, final_citations_are_a_set_of_cite_terms, the_notification_deadline_cites_both_limits, the_verdict_term_carries_a_citation, an_end_past_year_9999_is_read_out]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
