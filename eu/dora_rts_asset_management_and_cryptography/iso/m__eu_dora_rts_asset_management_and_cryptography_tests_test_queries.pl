% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_asset_management_and_cryptography_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_queries, [dora_rts_asset_management_and_cryptography_profile_keys/1, dora_rts_asset_management_and_cryptography_what_if/4, complete/0, incomplete/0, none_outstanding/0, simplified_framework_entity/0, unsure/0, financial_entity_is_article_16_1_entity/0, certificates_renewed_promptly_before_expiration/0, ict_asset_management_policy/0, prompt_certificate_renewal/0]).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_kernel, [dora_rts_asset_management_and_cryptography_input_problems/2]).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_dora_rts_asset_management_and_cryptography, [decide_dora_rts_asset_management_and_cryptography/2, dora_rts_asset_management_and_cryptography_status/2, dora_rts_asset_management_and_cryptography_checklist/2]).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_fixtures, [dora_rts_asset_management_and_cryptography_profile_for/2, dora_rts_asset_management_and_cryptography_assess/2]).

test(profile_keys_are_the_contract_keys) :-
    dora_rts_asset_management_and_cryptography_profile_keys(ProfileKeys),
    ProfileKeys == [financial_entity_is_article_16_1_entity, financial_entity_is_microenterprise, ict_asset_management_policy_developed_documented_and_implemented, asset_policy_prescribes_monitoring_and_management_of_asset_lifecycle, asset_policy_prescribes_records_of_ict_assets, asset_policy_prescribes_records_for_legacy_system_risk_assessment, ict_asset_management_procedure_developed_documented_and_implemented, asset_procedure_specifies_criticality_assessment_criteria, encryption_policy_developed_documented_and_implemented, encryption_policy_designed_on_data_classification_and_ict_risk_assessment, encryption_policy_has_rules_for_data_at_rest_and_in_transit, encryption_policy_has_rules_for_data_in_use_where_necessary, encryption_policy_has_rules_for_network_connections_and_external_traffic, encryption_policy_has_rules_for_cryptographic_key_management, data_in_use_protected_where_its_encryption_is_not_possible, encryption_policy_has_criteria_for_selecting_cryptographic_techniques, mitigation_and_monitoring_where_leading_practices_or_standards_not_followed, encryption_policy_has_provisions_for_updating_cryptographic_technology, mitigation_and_monitoring_where_cryptographic_technology_not_updated, encryption_policy_requires_recording_of_mitigation_measures_with_reasons, key_management_policy_has_requirements_for_whole_key_lifecycle, key_protection_controls_identified_and_implemented, key_protection_controls_designed_on_data_classification_and_ict_risk_assessment, key_replacement_methods_developed_and_implemented, certificate_register_created_maintained_and_kept_up_to_date, certificates_renewed_promptly_before_expiration].
test(the_re_exported_input_check_answers) :-
    dora_rts_asset_management_and_cryptography_input_problems([attribute(financial_entity_type, x)], [unknown_key(financial_entity_type)]).
test(eligibility_status_of_a_complete_entity) :-
    dora_rts_asset_management_and_cryptography_profile_for(non_microenterprise_all_performed, Profile),
    findall(Status, dora_rts_asset_management_and_cryptography_status(Profile, Status), [complete]).
test(compliance_check_of_the_current_state) :-
    dora_rts_asset_management_and_cryptography_assess(non_microenterprise_legacy_records_missing, dora_rts_asset_management_and_cryptography_verdict(incomplete, Citations)),
    length(Citations, 14).
test(compliance_check_of_a_gate_entity) :-
    dora_rts_asset_management_and_cryptography_profile_for(article_16_1_entity, Profile),
    decide_dora_rts_asset_management_and_cryptography(Profile, dora_rts_asset_management_and_cryptography_verdict(simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)])).
test(justification_every_checklist_item_is_cited) :-
    dora_rts_asset_management_and_cryptography_profile_for(non_microenterprise_all_performed, Profile),
    dora_rts_asset_management_and_cryptography_checklist(Profile, Items),
    length(Items, 25),
    Items = [item(article_16_1_entity, met, cite(eu_reg_2022_2554_art_16_1))|_],
    maplist(item_met_and_cited, Items).
test(justification_names_the_unmet_duty_and_its_provision) :-
    dora_rts_asset_management_and_cryptography_profile_for(non_microenterprise_legacy_records_missing, Profile),
    dora_rts_asset_management_and_cryptography_checklist(Profile, Items),
    member(item(legacy_ict_system_risk_assessment_records, unmet(asset_policy_prescribes_records_for_legacy_system_risk_assessment), cite(eu_reg_2024_1774_art_4_2_c)), Items).
test(justification_marks_the_legacy_duty_inapplicable_for_a_microenterprise) :-
    dora_rts_asset_management_and_cryptography_profile_for(microenterprise_legacy_records_missing, Profile),
    dora_rts_asset_management_and_cryptography_checklist(Profile, Items),
    member(item(legacy_ict_system_risk_assessment_records, inapplicable, cite(eu_reg_2024_1774_art_4_2_c)), Items).
test(what_if_performing_the_missing_duty_completes) :-
    dora_rts_asset_management_and_cryptography_profile_for(non_microenterprise_legacy_records_missing, Profile),
    dora_rts_asset_management_and_cryptography_what_if(Profile, asset_policy_prescribes_records_for_legacy_system_risk_assessment, true, complete).
test(what_if_the_entity_were_a_microenterprise) :-
    dora_rts_asset_management_and_cryptography_profile_for(non_microenterprise_legacy_records_missing, Profile),
    dora_rts_asset_management_and_cryptography_what_if(Profile, financial_entity_is_microenterprise, true, complete).
test(what_if_the_entity_were_an_article_16_1_entity) :-
    dora_rts_asset_management_and_cryptography_profile_for(not_article_16_1_entity_all_false, Profile),
    dora_rts_asset_management_and_cryptography_what_if(Profile, financial_entity_is_article_16_1_entity, true, simplified_framework_entity).
test(what_if_answers_once) :-
    dora_rts_asset_management_and_cryptography_profile_for(gate_stated_twice, Profile),
    findall(Status, dora_rts_asset_management_and_cryptography_what_if(Profile, financial_entity_is_article_16_1_entity, false, Status), [complete]).
test(what_if_an_unknown_key_is_an_input_problem) :-
    dora_rts_asset_management_and_cryptography_profile_for(non_microenterprise_all_performed, Profile),
    dora_rts_asset_management_and_cryptography_what_if(Profile, financial_entity_type, credit_institution, input_problems([unknown_key(financial_entity_type)])).
test(what_if_on_a_list_profile_has_an_answer) :-
    dora_rts_asset_management_and_cryptography_what_if([], financial_entity_is_microenterprise, true, indeterminate([financial_entity_is_article_16_1_entity])).
test(result_atoms_are_exported) :-
    complete,
    incomplete,
    none_outstanding,
    simplified_framework_entity,
    unsure,
    financial_entity_is_article_16_1_entity,
    certificates_renewed_promptly_before_expiration,
    ict_asset_management_policy,
    prompt_certificate_renewal.
test(result_constructor_terms_build_with_their_arity) :-
    functor(required([ict_asset_management_policy]), required, 1),
    functor(outstanding([certificate_register]), outstanding, 1),
    functor(indeterminate([financial_entity_is_microenterprise]), indeterminate, 1),
    functor(needs_legal_review(open_textured(certificate_register_created_maintained_and_kept_up_to_date, cite(eu_reg_2024_1774_art_7_4)), [inputs_relied_on([])]), needs_legal_review, 2),
    functor(open_textured(certificate_register_created_maintained_and_kept_up_to_date, cite(eu_reg_2024_1774_art_7_4)), open_textured, 2),
    functor(inputs_relied_on([]), inputs_relied_on, 1),
    functor(provenance(clause, []), provenance, 2),
    functor(input_problems([]), input_problems, 1),
    functor(unknown_key(financial_entity_type), unknown_key, 1),
    functor(wrong_type(profile), wrong_type, 1),
    functor(duplicate_key(financial_entity_is_microenterprise), duplicate_key, 1).

item_met_and_cited(item(_Duty, met, cite(_Key))).

test(what_if_on_a_non_list_profile_has_no_answer, fail) :-
    dora_rts_asset_management_and_cryptography_what_if(not_a_profile, financial_entity_is_microenterprise, true, _Status).

cp_test_names([profile_keys_are_the_contract_keys, the_re_exported_input_check_answers, eligibility_status_of_a_complete_entity, compliance_check_of_the_current_state, compliance_check_of_a_gate_entity, justification_every_checklist_item_is_cited, justification_names_the_unmet_duty_and_its_provision, justification_marks_the_legacy_duty_inapplicable_for_a_microenterprise, what_if_performing_the_missing_duty_completes, what_if_the_entity_were_a_microenterprise, what_if_the_entity_were_an_article_16_1_entity, what_if_answers_once, what_if_an_unknown_key_is_an_input_problem, what_if_on_a_list_profile_has_an_answer, result_atoms_are_exported, result_constructor_terms_build_with_their_arity]).
cp_test_fail_names([what_if_on_a_non_list_profile_has_no_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
