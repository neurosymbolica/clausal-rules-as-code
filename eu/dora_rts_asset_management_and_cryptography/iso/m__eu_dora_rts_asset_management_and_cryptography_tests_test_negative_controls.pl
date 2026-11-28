% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_asset_management_and_cryptography_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_dora_rts_asset_management_and_cryptography, [dora_rts_asset_management_and_cryptography_status/2, dora_rts_asset_management_and_cryptography_status_values/1, rts_asset_management_and_cryptography_duties_required/3, rts_asset_management_and_cryptography_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_fixtures, [dora_rts_asset_management_and_cryptography_profile_for/2]).

status_of(Subject, Status) :-
    dora_rts_asset_management_and_cryptography_profile_for(Subject, Profile),
    dora_rts_asset_management_and_cryptography_status(Profile, Status).

test(the_status_table_has_a_near_miss_atom) :-
    dora_rts_asset_management_and_cryptography_status_values(StatusValues),
    StatusValues = [_, _|_].
test(the_near_miss_atoms_are_status_atoms) :-
    dora_rts_asset_management_and_cryptography_status_values(StatusValues),
    memberd_t(complete, StatusValues, true),
    memberd_t(incomplete, StatusValues, true),
    memberd_t(simplified_framework_entity, StatusValues, true).
test(gate_true_is_simplified_framework_entity) :-
    status_of(article_16_1_entity, simplified_framework_entity).
test(gate_false_reads_the_duties) :-
    status_of(not_article_16_1_entity_all_false, incomplete).
test(gate_unstated_is_asked) :-
    status_of(gate_unstated, indeterminate([financial_entity_is_article_16_1_entity])).
test(gate_stated_is_answered) :-
    status_of(non_microenterprise_all_performed, complete).
test(a_failing_duty_is_incomplete) :-
    status_of(non_microenterprise_legacy_records_missing, incomplete).
test(the_same_profile_with_the_duty_performed_is_complete) :-
    status_of(non_microenterprise_all_performed, complete).
test(microenterprise_legacy_records_missing_is_complete) :-
    status_of(microenterprise_legacy_records_missing, complete).
test(microenterprise_other_duty_missing_is_incomplete) :-
    status_of(microenterprise_certificate_register_missing, incomplete).
test(one_false_duty_decides_with_others_unstated) :-
    status_of(one_duty_false_others_unstated, incomplete).
test(one_true_duty_with_others_unstated_asks_the_next) :-
    status_of(one_duty_performed_others_unstated, indeterminate([asset_policy_prescribes_monitoring_and_management_of_asset_lifecycle])).
test(trigger_unstated_with_legacy_unsure_asks_the_trigger) :-
    status_of(trigger_unstated_legacy_unsure, indeterminate([financial_entity_is_microenterprise])).
test(trigger_unstated_with_legacy_performed_is_complete) :-
    status_of(trigger_unstated_legacy_performed, complete).
test(an_unsure_duty_is_referred) :-
    status_of(unsure_certificate_renewal, needs_legal_review(open_textured(certificates_renewed_promptly_before_expiration, cite(eu_reg_2024_1774_art_7_5)), _Context)).
test(unsure_microenterprise_is_an_input_problem) :-
    status_of(microenterprise_stated_unsure, input_problems([wrong_type(financial_entity_is_microenterprise)])).
test(stated_microenterprise_is_no_input_problem) :-
    status_of(microenterprise_all_performed, complete).
test(an_unknown_key_is_an_input_problem) :-
    status_of(unknown_key_given, input_problems([unknown_key(financial_entity_type)])).
test(a_repeated_gate_is_an_input_problem) :-
    status_of(gate_stated_twice, input_problems([duplicate_key(financial_entity_is_article_16_1_entity)])).
test(a_non_microenterprise_requires_the_legacy_records) :-
    dora_rts_asset_management_and_cryptography_profile_for(non_microenterprise_all_performed, Profile),
    rts_asset_management_and_cryptography_duties_required(Profile, required(Duties), _),
    memberd_t(legacy_ict_system_risk_assessment_records, Duties, true).
test(a_microenterprise_does_not_require_the_legacy_records) :-
    dora_rts_asset_management_and_cryptography_profile_for(microenterprise_all_performed, Profile),
    rts_asset_management_and_cryptography_duties_required(Profile, required(Duties), _),
    memberd_t(legacy_ict_system_risk_assessment_records, Duties, false),
    memberd_t(ict_asset_records, Duties, true).
test(non_microenterprise_legacy_missing_is_outstanding) :-
    dora_rts_asset_management_and_cryptography_profile_for(non_microenterprise_legacy_records_missing, Profile),
    rts_asset_management_and_cryptography_duties_outstanding(Profile, outstanding([legacy_ict_system_risk_assessment_records]), _).
test(microenterprise_legacy_missing_is_none_outstanding) :-
    dora_rts_asset_management_and_cryptography_profile_for(microenterprise_legacy_records_missing, Profile),
    rts_asset_management_and_cryptography_duties_outstanding(Profile, none_outstanding, _).

test(gate_false_is_not_simplified_framework_entity, fail) :-
    status_of(not_article_16_1_entity_all_false, simplified_framework_entity).
test(gate_stated_is_not_asked, fail) :-
    status_of(non_microenterprise_all_performed, indeterminate([financial_entity_is_article_16_1_entity])).
test(a_failing_duty_is_not_complete, fail) :-
    status_of(non_microenterprise_legacy_records_missing, complete).
test(microenterprise_legacy_records_missing_is_not_incomplete, fail) :-
    status_of(microenterprise_legacy_records_missing, incomplete).
test(one_true_duty_with_others_unstated_is_not_incomplete, fail) :-
    status_of(one_duty_performed_others_unstated, incomplete).
test(trigger_unstated_with_legacy_performed_does_not_ask, fail) :-
    status_of(trigger_unstated_legacy_performed, indeterminate([financial_entity_is_microenterprise])).
test(an_unsure_duty_is_not_complete, fail) :-
    status_of(unsure_certificate_renewal, complete).
test(a_performed_duty_is_not_referred, fail) :-
    status_of(non_microenterprise_all_performed, needs_legal_review(_Reason, _Context)).
test(stated_microenterprise_has_no_input_problem, fail) :-
    status_of(microenterprise_all_performed, input_problems(_Problems)).
test(microenterprise_legacy_missing_is_not_outstanding, fail) :-
    dora_rts_asset_management_and_cryptography_profile_for(microenterprise_legacy_records_missing, Profile),
    rts_asset_management_and_cryptography_duties_outstanding(Profile, outstanding(_Duties), _).

cp_test_names([the_status_table_has_a_near_miss_atom, the_near_miss_atoms_are_status_atoms, gate_true_is_simplified_framework_entity, gate_false_reads_the_duties, gate_unstated_is_asked, gate_stated_is_answered, a_failing_duty_is_incomplete, the_same_profile_with_the_duty_performed_is_complete, microenterprise_legacy_records_missing_is_complete, microenterprise_other_duty_missing_is_incomplete, one_false_duty_decides_with_others_unstated, one_true_duty_with_others_unstated_asks_the_next, trigger_unstated_with_legacy_unsure_asks_the_trigger, trigger_unstated_with_legacy_performed_is_complete, an_unsure_duty_is_referred, unsure_microenterprise_is_an_input_problem, stated_microenterprise_is_no_input_problem, an_unknown_key_is_an_input_problem, a_repeated_gate_is_an_input_problem, a_non_microenterprise_requires_the_legacy_records, a_microenterprise_does_not_require_the_legacy_records, non_microenterprise_legacy_missing_is_outstanding, microenterprise_legacy_missing_is_none_outstanding]).
cp_test_fail_names([gate_false_is_not_simplified_framework_entity, gate_stated_is_not_asked, a_failing_duty_is_not_complete, microenterprise_legacy_records_missing_is_not_incomplete, one_true_duty_with_others_unstated_is_not_incomplete, trigger_unstated_with_legacy_performed_does_not_ask, an_unsure_duty_is_not_complete, a_performed_duty_is_not_referred, stated_microenterprise_has_no_input_problem, microenterprise_legacy_missing_is_not_outstanding]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
