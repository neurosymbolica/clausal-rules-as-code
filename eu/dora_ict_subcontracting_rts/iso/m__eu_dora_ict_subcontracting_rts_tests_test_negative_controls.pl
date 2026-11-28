% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_subcontracting_rts_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ict_subcontracting_rts_dora_ict_subcontracting_rts, [ict_subcontracting_duties_required/3, ict_subcontracting_duties_complete/3, ict_subcontracting_duties_outstanding/3, dora_ict_subcontracting_rts_status/2, dora_ict_subcontracting_rts_status_values/1]).
:- use_module(m__eu_dora_ict_subcontracting_rts_queries, [dora_ict_subcontracting_rts_eligibility/3, dora_ict_subcontracting_rts_compliance_check/3]).
:- use_module(m__eu_dora_ict_subcontracting_rts_fixtures, [dora_ict_subcontracting_rts_profile_for/2]).

complete_result(Subject, Result) :-
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    ict_subcontracting_duties_complete(Profile, Result, _).

test(the_status_table_has_a_near_miss_atom) :-
    dora_ict_subcontracting_rts_status_values(StatusValues),
    StatusValues = [_, _|_].
test(the_baseline_profile_yields_exactly_one_status) :-
    dora_ict_subcontracting_rts_profile_for(minimal_all_performed, Profile),
    findall(Status, dora_ict_subcontracting_rts_status(Profile, Status), [_]).
test(minimal_all_performed_is_complete) :-
    complete_result(minimal_all_performed, complete).
test(size_not_taken_into_account_is_incomplete) :-
    complete_result(minimal_size_not_taken_into_account, incomplete).
test(full_all_performed_is_complete) :-
    complete_result(full_all_performed, complete).
test(termination_term_missing_is_incomplete) :-
    complete_result(termination_term_missing, incomplete).
test(a_false_duty_with_its_trigger_false_is_complete) :-
    complete_result(permitted_false_due_diligence_false, complete).
test(a_false_duty_with_its_trigger_true_is_incomplete) :-
    complete_result(permitted_true_due_diligence_false, incomplete).
test(scope_false_is_out_of_scope) :-
    complete_result(scope_false, no_critical_or_important_function_supported).
test(scope_absent_is_asked_first) :-
    complete_result(scope_absent, indeterminate([supports_critical_or_important_function])).
test(a_false_governed_key_names_its_trigger) :-
    complete_result(trigger_named_when_governed_key_false, indeterminate([subcontracting_of_critical_or_important_function_services_permitted])).
test(a_true_governed_key_puts_its_trigger_behind) :-
    complete_result(trigger_not_named_when_governed_key_true, indeterminate([financial_entity_takes_into_account_size_risk_profile_and_complexity])).
test(an_unsure_scope_is_referred) :-
    complete_result(scope_unsure_otherwise_complete, needs_legal_review(open_textured(supports_critical_or_important_function, cite(eu_reg_2022_2554_art_30_5)), _)).
test(an_unsure_duty_is_referred) :-
    complete_result(duty_unsure, needs_legal_review(open_textured(permission_to_subcontract_decided_before_entering_into_arrangement, cite(eu_reg_2025_532_art_3_1)), _)).
test(an_unknown_key_is_an_input_problem) :-
    complete_result(unknown_key_only, input_problems([unknown_key(dora_entity_type)])).
test(every_trigger_true_requires_the_periodic_assessment) :-
    dora_ict_subcontracting_rts_profile_for(full_all_performed, Profile),
    ict_subcontracting_duties_required(Profile, required(Duties), _),
    member(periodic_risk_assessment, Duties).
test(a_missing_term_is_outstanding) :-
    dora_ict_subcontracting_rts_profile_for(termination_term_missing, Profile),
    ict_subcontracting_duties_outstanding(Profile, outstanding([termination_right_of_financial_entity]), _).
test(no_missing_term_is_none_outstanding) :-
    dora_ict_subcontracting_rts_profile_for(full_all_performed, Profile),
    ict_subcontracting_duties_outstanding(Profile, none_outstanding, _).
test(every_condition_assessed_is_eligible) :-
    dora_ict_subcontracting_rts_profile_for(full_all_performed, Profile),
    dora_ict_subcontracting_rts_eligibility(Profile, eligible, _),
    dora_ict_subcontracting_rts_compliance_check(Profile, enter_into_contractual_arrangement, permitted).
test(one_condition_not_assessed_is_ineligible) :-
    dora_ict_subcontracting_rts_profile_for(permitted_true_due_diligence_false, Profile),
    dora_ict_subcontracting_rts_eligibility(Profile, ineligible, _),
    dora_ict_subcontracting_rts_compliance_check(Profile, enter_into_contractual_arrangement, prohibited).

test(the_baseline_profile_yields_no_other_table_status, fail) :-
    dora_ict_subcontracting_rts_profile_for(minimal_all_performed, Profile),
    findall(Status, dora_ict_subcontracting_rts_status(Profile, Status), [BaselineStatus]),
    dora_ict_subcontracting_rts_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    dora_ict_subcontracting_rts_status(Profile, Other).
test(size_not_taken_into_account_is_not_complete, fail) :-
    complete_result(minimal_size_not_taken_into_account, complete).
test(termination_term_missing_is_not_complete, fail) :-
    complete_result(termination_term_missing, complete).
test(a_false_duty_with_its_trigger_true_is_not_complete, fail) :-
    complete_result(permitted_true_due_diligence_false, complete).
test(scope_true_is_not_out_of_scope, fail) :-
    complete_result(minimal_all_performed, no_critical_or_important_function_supported).
test(scope_present_is_not_indeterminate, fail) :-
    complete_result(minimal_all_performed, indeterminate(_)).
test(a_true_governed_key_does_not_name_its_trigger, fail) :-
    complete_result(trigger_not_named_when_governed_key_true, indeterminate([subcontracting_of_critical_or_important_function_services_permitted])).
test(a_true_scope_and_duties_are_not_referred, fail) :-
    complete_result(minimal_all_performed, needs_legal_review(_, _)).
test(a_well_formed_profile_has_no_input_problem, fail) :-
    complete_result(minimal_all_performed, input_problems(_)).
test(no_trigger_does_not_require_the_periodic_assessment, fail) :-
    dora_ict_subcontracting_rts_profile_for(minimal_all_performed, Profile),
    ict_subcontracting_duties_required(Profile, required(Duties), _),
    member(periodic_risk_assessment, Duties).
test(no_missing_term_lists_nothing_outstanding, fail) :-
    dora_ict_subcontracting_rts_profile_for(full_all_performed, Profile),
    ict_subcontracting_duties_outstanding(Profile, outstanding(_), _).
test(one_condition_not_assessed_is_not_permitted, fail) :-
    dora_ict_subcontracting_rts_profile_for(permitted_true_due_diligence_false, Profile),
    dora_ict_subcontracting_rts_compliance_check(Profile, enter_into_contractual_arrangement, permitted).

cp_test_names([the_status_table_has_a_near_miss_atom, the_baseline_profile_yields_exactly_one_status, minimal_all_performed_is_complete, size_not_taken_into_account_is_incomplete, full_all_performed_is_complete, termination_term_missing_is_incomplete, a_false_duty_with_its_trigger_false_is_complete, a_false_duty_with_its_trigger_true_is_incomplete, scope_false_is_out_of_scope, scope_absent_is_asked_first, a_false_governed_key_names_its_trigger, a_true_governed_key_puts_its_trigger_behind, an_unsure_scope_is_referred, an_unsure_duty_is_referred, an_unknown_key_is_an_input_problem, every_trigger_true_requires_the_periodic_assessment, a_missing_term_is_outstanding, no_missing_term_is_none_outstanding, every_condition_assessed_is_eligible, one_condition_not_assessed_is_ineligible]).
cp_test_fail_names([the_baseline_profile_yields_no_other_table_status, size_not_taken_into_account_is_not_complete, termination_term_missing_is_not_complete, a_false_duty_with_its_trigger_true_is_not_complete, scope_true_is_not_out_of_scope, scope_present_is_not_indeterminate, a_true_governed_key_does_not_name_its_trigger, a_true_scope_and_duties_are_not_referred, a_well_formed_profile_has_no_input_problem, no_trigger_does_not_require_the_periodic_assessment, no_missing_term_lists_nothing_outstanding, one_condition_not_assessed_is_not_permitted]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
