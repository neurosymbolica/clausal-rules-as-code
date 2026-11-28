% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_dora_ict_third_party_contract_policy_assessment_and_exit, [ict_third_party_contract_policy_assessment_and_exit_duties_required/3, ict_third_party_contract_policy_assessment_and_exit_duties_complete/3, ict_third_party_contract_policy_assessment_and_exit_duties_outstanding/3, decide_dora_ict_third_party_contract_policy_assessment_and_exit/2]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_fixtures, [dora_ict_third_party_contract_policy_assessment_and_exit_subject/1, dora_ict_third_party_contract_policy_assessment_and_exit_profile_for/2, dora_ict_third_party_contract_policy_assessment_and_exit_expected/3]).

query_name(required).
query_name(complete).
query_name(outstanding).

query_answers(required, Profile, Answers) :-
    findall(Result - Citations, ict_third_party_contract_policy_assessment_and_exit_duties_required(Profile, Result, Citations), Answers).
query_answers(complete, Profile, Answers) :-
    findall(Result - Citations, ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, Result, Citations), Answers).
query_answers(outstanding, Profile, Answers) :-
    findall(Result - Citations, ict_third_party_contract_policy_assessment_and_exit_duties_outstanding(Profile, Result, Citations), Answers).

subject_query(Subject, Query) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_subject(Subject),
    query_name(Query).

subject_query_answers(Subject, Query, Answers) :-
    subject_query(Subject, Query),
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(Subject, Profile),
    query_answers(Query, Profile, Answers).

subject_query_total(Total) :-
    findall(Subject - Query, subject_query(Subject, Query), Pairs),
    length(Pairs, Total).

answer(Query, Subject, Result) :-
    subject_query_answers(Subject, Query, [Result - _]).

subject_classifies(Subject) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_subject(Subject),
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(Subject, Profile),
    decide_dora_ict_third_party_contract_policy_assessment_and_exit(Profile, _Verdict).

test(totality_every_subject_classifies) :-
    findall(Subject, dora_ict_third_party_contract_policy_assessment_and_exit_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_gives_exactly_one_answer_for_every_subject) :-
    findall(Count, (subject_query_answers(_, _, Answers), length(Answers, Count)), Counts),
    subject_query_total(Total),
    length(Counts, Total),
    Counts = [_|_],
    maplist(=(1), Counts).
test(determinism_of_the_facade_verdict) :-
    findall(Count, (dora_ict_third_party_contract_policy_assessment_and_exit_subject(Subject), dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(Subject, Profile), findall(Verdict, decide_dora_ict_third_party_contract_policy_assessment_and_exit(Profile, Verdict), Verdicts), length(Verdicts, Count)), Counts),
    Counts = [_|_],
    maplist(=(1), Counts).
test(every_answer_is_the_fixture_expectation) :-
    findall(Subject - Query, agreeing(Subject, Query), Agreeing),
    subject_query_total(Total),
    length(Agreeing, Total).
test(every_answer_carries_the_citations_of_its_kind) :-
    findall(Subject - Query, fitting(Subject, Query), Fitting),
    subject_query_total(Total),
    length(Fitting, Total).
test(every_citation_is_a_canonical_key) :-
    findall(CitationKey, (subject_query_answers(_, _, [_ - Citations]), member(cite(CitationKey), Citations)), CitationKeys),
    sort(CitationKeys, DistinctKeys),
    DistinctKeys = [_|_],
    citation_vocabulary(Vocabulary),
    maplist(in_vocabulary(Vocabulary), DistinctKeys).
test(every_citation_is_written_once) :-
    findall(Citations, subject_query_answers(_, _, [_ - Citations]), CitationLists),
    CitationLists = [_|_],
    maplist(written_once, CitationLists).
test(every_duty_list_is_in_duty_order) :-
    answer(required, all_performed_with_intra_group, required(FullOrder)),
    findall(Duties, (subject_query_answers(_, _, [Result - _]), duty_list(Result, Duties)), DutyLists),
    DutyLists = [_|_],
    maplist(in_duty_order(FullOrder), DutyLists).
test(complete_and_none_outstanding_agree) :-
    findall(Subject, answer(complete, Subject, complete), CompleteSubjects),
    CompleteSubjects = [_|_],
    findall(Subject, (member(Subject, CompleteSubjects), answer(outstanding, Subject, none_outstanding)), AgreeingSubjects),
    AgreeingSubjects == CompleteSubjects.
test(an_incomplete_entity_never_has_nothing_outstanding) :-
    findall(Result, (answer(complete, Subject, incomplete), answer(outstanding, Subject, Result)), Results),
    Results = [_|_],
    maplist(dif(none_outstanding), Results).
test(an_exemption_answers_every_query_alike) :-
    findall(Subject, answer(complete, Subject, policy_not_required), ExemptSubjects),
    ExemptSubjects = [_|_],
    maplist(exempt_in_every_query, ExemptSubjects).

agreeing(Subject, Query) :-
    subject_query_answers(Subject, Query, [Result - _]),
    dora_ict_third_party_contract_policy_assessment_and_exit_expected(Subject, Query, Expected),
    Result == Expected.

citations_fit(policy_not_required, [cite(eu_reg_2022_2554_art_28_2)]).
citations_fit(complete, Citations) :-
    length(Citations, 17).
citations_fit(incomplete, Citations) :-
    length(Citations, 17).
citations_fit(none_outstanding, Citations) :-
    length(Citations, 17).
citations_fit(required([_|_]), [_|_]).
citations_fit(outstanding([_|_]), [_|_]).
citations_fit(indeterminate([_]), []).
citations_fit(needs_legal_review(open_textured(_, cite(_)), [inputs_relied_on(_)]), []).
citations_fit(input_problems([_|_]), []).

fitting(Subject, Query) :-
    subject_query_answers(Subject, Query, [Result - Citations]),
    citations_fit(Result, Citations).

citation_vocabulary([eu_reg_2024_1773_art_5_1, eu_reg_2024_1773_art_5_2, eu_reg_2024_1773_art_6_1, eu_reg_2024_1773_art_6_2, eu_reg_2024_1773_art_6_3, eu_reg_2024_1773_art_6_4, eu_reg_2024_1773_art_7_1, eu_reg_2024_1773_art_7_2, eu_reg_2024_1773_art_8_1, eu_reg_2024_1773_art_8_2, eu_reg_2024_1773_art_8_3, eu_reg_2024_1773_art_8_4, eu_reg_2024_1773_art_9_1, eu_reg_2024_1773_art_9_2, eu_reg_2024_1773_art_9_3, eu_reg_2024_1773_art_9_4, eu_reg_2024_1773_art_10, eu_reg_2024_1773_art_6_1_a, eu_reg_2024_1773_art_6_1_b, eu_reg_2024_1773_art_6_1_c, eu_reg_2024_1773_art_6_1_d, eu_reg_2024_1773_art_6_1_e, eu_reg_2024_1773_art_6_1_f, eu_reg_2024_1773_art_8_2_a, eu_reg_2024_1773_art_8_2_b, eu_reg_2024_1773_art_8_2_c, eu_reg_2024_1773_art_8_2_d, eu_reg_2024_1773_art_9_2_a, eu_reg_2024_1773_art_9_2_b, eu_reg_2024_1773_art_9_2_c, eu_reg_2024_1773_art_9_2_d, eu_reg_2024_1773_art_9_2_e, eu_reg_2022_2554_art_28_2]).

in_vocabulary(Vocabulary, CitationKey) :-
    member(CitationKey, Vocabulary).

written_once(Citations) :-
    sort(Citations, SortedCitations),
    length(Citations, Count),
    length(SortedCitations, Count).

subsequence([], _).
subsequence([Element|Elements], [Element|Others]) :-
    subsequence(Elements, Others).
subsequence([Element|Elements], [Other|Others]) :-
    dif(Element, Other),
    subsequence([Element|Elements], Others).

duty_list(required(Duties), Duties).
duty_list(outstanding(Duties), Duties).

in_duty_order(FullOrder, Duties) :-
    subsequence(Duties, FullOrder).

exempt_in_every_query(Subject) :-
    answer(required, Subject, policy_not_required),
    answer(outstanding, Subject, policy_not_required).

cp_test_names([totality_every_subject_classifies, determinism_every_query_gives_exactly_one_answer_for_every_subject, determinism_of_the_facade_verdict, every_answer_is_the_fixture_expectation, every_answer_carries_the_citations_of_its_kind, every_citation_is_a_canonical_key, every_citation_is_written_once, every_duty_list_is_in_duty_order, complete_and_none_outstanding_agree, an_incomplete_entity_never_has_nothing_outstanding, an_exemption_answers_every_query_alike]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
