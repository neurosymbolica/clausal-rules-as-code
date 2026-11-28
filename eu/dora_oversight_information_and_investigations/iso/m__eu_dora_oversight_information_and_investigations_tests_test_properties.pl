% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_oversight_information_and_investigations_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [subtract/3, clausal_msort/2]).
:- use_module(m__eu_dora_oversight_information_and_investigations_kernel, [dora_oversight_information_and_investigations_input_problems/2]).
:- use_module(m__eu_dora_oversight_information_and_investigations_dora_oversight_information_and_investigations, [ctpp_oversight_powers/3, ctpp_oversight_act_content_status/3, ctpp_oversight_duties_required/3, ctpp_information_decision_time_limit_status/3, ctpp_lead_overseer_duties_to_provider/3, ctpp_recommendation_period_status/3, decide_dora_oversight_information_and_investigations/2]).
:- use_module(m__eu_dora_oversight_information_and_investigations_fixtures, [dora_oversight_information_and_investigations_subject/1, dora_oversight_information_and_investigations_profile_for/2]).

query_name(ctpp_oversight_powers).
query_name(ctpp_oversight_act_content_status).
query_name(ctpp_oversight_duties_required).
query_name(ctpp_information_decision_time_limit_status).
query_name(ctpp_lead_overseer_duties_to_provider).
query_name(ctpp_recommendation_period_status).

subject_classifies(Subject) :-
    dora_oversight_information_and_investigations_subject(Subject),
    dora_oversight_information_and_investigations_profile_for(Subject, Profile),
    decide_dora_oversight_information_and_investigations(Profile, _Verdict).

test(totality_every_subject_classifies) :-
    findall(Subject, dora_oversight_information_and_investigations_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_exactly_one_verdict) :-
    findall(Count, (dora_oversight_information_and_investigations_subject(Subject), dora_oversight_information_and_investigations_profile_for(Subject, Profile), findall(Verdict, decide_dora_oversight_information_and_investigations(Profile, Verdict), Verdicts), length(Verdicts, Count)), Counts),
    Counts = [_|_],
    sort(Counts, [1]).
test(every_query_gives_exactly_one_solution_on_every_fixture) :-
    findall(Count, (dora_oversight_information_and_investigations_subject(Subject), dora_oversight_information_and_investigations_profile_for(Subject, Profile), query_name(Query), findall(Result, call(Query, Profile, Result, _), Results), length(Results, Count)), Counts),
    length(Counts, CountTotal),
    CountTotal > 6,
    sort(Counts, [1]).
test(the_input_check_gives_exactly_one_solution_on_every_fixture) :-
    findall(Count, (dora_oversight_information_and_investigations_subject(Subject), dora_oversight_information_and_investigations_profile_for(Subject, Profile), findall(Problems, dora_oversight_information_and_investigations_input_problems(Profile, Problems), ProblemLists), length(ProblemLists, Count)), Counts),
    Counts = [_|_],
    sort(Counts, [1]).
test(every_answer_is_well_formed) :-
    findall(Result - Citations, (dora_oversight_information_and_investigations_subject(Subject), dora_oversight_information_and_investigations_profile_for(Subject, Profile), query_name(Query), call(Query, Profile, Result, Citations)), Answers),
    Answers = [_|_],
    maplist(well_formed_answer, Answers).
test(the_not_designated_citations_ignore_other_keys) :-
    ctpp_oversight_powers([attribute(provider_designated_as_critical, false)], not_designated_as_critical, BareCitations),
    ctpp_oversight_powers([attribute(provider_designated_as_critical, false), attribute(oversight_activity, inspection), attribute(exercise_location, third_country), attribute(provider_consents_to_third_country_inspection, false)], not_designated_as_critical, FullerCitations),
    sort(BareCitations, SortedCitations),
    sort(FullerCitations, SortedCitations).
test(third_country_inspection_powers_are_among_the_union_powers) :-
    dora_oversight_information_and_investigations_profile_for(union_inspection, UnionProfile),
    ctpp_oversight_powers(UnionProfile, powers(UnionPowers), _),
    dora_oversight_information_and_investigations_profile_for(third_country_inspection_all_conditions_met, ThirdCountryProfile),
    ctpp_oversight_powers(ThirdCountryProfile, powers(ThirdCountryPowers), _),
    subtract(ThirdCountryPowers, UnionPowers, []),
    subtract(UnionPowers, ThirdCountryPowers, [seal_premises_books_or_records]).
test(third_country_investigation_powers_are_among_the_union_powers) :-
    dora_oversight_information_and_investigations_profile_for(union_general_investigation, UnionProfile),
    ctpp_oversight_powers(UnionProfile, powers(UnionPowers), _),
    dora_oversight_information_and_investigations_profile_for(third_country_investigation_all_conditions_met, ThirdCountryProfile),
    ctpp_oversight_powers(ThirdCountryProfile, powers(ThirdCountryPowers), _),
    subtract(ThirdCountryPowers, UnionPowers, []),
    subtract(UnionPowers, ThirdCountryPowers, [summon_representatives_for_explanations, request_telephone_and_data_traffic_records]).
test(an_unread_key_never_changes_the_recommendation_answer) :-
    ctpp_recommendation_period_status([attribute(provider_designated_as_critical, true), attribute(investigation_or_inspection_completed_on, date(2026, 1, 31)), attribute(assessment_date, date(2026, 4, 30))], FirstResult, FirstCitations),
    ctpp_recommendation_period_status([attribute(provider_designated_as_critical, true), attribute(investigation_or_inspection_completed_on, date(2026, 1, 31)), attribute(assessment_date, date(2026, 4, 30)), attribute(oversight_act, inspection_decision)], SecondResult, SecondCitations),
    FirstResult == SecondResult,
    FirstCitations == SecondCitations,
    FirstResult == recommendation_period_running(date(2026, 4, 30)).

final_result(not_designated_as_critical).
final_result(third_country_powers_not_available).
final_result(powers([_|_])).
final_result(content_complete).
final_result(content_lacking([_|_])).
final_result(no_duty_under_articles_37_to_39).
final_result(required([_|_])).
final_result(information_supplied_within_time_limit).
final_result(information_incomplete).
final_result(information_not_supplied_within_time_limit).
final_result(time_limit_running(date(_, _, _))).
final_result(no_lead_overseer_duty_to_provider).
final_result(lead_overseer_duties([_|_])).
final_result(recommendation_period_running(date(_, _, _))).
final_result(recommendation_period_ended(date(_, _, _))).
final_result(recommendation_period_not_started(date(_, _, _))).

canonical_citation(cite(CitationKey)) :-
    atom(CitationKey),
    sub_atom(CitationKey, 0, _, _, eu_reg_2022_2554_art_).

well_formed_answer(indeterminate([MissingKey]) - []) :-
    atom(MissingKey).
well_formed_answer(input_problems([_|_]) - []).
well_formed_answer(Result - [FirstCitation|OtherCitations]) :-
    final_result(Result),
    maplist(canonical_citation, [FirstCitation|OtherCitations]),
    clausal_msort([FirstCitation|OtherCitations], OrderedCitations),
    sort([FirstCitation|OtherCitations], OrderedCitations).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_exactly_one_verdict, every_query_gives_exactly_one_solution_on_every_fixture, the_input_check_gives_exactly_one_solution_on_every_fixture, every_answer_is_well_formed, the_not_designated_citations_ignore_other_keys, third_country_inspection_powers_are_among_the_union_powers, third_country_investigation_powers_are_among_the_union_powers, an_unread_key_never_changes_the_recommendation_answer]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
