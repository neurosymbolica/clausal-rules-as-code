% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_codes_and_certification_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__eu_data_protection_gdpr_codes_and_certification_gdpr_codes_and_certification, [decide_gdpr_codes_and_certification/2]).
:- use_module(m__eu_data_protection_gdpr_codes_and_certification_fixtures, [gdpr_codes_and_certification_subject/1, gdpr_codes_and_certification_profile_for/2, gdpr_codes_and_certification_assess/2]).

subject_classifies(Subject) :-
    gdpr_codes_and_certification_subject(Subject),
    gdpr_codes_and_certification_profile_for(Subject, Profile),
    decide_gdpr_codes_and_certification(Profile, _Verdict).

subject_verdict_count(Subject, Count) :-
    findall(Verdict, gdpr_codes_and_certification_assess(Subject, Verdict), Verdicts),
    length(Verdicts, Count).

subject_answer(Subject, Result, Citations) :-
    gdpr_codes_and_certification_subject(Subject),
    gdpr_codes_and_certification_assess(Subject, gdpr_codes_and_certification_verdict(Result, Citations)).

result_kind(indeterminate(_Keys), open).
result_kind(needs_legal_review(_Reason, _Context), open).
result_kind(input_problems(_Problems), open).
result_kind(certification_result(_Validity, _Transfer), final).
result_kind(code_result(_Monitoring, _Transfer), final).
result_kind(Result, final) :-
    atom(Result).

citation_vocabulary([eu_reg_2016_679_art_40_2, eu_reg_2016_679_art_40_3, eu_reg_2016_679_art_40_4, eu_reg_2016_679_art_40_5, eu_reg_2016_679_art_40_9, eu_reg_2016_679_art_41_1, eu_reg_2016_679_art_41_2, eu_reg_2016_679_art_41_2_a, eu_reg_2016_679_art_41_2_b, eu_reg_2016_679_art_41_2_c, eu_reg_2016_679_art_41_2_d, eu_reg_2016_679_art_41_4, eu_reg_2016_679_art_41_5, eu_reg_2016_679_art_41_6, eu_reg_2016_679_art_42_2, eu_reg_2016_679_art_42_4, eu_reg_2016_679_art_42_5, eu_reg_2016_679_art_42_7, eu_reg_2016_679_art_43_1, eu_reg_2016_679_art_43_1_a, eu_reg_2016_679_art_43_1_b, eu_reg_2016_679_art_43_2, eu_reg_2016_679_art_43_2_a, eu_reg_2016_679_art_43_2_b, eu_reg_2016_679_art_43_2_c, eu_reg_2016_679_art_43_2_d, eu_reg_2016_679_art_43_2_e, eu_reg_2016_679_art_43_4, eu_reg_2016_679_art_43_7]).

test(totality_every_subject_classifies) :-
    findall(Subject, gdpr_codes_and_certification_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(the_subject_set_is_not_empty) :-
    findall(Subject, gdpr_codes_and_certification_subject(Subject), Subjects),
    Subjects = [_, _|_].
test(determinism_every_subject_has_exactly_one_answer) :-
    findall(Subject, gdpr_codes_and_certification_subject(Subject), Subjects),
    findall(Subject, (gdpr_codes_and_certification_subject(Subject), subject_verdict_count(Subject, 1)), DeterminateSubjects),
    DeterminateSubjects == Subjects.
test(open_and_final_answers_both_occur) :-
    subject_answer(certification_issuer_missing, OpenResult, []),
    result_kind(OpenResult, open),
    subject_answer(certification_within_maximum_period, FinalResult, [_Citation|_Citations]),
    result_kind(FinalResult, final).
test(unread_keys_do_not_change_the_certification_answer) :-
    subject_answer(certification_with_unread_code_keys, ResultWithExtraKeys, CitationsWithExtraKeys),
    subject_answer(certification_within_maximum_period, Result, Citations),
    ResultWithExtraKeys == Result,
    CitationsWithExtraKeys == Citations.
test(article_41_6_is_not_read_for_the_monitoring_body) :-
    subject_answer(monitoring_body_beside_public_authority_code, ResultBesideCode, _CitationsBesideCode),
    subject_answer(monitoring_body_conditions_met, Result, _Citations),
    ResultBesideCode == Result.
test(the_same_profile_answers_each_question_on_its_own) :-
    subject_answer(code_for_public_authority_beside_monitoring_body, CodeResult, _CodeCitations),
    CodeResult == code_result(article_41_not_applicable, not_relied_on_for_transfers),
    subject_answer(monitoring_body_beside_public_authority_code, AccreditationResult, _AccreditationCitations),
    AccreditationResult == accreditation_conditions_met.

test(no_subject_has_other_than_one_answer, fail) :-
    gdpr_codes_and_certification_subject(Subject),
    subject_verdict_count(Subject, Count),
    dif(Count, 1).
test(open_answers_carry_no_citations, fail) :-
    subject_answer(_Subject, Result, Citations),
    result_kind(Result, open),
    dif(Citations, []).
test(final_answers_carry_citations, fail) :-
    subject_answer(_Subject, Result, []),
    result_kind(Result, final).
test(final_citations_are_in_the_vocabulary, fail) :-
    subject_answer(_Subject, Result, Citations),
    result_kind(Result, final),
    member(cite(Key), Citations),
    citation_vocabulary(Vocabulary),
    memberd_t(Key, Vocabulary, false).
test(final_citations_are_listed_once_each, fail) :-
    subject_answer(_Subject, Result, Citations),
    result_kind(Result, final),
    sort(Citations, CitationSet),
    length(Citations, CitationCount),
    length(CitationSet, DistinctCount),
    dif(CitationCount, DistinctCount).

cp_test_names([totality_every_subject_classifies, the_subject_set_is_not_empty, determinism_every_subject_has_exactly_one_answer, open_and_final_answers_both_occur, unread_keys_do_not_change_the_certification_answer, article_41_6_is_not_read_for_the_monitoring_body, the_same_profile_answers_each_question_on_its_own]).
cp_test_fail_names([no_subject_has_other_than_one_answer, open_answers_carry_no_citations, final_answers_carry_citations, final_citations_are_in_the_vocabulary, final_citations_are_listed_once_each]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
