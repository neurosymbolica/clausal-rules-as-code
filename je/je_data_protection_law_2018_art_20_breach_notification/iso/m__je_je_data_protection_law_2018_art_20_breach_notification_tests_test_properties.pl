% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [decide_breach_notification_verdict/2, breach_notification_verdict/4, notification_obligation/2, authority_notification_content_check/2, data_subject_communication_check/2, authority_notification_period_end/3, notification_period_end_other_reading/4, notification_position/3]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_fixtures, [je_data_protection_law_2018_art_20_breach_notification_subject/1, je_data_protection_law_2018_art_20_breach_notification_profile_for/2, je_data_protection_law_2018_art_20_breach_notification_assess/2]).

subject_verdict_count(Subject, Count) :-
    findall(Result, je_data_protection_law_2018_art_20_breach_notification_assess(Subject, Result), Results),
    length(Results, Count).

profile_answer_count(obligation, Profile, Count) :-
    findall(Answer, notification_obligation(Profile, Answer), Answers),
    length(Answers, Count).
profile_answer_count(content, Profile, Count) :-
    findall(Answer, authority_notification_content_check(Profile, Answer), Answers),
    length(Answers, Count).
profile_answer_count(communication, Profile, Count) :-
    findall(Answer, data_subject_communication_check(Profile, Answer), Answers),
    length(Answers, Count).

all_counts_one(Counts) :-
    findall(Count, (member(Count, Counts), Count =:= 1), Ones),
    length(Counts, Total),
    length(Ones, Total),
    Total > 0.

final_status(eligible).
final_status(ineligible).
final_status(not_a_personal_data_breach).
final_status(notification_requirement_not_met(_)).

open_status(indeterminate(_)).
open_status(needs_legal_review(_, _)).
open_status(input_problems(_)).

test(totality_every_subject_classifies) :-
    findall(Subject, je_data_protection_law_2018_art_20_breach_notification_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, (je_data_protection_law_2018_art_20_breach_notification_subject(Subject), je_data_protection_law_2018_art_20_breach_notification_assess(Subject, _Verdict)), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_one_verdict) :-
    findall(Count, (je_data_protection_law_2018_art_20_breach_notification_subject(Subject), subject_verdict_count(Subject, Count)), Counts),
    all_counts_one(Counts).
test(determinism_every_profile_has_one_obligation) :-
    findall(Count, (je_data_protection_law_2018_art_20_breach_notification_profile_for(_, Profile), profile_answer_count(obligation, Profile, Count)), Counts),
    all_counts_one(Counts).
test(determinism_every_profile_has_one_content_result) :-
    findall(Count, (je_data_protection_law_2018_art_20_breach_notification_profile_for(_, Profile), profile_answer_count(content, Profile, Count)), Counts),
    all_counts_one(Counts).
test(determinism_every_profile_has_one_communication_result) :-
    findall(Count, (je_data_protection_law_2018_art_20_breach_notification_profile_for(_, Profile), profile_answer_count(communication, Profile, Count)), Counts),
    all_counts_one(Counts).
test(determinism_the_facade_on_an_empty_case) :-
    findall(Result, decide_breach_notification_verdict(case([], 0), Result), Results),
    length(Results, 1).
test(every_final_verdict_cites_a_provision) :-
    findall(Cites, (je_data_protection_law_2018_art_20_breach_notification_subject(Subject), je_data_protection_law_2018_art_20_breach_notification_assess(Subject, breach_notification_verdict_verdict(Status, Cites)), final_status(Status)), CiteLists),
    findall(Cites, (member(Cites, CiteLists), Cites = [_|_]), NonEmpty),
    length(CiteLists, Total),
    length(NonEmpty, Total),
    Total > 0.
test(every_open_verdict_cites_nothing) :-
    findall(Cites, (je_data_protection_law_2018_art_20_breach_notification_subject(Subject), je_data_protection_law_2018_art_20_breach_notification_assess(Subject, breach_notification_verdict_verdict(Status, Cites)), open_status(Status)), CiteLists),
    findall(Cites, (member(Cites, CiteLists), Cites == []), Empty),
    length(CiteLists, Total),
    length(Empty, Total),
    Total > 0.
test(every_final_controller_list_has_three_terms_documentation_second) :-
    findall(Obligation, (je_data_protection_law_2018_art_20_breach_notification_profile_for(_, Profile), member(attribute(party_role, controller), Profile), notification_obligation(Profile, Obligation), clausal_is_list(Obligation)), Lists),
    findall(Obligation, (member(Obligation, Lists), Obligation = [_, document_breach(cite(je_dp_law_2018_art_20_p_5)), _]), Wellformed),
    length(Lists, Total),
    length(Wellformed, Total),
    Total > 0.
test(the_two_ends_are_one_hour_apart_for_hours_1_to_23) :-
    findall(Hour, (between(1, 23, Hour), authority_notification_period_end(date(2026, 3, 28), Hour, period_end(EndDay, OwnHour)), notification_period_end_other_reading(date(2026, 3, 28), Hour, _, period_end(EndDay, OtherHour)), OwnHour =:= OtherHour + 1), Hours),
    length(Hours, 23).
test(the_two_ends_are_one_hour_apart_for_hour_0) :-
    authority_notification_period_end(date(2026, 3, 28), 0, OwnEnd),
    notification_period_end_other_reading(date(2026, 3, 28), 0, _, OtherEnd),
    OwnEnd = period_end(date(2026, 3, 31), 1),
    OtherEnd = period_end(date(2026, 3, 30), 24).
test(every_hour_of_a_day_gives_one_own_end) :-
    findall(PeriodEnd, (between(0, 23, Hour), authority_notification_period_end(date(2026, 6, 1), Hour, PeriodEnd)), PeriodEnds),
    length(PeriodEnds, 24).
test(the_position_flips_after_72_hours) :-
    findall(Hours, (between(0, 200, Hours), notification_position(Hours, within_72_hours, _)), Within),
    findall(Hours, (between(0, 200, Hours), notification_position(Hours, after_72_hours, _)), After),
    length(Within, 73),
    length(After, 128).
test(the_verdict_flips_with_the_position) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(notification_at_72_hours, Profile),
    findall(Hours, (between(0, 100, Hours), breach_notification_verdict(Profile, Hours, eligible, _)), Eligible),
    length(Eligible, 73).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_one_verdict, determinism_every_profile_has_one_obligation, determinism_every_profile_has_one_content_result, determinism_every_profile_has_one_communication_result, determinism_the_facade_on_an_empty_case, every_final_verdict_cites_a_provision, every_open_verdict_cites_nothing, every_final_controller_list_has_three_terms_documentation_second, the_two_ends_are_one_hour_apart_for_hours_1_to_23, the_two_ends_are_one_hour_apart_for_hour_0, every_hour_of_a_day_gives_one_own_end, the_position_flips_after_72_hours, the_verdict_flips_with_the_position]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
