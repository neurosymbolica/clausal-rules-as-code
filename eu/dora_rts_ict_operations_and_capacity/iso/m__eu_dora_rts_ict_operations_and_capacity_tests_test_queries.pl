% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_ict_operations_and_capacity_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_queries, [dora_rts_ict_operations_and_capacity_profile_keys/1, dora_rts_ict_operations_and_capacity_what_if/4, dora_rts_ict_operations_and_capacity_compliance_check/3]).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_dora_rts_ict_operations_and_capacity, [decide_dora_rts_ict_operations_and_capacity/2, dora_rts_ict_operations_and_capacity_checklist/2]).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_fixtures, [dora_rts_ict_operations_and_capacity_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    dora_rts_ict_operations_and_capacity_profile_keys(ProfileKeys),
    ProfileKeys == [financial_entity_is_article_16_1_entity, development_or_testing_performed_in_production_environment, ict_operations_policies_and_procedures_developed_documented_and_implemented, ict_operations_policies_specify_operation_monitoring_control_and_restoration_of_ict_assets, ict_operations_policies_cover_secure_installation_to_deinstallation_of_ict_systems, ict_operations_policies_cover_management_of_information_assets_used_by_ict_assets, ict_operations_policies_cover_identification_and_control_of_legacy_ict_systems, ict_operations_policies_cover_backup_and_restore_requirements, ict_operations_policies_cover_scheduling_requirements_considering_interdependencies, ict_operations_policies_cover_audit_trail_and_system_log_protocols, ict_operations_policies_cover_internal_audit_and_testing_minimising_disruption, ict_operations_policies_cover_separation_of_production_from_non_production_environments, ict_operations_policies_cover_development_and_testing_in_separated_environments, ict_operations_policies_cover_development_and_testing_in_production_environments, ict_operations_policies_cover_error_handling_procedures_and_protocols, ict_operations_policies_cover_support_and_escalation_contacts, ict_operations_policies_cover_restart_rollback_and_recovery_procedures, environment_separation_considers_all_components_of_the_environment, production_testing_instances_identified_reasoned_time_limited_and_approved, security_of_ict_systems_and_production_data_ensured_during_production_testing, capacity_and_performance_management_procedures_developed_documented_and_implemented, capacity_procedures_identify_capacity_requirements_of_ict_systems, capacity_procedures_apply_resource_optimisation, capacity_monitoring_maintains_and_improves_availability_of_data_and_ict_systems, capacity_monitoring_maintains_and_improves_efficiency_of_ict_systems, capacity_monitoring_maintains_and_improves_prevention_of_ict_capacity_shortages, capacity_procedures_ensure_measures_for_long_procurement_or_resource_intensive_systems].
test(decide_gives_the_complete_verdict) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_with_production_testing, Profile),
    decide_dora_rts_ict_operations_and_capacity(Profile, dora_rts_ict_operations_and_capacity_verdict(complete, Citations)),
    member(cite(eu_reg_2024_1774_art_9_2), Citations).
test(decide_gives_the_incomplete_verdict) :-
    dora_rts_ict_operations_and_capacity_profile_for(backup_not_performed, Profile),
    decide_dora_rts_ict_operations_and_capacity(Profile, dora_rts_ict_operations_and_capacity_verdict(incomplete, _)).
test(checklist_marks_the_failing_duty_unmet_with_its_citation) :-
    dora_rts_ict_operations_and_capacity_profile_for(backup_not_performed, Profile),
    dora_rts_ict_operations_and_capacity_checklist(Profile, Items),
    member(item(backup_and_restore_requirements, unmet(ict_operations_policies_cover_backup_and_restore_requirements), [cite(eu_reg_2024_1774_art_8_2_b_i)]), Items).
test(checklist_marks_the_unsure_duty_unknown) :-
    dora_rts_ict_operations_and_capacity_profile_for(legacy_systems_unsure, Profile),
    dora_rts_ict_operations_and_capacity_checklist(Profile, Items),
    member(item(identification_and_control_of_legacy_ict_systems, unknown([ict_operations_policies_cover_identification_and_control_of_legacy_ict_systems]), [cite(eu_reg_2024_1774_art_8_2_a_iii)]), Items).
test(checklist_for_the_gate_true_has_one_cited_row) :-
    dora_rts_ict_operations_and_capacity_profile_for(article_16_1_entity, Profile),
    dora_rts_ict_operations_and_capacity_checklist(Profile, Items),
    Items == [item(article_16_1_entity, met, [cite(eu_reg_2022_2554_art_16_1)])].
test(omitting_production_security_is_permitted_without_production) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_no_production_testing, Profile),
    dora_rts_ict_operations_and_capacity_compliance_check(Profile, omit(security_during_production_testing), permitted(omit(security_during_production_testing), [cite(eu_reg_2024_1774_art_8_2)])).
test(omitting_production_security_is_forbidden_with_production) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_with_production_testing, Profile),
    dora_rts_ict_operations_and_capacity_compliance_check(Profile, omit(security_during_production_testing), forbidden(omit(security_during_production_testing), [cite(eu_reg_2024_1774_art_8_2)])).
test(compliance_check_refuses_a_badly_formed_profile) :-
    dora_rts_ict_operations_and_capacity_profile_for(gate_judged_unsure, Profile),
    dora_rts_ict_operations_and_capacity_compliance_check(Profile, omit(backup_and_restore_requirements), input_problems([wrong_type(financial_entity_is_article_16_1_entity)])).
test(compliance_check_asks_for_an_absent_trigger) :-
    dora_rts_ict_operations_and_capacity_profile_for(production_security_performed_trigger_absent, Profile),
    dora_rts_ict_operations_and_capacity_compliance_check(Profile, omit(backup_and_restore_requirements), indeterminate([development_or_testing_performed_in_production_environment])).
test(what_if_the_failing_duty_were_performed) :-
    dora_rts_ict_operations_and_capacity_profile_for(backup_not_performed, Profile),
    dora_rts_ict_operations_and_capacity_what_if(Profile, ict_operations_policies_cover_backup_and_restore_requirements, true, complete).
test(what_if_the_entity_tested_in_production_flips_the_verdict) :-
    dora_rts_ict_operations_and_capacity_profile_for(production_security_not_performed_without_production, Profile),
    dora_rts_ict_operations_and_capacity_what_if(Profile, development_or_testing_performed_in_production_environment, true, incomplete).
test(what_if_answers_once) :-
    dora_rts_ict_operations_and_capacity_profile_for(backup_not_performed, Profile),
    findall(NewStatus, dora_rts_ict_operations_and_capacity_what_if(Profile, financial_entity_is_article_16_1_entity, true, NewStatus), NewStatuses),
    NewStatuses == [simplified_framework_entity].

test(omitting_production_security_is_not_permitted_with_production, fail) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_with_production_testing, Profile),
    dora_rts_ict_operations_and_capacity_compliance_check(Profile, omit(security_during_production_testing), permitted(_, _)).
test(what_if_the_entity_tested_in_production_is_not_complete, fail) :-
    dora_rts_ict_operations_and_capacity_profile_for(production_security_not_performed_without_production, Profile),
    dora_rts_ict_operations_and_capacity_what_if(Profile, development_or_testing_performed_in_production_environment, true, complete).

cp_test_names([profile_keys_are_the_contract_keys, decide_gives_the_complete_verdict, decide_gives_the_incomplete_verdict, checklist_marks_the_failing_duty_unmet_with_its_citation, checklist_marks_the_unsure_duty_unknown, checklist_for_the_gate_true_has_one_cited_row, omitting_production_security_is_permitted_without_production, omitting_production_security_is_forbidden_with_production, compliance_check_refuses_a_badly_formed_profile, compliance_check_asks_for_an_absent_trigger, what_if_the_failing_duty_were_performed, what_if_the_entity_tested_in_production_flips_the_verdict, what_if_answers_once]).
cp_test_fail_names([omitting_production_security_is_not_permitted_with_production, what_if_the_entity_tested_in_production_is_not_complete]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
