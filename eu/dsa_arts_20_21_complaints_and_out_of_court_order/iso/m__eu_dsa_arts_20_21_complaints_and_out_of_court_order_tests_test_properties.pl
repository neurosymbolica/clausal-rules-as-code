% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(formalize_lib, [not_member/2]).
:- use_module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_dsa_arts_20_21_complaints_and_out_of_court_order, [decide_dsa_arts_20_21_complaints_and_out_of_court_order/2, section_3_application_status/4, art_20_1_complaint_access_status/4, art_20_4_complaint_handling_status/4, art_20_5_6_complaint_decision_status/4, art_21_1_out_of_court_information_status/4, art_21_2_out_of_court_engagement_status/4, art_21_5_out_of_court_fees_status/4]).
:- use_module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_fixtures, [dsa_arts_20_21_complaints_and_out_of_court_order_subject/1, dsa_arts_20_21_complaints_and_out_of_court_order_profile_for/2]).

subject_profile(Subject, Profile) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_subject(Subject),
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(Subject, Profile).

contract_query(section_3_application).
contract_query(complaint_access).
contract_query(complaint_handling).
contract_query(complaint_decision).
contract_query(out_of_court_information).
contract_query(out_of_court_engagement).
contract_query(out_of_court_fees).

query_call(section_3_application, Profile, Result, Basis, Citations) :-
    section_3_application_status(Profile, Result, Basis, Citations).
query_call(complaint_access, Profile, Result, Basis, Citations) :-
    art_20_1_complaint_access_status(Profile, Result, Basis, Citations).
query_call(complaint_handling, Profile, Result, Basis, Citations) :-
    art_20_4_complaint_handling_status(Profile, Result, Basis, Citations).
query_call(complaint_decision, Profile, Result, Basis, Citations) :-
    art_20_5_6_complaint_decision_status(Profile, Result, Basis, Citations).
query_call(out_of_court_information, Profile, Result, Basis, Citations) :-
    art_21_1_out_of_court_information_status(Profile, Result, Basis, Citations).
query_call(out_of_court_engagement, Profile, Result, Basis, Citations) :-
    art_21_2_out_of_court_engagement_status(Profile, Result, Basis, Citations).
query_call(out_of_court_fees, Profile, Result, Basis, Citations) :-
    art_21_5_out_of_court_fees_status(Profile, Result, Basis, Citations).

query_answer(Query, Subject, Result, Basis, Citations) :-
    contract_query(Query),
    subject_profile(Subject, Profile),
    query_call(Query, Profile, Result, Basis, Citations).

answer_count(Query, Subject, AnswerCount) :-
    contract_query(Query),
    subject_profile(Subject, Profile),
    findall(Result - Basis - Citations, query_call(Query, Profile, Result, Basis, Citations), Answers),
    length(Answers, AnswerCount).

final_results([section_3_applies, section_3_not_applicable, art_20_1_complaint_access_compliant, art_20_1_complaint_access_not_compliant, art_20_1_complaint_access_not_required, art_20_4_complaint_handling_compliant, art_20_4_complaint_handling_not_compliant, art_20_4_complaint_handling_not_required, art_20_5_6_complaint_decision_compliant, art_20_5_6_complaint_decision_not_compliant, art_20_5_6_complaint_decision_not_required, art_21_1_out_of_court_information_compliant, art_21_1_out_of_court_information_not_compliant, art_21_1_out_of_court_information_not_required, art_21_2_engagement_compliant, art_21_2_engagement_not_compliant, art_21_2_engagement_not_required, art_21_5_provider_bears_fees_and_reimburses_expenses, art_21_5_recipient_not_required_to_reimburse, art_21_5_reimbursement_exemption_not_available, art_21_5_fee_rule_not_applicable]).

final_result(Result) :-
    final_results(Results),
    member(Result, Results).

open_status(indeterminate(_)).
open_status(needs_legal_review(_, _)).
open_status(input_problems(_)).

result_basis_fact(section_3_not_applicable, designated_as_very_large_online_platform).
result_basis_fact(art_21_2_engagement_compliant, selected_out_of_court_body_certified).
result_basis_fact(art_21_2_engagement_not_compliant, selected_out_of_court_body_certified).
result_basis_fact(art_21_5_provider_bears_fees_and_reimburses_expenses, selected_out_of_court_body_certified).
result_basis_fact(art_21_5_recipient_not_required_to_reimburse, selected_out_of_court_body_certified).
result_basis_fact(art_21_5_reimbursement_exemption_not_available, selected_out_of_court_body_certified).

basis_results([section_3_not_applicable, art_21_2_engagement_compliant, art_21_2_engagement_not_compliant, art_21_5_provider_bears_fees_and_reimburses_expenses, art_21_5_recipient_not_required_to_reimburse, art_21_5_reimbursement_exemption_not_available]).

subject_classifies(Subject) :-
    subject_profile(Subject, Profile),
    decide_dsa_arts_20_21_complaints_and_out_of_court_order(Profile, _Verdict).

verdict_count(Subject, VerdictCount) :-
    subject_profile(Subject, Profile),
    findall(Verdict, decide_dsa_arts_20_21_complaints_and_out_of_court_order(Profile, Verdict), Verdicts),
    length(Verdicts, VerdictCount).

final_citation_answers(Answers) :-
    findall(Query - Result - CitationSet, (query_answer(Query, _, Result, _, Citations), final_result(Result), sort(Citations, CitationSet)), RawAnswers),
    sort(RawAnswers, Answers).

test(totality_every_subject_classifies) :-
    findall(Subject, dsa_arts_20_21_complaints_and_out_of_court_order_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_exactly_one_verdict) :-
    findall(VerdictCount, verdict_count(_, VerdictCount), VerdictCounts),
    sort(VerdictCounts, [1]).
test(every_query_answers_every_subject_exactly_once) :-
    findall(Subject, dsa_arts_20_21_complaints_and_out_of_court_order_subject(Subject), Subjects),
    length(Subjects, SubjectCount),
    findall(Query, contract_query(Query), Queries),
    length(Queries, QueryCount),
    ExpectedCount #= SubjectCount * QueryCount,
    findall(AnswerCount, answer_count(_, _, AnswerCount), AnswerCounts),
    length(AnswerCounts, ExpectedCount),
    sort(AnswerCounts, [1]).
test(a_final_result_with_citations_exists) :-
    query_answer(complaint_access, large_provider_fully_compliant, art_20_1_complaint_access_compliant, [], [_|_]).
test(the_final_citation_answers_are_collected) :-
    final_citation_answers([_|_]).
test(a_final_result_with_an_outside_fact_basis_exists) :-
    query_answer(section_3_application, micro_enterprise_not_designated, section_3_not_applicable, [outside_fact(designated_as_very_large_online_platform, attested(false, _))], _).
test(an_open_answer_exists) :-
    query_answer(section_3_application, empty_profile, indeterminate([provider_qualifies_as_micro_or_small_enterprise]), [], []).

test(determinism_no_subject_has_two_verdicts, fail) :-
    verdict_count(_, VerdictCount),
    dif(VerdictCount, 1).
test(no_query_answers_a_subject_other_than_once, fail) :-
    answer_count(_, _, AnswerCount),
    dif(AnswerCount, 1).
test(no_final_result_has_empty_citations, fail) :-
    query_answer(_, _, Result, _, []),
    final_result(Result).
test(no_final_citation_list_repeats_a_citation, fail) :-
    query_answer(_, _, Result, _, Citations),
    final_result(Result),
    sort(Citations, CitationSet),
    length(CitationSet, SetLength),
    length(Citations, ListLength),
    dif(SetLength, ListLength).
test(every_citation_is_a_cite_term, fail) :-
    query_answer(_, _, _, _, Citations),
    member(Citation, Citations),
    Citation \= cite(_).
test(a_final_result_never_carries_two_citation_sets, fail) :-
    final_citation_answers(Answers),
    member(Query - Result - FirstSet, Answers),
    member(Query - Result - SecondSet, Answers),
    dif(FirstSet, SecondSet).
test(only_the_six_results_name_a_basis, fail) :-
    query_answer(_, _, Result, [_|_], _),
    final_result(Result),
    basis_results(BasisResults),
    not_member(Result, BasisResults).
test(the_six_results_name_their_one_outside_fact, fail) :-
    query_answer(_, _, Result, Basis, _),
    result_basis_fact(Result, FactKey),
    Basis \= [outside_fact(FactKey, attested(_, _))].
test(no_open_answer_carries_citations, fail) :-
    query_answer(_, _, Result, _, [_|_]),
    open_status(Result).
test(no_open_answer_carries_a_basis, fail) :-
    query_answer(_, _, Result, [_|_], _),
    open_status(Result).
test(an_indeterminate_answer_names_exactly_one_key, fail) :-
    query_answer(_, _, indeterminate(MissingKeys), _, _),
    MissingKeys \= [_].

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_exactly_one_verdict, every_query_answers_every_subject_exactly_once, a_final_result_with_citations_exists, the_final_citation_answers_are_collected, a_final_result_with_an_outside_fact_basis_exists, an_open_answer_exists]).
cp_test_fail_names([determinism_no_subject_has_two_verdicts, no_query_answers_a_subject_other_than_once, no_final_result_has_empty_citations, no_final_citation_list_repeats_a_citation, every_citation_is_a_cite_term, a_final_result_never_carries_two_citation_sets, only_the_six_results_name_a_basis, the_six_results_name_their_one_outside_fact, no_open_answer_carries_citations, no_open_answer_carries_a_basis, an_indeterminate_answer_names_exactly_one_key]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
