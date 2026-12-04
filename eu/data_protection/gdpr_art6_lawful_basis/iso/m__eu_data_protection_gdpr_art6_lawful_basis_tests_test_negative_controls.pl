% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_art6_lawful_basis_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_art6_lawful_basis_gdpr_art6_lawful_basis, [lawful_basis_status/4, purpose_compatibility/4, gdpr_art6_lawful_basis_status/2, gdpr_art6_lawful_basis_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_art6_lawful_basis_fixtures, [gdpr_art6_lawful_basis_profile_for/2]).

statement(Value, attested(Value, attestation(controller_host, stated_on_2026_11_30, stated_reason, none))).

fixture_result(Subject, Result) :-
    gdpr_art6_lawful_basis_profile_for(Subject, Profile),
    lawful_basis_status(Profile, Result, _, _).

fixture_purpose_result(Subject, Result) :-
    gdpr_art6_lawful_basis_profile_for(Subject, Profile),
    purpose_compatibility(Profile, Result, _, _).

test(the_status_table_has_a_near_miss_atom) :-
    gdpr_art6_lawful_basis_status_values(StatusValues),
    StatusValues = [_, _|_].
test(the_baseline_profile_yields_exactly_one_status) :-
    gdpr_art6_lawful_basis_profile_for(todo_baseline_subject, Profile),
    findall(Status, gdpr_art6_lawful_basis_status(Profile, Status), [_]).
test(way_a_consent_attested_true_is_eligible) :-
    fixture_result(consent_claimed_attested_true, eligible).
test(way_a_near_miss_consent_attested_false_is_ineligible) :-
    fixture_result(consent_claimed_attested_false, ineligible).
test(way_b_necessary_is_eligible) :-
    fixture_result(contract_claimed_necessary, eligible).
test(way_b_near_miss_not_necessary_is_ineligible) :-
    fixture_result(contract_claimed_not_necessary, ineligible).
test(way_c_with_its_law_is_eligible) :-
    fixture_result(legal_obligation_claimed_with_law, eligible).
test(way_c_near_miss_without_its_law_is_ineligible) :-
    fixture_result(legal_obligation_claimed_without_law, ineligible).
test(way_c_near_miss_not_necessary_is_ineligible) :-
    fixture_result(legal_obligation_claimed_not_necessary, ineligible).
test(way_d_necessary_is_eligible) :-
    fixture_result(vital_interests_claimed_necessary, eligible).
test(way_d_near_miss_not_necessary_is_ineligible) :-
    fixture_result(vital_interests_claimed_not_necessary, ineligible).
test(way_e_with_its_law_is_eligible) :-
    fixture_result(public_interest_task_claimed_with_law, eligible).
test(way_e_near_miss_without_its_law_is_ineligible) :-
    fixture_result(public_interest_task_claimed_without_law, ineligible).
test(way_f_not_overridden_is_eligible) :-
    fixture_result(legitimate_interests_claimed_not_overridden, eligible).
test(way_f_near_miss_public_authority_is_ineligible) :-
    fixture_result(legitimate_interests_claimed_public_authority, ineligible).
test(way_f_near_miss_overridden_is_ineligible) :-
    fixture_result(legitimate_interests_claimed_overridden, ineligible).
test(way_f_without_a_stated_balance_names_it) :-
    lawful_basis_status([attribute(basis_claimed, legitimate_interests), attribute(processing_by_public_authority_in_its_tasks, false), attribute(legitimate_interests_pursued, true)], indeterminate([interests_overridden]), [], []).
test(every_way_ruled_out_is_ineligible) :-
    fixture_result(every_way_ruled_out, ineligible).
test(near_miss_one_way_left_is_eligible) :-
    fixture_result(every_way_ruled_out_but_contract, eligible).
test(a_claimed_failing_basis_is_ineligible_whatever_another_way_says) :-
    lawful_basis_status([attribute(basis_claimed, contract), attribute(contract_necessary, false), attribute(vital_interests_necessary, true)], ineligible, [], _).
test(near_miss_no_claim_considers_every_way) :-
    lawful_basis_status([attribute(contract_necessary, false), attribute(vital_interests_necessary, true)], eligible, [], _).
test(step_3a_names_a_one_step_judgement_before_a_one_step_statement) :-
    fixture_result(empty_profile, indeterminate([contract_necessary])).
test(near_miss_without_a_one_step_judgement_the_statement_is_referred) :-
    lawful_basis_status([attribute(contract_necessary, false), attribute(vital_interests_necessary, false)], needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_6_1_a), cite(consent_basis_statement)), _), [], []).
test(step_3b_refers_the_one_step_statement) :-
    fixture_result(one_step_statement_before_missing_judgement, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_6_1_a), cite(consent_basis_statement)), _)).
test(near_miss_with_the_statement_attested_false_the_judgement_is_named) :-
    fixture_result(missing_judgement_of_two_key_way, indeterminate([legal_obligation_necessary])).
test(step_5_refers_the_absent_law_statement) :-
    fixture_result(absent_law_statement_before_unsure_judgement, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_6_3), cite(public_interest_task_law_statement)), _)).
test(near_miss_with_the_law_attested_the_unsure_judgement_is_referred) :-
    statement(true, Law),
    lawful_basis_status([attribute(basis_claimed, public_interest_task), attribute(public_interest_task_necessary, unsure), attribute(public_interest_task_laid_down_by_law, Law)], needs_legal_review(open_textured(public_interest_task_necessary, cite(eu_reg_2016_679_art_6_1_e)), [inputs_relied_on([basis_claimed - public_interest_task, public_interest_task_necessary - unsure, public_interest_task_laid_down_by_law - Law])]), [], []).
test(step_6_an_unsure_judgement_is_referred) :-
    fixture_result(unsure_contract_necessity, needs_legal_review(open_textured(contract_necessary, cite(eu_reg_2016_679_art_6_1_b)), _)).
test(near_miss_a_stated_necessity_is_eligible) :-
    fixture_result(contract_claimed_necessary, eligible).
test(step_0_an_unknown_key_answers_with_input_problems) :-
    fixture_result(unknown_key_profile, input_problems([unknown_key(colour)])).
test(near_miss_without_the_unknown_key_is_eligible) :-
    lawful_basis_status([attribute(contract_necessary, true)], eligible, [], _).
test(step_7_no_new_purpose_is_not_engaged) :-
    fixture_purpose_result(further_processing_not_new_purpose, compatibility_test_not_engaged).
test(near_miss_a_new_purpose_reads_the_judgement) :-
    purpose_compatibility([attribute(new_purpose_processing, true), attribute(compatible_purpose, true)], purpose_compatible, [], _).
test(step_7a_a_factor_left_out_is_not_ascertained) :-
    fixture_purpose_result(further_processing_factor_left_out, compatibility_not_ascertained).
test(near_miss_every_factor_taken_into_account_is_compatible) :-
    fixture_purpose_result(further_processing_compatible, purpose_compatible).
test(step_8_not_compatible) :-
    fixture_purpose_result(further_processing_not_compatible, purpose_not_compatible).
test(step_9_unsure_is_referred) :-
    fixture_purpose_result(further_processing_compatibility_unsure, needs_legal_review(open_textured(compatible_purpose, cite(eu_reg_2016_679_art_6_4)), _)).
test(an_absent_factor_leaves_the_judgement_named) :-
    purpose_compatibility([attribute(new_purpose_processing, true)], indeterminate([compatible_purpose]), [], []).

test(the_baseline_profile_yields_no_other_table_status, fail) :-
    gdpr_art6_lawful_basis_profile_for(todo_baseline_subject, Profile),
    findall(Status, gdpr_art6_lawful_basis_status(Profile, Status), [BaselineStatus]),
    gdpr_art6_lawful_basis_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    gdpr_art6_lawful_basis_status(Profile, Other).
test(way_a_near_miss_consent_attested_false_is_not_eligible, fail) :-
    fixture_result(consent_claimed_attested_false, eligible).
test(way_b_near_miss_not_necessary_is_not_eligible, fail) :-
    fixture_result(contract_claimed_not_necessary, eligible).
test(way_c_near_miss_necessity_alone_is_not_eligible, fail) :-
    fixture_result(legal_obligation_claimed_without_law, eligible).
test(way_c_near_miss_the_law_alone_is_not_eligible, fail) :-
    fixture_result(legal_obligation_claimed_not_necessary, eligible).
test(way_d_near_miss_not_necessary_is_not_eligible, fail) :-
    fixture_result(vital_interests_claimed_not_necessary, eligible).
test(way_e_near_miss_without_its_law_is_not_eligible, fail) :-
    fixture_result(public_interest_task_claimed_without_law, eligible).
test(way_f_near_miss_public_authority_is_not_eligible, fail) :-
    fixture_result(legitimate_interests_claimed_public_authority, eligible).
test(way_f_near_miss_overridden_is_not_eligible, fail) :-
    fixture_result(legitimate_interests_claimed_overridden, eligible).
test(way_f_without_a_stated_balance_is_not_eligible, fail) :-
    lawful_basis_status([attribute(basis_claimed, legitimate_interests), attribute(processing_by_public_authority_in_its_tasks, false), attribute(legitimate_interests_pursued, true)], eligible, _, _).
test(near_miss_one_way_left_is_not_ineligible, fail) :-
    fixture_result(every_way_ruled_out_but_contract, ineligible).
test(a_claimed_failing_basis_is_not_eligible, fail) :-
    lawful_basis_status([attribute(basis_claimed, contract), attribute(contract_necessary, false), attribute(vital_interests_necessary, true)], eligible, _, _).
test(step_3a_never_names_the_consent_statement, fail) :-
    fixture_result(empty_profile, indeterminate([consent_given_and_conditions_met])).
test(near_miss_without_a_one_step_judgement_is_not_indeterminate, fail) :-
    lawful_basis_status([attribute(contract_necessary, false), attribute(vital_interests_necessary, false)], indeterminate(_), _, _).
test(step_3b_does_not_name_the_judgement_behind_it, fail) :-
    fixture_result(one_step_statement_before_missing_judgement, indeterminate(_)).
test(near_miss_with_the_statement_attested_false_nothing_is_referred, fail) :-
    fixture_result(missing_judgement_of_two_key_way, needs_legal_review(_, _)).
test(step_5_is_not_an_open_textured_referral, fail) :-
    fixture_result(absent_law_statement_before_unsure_judgement, needs_legal_review(open_textured(_, _), _)).
test(step_6_an_unsure_judgement_is_not_eligible, fail) :-
    fixture_result(unsure_contract_necessity, eligible).
test(step_0_an_unknown_key_is_not_eligible, fail) :-
    fixture_result(unknown_key_profile, eligible).
test(step_7_no_new_purpose_is_not_compatible_either, fail) :-
    fixture_purpose_result(further_processing_not_new_purpose, purpose_compatible).
test(step_7a_a_factor_left_out_is_not_compatible, fail) :-
    fixture_purpose_result(further_processing_factor_left_out, purpose_compatible).
test(near_miss_every_factor_taken_into_account_is_ascertained, fail) :-
    fixture_purpose_result(further_processing_compatible, compatibility_not_ascertained).
test(step_8_not_compatible_is_not_compatible, fail) :-
    fixture_purpose_result(further_processing_not_compatible, purpose_compatible).
test(step_9_unsure_is_not_compatible, fail) :-
    fixture_purpose_result(further_processing_compatibility_unsure, purpose_compatible).
test(an_absent_factor_is_never_named, fail) :-
    purpose_compatibility([attribute(new_purpose_processing, true)], indeterminate([link_between_purposes_taken_into_account]), _, _).

cp_test_names([the_status_table_has_a_near_miss_atom, the_baseline_profile_yields_exactly_one_status, way_a_consent_attested_true_is_eligible, way_a_near_miss_consent_attested_false_is_ineligible, way_b_necessary_is_eligible, way_b_near_miss_not_necessary_is_ineligible, way_c_with_its_law_is_eligible, way_c_near_miss_without_its_law_is_ineligible, way_c_near_miss_not_necessary_is_ineligible, way_d_necessary_is_eligible, way_d_near_miss_not_necessary_is_ineligible, way_e_with_its_law_is_eligible, way_e_near_miss_without_its_law_is_ineligible, way_f_not_overridden_is_eligible, way_f_near_miss_public_authority_is_ineligible, way_f_near_miss_overridden_is_ineligible, way_f_without_a_stated_balance_names_it, every_way_ruled_out_is_ineligible, near_miss_one_way_left_is_eligible, a_claimed_failing_basis_is_ineligible_whatever_another_way_says, near_miss_no_claim_considers_every_way, step_3a_names_a_one_step_judgement_before_a_one_step_statement, near_miss_without_a_one_step_judgement_the_statement_is_referred, step_3b_refers_the_one_step_statement, near_miss_with_the_statement_attested_false_the_judgement_is_named, step_5_refers_the_absent_law_statement, near_miss_with_the_law_attested_the_unsure_judgement_is_referred, step_6_an_unsure_judgement_is_referred, near_miss_a_stated_necessity_is_eligible, step_0_an_unknown_key_answers_with_input_problems, near_miss_without_the_unknown_key_is_eligible, step_7_no_new_purpose_is_not_engaged, near_miss_a_new_purpose_reads_the_judgement, step_7a_a_factor_left_out_is_not_ascertained, near_miss_every_factor_taken_into_account_is_compatible, step_8_not_compatible, step_9_unsure_is_referred, an_absent_factor_leaves_the_judgement_named]).
cp_test_fail_names([the_baseline_profile_yields_no_other_table_status, way_a_near_miss_consent_attested_false_is_not_eligible, way_b_near_miss_not_necessary_is_not_eligible, way_c_near_miss_necessity_alone_is_not_eligible, way_c_near_miss_the_law_alone_is_not_eligible, way_d_near_miss_not_necessary_is_not_eligible, way_e_near_miss_without_its_law_is_not_eligible, way_f_near_miss_public_authority_is_not_eligible, way_f_near_miss_overridden_is_not_eligible, way_f_without_a_stated_balance_is_not_eligible, near_miss_one_way_left_is_not_ineligible, a_claimed_failing_basis_is_not_eligible, step_3a_never_names_the_consent_statement, near_miss_without_a_one_step_judgement_is_not_indeterminate, step_3b_does_not_name_the_judgement_behind_it, near_miss_with_the_statement_attested_false_nothing_is_referred, step_5_is_not_an_open_textured_referral, step_6_an_unsure_judgement_is_not_eligible, step_0_an_unknown_key_is_not_eligible, step_7_no_new_purpose_is_not_compatible_either, step_7a_a_factor_left_out_is_not_compatible, near_miss_every_factor_taken_into_account_is_ascertained, step_8_not_compatible_is_not_compatible, step_9_unsure_is_not_compatible, an_absent_factor_is_never_named]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
