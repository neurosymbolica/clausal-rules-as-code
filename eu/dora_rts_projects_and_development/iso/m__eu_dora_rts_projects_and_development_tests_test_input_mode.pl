% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_projects_and_development_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_projects_and_development_dora_rts_projects_and_development, [ict_project_and_systems_development_duties_required/3, ict_project_and_systems_development_duties_complete/3, ict_project_and_systems_development_duties_outstanding/3, dora_rts_projects_and_development_status/2, dora_rts_projects_and_development_status_values/1]).
:- use_module(m__eu_dora_rts_projects_and_development_kernel, [dora_rts_projects_and_development_input_problems/2]).
:- use_module(m__eu_dora_rts_projects_and_development_fixtures, [dora_rts_projects_and_development_profile_for/2]).

subject_profile(Subject, Profile) :-
    dora_rts_projects_and_development_profile_for(Subject, Profile).

test(status_holds_with_the_verdict_bound) :-
    subject_profile(complete_credit_institution, Profile),
    dora_rts_projects_and_development_status(Profile, complete).
test(complete_holds_bound) :-
    subject_profile(complete_credit_institution, Profile),
    ict_project_and_systems_development_duties_complete(Profile, complete, _).
test(incomplete_holds_bound) :-
    subject_profile(credit_institution_action_plan_not_adopted, Profile),
    ict_project_and_systems_development_duties_complete(Profile, incomplete, _).
test(simplified_holds_bound_with_its_citation) :-
    subject_profile(simplified_framework_investment_firm, Profile),
    ict_project_and_systems_development_duties_required(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_indeterminate_holds_bound) :-
    subject_profile(gate_not_stated, Profile),
    ict_project_and_systems_development_duties_outstanding(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(trigger_indeterminate_holds_bound_in_required) :-
    subject_profile(user_systems_trigger_not_stated, Profile),
    ict_project_and_systems_development_duties_required(Profile, indeterminate([has_ict_systems_developed_or_managed_outside_ict_function]), []).
test(referral_holds_bound) :-
    subject_profile(milestones_unsure, Profile),
    ict_project_and_systems_development_duties_outstanding(Profile, needs_legal_review(open_textured(project_policy_contains_relevant_milestones, cite(eu_reg_2024_1774_art_15_3_e)), [inputs_relied_on(_)]), []).
test(none_outstanding_holds_bound) :-
    subject_profile(complete_credit_institution, Profile),
    ict_project_and_systems_development_duties_outstanding(Profile, none_outstanding, _).
test(unknown_key_is_bound_as_an_input_problem) :-
    subject_profile(unknown_key_given, Profile),
    ict_project_and_systems_development_duties_required(Profile, input_problems([unknown_key(colour)]), []).
test(unsure_gate_is_wrong_type) :-
    subject_profile(gate_given_unsure, Profile),
    ict_project_and_systems_development_duties_complete(Profile, input_problems([wrong_type(financial_entity_is_article_16_1_entity)]), []).
test(repeated_type_is_duplicate_key) :-
    subject_profile(entity_type_given_twice, Profile),
    ict_project_and_systems_development_duties_outstanding(Profile, input_problems([duplicate_key(dora_entity_type)]), []).
test(a_well_formed_profile_has_no_problem) :-
    subject_profile(complete_credit_institution, Profile),
    dora_rts_projects_and_development_input_problems(Profile, []).
test(an_empty_profile_has_no_problem) :-
    dora_rts_projects_and_development_input_problems([], []).
test(an_atom_is_not_an_attribute_list) :-
    dora_rts_projects_and_development_input_problems(not_a_list, [wrong_type(profile)]).
test(an_unbound_profile_is_not_an_attribute_list) :-
    dora_rts_projects_and_development_input_problems(_, [wrong_type(profile)]).
test(a_stray_element_makes_the_profile_wrong_type) :-
    dora_rts_projects_and_development_input_problems([attribute(dora_entity_type, credit_institution), stray], [wrong_type(profile)]).
test(a_partial_list_is_not_an_attribute_list) :-
    dora_rts_projects_and_development_input_problems([attribute(dora_entity_type, credit_institution)|_], [wrong_type(profile)]).
test(an_unbound_key_is_named_as_given) :-
    dora_rts_projects_and_development_input_problems([attribute(Key, anything)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(the_same_unbound_key_twice_is_one_key) :-
    dora_rts_projects_and_development_input_problems([attribute(Key, one), attribute(Key, two)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(two_distinct_unbound_keys_are_two_keys) :-
    dora_rts_projects_and_development_input_problems([attribute(FirstKey, one), attribute(SecondKey, two)], Problems),
    Problems = [unknown_key(FirstNamed), unknown_key(SecondNamed)],
    FirstNamed == FirstKey,
    SecondNamed == SecondKey.
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    dora_rts_projects_and_development_input_problems([attribute(dora_entity_type, _)], [wrong_type(dora_entity_type)]).
test(a_number_value_is_wrong_type) :-
    dora_rts_projects_and_development_input_problems([attribute(project_policy_contains_relevant_milestones, 1)], [wrong_type(project_policy_contains_relevant_milestones)]).
test(unsure_trigger_is_wrong_type) :-
    dora_rts_projects_and_development_input_problems([attribute(has_ict_systems_developed_or_managed_outside_ict_function, unsure)], [wrong_type(has_ict_systems_developed_or_managed_outside_ict_function)]).
test(unsure_judgement_is_well_typed) :-
    dora_rts_projects_and_development_input_problems([attribute(project_policy_contains_relevant_milestones, unsure)], []).
test(problems_come_in_the_order_the_check_fixes) :-
    dora_rts_projects_and_development_input_problems([attribute(zebra, 1), attribute(dora_entity_type, not_a_type), attribute(financial_entity_is_article_16_1_entity, true), attribute(financial_entity_is_article_16_1_entity, false), attribute(zebra, 2)], Problems),
    Problems == [duplicate_key(financial_entity_is_article_16_1_entity), wrong_type(dora_entity_type), unknown_key(zebra)].

test(every_other_bound_status_is_rejected, fail) :-
    subject_profile(complete_credit_institution, Profile),
    dora_rts_projects_and_development_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, complete),
    dora_rts_projects_and_development_status(Profile, Other).
test(complete_bound_is_rejected_for_a_failing_duty, fail) :-
    subject_profile(credit_institution_action_plan_not_adopted, Profile),
    ict_project_and_systems_development_duties_complete(Profile, complete, _).

cp_test_names([status_holds_with_the_verdict_bound, complete_holds_bound, incomplete_holds_bound, simplified_holds_bound_with_its_citation, gate_indeterminate_holds_bound, trigger_indeterminate_holds_bound_in_required, referral_holds_bound, none_outstanding_holds_bound, unknown_key_is_bound_as_an_input_problem, unsure_gate_is_wrong_type, repeated_type_is_duplicate_key, a_well_formed_profile_has_no_problem, an_empty_profile_has_no_problem, an_atom_is_not_an_attribute_list, an_unbound_profile_is_not_an_attribute_list, a_stray_element_makes_the_profile_wrong_type, a_partial_list_is_not_an_attribute_list, an_unbound_key_is_named_as_given, the_same_unbound_key_twice_is_one_key, two_distinct_unbound_keys_are_two_keys, an_unbound_value_of_a_contract_key_is_wrong_type, a_number_value_is_wrong_type, unsure_trigger_is_wrong_type, unsure_judgement_is_well_typed, problems_come_in_the_order_the_check_fixes]).
cp_test_fail_names([every_other_bound_status_is_rejected, complete_bound_is_rejected_for_a_failing_duty]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
