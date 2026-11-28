% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_art27_representative_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_gdpr_art27_representative_uk_gdpr_art27_representative, [decide_uk_gdpr_art27_representative/2, uk_gdpr_territorial_scope/3, representative_designation_duty/3, representative_designation_check/3]).
:- use_module(m__uk_uk_gdpr_art27_representative_kernel, [uk_gdpr_art27_representative_input_problems/2]).
:- use_module(m__uk_uk_gdpr_art27_representative_fixtures, [uk_gdpr_art27_representative_subject/1, uk_gdpr_art27_representative_profile_for/2]).

query_run(territorial_scope, Profile, Result, Citations) :-
    uk_gdpr_territorial_scope(Profile, Result, Citations).
query_run(designation_duty, Profile, Result, Citations) :-
    representative_designation_duty(Profile, Result, Citations).
query_run(designation_check, Profile, Result, Citations) :-
    representative_designation_check(Profile, Result, Citations).

subject_set(SubjectSet) :-
    findall(Subject, uk_gdpr_art27_representative_subject(Subject), Subjects),
    sort(Subjects, SubjectSet).

subject_classifies(Subject) :-
    uk_gdpr_art27_representative_subject(Subject),
    uk_gdpr_art27_representative_profile_for(Subject, Profile),
    decide_uk_gdpr_art27_representative(Profile, _Verdict).

answers_once(Query, Subject) :-
    uk_gdpr_art27_representative_subject(Subject),
    uk_gdpr_art27_representative_profile_for(Subject, Profile),
    findall(Result - Citations, query_run(Query, Profile, Result, Citations), Answers),
    length(Answers, 1).

input_check_once(Subject) :-
    uk_gdpr_art27_representative_subject(Subject),
    uk_gdpr_art27_representative_profile_for(Subject, Profile),
    findall(Problems, uk_gdpr_art27_representative_input_problems(Profile, Problems), [_]).

all_subjects_hold(Property) :-
    subject_set(SubjectSet),
    findall(Subject, call(Property, Subject), Holding),
    sort(Holding, HoldingSet),
    HoldingSet == SubjectSet.

final_result(territorial_scope, applies_by_establishment).
final_result(territorial_scope, applies_by_targeting).
final_result(territorial_scope, applies_by_public_international_law).
final_result(territorial_scope, territorial_scope_not_met).
final_result(designation_duty, required).
final_result(designation_duty, exempt_art27_2_b).
final_result(designation_duty, exempt_art27_2_a).
final_result(designation_duty, not_applicable).
final_result(designation_check, no_representative_designated).
final_result(designation_check, all_requirements_met).
final_result(designation_check, requirements_not_met([_|_])).

answer_shape(_, indeterminate([_]), []).
answer_shape(_, needs_legal_review(open_textured(_, cite(_)), [inputs_relied_on(_)|_]), []).
answer_shape(_, input_problems([_|_]), []).
answer_shape(Query, Result, [_|_]) :-
    final_result(Query, Result).

well_shaped(Query, Subject) :-
    uk_gdpr_art27_representative_profile_for(Subject, Profile),
    query_run(Query, Profile, Result, Citations),
    answer_shape(Query, Result, Citations).

query_citation_keys(territorial_scope, [uk_gdpr_art_3_1, uk_gdpr_art_3_2, uk_gdpr_art_3_3]).
query_citation_keys(designation_duty, [uk_gdpr_art_27_1, uk_gdpr_art_27_2, uk_gdpr_art_27_2_a, uk_gdpr_art_27_2_b]).
query_citation_keys(designation_check, [uk_gdpr_art_27_1, uk_gdpr_art_27_4]).

final_citation_key(Query, Key) :-
    uk_gdpr_art27_representative_subject(Subject),
    uk_gdpr_art27_representative_profile_for(Subject, Profile),
    query_run(Query, Profile, _, Citations),
    member(cite(Key), Citations).

citation_allowed(Query, Key) :-
    query_citation_keys(Query, Allowed),
    member(Key, Allowed).

facade_agrees(Subject) :-
    uk_gdpr_art27_representative_profile_for(Subject, Profile),
    representative_designation_duty(Profile, Result, Citations),
    decide_uk_gdpr_art27_representative(Profile, uk_gdpr_art27_representative_verdict(Status, VerdictCitations)),
    Status == Result,
    VerdictCitations == Citations.

engaged_result(required).
engaged_result(exempt_art27_2_b).
engaged_result(exempt_art27_2_a).

duty_engaged(Subject) :-
    uk_gdpr_art27_representative_subject(Subject),
    uk_gdpr_art27_representative_profile_for(Subject, Profile),
    representative_designation_duty(Profile, Result, _),
    engaged_result(Result).

engaged_and_targeted(Subject) :-
    duty_engaged(Subject),
    uk_gdpr_art27_representative_profile_for(Subject, Profile),
    uk_gdpr_territorial_scope(Profile, applies_by_targeting, _).

test(totality_every_subject_classifies) :-
    all_subjects_hold(subject_classifies).
test(determinism_territorial_scope) :-
    all_subjects_hold(answers_once(territorial_scope)).
test(determinism_designation_duty) :-
    all_subjects_hold(answers_once(designation_duty)).
test(determinism_designation_check) :-
    all_subjects_hold(answers_once(designation_check)).
test(determinism_input_check) :-
    all_subjects_hold(input_check_once).
test(answer_shape_territorial_scope) :-
    all_subjects_hold(well_shaped(territorial_scope)).
test(answer_shape_designation_duty) :-
    all_subjects_hold(well_shaped(designation_duty)).
test(answer_shape_designation_check) :-
    all_subjects_hold(well_shaped(designation_check)).
test(citations_territorial_scope_in_vocabulary) :-
    findall(Key, final_citation_key(territorial_scope, Key), Keys),
    Keys = [_|_],
    maplist(citation_allowed(territorial_scope), Keys).
test(citations_designation_duty_in_vocabulary) :-
    findall(Key, final_citation_key(designation_duty, Key), Keys),
    Keys = [_|_],
    maplist(citation_allowed(designation_duty), Keys).
test(citations_designation_check_in_vocabulary) :-
    findall(Key, final_citation_key(designation_check, Key), Keys),
    Keys = [_|_],
    maplist(citation_allowed(designation_check), Keys).
test(the_facade_verdict_is_the_duty_answer) :-
    all_subjects_hold(facade_agrees).
test(the_duty_is_engaged_only_on_article_3_2) :-
    findall(Subject, duty_engaged(Subject), Engaged),
    sort(Engaged, EngagedSet),
    EngagedSet = [_|_],
    findall(Subject, engaged_and_targeted(Subject), Targeted),
    sort(Targeted, TargetedSet),
    TargetedSet == EngagedSet.

test(a_status_never_carries_citations, fail) :-
    answer_shape(designation_duty, indeterminate([public_authority_or_body]), [cite(uk_gdpr_art_27_1)]).

cp_test_names([totality_every_subject_classifies, determinism_territorial_scope, determinism_designation_duty, determinism_designation_check, determinism_input_check, answer_shape_territorial_scope, answer_shape_designation_duty, answer_shape_designation_check, citations_territorial_scope_in_vocabulary, citations_designation_duty_in_vocabulary, citations_designation_check_in_vocabulary, the_facade_verdict_is_the_duty_answer, the_duty_is_engaged_only_on_article_3_2]).
cp_test_fail_names([a_status_never_carries_citations]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
