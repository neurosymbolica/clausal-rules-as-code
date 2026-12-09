% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_state_organs_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_state_organs_pipl_state_organs, [decide_pipl_state_organs/2, pipl_state_organs_checklist/2, pipl_state_organs_decision_resolvable/1, pipl_state_organs_status_values/1, pinned_text_not_applicable/0, applies_to_state_organ/0, applies_to_authorised_organisation/0, section_not_applicable/0, within_article_34/0, outside_article_34/0, notice_owed/0, notice_not_owed/0, store_within_china/0, provision_abroad_not_permitted/0, security_assessment_required/0, provision_abroad_after_security_assessment/0]).
:- use_module(m__cn_pipl_state_organs_queries, [pipl_state_organs_eligibility/2, pipl_state_organs_coverage_checklist/2]).
:- use_module(m__cn_pipl_state_organs_fixtures, [pipl_state_organs_subject/1, pipl_state_organs_profile_for/2, pipl_state_organs_assess/2]).
:- use_module(m__cn_pipl_state_organs_kernel, [pipl_state_organs_input_problems/2]).
:- use_module(m__cn_pipl_state_organs_pipl_state_organs, [state_organ_rules_apply/3, statutory_bounds/3, notice_duty/3, storage_and_provision_abroad/3]).

expected_coverage(state_organ_full_compliance, applies_to_state_organ).
expected_coverage(state_organ_text_not_in_force, pinned_text_not_applicable).
expected_coverage(authorised_organisation_for_statutory_duties, applies_to_authorised_organisation).
expected_coverage(authorised_organisation_not_for_statutory_duties, section_not_applicable).
expected_coverage(other_handler_processing, section_not_applicable).
expected_coverage(state_organ_outside_statutory_authority, applies_to_state_organ).
expected_coverage(state_organ_beyond_necessary_scope, applies_to_state_organ).
expected_coverage(state_organ_necessity_unsure, applies_to_state_organ).
expected_coverage(state_organ_article_18_1_case, applies_to_state_organ).
expected_coverage(state_organ_notice_would_hinder, applies_to_state_organ).
expected_coverage(state_organ_hindrance_unsure, applies_to_state_organ).
expected_coverage(state_organ_security_assessment_required, applies_to_state_organ).
expected_coverage(state_organ_provision_not_truly_necessary, applies_to_state_organ).
expected_coverage(state_organ_true_necessity_unsure, applies_to_state_organ).
expected_coverage(state_organ_assessment_unstated, applies_to_state_organ).
expected_coverage(state_organ_not_for_statutory_duties, applies_to_state_organ).
expected_coverage(empty_profile, indeterminate([pinned_text_in_force_on_reference_day])).
expected_coverage(handler_category_unstated, indeterminate([handler_category])).
expected_coverage(authorised_organisation_purpose_unstated, indeterminate([processing_for_statutory_duties])).
expected_coverage(profile_with_unknown_key, input_problems([unknown_key(favourite_colour)])).
expected_coverage(crisp_key_given_unsure, input_problems([wrong_type(pinned_text_in_force_on_reference_day)])).

expected_label(applies_to_state_organ, section_reaches_body).
expected_label(applies_to_authorised_organisation, section_reaches_body).
expected_label(pinned_text_not_applicable, section_does_not_reach_body).
expected_label(section_not_applicable, section_does_not_reach_body).
expected_label(indeterminate(_), reach_undetermined).
expected_label(input_problems(_), reach_undetermined).

query_name(state_organ_rules_apply).
query_name(statutory_bounds).
query_name(notice_duty).
query_name(storage_and_provision_abroad).

all_subjects(Subjects) :-
    findall(Subject, pipl_state_organs_subject(Subject), Subjects).

gets_expected_coverage(Subject) :-
    expected_coverage(Subject, Expected),
    pipl_state_organs_profile_for(Subject, Profile),
    findall(Result, state_organ_rules_apply(Profile, Result, _), Results),
    Results == [Expected].

answers_every_query_once(Subject) :-
    pipl_state_organs_profile_for(Subject, Profile),
    findall(Query, query_name(Query), Queries),
    maplist(answers_once(Profile), Queries).

answers_once(Profile, Query) :-
    findall(Result - Citations, call(Query, Profile, Result, Citations), Answers),
    length(Answers, 1).

has_one_facade_verdict(Subject) :-
    findall(Verdict, pipl_state_organs_assess(Subject, Verdict), Verdicts),
    length(Verdicts, 1).

resolves_with_checklist(Subject) :-
    pipl_state_organs_profile_for(Subject, Profile),
    pipl_state_organs_decision_resolvable(Profile),
    pipl_state_organs_checklist(Profile, [_|_]).

eligibility_agrees(Subject) :-
    expected_coverage(Subject, Coverage),
    expected_label(Coverage, Label),
    pipl_state_organs_profile_for(Subject, Profile),
    findall(Decision, pipl_state_organs_eligibility(Profile, Decision), Decisions),
    Decisions == [Label].

coverage_checklist_cited(Subject) :-
    pipl_state_organs_profile_for(Subject, Profile),
    pipl_state_organs_coverage_checklist(Profile, [Item|Items]),
    maplist(item_cited, [Item|Items]).

item_cited(item(_, _, cite(Key))) :-
    atom(Key).

status_in_vocabulary(StatusValues, Status) :-
    atom(Status),
    member(Status, StatusValues).
status_in_vocabulary(_, Status) :-
    compound(Status).

facade_status_in_vocabulary(StatusValues, Subject) :-
    pipl_state_organs_assess(Subject, pipl_state_organs_verdict(Status, _)),
    status_in_vocabulary(StatusValues, Status).

test(there_are_twenty_one_registered_subjects) :-
    all_subjects(Subjects),
    length(Subjects, 21).
test(every_subject_has_an_expected_answer) :-
    all_subjects(Subjects),
    maplist(expected_coverage_known, Subjects).
test(every_subject_gets_exactly_its_expected_coverage_answer) :-
    all_subjects(Subjects),
    maplist(gets_expected_coverage, Subjects).
test(every_subject_gets_exactly_one_answer_from_every_query) :-
    all_subjects(Subjects),
    maplist(answers_every_query_once, Subjects).
test(every_subject_has_exactly_one_facade_verdict) :-
    all_subjects(Subjects),
    maplist(has_one_facade_verdict, Subjects).
test(every_subject_has_a_non_empty_checklist_and_resolves) :-
    all_subjects(Subjects),
    maplist(resolves_with_checklist, Subjects).
test(eligibility_agrees_with_the_coverage_result_for_every_subject) :-
    all_subjects(Subjects),
    maplist(eligibility_agrees, Subjects).
test(every_coverage_checklist_item_carries_a_citation) :-
    all_subjects(Subjects),
    maplist(coverage_checklist_cited, Subjects).
test(final_coverage_statuses_are_in_the_status_vocabulary) :-
    pipl_state_organs_status_values(StatusValues),
    all_subjects(Subjects),
    maplist(facade_status_in_vocabulary(StatusValues), Subjects).
test(the_input_check_is_reachable_through_the_facade) :-
    findall(Problems, pipl_state_organs_input_problems([attribute(colour, blue)], Problems), Answers),
    Answers == [[unknown_key(colour)]].
test(the_result_atoms_are_reachable_through_the_facade) :-
    pinned_text_not_applicable,
    applies_to_state_organ,
    applies_to_authorised_organisation,
    section_not_applicable,
    within_article_34,
    outside_article_34,
    notice_owed,
    notice_not_owed,
    store_within_china,
    provision_abroad_not_permitted,
    security_assessment_required,
    provision_abroad_after_security_assessment.
test(the_facade_verdict_of_the_base_subject) :-
    pipl_state_organs_profile_for(state_organ_full_compliance, Profile),
    decide_pipl_state_organs(Profile, pipl_state_organs_verdict(applies_to_state_organ, [cite(cn_pipl_art_33_p1)])).

expected_coverage_known(Subject) :-
    expected_coverage(Subject, _).

test(the_base_subject_does_not_get_another_coverage_answer, fail) :-
    pipl_state_organs_profile_for(state_organ_full_compliance, Profile),
    state_organ_rules_apply(Profile, section_not_applicable, _).
test(an_uncited_item_is_not_cited, fail) :-
    item_cited(item(section_coverage, met, cn_pipl_art_33_p1)).
test(a_status_outside_the_table_is_not_in_the_vocabulary, fail) :-
    pipl_state_organs_status_values(StatusValues),
    status_in_vocabulary(StatusValues, notice_owed).

cp_test_names([there_are_twenty_one_registered_subjects, every_subject_has_an_expected_answer, every_subject_gets_exactly_its_expected_coverage_answer, every_subject_gets_exactly_one_answer_from_every_query, every_subject_has_exactly_one_facade_verdict, every_subject_has_a_non_empty_checklist_and_resolves, eligibility_agrees_with_the_coverage_result_for_every_subject, every_coverage_checklist_item_carries_a_citation, final_coverage_statuses_are_in_the_status_vocabulary, the_input_check_is_reachable_through_the_facade, the_result_atoms_are_reachable_through_the_facade, the_facade_verdict_of_the_base_subject]).
cp_test_fail_names([the_base_subject_does_not_get_another_coverage_answer, an_uncited_item_is_not_cited, a_status_outside_the_table_is_not_in_the_vocabulary]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
