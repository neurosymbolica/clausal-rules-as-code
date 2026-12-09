% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_lawful_bases_consent_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__cn_pipl_lawful_bases_consent_pipl_lawful_bases_consent, [decide_pipl_lawful_bases_consent/2, pipl_lawful_bases_consent_status/2, pipl_lawful_bases_consent_checklist/2, pipl_lawful_bases_consent_decision_resolvable/1, pipl_lawful_bases_consent_status_values/1]).
:- use_module(m__cn_pipl_lawful_bases_consent_fixtures, [pipl_lawful_bases_consent_subject/1, pipl_lawful_bases_consent_profile_for/2, pipl_lawful_bases_consent_assess/2]).
:- use_module(m__cn_pipl_lawful_bases_consent_queries, [pipl_lawful_bases_consent_profile_keys/1, pipl_lawful_bases_consent_what_if/4]).
:- use_module(m__cn_pipl_lawful_bases_consent_kernel, [pipl_lawful_bases_consent_input_problems/2]).
:- use_module(m__cn_pipl_lawful_bases_consent_pipl_lawful_bases_consent, [lawful_basis/4, consent_validity/4, withdrawal_method/4, refusal_of_service/3, notice_duty/3, sensitive_processing_conditions/3, separate_consent/4, sensitive_information_notice/3, guardian_consent/4, minor_processing_rules/3]).

expected_status(adult_routine_notice_given, checklist_satisfied).
expected_status(adult_notice_given_late, checklist_breached).
expected_status(consent_not_obtained, checklist_satisfied).
expected_status(child_with_guardian_and_dedicated_rules, checklist_satisfied).
expected_status(child_without_dedicated_rules, checklist_breached).
expected_status(child_without_guardian_consent, checklist_satisfied).
expected_status(refusal_necessary_for_service, checklist_satisfied).
expected_status(refusal_not_necessary_for_service, checklist_breached).
expected_status(sensitive_information_judgement_unsure, checklist_open).
expected_status(sensitive_information_confirmed, checklist_satisfied).
expected_status(emergency_delays_notice, checklist_satisfied).
expected_status(no_emergency_notice_unstated, checklist_open).
expected_status(pinned_text_not_in_force, pinned_text_not_applicable).
expected_status(pinned_text_in_force_unstated, checklist_open).
expected_status(crisp_key_given_unsure, input_rejected).

subject_has_expected_status(Subject) :-
    expected_status(Subject, Status),
    findall(Verdict, pipl_lawful_bases_consent_assess(Subject, Verdict), Verdicts),
    Verdicts = [pipl_lawful_bases_consent_verdict(Found, _)],
    Found == Status.

subject_has_five_rows(Subject) :-
    pipl_lawful_bases_consent_profile_for(Subject, Profile),
    pipl_lawful_bases_consent_checklist(Profile, Rows),
    length(Rows, 5).

subject_is_resolvable(Subject) :-
    pipl_lawful_bases_consent_profile_for(Subject, Profile),
    pipl_lawful_bases_consent_decision_resolvable(Profile).

status_is_listed(StatusValues, Status) :-
    member(Status, StatusValues).

row_is_cited(item(_, _, [cite(_)|_])).

fixture_profile(Subject, Profile) :-
    pipl_lawful_bases_consent_profile_for(Subject, Profile).

test(every_subject_has_an_expected_status) :-
    findall(Subject, pipl_lawful_bases_consent_subject(Subject), Registered),
    findall(Subject, expected_status(Subject, _), Expected),
    clausal_msort(Registered, SortedRegistered),
    clausal_msort(Expected, SortedExpected),
    SortedRegistered == SortedExpected.
test(every_subject_resolves_to_exactly_its_expected_status) :-
    findall(Subject, pipl_lawful_bases_consent_subject(Subject), Subjects),
    maplist(subject_has_expected_status, Subjects).
test(every_expected_status_is_a_listed_status) :-
    pipl_lawful_bases_consent_status_values(StatusValues),
    findall(Status, expected_status(_, Status), Statuses),
    sort(Statuses, Distinct),
    Distinct == [checklist_breached, checklist_open, checklist_satisfied, input_rejected, pinned_text_not_applicable],
    maplist(status_is_listed(StatusValues), Distinct).
test(every_subject_has_a_five_row_checklist) :-
    findall(Subject, pipl_lawful_bases_consent_subject(Subject), Subjects),
    maplist(subject_has_five_rows, Subjects).
test(every_checklist_row_carries_a_citation) :-
    fixture_profile(sensitive_information_judgement_unsure, Profile),
    pipl_lawful_bases_consent_checklist(Profile, Rows),
    maplist(row_is_cited, Rows).
test(every_subject_is_resolvable) :-
    findall(Subject, pipl_lawful_bases_consent_subject(Subject), Subjects),
    maplist(subject_is_resolvable, Subjects).
test(adult_routine_notice_given_is_satisfied) :-
    pipl_lawful_bases_consent_assess(adult_routine_notice_given, pipl_lawful_bases_consent_verdict(checklist_satisfied, [_|_])).
test(adult_notice_given_late_is_breached) :-
    pipl_lawful_bases_consent_assess(adult_notice_given_late, pipl_lawful_bases_consent_verdict(checklist_breached, [_|_])).
test(child_with_guardian_and_dedicated_rules_is_satisfied) :-
    fixture_profile(child_with_guardian_and_dedicated_rules, Profile),
    pipl_lawful_bases_consent_status(Profile, checklist_satisfied).
test(child_without_dedicated_rules_is_breached) :-
    fixture_profile(child_without_dedicated_rules, Profile),
    pipl_lawful_bases_consent_status(Profile, checklist_breached).
test(refusal_necessary_for_service_is_satisfied) :-
    pipl_lawful_bases_consent_assess(refusal_necessary_for_service, pipl_lawful_bases_consent_verdict(checklist_satisfied, _)).
test(refusal_not_necessary_for_service_is_breached) :-
    pipl_lawful_bases_consent_assess(refusal_not_necessary_for_service, pipl_lawful_bases_consent_verdict(checklist_breached, _)).
test(sensitive_information_confirmed_is_satisfied) :-
    pipl_lawful_bases_consent_assess(sensitive_information_confirmed, pipl_lawful_bases_consent_verdict(checklist_satisfied, _)).
test(sensitive_information_judgement_unsure_is_open_with_row_citations) :-
    pipl_lawful_bases_consent_assess(sensitive_information_judgement_unsure, pipl_lawful_bases_consent_verdict(checklist_open, Citations)),
    Citations = [cite(_)|_].
test(emergency_delays_notice_has_its_exact_citations) :-
    pipl_lawful_bases_consent_assess(emergency_delays_notice, pipl_lawful_bases_consent_verdict(checklist_satisfied, Citations)),
    Citations == [cite(cn_pipl_art_16_p1), cite(cn_pipl_art_18_p1), cite(cn_pipl_art_18_p2), cite(cn_pipl_art_28_p1), cite(cn_pipl_art_30_p1), cite(cn_pipl_art_31_p2)].
test(no_emergency_notice_unstated_is_open) :-
    pipl_lawful_bases_consent_assess(no_emergency_notice_unstated, pipl_lawful_bases_consent_verdict(checklist_open, _)).
test(pinned_text_not_in_force_is_not_applicable) :-
    pipl_lawful_bases_consent_assess(pinned_text_not_in_force, pipl_lawful_bases_consent_verdict(pinned_text_not_applicable, [])).
test(pinned_text_in_force_unstated_is_open) :-
    pipl_lawful_bases_consent_assess(pinned_text_in_force_unstated, pipl_lawful_bases_consent_verdict(checklist_open, _)).
test(crisp_key_given_unsure_is_rejected) :-
    pipl_lawful_bases_consent_assess(crisp_key_given_unsure, pipl_lawful_bases_consent_verdict(input_rejected, [])).
test(consent_obtained_meets_the_lawful_basis_once) :-
    fixture_profile(adult_routine_notice_given, Profile),
    findall(Result - Citations, lawful_basis(Profile, consent, Result, Citations), Answers),
    Answers == [basis_met - [cite(cn_pipl_art_13_p1), cite(cn_pipl_art_13_p1_i1), cite(cn_pipl_art_13_p1_i2), cite(cn_pipl_art_13_p1_i3), cite(cn_pipl_art_13_p1_i4), cite(cn_pipl_art_13_p1_i5), cite(cn_pipl_art_13_p1_i6), cite(cn_pipl_art_13_p1_i7)]].
test(consent_not_obtained_fails_the_lawful_basis) :-
    fixture_profile(consent_not_obtained, Profile),
    lawful_basis(Profile, consent, basis_not_met, [_|_]).
test(the_adult_consent_is_valid) :-
    fixture_profile(adult_routine_notice_given, Profile),
    consent_validity(Profile, consent, consent_valid, [cite(cn_pipl_art_14_p1), cite(cn_pipl_art_14_p2)]).
test(consent_validity_does_not_read_consent_obtained) :-
    fixture_profile(consent_not_obtained, Profile),
    consent_validity(Profile, consent, consent_valid, _).
test(the_withdrawal_method_is_met) :-
    fixture_profile(adult_routine_notice_given, Profile),
    withdrawal_method(Profile, consent, requirement_met, [cite(cn_pipl_art_15_p1)]).
test(withdrawal_not_required_on_another_item) :-
    fixture_profile(adult_routine_notice_given, Profile),
    withdrawal_method(Profile, contract_or_human_resources, not_required, [cite(cn_pipl_art_15_p1)]).
test(the_routine_notice_meets_article_seventeen) :-
    fixture_profile(adult_routine_notice_given, Profile),
    notice_duty(Profile, requirement_met, [_|_]).
test(a_late_notice_does_not_meet_article_seventeen) :-
    fixture_profile(adult_notice_given_late, Profile),
    findall(Result, notice_duty(Profile, Result, _), Results),
    Results == [requirement_not_met].
test(an_emergency_defers_the_notice) :-
    fixture_profile(emergency_delays_notice, Profile),
    notice_duty(Profile, notice_after_emergency_ends, [cite(cn_pipl_art_18_p2)]).
test(an_unstated_notice_names_the_timing_key) :-
    fixture_profile(no_emergency_notice_unstated, Profile),
    notice_duty(Profile, Result, []),
    Result == indeterminate([notice_given_before_processing]).
test(a_necessary_refusal_is_permitted) :-
    fixture_profile(refusal_necessary_for_service, Profile),
    refusal_of_service(Profile, refusal_permitted, [cite(cn_pipl_art_16_p1)]).
test(an_unnecessary_refusal_is_prohibited) :-
    fixture_profile(refusal_not_necessary_for_service, Profile),
    refusal_of_service(Profile, refusal_prohibited, [cite(cn_pipl_art_16_p1)]).
test(an_unsure_sensitivity_goes_to_a_lawyer) :-
    fixture_profile(sensitive_information_judgement_unsure, Profile),
    findall(Result - Citations, sensitive_processing_conditions(Profile, Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(sensitive_personal_information, cite(cn_pipl_art_28_p1)), [inputs_relied_on([sensitive_personal_information - unsure, specific_purpose_for_sensitive_information - true, sufficient_necessity_for_sensitive_information - true, strict_protection_measures_taken - true])]) - []].
test(confirmed_sensitive_information_meets_the_conditions) :-
    fixture_profile(sensitive_information_confirmed, Profile),
    sensitive_processing_conditions(Profile, conditions_met, [cite(cn_pipl_art_28_p1), cite(cn_pipl_art_28_p2)]).
test(the_child_separate_consent_is_met) :-
    fixture_profile(child_with_guardian_and_dedicated_rules, Profile),
    separate_consent(Profile, consent, requirement_met, [cite(cn_pipl_art_29_p1)]).
test(a_met_contract_item_lifts_the_separate_consent) :-
    fixture_profile(child_with_guardian_and_dedicated_rules, Profile),
    separate_consent(Profile, contract_or_human_resources, not_required, [cite(cn_pipl_art_13_p2), cite(cn_pipl_art_28_p1), cite(cn_pipl_art_29_p1)]).
test(the_child_added_notice_is_met) :-
    fixture_profile(child_with_guardian_and_dedicated_rules, Profile),
    sensitive_information_notice(Profile, requirement_met, [cite(cn_pipl_art_30_p1)]).
test(the_guardian_consent_is_met) :-
    fixture_profile(child_with_guardian_and_dedicated_rules, Profile),
    guardian_consent(Profile, consent, requirement_met, [cite(cn_pipl_art_31_p1)]).
test(a_missing_guardian_consent_is_not_met) :-
    fixture_profile(child_without_guardian_consent, Profile),
    guardian_consent(Profile, consent, requirement_not_met, [cite(cn_pipl_art_31_p1)]).
test(a_met_contract_item_lifts_the_guardian_consent) :-
    fixture_profile(child_without_guardian_consent, Profile),
    guardian_consent(Profile, contract_or_human_resources, not_required, [cite(cn_pipl_art_13_p2), cite(cn_pipl_art_31_p1)]).
test(missing_dedicated_rules_are_not_met) :-
    fixture_profile(child_without_dedicated_rules, Profile),
    minor_processing_rules(Profile, requirement_not_met, [cite(cn_pipl_art_31_p2)]).
test(dedicated_rules_are_met) :-
    fixture_profile(child_with_guardian_and_dedicated_rules, Profile),
    minor_processing_rules(Profile, requirement_met, [cite(cn_pipl_art_31_p2)]).
test(a_text_not_in_force_answers_every_query_alike) :-
    fixture_profile(pinned_text_not_in_force, Profile),
    lawful_basis(Profile, consent, pinned_text_not_applicable, []),
    notice_duty(Profile, pinned_text_not_applicable, []),
    minor_processing_rules(Profile, pinned_text_not_applicable, []).
test(an_unstated_gate_is_named_first) :-
    fixture_profile(pinned_text_in_force_unstated, Profile),
    refusal_of_service(Profile, Result, []),
    Result == indeterminate([pinned_text_in_force_at_processing]).
test(the_provenance_constructor_builds_and_destructures) :-
    Term = provenance(caller_statement, pinned_text_in_force_at_processing),
    Term = provenance(Source, Detail),
    Source == caller_statement,
    Detail == pinned_text_in_force_at_processing.
test(the_input_check_names_the_crisp_key) :-
    fixture_profile(crisp_key_given_unsure, Profile),
    pipl_lawful_bases_consent_input_problems(Profile, Problems),
    Problems == [wrong_type(consent_obtained)].
test(a_well_formed_fixture_has_no_problem) :-
    fixture_profile(adult_routine_notice_given, Profile),
    pipl_lawful_bases_consent_input_problems(Profile, []).
test(a_query_on_a_bad_profile_gives_its_problems_then_the_item) :-
    fixture_profile(crisp_key_given_unsure, Profile),
    findall(Result - Citations, lawful_basis(Profile, banana, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(consent_obtained), wrong_type(item)]) - []].
test(the_schema_lists_thirty_seven_keys) :-
    pipl_lawful_bases_consent_profile_keys(ProfileKeys),
    length(ProfileKeys, 37).
test(adopting_dedicated_rules_lifts_the_breach) :-
    fixture_profile(child_without_dedicated_rules, Profile),
    pipl_lawful_bases_consent_what_if(Profile, dedicated_processing_rules_adopted, true, checklist_satisfied).
test(an_unnecessary_refusal_override_breaches) :-
    fixture_profile(refusal_necessary_for_service, Profile),
    pipl_lawful_bases_consent_what_if(Profile, processing_necessary_for_service, false, checklist_breached).
test(a_non_list_profile_is_rejected) :-
    decide_pipl_lawful_bases_consent(not_a_list, pipl_lawful_bases_consent_verdict(input_rejected, [])).

test(adult_routine_notice_given_is_not_breached, fail) :-
    pipl_lawful_bases_consent_assess(adult_routine_notice_given, pipl_lawful_bases_consent_verdict(checklist_breached, _)).
test(adult_notice_given_late_is_not_satisfied, fail) :-
    pipl_lawful_bases_consent_assess(adult_notice_given_late, pipl_lawful_bases_consent_verdict(checklist_satisfied, _)).
test(child_without_dedicated_rules_is_not_satisfied, fail) :-
    fixture_profile(child_without_dedicated_rules, Profile),
    pipl_lawful_bases_consent_status(Profile, checklist_satisfied).
test(refusal_not_necessary_for_service_is_not_satisfied, fail) :-
    pipl_lawful_bases_consent_assess(refusal_not_necessary_for_service, pipl_lawful_bases_consent_verdict(checklist_satisfied, _)).
test(sensitive_information_judgement_unsure_is_not_satisfied, fail) :-
    pipl_lawful_bases_consent_assess(sensitive_information_judgement_unsure, pipl_lawful_bases_consent_verdict(checklist_satisfied, _)).
test(no_emergency_notice_unstated_is_not_satisfied, fail) :-
    pipl_lawful_bases_consent_assess(no_emergency_notice_unstated, pipl_lawful_bases_consent_verdict(checklist_satisfied, _)).
test(pinned_text_not_in_force_is_not_satisfied, fail) :-
    pipl_lawful_bases_consent_assess(pinned_text_not_in_force, pipl_lawful_bases_consent_verdict(checklist_satisfied, _)).
test(pinned_text_in_force_unstated_is_not_satisfied, fail) :-
    pipl_lawful_bases_consent_assess(pinned_text_in_force_unstated, pipl_lawful_bases_consent_verdict(checklist_satisfied, _)).
test(crisp_key_given_unsure_is_not_satisfied, fail) :-
    pipl_lawful_bases_consent_assess(crisp_key_given_unsure, pipl_lawful_bases_consent_verdict(checklist_satisfied, _)).
test(consent_not_obtained_is_not_basis_met, fail) :-
    fixture_profile(consent_not_obtained, Profile),
    lawful_basis(Profile, consent, basis_met, _).
test(an_unnecessary_refusal_is_not_permitted, fail) :-
    fixture_profile(refusal_not_necessary_for_service, Profile),
    refusal_of_service(Profile, refusal_permitted, _).
test(a_missing_guardian_consent_is_not_met_is_not_met_alone, fail) :-
    fixture_profile(child_without_guardian_consent, Profile),
    guardian_consent(Profile, consent, requirement_met, _).
test(the_override_breach_is_not_satisfied, fail) :-
    fixture_profile(refusal_necessary_for_service, Profile),
    pipl_lawful_bases_consent_what_if(Profile, processing_necessary_for_service, false, checklist_satisfied).

cp_test_names([every_subject_has_an_expected_status, every_subject_resolves_to_exactly_its_expected_status, every_expected_status_is_a_listed_status, every_subject_has_a_five_row_checklist, every_checklist_row_carries_a_citation, every_subject_is_resolvable, adult_routine_notice_given_is_satisfied, adult_notice_given_late_is_breached, child_with_guardian_and_dedicated_rules_is_satisfied, child_without_dedicated_rules_is_breached, refusal_necessary_for_service_is_satisfied, refusal_not_necessary_for_service_is_breached, sensitive_information_confirmed_is_satisfied, sensitive_information_judgement_unsure_is_open_with_row_citations, emergency_delays_notice_has_its_exact_citations, no_emergency_notice_unstated_is_open, pinned_text_not_in_force_is_not_applicable, pinned_text_in_force_unstated_is_open, crisp_key_given_unsure_is_rejected, consent_obtained_meets_the_lawful_basis_once, consent_not_obtained_fails_the_lawful_basis, the_adult_consent_is_valid, consent_validity_does_not_read_consent_obtained, the_withdrawal_method_is_met, withdrawal_not_required_on_another_item, the_routine_notice_meets_article_seventeen, a_late_notice_does_not_meet_article_seventeen, an_emergency_defers_the_notice, an_unstated_notice_names_the_timing_key, a_necessary_refusal_is_permitted, an_unnecessary_refusal_is_prohibited, an_unsure_sensitivity_goes_to_a_lawyer, confirmed_sensitive_information_meets_the_conditions, the_child_separate_consent_is_met, a_met_contract_item_lifts_the_separate_consent, the_child_added_notice_is_met, the_guardian_consent_is_met, a_missing_guardian_consent_is_not_met, a_met_contract_item_lifts_the_guardian_consent, missing_dedicated_rules_are_not_met, dedicated_rules_are_met, a_text_not_in_force_answers_every_query_alike, an_unstated_gate_is_named_first, the_provenance_constructor_builds_and_destructures, the_input_check_names_the_crisp_key, a_well_formed_fixture_has_no_problem, a_query_on_a_bad_profile_gives_its_problems_then_the_item, the_schema_lists_thirty_seven_keys, adopting_dedicated_rules_lifts_the_breach, an_unnecessary_refusal_override_breaches, a_non_list_profile_is_rejected]).
cp_test_fail_names([adult_routine_notice_given_is_not_breached, adult_notice_given_late_is_not_satisfied, child_without_dedicated_rules_is_not_satisfied, refusal_not_necessary_for_service_is_not_satisfied, sensitive_information_judgement_unsure_is_not_satisfied, no_emergency_notice_unstated_is_not_satisfied, pinned_text_not_in_force_is_not_satisfied, pinned_text_in_force_unstated_is_not_satisfied, crisp_key_given_unsure_is_not_satisfied, consent_not_obtained_is_not_basis_met, an_unnecessary_refusal_is_not_permitted, a_missing_guardian_consent_is_not_met_is_not_met_alone, the_override_breach_is_not_satisfied]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
