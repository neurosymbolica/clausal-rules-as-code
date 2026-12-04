% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_accountability_security_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_accountability_security_gdpr_accountability_security, [gdpr_accountability_security_status/2, gdpr_accountability_security_status_values/1, duty_status/5, joint_controller_arrangement/3, joint_controller_arrangement_content/4]).
:- use_module(m__eu_data_protection_gdpr_accountability_security_fixtures, [gdpr_accountability_security_profile_for/2]).
:- use_module(m__eu_data_protection_gdpr_accountability_security_kernel, [gdpr_accountability_security_input_problems/2]).

test(the_status_table_names_every_facade_atom) :-
    gdpr_accountability_security_status_values(StatusValues),
    StatusValues == [all_duties_met, duties_unresolved, a_duty_not_met].
test(facade_all_met_positive) :-
    gdpr_accountability_security_profile_for(all_duties_attested_true, Profile),
    gdpr_accountability_security_status(Profile, all_duties_met).
test(facade_one_false_positive) :-
    gdpr_accountability_security_profile_for(security_statement_false, Profile),
    gdpr_accountability_security_status(Profile, a_duty_not_met).
test(security_met_positive) :-
    gdpr_accountability_security_profile_for(all_duties_attested_true, Profile),
    duty_status(Profile, security_of_processing, met, _, _).
test(security_false_statement_positive) :-
    gdpr_accountability_security_profile_for(security_statement_false, Profile),
    duty_status(Profile, security_of_processing, not_met, _, _).
test(absent_statement_refers_positive) :-
    gdpr_accountability_security_profile_for(accountability_statement_absent, Profile),
    duty_status(Profile, accountability, needs_legal_review(cross_reference_unresolved(_, _), _), [], []).
test(all_cut_keys_true_positive) :-
    gdpr_accountability_security_profile_for(by_default_all_cut_keys_true, Profile),
    duty_status(Profile, data_protection_by_default, met, _, _).
test(amount_aspect_false_positive) :-
    gdpr_accountability_security_profile_for(by_default_amount_aspect_false, Profile),
    duty_status(Profile, data_protection_by_default, not_met, [outside_fact(by_default_amount_collected_limited_to_necessary, _)], [cite(eu_reg_2016_679_art_25_2)]).
test(crisp_accessibility_false_positive) :-
    gdpr_accountability_security_profile_for(by_default_crisp_accessibility_false, Profile),
    duty_status(Profile, data_protection_by_default, not_met, [], [cite(eu_reg_2016_679_art_25_2)]).
test(first_false_key_positive) :-
    gdpr_accountability_security_profile_for(by_default_two_cut_keys_false, Profile),
    duty_status(Profile, data_protection_by_default, not_met, [outside_fact(by_default_extent_of_processing_limited_to_necessary, _)], _).
test(aspects_true_overall_absent_refers_positive) :-
    gdpr_accountability_security_profile_for(by_default_aspects_true_overall_absent, Profile),
    duty_status(Profile, data_protection_by_default, needs_legal_review(_, _), [], []).
test(arrangement_in_place_positive) :-
    gdpr_accountability_security_profile_for(joint_controllers_arrangement_in_place, Profile),
    joint_controller_arrangement(Profile, arrangement_in_place, _).
test(arrangement_missing_positive) :-
    gdpr_accountability_security_profile_for(joint_controllers_arrangement_missing, Profile),
    joint_controller_arrangement(Profile, arrangement_missing, _).
test(law_sets_responsibilities_positive) :-
    gdpr_accountability_security_profile_for(joint_controllers_law_sets_responsibilities, Profile),
    joint_controller_arrangement(Profile, arrangement_not_required, _).
test(not_joint_controllers_positive) :-
    gdpr_accountability_security_profile_for(not_joint_controllers, Profile),
    joint_controller_arrangement(Profile, not_joint_controllers, _).
test(unsure_with_all_facts_positive) :-
    gdpr_accountability_security_profile_for(joint_controllers_unsure_with_all_facts, Profile),
    joint_controller_arrangement(Profile, needs_legal_review(open_textured(_, _), _), []).
test(unsure_with_law_absent_positive) :-
    gdpr_accountability_security_profile_for(joint_controllers_unsure_law_absent, Profile),
    joint_controller_arrangement(Profile, indeterminate([responsibilities_set_by_union_or_member_state_law]), []).
test(content_met_positive) :-
    gdpr_accountability_security_profile_for(arrangement_content_met, Profile),
    joint_controller_arrangement_content(Profile, content_requirements_met, _, _).
test(content_essence_false_positive) :-
    gdpr_accountability_security_profile_for(arrangement_content_essence_false, Profile),
    joint_controller_arrangement_content(Profile, content_requirements_not_met, [], _).
test(content_roles_false_positive) :-
    gdpr_accountability_security_profile_for(arrangement_content_roles_false, Profile),
    joint_controller_arrangement_content(Profile, content_requirements_not_met, [outside_fact(arrangement_reflects_roles_and_relationships, _)], _).
test(content_roles_absent_positive) :-
    gdpr_accountability_security_profile_for(arrangement_content_roles_absent, Profile),
    joint_controller_arrangement_content(Profile, needs_legal_review(cross_reference_unresolved(_, _), _), [], []).
test(empty_profile_is_well_formed_positive) :-
    gdpr_accountability_security_profile_for(empty_profile, Profile),
    gdpr_accountability_security_input_problems(Profile, []).
test(unknown_key_profile_positive) :-
    gdpr_accountability_security_profile_for(unknown_key_profile, Profile),
    gdpr_accountability_security_input_problems(Profile, [unknown_key(surprise_entry)]).
test(duplicate_key_profile_positive) :-
    gdpr_accountability_security_profile_for(duplicate_key_profile, Profile),
    gdpr_accountability_security_input_problems(Profile, [duplicate_key(arrangement_between_controllers_exists)]).
test(crisp_true_is_accepted_positive) :-
    gdpr_accountability_security_input_problems([attribute(essence_of_arrangement_made_available, true)], []).
test(judgement_unsure_is_accepted_positive) :-
    gdpr_accountability_security_input_problems([attribute(controllers_jointly_determine_purposes_and_means, unsure)], []).

test(facade_one_false_is_not_all_met, fail) :-
    gdpr_accountability_security_profile_for(security_statement_false, Profile),
    gdpr_accountability_security_status(Profile, all_duties_met).
test(security_false_statement_is_not_met_route, fail) :-
    gdpr_accountability_security_profile_for(security_statement_false, Profile),
    duty_status(Profile, security_of_processing, met, _, _).
test(absent_statement_is_never_met, fail) :-
    gdpr_accountability_security_profile_for(accountability_statement_absent, Profile),
    duty_status(Profile, accountability, met, _, _).
test(absent_statement_is_never_indeterminate, fail) :-
    gdpr_accountability_security_profile_for(accountability_statement_absent, Profile),
    duty_status(Profile, accountability, indeterminate(_), _, _).
test(amount_aspect_false_is_not_met_route, fail) :-
    gdpr_accountability_security_profile_for(by_default_amount_aspect_false, Profile),
    duty_status(Profile, data_protection_by_default, met, _, _).
test(crisp_accessibility_false_is_not_met_route, fail) :-
    gdpr_accountability_security_profile_for(by_default_crisp_accessibility_false, Profile),
    duty_status(Profile, data_protection_by_default, met, _, _).
test(later_false_key_does_not_decide, fail) :-
    gdpr_accountability_security_profile_for(by_default_two_cut_keys_false, Profile),
    duty_status(Profile, data_protection_by_default, not_met, [outside_fact(by_default_accessibility_limited_to_necessary, _)], _).
test(aspects_true_overall_absent_is_not_met_route, fail) :-
    gdpr_accountability_security_profile_for(by_default_aspects_true_overall_absent, Profile),
    duty_status(Profile, data_protection_by_default, met, _, _).
test(arrangement_missing_is_not_in_place, fail) :-
    gdpr_accountability_security_profile_for(joint_controllers_arrangement_missing, Profile),
    joint_controller_arrangement(Profile, arrangement_in_place, _).
test(not_joint_controllers_is_not_arrangement_not_required, fail) :-
    gdpr_accountability_security_profile_for(not_joint_controllers, Profile),
    joint_controller_arrangement(Profile, arrangement_not_required, _).
test(unsure_with_law_absent_does_not_go_to_a_lawyer, fail) :-
    gdpr_accountability_security_profile_for(joint_controllers_unsure_law_absent, Profile),
    joint_controller_arrangement(Profile, needs_legal_review(_, _), _).
test(content_essence_false_is_not_met_route, fail) :-
    gdpr_accountability_security_profile_for(arrangement_content_essence_false, Profile),
    joint_controller_arrangement_content(Profile, content_requirements_met, _, _).
test(content_roles_false_is_not_met_route, fail) :-
    gdpr_accountability_security_profile_for(arrangement_content_roles_false, Profile),
    joint_controller_arrangement_content(Profile, content_requirements_met, _, _).
test(content_roles_absent_is_not_met_route, fail) :-
    gdpr_accountability_security_profile_for(arrangement_content_roles_absent, Profile),
    joint_controller_arrangement_content(Profile, content_requirements_met, _, _).
test(unknown_key_profile_is_not_well_formed, fail) :-
    gdpr_accountability_security_profile_for(unknown_key_profile, Profile),
    gdpr_accountability_security_input_problems(Profile, []).
test(duplicate_key_is_not_wrong_type, fail) :-
    gdpr_accountability_security_profile_for(duplicate_key_profile, Profile),
    gdpr_accountability_security_input_problems(Profile, [wrong_type(arrangement_between_controllers_exists)]).
test(crisp_unsure_is_not_accepted, fail) :-
    gdpr_accountability_security_profile_for(crisp_key_given_unsure, Profile),
    gdpr_accountability_security_input_problems(Profile, []).

cp_test_names([the_status_table_names_every_facade_atom, facade_all_met_positive, facade_one_false_positive, security_met_positive, security_false_statement_positive, absent_statement_refers_positive, all_cut_keys_true_positive, amount_aspect_false_positive, crisp_accessibility_false_positive, first_false_key_positive, aspects_true_overall_absent_refers_positive, arrangement_in_place_positive, arrangement_missing_positive, law_sets_responsibilities_positive, not_joint_controllers_positive, unsure_with_all_facts_positive, unsure_with_law_absent_positive, content_met_positive, content_essence_false_positive, content_roles_false_positive, content_roles_absent_positive, empty_profile_is_well_formed_positive, unknown_key_profile_positive, duplicate_key_profile_positive, crisp_true_is_accepted_positive, judgement_unsure_is_accepted_positive]).
cp_test_fail_names([facade_one_false_is_not_all_met, security_false_statement_is_not_met_route, absent_statement_is_never_met, absent_statement_is_never_indeterminate, amount_aspect_false_is_not_met_route, crisp_accessibility_false_is_not_met_route, later_false_key_does_not_decide, aspects_true_overall_absent_is_not_met_route, arrangement_missing_is_not_in_place, not_joint_controllers_is_not_arrangement_not_required, unsure_with_law_absent_does_not_go_to_a_lawyer, content_essence_false_is_not_met_route, content_roles_false_is_not_met_route, content_roles_absent_is_not_met_route, unknown_key_profile_is_not_well_formed, duplicate_key_is_not_wrong_type, crisp_unsure_is_not_accepted]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
