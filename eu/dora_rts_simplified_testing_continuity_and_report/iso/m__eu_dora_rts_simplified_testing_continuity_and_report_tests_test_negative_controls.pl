% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_simplified_testing_continuity_and_report_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_dora_rts_simplified_testing_continuity_and_report, [dora_rts_simplified_testing_continuity_and_report_status/2, dora_rts_simplified_testing_continuity_and_report_status_values/1, simplified_testing_continuity_and_report_duties_required/3, simplified_testing_continuity_and_report_duties_complete/3, simplified_testing_continuity_and_report_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_fixtures, [dora_rts_simplified_testing_continuity_and_report_profile_for/2]).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_queries, [dora_rts_simplified_testing_continuity_and_report_compliance_check/3]).

profile_of(Subject, Profile) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(Subject, Profile).

test(the_status_table_names_the_final_atoms) :-
    dora_rts_simplified_testing_continuity_and_report_status_values(StatusValues),
    member(complete, StatusValues),
    member(incomplete, StatusValues),
    member(not_article_16_1_entity, StatusValues).
test(gate_false_is_not_an_article_16_1_entity) :-
    profile_of(gate_false_entity, Profile),
    dora_rts_simplified_testing_continuity_and_report_status(Profile, not_article_16_1_entity).
test(gate_true_near_miss_is_complete) :-
    profile_of(all_performed_no_request, Profile),
    dora_rts_simplified_testing_continuity_and_report_status(Profile, complete).
test(gate_absent_asks_the_gate) :-
    profile_of(gate_absent_empty_profile, Profile),
    simplified_testing_continuity_and_report_duties_required(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(gate_given_near_miss_asks_the_request) :-
    profile_of(gate_true_alone, Profile),
    simplified_testing_continuity_and_report_duties_required(Profile, indeterminate([authority_requested_framework_review_report]), []).
test(a_false_base_duty_is_incomplete) :-
    profile_of(one_base_duty_not_performed, Profile),
    simplified_testing_continuity_and_report_duties_complete(Profile, incomplete, _).
test(evidence_not_given_under_its_reason_is_incomplete) :-
    profile_of(evidence_not_performed_supervisory_reason, Profile),
    simplified_testing_continuity_and_report_duties_complete(Profile, incomplete, _).
test(evidence_not_given_without_its_reason_is_complete) :-
    profile_of(evidence_not_performed_no_supervisory_reason, Profile),
    simplified_testing_continuity_and_report_duties_complete(Profile, complete, _).
test(a_false_report_duty_asks_the_request) :-
    profile_of(report_duty_false_request_absent, Profile),
    simplified_testing_continuity_and_report_duties_complete(Profile, indeterminate([authority_requested_framework_review_report]), []).
test(the_request_given_near_miss_is_incomplete) :-
    profile_of(report_duty_false_request_true, Profile),
    simplified_testing_continuity_and_report_duties_complete(Profile, incomplete, _).
test(required_asks_an_absent_request) :-
    profile_of(request_absent_base_performed, Profile),
    simplified_testing_continuity_and_report_duties_required(Profile, indeterminate([authority_requested_framework_review_report]), []).
test(a_false_request_near_miss_lists_the_duties) :-
    profile_of(all_performed_no_request, Profile),
    simplified_testing_continuity_and_report_duties_required(Profile, required([ict_security_testing_plan|_]), _).
test(required_asks_an_absent_reason) :-
    profile_of(reason_triggers_absent_all_performed, Profile),
    simplified_testing_continuity_and_report_duties_required(Profile, indeterminate([framework_review_initiated_following_supervisory_instructions]), []).
test(both_reasons_given_near_miss_lists_thirty_eight_duties) :-
    profile_of(all_performed_request_both_reasons, Profile),
    simplified_testing_continuity_and_report_duties_required(Profile, required(Duties), _),
    length(Duties, 38).
test(an_unsure_duty_is_referred) :-
    profile_of(unsure_base_duty, Profile),
    simplified_testing_continuity_and_report_duties_complete(Profile, needs_legal_review(open_textured(continuity_plans_allocate_sufficient_resources, cite(eu_reg_2024_1774_art_39_2)), _), []),
    simplified_testing_continuity_and_report_duties_outstanding(Profile, needs_legal_review(open_textured(continuity_plans_allocate_sufficient_resources, cite(eu_reg_2024_1774_art_39_2)), _), []).
test(several_failing_duties_are_all_listed) :-
    profile_of(several_duties_outstanding, Profile),
    simplified_testing_continuity_and_report_duties_outstanding(Profile, outstanding([ict_security_testing_plan, backup_procedures, continuity_test_results_and_deficiencies]), _).
test(one_failing_duty_near_miss_lists_one) :-
    profile_of(one_base_duty_not_performed, Profile),
    simplified_testing_continuity_and_report_duties_outstanding(Profile, outstanding([ict_change_management_procedure]), [cite(eu_reg_2024_1774_art_38_2)]).
test(an_unknown_key_is_refused) :-
    profile_of(unknown_microenterprise_key, Profile),
    simplified_testing_continuity_and_report_duties_complete(Profile, input_problems([unknown_key(financial_entity_is_microenterprise)]), []).
test(a_well_formed_near_miss_asks_the_first_duty) :-
    profile_of(gate_true_alone, Profile),
    simplified_testing_continuity_and_report_duties_complete(Profile, indeterminate([ict_security_testing_plan_established_and_implemented]), []).
test(omitting_an_applying_duty_is_not_allowed) :-
    profile_of(all_performed_no_request, Profile),
    dora_rts_simplified_testing_continuity_and_report_compliance_check(Profile, omit(ict_change_management_procedure), compliance_verdict(not_allowed, [cite(eu_reg_2024_1774_art_38_2)])).
test(omitting_a_duty_that_does_not_apply_is_allowed) :-
    profile_of(all_performed_no_request, Profile),
    dora_rts_simplified_testing_continuity_and_report_compliance_check(Profile, omit(report_context_description), compliance_verdict(allowed, [cite(eu_reg_2024_1774_art_41_2)])).

test(gate_true_near_miss_is_not_outside_article_16_1, fail) :-
    profile_of(all_performed_no_request, Profile),
    dora_rts_simplified_testing_continuity_and_report_status(Profile, not_article_16_1_entity).
test(gate_given_near_miss_does_not_ask_the_gate, fail) :-
    profile_of(gate_true_alone, Profile),
    simplified_testing_continuity_and_report_duties_required(Profile, indeterminate([financial_entity_is_article_16_1_entity]), _).
test(every_duty_performed_near_miss_is_not_incomplete, fail) :-
    profile_of(all_performed_no_request, Profile),
    simplified_testing_continuity_and_report_duties_complete(Profile, incomplete, _).
test(evidence_not_given_without_its_reason_is_not_incomplete, fail) :-
    profile_of(evidence_not_performed_no_supervisory_reason, Profile),
    simplified_testing_continuity_and_report_duties_complete(Profile, incomplete, _).
test(the_request_given_near_miss_asks_nothing, fail) :-
    profile_of(report_duty_false_request_true, Profile),
    simplified_testing_continuity_and_report_duties_complete(Profile, indeterminate(_), _).
test(a_false_request_near_miss_asks_nothing, fail) :-
    profile_of(all_performed_no_request, Profile),
    simplified_testing_continuity_and_report_duties_required(Profile, indeterminate(_), _).
test(both_reasons_given_near_miss_asks_nothing, fail) :-
    profile_of(all_performed_request_both_reasons, Profile),
    simplified_testing_continuity_and_report_duties_required(Profile, indeterminate(_), _).
test(a_performed_duty_near_miss_is_not_referred, fail) :-
    profile_of(all_performed_no_request, Profile),
    simplified_testing_continuity_and_report_duties_complete(Profile, needs_legal_review(_, _), _).
test(one_failing_duty_near_miss_is_not_none_outstanding, fail) :-
    profile_of(one_base_duty_not_performed, Profile),
    simplified_testing_continuity_and_report_duties_outstanding(Profile, none_outstanding, _).
test(a_well_formed_near_miss_is_not_refused, fail) :-
    profile_of(gate_true_alone, Profile),
    simplified_testing_continuity_and_report_duties_complete(Profile, input_problems(_), _).
test(omitting_a_duty_that_does_not_apply_is_not_refused, fail) :-
    profile_of(all_performed_no_request, Profile),
    dora_rts_simplified_testing_continuity_and_report_compliance_check(Profile, omit(report_context_description), compliance_verdict(not_allowed, _)).

cp_test_names([the_status_table_names_the_final_atoms, gate_false_is_not_an_article_16_1_entity, gate_true_near_miss_is_complete, gate_absent_asks_the_gate, gate_given_near_miss_asks_the_request, a_false_base_duty_is_incomplete, evidence_not_given_under_its_reason_is_incomplete, evidence_not_given_without_its_reason_is_complete, a_false_report_duty_asks_the_request, the_request_given_near_miss_is_incomplete, required_asks_an_absent_request, a_false_request_near_miss_lists_the_duties, required_asks_an_absent_reason, both_reasons_given_near_miss_lists_thirty_eight_duties, an_unsure_duty_is_referred, several_failing_duties_are_all_listed, one_failing_duty_near_miss_lists_one, an_unknown_key_is_refused, a_well_formed_near_miss_asks_the_first_duty, omitting_an_applying_duty_is_not_allowed, omitting_a_duty_that_does_not_apply_is_allowed]).
cp_test_fail_names([gate_true_near_miss_is_not_outside_article_16_1, gate_given_near_miss_does_not_ask_the_gate, every_duty_performed_near_miss_is_not_incomplete, evidence_not_given_without_its_reason_is_not_incomplete, the_request_given_near_miss_asks_nothing, a_false_request_near_miss_asks_nothing, both_reasons_given_near_miss_asks_nothing, a_performed_duty_near_miss_is_not_referred, one_failing_duty_near_miss_is_not_none_outstanding, a_well_formed_near_miss_is_not_refused, omitting_a_duty_that_does_not_apply_is_not_refused]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
