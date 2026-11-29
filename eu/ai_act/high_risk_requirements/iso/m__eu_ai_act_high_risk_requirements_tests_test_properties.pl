% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_high_risk_requirements_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_high_risk_requirements_high_risk_requirements, [decide_high_risk_requirements/2, high_risk_requirements_status_values/1, high_risk_requirements_checklist/2, documentation_element_status/4]).
:- use_module(m__eu_ai_act_high_risk_requirements_fixtures, [high_risk_requirements_subject/1, high_risk_requirements_profile_for/2]).

subject_classifies(Subject) :-
    high_risk_requirements_subject(Subject),
    high_risk_requirements_profile_for(Subject, Profile),
    decide_high_risk_requirements(Profile, _Verdict).

subject_verdict_count(Subject, Count) :-
    high_risk_requirements_profile_for(Subject, Profile),
    findall(Verdict, decide_high_risk_requirements(Profile, Verdict), Verdicts),
    length(Verdicts, Count).

well_cited(Status, Citations) :-
    high_risk_requirements_status_values(StatusValues),
    member(Status, StatusValues),
    Citations = [_|_].
well_cited(indeterminate([_]), []).
well_cited(needs_legal_review(_, _), []).
well_cited(input_problems([_|_]), []).

subject_well_cited(Subject) :-
    high_risk_requirements_subject(Subject),
    high_risk_requirements_profile_for(Subject, Profile),
    decide_high_risk_requirements(Profile, high_risk_requirements_verdict(Status, Citations)),
    well_cited(Status, Citations).

test(totality_every_subject_classifies) :-
    findall(Subject, high_risk_requirements_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_exactly_one_verdict) :-
    findall(Subject - 1, high_risk_requirements_subject(Subject), Expected),
    findall(Subject - Count, (high_risk_requirements_subject(Subject), subject_verdict_count(Subject, Count)), Expected).
test(every_verdict_is_well_cited) :-
    findall(Subject, high_risk_requirements_subject(Subject), Subjects),
    findall(Subject, subject_well_cited(Subject), Subjects).
test(every_citation_is_a_cite_term_of_an_atom) :-
    findall(Citation, (high_risk_requirements_subject(Subject), high_risk_requirements_profile_for(Subject, Profile), decide_high_risk_requirements(Profile, high_risk_requirements_verdict(_, Citations)), member(Citation, Citations)), AllCitations),
    AllCitations = [_|_],
    findall(cite(Key), (member(cite(Key), AllCitations), atom(Key)), AllCitations).
test(before_the_general_date_no_requirement_applies_whatever_is_missing) :-
    Profile = [attribute(system_is_a_high_risk_ai_system_listed_in_annex_iii, true), attribute(system_is_a_high_risk_ai_system_under_article_6_1_and_annex_i, true)],
    high_risk_requirements_checklist(requirement_query(Profile, risk_management_system, date(2027, 12, 1)), Items),
    findall(Result, member(item(_, Result, _), Items), Results),
    length(Results, 9),
    sort(Results, [not_applicable_on_date]).
test(a_system_under_both_routes_takes_the_earlier_date) :-
    Profile = [attribute(system_is_a_high_risk_ai_system_listed_in_annex_iii, true), attribute(system_is_a_high_risk_ai_system_under_article_6_1_and_annex_i, true), attribute(component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027, false), attribute(placed_on_the_market_or_put_into_service_before_the_chapter_iii_date, false)],
    high_risk_requirements_checklist(requirement_query(Profile, record_keeping, date(2028, 1, 1)), Items),
    member(item(record_keeping, requirement_applies, _), Items).
test(the_element_query_reads_no_classification_key) :-
    documentation_element_status([attribute(system_is_a_high_risk_ai_system_listed_in_annex_iii, false)], annex_iv_point_1_a, element_required, _).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_exactly_one_verdict, every_verdict_is_well_cited, every_citation_is_a_cite_term_of_an_atom, before_the_general_date_no_requirement_applies_whatever_is_missing, a_system_under_both_routes_takes_the_earlier_date, the_element_query_reads_no_classification_key]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
