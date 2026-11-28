% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_ict_operations_and_capacity_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_dora_rts_ict_operations_and_capacity, [rts_ict_operations_and_capacity_duties_required/3, rts_ict_operations_and_capacity_duties_complete/3, rts_ict_operations_and_capacity_duties_outstanding/3, dora_rts_ict_operations_and_capacity_status/2, dora_rts_ict_operations_and_capacity_status_values/1]).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_fixtures, [dora_rts_ict_operations_and_capacity_profile_for/2]).

test(the_status_table_has_a_near_miss_atom) :-
    dora_rts_ict_operations_and_capacity_status_values(StatusValues),
    StatusValues = [_, _|_],
    member(incomplete, StatusValues),
    member(complete, StatusValues),
    member(simplified_framework_entity, StatusValues).
test(gate_true_is_simplified_framework_entity) :-
    dora_rts_ict_operations_and_capacity_profile_for(article_16_1_entity, Profile),
    dora_rts_ict_operations_and_capacity_status(Profile, simplified_framework_entity).
test(gate_false_control_is_complete) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_no_production_testing, Profile),
    dora_rts_ict_operations_and_capacity_status(Profile, complete).
test(gate_absent_is_indeterminate) :-
    dora_rts_ict_operations_and_capacity_profile_for(gate_absent, Profile),
    dora_rts_ict_operations_and_capacity_status(Profile, indeterminate([financial_entity_is_article_16_1_entity])).
test(backup_not_performed_is_incomplete) :-
    dora_rts_ict_operations_and_capacity_profile_for(backup_not_performed, Profile),
    dora_rts_ict_operations_and_capacity_status(Profile, incomplete).
test(production_security_failing_with_production_is_incomplete) :-
    dora_rts_ict_operations_and_capacity_profile_for(production_security_not_performed_with_production, Profile),
    dora_rts_ict_operations_and_capacity_status(Profile, incomplete).
test(production_security_failing_without_production_is_complete) :-
    dora_rts_ict_operations_and_capacity_profile_for(production_security_not_performed_without_production, Profile),
    dora_rts_ict_operations_and_capacity_status(Profile, complete).
test(trigger_absent_with_failing_dependent_duty_names_the_trigger) :-
    dora_rts_ict_operations_and_capacity_profile_for(production_security_not_performed_trigger_absent, Profile),
    dora_rts_ict_operations_and_capacity_status(Profile, indeterminate([development_or_testing_performed_in_production_environment])).
test(trigger_absent_with_performed_dependent_duty_is_complete) :-
    dora_rts_ict_operations_and_capacity_profile_for(production_security_performed_trigger_absent, Profile),
    dora_rts_ict_operations_and_capacity_status(Profile, complete).
test(always_duty_key_is_named_before_the_trigger) :-
    dora_rts_ict_operations_and_capacity_profile_for(always_duty_absent_trigger_absent, Profile),
    rts_ict_operations_and_capacity_duties_complete(Profile, indeterminate([capacity_procedures_apply_resource_optimisation]), []).
test(legacy_unsure_is_referred) :-
    dora_rts_ict_operations_and_capacity_profile_for(legacy_systems_unsure, Profile),
    rts_ict_operations_and_capacity_duties_complete(Profile, needs_legal_review(open_textured(ict_operations_policies_cover_identification_and_control_of_legacy_ict_systems, cite(eu_reg_2024_1774_art_8_2_a_iii)), _), []).
test(legacy_unsure_with_an_absent_key_asks_for_the_key) :-
    dora_rts_ict_operations_and_capacity_profile_for(legacy_systems_unsure_resource_optimisation_absent, Profile),
    rts_ict_operations_and_capacity_duties_complete(Profile, indeterminate([capacity_procedures_apply_resource_optimisation]), []).
test(gate_judged_unsure_is_an_input_problem) :-
    dora_rts_ict_operations_and_capacity_profile_for(gate_judged_unsure, Profile),
    rts_ict_operations_and_capacity_duties_required(Profile, input_problems([wrong_type(financial_entity_is_article_16_1_entity)]), []).
test(backup_not_performed_is_outstanding) :-
    dora_rts_ict_operations_and_capacity_profile_for(backup_not_performed, Profile),
    rts_ict_operations_and_capacity_duties_outstanding(Profile, outstanding([backup_and_restore_requirements]), _).
test(all_performed_has_none_outstanding) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_no_production_testing, Profile),
    rts_ict_operations_and_capacity_duties_outstanding(Profile, none_outstanding, _).
test(required_with_production_lists_production_security) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_with_production_testing, Profile),
    rts_ict_operations_and_capacity_duties_required(Profile, required(Duties), _),
    member(security_during_production_testing, Duties).
test(required_without_production_lists_an_always_duty) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_no_production_testing, Profile),
    rts_ict_operations_and_capacity_duties_required(Profile, required(Duties), _),
    member(backup_and_restore_requirements, Duties).

test(gate_false_control_is_not_simplified_framework_entity, fail) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_no_production_testing, Profile),
    dora_rts_ict_operations_and_capacity_status(Profile, simplified_framework_entity).
test(gate_absent_is_not_complete, fail) :-
    dora_rts_ict_operations_and_capacity_profile_for(gate_absent, Profile),
    dora_rts_ict_operations_and_capacity_status(Profile, complete).
test(backup_not_performed_is_not_complete, fail) :-
    dora_rts_ict_operations_and_capacity_profile_for(backup_not_performed, Profile),
    dora_rts_ict_operations_and_capacity_status(Profile, complete).
test(production_security_failing_without_production_is_not_incomplete, fail) :-
    dora_rts_ict_operations_and_capacity_profile_for(production_security_not_performed_without_production, Profile),
    dora_rts_ict_operations_and_capacity_status(Profile, incomplete).
test(trigger_absent_with_performed_dependent_duty_does_not_ask, fail) :-
    dora_rts_ict_operations_and_capacity_profile_for(production_security_performed_trigger_absent, Profile),
    dora_rts_ict_operations_and_capacity_status(Profile, indeterminate(_)).
test(the_trigger_is_not_named_while_an_always_duty_is_absent, fail) :-
    dora_rts_ict_operations_and_capacity_profile_for(always_duty_absent_trigger_absent, Profile),
    rts_ict_operations_and_capacity_duties_complete(Profile, indeterminate([development_or_testing_performed_in_production_environment]), []).
test(legacy_unsure_with_an_absent_key_is_not_referred, fail) :-
    dora_rts_ict_operations_and_capacity_profile_for(legacy_systems_unsure_resource_optimisation_absent, Profile),
    rts_ict_operations_and_capacity_duties_complete(Profile, needs_legal_review(_, _), _).
test(gate_judged_unsure_gets_no_final_answer, fail) :-
    dora_rts_ict_operations_and_capacity_profile_for(gate_judged_unsure, Profile),
    rts_ict_operations_and_capacity_duties_required(Profile, required(_), _).
test(all_performed_has_no_outstanding_list, fail) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_no_production_testing, Profile),
    rts_ict_operations_and_capacity_duties_outstanding(Profile, outstanding(_), _).
test(required_without_production_omits_production_security, fail) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_no_production_testing, Profile),
    rts_ict_operations_and_capacity_duties_required(Profile, required(Duties), _),
    member(security_during_production_testing, Duties).

cp_test_names([the_status_table_has_a_near_miss_atom, gate_true_is_simplified_framework_entity, gate_false_control_is_complete, gate_absent_is_indeterminate, backup_not_performed_is_incomplete, production_security_failing_with_production_is_incomplete, production_security_failing_without_production_is_complete, trigger_absent_with_failing_dependent_duty_names_the_trigger, trigger_absent_with_performed_dependent_duty_is_complete, always_duty_key_is_named_before_the_trigger, legacy_unsure_is_referred, legacy_unsure_with_an_absent_key_asks_for_the_key, gate_judged_unsure_is_an_input_problem, backup_not_performed_is_outstanding, all_performed_has_none_outstanding, required_with_production_lists_production_security, required_without_production_lists_an_always_duty]).
cp_test_fail_names([gate_false_control_is_not_simplified_framework_entity, gate_absent_is_not_complete, backup_not_performed_is_not_complete, production_security_failing_without_production_is_not_incomplete, trigger_absent_with_performed_dependent_duty_does_not_ask, the_trigger_is_not_named_while_an_always_duty_is_absent, legacy_unsure_with_an_absent_key_is_not_referred, gate_judged_unsure_gets_no_final_answer, all_performed_has_no_outstanding_list, required_without_production_omits_production_security]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
