% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_ict_operations_and_capacity_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_kernel, [dora_rts_ict_operations_and_capacity_input_problems/2]).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_dora_rts_ict_operations_and_capacity, [rts_ict_operations_and_capacity_duties_required/3, rts_ict_operations_and_capacity_duties_complete/3, rts_ict_operations_and_capacity_duties_outstanding/3, dora_rts_ict_operations_and_capacity_status/2, dora_rts_ict_operations_and_capacity_status_values/1]).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_fixtures, [dora_rts_ict_operations_and_capacity_profile_for/2]).

fixed_citations([cite(eu_reg_2024_1774_art_8_1), cite(eu_reg_2024_1774_art_8_2), cite(eu_reg_2024_1774_art_9_1), cite(eu_reg_2024_1774_art_9_2)]).

duties_without_production([ict_operations_policies_and_procedures, ict_operations_policies_specify_management_of_ict_assets, secure_installation_maintenance_configuration_and_deinstallation, management_of_information_assets, identification_and_control_of_legacy_ict_systems, backup_and_restore_requirements, scheduling_requirements, audit_trail_and_system_log_protocols, audit_and_testing_with_minimal_disruption, separation_of_production_environments, development_and_testing_in_separated_environments, development_and_testing_in_production_environments, error_handling_procedures_and_protocols, support_and_escalation_contacts, restart_rollback_and_recovery_procedures, separation_considers_all_environment_components, production_testing_instances_identified_and_approved, capacity_and_performance_management_procedures, identification_of_capacity_requirements, application_of_resource_optimisation, monitoring_of_availability, monitoring_of_efficiency, prevention_of_capacity_shortages, measures_for_long_procurement_or_resource_intensive_systems]).

test(status_holds_with_the_verdict_bound) :-
    dora_rts_ict_operations_and_capacity_profile_for(backup_not_performed, Profile),
    dora_rts_ict_operations_and_capacity_status(Profile, incomplete).
test(gate_true_bound_in_required) :-
    dora_rts_ict_operations_and_capacity_profile_for(article_16_1_entity, Profile),
    rts_ict_operations_and_capacity_duties_required(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_true_bound_in_complete) :-
    dora_rts_ict_operations_and_capacity_profile_for(article_16_1_entity, Profile),
    rts_ict_operations_and_capacity_duties_complete(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_true_bound_in_outstanding) :-
    dora_rts_ict_operations_and_capacity_profile_for(article_16_1_entity, Profile),
    rts_ict_operations_and_capacity_duties_outstanding(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_absent_bound_in_every_query) :-
    dora_rts_ict_operations_and_capacity_profile_for(gate_absent, Profile),
    rts_ict_operations_and_capacity_duties_required(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []),
    rts_ict_operations_and_capacity_duties_complete(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []),
    rts_ict_operations_and_capacity_duties_outstanding(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(required_bound_without_production) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_no_production_testing, Profile),
    duties_without_production(Duties),
    fixed_citations(Citations),
    rts_ict_operations_and_capacity_duties_required(Profile, required(Duties), Citations).
test(required_trigger_bound) :-
    dora_rts_ict_operations_and_capacity_profile_for(production_security_performed_trigger_absent, Profile),
    rts_ict_operations_and_capacity_duties_required(Profile, indeterminate([development_or_testing_performed_in_production_environment]), []).
test(complete_bound_with_fixed_citations) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_no_production_testing, Profile),
    fixed_citations(Citations),
    rts_ict_operations_and_capacity_duties_complete(Profile, complete, Citations).
test(incomplete_bound_with_fixed_citations) :-
    dora_rts_ict_operations_and_capacity_profile_for(backup_not_performed, Profile),
    fixed_citations(Citations),
    rts_ict_operations_and_capacity_duties_complete(Profile, incomplete, Citations).
test(trigger_bound_in_complete) :-
    dora_rts_ict_operations_and_capacity_profile_for(production_security_not_performed_trigger_absent, Profile),
    rts_ict_operations_and_capacity_duties_complete(Profile, indeterminate([development_or_testing_performed_in_production_environment]), []).
test(always_duty_key_bound_in_complete) :-
    dora_rts_ict_operations_and_capacity_profile_for(always_duty_absent_trigger_absent, Profile),
    rts_ict_operations_and_capacity_duties_complete(Profile, indeterminate([capacity_procedures_apply_resource_optimisation]), []).
test(outstanding_bound) :-
    dora_rts_ict_operations_and_capacity_profile_for(backup_not_performed, Profile),
    rts_ict_operations_and_capacity_duties_outstanding(Profile, outstanding([backup_and_restore_requirements]), [cite(eu_reg_2024_1774_art_8_2_b_i)]).
test(none_outstanding_bound) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_with_production_testing, Profile),
    fixed_citations(Citations),
    rts_ict_operations_and_capacity_duties_outstanding(Profile, none_outstanding, Citations).
test(referral_bound_in_complete) :-
    dora_rts_ict_operations_and_capacity_profile_for(legacy_systems_unsure, Profile),
    rts_ict_operations_and_capacity_duties_complete(Profile, needs_legal_review(open_textured(ict_operations_policies_cover_identification_and_control_of_legacy_ict_systems, cite(eu_reg_2024_1774_art_8_2_a_iii)), [inputs_relied_on([financial_entity_is_article_16_1_entity - false, development_or_testing_performed_in_production_environment - false|_])]), []).
test(referral_bound_in_outstanding) :-
    dora_rts_ict_operations_and_capacity_profile_for(legacy_systems_unsure, Profile),
    rts_ict_operations_and_capacity_duties_outstanding(Profile, needs_legal_review(open_textured(ict_operations_policies_cover_identification_and_control_of_legacy_ict_systems, cite(eu_reg_2024_1774_art_8_2_a_iii)), [inputs_relied_on([financial_entity_is_article_16_1_entity - false, development_or_testing_performed_in_production_environment - false|_])]), []).
test(input_problems_bound_in_every_query) :-
    dora_rts_ict_operations_and_capacity_profile_for(duplicate_and_unknown_keys, Profile),
    rts_ict_operations_and_capacity_duties_required(Profile, input_problems([duplicate_key(capacity_procedures_apply_resource_optimisation), unknown_key(undeclared_key)]), []),
    rts_ict_operations_and_capacity_duties_complete(Profile, input_problems([duplicate_key(capacity_procedures_apply_resource_optimisation), unknown_key(undeclared_key)]), []),
    rts_ict_operations_and_capacity_duties_outstanding(Profile, input_problems([duplicate_key(capacity_procedures_apply_resource_optimisation), unknown_key(undeclared_key)]), []).
test(input_check_bound_for_a_well_formed_profile) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_with_production_testing, Profile),
    dora_rts_ict_operations_and_capacity_input_problems(Profile, []).
test(an_unbound_key_is_named_as_given) :-
    dora_rts_ict_operations_and_capacity_input_problems([attribute(GivenKey, true)], [unknown_key(NamedKey)]),
    NamedKey == GivenKey.
test(two_distinct_unbound_keys_are_two_keys) :-
    dora_rts_ict_operations_and_capacity_input_problems([attribute(FirstGivenKey, true), attribute(SecondGivenKey, true)], [unknown_key(FirstNamedKey), unknown_key(SecondNamedKey)]),
    FirstNamedKey == FirstGivenKey,
    SecondNamedKey == SecondGivenKey.
test(the_same_unbound_key_twice_is_one_key) :-
    dora_rts_ict_operations_and_capacity_input_problems([attribute(GivenKey, true), attribute(GivenKey, false)], [unknown_key(NamedKey)]),
    NamedKey == GivenKey.
test(an_unknown_key_value_is_not_checked) :-
    dora_rts_ict_operations_and_capacity_input_problems([attribute(undeclared_key, _)], [unknown_key(undeclared_key)]).
test(a_float_value_is_wrong_type) :-
    dora_rts_ict_operations_and_capacity_input_problems([attribute(capacity_procedures_apply_resource_optimisation, 1.0)], [wrong_type(capacity_procedures_apply_resource_optimisation)]).
test(an_unbound_value_is_wrong_type) :-
    dora_rts_ict_operations_and_capacity_input_problems([attribute(development_or_testing_performed_in_production_environment, _)], [wrong_type(development_or_testing_performed_in_production_environment)]).
test(unsure_on_the_trigger_is_wrong_type) :-
    dora_rts_ict_operations_and_capacity_input_problems([attribute(development_or_testing_performed_in_production_environment, unsure)], [wrong_type(development_or_testing_performed_in_production_environment)]).
test(a_partial_list_is_not_a_profile) :-
    dora_rts_ict_operations_and_capacity_input_problems([attribute(financial_entity_is_article_16_1_entity, false)|_], [wrong_type(profile)]).
test(a_foreign_element_is_not_a_profile) :-
    dora_rts_ict_operations_and_capacity_input_problems([attribute(financial_entity_is_article_16_1_entity, false), stray_element], [wrong_type(profile)]).
test(a_number_key_is_unknown) :-
    dora_rts_ict_operations_and_capacity_input_problems([attribute(7, true)], [unknown_key(7)]).

test(every_other_bound_status_is_rejected, fail) :-
    dora_rts_ict_operations_and_capacity_profile_for(backup_not_performed, Profile),
    dora_rts_ict_operations_and_capacity_status_values(StatusValues),
    member(OtherStatus, StatusValues),
    dif(OtherStatus, incomplete),
    dora_rts_ict_operations_and_capacity_status(Profile, OtherStatus).

cp_test_names([status_holds_with_the_verdict_bound, gate_true_bound_in_required, gate_true_bound_in_complete, gate_true_bound_in_outstanding, gate_absent_bound_in_every_query, required_bound_without_production, required_trigger_bound, complete_bound_with_fixed_citations, incomplete_bound_with_fixed_citations, trigger_bound_in_complete, always_duty_key_bound_in_complete, outstanding_bound, none_outstanding_bound, referral_bound_in_complete, referral_bound_in_outstanding, input_problems_bound_in_every_query, input_check_bound_for_a_well_formed_profile, an_unbound_key_is_named_as_given, two_distinct_unbound_keys_are_two_keys, the_same_unbound_key_twice_is_one_key, an_unknown_key_value_is_not_checked, a_float_value_is_wrong_type, an_unbound_value_is_wrong_type, unsure_on_the_trigger_is_wrong_type, a_partial_list_is_not_a_profile, a_foreign_element_is_not_a_profile, a_number_key_is_unknown]).
cp_test_fail_names([every_other_bound_status_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
