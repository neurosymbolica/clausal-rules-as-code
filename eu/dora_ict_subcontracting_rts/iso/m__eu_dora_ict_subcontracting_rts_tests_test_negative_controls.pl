% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_subcontracting_rts_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ict_subcontracting_rts_dora_ict_subcontracting_rts, [dora_ict_subcontracting_rts_status_values/1, ict_subcontracting_duties_required/3, ict_subcontracting_duties_complete/3, ict_subcontracting_duties_outstanding/3, ict_subcontracting_termination_grounds/3, ict_subcontracting_termination_cases_occurred/3]).
:- use_module(m__eu_dora_ict_subcontracting_rts_fixtures, [dora_ict_subcontracting_rts_profile_for/2]).

complete_of(Subject, Result) :-
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    ict_subcontracting_duties_complete(Profile, Result, _Citations).

outstanding_of(Subject, Result) :-
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    ict_subcontracting_duties_outstanding(Profile, Result, _Citations).

required_of(Subject, Result) :-
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    ict_subcontracting_duties_required(Profile, Result, _Citations).

cases_of(Subject, Result) :-
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    ict_subcontracting_termination_cases_occurred(Profile, Result, _Citations).

grounds_of(Subject, Result) :-
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    ict_subcontracting_termination_grounds(Profile, Result, _Citations).

test(the_status_table_holds_complete_and_incomplete) :-
    dora_ict_subcontracting_rts_status_values(StatusValues),
    member(complete, StatusValues),
    member(incomplete, StatusValues).
test(performed_duties_are_complete) :-
    complete_of(minimal_arrangement_all_duties_performed, complete).
test(a_failed_duty_is_incomplete) :-
    complete_of(minimal_arrangement_size_not_taken_into_account, incomplete).
test(scope_false_supports_no_function) :-
    complete_of(arrangement_supports_no_critical_function, no_critical_or_important_function_supported).
test(scope_absent_is_named) :-
    complete_of(arrangement_scope_not_stated, indeterminate([supports_critical_or_important_function])).
test(an_unsure_duty_is_referred) :-
    complete_of(minimal_arrangement_size_judgement_unsure, needs_legal_review(open_textured(financial_entity_takes_into_account_size_risk_profile_and_complexity, cite(eu_reg_2025_532_art_1)), _)).
test(an_unsure_scope_is_referred_when_nothing_is_missing) :-
    complete_of(scope_unsure_all_else_settled, needs_legal_review(open_textured(supports_critical_or_important_function, cite(eu_reg_2022_2554_art_30_5)), _)).
test(an_unsure_scope_names_a_missing_key_first) :-
    complete_of(scope_unsure_nothing_else_stated, indeterminate([financial_entity_takes_into_account_size_risk_profile_and_complexity])).
test(the_trigger_of_a_failed_duty_is_named_first) :-
    complete_of(group_duty_failed_trigger_not_stated, indeterminate([financial_entity_is_responsible_parent_undertaking])).
test(the_trigger_true_makes_it_incomplete) :-
    complete_of(group_duty_failed_trigger_true, incomplete).
test(a_key_of_another_order_is_refused) :-
    complete_of(key_of_another_order, input_problems([unknown_key(dora_entity_type)])).
test(an_unsure_trigger_is_refused) :-
    complete_of(trigger_given_unsure, input_problems([wrong_type(subcontracting_of_critical_or_important_function_services_permitted)])).
test(a_repeated_trigger_is_refused) :-
    complete_of(trigger_given_twice, input_problems([duplicate_key(subcontracting_of_critical_or_important_function_services_permitted)])).
test(the_failed_duty_is_outstanding) :-
    outstanding_of(minimal_arrangement_size_not_taken_into_account, outstanding([size_risk_profile_and_complexity_taken_into_account])).
test(nothing_is_outstanding_when_performed) :-
    outstanding_of(minimal_arrangement_all_duties_performed, none_outstanding).
test(the_group_duty_is_required_for_the_parent) :-
    required_of(full_arrangement_all_duties_performed, required(Duties)),
    member(group_consistency_of_subcontracting_conditions, Duties).
test(points_a_and_b_both_occur) :-
    cases_of(record_points_a_and_b, cases_occurred([material_changes_implemented_despite_objection, material_changes_implemented_before_end_of_notice_period_without_approval])).
test(approval_leaves_point_a_only) :-
    cases_of(record_point_a_only, cases_occurred([material_changes_implemented_despite_objection])).
test(point_c_occurs) :-
    cases_of(record_point_c_only, cases_occurred([subcontracting_of_service_not_explicitly_permitted])).
test(no_case_without_unpermitted_subcontracting) :-
    cases_of(record_nothing_implemented, no_case_occurred).
test(unsure_materiality_is_referred) :-
    cases_of(record_materiality_unsure, needs_legal_review(open_textured(recorded_changes_are_material_changes_to_subcontracting_arrangements, cite(eu_reg_2025_532_art_6)), _)).
test(an_absent_key_of_an_open_ground_is_named) :-
    cases_of(record_objection_not_stated, indeterminate([financial_entity_objected_to_recorded_changes])).
test(the_grounds_are_listed_in_scope) :-
    grounds_of(minimal_arrangement_all_duties_performed, permitted_termination_grounds([material_changes_implemented_despite_objection, material_changes_implemented_before_end_of_notice_period_without_approval, subcontracting_of_service_not_explicitly_permitted])).
test(an_unsure_scope_refers_the_grounds_at_once) :-
    grounds_of(scope_unsure_nothing_else_stated, needs_legal_review(open_textured(supports_critical_or_important_function, cite(eu_reg_2022_2554_art_30_5)), _)).

test(a_failed_duty_is_not_complete, fail) :-
    complete_of(minimal_arrangement_size_not_taken_into_account, complete).
test(performed_duties_are_not_incomplete, fail) :-
    complete_of(minimal_arrangement_all_duties_performed, incomplete).
test(scope_true_is_not_no_function, fail) :-
    complete_of(minimal_arrangement_all_duties_performed, no_critical_or_important_function_supported).
test(scope_given_is_not_indeterminate, fail) :-
    complete_of(minimal_arrangement_all_duties_performed, indeterminate(_)).
test(a_true_duty_is_not_referred, fail) :-
    complete_of(minimal_arrangement_all_duties_performed, needs_legal_review(_, _)).
test(an_unsure_scope_with_a_missing_key_is_not_referred, fail) :-
    complete_of(scope_unsure_nothing_else_stated, needs_legal_review(_, _)).
test(the_trigger_true_is_not_indeterminate, fail) :-
    complete_of(group_duty_failed_trigger_true, indeterminate(_)).
test(a_well_formed_profile_is_not_refused, fail) :-
    complete_of(minimal_arrangement_all_duties_performed, input_problems(_)).
test(performed_duties_have_no_outstanding_list, fail) :-
    outstanding_of(minimal_arrangement_all_duties_performed, outstanding(_)).
test(a_failed_duty_is_not_none_outstanding, fail) :-
    outstanding_of(minimal_arrangement_size_not_taken_into_account, none_outstanding).
test(the_group_duty_is_not_required_when_not_the_parent, fail) :-
    required_of(minimal_arrangement_all_duties_performed, required(Duties)),
    member(group_consistency_of_subcontracting_conditions, Duties).
test(approval_rules_out_point_b, fail) :-
    cases_of(record_point_a_only, cases_occurred([material_changes_implemented_despite_objection, material_changes_implemented_before_end_of_notice_period_without_approval])).
test(no_case_is_not_a_case, fail) :-
    cases_of(record_nothing_implemented, cases_occurred(_)).
test(stated_materiality_is_not_referred, fail) :-
    cases_of(record_points_a_and_b, needs_legal_review(_, _)).
test(the_grounds_are_not_listed_out_of_scope, fail) :-
    grounds_of(arrangement_supports_no_critical_function, permitted_termination_grounds(_)).

cp_test_names([the_status_table_holds_complete_and_incomplete, performed_duties_are_complete, a_failed_duty_is_incomplete, scope_false_supports_no_function, scope_absent_is_named, an_unsure_duty_is_referred, an_unsure_scope_is_referred_when_nothing_is_missing, an_unsure_scope_names_a_missing_key_first, the_trigger_of_a_failed_duty_is_named_first, the_trigger_true_makes_it_incomplete, a_key_of_another_order_is_refused, an_unsure_trigger_is_refused, a_repeated_trigger_is_refused, the_failed_duty_is_outstanding, nothing_is_outstanding_when_performed, the_group_duty_is_required_for_the_parent, points_a_and_b_both_occur, approval_leaves_point_a_only, point_c_occurs, no_case_without_unpermitted_subcontracting, unsure_materiality_is_referred, an_absent_key_of_an_open_ground_is_named, the_grounds_are_listed_in_scope, an_unsure_scope_refers_the_grounds_at_once]).
cp_test_fail_names([a_failed_duty_is_not_complete, performed_duties_are_not_incomplete, scope_true_is_not_no_function, scope_given_is_not_indeterminate, a_true_duty_is_not_referred, an_unsure_scope_with_a_missing_key_is_not_referred, the_trigger_true_is_not_indeterminate, a_well_formed_profile_is_not_refused, performed_duties_have_no_outstanding_list, a_failed_duty_is_not_none_outstanding, the_group_duty_is_not_required_when_not_the_parent, approval_rules_out_point_b, no_case_is_not_a_case, stated_materiality_is_not_referred, the_grounds_are_not_listed_out_of_scope]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
