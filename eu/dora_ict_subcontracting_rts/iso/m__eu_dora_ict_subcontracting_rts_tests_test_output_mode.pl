% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_subcontracting_rts_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_ict_subcontracting_rts_dora_ict_subcontracting_rts, [decide_dora_ict_subcontracting_rts/2, dora_ict_subcontracting_rts_status/2, ict_subcontracting_duties_required/3, ict_subcontracting_duties_complete/3, ict_subcontracting_duties_outstanding/3, ict_subcontracting_termination_grounds/3, ict_subcontracting_termination_cases_occurred/3]).
:- use_module(m__eu_dora_ict_subcontracting_rts_fixtures, [dora_ict_subcontracting_rts_subject/1, dora_ict_subcontracting_rts_profile_for/2]).

expected_status(full_arrangement_all_duties_performed, complete).
expected_status(full_arrangement_objection_not_made, incomplete).
expected_status(minimal_arrangement_all_duties_performed, complete).
expected_status(minimal_arrangement_size_not_taken_into_account, incomplete).
expected_status(arrangement_supports_no_critical_function, no_critical_or_important_function_supported).
expected_status(arrangement_scope_not_stated, indeterminate([supports_critical_or_important_function])).
expected_status(minimal_arrangement_size_judgement_unsure, needs_legal_review(open_textured(financial_entity_takes_into_account_size_risk_profile_and_complexity, cite(eu_reg_2025_532_art_1)), _)).
expected_status(scope_unsure_all_else_settled, needs_legal_review(open_textured(supports_critical_or_important_function, cite(eu_reg_2022_2554_art_30_5)), _)).
expected_status(scope_unsure_nothing_else_stated, indeterminate([financial_entity_takes_into_account_size_risk_profile_and_complexity])).
expected_status(group_duty_failed_trigger_not_stated, indeterminate([financial_entity_is_responsible_parent_undertaking])).
expected_status(group_duty_failed_trigger_true, incomplete).
expected_status(key_of_another_order, input_problems([unknown_key(dora_entity_type)])).
expected_status(trigger_given_unsure, input_problems([wrong_type(subcontracting_of_critical_or_important_function_services_permitted)])).
expected_status(trigger_given_twice, input_problems([duplicate_key(subcontracting_of_critical_or_important_function_services_permitted)])).
expected_status(record_points_a_and_b, complete).
expected_status(record_point_a_only, complete).
expected_status(record_nothing_implemented, complete).
expected_status(record_point_c_only, complete).
expected_status(record_materiality_unsure, complete).
expected_status(record_objection_not_stated, complete).

expected_case(record_points_a_and_b, cases_occurred([material_changes_implemented_despite_objection, material_changes_implemented_before_end_of_notice_period_without_approval])).
expected_case(record_point_a_only, cases_occurred([material_changes_implemented_despite_objection])).
expected_case(record_nothing_implemented, no_case_occurred).
expected_case(record_point_c_only, cases_occurred([subcontracting_of_service_not_explicitly_permitted])).
expected_case(record_materiality_unsure, needs_legal_review(open_textured(recorded_changes_are_material_changes_to_subcontracting_arrangements, cite(eu_reg_2025_532_art_6)), _)).
expected_case(record_objection_not_stated, indeterminate([financial_entity_objected_to_recorded_changes])).

subject_status(Subject - Status) :-
    dora_ict_subcontracting_rts_subject(Subject),
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    dora_ict_subcontracting_rts_status(Profile, Status).

status_as_expected(Subject - Status) :-
    expected_status(Subject, Pattern),
    subsumes_term(Pattern, Status).

case_as_expected(Subject - Pattern) :-
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    findall(Result, ict_subcontracting_termination_cases_occurred(Profile, Result, _Citations), [Result]),
    subsumes_term(Pattern, Result).

same_set(Found, Wanted) :-
    clausal_msort(Found, Sorted),
    clausal_msort(Wanted, Sorted).

test(every_subject_yields_its_one_expected_status) :-
    findall(Subject, dora_ict_subcontracting_rts_subject(Subject), Subjects),
    findall(Pair, subject_status(Pair), Pairs),
    length(Subjects, SubjectCount),
    length(Pairs, SubjectCount),
    maplist(status_as_expected, Pairs).
test(every_record_subject_yields_its_expected_case) :-
    findall(Subject - Pattern, expected_case(Subject, Pattern), Cases),
    maplist(case_as_expected, Cases).
test(the_verdict_carries_a_citation) :-
    dora_ict_subcontracting_rts_profile_for(minimal_arrangement_all_duties_performed, Profile),
    decide_dora_ict_subcontracting_rts(Profile, dora_ict_subcontracting_rts_verdict(complete, [_FirstCitation|_OtherCitations])).
test(required_reads_out_every_duty_for_the_full_arrangement) :-
    dora_ict_subcontracting_rts_profile_for(full_arrangement_all_duties_performed, Profile),
    findall(Result - Citations, ict_subcontracting_duties_required(Profile, Result, Citations), [Result - Citations]),
    Result == required([size_risk_profile_and_complexity_taken_into_account, group_consistency_of_subcontracting_conditions, decision_on_permission_to_subcontract, provider_due_diligence_on_subcontractors, provider_identification_of_subcontractors, subcontracts_enabling_entity_compliance, subcontractor_access_and_inspection_rights, provider_ability_to_monitor_subcontractor_risks, entity_ability_to_monitor_subcontracted_service_risks, impact_of_subcontractor_failure, subcontractor_location_risks, ict_concentration_risks, obstacles_to_audit_inspection_and_access, periodic_risk_assessment, eligible_services_and_conditions_identified, provider_responsibility_for_subcontracted_services, provider_monitoring_of_subcontracted_services, provider_monitoring_and_reporting_obligations, provider_assessment_of_subcontractor_location_risks, location_of_subcontractor_data, subcontractor_monitoring_and_reporting_obligations, continuity_throughout_subcontracting_chain, subcontractor_contingency_plans_and_service_levels, subcontractor_security_standards, subcontractor_access_inspection_and_audit_rights, notification_of_material_subcontracting_changes, termination_right_of_financial_entity, timely_implementation_of_contract_changes, documented_implementation_timeline, information_on_intended_material_changes, notice_period_for_material_changes, provider_informed_of_excess_over_risk_tolerance, objection_and_request_for_modifications]),
    same_set(Citations, [cite(eu_reg_2025_532_art_1), cite(eu_reg_2025_532_art_2), cite(eu_reg_2025_532_art_3_1), cite(eu_reg_2025_532_art_3_2), cite(eu_reg_2025_532_art_4_1), cite(eu_reg_2025_532_art_4_2), cite(eu_reg_2025_532_art_5_1), cite(eu_reg_2025_532_art_5_2), cite(eu_reg_2025_532_art_5_4)]).
test(required_cites_only_the_paragraphs_of_its_duties) :-
    dora_ict_subcontracting_rts_profile_for(minimal_arrangement_all_duties_performed, Profile),
    ict_subcontracting_duties_required(Profile, _Result, Citations),
    same_set(Citations, [cite(eu_reg_2025_532_art_1), cite(eu_reg_2025_532_art_3_1), cite(eu_reg_2025_532_art_4_1)]).
test(complete_cites_the_nine_fixed_paragraphs) :-
    dora_ict_subcontracting_rts_profile_for(minimal_arrangement_all_duties_performed, Profile),
    ict_subcontracting_duties_complete(Profile, complete, Citations),
    same_set(Citations, [cite(eu_reg_2025_532_art_1), cite(eu_reg_2025_532_art_2), cite(eu_reg_2025_532_art_3_1), cite(eu_reg_2025_532_art_3_2), cite(eu_reg_2025_532_art_4_1), cite(eu_reg_2025_532_art_4_2), cite(eu_reg_2025_532_art_5_1), cite(eu_reg_2025_532_art_5_2), cite(eu_reg_2025_532_art_5_4)]).
test(outstanding_cites_the_outstanding_duty) :-
    dora_ict_subcontracting_rts_profile_for(full_arrangement_objection_not_made, Profile),
    ict_subcontracting_duties_outstanding(Profile, Result, Citations),
    Result == outstanding([objection_and_request_for_modifications]),
    same_set(Citations, [cite(eu_reg_2025_532_art_5_4_b), cite(eu_reg_2025_532_art_5_4)]).
test(termination_grounds_reads_out_the_three_cases) :-
    dora_ict_subcontracting_rts_profile_for(minimal_arrangement_all_duties_performed, Profile),
    ict_subcontracting_termination_grounds(Profile, Result, Citations),
    Result == permitted_termination_grounds([material_changes_implemented_despite_objection, material_changes_implemented_before_end_of_notice_period_without_approval, subcontracting_of_service_not_explicitly_permitted]),
    same_set(Citations, [cite(eu_reg_2025_532_art_6), cite(eu_reg_2025_532_art_6_a), cite(eu_reg_2025_532_art_6_b), cite(eu_reg_2025_532_art_6_c)]).
test(cases_occurred_cites_the_article_and_its_grounds) :-
    dora_ict_subcontracting_rts_profile_for(record_points_a_and_b, Profile),
    ict_subcontracting_termination_cases_occurred(Profile, _Result, Citations),
    same_set(Citations, [cite(eu_reg_2025_532_art_6), cite(eu_reg_2025_532_art_6_a), cite(eu_reg_2025_532_art_6_b)]).
test(no_case_cites_all_four_article_6_keys) :-
    dora_ict_subcontracting_rts_profile_for(record_nothing_implemented, Profile),
    ict_subcontracting_termination_cases_occurred(Profile, no_case_occurred, Citations),
    same_set(Citations, [cite(eu_reg_2025_532_art_6), cite(eu_reg_2025_532_art_6_a), cite(eu_reg_2025_532_art_6_b), cite(eu_reg_2025_532_art_6_c)]).
test(the_referral_relies_on_every_present_pair_in_key_order) :-
    dora_ict_subcontracting_rts_profile_for(minimal_arrangement_size_judgement_unsure, Profile),
    ict_subcontracting_duties_complete(Profile, needs_legal_review(_Reason, [inputs_relied_on(Pairs)|_Provenance]), Citations),
    Citations == [],
    Pairs == [supports_critical_or_important_function - true, financial_entity_is_responsible_parent_undertaking - false, subcontracting_of_critical_or_important_function_services_permitted - false, provider_subcontracts_critical_or_important_function_services - false, contract_changes_needed_to_comply_with_subcontracting_standards - false, financial_entity_considers_material_changes_exceed_risk_tolerance - false, financial_entity_takes_into_account_size_risk_profile_and_complexity - unsure, permission_to_subcontract_decided_before_entering_into_arrangement - true, contract_identifies_services_eligible_for_subcontracting_and_conditions - true].

cp_test_names([every_subject_yields_its_one_expected_status, every_record_subject_yields_its_expected_case, the_verdict_carries_a_citation, required_reads_out_every_duty_for_the_full_arrangement, required_cites_only_the_paragraphs_of_its_duties, complete_cites_the_nine_fixed_paragraphs, outstanding_cites_the_outstanding_duty, termination_grounds_reads_out_the_three_cases, cases_occurred_cites_the_article_and_its_grounds, no_case_cites_all_four_article_6_keys, the_referral_relies_on_every_present_pair_in_key_order]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
