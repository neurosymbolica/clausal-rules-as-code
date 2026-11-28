% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_review_report_format_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_review_report_format_dora_rts_review_report_format, [ict_risk_framework_review_report_duties_required/3, ict_risk_framework_review_report_duties_outstanding/3, dora_rts_review_report_format_status/2, dora_rts_review_report_format_status_values/1]).
:- use_module(m__eu_dora_rts_review_report_format_fixtures, [dora_rts_review_report_format_profile_for/2]).

subject_status(Subject, Status) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    dora_rts_review_report_format_status(Profile, Status).

subject_outstanding(Subject, Result) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, Result, _).

subject_required(Subject, Result) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    ict_risk_framework_review_report_duties_required(Profile, Result, _).

test(the_status_table_holds_every_final_atom) :-
    dora_rts_review_report_format_status_values(StatusValues),
    member(complete, StatusValues),
    member(incomplete, StatusValues),
    member(simplified_framework_entity, StatusValues),
    member(framework_review_report_not_requested, StatusValues).
test(gate_route_positive) :-
    subject_status(simplified_framework_entity_report, simplified_framework_entity).
test(gate_route_near_miss_baseline_is_complete) :-
    subject_status(complete_report_all_triggers, complete).
test(request_route_positive) :-
    subject_status(report_not_requested, framework_review_report_not_requested).
test(gate_missing_positive) :-
    subject_status(gate_unanswered, indeterminate([financial_entity_is_article_16_1_entity])).
test(gate_missing_near_miss_asks_the_request) :-
    subject_status(request_unanswered, indeterminate([authority_requested_framework_review_report])).
test(failing_duty_positive) :-
    subject_status(incomplete_report_conclusions_missing, incomplete).
test(microenterprise_condition_positive) :-
    subject_status(microenterprise_without_internal_audit, complete).
test(microenterprise_condition_near_miss_positive) :-
    subject_status(non_microenterprise_without_internal_audit, incomplete).
test(non_microenterprise_requires_internal_audit) :-
    subject_required(non_microenterprise_without_internal_audit, required(Duties)),
    member(report_uses_internal_audit_results, Duties).
test(weaknesses_condition_positive) :-
    subject_status(no_uncorrected_weaknesses_without_explanation, complete).
test(weaknesses_condition_near_miss_positive) :-
    subject_status(uncorrected_weaknesses_without_explanation, incomplete).
test(outstanding_route_positive) :-
    subject_outstanding(incomplete_report_conclusions_missing, outstanding([report_states_conclusions])).
test(outstanding_route_near_miss_positive) :-
    subject_outstanding(complete_report_all_triggers, none_outstanding).
test(referral_route_positive) :-
    subject_status(context_judgement_unsure, needs_legal_review(open_textured(review_report_describes_context, cite(eu_reg_2024_1774_art_27_2_a_ii)), [inputs_relied_on(_)])).
test(input_problem_route_positive) :-
    subject_status(gate_given_unsure, input_problems([wrong_type(financial_entity_is_article_16_1_entity)])).
test(trigger_alone_positive) :-
    subject_status(trigger_decides_alone, indeterminate([identified_weaknesses_not_subject_to_corrective_measures])).
test(trigger_behind_near_miss_positive) :-
    subject_status(trigger_behind_present_key, indeterminate([review_report_in_searchable_electronic_format])).

test(gate_route_near_miss_is_not_simplified, fail) :-
    subject_status(complete_report_all_triggers, simplified_framework_entity).
test(request_route_near_miss_is_not_not_requested, fail) :-
    subject_status(complete_report_all_triggers, framework_review_report_not_requested).
test(gate_missing_near_miss_does_not_ask_the_gate, fail) :-
    subject_status(request_unanswered, indeterminate([financial_entity_is_article_16_1_entity])).
test(request_missing_near_miss_does_not_ask_the_request, fail) :-
    subject_status(report_not_requested, indeterminate([authority_requested_framework_review_report])).
test(failing_duty_near_miss_is_not_incomplete, fail) :-
    subject_status(complete_report_all_triggers, incomplete).
test(failing_duty_is_not_complete, fail) :-
    subject_status(incomplete_report_conclusions_missing, complete).
test(microenterprise_is_not_incomplete, fail) :-
    subject_status(microenterprise_without_internal_audit, incomplete).
test(non_microenterprise_is_not_complete, fail) :-
    subject_status(non_microenterprise_without_internal_audit, complete).
test(microenterprise_requires_no_internal_audit, fail) :-
    subject_required(microenterprise_without_internal_audit, required(Duties)),
    member(report_uses_internal_audit_results, Duties).
test(no_uncorrected_weaknesses_is_not_incomplete, fail) :-
    subject_status(no_uncorrected_weaknesses_without_explanation, incomplete).
test(uncorrected_weaknesses_is_not_complete, fail) :-
    subject_status(uncorrected_weaknesses_without_explanation, complete).
test(outstanding_route_near_miss_lists_nothing, fail) :-
    subject_outstanding(complete_report_all_triggers, outstanding(_)).
test(referral_route_near_miss_is_not_referred, fail) :-
    subject_status(complete_report_all_triggers, needs_legal_review(_, _)).
test(input_problem_route_near_miss_has_no_problem, fail) :-
    subject_status(complete_report_all_triggers, input_problems(_)).
test(trigger_behind_near_miss_does_not_ask_the_trigger, fail) :-
    subject_status(trigger_behind_present_key, indeterminate([identified_weaknesses_not_subject_to_corrective_measures])).

cp_test_names([the_status_table_holds_every_final_atom, gate_route_positive, gate_route_near_miss_baseline_is_complete, request_route_positive, gate_missing_positive, gate_missing_near_miss_asks_the_request, failing_duty_positive, microenterprise_condition_positive, microenterprise_condition_near_miss_positive, non_microenterprise_requires_internal_audit, weaknesses_condition_positive, weaknesses_condition_near_miss_positive, outstanding_route_positive, outstanding_route_near_miss_positive, referral_route_positive, input_problem_route_positive, trigger_alone_positive, trigger_behind_near_miss_positive]).
cp_test_fail_names([gate_route_near_miss_is_not_simplified, request_route_near_miss_is_not_not_requested, gate_missing_near_miss_does_not_ask_the_gate, request_missing_near_miss_does_not_ask_the_request, failing_duty_near_miss_is_not_incomplete, failing_duty_is_not_complete, microenterprise_is_not_incomplete, non_microenterprise_is_not_complete, microenterprise_requires_no_internal_audit, no_uncorrected_weaknesses_is_not_incomplete, uncorrected_weaknesses_is_not_complete, outstanding_route_near_miss_lists_nothing, referral_route_near_miss_is_not_referred, input_problem_route_near_miss_has_no_problem, trigger_behind_near_miss_does_not_ask_the_trigger]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
