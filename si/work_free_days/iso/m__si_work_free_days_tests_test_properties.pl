% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_work_free_days_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1, clausal_msort/2]).
:- use_module(m__si_work_free_days_kernel, [work_free_days_input_problems/2, work_free_days_date_before/2]).
:- use_module(m__si_work_free_days_citations, [citation/2]).
:- use_module(m__si_work_free_days_queries, [work_free_day/3, work_free_days_between/3]).
:- use_module(m__si_work_free_days_work_free_days, [decide_work_free_days/2]).
:- use_module(m__si_work_free_days_fixtures, [work_free_days_subject/1, work_free_days_profile_for/2]).

all_subjects(Subjects) :-
    findall(Subject, work_free_days_subject(Subject), Subjects).

subject_classifies(Subject) :-
    work_free_days_subject(Subject),
    work_free_days_profile_for(Subject, Profile),
    decide_work_free_days(Profile, _Verdict).

one_day_answer(Subject) :-
    work_free_days_profile_for(Subject, Profile),
    findall(Result - Citations, work_free_day(Profile, Result, Citations), [_]).

one_span_answer(Subject) :-
    work_free_days_profile_for(Subject, Profile),
    findall(Result - Citations, work_free_days_between(Profile, Result, Citations), [_]).

one_problem_list(Subject) :-
    work_free_days_profile_for(Subject, Profile),
    findall(Problems, work_free_days_input_problems(Profile, Problems), [_]).

recorded_citation(cite(Key)) :-
    citation(Key, _).

citations_each_once(Citations) :-
    clausal_msort(Citations, SortedCitations),
    sort(Citations, CitationSet),
    SortedCitations == CitationSet.

day_citations_sound(Subject) :-
    work_free_days_profile_for(Subject, Profile),
    work_free_day(Profile, _, Citations),
    maplist(recorded_citation, Citations),
    citations_each_once(Citations).

span_citations_sound(Subject) :-
    work_free_days_profile_for(Subject, Profile),
    work_free_days_between(Profile, _, Citations),
    maplist(recorded_citation, Citations),
    citations_each_once(Citations).

status_result(indeterminate(_)).
status_result(input_problems(_)).
status_result(outside_pinned_period).

entry_date(work_free(Date, _), Date).
entry_date(holiday_not_work_free(Date, _), Date).

entry_result(work_free(_, DayName), work_free(DayName)).
entry_result(holiday_not_work_free(_, DayName), holiday_not_work_free(DayName)).

strictly_ascending([]).
strictly_ascending([_]).
strictly_ascending([FirstEntry, SecondEntry|OtherEntries]) :-
    entry_date(FirstEntry, FirstDate),
    entry_date(SecondEntry, SecondDate),
    work_free_days_date_before(FirstDate, SecondDate),
    strictly_ascending([SecondEntry|OtherEntries]).

entry_agrees_with_the_day(Entry) :-
    entry_date(Entry, Date),
    entry_result(Entry, Result),
    work_free_day([attribute(date, Date)], Result, _).

span_list(Subject, Entries) :-
    work_free_days_subject(Subject),
    work_free_days_profile_for(Subject, Profile),
    work_free_days_between(Profile, Entries, _),
    clausal_is_list(Entries).

test(totality_every_subject_classifies) :-
    all_subjects(Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_work_free_day_answers_once_for_every_subject) :-
    all_subjects(Subjects),
    maplist(one_day_answer, Subjects).
test(determinism_work_free_days_between_answers_once_for_every_subject) :-
    all_subjects(Subjects),
    maplist(one_span_answer, Subjects).
test(determinism_the_input_check_answers_once_for_every_subject) :-
    all_subjects(Subjects),
    maplist(one_problem_list, Subjects).
test(every_day_citation_is_recorded_and_named_once) :-
    all_subjects(Subjects),
    maplist(day_citations_sound, Subjects).
test(every_span_citation_is_recorded_and_named_once) :-
    all_subjects(Subjects),
    maplist(span_citations_sound, Subjects).
test(a_status_answer_exists_with_no_citation) :-
    work_free_days_profile_for(missing_date, Profile),
    work_free_day(Profile, indeterminate([date]), []).
test(every_span_list_is_strictly_ascending) :-
    findall(Entries, span_list(_, Entries), EntryLists),
    EntryLists = [_|_],
    maplist(strictly_ascending, EntryLists).
test(every_span_entry_agrees_with_the_day_query) :-
    findall(Entries, span_list(_, Entries), EntryLists),
    append(EntryLists, AllEntries),
    AllEntries = [_|_],
    maplist(entry_agrees_with_the_day, AllEntries).

test(a_repeated_citation_is_caught, fail) :-
    citations_each_once([cite(si_zpdpd_npb9_art_2), cite(si_zpdpd_npb9_art_2)]).
test(an_invented_citation_is_caught, fail) :-
    recorded_citation(cite(zpdpd_art_2)).
test(no_status_answer_carries_a_citation, fail) :-
    work_free_days_subject(Subject),
    work_free_days_profile_for(Subject, Profile),
    work_free_day(Profile, Result, [_|_]),
    status_result(Result).
test(no_status_span_answer_carries_a_citation, fail) :-
    work_free_days_subject(Subject),
    work_free_days_profile_for(Subject, Profile),
    work_free_days_between(Profile, Result, [_|_]),
    status_result(Result).
test(a_reversed_list_is_not_ascending, fail) :-
    strictly_ascending([work_free(date(2026, 12, 26), independence_and_unity_day), work_free(date(2026, 12, 25), christmas)]).
test(a_repeated_date_is_not_ascending, fail) :-
    strictly_ascending([work_free(date(2025, 6, 8), whit_sunday), holiday_not_work_free(date(2025, 6, 8), primoz_trubar_day)]).
test(a_wrong_entry_disagrees_with_the_day_query, fail) :-
    entry_agrees_with_the_day(work_free(date(2026, 8, 7), triglav_day)).

cp_test_names([totality_every_subject_classifies, determinism_work_free_day_answers_once_for_every_subject, determinism_work_free_days_between_answers_once_for_every_subject, determinism_the_input_check_answers_once_for_every_subject, every_day_citation_is_recorded_and_named_once, every_span_citation_is_recorded_and_named_once, a_status_answer_exists_with_no_citation, every_span_list_is_strictly_ascending, every_span_entry_agrees_with_the_day_query]).
cp_test_fail_names([a_repeated_citation_is_caught, an_invented_citation_is_caught, no_status_answer_carries_a_citation, no_status_span_answer_carries_a_citation, a_reversed_list_is_not_ascending, a_repeated_date_is_not_ascending, a_wrong_entry_disagrees_with_the_day_query]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
