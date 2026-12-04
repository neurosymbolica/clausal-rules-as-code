% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_accountability_security_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_accountability_security_gdpr_accountability_security, [gdpr_accountability_security_status/2, gdpr_accountability_security_status_values/1, duty_status/5, non_binding_items/3, joint_controller_arrangement/3, joint_controller_arrangement_content/4]).
:- use_module(m__eu_data_protection_gdpr_accountability_security_fixtures, [gdpr_accountability_security_profile_for/2]).
:- use_module(m__eu_data_protection_gdpr_accountability_security_kernel, [gdpr_accountability_security_input_problems/2]).

test(all_duties_met_holds_bound) :-
    gdpr_accountability_security_profile_for(all_duties_attested_true, Profile),
    gdpr_accountability_security_status(Profile, all_duties_met).
test(a_duty_not_met_holds_bound) :-
    gdpr_accountability_security_profile_for(security_statement_false, Profile),
    gdpr_accountability_security_status(Profile, a_duty_not_met).
test(duties_unresolved_holds_bound) :-
    gdpr_accountability_security_profile_for(accountability_statement_absent, Profile),
    gdpr_accountability_security_status(Profile, duties_unresolved).
test(input_problems_hold_bound) :-
    gdpr_accountability_security_profile_for(unknown_key_profile, Profile),
    gdpr_accountability_security_status(Profile, input_problems([unknown_key(surprise_entry)])).
test(duty_met_holds_bound) :-
    gdpr_accountability_security_profile_for(all_duties_attested_true, Profile),
    duty_status(Profile, controller_measures, met, [outside_fact(controller_measures_implemented_and_reviewed, _)], [cite(eu_reg_2016_679_art_24_1)]).
test(duty_not_met_holds_bound) :-
    gdpr_accountability_security_profile_for(security_statement_false, Profile),
    duty_status(Profile, security_of_processing, not_met, [outside_fact(security_level_appropriate_to_risk, attested(false, _))], [cite(eu_reg_2016_679_art_32_1), cite(eu_reg_2016_679_art_32_2)]).
test(duty_referral_holds_bound) :-
    gdpr_accountability_security_profile_for(accountability_statement_absent, Profile),
    duty_status(Profile, accountability, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_5_2), cite(controller_compliance_demonstration)), [resolution(cite(controller_compliance_demonstration), not_attempted), inputs_relied_on([accountability_demonstrated - absent])]), [], []).
test(by_default_cut_holds_bound) :-
    gdpr_accountability_security_profile_for(by_default_crisp_accessibility_false, Profile),
    duty_status(Profile, data_protection_by_default, not_met, [], [cite(eu_reg_2016_679_art_25_2)]).
test(every_duty_refers_on_the_empty_profile) :-
    findall(Duty, duty_status([], Duty, needs_legal_review(cross_reference_unresolved(_, _), _), [], []), _),
    duty_status([], accountability, needs_legal_review(_, _), [], []),
    duty_status([], controller_measures, needs_legal_review(_, _), [], []),
    duty_status([], data_protection_policies, needs_legal_review(_, _), [], []),
    duty_status([], data_protection_by_design, needs_legal_review(_, _), [], []),
    duty_status([], data_protection_by_default, needs_legal_review(_, _), [], []),
    duty_status([], security_of_processing, needs_legal_review(_, _), [], []),
    duty_status([], processing_on_instructions, needs_legal_review(_, _), [], []).
test(accountability_principles_hold_bound) :-
    non_binding_items([], accountability_principles, [non_binding_item(lawfulness_fairness_transparency, cite(eu_reg_2016_679_art_5_1_a)), non_binding_item(purpose_limitation, cite(eu_reg_2016_679_art_5_1_b)), non_binding_item(data_minimisation, cite(eu_reg_2016_679_art_5_1_c)), non_binding_item(accuracy, cite(eu_reg_2016_679_art_5_1_d)), non_binding_item(storage_limitation, cite(eu_reg_2016_679_art_5_1_e)), non_binding_item(integrity_and_confidentiality, cite(eu_reg_2016_679_art_5_1_f))]).
test(arrangement_missing_holds_bound) :-
    gdpr_accountability_security_profile_for(joint_controllers_arrangement_missing, Profile),
    joint_controller_arrangement(Profile, arrangement_missing, [cite(eu_reg_2016_679_art_26_1)]).
test(content_requirements_met_holds_bound) :-
    gdpr_accountability_security_profile_for(arrangement_content_met, Profile),
    joint_controller_arrangement_content(Profile, content_requirements_met, [outside_fact(arrangement_reflects_roles_and_relationships, attested(true, _))], [cite(eu_reg_2016_679_art_26_2)]).
test(crisp_unsure_is_wrong_type_bound) :-
    gdpr_accountability_security_profile_for(crisp_key_given_unsure, Profile),
    gdpr_accountability_security_input_problems(Profile, [wrong_type(essence_of_arrangement_made_available)]).
test(unbound_attestation_is_wrong_type_bound) :-
    gdpr_accountability_security_profile_for(unbound_attestation_part, Profile),
    gdpr_accountability_security_input_problems(Profile, [wrong_type(accountability_demonstrated)]).
test(well_formed_profile_has_no_problem_bound) :-
    gdpr_accountability_security_profile_for(by_default_all_cut_keys_true, Profile),
    gdpr_accountability_security_input_problems(Profile, []).

test(every_other_bound_status_is_rejected, fail) :-
    gdpr_accountability_security_profile_for(all_duties_attested_true, Profile),
    gdpr_accountability_security_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, all_duties_met),
    gdpr_accountability_security_status(Profile, Other).
test(duty_not_met_is_rejected_when_met, fail) :-
    gdpr_accountability_security_profile_for(all_duties_attested_true, Profile),
    duty_status(Profile, controller_measures, not_met, _, _).
test(the_other_topic_list_is_rejected, fail) :-
    non_binding_items([], security_measures, [non_binding_item(lawfulness_fairness_transparency, _)|_]).
test(arrangement_in_place_is_rejected_when_missing, fail) :-
    gdpr_accountability_security_profile_for(joint_controllers_arrangement_missing, Profile),
    joint_controller_arrangement(Profile, arrangement_in_place, _).
test(content_not_met_is_rejected_when_met, fail) :-
    gdpr_accountability_security_profile_for(arrangement_content_met, Profile),
    joint_controller_arrangement_content(Profile, content_requirements_not_met, _, _).
test(well_formed_profile_is_not_reported, fail) :-
    gdpr_accountability_security_profile_for(by_default_all_cut_keys_true, Profile),
    gdpr_accountability_security_input_problems(Profile, [_|_]).

cp_test_names([all_duties_met_holds_bound, a_duty_not_met_holds_bound, duties_unresolved_holds_bound, input_problems_hold_bound, duty_met_holds_bound, duty_not_met_holds_bound, duty_referral_holds_bound, by_default_cut_holds_bound, every_duty_refers_on_the_empty_profile, accountability_principles_hold_bound, arrangement_missing_holds_bound, content_requirements_met_holds_bound, crisp_unsure_is_wrong_type_bound, unbound_attestation_is_wrong_type_bound, well_formed_profile_has_no_problem_bound]).
cp_test_fail_names([every_other_bound_status_is_rejected, duty_not_met_is_rejected_when_met, the_other_topic_list_is_rejected, arrangement_in_place_is_rejected_when_missing, content_not_met_is_rejected_when_met, well_formed_profile_is_not_reported]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
