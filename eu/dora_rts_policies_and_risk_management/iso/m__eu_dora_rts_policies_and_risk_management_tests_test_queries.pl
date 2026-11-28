% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_policies_and_risk_management_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_policies_and_risk_management_queries, [dora_rts_policies_and_risk_management_profile_keys/1, dora_rts_policies_and_risk_management_what_if/4, dora_rts_policies_and_risk_management_compliance_check/3]).
:- use_module(m__eu_dora_rts_policies_and_risk_management_kernel, [dora_rts_policies_and_risk_management_input_problems/2]).
:- use_module(m__eu_dora_rts_policies_and_risk_management_dora_rts_policies_and_risk_management, [decide_dora_rts_policies_and_risk_management/2, dora_rts_policies_and_risk_management_checklist/2]).
:- use_module(m__eu_dora_rts_policies_and_risk_management_fixtures, [dora_rts_policies_and_risk_management_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    dora_rts_policies_and_risk_management_profile_keys(ProfileKeys),
    ProfileKeys == [financial_entity_is_article_16_1_entity, size_risk_profile_and_complexity_taken_into_account, ict_security_policies_embedded_in_ict_risk_management_framework, security_policies_ensure_security_of_networks, security_policies_contain_safeguards_against_intrusions_and_data_misuse, security_policies_preserve_availability_authenticity_integrity_and_confidentiality_of_data, security_policies_guarantee_accurate_and_prompt_data_transmission, security_policies_aligned_to_information_security_objectives, security_policies_indicate_date_of_management_body_approval, security_policies_contain_indicators_and_measures_for_implementation_and_exceptions, security_policies_specify_staff_responsibilities_for_ict_security, security_policies_specify_consequences_of_staff_non_compliance, security_policies_list_documentation_to_be_maintained, security_policies_specify_segregation_of_duties_arrangements, security_policies_consider_leading_practices_and_standards, security_policies_identify_roles_for_development_implementation_and_maintenance, security_policies_reviewed_in_accordance_with_article_6_5, security_policies_take_material_changes_into_account, ict_risk_management_policies_and_procedures_developed_documented_and_implemented, risk_management_policies_indicate_approval_of_risk_tolerance_level, risk_management_policies_contain_risk_assessment_procedure_and_methodology, risk_management_policies_contain_risk_treatment_procedure, risk_management_policies_contain_residual_risk_provisions, risk_management_policies_contain_risk_monitoring_provisions, risk_management_policies_contain_process_for_strategy_changes, risk_treatment_procedure_ensures_monitoring_of_treatment_effectiveness, risk_treatment_procedure_ensures_assessment_of_risk_tolerance_attainment, risk_treatment_procedure_ensures_assessment_of_corrective_actions].
test(the_reexported_input_check_reports_problems) :-
    dora_rts_policies_and_risk_management_input_problems([attribute(entity_type, bank)], [unknown_key(entity_type)]).
test(eligibility_verdict_for_the_baseline) :-
    dora_rts_policies_and_risk_management_profile_for(all_performed, Profile),
    decide_dora_rts_policies_and_risk_management(Profile, dora_rts_policies_and_risk_management_verdict(complete, [_|_])).
test(justification_items_each_carry_a_citation) :-
    dora_rts_policies_and_risk_management_profile_for(all_performed, Profile),
    dora_rts_policies_and_risk_management_checklist(Profile, Items),
    findall(ItemId, member(item(ItemId, _Status, cite(_CitationKey)), Items), CitedIds),
    length(CitedIds, 28).
test(what_if_a_failing_duty_makes_the_duties_incomplete) :-
    dora_rts_policies_and_risk_management_profile_for(all_performed, Profile),
    dora_rts_policies_and_risk_management_what_if(Profile, security_policies_ensure_security_of_networks, false, incomplete).
test(what_if_restoring_the_failing_duty_completes) :-
    dora_rts_policies_and_risk_management_profile_for(one_failing_network_security, Profile),
    dora_rts_policies_and_risk_management_what_if(Profile, security_policies_ensure_security_of_networks, true, complete).
test(what_if_the_gate_true_is_simplified_framework_entity) :-
    dora_rts_policies_and_risk_management_profile_for(one_failing_network_security, Profile),
    dora_rts_policies_and_risk_management_what_if(Profile, financial_entity_is_article_16_1_entity, true, simplified_framework_entity).
test(what_if_supplying_the_absent_gate_decides) :-
    dora_rts_policies_and_risk_management_profile_for(gate_absent, Profile),
    dora_rts_policies_and_risk_management_what_if(Profile, financial_entity_is_article_16_1_entity, false, complete).
test(what_if_an_invalid_value_is_an_input_problem) :-
    dora_rts_policies_and_risk_management_profile_for(all_performed, Profile),
    dora_rts_policies_and_risk_management_what_if(Profile, financial_entity_is_article_16_1_entity, unsure, input_problems([wrong_type(financial_entity_is_article_16_1_entity)])).
test(what_if_replaces_every_occurrence_of_the_key) :-
    dora_rts_policies_and_risk_management_profile_for(duplicate_and_unknown_keys, Profile),
    dora_rts_policies_and_risk_management_what_if(Profile, security_policies_ensure_security_of_networks, true, input_problems([unknown_key(entity_type)])).
test(what_if_answers_once) :-
    dora_rts_policies_and_risk_management_profile_for(all_performed, Profile),
    findall(Status, dora_rts_policies_and_risk_management_what_if(Profile, security_policies_ensure_security_of_networks, unsure, Status), Statuses),
    length(Statuses, 1).
test(declaring_complete_is_permitted_when_every_duty_is_performed) :-
    dora_rts_policies_and_risk_management_profile_for(all_performed, Profile),
    dora_rts_policies_and_risk_management_compliance_check(Profile, declare_duties_complete, permitted).
test(declaring_complete_names_the_failing_duty) :-
    dora_rts_policies_and_risk_management_profile_for(one_failing_network_security, Profile),
    dora_rts_policies_and_risk_management_compliance_check(Profile, declare_duties_complete, not_permitted([network_security])).
test(declaring_one_failing_duty_performed_is_not_permitted) :-
    dora_rts_policies_and_risk_management_profile_for(one_failing_network_security, Profile),
    dora_rts_policies_and_risk_management_compliance_check(Profile, declare_duty_performed(network_security), not_permitted([network_security])).
test(declaring_another_duty_performed_is_permitted) :-
    dora_rts_policies_and_risk_management_profile_for(one_failing_network_security, Profile),
    dora_rts_policies_and_risk_management_compliance_check(Profile, declare_duty_performed(documentation_list), permitted).
test(declaring_an_absent_duty_performed_asks_its_key) :-
    dora_rts_policies_and_risk_management_profile_for(one_duty_absent, Profile),
    dora_rts_policies_and_risk_management_compliance_check(Profile, declare_duty_performed(assessment_of_corrective_actions), indeterminate([risk_treatment_procedure_ensures_assessment_of_corrective_actions])).
test(declaring_an_unsure_duty_performed_is_referred) :-
    dora_rts_policies_and_risk_management_profile_for(unsure_review, Profile),
    dora_rts_policies_and_risk_management_compliance_check(Profile, declare_duty_performed(review_of_security_policies), needs_legal_review(open_textured(security_policies_reviewed_in_accordance_with_article_6_5, cite(eu_reg_2024_1774_art_2_2_j)), [inputs_relied_on(Pairs)])),
    length(Pairs, 28).
test(declaring_complete_with_an_unsure_duty_is_referred) :-
    dora_rts_policies_and_risk_management_profile_for(unsure_review, Profile),
    dora_rts_policies_and_risk_management_compliance_check(Profile, declare_duties_complete, needs_legal_review(open_textured(security_policies_reviewed_in_accordance_with_article_6_5, cite(eu_reg_2024_1774_art_2_2_j)), _Context)).
test(the_gate_true_passes_through_the_compliance_check) :-
    dora_rts_policies_and_risk_management_profile_for(article_16_1_entity, Profile),
    dora_rts_policies_and_risk_management_compliance_check(Profile, declare_duty_performed(network_security), simplified_framework_entity),
    dora_rts_policies_and_risk_management_compliance_check(Profile, declare_duties_complete, simplified_framework_entity).
test(the_gate_absent_passes_through_the_compliance_check) :-
    dora_rts_policies_and_risk_management_profile_for(gate_absent, Profile),
    dora_rts_policies_and_risk_management_compliance_check(Profile, declare_duty_performed(network_security), indeterminate([financial_entity_is_article_16_1_entity])).
test(an_unknown_action_is_an_input_problem) :-
    dora_rts_policies_and_risk_management_profile_for(all_performed, Profile),
    dora_rts_policies_and_risk_management_compliance_check(Profile, approve_budget, input_problems([unknown_key(approve_budget)])).
test(profile_problems_come_before_the_action) :-
    dora_rts_policies_and_risk_management_profile_for(unsure_gate, Profile),
    dora_rts_policies_and_risk_management_compliance_check(Profile, approve_budget, input_problems([wrong_type(financial_entity_is_article_16_1_entity)])).
test(the_compliance_check_answers_once) :-
    dora_rts_policies_and_risk_management_profile_for(one_failing_network_security, Profile),
    findall(Verdict, dora_rts_policies_and_risk_management_compliance_check(Profile, declare_duty_performed(network_security), Verdict), Verdicts),
    length(Verdicts, 1).

test(what_if_a_true_value_does_not_make_the_baseline_incomplete, fail) :-
    dora_rts_policies_and_risk_management_profile_for(all_performed, Profile),
    dora_rts_policies_and_risk_management_what_if(Profile, security_policies_ensure_security_of_networks, true, incomplete).
test(declaring_complete_with_a_failing_duty_is_not_permitted, fail) :-
    dora_rts_policies_and_risk_management_profile_for(one_failing_network_security, Profile),
    dora_rts_policies_and_risk_management_compliance_check(Profile, declare_duties_complete, permitted).

cp_test_names([profile_keys_are_the_contract_keys, the_reexported_input_check_reports_problems, eligibility_verdict_for_the_baseline, justification_items_each_carry_a_citation, what_if_a_failing_duty_makes_the_duties_incomplete, what_if_restoring_the_failing_duty_completes, what_if_the_gate_true_is_simplified_framework_entity, what_if_supplying_the_absent_gate_decides, what_if_an_invalid_value_is_an_input_problem, what_if_replaces_every_occurrence_of_the_key, what_if_answers_once, declaring_complete_is_permitted_when_every_duty_is_performed, declaring_complete_names_the_failing_duty, declaring_one_failing_duty_performed_is_not_permitted, declaring_another_duty_performed_is_permitted, declaring_an_absent_duty_performed_asks_its_key, declaring_an_unsure_duty_performed_is_referred, declaring_complete_with_an_unsure_duty_is_referred, the_gate_true_passes_through_the_compliance_check, the_gate_absent_passes_through_the_compliance_check, an_unknown_action_is_an_input_problem, profile_problems_come_before_the_action, the_compliance_check_answers_once]).
cp_test_fail_names([what_if_a_true_value_does_not_make_the_baseline_incomplete, declaring_complete_with_a_failing_duty_is_not_permitted]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
