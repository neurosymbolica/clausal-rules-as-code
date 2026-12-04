% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_churches_and_religious_associations_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_kernel, [gdpr_churches_and_religious_associations_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_gdpr_churches_and_religious_associations, [decide_gdpr_churches_and_religious_associations/2, church_rules_continuation/4, church_supervision/4]).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_fixtures, [gdpr_churches_and_religious_associations_subject/1, gdpr_churches_and_religious_associations_profile_for/2]).

profile_of(Subject, Profile) :-
    gdpr_churches_and_religious_associations_profile_for(Subject, Profile).

continuation_count(Subject, Count) :-
    profile_of(Subject, Profile),
    findall(Result - Basis - Citations, church_rules_continuation(Profile, Result, Basis, Citations), Answers),
    length(Answers, Count).

supervision_count(Subject, Count) :-
    profile_of(Subject, Profile),
    findall(Result - Basis - Citations, church_supervision(Profile, Result, Basis, Citations), Answers),
    length(Answers, Count).

verdict_count(Subject, Count) :-
    profile_of(Subject, Profile),
    findall(Verdict, decide_gdpr_churches_and_religious_associations(Profile, Verdict), Verdicts),
    length(Verdicts, Count).

check_count(Subject, Count) :-
    profile_of(Subject, Profile),
    findall(Problems, gdpr_churches_and_religious_associations_input_problems(Profile, Problems), ProblemLists),
    length(ProblemLists, Count).

every_subject_once(Expected) :-
    findall(Subject - 1, gdpr_churches_and_religious_associations_subject(Subject), Expected).

test(determinism_continuation_one_answer_per_subject) :-
    every_subject_once(Expected),
    findall(Subject - Count, (gdpr_churches_and_religious_associations_subject(Subject), continuation_count(Subject, Count)), Counts),
    Counts == Expected.
test(determinism_supervision_one_answer_per_subject) :-
    every_subject_once(Expected),
    findall(Subject - Count, (gdpr_churches_and_religious_associations_subject(Subject), supervision_count(Subject, Count)), Counts),
    Counts == Expected.
test(determinism_facade_one_verdict_per_subject) :-
    every_subject_once(Expected),
    findall(Subject - Count, (gdpr_churches_and_religious_associations_subject(Subject), verdict_count(Subject, Count)), Counts),
    Counts == Expected.
test(determinism_input_check_one_answer_per_subject) :-
    every_subject_once(Expected),
    findall(Subject - Count, (gdpr_churches_and_religious_associations_subject(Subject), check_count(Subject, Count)), Counts),
    Counts == Expected.
test(citation_completeness_every_continuation_answer_is_well_formed) :-
    findall(Subject, gdpr_churches_and_religious_associations_subject(Subject), Subjects),
    findall(Subject, (gdpr_churches_and_religious_associations_subject(Subject), well_formed_continuation_subject(Subject)), WellFormed),
    WellFormed == Subjects.
test(citation_completeness_every_supervision_answer_is_well_formed) :-
    findall(Subject, gdpr_churches_and_religious_associations_subject(Subject), Subjects),
    findall(Subject, (gdpr_churches_and_religious_associations_subject(Subject), well_formed_supervision_subject(Subject)), WellFormed),
    WellFormed == Subjects.
test(totality_every_subject_classifies) :-
    findall(Subject, gdpr_churches_and_religious_associations_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, (gdpr_churches_and_religious_associations_subject(Subject), profile_of(Subject, Profile), decide_gdpr_churches_and_religious_associations(Profile, _Verdict)), Classified),
    sort(Classified, SubjectSet).
test(continuation_ignores_the_supervision_keys) :-
    profile_of(rules_continue_all_conditions_met, PlainProfile),
    profile_of(specific_authority_failing_chapter_vi, SpecificProfile),
    findall(Result - Basis - Citations, church_rules_continuation(PlainProfile, Result, Basis, Citations), PlainAnswers),
    findall(Result - Basis - Citations, church_rules_continuation(SpecificProfile, Result, Basis, Citations), SpecificAnswers),
    PlainAnswers == SpecificAnswers.
test(supervision_ignores_chapter_vi_for_an_authority_not_specific) :-
    profile_of(rules_continue_all_conditions_met, Profile),
    append(Profile, [attribute(specific_authority_fulfils_chapter_vi_conditions, attested(false, attestation(by, at, reason, none)))], ExtendedProfile),
    findall(Result - Basis, church_supervision(Profile, Result, Basis, _), PlainAnswers),
    findall(Result - Basis, church_supervision(ExtendedProfile, Result, Basis, _), ExtendedAnswers),
    PlainAnswers == ExtendedAnswers.
test(absent_is_a_different_world_from_false) :-
    profile_of(body_status_not_stated, AbsentProfile),
    profile_of(not_a_religious_body, FalseProfile),
    church_rules_continuation(AbsentProfile, AbsentResult, _, _),
    church_rules_continuation(FalseProfile, FalseResult, _, _),
    dif(AbsentResult, FalseResult).

well_formed_continuation(church_rules_may_continue_to_apply, [outside_fact(rules_applied_at_entry_into_force_of_the_regulation, attested(true, attestation(_, _, _, _)))], [cite(eu_reg_2016_679_art_91_1)]).
well_formed_continuation(church_rules_not_covered_by_article_91_1, [], [cite(eu_reg_2016_679_art_91_1)]).
well_formed_continuation(indeterminate([_]), [], []).
well_formed_continuation(needs_legal_review(_, _), [], []).
well_formed_continuation(input_problems([_|_]), [], []).

well_formed_supervision(article_91_2_not_engaged, [], [cite(eu_reg_2016_679_art_91_1), cite(eu_reg_2016_679_art_91_2)]).
well_formed_supervision(subject_to_independent_supervisory_authority, [outside_fact(rules_applied_at_entry_into_force_of_the_regulation, attested(true, _))], [cite(eu_reg_2016_679_art_91_1), cite(eu_reg_2016_679_art_91_2)]).
well_formed_supervision(specific_supervisory_authority_permitted, [outside_fact(rules_applied_at_entry_into_force_of_the_regulation, attested(true, _)), outside_fact(specific_authority_fulfils_chapter_vi_conditions, attested(true, _))], [cite(eu_reg_2016_679_art_91_1), cite(eu_reg_2016_679_art_91_2)]).
well_formed_supervision(specific_supervisory_authority_not_permitted, [outside_fact(rules_applied_at_entry_into_force_of_the_regulation, attested(true, _)), outside_fact(specific_authority_fulfils_chapter_vi_conditions, attested(false, _))], [cite(eu_reg_2016_679_art_91_1), cite(eu_reg_2016_679_art_91_2)]).
well_formed_supervision(indeterminate([_]), [], []).
well_formed_supervision(needs_legal_review(_, _), [], []).
well_formed_supervision(input_problems([_|_]), [], []).

well_formed_continuation_subject(Subject) :-
    profile_of(Subject, Profile),
    church_rules_continuation(Profile, Result, Basis, Citations),
    well_formed_continuation(Result, Basis, Citations).

well_formed_supervision_subject(Subject) :-
    profile_of(Subject, Profile),
    church_supervision(Profile, Result, Basis, Citations),
    clausal_msort(Citations, SortedCitations),
    well_formed_supervision(Result, Basis, SortedCitations).

cp_test_names([determinism_continuation_one_answer_per_subject, determinism_supervision_one_answer_per_subject, determinism_facade_one_verdict_per_subject, determinism_input_check_one_answer_per_subject, citation_completeness_every_continuation_answer_is_well_formed, citation_completeness_every_supervision_answer_is_well_formed, totality_every_subject_classifies, continuation_ignores_the_supervision_keys, supervision_ignores_chapter_vi_for_an_authority_not_specific, absent_is_a_different_world_from_false]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
