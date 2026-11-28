% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_third_party_contract_policy_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_dora_ict_third_party_contract_policy, [ict_third_party_contract_policy_duties_required/3, ict_third_party_contract_policy_duties_complete/3, ict_third_party_contract_policy_duties_outstanding/3, decide_dora_ict_third_party_contract_policy/2]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_fixtures, [dora_ict_third_party_contract_policy_subject/1, dora_ict_third_party_contract_policy_profile_for/2]).

subject_classifies(Subject) :-
    dora_ict_third_party_contract_policy_subject(Subject),
    dora_ict_third_party_contract_policy_profile_for(Subject, Profile),
    decide_dora_ict_third_party_contract_policy(Profile, _Verdict).

subject_answers_once(Subject) :-
    dora_ict_third_party_contract_policy_subject(Subject),
    dora_ict_third_party_contract_policy_profile_for(Subject, Profile),
    findall(Result - Citations, ict_third_party_contract_policy_duties_required(Profile, Result, Citations), [_]),
    findall(Result - Citations, ict_third_party_contract_policy_duties_complete(Profile, Result, Citations), [_]),
    findall(Result - Citations, ict_third_party_contract_policy_duties_outstanding(Profile, Result, Citations), [_]).

query_answer(Profile, Result, Citations) :-
    ict_third_party_contract_policy_duties_required(Profile, Result, Citations).
query_answer(Profile, Result, Citations) :-
    ict_third_party_contract_policy_duties_complete(Profile, Result, Citations).
query_answer(Profile, Result, Citations) :-
    ict_third_party_contract_policy_duties_outstanding(Profile, Result, Citations).

subject_answer(Subject, Result, Citations) :-
    dora_ict_third_party_contract_policy_subject(Subject),
    dora_ict_third_party_contract_policy_profile_for(Subject, Profile),
    query_answer(Profile, Result, Citations).

status_compound(indeterminate(_MissingKeys)).
status_compound(needs_legal_review(_Reason, _Context)).
status_compound(input_problems(_Problems)).

final_answer(complete).
final_answer(incomplete).
final_answer(policy_not_required).
final_answer(none_outstanding).
final_answer(outstanding(_Duties)).
final_answer(required(_Duties)).

exempt_subject(exempt_microenterprise).
exempt_subject(exempt_article_16_1_entity).

test(totality_every_subject_classifies) :-
    findall(Subject, dora_ict_third_party_contract_policy_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_answers_each_query_once) :-
    findall(Subject, dora_ict_third_party_contract_policy_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_answers_once(Subject), OnceSubjects),
    clausal_msort(OnceSubjects, SubjectSet).
test(every_answer_is_a_final_answer_or_a_status) :-
    findall(Result, subject_answer(_, Result, _), Results),
    maplist(known_result_form, Results).
test(some_status_compound_has_empty_citations) :-
    subject_answer(nothing_stated, indeterminate(_MissingKeys), []).
test(some_final_answer_has_citations) :-
    subject_answer(all_duties_performed_not_parent, complete, [_|_]).
test(an_exemption_settles_every_query) :-
    findall(Result, (exempt_subject(Subject), subject_answer(Subject, Result, _)), Results),
    length(Results, 6),
    sort(Results, [policy_not_required]).
test(complete_and_none_outstanding_coincide_somewhere) :-
    dora_ict_third_party_contract_policy_profile_for(all_duties_performed_parent_undertaking, Profile),
    ict_third_party_contract_policy_duties_complete(Profile, complete, _),
    ict_third_party_contract_policy_duties_outstanding(Profile, none_outstanding, _).
test(incomplete_has_an_outstanding_list_when_all_keys_known) :-
    dora_ict_third_party_contract_policy_profile_for(one_duty_not_performed, Profile),
    ict_third_party_contract_policy_duties_complete(Profile, incomplete, _),
    ict_third_party_contract_policy_duties_outstanding(Profile, outstanding([_|_]), _).

known_result_form(Result) :-
    final_answer(Result).
known_result_form(Result) :-
    status_compound(Result).

test(no_status_compound_carries_citations, fail) :-
    subject_answer(_, Result, [_|_]),
    status_compound(Result).
test(no_final_answer_lacks_citations, fail) :-
    subject_answer(_, Result, []),
    final_answer(Result).
test(complete_never_meets_another_outstanding_answer, fail) :-
    dora_ict_third_party_contract_policy_subject(Subject),
    dora_ict_third_party_contract_policy_profile_for(Subject, Profile),
    ict_third_party_contract_policy_duties_complete(Profile, complete, _),
    ict_third_party_contract_policy_duties_outstanding(Profile, Other, _),
    dif(Other, none_outstanding).
test(none_outstanding_never_meets_another_complete_answer, fail) :-
    dora_ict_third_party_contract_policy_subject(Subject),
    dora_ict_third_party_contract_policy_profile_for(Subject, Profile),
    ict_third_party_contract_policy_duties_outstanding(Profile, none_outstanding, _),
    ict_third_party_contract_policy_duties_complete(Profile, Other, _),
    dif(Other, complete).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_answers_each_query_once, every_answer_is_a_final_answer_or_a_status, some_status_compound_has_empty_citations, some_final_answer_has_citations, an_exemption_settles_every_query, complete_and_none_outstanding_coincide_somewhere, incomplete_has_an_outstanding_list_when_all_keys_known]).
cp_test_fail_names([no_status_compound_carries_citations, no_final_answer_lacks_citations, complete_never_meets_another_outstanding_answer, none_outstanding_never_meets_another_complete_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
