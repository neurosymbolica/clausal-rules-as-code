% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_lawful_bases_consent_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_lawful_bases_consent_pipl_lawful_bases_consent, [decide_pipl_lawful_bases_consent/2, pipl_lawful_bases_consent_status/2, pipl_lawful_bases_consent_checklist/2, lawful_basis/4, consent_validity/4, notice_duty/3, sensitive_processing_conditions/3, sensitive_information_notice/3, separate_consent/4]).
:- use_module(m__cn_pipl_lawful_bases_consent_fixtures, [pipl_lawful_bases_consent_subject/1, pipl_lawful_bases_consent_profile_for/2]).

subject_status(Subject, Status) :-
    pipl_lawful_bases_consent_subject(Subject),
    pipl_lawful_bases_consent_profile_for(Subject, Profile),
    pipl_lawful_bases_consent_status(Profile, Status).

test(the_baseline_profile_yields_exactly_one_status) :-
    pipl_lawful_bases_consent_profile_for(adult_routine_notice_given, Profile),
    findall(Status, pipl_lawful_bases_consent_status(Profile, Status), Statuses),
    Statuses == [checklist_satisfied].
test(every_subject_status_enumerated_in_registry_order) :-
    findall(Subject - Status, subject_status(Subject, Status), Pairs),
    Pairs == [adult_routine_notice_given - checklist_satisfied, adult_notice_given_late - checklist_breached, consent_not_obtained - checklist_satisfied, child_with_guardian_and_dedicated_rules - checklist_satisfied, child_without_dedicated_rules - checklist_breached, child_without_guardian_consent - checklist_satisfied, refusal_necessary_for_service - checklist_satisfied, refusal_not_necessary_for_service - checklist_breached, sensitive_information_judgement_unsure - checklist_open, sensitive_information_confirmed - checklist_satisfied, emergency_delays_notice - checklist_satisfied, no_emergency_notice_unstated - checklist_open, pinned_text_not_in_force - pinned_text_not_applicable, pinned_text_in_force_unstated - checklist_open, crisp_key_given_unsure - input_rejected].
test(the_verdict_carries_a_citation) :-
    pipl_lawful_bases_consent_profile_for(adult_routine_notice_given, Profile),
    decide_pipl_lawful_bases_consent(Profile, pipl_lawful_bases_consent_verdict(_Status, Citations)),
    member(cite(cn_pipl_art_16_p1), Citations),
    member(cite(cn_pipl_art_31_p2), Citations).
test(a_rejected_profile_carries_no_citation) :-
    pipl_lawful_bases_consent_profile_for(crisp_key_given_unsure, Profile),
    decide_pipl_lawful_bases_consent(Profile, Verdict),
    Verdict == pipl_lawful_bases_consent_verdict(input_rejected, []).
test(the_checklist_rows_are_read_out) :-
    pipl_lawful_bases_consent_profile_for(adult_routine_notice_given, Profile),
    pipl_lawful_bases_consent_checklist(Profile, Items),
    findall(RowIdentifier - RowStatus, member(item(RowIdentifier, RowStatus, _), Items), Rows),
    Rows == [service_refusal_requirement - met, notice_requirement - met, sensitive_conditions_requirement - met, sensitive_notice_requirement - met, minor_rules_requirement - met].
test(a_late_notice_row_is_unmet) :-
    pipl_lawful_bases_consent_profile_for(adult_notice_given_late, Profile),
    pipl_lawful_bases_consent_checklist(Profile, Items),
    member(item(notice_requirement, RowStatus, _), Items),
    RowStatus == unmet(requirement_not_met).
test(an_unstated_notice_row_names_its_key) :-
    pipl_lawful_bases_consent_profile_for(no_emergency_notice_unstated, Profile),
    pipl_lawful_bases_consent_checklist(Profile, Items),
    member(item(notice_requirement, RowStatus, _), Items),
    RowStatus == unknown([notice_given_before_processing]).
test(the_notice_answer_carries_the_fixed_citations) :-
    pipl_lawful_bases_consent_profile_for(adult_routine_notice_given, Profile),
    findall(Result - Citations, notice_duty(Profile, Result, Citations), Answers),
    Answers == [requirement_met - [cite(cn_pipl_art_17_p1), cite(cn_pipl_art_17_p1_i1), cite(cn_pipl_art_17_p1_i2), cite(cn_pipl_art_17_p1_i3), cite(cn_pipl_art_17_p1_i4), cite(cn_pipl_art_17_p2), cite(cn_pipl_art_17_p3)]].
test(an_unsure_sensitivity_is_referred_with_its_pairs) :-
    pipl_lawful_bases_consent_profile_for(sensitive_information_judgement_unsure, Profile),
    findall(Result - Citations, sensitive_processing_conditions(Profile, Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(sensitive_personal_information, cite(cn_pipl_art_28_p1)), [inputs_relied_on([sensitive_personal_information - unsure, specific_purpose_for_sensitive_information - true, sufficient_necessity_for_sensitive_information - true, strict_protection_measures_taken - true])]) - []].
test(the_added_notice_refers_with_its_own_pairs) :-
    pipl_lawful_bases_consent_profile_for(sensitive_information_judgement_unsure, Profile),
    findall(Result - Citations, sensitive_information_notice(Profile, Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(sensitive_personal_information, cite(cn_pipl_art_28_p1)), [inputs_relied_on([sensitive_personal_information - unsure, necessity_and_impact_notified - true])]) - []].
test(an_unrelied_item_names_its_own_key) :-
    pipl_lawful_bases_consent_profile_for(adult_routine_notice_given, Profile),
    findall(Result - Citations, lawful_basis(Profile, contract_or_human_resources, Result, Citations), Answers),
    Answers == [indeterminate([necessary_for_contract_or_human_resources]) - []].
test(an_unbound_item_gives_one_input_problem_answer) :-
    pipl_lawful_bases_consent_profile_for(adult_routine_notice_given, Profile),
    findall(Result - Citations, consent_validity(Profile, _, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(item)]) - []].
test(an_empty_profile_names_the_pinned_key_first) :-
    findall(Result - Citations, separate_consent([], disclosed_information, Result, Citations), Answers),
    Answers == [indeterminate([pinned_text_in_force_at_processing]) - []].

cp_test_names([the_baseline_profile_yields_exactly_one_status, every_subject_status_enumerated_in_registry_order, the_verdict_carries_a_citation, a_rejected_profile_carries_no_citation, the_checklist_rows_are_read_out, a_late_notice_row_is_unmet, an_unstated_notice_row_names_its_key, the_notice_answer_carries_the_fixed_citations, an_unsure_sensitivity_is_referred_with_its_pairs, the_added_notice_refers_with_its_own_pairs, an_unrelied_item_names_its_own_key, an_unbound_item_gives_one_input_problem_answer, an_empty_profile_names_the_pinned_key_first]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
