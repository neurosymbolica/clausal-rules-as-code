% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_controller_processor_duties_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_controller_processor_duties_uae_pdpl_controller_processor_duties, [pdpl_dpo_required/3, pdpl_dpia_required/3, pdpl_dpia_content/3, pdpl_controller_record_content/3, pdpl_processor_record_content/3, pdpl_security_measures/3, decide_uae_pdpl_controller_processor_duties/2, uae_pdpl_controller_processor_duties_status/2, uae_pdpl_controller_processor_duties_status_values/1]).
:- use_module(m__ae_uae_pdpl_controller_processor_duties_fixtures, [uae_pdpl_controller_processor_duties_subject/1, uae_pdpl_controller_processor_duties_profile_for/2]).

query_name(pdpl_dpo_required).
query_name(pdpl_dpia_required).
query_name(pdpl_dpia_content).
query_name(pdpl_controller_record_content).
query_name(pdpl_processor_record_content).
query_name(pdpl_security_measures).

subject_classifies(Subject) :-
    uae_pdpl_controller_processor_duties_subject(Subject),
    uae_pdpl_controller_processor_duties_profile_for(Subject, Profile),
    decide_uae_pdpl_controller_processor_duties(Profile, _Verdict).

verdict_count(Subject, Count) :-
    uae_pdpl_controller_processor_duties_profile_for(Subject, Profile),
    findall(Verdict, decide_uae_pdpl_controller_processor_duties(Profile, Verdict), Verdicts),
    length(Verdicts, Count).

subject_query(Subject, Query) :-
    uae_pdpl_controller_processor_duties_subject(Subject),
    query_name(Query).

query_answer(Subject, Query, Result, Citations) :-
    uae_pdpl_controller_processor_duties_profile_for(Subject, Profile),
    call(Query, Profile, Result, Citations).

query_answer_count(Subject, Query, Count) :-
    findall(Result - Citations, query_answer(Subject, Query, Result, Citations), Answers),
    length(Answers, Count).

final_result(officer_required).
final_result(officer_not_required).
final_result(assessment_required).
final_result(assessment_not_required).
final_result(assessment_content_complete).
final_result(record_complete).
final_result(security_measures_met).
final_result(security_standard_not_met).
final_result(assessment_missing_item(_)).
final_result(record_missing_item(_)).
final_result(security_missing_measure(_)).

answer_shape_holds(Result, [_|_]) :-
    final_result(Result).
answer_shape_holds(indeterminate([_]), []).
answer_shape_holds(needs_legal_review(open_textured(_, cite(_)), [inputs_relied_on(_)]), []).
answer_shape_holds(input_problems([_|_]), []).

test(totality_every_subject_classifies) :-
    findall(Subject, uae_pdpl_controller_processor_duties_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_exactly_one_verdict) :-
    findall(Subject, uae_pdpl_controller_processor_duties_subject(Subject), Subjects),
    findall(Subject, (uae_pdpl_controller_processor_duties_subject(Subject), verdict_count(Subject, 1)), OneVerdictSubjects),
    OneVerdictSubjects == Subjects.
test(determinism_every_query_yields_one_answer_on_every_subject) :-
    findall(Subject - Query, subject_query(Subject, Query), Pairs),
    findall(Subject - Query, (subject_query(Subject, Query), query_answer_count(Subject, Query, 1)), OneAnswerPairs),
    OneAnswerPairs == Pairs.
test(every_answer_has_the_citations_its_kind_requires) :-
    findall(Result - Citations, (subject_query(Subject, Query), query_answer(Subject, Query, Result, Citations)), Answers),
    findall(Result - Citations, (subject_query(Subject, Query), query_answer(Subject, Query, Result, Citations), answer_shape_holds(Result, Citations)), WellShaped),
    WellShaped == Answers.
test(the_subjects_reach_every_status_value) :-
    findall(Status, (uae_pdpl_controller_processor_duties_subject(Subject), uae_pdpl_controller_processor_duties_profile_for(Subject, Profile), uae_pdpl_controller_processor_duties_status(Profile, Status)), Statuses),
    sort(Statuses, StatusSet),
    uae_pdpl_controller_processor_duties_status_values(StatusValues),
    sort(StatusValues, StatusValueSet),
    StatusSet == StatusValueSet.
test(the_large_volume_key_requires_both_officer_and_assessment) :-
    pdpl_dpo_required([attribute(processing_on_large_volume_of_sensitive_personal_data, true)], officer_required, _),
    pdpl_dpia_required([attribute(processing_on_large_volume_of_sensitive_personal_data, true)], assessment_required, _).
test(the_controller_record_does_not_read_the_processor_key) :-
    uae_pdpl_controller_processor_duties_profile_for(processor_record_lacks_processor_data, Profile),
    findall(Result - Citations, pdpl_controller_record_content(Profile, Result, Citations), Answers),
    Answers == [record_complete - [cite(uae_pdpl_art_7_4)]].
test(the_officer_query_does_not_read_the_security_keys) :-
    uae_pdpl_controller_processor_duties_profile_for(officer_no_case_holds, Profile),
    append(Profile, [attribute(security_measures_ensure_highest_standard_suitable_for_risks, false)], Extended),
    findall(Result, pdpl_dpo_required(Extended, Result, _), Results),
    Results == [officer_not_required].
test(the_security_query_does_not_read_the_record_keys) :-
    uae_pdpl_controller_processor_duties_profile_for(security_all_measures_with_standard, Profile),
    append(Profile, [attribute(record_gives_controller_data, false)], Extended),
    findall(Result, pdpl_security_measures(Extended, Result, _), Results),
    Results == [security_measures_met].

test(no_subject_yields_two_verdicts, fail) :-
    uae_pdpl_controller_processor_duties_subject(Subject),
    verdict_count(Subject, Count),
    Count > 1.

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_exactly_one_verdict, determinism_every_query_yields_one_answer_on_every_subject, every_answer_has_the_citations_its_kind_requires, the_subjects_reach_every_status_value, the_large_volume_key_requires_both_officer_and_assessment, the_controller_record_does_not_read_the_processor_key, the_officer_query_does_not_read_the_security_keys, the_security_query_does_not_read_the_record_keys]).
cp_test_fail_names([no_subject_yields_two_verdicts]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
