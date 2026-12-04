% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_chapter_v_transfers_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_transfer, [decide_transfer/2, transfer_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_transfer_basis, [transfer_basis/2]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_fixtures, [gdpr_chapter_v_transfers_profile_for/2]).

verdict_of(Subject, Verdict) :-
    gdpr_chapter_v_transfers_profile_for(Subject, Profile),
    decide_transfer(Profile, Verdict).

basis_of(Subject, Basis) :-
    gdpr_chapter_v_transfers_profile_for(Subject, Profile),
    transfer_basis(Profile, Basis).

test(the_status_table_names_both_final_verdicts) :-
    transfer_status_values(StatusValues),
    StatusValues == [eligible, ineligible].
test(stage_one_adequacy_attested_true_is_eligible) :-
    verdict_of(adequacy_attested_true, eligible),
    basis_of(adequacy_attested_true, art45_adequacy).
test(stage_one_near_miss_adequacy_false_is_ineligible) :-
    verdict_of(adequacy_false_safeguard_false_no_claim, ineligible),
    basis_of(adequacy_false_safeguard_false_no_claim, none).
test(binding_corporate_rules_approved_is_eligible) :-
    verdict_of(binding_corporate_rules_over_false_safeguard, eligible),
    basis_of(binding_corporate_rules_over_false_safeguard, art46_safeguards).
test(binding_corporate_rules_near_miss_attested_false_is_ineligible) :-
    verdict_of(binding_corporate_rules_false_inert, ineligible).
test(safeguard_in_place_is_eligible) :-
    verdict_of(adequacy_false_safeguard_true, eligible),
    basis_of(adequacy_false_safeguard_true, art46_safeguards).
test(safeguard_near_miss_absent_names_the_safeguard) :-
    verdict_of(adequacy_false_safeguard_absent, indeterminate([safeguard_in_place])).
test(absent_adequacy_with_false_safeguard_refers_to_article_45_3) :-
    verdict_of(adequacy_absent_safeguard_false_claim_a, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_45), cite(eu_reg_2016_679_art_45_3)), _)).
test(cross_reference_near_miss_attested_false_reaches_the_derogation) :-
    verdict_of(consent_made_out, eligible).
test(unsure_safeguard_names_the_missing_contract_key) :-
    verdict_of(safeguard_unsure_claim_b_contract_absent, indeterminate([contract_necessity])).
test(unsure_safeguard_near_miss_contract_given_refers_the_safeguard) :-
    verdict_of(safeguard_unsure_claim_b_contract_true, needs_legal_review(open_textured(safeguard_in_place, cite(eu_reg_2016_679_art_46)), _)).
test(point_a_consent_is_eligible) :-
    verdict_of(consent_made_out, eligible),
    basis_of(consent_made_out, art49_derogation).
test(point_a_near_miss_no_consent_is_ineligible) :-
    verdict_of(consent_not_obtained, ineligible).
test(point_a_near_miss_public_powers_is_ineligible) :-
    verdict_of(consent_public_powers, ineligible).
test(point_b_contract_is_eligible) :-
    verdict_of(contract_made_out, eligible).
test(point_b_near_miss_public_powers_is_ineligible) :-
    verdict_of(contract_public_powers, ineligible).
test(point_c_contract_in_the_data_subject_interest_is_eligible) :-
    verdict_of(data_subject_interest_contract_made_out, eligible).
test(point_c_near_miss_public_powers_is_ineligible) :-
    verdict_of(data_subject_interest_contract_public_powers, ineligible).
test(point_d_public_interest_survives_public_powers) :-
    verdict_of(public_interest_public_powers, eligible).
test(point_d_near_miss_not_important_is_ineligible) :-
    verdict_of(public_interest_not_important, ineligible).
test(point_e_legal_claims_is_eligible) :-
    verdict_of(legal_claims_necessary, eligible).
test(point_e_near_miss_unsure_is_referred) :-
    verdict_of(legal_claims_unsure, needs_legal_review(open_textured(legal_claims_necessity, cite(eu_reg_2016_679_art_49_1_e)), _)).
test(point_f_vital_interests_is_eligible) :-
    verdict_of(vital_interests_made_out, eligible).
test(point_f_near_miss_absent_names_the_key) :-
    verdict_of(vital_interests_absent, indeterminate([vital_interests_necessity])).
test(point_g_register_with_absent_requester_condition_is_eligible) :-
    verdict_of(register_requester_absent, eligible).
test(point_g_near_miss_requester_condition_false_is_ineligible) :-
    verdict_of(register_requester_false, ineligible).
test(point_g_absent_flags_are_named) :-
    verdict_of(register_flags_absent, indeterminate([register_public_by_law, register_not_entire])).
test(second_subparagraph_is_eligible) :-
    verdict_of(second_subparagraph_made_out, eligible),
    basis_of(second_subparagraph_made_out, art49_derogation).
test(second_subparagraph_near_miss_point_met_is_ineligible) :-
    verdict_of(second_subparagraph_point_met, ineligible).
test(second_subparagraph_near_miss_unsure_point_is_referred) :-
    verdict_of(second_subparagraph_contract_unsure, needs_legal_review(open_textured(contract_necessity, cite(eu_reg_2016_679_art_49_1_b)), _)).
test(well_formed_counterpart_is_eligible) :-
    verdict_of(well_formed_counterpart, eligible).
test(malformed_profile_gives_its_problems) :-
    verdict_of(malformed_profile, input_problems([duplicate_key(safeguard_in_place), wrong_type(explicit_consent_obtained), unknown_key(transfer_destination)])).
test(recorded_facts_keep_an_adequacy_answer) :-
    verdict_of(onward_and_article_48_recorded, eligible),
    basis_of(onward_and_article_48_recorded, art45_adequacy).
test(recorded_facts_leave_a_transfer_ineligible) :-
    verdict_of(recorded_facts_change_nothing, ineligible).

test(stage_one_near_miss_adequacy_false_is_not_eligible, fail) :-
    verdict_of(adequacy_false_safeguard_false_no_claim, eligible).
test(binding_corporate_rules_near_miss_attested_false_is_not_eligible, fail) :-
    verdict_of(binding_corporate_rules_false_inert, eligible).
test(safeguard_near_miss_absent_is_not_eligible, fail) :-
    verdict_of(adequacy_false_safeguard_absent, eligible).
test(cross_reference_near_miss_attested_false_does_not_refer, fail) :-
    verdict_of(consent_made_out, needs_legal_review(cross_reference_unresolved(_, _), _)).
test(absent_adequacy_with_true_safeguard_does_not_refer, fail) :-
    verdict_of(safeguard_true_adequacy_absent, needs_legal_review(_, _)).
test(unsure_safeguard_near_miss_contract_given_is_not_indeterminate, fail) :-
    verdict_of(safeguard_unsure_claim_b_contract_true, indeterminate(_)).
test(point_a_near_miss_no_consent_is_not_eligible, fail) :-
    verdict_of(consent_not_obtained, eligible).
test(point_a_near_miss_public_powers_is_not_eligible, fail) :-
    verdict_of(consent_public_powers, eligible).
test(point_b_near_miss_public_powers_is_not_eligible, fail) :-
    verdict_of(contract_public_powers, eligible).
test(point_c_near_miss_public_powers_is_not_eligible, fail) :-
    verdict_of(data_subject_interest_contract_public_powers, eligible).
test(point_d_near_miss_not_important_is_not_eligible, fail) :-
    verdict_of(public_interest_not_important, eligible).
test(point_e_near_miss_unsure_is_not_eligible, fail) :-
    verdict_of(legal_claims_unsure, eligible).
test(point_f_near_miss_absent_is_not_eligible, fail) :-
    verdict_of(vital_interests_absent, eligible).
test(point_g_near_miss_requester_condition_false_is_not_eligible, fail) :-
    verdict_of(register_requester_false, eligible).
test(point_g_absent_flags_are_named_not_eligible, fail) :-
    verdict_of(register_flags_absent, eligible).
test(second_subparagraph_near_miss_point_met_is_not_eligible, fail) :-
    verdict_of(second_subparagraph_point_met, eligible).
test(malformed_profile_is_not_eligible, fail) :-
    verdict_of(malformed_profile, eligible).
test(recorded_facts_do_not_make_a_transfer_eligible, fail) :-
    verdict_of(recorded_facts_change_nothing, eligible).

cp_test_names([the_status_table_names_both_final_verdicts, stage_one_adequacy_attested_true_is_eligible, stage_one_near_miss_adequacy_false_is_ineligible, binding_corporate_rules_approved_is_eligible, binding_corporate_rules_near_miss_attested_false_is_ineligible, safeguard_in_place_is_eligible, safeguard_near_miss_absent_names_the_safeguard, absent_adequacy_with_false_safeguard_refers_to_article_45_3, cross_reference_near_miss_attested_false_reaches_the_derogation, unsure_safeguard_names_the_missing_contract_key, unsure_safeguard_near_miss_contract_given_refers_the_safeguard, point_a_consent_is_eligible, point_a_near_miss_no_consent_is_ineligible, point_a_near_miss_public_powers_is_ineligible, point_b_contract_is_eligible, point_b_near_miss_public_powers_is_ineligible, point_c_contract_in_the_data_subject_interest_is_eligible, point_c_near_miss_public_powers_is_ineligible, point_d_public_interest_survives_public_powers, point_d_near_miss_not_important_is_ineligible, point_e_legal_claims_is_eligible, point_e_near_miss_unsure_is_referred, point_f_vital_interests_is_eligible, point_f_near_miss_absent_names_the_key, point_g_register_with_absent_requester_condition_is_eligible, point_g_near_miss_requester_condition_false_is_ineligible, point_g_absent_flags_are_named, second_subparagraph_is_eligible, second_subparagraph_near_miss_point_met_is_ineligible, second_subparagraph_near_miss_unsure_point_is_referred, well_formed_counterpart_is_eligible, malformed_profile_gives_its_problems, recorded_facts_keep_an_adequacy_answer, recorded_facts_leave_a_transfer_ineligible]).
cp_test_fail_names([stage_one_near_miss_adequacy_false_is_not_eligible, binding_corporate_rules_near_miss_attested_false_is_not_eligible, safeguard_near_miss_absent_is_not_eligible, cross_reference_near_miss_attested_false_does_not_refer, absent_adequacy_with_true_safeguard_does_not_refer, unsure_safeguard_near_miss_contract_given_is_not_indeterminate, point_a_near_miss_no_consent_is_not_eligible, point_a_near_miss_public_powers_is_not_eligible, point_b_near_miss_public_powers_is_not_eligible, point_c_near_miss_public_powers_is_not_eligible, point_d_near_miss_not_important_is_not_eligible, point_e_near_miss_unsure_is_not_eligible, point_f_near_miss_absent_is_not_eligible, point_g_near_miss_requester_condition_false_is_not_eligible, point_g_absent_flags_are_named_not_eligible, second_subparagraph_near_miss_point_met_is_not_eligible, malformed_profile_is_not_eligible, recorded_facts_do_not_make_a_transfer_eligible]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
