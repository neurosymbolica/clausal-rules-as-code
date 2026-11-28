% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_eprivacy_subscriber_features_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [subtract/3]).
:- use_module(m__eu_eprivacy_subscriber_features_eprivacy_subscriber_features, [decide_eprivacy_subscriber_features/2, non_itemised_billing_status/3, calling_line_identification_status/3, line_identification_override_status/3, automatic_call_forwarding_status/3, directory_inclusion_status/3, directory_charge_status/3]).
:- use_module(m__eu_eprivacy_subscriber_features_kernel, [eprivacy_subscriber_features_input_problems/2]).
:- use_module(m__eu_eprivacy_subscriber_features_fixtures, [eprivacy_subscriber_features_subject/1, eprivacy_subscriber_features_profile_for/2]).

query_name(non_itemised_billing_status).
query_name(calling_line_identification_status).
query_name(line_identification_override_status).
query_name(automatic_call_forwarding_status).
query_name(directory_inclusion_status).
query_name(directory_charge_status).

run_query(non_itemised_billing_status, Profile, Result, Citations) :-
    non_itemised_billing_status(Profile, Result, Citations).
run_query(calling_line_identification_status, Profile, Result, Citations) :-
    calling_line_identification_status(Profile, Result, Citations).
run_query(line_identification_override_status, Profile, Result, Citations) :-
    line_identification_override_status(Profile, Result, Citations).
run_query(automatic_call_forwarding_status, Profile, Result, Citations) :-
    automatic_call_forwarding_status(Profile, Result, Citations).
run_query(directory_inclusion_status, Profile, Result, Citations) :-
    directory_inclusion_status(Profile, Result, Citations).
run_query(directory_charge_status, Profile, Result, Citations) :-
    directory_charge_status(Profile, Result, Citations).

canonical_citations([eu_dir_2002_58_art_7_1, eu_dir_2002_58_art_8_1, eu_dir_2002_58_art_8_2, eu_dir_2002_58_art_8_3, eu_dir_2002_58_art_8_4, eu_dir_2002_58_art_8_5, eu_dir_2002_58_art_8_6, eu_dir_2002_58_art_10, eu_dir_2002_58_art_10_a, eu_dir_2002_58_art_10_b, eu_dir_2002_58_art_11, eu_dir_2002_58_art_12_1, eu_dir_2002_58_art_12_2, eu_dir_2002_58_art_12_3, eu_dir_2002_58_art_12_4]).

subject_profile(Subject, Profile) :-
    eprivacy_subscriber_features_subject(Subject),
    eprivacy_subscriber_features_profile_for(Subject, Profile).

subject_classifies(Subject) :-
    subject_profile(Subject, Profile),
    decide_eprivacy_subscriber_features(Profile, _Verdict).

verdict_count(Subject, Count) :-
    subject_profile(Subject, Profile),
    findall(Verdict, decide_eprivacy_subscriber_features(Profile, Verdict), Verdicts),
    length(Verdicts, Count).

query_answer_count(Subject, Query, Count) :-
    subject_profile(Subject, Profile),
    query_name(Query),
    findall(Result - Citations, run_query(Query, Profile, Result, Citations), Answers),
    length(Answers, Count).

result_kind(Result, final) :-
    atom(Result).
result_kind(indeterminate(_), status).
result_kind(needs_legal_review(_, _), status).
result_kind(input_problems(_), status).

citations_kind([], status).
citations_kind([_|_], final).

citation_shape_counts(Citations, CitationCount, KeyCount) :-
    findall(KeyName, member(cite(KeyName), Citations), KeyNames),
    length(Citations, CitationCount),
    length(KeyNames, KeyCount).

input_check_terms([_, [attribute(call_route, within_community)|_], not_a_list, [foo], [_], [attribute(_, true)], [attribute(call_route, _)], [], [attribute(call_route, within_community), attribute(call_route, within_community)]]).

input_check_count(Term, Count) :-
    input_check_terms(Terms),
    member(Term, Terms),
    findall(Problems, eprivacy_subscriber_features_input_problems(Term, Problems), ProblemLists),
    length(ProblemLists, Count).

test(totality_every_subject_classifies) :-
    findall(Subject, eprivacy_subscriber_features_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_verdict_count_is_one) :-
    findall(Count, verdict_count(_, Count), Counts),
    sort(Counts, [1]).
test(determinism_every_query_answer_count_is_one) :-
    findall(Count, query_answer_count(_, _, Count), Counts),
    sort(Counts, [1]).
test(citations_are_canonical_keys_only) :-
    findall(KeyName, (subject_profile(_, Profile), query_name(Query), run_query(Query, Profile, _, Citations), member(cite(KeyName), Citations)), KeyNames),
    sort(KeyNames, KeySet),
    canonical_citations(Canonical),
    subtract(KeySet, Canonical, Extra),
    Extra == [].
test(citations_of_a_final_answer_are_cite_terms) :-
    eprivacy_subscriber_features_profile_for(line_per_call_within_community, Profile),
    calling_line_identification_status(Profile, _, Citations),
    citation_shape_counts(Citations, CitationCount, KeyCount),
    CitationCount == KeyCount,
    CitationCount == 3.
test(a_final_result_is_cited_and_a_status_is_not) :-
    eprivacy_subscriber_features_profile_for(billing_subscriber, Profile),
    non_itemised_billing_status(Profile, FinalResult, FinalCitations),
    result_kind(FinalResult, final),
    citations_kind(FinalCitations, final),
    eprivacy_subscriber_features_profile_for(status_missing_route, MissingProfile),
    calling_line_identification_status(MissingProfile, StatusResult, StatusCitations),
    result_kind(StatusResult, status),
    citations_kind(StatusCitations, status).
test(a_subject_verdict_cites) :-
    eprivacy_subscriber_features_profile_for(billing_non_subscriber, Profile),
    decide_eprivacy_subscriber_features(Profile, eprivacy_subscriber_features_verdict(ineligible, [_|_])).
test(input_check_answer_count_is_one_for_every_term) :-
    findall(Count, input_check_count(_, Count), Counts),
    sort(Counts, [1]).
test(a_key_of_another_query_does_not_change_the_answer) :-
    eprivacy_subscriber_features_profile_for(billing_subscriber, Profile),
    non_itemised_billing_status(Profile, Result, Citations),
    non_itemised_billing_status([attribute(call_route, outside_community), attribute(directory_item, inclusion)|Profile], ExtendedResult, ExtendedCitations),
    Result == ExtendedResult,
    Citations == ExtendedCitations.
test(a_settled_value_decides_before_irrelevant_keys) :-
    findall(Result - Citations, line_identification_override_status([attribute(override_provider_of_public_network_or_service, false), attribute(override_on_temporary_basis, unsure)], Result, Citations), Answers),
    Answers == [not_applicable - [cite(eu_dir_2002_58_art_10), cite(eu_dir_2002_58_art_10_a), cite(eu_dir_2002_58_art_10_b)]].
test(an_irrelevant_unsure_judgement_is_never_referred) :-
    findall(Result - Citations, line_identification_override_status([attribute(override_provider_of_public_network_or_service, true), attribute(override_ground, emergency_call_response), attribute(override_organisation_recognised_for_emergency_calls, true), attribute(override_for_responding_to_emergency_calls, true), attribute(override_on_per_line_basis, true), attribute(override_calls_malicious_or_nuisance, unsure)], Result, Citations), Answers),
    Answers == [override_allowed - [cite(eu_dir_2002_58_art_10), cite(eu_dir_2002_58_art_10_a), cite(eu_dir_2002_58_art_10_b)]].

test(determinism_no_subject_has_another_verdict_count, fail) :-
    verdict_count(_, Count),
    dif(Count, 1).
test(determinism_no_query_answers_other_than_once, fail) :-
    query_answer_count(_, _, Count),
    dif(Count, 1).
test(no_citation_is_other_than_a_cite_term, fail) :-
    subject_profile(_, Profile),
    query_name(Query),
    run_query(Query, Profile, _, Citations),
    citation_shape_counts(Citations, CitationCount, KeyCount),
    dif(CitationCount, KeyCount).
test(no_result_kind_disagrees_with_its_citations, fail) :-
    subject_profile(_, Profile),
    query_name(Query),
    run_query(Query, Profile, Result, Citations),
    result_kind(Result, ResultKind),
    citations_kind(Citations, CitationKind),
    dif(ResultKind, CitationKind).
test(no_subject_verdict_lacks_citations_unless_rejected, fail) :-
    subject_profile(_, Profile),
    decide_eprivacy_subscriber_features(Profile, eprivacy_subscriber_features_verdict(Status, [])),
    dif(Status, rejected_input).
test(input_check_never_answers_other_than_once, fail) :-
    input_check_count(_, Count),
    dif(Count, 1).

cp_test_names([totality_every_subject_classifies, determinism_every_verdict_count_is_one, determinism_every_query_answer_count_is_one, citations_are_canonical_keys_only, citations_of_a_final_answer_are_cite_terms, a_final_result_is_cited_and_a_status_is_not, a_subject_verdict_cites, input_check_answer_count_is_one_for_every_term, a_key_of_another_query_does_not_change_the_answer, a_settled_value_decides_before_irrelevant_keys, an_irrelevant_unsure_judgement_is_never_referred]).
cp_test_fail_names([determinism_no_subject_has_another_verdict_count, determinism_no_query_answers_other_than_once, no_citation_is_other_than_a_cite_term, no_result_kind_disagrees_with_its_citations, no_subject_verdict_lacks_citations_unless_rejected, input_check_never_answers_other_than_once]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
