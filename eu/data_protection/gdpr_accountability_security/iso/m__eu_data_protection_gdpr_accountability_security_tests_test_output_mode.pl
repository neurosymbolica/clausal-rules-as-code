% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_accountability_security_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_accountability_security_gdpr_accountability_security, [decide_gdpr_accountability_security/2, gdpr_accountability_security_status/2, duty_status/5, non_binding_items/3, joint_controller_arrangement/3, joint_controller_arrangement_content/4]).
:- use_module(m__eu_data_protection_gdpr_accountability_security_fixtures, [gdpr_accountability_security_profile_for/2]).
:- use_module(m__eu_data_protection_gdpr_accountability_security_kernel, [gdpr_accountability_security_input_problems/2]).

false_statement(attested(false, attestation(data_protection_officer, attested_moment, statement_supplied, none))).

true_statement(attested(true, attestation(data_protection_officer, attested_moment, statement_supplied, none))).

test(the_baseline_profile_yields_exactly_one_status) :-
    gdpr_accountability_security_profile_for(all_duties_attested_true, Profile),
    findall(Status, gdpr_accountability_security_status(Profile, Status), Statuses),
    Statuses == [all_duties_met].
test(the_verdict_carries_every_duty_citation) :-
    gdpr_accountability_security_profile_for(all_duties_attested_true, Profile),
    findall(Citations, decide_gdpr_accountability_security(Profile, gdpr_accountability_security_verdict(all_duties_met, Citations)), [Citations]),
    length(Citations, 8),
    member(cite(eu_reg_2016_679_art_32_2), Citations).
test(an_input_problem_verdict_has_no_citation) :-
    findall(Verdict, decide_gdpr_accountability_security(not_a_profile, Verdict), Verdicts),
    Verdicts == [gdpr_accountability_security_verdict(input_problems([wrong_type(profile)]), [])].
test(each_duty_answers_once_on_the_empty_profile) :-
    findall(Duty - Result, (member(Duty, [accountability, controller_measures, data_protection_policies, data_protection_by_design, data_protection_by_default, security_of_processing, processing_on_instructions]), duty_status([], Duty, Result, _, _)), Answers),
    length(Answers, 7).
test(processing_on_instructions_referral_is_read_out) :-
    findall(Result - Basis - Citations, duty_status([], processing_on_instructions, Result, Basis, Citations), Answers),
    Answers == [needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_32_4), cite(processing_instructions_statement)), [resolution(cite(processing_instructions_statement), not_attempted), inputs_relied_on([authorised_persons_process_only_on_instructions - absent])]) - [] - []].
test(the_first_false_cut_key_is_read_out_alone) :-
    gdpr_accountability_security_profile_for(by_default_two_cut_keys_false, Profile),
    false_statement(Statement),
    findall(Result - Basis - Citations, duty_status(Profile, data_protection_by_default, Result, Basis, Citations), Answers),
    Answers == [not_met - [outside_fact(by_default_extent_of_processing_limited_to_necessary, Statement)] - [cite(eu_reg_2016_679_art_25_2)]].
test(true_cut_keys_leave_the_overall_statement_to_decide) :-
    gdpr_accountability_security_profile_for(by_default_all_cut_keys_true, Profile),
    true_statement(Statement),
    findall(Result - Basis - Citations, duty_status(Profile, data_protection_by_default, Result, Basis, Citations), Answers),
    Answers == [met - [outside_fact(by_default_only_necessary_data_processed, Statement)] - [cite(eu_reg_2016_679_art_25_2)]].
test(input_problems_are_read_out_by_duty_status) :-
    gdpr_accountability_security_profile_for(duplicate_key_profile, Profile),
    findall(Result - Basis - Citations, duty_status(Profile, accountability, Result, Basis, Citations), Answers),
    Answers == [input_problems([duplicate_key(arrangement_between_controllers_exists)]) - [] - []].
test(security_measures_are_one_solution) :-
    findall(Items, non_binding_items([], security_measures, Items), Answers),
    Answers == [[non_binding_item(pseudonymisation_and_encryption, cite(eu_reg_2016_679_art_32_1_a)), non_binding_item(confidentiality_integrity_availability_resilience, cite(eu_reg_2016_679_art_32_1_b)), non_binding_item(restore_availability_and_access, cite(eu_reg_2016_679_art_32_1_c)), non_binding_item(regular_testing_assessing_evaluating, cite(eu_reg_2016_679_art_32_1_d))]].
test(non_binding_items_read_out_input_problems_alone) :-
    findall(Items, non_binding_items(not_a_profile, accountability_principles, Items), Answers),
    Answers == [input_problems([wrong_type(profile)])].
test(arrangement_in_place_is_read_out) :-
    gdpr_accountability_security_profile_for(joint_controllers_arrangement_in_place, Profile),
    findall(Result - Citations, joint_controller_arrangement(Profile, Result, Citations), Answers),
    Answers == [arrangement_in_place - [cite(eu_reg_2016_679_art_26_1)]].
test(law_sets_responsibilities_is_read_out) :-
    gdpr_accountability_security_profile_for(joint_controllers_law_sets_responsibilities, Profile),
    findall(Result - Citations, joint_controller_arrangement(Profile, Result, Citations), Answers),
    Answers == [arrangement_not_required - [cite(eu_reg_2016_679_art_26_1)]].
test(not_joint_controllers_is_read_out) :-
    gdpr_accountability_security_profile_for(not_joint_controllers, Profile),
    findall(Result - Citations, joint_controller_arrangement(Profile, Result, Citations), Answers),
    Answers == [not_joint_controllers - [cite(eu_reg_2016_679_art_26_1)]].
test(unsure_with_law_absent_names_the_law_key) :-
    gdpr_accountability_security_profile_for(joint_controllers_unsure_law_absent, Profile),
    findall(Result - Citations, joint_controller_arrangement(Profile, Result, Citations), Answers),
    Answers == [indeterminate([responsibilities_set_by_union_or_member_state_law]) - []].
test(unsure_with_all_facts_goes_to_a_lawyer) :-
    gdpr_accountability_security_profile_for(joint_controllers_unsure_with_all_facts, Profile),
    findall(Result - Citations, joint_controller_arrangement(Profile, Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(controllers_jointly_determine_purposes_and_means, cite(eu_reg_2016_679_art_26_1)), [inputs_relied_on([controllers_jointly_determine_purposes_and_means - unsure])]) - []].
test(essence_false_is_read_out_with_empty_basis) :-
    gdpr_accountability_security_profile_for(arrangement_content_essence_false, Profile),
    findall(Result - Basis - Citations, joint_controller_arrangement_content(Profile, Result, Basis, Citations), Answers),
    Answers == [content_requirements_not_met - [] - [cite(eu_reg_2016_679_art_26_2)]].
test(roles_false_is_read_out_with_the_statement) :-
    gdpr_accountability_security_profile_for(arrangement_content_roles_false, Profile),
    false_statement(Statement),
    findall(Result - Basis - Citations, joint_controller_arrangement_content(Profile, Result, Basis, Citations), Answers),
    Answers == [content_requirements_not_met - [outside_fact(arrangement_reflects_roles_and_relationships, Statement)] - [cite(eu_reg_2016_679_art_26_2)]].
test(roles_absent_is_read_out_as_a_referral) :-
    gdpr_accountability_security_profile_for(arrangement_content_roles_absent, Profile),
    findall(Result - Basis - Citations, joint_controller_arrangement_content(Profile, Result, Basis, Citations), Answers),
    Answers == [needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_26_2), cite(arrangement_roles_statement)), [resolution(cite(arrangement_roles_statement), not_attempted), inputs_relied_on([arrangement_reflects_roles_and_relationships - absent])]) - [] - []].
test(essence_absent_on_the_empty_profile_is_indeterminate) :-
    findall(Result - Basis - Citations, joint_controller_arrangement_content([], Result, Basis, Citations), Answers),
    Answers == [indeterminate([essence_of_arrangement_made_available]) - [] - []].
test(an_unbound_profile_is_not_an_attribute_list) :-
    findall(Problems, gdpr_accountability_security_input_problems(_, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_partial_list_is_not_an_attribute_list) :-
    findall(Problems, gdpr_accountability_security_input_problems([attribute(essence_of_arrangement_made_available, true)|_], Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_foreign_element_is_not_an_attribute_list) :-
    findall(Problems, gdpr_accountability_security_input_problems([attribute(essence_of_arrangement_made_available, true), stray_element], Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_number_key_is_an_unknown_key) :-
    findall(Problems, gdpr_accountability_security_input_problems([attribute(42, true)], Problems), Answers),
    Answers == [[unknown_key(42)]].
test(an_unbound_key_is_an_unknown_key_as_given) :-
    gdpr_accountability_security_input_problems([attribute(Key, true)], Problems),
    Problems == [unknown_key(Key)].
test(a_duplicate_key_is_never_also_wrong_type) :-
    findall(Problems, gdpr_accountability_security_input_problems([attribute(arrangement_between_controllers_exists, true), attribute(arrangement_between_controllers_exists, banana)], Problems), Answers),
    Answers == [[duplicate_key(arrangement_between_controllers_exists)]].
test(problems_follow_the_contract_key_order_then_unknown_keys) :-
    findall(Problems, gdpr_accountability_security_input_problems([attribute(surprise_entry, 1), attribute(essence_of_arrangement_made_available, unsure), attribute(accountability_demonstrated, yes), attribute(surprise_entry, 2)], Problems), Answers),
    Answers == [[wrong_type(accountability_demonstrated), wrong_type(essence_of_arrangement_made_available), unknown_key(surprise_entry)]].
test(any_ground_evidence_is_accepted) :-
    findall(Problems, gdpr_accountability_security_input_problems([attribute(accountability_demonstrated, attested(true, attestation(someone, sometime, because, other_evidence(kind))))], Problems), Answers),
    Answers == [[]].

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_every_duty_citation, an_input_problem_verdict_has_no_citation, each_duty_answers_once_on_the_empty_profile, processing_on_instructions_referral_is_read_out, the_first_false_cut_key_is_read_out_alone, true_cut_keys_leave_the_overall_statement_to_decide, input_problems_are_read_out_by_duty_status, security_measures_are_one_solution, non_binding_items_read_out_input_problems_alone, arrangement_in_place_is_read_out, law_sets_responsibilities_is_read_out, not_joint_controllers_is_read_out, unsure_with_law_absent_names_the_law_key, unsure_with_all_facts_goes_to_a_lawyer, essence_false_is_read_out_with_empty_basis, roles_false_is_read_out_with_the_statement, roles_absent_is_read_out_as_a_referral, essence_absent_on_the_empty_profile_is_indeterminate, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, a_foreign_element_is_not_an_attribute_list, a_number_key_is_an_unknown_key, an_unbound_key_is_an_unknown_key_as_given, a_duplicate_key_is_never_also_wrong_type, problems_follow_the_contract_key_order_then_unknown_keys, any_ground_evidence_is_accepted]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
