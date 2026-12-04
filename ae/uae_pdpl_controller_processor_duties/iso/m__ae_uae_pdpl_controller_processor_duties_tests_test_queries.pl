% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_controller_processor_duties_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_controller_processor_duties_queries, [uae_pdpl_controller_processor_duties_profile_keys/1, uae_pdpl_controller_processor_duties_what_if/4, officer_required/0, record_complete/0]).
:- use_module(m__ae_uae_pdpl_controller_processor_duties_kernel, [uae_pdpl_controller_processor_duties_input_problems/2]).
:- use_module(m__ae_uae_pdpl_controller_processor_duties_fixtures, [uae_pdpl_controller_processor_duties_profile_for/2]).

what_if_statuses(Subject, Key, Value, Statuses) :-
    uae_pdpl_controller_processor_duties_profile_for(Subject, Profile),
    findall(Status, uae_pdpl_controller_processor_duties_what_if(Profile, Key, Value, Status), Statuses).

test(profile_keys_are_the_contract_keys) :-
    uae_pdpl_controller_processor_duties_profile_keys(ProfileKeys),
    ProfileKeys == [processing_would_cause_high_level_risk_through_new_technologies_or_volume_of_data, processing_involves_systematic_and_comprehensive_assessment_of_sensitive_personal_data, processing_on_large_volume_of_sensitive_personal_data, processing_uses_modern_technologies_posing_high_risk_to_privacy_and_confidentiality, processing_includes_systematic_automated_assessment_of_personal_aspects_with_legal_or_serious_effects, assessment_explains_processing_operations_and_purpose, assessment_evaluates_necessity_and_suitability_for_purpose, assessment_evaluates_risks_to_privacy_and_confidentiality, assessment_gives_measures_to_reduce_risks, record_gives_controller_data, record_gives_processor_data, data_protection_officer_appointed, record_gives_data_protection_officer_data, record_describes_categories_of_personal_data, record_gives_persons_authorised_to_access, record_gives_processing_times_limits_and_scope, record_gives_erasure_modification_and_processing_mechanism, record_gives_purpose_of_processing, record_gives_cross_border_movement_and_processing_data, record_gives_information_security_and_processing_measures, security_measures_ensure_highest_standard_suitable_for_risks, security_measures_include_encryption_and_pseudonymisation, security_measures_ensure_continuous_confidentiality_safety_accuracy_and_flexibility, security_measures_ensure_timely_retrieval_and_access_after_failure, security_measures_ensure_testing_and_evaluation_of_effectiveness].
test(the_re_exported_input_check_passes_an_empty_profile) :-
    uae_pdpl_controller_processor_duties_input_problems([], Problems),
    Problems == [].
test(the_re_exported_input_check_names_an_unknown_key) :-
    uae_pdpl_controller_processor_duties_input_problems([attribute(stray_key, true)], Problems),
    Problems == [unknown_key(stray_key)].
test(what_if_stating_the_missing_case_false_settles_compliant) :-
    what_if_statuses(officer_case_b_unstated, processing_involves_systematic_and_comprehensive_assessment_of_sensitive_personal_data, false, Statuses),
    Statuses == [duties_compliant].
test(what_if_stating_the_missing_case_unsure_refers) :-
    what_if_statuses(officer_case_b_unstated, processing_involves_systematic_and_comprehensive_assessment_of_sensitive_personal_data, unsure, Statuses),
    Statuses == [duties_referred_to_legal_review].
test(what_if_no_officer_appointed_makes_the_record_complete) :-
    what_if_statuses(records_officer_appointed_but_data_absent, data_protection_officer_appointed, false, Statuses),
    Statuses == [duties_compliant].
test(what_if_keeping_the_officer_appointed_stays_non_compliant) :-
    what_if_statuses(records_officer_appointed_but_data_absent, data_protection_officer_appointed, true, Statuses),
    Statuses == [duties_non_compliant].
test(what_if_a_value_outside_its_type_is_input_invalid) :-
    what_if_statuses(records_complete_with_officer, record_gives_controller_data, unsure, Statuses),
    Statuses == [duties_input_invalid].
test(what_if_replaces_every_duplicate_of_the_key) :-
    findall(Status, uae_pdpl_controller_processor_duties_what_if([attribute(processing_would_cause_high_level_risk_through_new_technologies_or_volume_of_data, true), attribute(processing_would_cause_high_level_risk_through_new_technologies_or_volume_of_data, false)], processing_would_cause_high_level_risk_through_new_technologies_or_volume_of_data, true, Status), Statuses),
    Statuses == [duties_compliant].
test(the_result_atoms_are_reachable) :-
    officer_required,
    record_complete.
test(the_result_terms_build) :-
    MissingMeasure = security_missing_measure(measure_a_encryption_and_pseudonymisation),
    functor(MissingMeasure, security_missing_measure, 1),
    MissingContent = record_missing_item(record_item_processor_data),
    MissingContent = record_missing_item(Content),
    Content == record_item_processor_data,
    Problems = input_problems([wrong_type(profile)]),
    functor(Problems, input_problems, 1).

test(what_if_stating_the_missing_case_is_no_longer_indeterminate, fail) :-
    uae_pdpl_controller_processor_duties_profile_for(officer_case_b_unstated, Profile),
    uae_pdpl_controller_processor_duties_what_if(Profile, processing_involves_systematic_and_comprehensive_assessment_of_sensitive_personal_data, false, duties_indeterminate).

cp_test_names([profile_keys_are_the_contract_keys, the_re_exported_input_check_passes_an_empty_profile, the_re_exported_input_check_names_an_unknown_key, what_if_stating_the_missing_case_false_settles_compliant, what_if_stating_the_missing_case_unsure_refers, what_if_no_officer_appointed_makes_the_record_complete, what_if_keeping_the_officer_appointed_stays_non_compliant, what_if_a_value_outside_its_type_is_input_invalid, what_if_replaces_every_duplicate_of_the_key, the_result_atoms_are_reachable, the_result_terms_build]).
cp_test_fail_names([what_if_stating_the_missing_case_is_no_longer_indeterminate]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
