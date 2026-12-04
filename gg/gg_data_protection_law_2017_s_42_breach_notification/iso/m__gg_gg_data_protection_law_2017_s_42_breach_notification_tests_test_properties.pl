% SPDX-License-Identifier: EUPL-1.2
:- module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(clausal_datetime, [timedelta/3, date_sub/3]).
:- use_module(formalize_lib, [profile_lacks/2]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_gg_data_protection_law_2017_s_42_breach_notification, [decide_gg_data_protection_law_2017_s_42_breach_notification/2, gg_breach_notifications_due/3, gg_breach_authority_notice_time_and_form/3, gg_breach_authority_notice_content/3, gg_breach_authority_notice_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_kernel, [gg_data_protection_law_2017_s_42_breach_notification_input_problems/2]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_citations, [citation/2]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_fixtures, [gg_data_protection_law_2017_s_42_breach_notification_subject/1, gg_data_protection_law_2017_s_42_breach_notification_profile_for/2]).

query_name(notifications_due).
query_name(time_and_form).
query_name(content).

query_answer(notifications_due, Profile, Result, Citations) :-
    gg_breach_notifications_due(Profile, Result, Citations).
query_answer(time_and_form, Profile, Result, Citations) :-
    gg_breach_authority_notice_time_and_form(Profile, Result, Citations).
query_answer(content, Profile, Result, Citations) :-
    gg_breach_authority_notice_content(Profile, Result, Citations).

subject_query_pairs(Pairs) :-
    findall(Subject - QueryName, (gg_data_protection_law_2017_s_42_breach_notification_subject(Subject), query_name(QueryName)), Pairs).

subject_classifies(Subject) :-
    gg_data_protection_law_2017_s_42_breach_notification_subject(Subject),
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile),
    decide_gg_data_protection_law_2017_s_42_breach_notification(Profile, _Verdict).

test(totality_every_subject_classifies) :-
    findall(Subject, gg_data_protection_law_2017_s_42_breach_notification_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_one_answer_per_query) :-
    subject_query_pairs(Pairs),
    Pairs = [_|_],
    maplist(exactly_one_answer, Pairs).
test(citations_follow_the_general_rule) :-
    subject_query_pairs(Pairs),
    Pairs = [_|_],
    maplist(citations_follow_the_rule, Pairs).
test(the_shared_key_true_changes_no_answer) :-
    shared_key_free_pairs(Pairs),
    Pairs = [_|_],
    maplist(shared_key_true_changes_nothing, Pairs).
test(the_shared_key_false_decides_every_well_formed_profile) :-
    findall(Subject - QueryName, (gg_data_protection_law_2017_s_42_breach_notification_subject(Subject), gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile), profile_lacks(Profile, personal_data_breach_occurred), gg_data_protection_law_2017_s_42_breach_notification_input_problems(Profile, []), query_name(QueryName)), Pairs),
    Pairs = [_|_],
    maplist(shared_key_false_decides, Pairs).
test(the_ends_are_one_hour_apart_across_a_year_end) :-
    numlist(0, 23, AwarenessHours),
    maplist(ends_one_hour_apart(date(2026, 12, 31)), AwarenessHours).
test(the_ends_are_one_hour_apart_across_a_leap_day) :-
    numlist(0, 23, AwarenessHours),
    maplist(ends_one_hour_apart(date(2028, 2, 28)), AwarenessHours).
test(the_ends_are_one_hour_apart_across_a_month_end) :-
    numlist(0, 23, AwarenessHours),
    maplist(ends_one_hour_apart(date(2027, 3, 1)), AwarenessHours).

exactly_one_answer(Subject - QueryName) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile),
    findall(Result - Citations, query_answer(QueryName, Profile, Result, Citations), Answers),
    length(Answers, 1).

citation_shape(indeterminate(_), []).
citation_shape(needs_legal_review(_, _), []).
citation_shape(input_problems(_), []).
citation_shape(Result, [FirstCitation|OtherCitations]) :-
    final_result(Result),
    maplist(recorded_citation, [FirstCitation|OtherCitations]).

final_result(none_required).
final_result(not_a_personal_data_breach).
final_result(complete).
final_result(duties_due([_|_])).
final_result(notice_requirements_met(_)).
final_result(notice_requirements_not_met([_|_])).
final_result(missing_item(_)).

recorded_citation(cite(CitationKey)) :-
    citation(CitationKey, _).

citations_follow_the_rule(Subject - QueryName) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile),
    query_answer(QueryName, Profile, Result, Citations),
    citation_shape(Result, Citations).

shared_key_free_pairs(Pairs) :-
    findall(Subject - QueryName, (gg_data_protection_law_2017_s_42_breach_notification_subject(Subject), gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile), profile_lacks(Profile, personal_data_breach_occurred), query_name(QueryName)), Pairs).

shared_key_true_changes_nothing(Subject - QueryName) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile),
    query_answer(QueryName, Profile, Result, Citations),
    query_answer(QueryName, [attribute(personal_data_breach_occurred, true)|Profile], Result, Citations).

shared_key_false_decides(Subject - QueryName) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile),
    query_answer(QueryName, [attribute(personal_data_breach_occurred, false)|Profile], not_a_personal_data_breach, [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)]).

ends_one_hour_apart(AwarenessDate, AwarenessHour) :-
    gg_breach_authority_notice_period_end(AwarenessDate, AwarenessHour, period_end(OwnDay, OwnHour)),
    notification_period_end_other_reading(AwarenessDate, AwarenessHour, drafters_reading(start_of_hour), period_end(OtherDay, OtherHour)),
    one_hour_earlier(OwnDay, OwnHour, OtherDay, OtherHour).

one_hour_earlier(OwnDay, OwnHour, OtherDay, OtherHour) :-
    OwnHour #>= 2,
    OtherHour #= OwnHour - 1,
    OtherDay = OwnDay.
one_hour_earlier(OwnDay, 1, OtherDay, 24) :-
    timedelta(1, 0, OneDay),
    date_sub(OwnDay, OneDay, OtherDay).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_one_answer_per_query, citations_follow_the_general_rule, the_shared_key_true_changes_no_answer, the_shared_key_false_decides_every_well_formed_profile, the_ends_are_one_hour_apart_across_a_year_end, the_ends_are_one_hour_apart_across_a_leap_day, the_ends_are_one_hour_apart_across_a_month_end]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
