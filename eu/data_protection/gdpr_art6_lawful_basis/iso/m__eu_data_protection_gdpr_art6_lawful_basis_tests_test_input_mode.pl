% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_art6_lawful_basis_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_art6_lawful_basis_gdpr_art6_lawful_basis, [lawful_basis_status/4, purpose_compatibility/4, gdpr_art6_lawful_basis_status/2, gdpr_art6_lawful_basis_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_art6_lawful_basis_kernel, [gdpr_art6_lawful_basis_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_art6_lawful_basis_fixtures, [gdpr_art6_lawful_basis_profile_for/2]).

statement(Value, attested(Value, attestation(controller_host, stated_on_2026_11_30, stated_reason, none))).

sole_problems(Term, Problems) :-
    findall(Found, gdpr_art6_lawful_basis_input_problems(Term, Found), [Problems]).

answer_count(Term, Count) :-
    findall(Found, gdpr_art6_lawful_basis_input_problems(Term, Found), Answers),
    length(Answers, Count).

test(status_holds_with_the_verdict_bound) :-
    gdpr_art6_lawful_basis_profile_for(todo_baseline_subject, Profile),
    findall(Status, gdpr_art6_lawful_basis_status(Profile, Status), [BaselineStatus]),
    gdpr_art6_lawful_basis_status(Profile, BaselineStatus).
test(the_baseline_holds_with_eligible_bound) :-
    gdpr_art6_lawful_basis_profile_for(todo_baseline_subject, Profile),
    lawful_basis_status(Profile, eligible, [], Citations),
    sort(Citations, Sorted),
    Sorted == [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_b)].
test(a_whole_referral_answer_holds_bound) :-
    lawful_basis_status([attribute(basis_claimed, consent)], needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_6_1_a), cite(consent_basis_statement)), [resolution(cite(consent_basis_statement), not_attempted), inputs_relied_on([consent_given_and_conditions_met - absent])]), [], []).
test(a_compatible_purpose_holds_bound) :-
    gdpr_art6_lawful_basis_profile_for(further_processing_compatible, Profile),
    purpose_compatibility(Profile, purpose_compatible, [], [cite(eu_reg_2016_679_art_6_4)]).
test(a_bound_missing_key_of_purpose_compatibility_holds) :-
    purpose_compatibility([], indeterminate([new_purpose_processing]), [], []).
test(an_unbound_profile_is_wrong_type) :-
    sole_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_wrong_type) :-
    sole_problems([attribute(contract_necessary, true)|_], Problems),
    Problems == [wrong_type(profile)].
test(a_list_with_an_unbound_element_is_wrong_type) :-
    sole_problems([attribute(contract_necessary, true), _], Problems),
    Problems == [wrong_type(profile)].
test(a_list_with_a_foreign_element_is_wrong_type_alone) :-
    sole_problems([attribute(colour, red), contract_necessary], Problems),
    Problems == [wrong_type(profile)].
test(an_atom_is_not_an_attribute_list) :-
    sole_problems(profile, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_answers_lawful_basis_with_input_problems) :-
    findall(Result - Basis - Citations, lawful_basis_status(_, Result, Basis, Citations), Answers),
    Answers == [input_problems([wrong_type(profile)]) - [] - []].
test(an_unbound_profile_answers_purpose_compatibility_with_input_problems) :-
    findall(Result - Basis - Citations, purpose_compatibility(_, Result, Basis, Citations), Answers),
    Answers == [input_problems([wrong_type(profile)]) - [] - []].
test(an_unbound_key_is_reported_as_given) :-
    answer_count([attribute(_, true)], 1),
    gdpr_art6_lawful_basis_input_problems([attribute(Key, true)], Problems),
    Problems = [unknown_key(Reported)],
    Reported == Key.
test(two_different_unbound_keys_are_two_keys) :-
    answer_count([attribute(_, true), attribute(_, true)], 1),
    gdpr_art6_lawful_basis_input_problems([attribute(FirstKey, true), attribute(SecondKey, true)], Problems),
    Problems = [unknown_key(FirstReported), unknown_key(SecondReported)],
    FirstReported == FirstKey,
    SecondReported == SecondKey.
test(the_same_unbound_key_twice_is_one_key) :-
    answer_count([attribute(SameKey, true), attribute(SameKey, false)], 1),
    gdpr_art6_lawful_basis_input_problems([attribute(Key, true), attribute(Key, false)], Problems),
    Problems = [unknown_key(Reported)],
    Reported == Key.
test(a_number_key_is_an_unknown_key) :-
    sole_problems([attribute(42, true)], Problems),
    Problems == [unknown_key(42)].
test(a_repeated_unknown_key_is_named_once) :-
    sole_problems([attribute(colour, red), attribute(colour, blue)], Problems),
    Problems == [unknown_key(colour)].
test(contract_problems_come_before_unknown_keys) :-
    sole_problems([attribute(colour, red), attribute(contract_necessary, maybe)], Problems),
    Problems == [wrong_type(contract_necessary), unknown_key(colour)].
test(a_duplicate_key_with_a_wrong_value_is_only_a_duplicate) :-
    sole_problems([attribute(contract_necessary, maybe), attribute(contract_necessary, true)], Problems),
    Problems == [duplicate_key(contract_necessary)].
test(problems_follow_the_contract_key_order) :-
    sole_problems([attribute(new_purpose_processing, unsure), attribute(basis_claimed, marketing)], Problems),
    Problems == [wrong_type(basis_claimed), wrong_type(new_purpose_processing)].
test(an_unbound_value_is_wrong_type) :-
    sole_problems([attribute(contract_necessary, _)], Problems),
    Problems == [wrong_type(contract_necessary)].
test(a_basis_outside_the_six_is_wrong_type) :-
    sole_problems([attribute(basis_claimed, marketing)], Problems),
    Problems == [wrong_type(basis_claimed)].
test(an_attested_judgement_is_wrong_type) :-
    statement(true, Statement),
    sole_problems([attribute(contract_necessary, Statement)], Problems),
    Problems == [wrong_type(contract_necessary)].
test(a_bare_false_for_an_outside_fact_is_wrong_type) :-
    sole_problems([attribute(legal_obligation_laid_down_by_law, false)], Problems),
    Problems == [wrong_type(legal_obligation_laid_down_by_law)].
test(an_attested_unsure_is_wrong_type) :-
    sole_problems([attribute(child_data_subject, attested(unsure, attestation(controller_host, stated_on_2026_11_30, stated_reason, none)))], Problems),
    Problems == [wrong_type(child_data_subject)].
test(an_attested_term_with_no_attestation_is_wrong_type) :-
    sole_problems([attribute(consent_given_and_conditions_met, attested(true))], Problems),
    Problems == [wrong_type(consent_given_and_conditions_met)].
test(a_five_argument_attestation_is_wrong_type) :-
    sole_problems([attribute(consent_given_and_conditions_met, attested(true, attestation(controller_host, stated_on_2026_11_30, stated_reason, none, extra)))], Problems),
    Problems == [wrong_type(consent_given_and_conditions_met)].
test(a_second_argument_that_is_not_an_attestation_is_wrong_type) :-
    sole_problems([attribute(special_category, attested(true, statement(controller_host)))], Problems),
    Problems == [wrong_type(special_category)].
test(an_unbound_attestation_part_is_wrong_type) :-
    sole_problems([attribute(consent_given_and_conditions_met, attested(true, attestation(_, stated_on_2026_11_30, stated_reason, none)))], Problems),
    Problems == [wrong_type(consent_given_and_conditions_met)].
test(evidence_holding_an_unbound_part_is_wrong_type) :-
    sole_problems([attribute(consent_given_and_conditions_met, attested(true, attestation(controller_host, stated_on_2026_11_30, stated_reason, url(_, retrieved_on_2026_11_30))))], Problems),
    Problems == [wrong_type(consent_given_and_conditions_met)].
test(url_and_document_evidence_pass) :-
    sole_problems([attribute(consent_given_and_conditions_met, attested(true, attestation(controller_host, stated_on_2026_11_30, stated_reason, url(address, retrieved_on_2026_11_30)))), attribute(special_category, attested(false, attestation(controller_host, stated_on_2026_11_30, stated_reason, document(upload_number, digest))))], Problems),
    Problems == [].
test(evidence_of_another_form_passes) :-
    sole_problems([attribute(child_data_subject, attested(false, attestation(controller_host, stated_on_2026_11_30, stated_reason, letter(signed))))], Problems),
    Problems == [].
test(an_input_problem_answers_both_queries_first) :-
    Profile = [attribute(contract_necessary, true), attribute(colour, red)],
    lawful_basis_status(Profile, input_problems([unknown_key(colour)]), [], []),
    purpose_compatibility(Profile, input_problems([unknown_key(colour)]), [], []).

test(every_other_bound_status_is_rejected, fail) :-
    gdpr_art6_lawful_basis_profile_for(todo_baseline_subject, Profile),
    findall(Status, gdpr_art6_lawful_basis_status(Profile, Status), [BaselineStatus]),
    gdpr_art6_lawful_basis_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    gdpr_art6_lawful_basis_status(Profile, Other).
test(the_baseline_rejects_ineligible_bound, fail) :-
    gdpr_art6_lawful_basis_profile_for(todo_baseline_subject, Profile),
    lawful_basis_status(Profile, ineligible, _, _).
test(a_referral_rejects_a_bound_missing_key, fail) :-
    lawful_basis_status([attribute(basis_claimed, consent)], indeterminate(_), _, _).
test(a_compatible_purpose_rejects_not_compatible_bound, fail) :-
    gdpr_art6_lawful_basis_profile_for(further_processing_compatible, Profile),
    purpose_compatibility(Profile, purpose_not_compatible, _, _).

cp_test_names([status_holds_with_the_verdict_bound, the_baseline_holds_with_eligible_bound, a_whole_referral_answer_holds_bound, a_compatible_purpose_holds_bound, a_bound_missing_key_of_purpose_compatibility_holds, an_unbound_profile_is_wrong_type, a_partial_list_is_wrong_type, a_list_with_an_unbound_element_is_wrong_type, a_list_with_a_foreign_element_is_wrong_type_alone, an_atom_is_not_an_attribute_list, an_unbound_profile_answers_lawful_basis_with_input_problems, an_unbound_profile_answers_purpose_compatibility_with_input_problems, an_unbound_key_is_reported_as_given, two_different_unbound_keys_are_two_keys, the_same_unbound_key_twice_is_one_key, a_number_key_is_an_unknown_key, a_repeated_unknown_key_is_named_once, contract_problems_come_before_unknown_keys, a_duplicate_key_with_a_wrong_value_is_only_a_duplicate, problems_follow_the_contract_key_order, an_unbound_value_is_wrong_type, a_basis_outside_the_six_is_wrong_type, an_attested_judgement_is_wrong_type, a_bare_false_for_an_outside_fact_is_wrong_type, an_attested_unsure_is_wrong_type, an_attested_term_with_no_attestation_is_wrong_type, a_five_argument_attestation_is_wrong_type, a_second_argument_that_is_not_an_attestation_is_wrong_type, an_unbound_attestation_part_is_wrong_type, evidence_holding_an_unbound_part_is_wrong_type, url_and_document_evidence_pass, evidence_of_another_form_passes, an_input_problem_answers_both_queries_first]).
cp_test_fail_names([every_other_bound_status_is_rejected, the_baseline_rejects_ineligible_bound, a_referral_rejects_a_bound_missing_key, a_compatible_purpose_rejects_not_compatible_bound]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
