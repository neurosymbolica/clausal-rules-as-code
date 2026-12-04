% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_deadlines_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_deadlines_nis2_incident_report_deadlines, [decide_nis2_incident_report_deadlines/2, report_period_end/6, notification_period_end_other_reading/7]).
:- use_module(m__eu_nis2_incident_report_deadlines_fixtures, [nis2_incident_report_deadlines_subject/1, nis2_incident_report_deadlines_profile_for/2]).

subject_classifies(Subject) :-
    nis2_incident_report_deadlines_subject(Subject),
    nis2_incident_report_deadlines_profile_for(Subject, Case),
    decide_nis2_incident_report_deadlines(Case, _Verdict).

subject_has_one_verdict(Subject) :-
    nis2_incident_report_deadlines_profile_for(Subject, Case),
    findall(Verdict, decide_nis2_incident_report_deadlines(Case, Verdict), Verdicts),
    Verdicts = [_].

result_kind(ends(_), final).
result_kind(met, final).
result_kind(not_met, final).
result_kind(indeterminate(_), not_final).
result_kind(input_problems(_), not_final).

citations_fit(final, [_|_]).
citations_fit(not_final, []).

citation_vocabulary([eu_dir_2022_2555_art_23_4, eu_dir_2022_2555_art_23_4_a, eu_dir_2022_2555_art_23_4_b, eu_dir_2022_2555_art_23_4_d, eu_dir_2022_2555_art_23_4_e, eu_reg_1971_1182_art_2_1, eu_reg_1971_1182_art_2_2, eu_reg_1971_1182_art_3_1, eu_reg_1971_1182_art_3_2, eu_reg_1971_1182_art_3_2_a, eu_reg_1971_1182_art_3_2_c, eu_reg_1971_1182_art_3_3, eu_reg_1971_1182_art_3_4, eu_reg_1971_1182_art_3_5]).

vocabulary_citation(cite(Key)) :-
    citation_vocabulary(Keys),
    member(Key, Keys).

subject_citations_fit(Subject) :-
    nis2_incident_report_deadlines_profile_for(Subject, Case),
    decide_nis2_incident_report_deadlines(Case, nis2_incident_report_deadlines_verdict(Result, Citations)),
    result_kind(Result, Kind),
    citations_fit(Kind, Citations),
    maplist(vocabulary_citation, Citations),
    sort(Citations, CitationSet),
    length(Citations, CitationCount),
    length(CitationSet, CitationCount).

hour_pair_rule(Profile, Step, AnchorDate, AnchorHour) :-
    report_period_end(Profile, Step, AnchorDate, AnchorHour, ends(period_end(BookDate, BookHour)), _),
    notification_period_end_other_reading(Profile, Step, AnchorDate, AnchorHour, end_of_hour, ends(period_end(OtherDate, OtherHour)), _),
    OtherDate == BookDate,
    OtherHour =:= BookHour + 1.

month_pair_rule(Profile, AnchorDate, Step) :-
    report_period_end(Profile, Step, AnchorDate, 9, BookResult, BookCitations),
    notification_period_end_other_reading(Profile, Step, AnchorDate, 9, end_of_hour, OtherResult, OtherCitations),
    BookResult == OtherResult,
    BookCitations == OtherCitations.

status_pair_rule(Profile, Step) :-
    report_period_end(Profile, Step, date(2026, 12, 1), 10, BookResult, []),
    notification_period_end_other_reading(Profile, Step, date(2026, 12, 1), 10, end_of_hour, OtherResult, []),
    BookResult == OtherResult.

test(totality_every_subject_classifies) :-
    findall(Subject, nis2_incident_report_deadlines_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_exactly_one_verdict) :-
    findall(Subject, nis2_incident_report_deadlines_subject(Subject), Subjects),
    Subjects = [_|_],
    maplist(subject_has_one_verdict, Subjects).
test(citations_fit_every_subject) :-
    findall(Subject, nis2_incident_report_deadlines_subject(Subject), Subjects),
    maplist(subject_citations_fit, Subjects).
test(pair_rule_early_warning_is_one_hour_later) :-
    numlist(0, 22, AnchorHours),
    maplist(hour_pair_rule([], early_warning, date(2026, 12, 1)), AnchorHours).
test(pair_rule_incident_notification_is_one_hour_later) :-
    numlist(0, 22, AnchorHours),
    maplist(hour_pair_rule([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(2026, 12, 1)), AnchorHours),
    maplist(hour_pair_rule([attribute(trust_service_provider_incident_affects_trust_services, true)], incident_notification, date(2026, 12, 1)), AnchorHours).
test(pair_rule_month_steps_have_the_same_end) :-
    maplist(month_pair_rule([attribute(public_holidays, [date(2026, 3, 2)])], date(2026, 1, 31)), [final_report, progress_report, final_report_after_handling]).
test(pair_rule_statuses_are_the_same) :-
    maplist(status_pair_rule(foo), [early_warning, incident_notification, final_report]),
    status_pair_rule([], incident_notification),
    status_pair_rule([], final_report_after_handling).
test(the_progress_report_has_the_final_report_end) :-
    report_period_end([attribute(public_holidays, [])], final_report, date(2024, 2, 29), 0, FinalResult, _),
    report_period_end([attribute(public_holidays, [])], progress_report, date(2024, 2, 29), 0, ProgressResult, _),
    FinalResult == ProgressResult.
test(the_reading_is_end_of_hour_on_every_call) :-
    findall(Reading, notification_period_end_other_reading(_, _, foo, bar, Reading, _, _), Readings),
    Readings == [end_of_hour].

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_exactly_one_verdict, citations_fit_every_subject, pair_rule_early_warning_is_one_hour_later, pair_rule_incident_notification_is_one_hour_later, pair_rule_month_steps_have_the_same_end, pair_rule_statuses_are_the_same, the_progress_report_has_the_final_report_end, the_reading_is_end_of_hour_on_every_call]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
