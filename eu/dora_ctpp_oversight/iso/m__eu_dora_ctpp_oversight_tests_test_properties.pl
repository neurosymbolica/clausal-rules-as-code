% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_oversight_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(clausal_arith, [gcd/3]).
:- use_module(m__eu_dora_ctpp_oversight_dora_ctpp_oversight, [ctpp_oversight_duties_required/3, ctpp_lead_overseer_powers/3, ctpp_response_window_status/3, ctpp_periodic_penalty_payment_status/3, ctpp_periodic_penalty_payment_limits/3, ctpp_competent_authority_measure_condition/3, decide_dora_ctpp_oversight/2, dora_ctpp_oversight_status/2]).
:- use_module(m__eu_dora_ctpp_oversight_fixtures, [dora_ctpp_oversight_subject/1, dora_ctpp_oversight_profile_for/2]).

query_name(duties).
query_name(powers).
query_name(window).
query_name(penalty).
query_name(limits).
query_name(measure).

run_query(duties, Profile, Result, Citations) :-
    ctpp_oversight_duties_required(Profile, Result, Citations).
run_query(powers, Profile, Result, Citations) :-
    ctpp_lead_overseer_powers(Profile, Result, Citations).
run_query(window, Profile, Result, Citations) :-
    ctpp_response_window_status(Profile, Result, Citations).
run_query(penalty, Profile, Result, Citations) :-
    ctpp_periodic_penalty_payment_status(Profile, Result, Citations).
run_query(limits, Profile, Result, Citations) :-
    ctpp_periodic_penalty_payment_limits(Profile, Result, Citations).
run_query(measure, Profile, Result, Citations) :-
    ctpp_competent_authority_measure_condition(Profile, Result, Citations).

answer_count(Subject, QueryName, Count) :-
    dora_ctpp_oversight_profile_for(Subject, Profile),
    findall(Result - Citations, run_query(QueryName, Profile, Result, Citations), Answers),
    length(Answers, Count).

status_count(Subject, Count) :-
    dora_ctpp_oversight_profile_for(Subject, Profile),
    findall(Status, dora_ctpp_oversight_status(Profile, Status), Statuses),
    length(Statuses, Count).

all_answers(Answers) :-
    findall(Result - Citations, (dora_ctpp_oversight_subject(Subject), dora_ctpp_oversight_profile_for(Subject, Profile), query_name(QueryName), run_query(QueryName, Profile, Result, Citations)), Answers).

final_result(not_designated_as_critical).
final_result(required([_|_])).
final_result(powers([_|_])).
final_result(window_open(date(_, _, _))).
final_result(window_closed(date(_, _, _))).
final_result(window_not_yet_open(date(_, _, _))).
final_result(no_penalty_ground_recommendation).
final_result(no_penalty_ground_full_compliance).
final_result(penalty_decision_required).
final_result(penalty_waiting_period_running(date(_, _, _))).
final_result(penalty_limits(amount(_, _), date(_, _, _))).
final_result(lead_overseer_agreement_required).
final_result(no_article_33_5_condition).

vocabulary_citation(cite(eu_reg_2022_2554_art_33_4)).
vocabulary_citation(cite(eu_reg_2022_2554_art_33_5)).
vocabulary_citation(cite(eu_reg_2022_2554_art_35_1)).
vocabulary_citation(cite(eu_reg_2022_2554_art_35_1_a)).
vocabulary_citation(cite(eu_reg_2022_2554_art_35_1_b)).
vocabulary_citation(cite(eu_reg_2022_2554_art_35_1_c)).
vocabulary_citation(cite(eu_reg_2022_2554_art_35_1_d)).
vocabulary_citation(cite(eu_reg_2022_2554_art_35_1_d_iv)).
vocabulary_citation(cite(eu_reg_2022_2554_art_35_3)).
vocabulary_citation(cite(eu_reg_2022_2554_art_35_5)).
vocabulary_citation(cite(eu_reg_2022_2554_art_35_6)).
vocabulary_citation(cite(eu_reg_2022_2554_art_35_7)).
vocabulary_citation(cite(eu_reg_2022_2554_art_35_8)).

well_cited(indeterminate([MissingKey]) - []) :-
    atom(MissingKey).
well_cited(input_problems([_|_]) - []).
well_cited(Result - [Citation|Citations]) :-
    final_result(Result),
    maplist(vocabulary_citation, [Citation|Citations]),
    sort([Citation|Citations], DistinctCitations),
    length(DistinctCitations, DistinctCount),
    length([Citation|Citations], DistinctCount).

ends_with_cooperation(Duties) :-
    last(Duties, cooperate_in_good_faith_with_lead_overseer).

lists_always_powers(Powers) :-
    Powers = [request_information_and_documentation, conduct_general_investigations_and_inspections|LaterPowers],
    member(issue_recommendations, LaterPowers).

lowest_terms(amount(Numerator, Denominator)) :-
    Denominator >= 1,
    Numerator >= 0,
    gcd(Numerator, Denominator, 1).

subject_classifies(Subject) :-
    dora_ctpp_oversight_subject(Subject),
    dora_ctpp_oversight_profile_for(Subject, Profile),
    decide_dora_ctpp_oversight(Profile, _Verdict).

test(totality_every_subject_classifies) :-
    findall(Subject, dora_ctpp_oversight_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_on_every_subject) :-
    findall(Count, (dora_ctpp_oversight_subject(Subject), query_name(QueryName), answer_count(Subject, QueryName, Count)), Counts),
    length(Counts, Total),
    Total > 0,
    maplist(==(1), Counts).
test(determinism_of_the_facade_status) :-
    findall(Count, (dora_ctpp_oversight_subject(Subject), status_count(Subject, Count)), Counts),
    length(Counts, Total),
    Total > 0,
    maplist(==(1), Counts).
test(citations_follow_the_result_form) :-
    all_answers(Answers),
    Answers = [_|_],
    maplist(well_cited, Answers).
test(cooperation_is_always_a_duty) :-
    findall(Duties, (dora_ctpp_oversight_subject(Subject), dora_ctpp_oversight_profile_for(Subject, Profile), ctpp_oversight_duties_required(Profile, required(Duties), _)), DutyLists),
    DutyLists = [_|_],
    maplist(ends_with_cooperation, DutyLists).
test(always_powers_are_always_listed) :-
    findall(Powers, (dora_ctpp_oversight_subject(Subject), dora_ctpp_oversight_profile_for(Subject, Profile), ctpp_lead_overseer_powers(Profile, powers(Powers), _)), PowerLists),
    PowerLists = [_|_],
    maplist(lists_always_powers, PowerLists).
test(every_ceiling_is_in_lowest_terms) :-
    findall(Maximum, (dora_ctpp_oversight_subject(Subject), dora_ctpp_oversight_profile_for(Subject, Profile), ctpp_periodic_penalty_payment_limits(Profile, penalty_limits(Maximum, _), _)), Maximums),
    Maximums = [_|_],
    maplist(lowest_terms, Maximums).

cp_test_names([totality_every_subject_classifies, determinism_every_query_on_every_subject, determinism_of_the_facade_status, citations_follow_the_result_form, cooperation_is_always_a_duty, always_powers_are_always_listed, every_ceiling_is_in_lowest_terms]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
