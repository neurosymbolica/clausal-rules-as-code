% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_art27_representative_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_gdpr_art27_representative_uk_gdpr_art27_representative, [uk_gdpr_territorial_scope/3, representative_designation_duty/3, representative_designation_check/3, uk_gdpr_art27_representative_status/2, uk_gdpr_art27_representative_status_values/1]).
:- use_module(m__uk_uk_gdpr_art27_representative_fixtures, [uk_gdpr_art27_representative_profile_for/2]).

territorial_of(Subject, Result) :-
    uk_gdpr_art27_representative_profile_for(Subject, Profile),
    uk_gdpr_territorial_scope(Profile, Result, _).

duty_of(Subject, Result) :-
    uk_gdpr_art27_representative_profile_for(Subject, Profile),
    representative_designation_duty(Profile, Result, _).

check_of(Subject, Result) :-
    uk_gdpr_art27_representative_profile_for(Subject, Profile),
    representative_designation_check(Profile, Result, _).

test(a1_positive_establishment) :-
    territorial_of(uk_established_controller, applies_by_establishment).
test(a1_near_miss_gets_not_met) :-
    territorial_of(uk_established_processing_outside_establishment_context, territorial_scope_not_met).
test(a2_positive_targeting) :-
    territorial_of(non_uk_online_retailer_targeting, applies_by_targeting).
test(a2_near_miss_gets_not_met) :-
    territorial_of(non_uk_retailer_without_uk_data_subjects, territorial_scope_not_met).
test(a3_positive_public_international_law) :-
    territorial_of(embassy_controller_public_international_law, applies_by_public_international_law).
test(a3_near_miss_gets_not_met) :-
    territorial_of(non_uk_processor_no_ground, territorial_scope_not_met).
test(a4_positive_not_met) :-
    territorial_of(non_uk_processor_no_ground, territorial_scope_not_met).
test(b1_positive_not_applicable) :-
    duty_of(non_uk_retailer_without_uk_data_subjects, not_applicable).
test(b1_near_miss_gets_required) :-
    duty_of(non_uk_online_retailer_targeting, required).
test(b1_an_establishment_is_not_applicable) :-
    duty_of(uk_established_controller, not_applicable).
test(b2_positive_public_body) :-
    duty_of(non_uk_public_body_targeting, exempt_art27_2_b).
test(b2_near_miss_gets_required) :-
    duty_of(non_uk_private_body_targeting, required).
test(b3_positive_occasional_low_risk) :-
    duty_of(non_uk_occasional_low_risk_processor, exempt_art27_2_a).
test(b3_near_miss_gets_required) :-
    duty_of(non_uk_occasional_large_scale_special_data_processor, required).
test(b3_absent_public_authority_is_asked_for) :-
    duty_of(non_uk_processor_public_authority_unstated, indeterminate([public_authority_or_body])).
test(b4_positive_required) :-
    duty_of(non_uk_private_body_targeting, required).
test(c1_positive_no_designation) :-
    check_of(no_designation_made, no_representative_designated).
test(c2_positive_all_met) :-
    check_of(designation_fully_compliant, all_requirements_met).
test(c2_near_miss_gets_requirements_not_met) :-
    check_of(designation_not_in_writing, requirements_not_met([designation_in_writing])).
test(referral_positive_unsure_monitoring) :-
    duty_of(unsure_monitoring_only_ground, needs_legal_review(open_textured(monitoring_behaviour_of_data_subjects_in_united_kingdom, cite(uk_gdpr_art_3_2_b)), _)).
test(referral_near_miss_gets_required) :-
    duty_of(confirmed_monitoring_only_ground, required).
test(input_problems_positive_malformed) :-
    duty_of(malformed_duplicate_and_unknown, input_problems([duplicate_key(party_role), unknown_key(colour)])).
test(input_problems_near_miss_gets_indeterminate) :-
    duty_of(well_formed_single_party_role, indeterminate([established_in_united_kingdom])).
test(the_status_table_has_a_near_miss_atom) :-
    uk_gdpr_art27_representative_status_values(StatusValues),
    StatusValues = [_, _|_].
test(the_near_miss_atoms_are_table_atoms) :-
    uk_gdpr_art27_representative_status_values(StatusValues),
    member(required, StatusValues),
    member(exempt_art27_2_b, StatusValues),
    member(exempt_art27_2_a, StatusValues),
    member(not_applicable, StatusValues).

test(a1_near_miss_outside_establishment_context, fail) :-
    territorial_of(uk_established_processing_outside_establishment_context, applies_by_establishment).
test(a2_near_miss_no_uk_data_subjects, fail) :-
    territorial_of(non_uk_retailer_without_uk_data_subjects, applies_by_targeting).
test(a3_near_miss_processor, fail) :-
    territorial_of(non_uk_processor_no_ground, applies_by_public_international_law).
test(a4_near_miss_controller_is_not_not_met, fail) :-
    territorial_of(embassy_controller_public_international_law, territorial_scope_not_met).
test(b1_near_miss_uk_data_subjects, fail) :-
    duty_of(non_uk_online_retailer_targeting, not_applicable).
test(b2_near_miss_private_body, fail) :-
    duty_of(non_uk_private_body_targeting, exempt_art27_2_b).
test(b3_near_miss_large_scale_special_data, fail) :-
    duty_of(non_uk_occasional_large_scale_special_data_processor, exempt_art27_2_a).
test(b3_absent_public_authority_is_not_settled_as_exempt, fail) :-
    duty_of(non_uk_processor_public_authority_unstated, exempt_art27_2_a).
test(b4_near_miss_public_body, fail) :-
    duty_of(non_uk_public_body_targeting, required).
test(c1_near_miss_designated, fail) :-
    check_of(designation_fully_compliant, no_representative_designated).
test(c2_near_miss_not_in_writing, fail) :-
    check_of(designation_not_in_writing, all_requirements_met).
test(referral_near_miss_confirmed_monitoring, fail) :-
    duty_of(confirmed_monitoring_only_ground, needs_legal_review(_, _)).
test(input_problems_near_miss_well_formed, fail) :-
    duty_of(well_formed_single_party_role, input_problems(_)).
test(the_public_body_yields_no_other_table_status, fail) :-
    uk_gdpr_art27_representative_profile_for(non_uk_public_body_targeting, Profile),
    uk_gdpr_art27_representative_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, exempt_art27_2_b),
    uk_gdpr_art27_representative_status(Profile, Other).

cp_test_names([a1_positive_establishment, a1_near_miss_gets_not_met, a2_positive_targeting, a2_near_miss_gets_not_met, a3_positive_public_international_law, a3_near_miss_gets_not_met, a4_positive_not_met, b1_positive_not_applicable, b1_near_miss_gets_required, b1_an_establishment_is_not_applicable, b2_positive_public_body, b2_near_miss_gets_required, b3_positive_occasional_low_risk, b3_near_miss_gets_required, b3_absent_public_authority_is_asked_for, b4_positive_required, c1_positive_no_designation, c2_positive_all_met, c2_near_miss_gets_requirements_not_met, referral_positive_unsure_monitoring, referral_near_miss_gets_required, input_problems_positive_malformed, input_problems_near_miss_gets_indeterminate, the_status_table_has_a_near_miss_atom, the_near_miss_atoms_are_table_atoms]).
cp_test_fail_names([a1_near_miss_outside_establishment_context, a2_near_miss_no_uk_data_subjects, a3_near_miss_processor, a4_near_miss_controller_is_not_not_met, b1_near_miss_uk_data_subjects, b2_near_miss_private_body, b3_near_miss_large_scale_special_data, b3_absent_public_authority_is_not_settled_as_exempt, b4_near_miss_public_body, c1_near_miss_designated, c2_near_miss_not_in_writing, referral_near_miss_confirmed_monitoring, input_problems_near_miss_well_formed, the_public_body_yields_no_other_table_status]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
