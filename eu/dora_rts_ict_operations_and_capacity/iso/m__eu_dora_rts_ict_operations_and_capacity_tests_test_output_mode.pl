% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_ict_operations_and_capacity_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_kernel, [dora_rts_ict_operations_and_capacity_input_problems/2]).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_dora_rts_ict_operations_and_capacity, [rts_ict_operations_and_capacity_duties_required/3, rts_ict_operations_and_capacity_duties_complete/3, rts_ict_operations_and_capacity_duties_outstanding/3, decide_dora_rts_ict_operations_and_capacity/2, dora_rts_ict_operations_and_capacity_status/2]).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_fixtures, [dora_rts_ict_operations_and_capacity_profile_for/2]).

test(the_baseline_profile_yields_exactly_one_status) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_no_production_testing, Profile),
    findall(Status, dora_rts_ict_operations_and_capacity_status(Profile, Status), Statuses),
    Statuses == [complete].
test(the_verdict_carries_a_citation) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_no_production_testing, Profile),
    decide_dora_rts_ict_operations_and_capacity(Profile, dora_rts_ict_operations_and_capacity_verdict(complete, [_FirstCitation|_OtherCitations])).
test(a_status_verdict_carries_no_citation) :-
    dora_rts_ict_operations_and_capacity_profile_for(gate_absent, Profile),
    findall(Verdict, decide_dora_rts_ict_operations_and_capacity(Profile, Verdict), Verdicts),
    Verdicts == [dora_rts_ict_operations_and_capacity_verdict(indeterminate([financial_entity_is_article_16_1_entity]), [])].
test(the_fixed_citations_are_read_out) :-
    dora_rts_ict_operations_and_capacity_profile_for(backup_not_performed, Profile),
    findall(Result - Citations, rts_ict_operations_and_capacity_duties_complete(Profile, Result, Citations), Answers),
    Answers = [incomplete - ReadCitations],
    sort(ReadCitations, SortedCitations),
    SortedCitations == [cite(eu_reg_2024_1774_art_8_1), cite(eu_reg_2024_1774_art_8_2), cite(eu_reg_2024_1774_art_9_1), cite(eu_reg_2024_1774_art_9_2)].
test(the_required_duties_are_read_out_in_duty_order) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_with_production_testing, Profile),
    findall(Result, rts_ict_operations_and_capacity_duties_required(Profile, Result, _), Results),
    Results == [required([ict_operations_policies_and_procedures, ict_operations_policies_specify_management_of_ict_assets, secure_installation_maintenance_configuration_and_deinstallation, management_of_information_assets, identification_and_control_of_legacy_ict_systems, backup_and_restore_requirements, scheduling_requirements, audit_trail_and_system_log_protocols, audit_and_testing_with_minimal_disruption, separation_of_production_environments, development_and_testing_in_separated_environments, development_and_testing_in_production_environments, error_handling_procedures_and_protocols, support_and_escalation_contacts, restart_rollback_and_recovery_procedures, separation_considers_all_environment_components, production_testing_instances_identified_and_approved, security_during_production_testing, capacity_and_performance_management_procedures, identification_of_capacity_requirements, application_of_resource_optimisation, monitoring_of_availability, monitoring_of_efficiency, prevention_of_capacity_shortages, measures_for_long_procurement_or_resource_intensive_systems])].
test(required_without_production_reads_out_twenty_four) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_no_production_testing, Profile),
    rts_ict_operations_and_capacity_duties_required(Profile, required(Duties), _),
    length(Duties, 24),
    nth1(18, Duties, capacity_and_performance_management_procedures).
test(outstanding_is_read_out) :-
    dora_rts_ict_operations_and_capacity_profile_for(backup_not_performed, Profile),
    findall(Result - Citations, rts_ict_operations_and_capacity_duties_outstanding(Profile, Result, Citations), Answers),
    Answers == [outstanding([backup_and_restore_requirements]) - [cite(eu_reg_2024_1774_art_8_2_b_i)]].
test(outstanding_under_production_is_read_out) :-
    dora_rts_ict_operations_and_capacity_profile_for(production_security_not_performed_with_production, Profile),
    findall(Result - Citations, rts_ict_operations_and_capacity_duties_outstanding(Profile, Result, Citations), Answers),
    Answers == [outstanding([security_during_production_testing]) - [cite(eu_reg_2024_1774_art_8_2)]].
test(the_missing_key_is_read_out) :-
    dora_rts_ict_operations_and_capacity_profile_for(always_duty_absent_trigger_absent, Profile),
    findall(Result - Citations, rts_ict_operations_and_capacity_duties_complete(Profile, Result, Citations), Answers),
    Answers == [indeterminate([capacity_procedures_apply_resource_optimisation]) - []].
test(the_outstanding_query_names_the_trigger_first) :-
    dora_rts_ict_operations_and_capacity_profile_for(always_duty_absent_trigger_absent, Profile),
    findall(Result - Citations, rts_ict_operations_and_capacity_duties_outstanding(Profile, Result, Citations), Answers),
    Answers == [indeterminate([development_or_testing_performed_in_production_environment]) - []].
test(the_referral_is_read_out) :-
    dora_rts_ict_operations_and_capacity_profile_for(legacy_systems_unsure, Profile),
    findall(Result - Citations, rts_ict_operations_and_capacity_duties_complete(Profile, Result, Citations), Answers),
    Answers = [needs_legal_review(open_textured(ProfileKey, Citation), [inputs_relied_on(Pairs)]) - []],
    ProfileKey == ict_operations_policies_cover_identification_and_control_of_legacy_ict_systems,
    Citation == cite(eu_reg_2024_1774_art_8_2_a_iii),
    length(Pairs, 27),
    nth1(7, Pairs, LegacyPair),
    LegacyPair == ict_operations_policies_cover_identification_and_control_of_legacy_ict_systems - unsure.
test(the_input_problems_are_read_out) :-
    dora_rts_ict_operations_and_capacity_profile_for(duplicate_and_unknown_keys, Profile),
    findall(Problems, dora_rts_ict_operations_and_capacity_input_problems(Profile, Problems), ProblemLists),
    ProblemLists == [[duplicate_key(capacity_procedures_apply_resource_optimisation), unknown_key(undeclared_key)]].
test(the_simplified_framework_answer_is_read_out) :-
    dora_rts_ict_operations_and_capacity_profile_for(article_16_1_entity, Profile),
    findall(Result - Citations, rts_ict_operations_and_capacity_duties_required(Profile, Result, Citations), Answers),
    Answers == [simplified_framework_entity - [cite(eu_reg_2022_2554_art_16_1)]].

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, a_status_verdict_carries_no_citation, the_fixed_citations_are_read_out, the_required_duties_are_read_out_in_duty_order, required_without_production_reads_out_twenty_four, outstanding_is_read_out, outstanding_under_production_is_read_out, the_missing_key_is_read_out, the_outstanding_query_names_the_trigger_first, the_referral_is_read_out, the_input_problems_are_read_out, the_simplified_framework_answer_is_read_out]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
