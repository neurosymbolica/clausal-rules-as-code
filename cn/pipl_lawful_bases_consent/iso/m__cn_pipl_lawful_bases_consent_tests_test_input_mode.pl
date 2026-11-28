% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_lawful_bases_consent_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_lawful_bases_consent_kernel, [pipl_lawful_bases_consent_input_problems/2]).
:- use_module(m__cn_pipl_lawful_bases_consent_pipl_lawful_bases_consent, [pipl_lawful_bases_consent_status/2, pipl_lawful_bases_consent_status_values/1, lawful_basis/4, notice_duty/3, guardian_consent/4, minor_processing_rules/3]).
:- use_module(m__cn_pipl_lawful_bases_consent_fixtures, [pipl_lawful_bases_consent_profile_for/2]).

test(satisfied_status_holds_with_the_verdict_bound) :-
    pipl_lawful_bases_consent_profile_for(adult_routine_notice_given, Profile),
    pipl_lawful_bases_consent_status(Profile, checklist_satisfied).
test(breached_status_holds_with_the_verdict_bound) :-
    pipl_lawful_bases_consent_profile_for(adult_notice_given_late, Profile),
    pipl_lawful_bases_consent_status(Profile, checklist_breached).
test(open_status_holds_with_the_verdict_bound) :-
    pipl_lawful_bases_consent_profile_for(sensitive_information_judgement_unsure, Profile),
    pipl_lawful_bases_consent_status(Profile, checklist_open).
test(rejected_status_holds_with_the_verdict_bound) :-
    pipl_lawful_bases_consent_profile_for(crisp_key_given_unsure, Profile),
    pipl_lawful_bases_consent_status(Profile, input_rejected).
test(not_applicable_status_holds_with_the_verdict_bound) :-
    pipl_lawful_bases_consent_profile_for(pinned_text_not_in_force, Profile),
    pipl_lawful_bases_consent_status(Profile, pinned_text_not_applicable).
test(lawful_basis_with_result_and_citations_bound) :-
    pipl_lawful_bases_consent_profile_for(adult_routine_notice_given, Profile),
    lawful_basis(Profile, consent, basis_met, [cite(cn_pipl_art_13_p1), cite(cn_pipl_art_13_p1_i1), cite(cn_pipl_art_13_p1_i2), cite(cn_pipl_art_13_p1_i3), cite(cn_pipl_art_13_p1_i4), cite(cn_pipl_art_13_p1_i5), cite(cn_pipl_art_13_p1_i6), cite(cn_pipl_art_13_p1_i7)]).
test(notice_duty_with_result_bound) :-
    pipl_lawful_bases_consent_profile_for(emergency_delays_notice, Profile),
    notice_duty(Profile, notice_after_emergency_ends, [cite(cn_pipl_art_18_p2)]).
test(guardian_consent_with_result_bound) :-
    pipl_lawful_bases_consent_profile_for(child_with_guardian_and_dedicated_rules, Profile),
    guardian_consent(Profile, consent, requirement_met, [cite(cn_pipl_art_31_p1)]).
test(a_well_formed_profile_has_no_problem) :-
    pipl_lawful_bases_consent_profile_for(adult_routine_notice_given, Profile),
    pipl_lawful_bases_consent_input_problems(Profile, Problems),
    Problems == [].
test(an_empty_profile_has_no_problem) :-
    pipl_lawful_bases_consent_input_problems([], Problems),
    Problems == [].
test(a_non_list_profile_is_a_wrong_type) :-
    pipl_lawful_bases_consent_input_problems(not_a_list, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_a_wrong_type) :-
    pipl_lawful_bases_consent_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_a_wrong_type) :-
    pipl_lawful_bases_consent_input_problems([attribute(consent_obtained, true)|_], Problems),
    Problems == [wrong_type(profile)].
test(a_bare_atom_element_is_a_wrong_type) :-
    pipl_lawful_bases_consent_input_problems([attribute(consent_obtained, true), consent_obtained], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_element_is_a_wrong_type) :-
    pipl_lawful_bases_consent_input_problems([attribute(consent_obtained, true), _], Problems),
    Problems == [wrong_type(profile)].
test(a_duplicate_key_is_named_once_and_never_typed) :-
    pipl_lawful_bases_consent_input_problems([attribute(consent_obtained, true), attribute(consent_obtained, maybe)], Problems),
    Problems == [duplicate_key(consent_obtained)].
test(unknown_keys_are_named_once_in_first_occurrence_order) :-
    pipl_lawful_bases_consent_input_problems([attribute(colour, red), attribute(size, big), attribute(colour, blue)], Problems),
    Problems == [unknown_key(colour), unknown_key(size)].
test(contract_problems_come_before_unknown_keys) :-
    pipl_lawful_bases_consent_input_problems([attribute(colour, red), attribute(consent_obtained, maybe)], Problems),
    Problems == [wrong_type(consent_obtained), unknown_key(colour)].
test(contract_problems_follow_the_contract_order) :-
    pipl_lawful_bases_consent_input_problems([attribute(dedicated_processing_rules_adopted, unsure), attribute(pinned_text_in_force_at_processing, yes)], Problems),
    Problems == [wrong_type(pinned_text_in_force_at_processing), wrong_type(dedicated_processing_rules_adopted)].
test(an_unbound_key_is_unknown_as_given) :-
    pipl_lawful_bases_consent_input_problems([attribute(ProfileKey, true)], Problems),
    Problems == [unknown_key(ProfileKey)].
test(a_number_key_is_unknown) :-
    pipl_lawful_bases_consent_input_problems([attribute(7, true)], Problems),
    Problems == [unknown_key(7)].
test(an_unbound_value_is_a_wrong_type) :-
    pipl_lawful_bases_consent_input_problems([attribute(consent_obtained, _)], Problems),
    Problems == [wrong_type(consent_obtained)].
test(a_judgement_accepts_unsure) :-
    pipl_lawful_bases_consent_input_problems([attribute(consent_explicit, unsure)], Problems),
    Problems == [].
test(a_crisp_key_refuses_unsure) :-
    pipl_lawful_bases_consent_input_problems([attribute(consent_obtained, unsure)], Problems),
    Problems == [wrong_type(consent_obtained)].
test(the_input_check_yields_one_solution) :-
    findall(Problems, pipl_lawful_bases_consent_input_problems([attribute(colour, red)], Problems), Answers),
    Answers == [[unknown_key(colour)]].
test(a_query_answers_input_problems_first) :-
    minor_processing_rules([attribute(colour, red)], Result, Citations),
    Result == input_problems([unknown_key(colour)]),
    Citations == [].
test(an_item_problem_follows_the_profile_problems) :-
    lawful_basis([attribute(consent_obtained, unsure)], banana, Result, Citations),
    Result == input_problems([wrong_type(consent_obtained), wrong_type(item)]),
    Citations == [].
test(a_bad_item_alone_is_a_wrong_type) :-
    guardian_consent([attribute(pinned_text_in_force_at_processing, true)], 13, Result, Citations),
    Result == input_problems([wrong_type(item)]),
    Citations == [].

test(every_other_bound_status_is_rejected, fail) :-
    pipl_lawful_bases_consent_profile_for(adult_routine_notice_given, Profile),
    pipl_lawful_bases_consent_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, checklist_satisfied),
    pipl_lawful_bases_consent_status(Profile, Other).
test(lawful_basis_with_a_wrong_bound_result_fails, fail) :-
    pipl_lawful_bases_consent_profile_for(adult_routine_notice_given, Profile),
    lawful_basis(Profile, consent, basis_not_met, _).
test(guardian_consent_with_a_wrong_bound_result_fails, fail) :-
    pipl_lawful_bases_consent_profile_for(child_with_guardian_and_dedicated_rules, Profile),
    guardian_consent(Profile, consent, requirement_not_met, _).

cp_test_names([satisfied_status_holds_with_the_verdict_bound, breached_status_holds_with_the_verdict_bound, open_status_holds_with_the_verdict_bound, rejected_status_holds_with_the_verdict_bound, not_applicable_status_holds_with_the_verdict_bound, lawful_basis_with_result_and_citations_bound, notice_duty_with_result_bound, guardian_consent_with_result_bound, a_well_formed_profile_has_no_problem, an_empty_profile_has_no_problem, a_non_list_profile_is_a_wrong_type, an_unbound_profile_is_a_wrong_type, a_partial_list_is_a_wrong_type, a_bare_atom_element_is_a_wrong_type, an_unbound_element_is_a_wrong_type, a_duplicate_key_is_named_once_and_never_typed, unknown_keys_are_named_once_in_first_occurrence_order, contract_problems_come_before_unknown_keys, contract_problems_follow_the_contract_order, an_unbound_key_is_unknown_as_given, a_number_key_is_unknown, an_unbound_value_is_a_wrong_type, a_judgement_accepts_unsure, a_crisp_key_refuses_unsure, the_input_check_yields_one_solution, a_query_answers_input_problems_first, an_item_problem_follows_the_profile_problems, a_bad_item_alone_is_a_wrong_type]).
cp_test_fail_names([every_other_bound_status_is_rejected, lawful_basis_with_a_wrong_bound_result_fails, guardian_consent_with_a_wrong_bound_result_fails]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
