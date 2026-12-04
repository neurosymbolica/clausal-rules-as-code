% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_accountability_security_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_data_protection_gdpr_accountability_security_gdpr_accountability_security, [decide_gdpr_accountability_security/2, gdpr_accountability_security_status/2, gdpr_accountability_security_checklist/2, gdpr_accountability_security_decision_resolvable/1, gdpr_accountability_security_status_values/1, duty_status/5, non_binding_items/3, joint_controller_arrangement/3, joint_controller_arrangement_content/4]).
:- use_module(m__eu_data_protection_gdpr_accountability_security_fixtures, [gdpr_accountability_security_subject/1, gdpr_accountability_security_profile_for/2, gdpr_accountability_security_assess/2]).
:- use_module(m__eu_data_protection_gdpr_accountability_security_kernel, [gdpr_accountability_security_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_accountability_security_queries, [gdpr_accountability_security_what_if/4]).

expected_status(all_duties_attested_true, all_duties_met).
expected_status(security_statement_false, a_duty_not_met).
expected_status(accountability_statement_absent, duties_unresolved).
expected_status(by_default_all_cut_keys_true, all_duties_met).
expected_status(by_default_amount_aspect_false, a_duty_not_met).
expected_status(by_default_crisp_accessibility_false, a_duty_not_met).
expected_status(by_default_two_cut_keys_false, a_duty_not_met).
expected_status(by_default_aspects_true_overall_absent, duties_unresolved).
expected_status(joint_controllers_arrangement_in_place, duties_unresolved).
expected_status(joint_controllers_arrangement_missing, duties_unresolved).
expected_status(joint_controllers_law_sets_responsibilities, duties_unresolved).
expected_status(not_joint_controllers, duties_unresolved).
expected_status(joint_controllers_unsure_with_all_facts, duties_unresolved).
expected_status(joint_controllers_unsure_law_absent, duties_unresolved).
expected_status(arrangement_content_met, duties_unresolved).
expected_status(arrangement_content_essence_false, duties_unresolved).
expected_status(arrangement_content_roles_absent, duties_unresolved).
expected_status(arrangement_content_roles_false, duties_unresolved).
expected_status(empty_profile, duties_unresolved).
expected_status(unknown_key_profile, input_problems([unknown_key(surprise_entry)])).
expected_status(duplicate_key_profile, input_problems([duplicate_key(arrangement_between_controllers_exists)])).
expected_status(unbound_attestation_part, input_problems([wrong_type(accountability_demonstrated)])).
expected_status(crisp_key_given_unsure, input_problems([wrong_type(essence_of_arrangement_made_available)])).

subject_has_expected_status(Subject) :-
    expected_status(Subject, Expected),
    findall(Status, (gdpr_accountability_security_profile_for(Subject, Profile), gdpr_accountability_security_status(Profile, Status)), Statuses),
    Statuses == [Expected].

status_of(Subject, Status) :-
    gdpr_accountability_security_profile_for(Subject, Profile),
    gdpr_accountability_security_status(Profile, Status).

profile_of(Subject, Profile) :-
    gdpr_accountability_security_profile_for(Subject, Profile).

cited_item(item(_, _, [cite(_)|_])).

test(every_subject_has_an_expected_status_row) :-
    findall(Subject, gdpr_accountability_security_subject(Subject), Subjects),
    findall(Subject, expected_status(Subject, _), ExpectedSubjects),
    clausal_msort(Subjects, SortedSubjects),
    clausal_msort(ExpectedSubjects, SortedSubjects).
test(every_subject_resolves_once_to_its_expected_status) :-
    findall(Subject, gdpr_accountability_security_subject(Subject), Subjects),
    maplist(subject_has_expected_status, Subjects).
test(every_subject_is_resolvable) :-
    findall(Subject, gdpr_accountability_security_subject(Subject), Subjects),
    maplist(profile_of, Subjects, Profiles),
    maplist(gdpr_accountability_security_decision_resolvable, Profiles).
test(status_values_table_lists_the_three_labels) :-
    gdpr_accountability_security_status_values(StatusValues),
    StatusValues == [all_duties_met, duties_unresolved, a_duty_not_met].
test(all_duties_attested_true_is_all_duties_met) :-
    status_of(all_duties_attested_true, all_duties_met).
test(security_statement_false_is_a_duty_not_met) :-
    status_of(security_statement_false, a_duty_not_met).
test(accountability_statement_absent_is_duties_unresolved) :-
    status_of(accountability_statement_absent, duties_unresolved).
test(true_cut_keys_leave_all_duties_met) :-
    status_of(by_default_all_cut_keys_true, all_duties_met).
test(false_amount_aspect_is_a_duty_not_met) :-
    status_of(by_default_amount_aspect_false, a_duty_not_met).
test(false_crisp_accessibility_is_a_duty_not_met) :-
    status_of(by_default_crisp_accessibility_false, a_duty_not_met).
test(true_aspects_without_overall_statement_are_unresolved) :-
    status_of(by_default_aspects_true_overall_absent, duties_unresolved).
test(empty_profile_is_duties_unresolved) :-
    status_of(empty_profile, duties_unresolved).
test(unknown_key_profile_reports_input_problems) :-
    status_of(unknown_key_profile, input_problems([unknown_key(surprise_entry)])).
test(decide_carries_the_citations_of_every_duty) :-
    gdpr_accountability_security_assess(all_duties_attested_true, gdpr_accountability_security_verdict(all_duties_met, Citations)),
    Citations == [cite(eu_reg_2016_679_art_24_1), cite(eu_reg_2016_679_art_24_2), cite(eu_reg_2016_679_art_25_1), cite(eu_reg_2016_679_art_25_2), cite(eu_reg_2016_679_art_32_1), cite(eu_reg_2016_679_art_32_2), cite(eu_reg_2016_679_art_32_4), cite(eu_reg_2016_679_art_5_2)].
test(decide_on_input_problems_has_no_citations) :-
    gdpr_accountability_security_assess(duplicate_key_profile, gdpr_accountability_security_verdict(input_problems([duplicate_key(arrangement_between_controllers_exists)]), [])).
test(checklist_has_seven_cited_items) :-
    profile_of(all_duties_attested_true, Profile),
    gdpr_accountability_security_checklist(Profile, Items),
    length(Items, 7),
    maplist(cited_item, Items).
test(checklist_marks_the_false_security_statement_unmet) :-
    profile_of(security_statement_false, Profile),
    gdpr_accountability_security_checklist(Profile, Items),
    member(item(security_of_processing, unmet(_), [cite(eu_reg_2016_679_art_32_1), cite(eu_reg_2016_679_art_32_2)]), Items).
test(checklist_marks_the_true_security_statement_met) :-
    profile_of(all_duties_attested_true, Profile),
    gdpr_accountability_security_checklist(Profile, Items),
    member(item(security_of_processing, met, [cite(eu_reg_2016_679_art_32_1), cite(eu_reg_2016_679_art_32_2)]), Items).
test(checklist_names_the_absent_accountability_statement) :-
    profile_of(accountability_statement_absent, Profile),
    gdpr_accountability_security_checklist(Profile, Items),
    member(item(accountability, unknown([accountability_demonstrated]), [cite(eu_reg_2016_679_art_5_2)]), Items).
test(checklist_is_empty_on_input_problems) :-
    profile_of(unbound_attestation_part, Profile),
    gdpr_accountability_security_checklist(Profile, []).
test(accountability_true_statement_is_met_with_basis) :-
    profile_of(all_duties_attested_true, Profile),
    member(attribute(accountability_demonstrated, Statement), Profile),
    findall(Result - Basis - Citations, duty_status(Profile, accountability, Result, Basis, Citations), Answers),
    Answers == [met - [outside_fact(accountability_demonstrated, Statement)] - [cite(eu_reg_2016_679_art_5_2)]].
test(absent_accountability_statement_refers) :-
    profile_of(accountability_statement_absent, Profile),
    findall(Result - Basis - Citations, duty_status(Profile, accountability, Result, Basis, Citations), Answers),
    Answers == [needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_5_2), cite(controller_compliance_demonstration)), [resolution(cite(controller_compliance_demonstration), not_attempted), inputs_relied_on([accountability_demonstrated - absent])]) - [] - []].
test(false_security_statement_is_not_met_with_both_citations) :-
    profile_of(security_statement_false, Profile),
    member(attribute(security_level_appropriate_to_risk, Statement), Profile),
    findall(Result - Basis - Citations, duty_status(Profile, security_of_processing, Result, Basis, Citations), Answers),
    Answers == [not_met - [outside_fact(security_level_appropriate_to_risk, Statement)] - [cite(eu_reg_2016_679_art_32_1), cite(eu_reg_2016_679_art_32_2)]].
test(true_cut_keys_leave_by_default_met) :-
    profile_of(by_default_all_cut_keys_true, Profile),
    member(attribute(by_default_only_necessary_data_processed, Statement), Profile),
    findall(Result - Basis - Citations, duty_status(Profile, data_protection_by_default, Result, Basis, Citations), Answers),
    Answers == [met - [outside_fact(by_default_only_necessary_data_processed, Statement)] - [cite(eu_reg_2016_679_art_25_2)]].
test(false_amount_aspect_decides_by_default) :-
    profile_of(by_default_amount_aspect_false, Profile),
    member(attribute(by_default_amount_collected_limited_to_necessary, Statement), Profile),
    findall(Result - Basis - Citations, duty_status(Profile, data_protection_by_default, Result, Basis, Citations), Answers),
    Answers == [not_met - [outside_fact(by_default_amount_collected_limited_to_necessary, Statement)] - [cite(eu_reg_2016_679_art_25_2)]].
test(false_crisp_accessibility_cuts_with_empty_basis) :-
    profile_of(by_default_crisp_accessibility_false, Profile),
    findall(Result - Basis - Citations, duty_status(Profile, data_protection_by_default, Result, Basis, Citations), Answers),
    Answers == [not_met - [] - [cite(eu_reg_2016_679_art_25_2)]].
test(first_false_cut_key_in_root_order_decides) :-
    profile_of(by_default_two_cut_keys_false, Profile),
    member(attribute(by_default_extent_of_processing_limited_to_necessary, Statement), Profile),
    findall(Basis, duty_status(Profile, data_protection_by_default, _, Basis, _), Bases),
    Bases == [[outside_fact(by_default_extent_of_processing_limited_to_necessary, Statement)]].
test(true_aspects_without_overall_statement_refer) :-
    profile_of(by_default_aspects_true_overall_absent, Profile),
    findall(Result - Basis - Citations, duty_status(Profile, data_protection_by_default, Result, Basis, Citations), Answers),
    Answers == [needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_25_2), cite(by_default_necessity_statement)), [resolution(cite(by_default_necessity_statement), not_attempted), inputs_relied_on([by_default_only_necessary_data_processed - absent])]) - [] - []].
test(a_false_cut_key_does_not_reach_another_duty) :-
    profile_of(by_default_amount_aspect_false, Profile),
    duty_status(Profile, data_protection_by_design, met, _, [cite(eu_reg_2016_679_art_25_1)]).
test(a_listed_duty_answers_the_well_formed_profile) :-
    profile_of(all_duties_attested_true, Profile),
    duty_status(Profile, processing_on_instructions, met, _, [cite(eu_reg_2016_679_art_32_4)]).
test(input_problems_come_before_the_duty_is_read) :-
    profile_of(unbound_attestation_part, Profile),
    findall(Result - Basis - Citations, duty_status(Profile, unknown_duty_name, Result, Basis, Citations), Answers),
    Answers == [input_problems([wrong_type(accountability_demonstrated)]) - [] - []].
test(the_provenance_item_destructures) :-
    Item = provenance(host_system, attested_moment),
    Item = provenance(Source, Moment),
    Source == host_system,
    Moment == attested_moment.
test(document_evidence_is_accepted_and_copied_into_basis) :-
    Statement = attested(true, attestation(data_protection_officer, attested_moment, statement_supplied, document(upload_identifier, content_digest))),
    findall(Result - Basis - Citations, duty_status([attribute(accountability_demonstrated, Statement)], accountability, Result, Basis, Citations), Answers),
    Answers == [met - [outside_fact(accountability_demonstrated, Statement)] - [cite(eu_reg_2016_679_art_5_2)]].
test(document_evidence_with_an_unbound_part_is_wrong_type) :-
    gdpr_accountability_security_input_problems([attribute(accountability_demonstrated, attested(false, attestation(data_protection_officer, attested_moment, statement_supplied, document(upload_identifier, _))))], [wrong_type(accountability_demonstrated)]).
test(accountability_principles_are_one_fixed_list) :-
    profile_of(empty_profile, Profile),
    findall(Items, non_binding_items(Profile, accountability_principles, Items), Answers),
    Answers == [[non_binding_item(lawfulness_fairness_transparency, cite(eu_reg_2016_679_art_5_1_a)), non_binding_item(purpose_limitation, cite(eu_reg_2016_679_art_5_1_b)), non_binding_item(data_minimisation, cite(eu_reg_2016_679_art_5_1_c)), non_binding_item(accuracy, cite(eu_reg_2016_679_art_5_1_d)), non_binding_item(storage_limitation, cite(eu_reg_2016_679_art_5_1_e)), non_binding_item(integrity_and_confidentiality, cite(eu_reg_2016_679_art_5_1_f))]].
test(security_measures_are_the_same_for_every_well_formed_profile) :-
    profile_of(empty_profile, EmptyProfile),
    profile_of(security_statement_false, OtherProfile),
    non_binding_items(EmptyProfile, security_measures, EmptyItems),
    non_binding_items(OtherProfile, security_measures, OtherItems),
    EmptyItems == OtherItems,
    EmptyItems == [non_binding_item(pseudonymisation_and_encryption, cite(eu_reg_2016_679_art_32_1_a)), non_binding_item(confidentiality_integrity_availability_resilience, cite(eu_reg_2016_679_art_32_1_b)), non_binding_item(restore_availability_and_access, cite(eu_reg_2016_679_art_32_1_c)), non_binding_item(regular_testing_assessing_evaluating, cite(eu_reg_2016_679_art_32_1_d))].
test(non_binding_items_report_input_problems_alone) :-
    profile_of(unknown_key_profile, Profile),
    findall(Items, non_binding_items(Profile, security_measures, Items), Answers),
    Answers == [input_problems([unknown_key(surprise_entry)])].
test(arrangement_in_place) :-
    profile_of(joint_controllers_arrangement_in_place, Profile),
    findall(Result - Citations, joint_controller_arrangement(Profile, Result, Citations), Answers),
    Answers == [arrangement_in_place - [cite(eu_reg_2016_679_art_26_1)]].
test(arrangement_missing) :-
    profile_of(joint_controllers_arrangement_missing, Profile),
    findall(Result - Citations, joint_controller_arrangement(Profile, Result, Citations), Answers),
    Answers == [arrangement_missing - [cite(eu_reg_2016_679_art_26_1)]].
test(law_sets_responsibilities) :-
    profile_of(joint_controllers_law_sets_responsibilities, Profile),
    findall(Result - Citations, joint_controller_arrangement(Profile, Result, Citations), Answers),
    Answers == [arrangement_not_required - [cite(eu_reg_2016_679_art_26_1)]].
test(not_joint_controllers) :-
    profile_of(not_joint_controllers, Profile),
    findall(Result - Citations, joint_controller_arrangement(Profile, Result, Citations), Answers),
    Answers == [not_joint_controllers - [cite(eu_reg_2016_679_art_26_1)]].
test(unsure_judgement_with_all_facts_goes_to_a_lawyer) :-
    profile_of(joint_controllers_unsure_with_all_facts, Profile),
    findall(Result - Citations, joint_controller_arrangement(Profile, Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(controllers_jointly_determine_purposes_and_means, cite(eu_reg_2016_679_art_26_1)), [inputs_relied_on([controllers_jointly_determine_purposes_and_means - unsure])]) - []].
test(unsure_judgement_names_the_missing_law_key_first) :-
    profile_of(joint_controllers_unsure_law_absent, Profile),
    findall(Result - Citations, joint_controller_arrangement(Profile, Result, Citations), Answers),
    Answers == [indeterminate([responsibilities_set_by_union_or_member_state_law]) - []].
test(absent_judgement_is_indeterminate) :-
    profile_of(empty_profile, Profile),
    joint_controller_arrangement(Profile, indeterminate([controllers_jointly_determine_purposes_and_means]), []).
test(joint_arrangement_reports_duplicate_keys) :-
    profile_of(duplicate_key_profile, Profile),
    joint_controller_arrangement(Profile, input_problems([duplicate_key(arrangement_between_controllers_exists)]), []).
test(content_requirements_met) :-
    profile_of(arrangement_content_met, Profile),
    member(attribute(arrangement_reflects_roles_and_relationships, Statement), Profile),
    findall(Result - Basis - Citations, joint_controller_arrangement_content(Profile, Result, Basis, Citations), Answers),
    Answers == [content_requirements_met - [outside_fact(arrangement_reflects_roles_and_relationships, Statement)] - [cite(eu_reg_2016_679_art_26_2)]].
test(essence_false_decides_without_reading_roles) :-
    profile_of(arrangement_content_essence_false, Profile),
    findall(Result - Basis - Citations, joint_controller_arrangement_content(Profile, Result, Basis, Citations), Answers),
    Answers == [content_requirements_not_met - [] - [cite(eu_reg_2016_679_art_26_2)]].
test(roles_false_is_not_met_with_basis) :-
    profile_of(arrangement_content_roles_false, Profile),
    member(attribute(arrangement_reflects_roles_and_relationships, Statement), Profile),
    joint_controller_arrangement_content(Profile, content_requirements_not_met, [outside_fact(arrangement_reflects_roles_and_relationships, Statement)], [cite(eu_reg_2016_679_art_26_2)]).
test(roles_absent_refers) :-
    profile_of(arrangement_content_roles_absent, Profile),
    findall(Result - Basis - Citations, joint_controller_arrangement_content(Profile, Result, Basis, Citations), Answers),
    Answers == [needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_26_2), cite(arrangement_roles_statement)), [resolution(cite(arrangement_roles_statement), not_attempted), inputs_relied_on([arrangement_reflects_roles_and_relationships - absent])]) - [] - []].
test(essence_absent_is_indeterminate) :-
    profile_of(empty_profile, Profile),
    joint_controller_arrangement_content(Profile, indeterminate([essence_of_arrangement_made_available]), [], []).
test(well_formed_fixture_has_no_problems) :-
    profile_of(by_default_all_cut_keys_true, Profile),
    gdpr_accountability_security_input_problems(Profile, []).
test(crisp_key_given_unsure_is_wrong_type) :-
    profile_of(crisp_key_given_unsure, Profile),
    findall(Problems, gdpr_accountability_security_input_problems(Profile, Problems), Answers),
    Answers == [[wrong_type(essence_of_arrangement_made_available)]].
test(unbound_attestation_part_is_wrong_type) :-
    profile_of(unbound_attestation_part, Profile),
    gdpr_accountability_security_input_problems(Profile, [wrong_type(accountability_demonstrated)]).
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    gdpr_accountability_security_input_problems(not_a_profile, [wrong_type(profile)]).
test(a_partial_list_is_wrong_type_profile) :-
    gdpr_accountability_security_input_problems([attribute(essence_of_arrangement_made_available, true)|_], [wrong_type(profile)]).
test(an_unbound_profile_is_wrong_type_profile) :-
    gdpr_accountability_security_input_problems(_, [wrong_type(profile)]).
test(what_if_a_false_security_statement_flips_to_not_met) :-
    profile_of(security_statement_false, FalseProfile),
    member(attribute(security_level_appropriate_to_risk, FalseStatement), FalseProfile),
    profile_of(all_duties_attested_true, Profile),
    findall(Status, gdpr_accountability_security_what_if(Profile, security_level_appropriate_to_risk, FalseStatement, Status), Statuses),
    Statuses == [a_duty_not_met].
test(what_if_a_true_security_statement_restores_all_met) :-
    profile_of(all_duties_attested_true, TrueProfile),
    member(attribute(security_level_appropriate_to_risk, TrueStatement), TrueProfile),
    profile_of(security_statement_false, Profile),
    gdpr_accountability_security_what_if(Profile, security_level_appropriate_to_risk, TrueStatement, all_duties_met).
test(what_if_an_unrelated_key_keeps_all_met) :-
    profile_of(all_duties_attested_true, Profile),
    gdpr_accountability_security_what_if(Profile, essence_of_arrangement_made_available, true, all_duties_met).
test(what_if_on_a_non_list_reports_the_profile_problem) :-
    gdpr_accountability_security_what_if(not_a_profile, essence_of_arrangement_made_available, true, input_problems([wrong_type(profile)])).

test(all_duties_attested_true_is_not_a_duty_not_met, fail) :-
    status_of(all_duties_attested_true, a_duty_not_met).
test(security_statement_false_is_not_all_duties_met, fail) :-
    status_of(security_statement_false, all_duties_met).
test(accountability_statement_absent_is_not_all_duties_met, fail) :-
    status_of(accountability_statement_absent, all_duties_met).
test(true_aspects_without_overall_statement_are_not_all_met, fail) :-
    status_of(by_default_aspects_true_overall_absent, all_duties_met).
test(unknown_key_profile_is_not_unresolved, fail) :-
    status_of(unknown_key_profile, duties_unresolved).
test(an_unknown_duty_gives_no_answer, fail) :-
    profile_of(all_duties_attested_true, Profile),
    duty_status(Profile, unknown_duty_name, _, _, _).
test(an_unknown_topic_gives_no_answer, fail) :-
    profile_of(empty_profile, Profile),
    non_binding_items(Profile, unknown_topic_name, _).
test(arrangement_missing_is_not_in_place, fail) :-
    profile_of(joint_controllers_arrangement_missing, Profile),
    joint_controller_arrangement(Profile, arrangement_in_place, _).
test(roles_false_is_not_met_content, fail) :-
    profile_of(arrangement_content_roles_false, Profile),
    joint_controller_arrangement_content(Profile, content_requirements_met, _, _).
test(what_if_a_cut_key_false_is_not_all_met, fail) :-
    profile_of(all_duties_attested_true, Profile),
    gdpr_accountability_security_what_if(Profile, by_default_not_accessible_to_indefinite_number_without_intervention, false, all_duties_met).

cp_test_names([every_subject_has_an_expected_status_row, every_subject_resolves_once_to_its_expected_status, every_subject_is_resolvable, status_values_table_lists_the_three_labels, all_duties_attested_true_is_all_duties_met, security_statement_false_is_a_duty_not_met, accountability_statement_absent_is_duties_unresolved, true_cut_keys_leave_all_duties_met, false_amount_aspect_is_a_duty_not_met, false_crisp_accessibility_is_a_duty_not_met, true_aspects_without_overall_statement_are_unresolved, empty_profile_is_duties_unresolved, unknown_key_profile_reports_input_problems, decide_carries_the_citations_of_every_duty, decide_on_input_problems_has_no_citations, checklist_has_seven_cited_items, checklist_marks_the_false_security_statement_unmet, checklist_marks_the_true_security_statement_met, checklist_names_the_absent_accountability_statement, checklist_is_empty_on_input_problems, accountability_true_statement_is_met_with_basis, absent_accountability_statement_refers, false_security_statement_is_not_met_with_both_citations, true_cut_keys_leave_by_default_met, false_amount_aspect_decides_by_default, false_crisp_accessibility_cuts_with_empty_basis, first_false_cut_key_in_root_order_decides, true_aspects_without_overall_statement_refer, a_false_cut_key_does_not_reach_another_duty, a_listed_duty_answers_the_well_formed_profile, input_problems_come_before_the_duty_is_read, the_provenance_item_destructures, document_evidence_is_accepted_and_copied_into_basis, document_evidence_with_an_unbound_part_is_wrong_type, accountability_principles_are_one_fixed_list, security_measures_are_the_same_for_every_well_formed_profile, non_binding_items_report_input_problems_alone, arrangement_in_place, arrangement_missing, law_sets_responsibilities, not_joint_controllers, unsure_judgement_with_all_facts_goes_to_a_lawyer, unsure_judgement_names_the_missing_law_key_first, absent_judgement_is_indeterminate, joint_arrangement_reports_duplicate_keys, content_requirements_met, essence_false_decides_without_reading_roles, roles_false_is_not_met_with_basis, roles_absent_refers, essence_absent_is_indeterminate, well_formed_fixture_has_no_problems, crisp_key_given_unsure_is_wrong_type, unbound_attestation_part_is_wrong_type, a_term_that_is_not_a_list_is_wrong_type_profile, a_partial_list_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, what_if_a_false_security_statement_flips_to_not_met, what_if_a_true_security_statement_restores_all_met, what_if_an_unrelated_key_keeps_all_met, what_if_on_a_non_list_reports_the_profile_problem]).
cp_test_fail_names([all_duties_attested_true_is_not_a_duty_not_met, security_statement_false_is_not_all_duties_met, accountability_statement_absent_is_not_all_duties_met, true_aspects_without_overall_statement_are_not_all_met, unknown_key_profile_is_not_unresolved, an_unknown_duty_gives_no_answer, an_unknown_topic_gives_no_answer, arrangement_missing_is_not_in_place, roles_false_is_not_met_content, what_if_a_cut_key_false_is_not_all_met]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
