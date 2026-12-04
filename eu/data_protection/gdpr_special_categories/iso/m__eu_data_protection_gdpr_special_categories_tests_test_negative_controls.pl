% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_special_categories_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_special_categories_processing_permitted, [processing_permitted/2, processing_permitted_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_special_categories_kernel, [gdpr_special_categories_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_special_categories_fixtures, [gdpr_special_categories_profile_for/2]).

verdict_status(Subject, Status) :-
    gdpr_special_categories_profile_for(Subject, Profile),
    processing_permitted(Profile, Status).

test(the_status_table_holds_both_bare_atoms) :-
    processing_permitted_status_values(StatusValues),
    member(eligible, StatusValues),
    member(ineligible, StatusValues).
test(no_special_category_is_eligible) :-
    verdict_status(not_special_category, eligible).
test(health_without_a_claim_is_ineligible) :-
    verdict_status(health_no_claim_ineligible, ineligible).
test(explicit_consent_is_eligible) :-
    verdict_status(health_explicit_consent_eligible, eligible).
test(a_legal_bar_is_ineligible) :-
    verdict_status(health_consent_barred_by_law_ineligible, ineligible).
test(an_unsure_consent_definition_is_referred) :-
    verdict_status(health_consent_unsure_referral, needs_legal_review(open_textured(consent_satisfies_definition, cite(eu_reg_2016_679_art_4_11)), _)).
test(no_further_conditions_is_eligible) :-
    verdict_status(health_consent_further_conditions_attested_false_eligible, eligible).
test(further_conditions_attested_true_are_referred) :-
    verdict_status(health_consent_further_conditions_attested_true_referral, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_4)), _)).
test(consent_with_official_authority_is_eligible) :-
    verdict_status(health_consent_with_official_authority_eligible, eligible).
test(consent_without_official_authority_is_indeterminate) :-
    verdict_status(health_consent_without_official_authority_indeterminate, indeterminate([criminal_data_law_safeguards_appropriate])).
test(manifestly_public_data_is_eligible) :-
    verdict_status(political_made_public_eligible, eligible).
test(public_but_not_limited_is_ineligible) :-
    verdict_status(political_public_but_not_limited_ineligible, ineligible).
test(employment_law_attested_is_eligible) :-
    verdict_status(employment_law_attested_eligible, eligible).
test(employment_law_attested_false_is_ineligible) :-
    verdict_status(employment_law_attested_false_ineligible, ineligible).
test(employment_law_absent_is_referred) :-
    verdict_status(employment_law_absent_referral, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_9_2_b), cite(eu_reg_2016_679_art_9_2_b)), _)).
test(health_care_under_contract_is_eligible) :-
    verdict_status(health_care_contract_eligible, eligible).
test(health_care_without_contract_is_referred) :-
    verdict_status(health_care_no_contract_referral, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_9_2_h), cite(eu_reg_2016_679_art_9_2_h)), _)).
test(sex_life_true_without_a_claim_is_ineligible) :-
    verdict_status(scope_sex_life_true_ineligible, ineligible).
test(sex_life_unsure_is_referred) :-
    verdict_status(scope_sex_life_unsure_referral, needs_legal_review(open_textured(concerns_sex_life_or_sexual_orientation, cite(eu_reg_2016_679_art_9_1)), _)).
test(criminal_data_authorised_by_law_is_eligible) :-
    verdict_status(criminal_authorised_by_law_eligible, eligible).
test(a_comprehensive_register_is_ineligible) :-
    verdict_status(criminal_register_route_b_ineligible, ineligible).
test(criminal_data_under_official_authority_is_eligible) :-
    verdict_status(criminal_official_authority_eligible, eligible).
test(criminal_data_on_no_route_is_ineligible) :-
    verdict_status(criminal_no_route_ineligible, ineligible).
test(complete_research_is_eligible) :-
    verdict_status(research_complete_eligible, eligible).
test(research_with_missing_keys_is_indeterminate) :-
    verdict_status(research_missing_keys_indeterminate, indeterminate([_|_])).
test(the_well_formed_control_is_ineligible) :-
    verdict_status(well_formed_health_control_ineligible, ineligible).
test(a_malformed_profile_gets_only_its_problems) :-
    verdict_status(duplicate_and_unknown_key_problems, input_problems([duplicate_key(concerns_health), unknown_key(colour)])).

test(health_without_a_claim_is_not_eligible, fail) :-
    verdict_status(health_no_claim_ineligible, eligible).
test(a_legal_bar_is_not_eligible, fail) :-
    verdict_status(health_consent_barred_by_law_ineligible, eligible).
test(an_unsure_consent_definition_is_not_eligible, fail) :-
    verdict_status(health_consent_unsure_referral, eligible).
test(further_conditions_attested_true_are_not_eligible, fail) :-
    verdict_status(health_consent_further_conditions_attested_true_referral, eligible).
test(consent_without_official_authority_is_not_eligible, fail) :-
    verdict_status(health_consent_without_official_authority_indeterminate, eligible).
test(public_but_not_limited_is_not_eligible, fail) :-
    verdict_status(political_public_but_not_limited_ineligible, eligible).
test(employment_law_attested_false_is_not_eligible, fail) :-
    verdict_status(employment_law_attested_false_ineligible, eligible).
test(employment_law_absent_is_not_ineligible, fail) :-
    verdict_status(employment_law_absent_referral, ineligible).
test(health_care_without_contract_is_not_eligible, fail) :-
    verdict_status(health_care_no_contract_referral, eligible).
test(sex_life_unsure_is_not_ineligible, fail) :-
    verdict_status(scope_sex_life_unsure_referral, ineligible).
test(a_comprehensive_register_is_not_eligible, fail) :-
    verdict_status(criminal_register_route_b_ineligible, eligible).
test(criminal_data_on_no_route_is_not_eligible, fail) :-
    verdict_status(criminal_no_route_ineligible, eligible).
test(research_with_missing_keys_is_not_eligible, fail) :-
    verdict_status(research_missing_keys_indeterminate, eligible).
test(the_well_formed_control_has_no_input_problem, fail) :-
    gdpr_special_categories_profile_for(well_formed_health_control_ineligible, Profile),
    gdpr_special_categories_input_problems(Profile, [_|_]).
test(a_malformed_profile_is_not_ineligible, fail) :-
    verdict_status(duplicate_and_unknown_key_problems, ineligible).

cp_test_names([the_status_table_holds_both_bare_atoms, no_special_category_is_eligible, health_without_a_claim_is_ineligible, explicit_consent_is_eligible, a_legal_bar_is_ineligible, an_unsure_consent_definition_is_referred, no_further_conditions_is_eligible, further_conditions_attested_true_are_referred, consent_with_official_authority_is_eligible, consent_without_official_authority_is_indeterminate, manifestly_public_data_is_eligible, public_but_not_limited_is_ineligible, employment_law_attested_is_eligible, employment_law_attested_false_is_ineligible, employment_law_absent_is_referred, health_care_under_contract_is_eligible, health_care_without_contract_is_referred, sex_life_true_without_a_claim_is_ineligible, sex_life_unsure_is_referred, criminal_data_authorised_by_law_is_eligible, a_comprehensive_register_is_ineligible, criminal_data_under_official_authority_is_eligible, criminal_data_on_no_route_is_ineligible, complete_research_is_eligible, research_with_missing_keys_is_indeterminate, the_well_formed_control_is_ineligible, a_malformed_profile_gets_only_its_problems]).
cp_test_fail_names([health_without_a_claim_is_not_eligible, a_legal_bar_is_not_eligible, an_unsure_consent_definition_is_not_eligible, further_conditions_attested_true_are_not_eligible, consent_without_official_authority_is_not_eligible, public_but_not_limited_is_not_eligible, employment_law_attested_false_is_not_eligible, employment_law_absent_is_not_ineligible, health_care_without_contract_is_not_eligible, sex_life_unsure_is_not_ineligible, a_comprehensive_register_is_not_eligible, criminal_data_on_no_route_is_not_eligible, research_with_missing_keys_is_not_eligible, the_well_formed_control_has_no_input_problem, a_malformed_profile_is_not_ineligible]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
