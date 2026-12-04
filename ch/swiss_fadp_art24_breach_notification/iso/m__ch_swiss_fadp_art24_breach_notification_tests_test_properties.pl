% SPDX-License-Identifier: EUPL-1.2
:- module(m__ch_swiss_fadp_art24_breach_notification_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__ch_swiss_fadp_art24_breach_notification_swiss_fadp_art24_breach_notification, [decide_swiss_fadp_art24_breach_notification/2, swiss_controller_report_to_commissioner/3, swiss_processor_report_to_controller/3, swiss_information_of_data_subject/3, eu_controller_notification_to_supervisory_authority/3, compare_swiss_eu_authority_notification/5, breach_report_content_check/3, data_subject_information_content_check/3]).
:- use_module(m__ch_swiss_fadp_art24_breach_notification_fixtures, [swiss_fadp_art24_breach_notification_subject/1, swiss_fadp_art24_breach_notification_profile_for/2]).

subject_classifies(Subject) :-
    swiss_fadp_art24_breach_notification_subject(Subject),
    swiss_fadp_art24_breach_notification_profile_for(Subject, Profile),
    decide_swiss_fadp_art24_breach_notification(Profile, _Verdict).

query_name(controller_report).
query_name(processor_report).
query_name(data_subject_information).
query_name(union_notification).
query_name(comparison).
query_name(report_content).
query_name(information_content).

query_answer(controller_report, Profile, Result, Citations) :-
    swiss_controller_report_to_commissioner(Profile, Result, Citations).
query_answer(processor_report, Profile, Result, Citations) :-
    swiss_processor_report_to_controller(Profile, Result, Citations).
query_answer(data_subject_information, Profile, Result, Citations) :-
    swiss_information_of_data_subject(Profile, Result, Citations).
query_answer(union_notification, Profile, Result, Citations) :-
    eu_controller_notification_to_supervisory_authority(Profile, Result, Citations).
query_answer(comparison, Profile, Difference, ChangedBy) :-
    compare_swiss_eu_authority_notification(Profile, _SwissResult, _EuResult, Difference, ChangedBy).
query_answer(report_content, Profile, Result, Citations) :-
    breach_report_content_check(Profile, Result, Citations).
query_answer(information_content, Profile, Result, Citations) :-
    data_subject_information_content_check(Profile, Result, Citations).

allowed_citations(controller_report, [ch_fadp_art_5_h, ch_fadp_art_24_1]).
allowed_citations(processor_report, [ch_fadp_art_5_h, ch_fadp_art_24_3]).
allowed_citations(data_subject_information, [ch_fadp_art_5_h, ch_fadp_art_24_4, ch_fadp_art_24_5, ch_fadp_art_24_5_a, ch_fadp_art_24_5_b, ch_fadp_art_24_5_c]).
allowed_citations(union_notification, [eu_reg_2016_679_art_33_1]).
allowed_citations(comparison, [ch_fadp_art_5_h, ch_fadp_art_24_1, eu_reg_2016_679_art_33_1]).
allowed_citations(report_content, [ch_fadp_art_24_2, ch_fadp_ord_art_15_1, ch_fadp_ord_art_15_1_a, ch_fadp_ord_art_15_1_b, ch_fadp_ord_art_15_1_c, ch_fadp_ord_art_15_1_d, ch_fadp_ord_art_15_1_e, ch_fadp_ord_art_15_1_f, ch_fadp_ord_art_15_1_g]).
allowed_citations(information_content, [ch_fadp_ord_art_15_1_a, ch_fadp_ord_art_15_1_e, ch_fadp_ord_art_15_1_f, ch_fadp_ord_art_15_1_g, ch_fadp_ord_art_15_3]).

status_term(indeterminate(_)).
status_term(needs_legal_review(_, _)).
status_term(input_problems(_)).
status_term(not_comparable).

final_term(authority_notification_required).
final_term(authority_notification_not_required).
final_term(report_to_controller_required).
final_term(report_to_controller_not_required).
final_term(information_of_data_subject_required).
final_term(information_of_data_subject_not_required).
final_term(information_of_data_subject_may_be_restricted_deferred_or_omitted).
final_term(all_requirements_met).
final_term(requirements_not_met(_)).

answer_count(Subject, QueryName, Count) :-
    swiss_fadp_art24_breach_notification_subject(Subject),
    swiss_fadp_art24_breach_notification_profile_for(Subject, Profile),
    query_name(QueryName),
    findall(Result - Citations, query_answer(QueryName, Profile, Result, Citations), Answers),
    length(Answers, Count).

test(totality_every_subject_classifies) :-
    findall(Subject, swiss_fadp_art24_breach_notification_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_answers_each_subject_exactly_once) :-
    findall(Count, answer_count(_, _, Count), Counts),
    sort(Counts, [1]).
test(totality_every_query_answers_every_subject) :-
    findall(Subject, swiss_fadp_art24_breach_notification_subject(Subject), Subjects),
    length(Subjects, SubjectCount),
    findall(QueryName, query_name(QueryName), QueryNames),
    length(QueryNames, QueryCount),
    findall(Subject - QueryName, answer_count(Subject, QueryName, 1), AnsweredPairs),
    length(AnsweredPairs, AnsweredCount),
    AnsweredCount #= SubjectCount * QueryCount.
test(citations_are_drawn_from_the_vocabulary) :-
    swiss_fadp_art24_breach_notification_profile_for(high_risk_breach, Profile),
    query_answer(controller_report, Profile, _, [cite(FirstKey)|_]),
    allowed_citations(controller_report, AllowedKeys),
    memberd_t(FirstKey, AllowedKeys, true).
test(a_not_final_answer_has_empty_citations) :-
    swiss_fadp_art24_breach_notification_profile_for(breach_risk_unsure, Profile),
    query_answer(controller_report, Profile, Result, []),
    status_term(Result).
test(a_final_answer_has_citations) :-
    swiss_fadp_art24_breach_notification_profile_for(report_complete, Profile),
    query_answer(report_content, Profile, Result, [_|_]),
    final_term(Result).
test(comparison_side_matches_the_query_on_a_referral) :-
    swiss_fadp_art24_breach_notification_profile_for(breach_risk_unsure, Profile),
    compare_swiss_eu_authority_notification(Profile, SwissResult, _, not_comparable, []),
    swiss_controller_report_to_commissioner(Profile, SwissAlone, []),
    SwissResult == SwissAlone.
test(processor_reports_where_the_controller_does) :-
    swiss_fadp_art24_breach_notification_profile_for(high_risk_breach, Profile),
    swiss_controller_report_to_commissioner(Profile, authority_notification_required, _),
    swiss_processor_report_to_controller(Profile, report_to_controller_required, _).
test(citations_fixed_per_final_answer) :-
    swiss_fadp_art24_breach_notification_profile_for(no_breach, NoBreachProfile),
    swiss_fadp_art24_breach_notification_profile_for(low_risk_breach, LowRiskProfile),
    swiss_controller_report_to_commissioner(NoBreachProfile, authority_notification_not_required, NoBreachCitations),
    swiss_controller_report_to_commissioner(LowRiskProfile, authority_notification_not_required, LowRiskCitations),
    NoBreachCitations == LowRiskCitations.

citation_outside_vocabulary(Subject, QueryName, CitationKey) :-
    swiss_fadp_art24_breach_notification_profile_for(Subject, Profile),
    query_name(QueryName),
    query_answer(QueryName, Profile, _, Citations),
    member(cite(CitationKey), Citations),
    allowed_citations(QueryName, AllowedKeys),
    memberd_t(CitationKey, AllowedKeys, false).

test(no_citation_outside_the_vocabulary, fail) :-
    citation_outside_vocabulary(_, _, _).
test(no_not_final_answer_carries_citations, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(_, Profile),
    query_name(QueryName),
    query_answer(QueryName, Profile, Result, [_|_]),
    status_term(Result).
test(no_final_answer_lacks_citations, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(_, Profile),
    query_name(QueryName),
    dif(QueryName, comparison),
    query_answer(QueryName, Profile, Result, []),
    final_term(Result).
test(comparison_copies_the_swiss_side_unchanged, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(_, Profile),
    compare_swiss_eu_authority_notification(Profile, SwissResult, _, _, _),
    swiss_controller_report_to_commissioner(Profile, SwissAlone, _),
    dif(SwissResult, SwissAlone).
test(comparison_copies_the_union_side_unchanged, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(_, Profile),
    compare_swiss_eu_authority_notification(Profile, _, EuResult, _, _),
    eu_controller_notification_to_supervisory_authority(Profile, EuAlone, _),
    dif(EuResult, EuAlone).
test(controller_report_implies_processor_report, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(_, Profile),
    swiss_controller_report_to_commissioner(Profile, authority_notification_required, _),
    swiss_processor_report_to_controller(Profile, ProcessorResult, _),
    dif(ProcessorResult, report_to_controller_required).

cp_test_names([totality_every_subject_classifies, determinism_every_query_answers_each_subject_exactly_once, totality_every_query_answers_every_subject, citations_are_drawn_from_the_vocabulary, a_not_final_answer_has_empty_citations, a_final_answer_has_citations, comparison_side_matches_the_query_on_a_referral, processor_reports_where_the_controller_does, citations_fixed_per_final_answer]).
cp_test_fail_names([no_citation_outside_the_vocabulary, no_not_final_answer_carries_citations, no_final_answer_lacks_citations, comparison_copies_the_swiss_side_unchanged, comparison_copies_the_union_side_unchanged, controller_report_implies_processor_report]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
