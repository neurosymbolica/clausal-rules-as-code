% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_projects_and_development_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_projects_and_development_dora_rts_projects_and_development, [ict_project_and_systems_development_duties_required/3, ict_project_and_systems_development_duties_complete/3, ict_project_and_systems_development_duties_outstanding/3, dora_rts_projects_and_development_status/2, dora_rts_projects_and_development_status_values/1]).
:- use_module(m__eu_dora_rts_projects_and_development_fixtures, [dora_rts_projects_and_development_profile_for/2]).

subject_profile(Subject, Profile) :-
    dora_rts_projects_and_development_profile_for(Subject, Profile).

complete_result(Subject, Result) :-
    subject_profile(Subject, Profile),
    ict_project_and_systems_development_duties_complete(Profile, Result, _).

test(the_status_table_has_a_near_miss_atom) :-
    dora_rts_projects_and_development_status_values(StatusValues),
    StatusValues = [_, _|_],
    member(complete, StatusValues),
    member(incomplete, StatusValues).
test(the_baseline_profile_yields_exactly_one_status) :-
    subject_profile(complete_credit_institution, Profile),
    findall(Status, dora_rts_projects_and_development_status(Profile, Status), [complete]).
test(complete_route_positive) :-
    complete_result(complete_credit_institution, complete).
test(complete_route_near_miss_is_incomplete) :-
    complete_result(credit_institution_action_plan_not_adopted, incomplete).
test(gate_route_positive) :-
    complete_result(simplified_framework_investment_firm, simplified_framework_entity).
test(gate_absent_route_positive) :-
    complete_result(gate_not_stated, indeterminate([financial_entity_is_article_16_1_entity])).
test(counterparty_route_positive) :-
    complete_result(central_counterparty_parties_not_involved, incomplete).
test(counterparty_route_near_miss_is_complete) :-
    complete_result(credit_institution_counterparty_key_false, complete).
test(depository_route_positive) :-
    complete_result(central_securities_depository_parties_not_involved, incomplete).
test(depository_route_near_miss_is_complete) :-
    complete_result(central_counterparty_depository_key_false, complete).
test(user_systems_route_positive) :-
    complete_result(user_systems_not_covered, incomplete).
test(user_systems_route_near_miss_is_complete) :-
    complete_result(no_user_systems_coverage_key_false, complete).
test(trigger_absent_route_positive) :-
    complete_result(user_systems_trigger_not_stated, indeterminate([has_ict_systems_developed_or_managed_outside_ict_function])).
test(trigger_absent_route_near_miss_is_complete) :-
    complete_result(user_systems_trigger_not_stated_coverage_performed, complete).
test(referral_route_positive) :-
    complete_result(milestones_unsure, needs_legal_review(open_textured(project_policy_contains_relevant_milestones, cite(eu_reg_2024_1774_art_15_3_e)), _)).
test(input_problems_route_positive) :-
    complete_result(unknown_key_given, input_problems([unknown_key(colour)])).
test(required_route_positive) :-
    subject_profile(central_counterparty_parties_not_involved, Profile),
    ict_project_and_systems_development_duties_required(Profile, required(Duties), _),
    member(central_counterparty_parties_in_testing, Duties).
test(outstanding_route_positive) :-
    subject_profile(complete_credit_institution, Profile),
    ict_project_and_systems_development_duties_outstanding(Profile, none_outstanding, _).
test(outstanding_route_near_miss_lists_the_duty) :-
    subject_profile(credit_institution_action_plan_not_adopted, Profile),
    ict_project_and_systems_development_duties_outstanding(Profile, outstanding([action_plan_for_vulnerabilities]), _).

test(the_baseline_profile_yields_no_other_table_status, fail) :-
    subject_profile(complete_credit_institution, Profile),
    dora_rts_projects_and_development_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, complete),
    dora_rts_projects_and_development_status(Profile, Other).
test(complete_route_near_miss_is_not_complete, fail) :-
    complete_result(credit_institution_action_plan_not_adopted, complete).
test(complete_route_positive_is_not_incomplete, fail) :-
    complete_result(complete_credit_institution, incomplete).
test(gate_route_near_miss_is_not_simplified, fail) :-
    complete_result(complete_credit_institution, simplified_framework_entity).
test(gate_absent_route_near_miss_is_not_indeterminate, fail) :-
    complete_result(complete_credit_institution, indeterminate(_)).
test(counterparty_route_near_miss_is_not_incomplete, fail) :-
    complete_result(credit_institution_counterparty_key_false, incomplete).
test(depository_route_near_miss_is_not_incomplete, fail) :-
    complete_result(central_counterparty_depository_key_false, incomplete).
test(user_systems_route_near_miss_is_not_incomplete, fail) :-
    complete_result(no_user_systems_coverage_key_false, incomplete).
test(trigger_absent_route_near_miss_is_not_indeterminate, fail) :-
    complete_result(user_systems_trigger_not_stated_coverage_performed, indeterminate(_)).
test(referral_route_near_miss_is_not_referred, fail) :-
    complete_result(complete_credit_institution, needs_legal_review(_, _)).
test(input_problems_route_near_miss_has_none, fail) :-
    complete_result(complete_credit_institution, input_problems(_)).
test(required_route_near_miss_lacks_the_duty, fail) :-
    subject_profile(complete_credit_institution, Profile),
    ict_project_and_systems_development_duties_required(Profile, required(Duties), _),
    member(central_counterparty_parties_in_testing, Duties).
test(outstanding_route_near_miss_is_not_none_outstanding, fail) :-
    subject_profile(credit_institution_action_plan_not_adopted, Profile),
    ict_project_and_systems_development_duties_outstanding(Profile, none_outstanding, _).

cp_test_names([the_status_table_has_a_near_miss_atom, the_baseline_profile_yields_exactly_one_status, complete_route_positive, complete_route_near_miss_is_incomplete, gate_route_positive, gate_absent_route_positive, counterparty_route_positive, counterparty_route_near_miss_is_complete, depository_route_positive, depository_route_near_miss_is_complete, user_systems_route_positive, user_systems_route_near_miss_is_complete, trigger_absent_route_positive, trigger_absent_route_near_miss_is_complete, referral_route_positive, input_problems_route_positive, required_route_positive, outstanding_route_positive, outstanding_route_near_miss_lists_the_duty]).
cp_test_fail_names([the_baseline_profile_yields_no_other_table_status, complete_route_near_miss_is_not_complete, complete_route_positive_is_not_incomplete, gate_route_near_miss_is_not_simplified, gate_absent_route_near_miss_is_not_indeterminate, counterparty_route_near_miss_is_not_incomplete, depository_route_near_miss_is_not_incomplete, user_systems_route_near_miss_is_not_incomplete, trigger_absent_route_near_miss_is_not_indeterminate, referral_route_near_miss_is_not_referred, input_problems_route_near_miss_has_none, required_route_near_miss_lacks_the_duty, outstanding_route_near_miss_is_not_none_outstanding]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
