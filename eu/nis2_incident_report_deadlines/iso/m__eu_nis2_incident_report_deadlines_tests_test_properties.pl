% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_deadlines_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_deadlines_nis2_incident_report_deadlines, [report_period_end/6, report_deadline_met/8, nis2_incident_report_deadlines_status_values/1]).
:- use_module(m__eu_nis2_incident_report_deadlines_fixtures, [nis2_incident_report_deadlines_subject/1, nis2_incident_report_deadlines_assess/2]).
:- use_module(m__eu_nis2_incident_report_deadlines_kernel, [nis2_incident_report_deadlines_day_number/2, nis2_incident_report_deadlines_date_of_day_number/2]).

subject_set(SubjectSet) :-
    findall(Subject, nis2_incident_report_deadlines_subject(Subject), Subjects),
    sort(Subjects, SubjectSet).

classifies(Subject) :-
    nis2_incident_report_deadlines_assess(Subject, _Verdict).

one_verdict(Subject) :-
    findall(Verdict, nis2_incident_report_deadlines_assess(Subject, Verdict), Verdicts),
    length(Verdicts, 1).

well_formed_subject(Subject) :-
    nis2_incident_report_deadlines_assess(Subject, Verdict),
    well_formed_verdict(Verdict).

well_formed_verdict(nis2_incident_report_deadlines_verdict(ends(period_end(date(Year, Month, Day), Hour)), [Citation|Citations])) :-
    integer(Year),
    integer(Month),
    integer(Day),
    integer(Hour),
    Hour >= 0,
    Hour =< 24,
    allowed_citations([Citation|Citations]).
well_formed_verdict(nis2_incident_report_deadlines_verdict(met, [Citation|Citations])) :-
    allowed_citations([Citation|Citations]).
well_formed_verdict(nis2_incident_report_deadlines_verdict(not_met, [Citation|Citations])) :-
    allowed_citations([Citation|Citations]).
well_formed_verdict(nis2_incident_report_deadlines_verdict(indeterminate([Key]), [])) :-
    atom(Key).
well_formed_verdict(nis2_incident_report_deadlines_verdict(input_problems([_|_]), [])).

allowed_citations([]).
allowed_citations([cite(Key)|Citations]) :-
    allowed_citation(Key),
    allowed_citations(Citations).

allowed_citation(eu_dir_2022_2555_art_23_4).
allowed_citation(eu_dir_2022_2555_art_23_4_a).
allowed_citation(eu_dir_2022_2555_art_23_4_b).
allowed_citation(eu_dir_2022_2555_art_23_4_d).
allowed_citation(eu_dir_2022_2555_art_23_4_e).
allowed_citation(eu_reg_1971_1182_art_2_1).
allowed_citation(eu_reg_1971_1182_art_2_2).
allowed_citation(eu_reg_1971_1182_art_3_1).
allowed_citation(eu_reg_1971_1182_art_3_2).
allowed_citation(eu_reg_1971_1182_art_3_2_c).
allowed_citation(eu_reg_1971_1182_art_3_3).
allowed_citation(eu_reg_1971_1182_art_3_4).
allowed_citation(eu_reg_1971_1182_art_3_5).

result_family(ends(_), ends).
result_family(met, met).
result_family(not_met, not_met).
result_family(indeterminate(_), indeterminate).
result_family(input_problems(_), input_problems).

family_in_table(Subject) :-
    nis2_incident_report_deadlines_assess(Subject, nis2_incident_report_deadlines_verdict(Result, _)),
    result_family(Result, Family),
    nis2_incident_report_deadlines_status_values(StatusValues),
    member(Family, StatusValues).

holidays_never_make_the_end_earlier(AnchorDate) :-
    report_period_end([attribute(public_holidays, [])], final_report, AnchorDate, 0, ends(period_end(PlainDay, 24)), _),
    report_period_end([attribute(public_holidays, [date(2025, 2, 28), date(2025, 4, 14), date(2025, 4, 15), date(2026, 1, 26)])], final_report, AnchorDate, 0, ends(period_end(HolidayDay, 24)), _),
    nis2_incident_report_deadlines_day_number(PlainDay, PlainNumber),
    nis2_incident_report_deadlines_day_number(HolidayDay, HolidayNumber),
    PlainNumber =< HolidayNumber.

end_agrees_with_met(AnchorDate) :-
    Profile = [attribute(public_holidays, [date(2025, 4, 14)])],
    report_period_end(Profile, final_report, AnchorDate, 0, ends(period_end(LastDay, 24)), _),
    report_deadline_met(Profile, final_report, AnchorDate, 0, LastDay, 23, met, _),
    nis2_incident_report_deadlines_day_number(LastDay, LastNumber),
    AfterNumber is LastNumber + 1,
    nis2_incident_report_deadlines_date_of_day_number(AfterNumber, AfterDay),
    report_deadline_met(Profile, final_report, AnchorDate, 0, AfterDay, 0, not_met, _).

test(totality_every_subject_classifies) :-
    subject_set(SubjectSet),
    maplist(classifies, SubjectSet).
test(determinism_every_subject_yields_exactly_one_verdict) :-
    subject_set(SubjectSet),
    maplist(one_verdict, SubjectSet).
test(every_verdict_is_well_formed_with_canonical_citations) :-
    subject_set(SubjectSet),
    maplist(well_formed_subject, SubjectSet).
test(every_result_family_is_in_the_status_table) :-
    subject_set(SubjectSet),
    maplist(family_in_table, SubjectSet).
test(the_subject_set_is_not_empty) :-
    subject_set([_, _|_]).
test(the_early_warning_ends_one_day_later_at_every_anchor_hour) :-
    findall(Hour, (between(0, 23, Hour), report_period_end([], early_warning, date(2025, 12, 31), Hour, ends(period_end(date(2026, 1, 1), Hour)), _)), Hours),
    length(Hours, 24).
test(listed_holidays_never_make_a_month_end_earlier) :-
    maplist(holidays_never_make_the_end_earlier, [date(2025, 3, 12), date(2025, 3, 14), date(2025, 1, 31), date(2025, 12, 24)]).
test(a_month_end_agrees_with_the_deadline_answer) :-
    maplist(end_agrees_with_met, [date(2025, 3, 12), date(2025, 3, 14), date(2025, 1, 31), date(2024, 1, 31)]).
test(an_hour_end_agrees_with_the_deadline_answer) :-
    Profile = [attribute(trust_service_provider_incident_affects_trust_services, false)],
    report_period_end(Profile, incident_notification, date(2025, 3, 14), 10, ends(period_end(date(2025, 3, 17), 10)), _),
    report_deadline_met(Profile, incident_notification, date(2025, 3, 14), 10, date(2025, 3, 17), 9, met, _),
    report_deadline_met(Profile, incident_notification, date(2025, 3, 14), 10, date(2025, 3, 17), 10, not_met, _).
test(an_action_at_the_anchor_is_met) :-
    report_deadline_met([], early_warning, date(2025, 3, 14), 10, date(2025, 3, 14), 10, met, _).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_yields_exactly_one_verdict, every_verdict_is_well_formed_with_canonical_citations, every_result_family_is_in_the_status_table, the_subject_set_is_not_empty, the_early_warning_ends_one_day_later_at_every_anchor_hour, listed_holidays_never_make_a_month_end_earlier, a_month_end_agrees_with_the_deadline_answer, an_hour_end_agrees_with_the_deadline_answer, an_action_at_the_anchor_is_met]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
