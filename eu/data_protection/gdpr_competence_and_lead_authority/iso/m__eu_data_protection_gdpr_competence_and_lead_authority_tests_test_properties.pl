% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_competence_and_lead_authority_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1, clausal_msort/2]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_gdpr_competence_and_lead_authority, [decide_gdpr_competence_and_lead_authority/2, lead_authority_check/3, case_handling_check/3, interlocutor_check/3]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_fixtures, [gdpr_competence_and_lead_authority_subject/1, gdpr_competence_and_lead_authority_profile_for/2]).

query_name(lead_authority_check).
query_name(case_handling_check).
query_name(interlocutor_check).

allowed_citation(lead_authority_check, eu_reg_2016_679_art_55_1).
allowed_citation(lead_authority_check, eu_reg_2016_679_art_55_2).
allowed_citation(lead_authority_check, eu_reg_2016_679_art_56_1).
allowed_citation(case_handling_check, eu_reg_2016_679_art_55_1).
allowed_citation(case_handling_check, eu_reg_2016_679_art_55_2).
allowed_citation(case_handling_check, eu_reg_2016_679_art_56_1).
allowed_citation(case_handling_check, eu_reg_2016_679_art_56_2).
allowed_citation(case_handling_check, eu_reg_2016_679_art_56_3).
allowed_citation(case_handling_check, eu_reg_2016_679_art_56_4).
allowed_citation(case_handling_check, eu_reg_2016_679_art_56_5).
allowed_citation(interlocutor_check, eu_reg_2016_679_art_55_1).
allowed_citation(interlocutor_check, eu_reg_2016_679_art_55_2).
allowed_citation(interlocutor_check, eu_reg_2016_679_art_56_6).

allowed_query_citation(Query - CitationKey) :-
    allowed_citation(Query, CitationKey).

status_result(indeterminate(_)).
status_result(needs_legal_review(_, _)).
status_result(input_problems(_)).

subject_classifies(Subject) :-
    gdpr_competence_and_lead_authority_subject(Subject),
    gdpr_competence_and_lead_authority_profile_for(Subject, Profile),
    decide_gdpr_competence_and_lead_authority(Profile, _Verdict).

subject_query_answer(Subject, Query, Result - Citations) :-
    gdpr_competence_and_lead_authority_subject(Subject),
    gdpr_competence_and_lead_authority_profile_for(Subject, Profile),
    query_name(Query),
    call(Query, Profile, Result, Citations).

answer_count(Subject, Query, Count) :-
    gdpr_competence_and_lead_authority_profile_for(Subject, Profile),
    findall(Result - Citations, call(Query, Profile, Result, Citations), Answers),
    length(Answers, Count).

order_invariant(Subject, Query) :-
    gdpr_competence_and_lead_authority_profile_for(Subject, Profile),
    reverse(Profile, ReversedProfile),
    call(Query, Profile, Result, Citations),
    call(Query, ReversedProfile, ReversedResult, ReversedCitations),
    Result == ReversedResult,
    clausal_msort(Citations, SortedCitations),
    clausal_msort(ReversedCitations, SortedReversedCitations),
    SortedCitations == SortedReversedCitations.

subject_query_pairs(SubjectQueryPairs) :-
    findall(Subject - Query, (gdpr_competence_and_lead_authority_subject(Subject), query_name(Query)), SubjectQueryPairs).

test(totality_every_subject_classifies) :-
    findall(Subject, gdpr_competence_and_lead_authority_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_one_answer_per_query) :-
    subject_query_pairs(SubjectQueryPairs),
    findall(Count, (member(Subject - Query, SubjectQueryPairs), answer_count(Subject, Query, Count)), Counts),
    length(SubjectQueryPairs, PairCount),
    length(Counts, PairCount),
    sort(Counts, [1]).
test(citations_come_from_the_query_vocabulary) :-
    findall(Query - CitationKey, (subject_query_answer(_, Query, _ - Citations), member(cite(CitationKey), Citations)), UsedCitations),
    sort(UsedCitations, UsedCitationSet),
    UsedCitationSet = [_|_],
    maplist(allowed_query_citation, UsedCitationSet).
test(every_status_answer_cites_nothing) :-
    findall(Citations, (subject_query_answer(_, _, Result - Citations), status_result(Result)), StatusCitations),
    sort(StatusCitations, [[]]).
test(every_final_answer_has_a_citation_list) :-
    findall(Citations, subject_query_answer(_, _, competence_result(_, _) - Citations), FinalCitations),
    FinalCitations = [_|_],
    maplist(clausal_is_list, FinalCitations).
test(the_order_of_the_attributes_never_changes_an_answer) :-
    subject_query_pairs(SubjectQueryPairs),
    findall(Subject - Query, (member(Subject - Query, SubjectQueryPairs), order_invariant(Subject, Query)), InvariantPairs),
    InvariantPairs == SubjectQueryPairs.
test(a_key_the_lead_query_does_not_read_never_changes_its_answer) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, BaseProfile),
    gdpr_competence_and_lead_authority_profile_for(sole_interlocutor_no, ExtendedProfile),
    lead_authority_check(BaseProfile, BaseResult, BaseCitations),
    lead_authority_check(ExtendedProfile, ExtendedResult, ExtendedCitations),
    BaseResult == ExtendedResult,
    BaseCitations == ExtendedCitations.

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_one_answer_per_query, citations_come_from_the_query_vocabulary, every_status_answer_cites_nothing, every_final_answer_has_a_citation_list, the_order_of_the_attributes_never_changes_an_answer, a_key_the_lead_query_does_not_read_never_changes_its_answer]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
