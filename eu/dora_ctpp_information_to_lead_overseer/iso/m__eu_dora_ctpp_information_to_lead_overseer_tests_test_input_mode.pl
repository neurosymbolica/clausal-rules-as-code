% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_information_to_lead_overseer_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_ctpp_information_to_lead_overseer_dora_ctpp_information_to_lead_overseer, [dora_ctpp_information_to_lead_overseer_status/2, document_content_requirement/4, document_content_items/3, template_information_category/3, application_information_scope/3, submission_duties/3, submission_compliance/4]).
:- use_module(m__eu_dora_ctpp_information_to_lead_overseer_kernel, [dora_ctpp_information_to_lead_overseer_input_problems/2]).
:- use_module(m__eu_dora_ctpp_information_to_lead_overseer_fixtures, [dora_ctpp_information_to_lead_overseer_profile_for/2]).

expected_status(template_all_met, compliant).
expected_status(template_off_annex, not_compliant).
expected_status(remediation_all_met, compliant).
expected_status(remediation_timeline_missing, indeterminate([consistent_with_timeline_set_by_lead_overseer])).
expected_status(request_language_unsure, needs_legal_review(open_textured(in_language_customary_in_international_finance, cite(eu_reg_2025_295_art_4_3)), [inputs_relied_on([provided_through_channel_indicated_in_request - true, provided_in_form_set_out_by_lead_overseer - true, follows_structure_indicated_in_request - true, relevant_information_clearly_located - true, in_language_customary_in_international_finance - unsure])])).
expected_status(request_language_true, compliant).
expected_status(final_channel_false_language_unsure, not_compliant).
expected_status(final_channel_true_language_unsure, needs_legal_review(open_textured(in_language_customary_in_international_finance, cite(eu_reg_2025_295_art_4_3)), [inputs_relied_on([provided_through_channel_indicated_in_request - true, provided_in_form_set_out_by_lead_overseer - true, follows_structure_indicated_in_request - true, relevant_information_clearly_located - true, in_language_customary_in_international_finance - unsure])])).
expected_status(interim_absent_before_unsure, indeterminate([provided_through_channel_indicated_in_request])).
expected_status(interim_channel_given_unsure, needs_legal_review(open_textured(relevant_information_clearly_located, cite(eu_reg_2025_295_art_4_2_b)), [inputs_relied_on([provided_through_channel_indicated_in_request - true, provided_in_form_set_out_by_lead_overseer - true, follows_structure_indicated_in_request - true, relevant_information_clearly_located - unsure, in_language_customary_in_international_finance - true])])).
expected_status(application_no_duty, no_submission_duty_in_this_regulation).
expected_status(application_bad_profile, input_problems([wrong_type(provided_through_channel_indicated_in_request)])).
expected_status(template_bad_profile, input_problems([wrong_type(provider_belongs_to_a_group)])).
expected_status(template_irrelevant_group_key, compliant).

bound_status_holds(Subject, Status) :-
    expected_status(Subject, Status),
    dora_ctpp_information_to_lead_overseer_profile_for(Subject, Request),
    dora_ctpp_information_to_lead_overseer_status(Request, Status).

test(every_subject_holds_with_its_status_bound) :-
    findall(Subject - Status, expected_status(Subject, Status), Expected),
    findall(Subject - Status, bound_status_holds(Subject, Status), Bound),
    Bound == Expected.
test(a_compliant_subject_with_compliant_bound) :-
    dora_ctpp_information_to_lead_overseer_profile_for(template_all_met, Request),
    dora_ctpp_information_to_lead_overseer_status(Request, compliant).
test(the_list_of_financial_entities_is_required_bound) :-
    document_content_requirement(designation_application, list_of_financial_entities_serviced, required, Citations),
    clausal_msort(Citations, Sorted),
    clausal_msort([cite(eu_reg_2025_295_art_1_1), cite(eu_reg_2025_295_art_1_1_h)], Sorted).
test(where_known_is_bound_as_where_available) :-
    document_content_requirement(designation_application, financial_entity_legal_entity_identification_code, required_where_available, _).
test(the_remediation_plan_bound_with_its_one_citation) :-
    document_content_requirement(remediation_plan_report, remediation_plan, required, [cite(eu_reg_2025_295_art_3_1)]).
test(the_final_report_list_bound) :-
    document_content_items(final_report, items([item(actions_taken_or_remedies_implemented, required_on_request), item(related_supporting_documents, required_on_request)]), _).
test(a_template_element_category_bound) :-
    template_information_category(template_date_of_submission, category(general_information), [cite(eu_reg_2025_295_art_5), cite(eu_reg_2025_295_annex)]).
test(the_group_scope_bound) :-
    application_information_scope([attribute(provider_belongs_to_a_group, true)], ict_services_of_the_group_as_a_whole, [cite(eu_reg_2025_295_art_1_1), cite(eu_reg_2025_295_art_1_2)]).
test(the_final_report_duties_bound) :-
    submission_duties(final_report, duties([use_dedicated_secure_electronic_channel_indicated_in_request, use_form_set_out_by_lead_overseer, follow_structure_indicated_in_information_request, clearly_locate_relevant_information, use_language_customary_in_international_finance]), _).
test(the_application_bound_whatever_the_profile_says) :-
    submission_compliance(designation_application, [attribute(provided_through_channel_indicated_in_request, false)], no_submission_duty_in_this_regulation, [cite(eu_reg_2025_295_art_4_1)]).
test(a_string_document_is_at_fault) :-
    findall(Result, document_content_items("designation_application", Result, _), Results),
    Results == [input_problems([wrong_type(document)])].
test(a_number_document_is_at_fault) :-
    submission_duties(7, Result, Citations),
    Result == input_problems([wrong_type(document)]),
    Citations == [].
test(a_compound_document_is_at_fault) :-
    submission_duties(document(final_report), input_problems([wrong_type(document)]), []).
test(both_unbound_arguments_are_at_fault_in_order) :-
    findall(Result - Citations, document_content_requirement(_, _, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(document), wrong_type(content_item)]) - []].
test(only_the_content_item_at_fault) :-
    document_content_requirement(final_report, final_report, Result, _),
    Result == input_problems([wrong_type(content_item)]).
test(a_qualifier_atom_is_not_a_content_item) :-
    template_information_category(required, input_problems([wrong_type(content_item)]), []).
test(a_duty_atom_is_not_a_content_item) :-
    template_information_category(use_annex_template, input_problems([wrong_type(content_item)]), []).
test(an_unbound_profile_for_compliance) :-
    findall(Result, submission_compliance(final_report, _, Result, _), Results),
    Results == [input_problems([wrong_type(profile)])].
test(profile_checked_for_the_application_too) :-
    submission_compliance(designation_application, [attribute(provider_belongs_to_a_group, unsure)], input_problems([wrong_type(provider_belongs_to_a_group)]), []).
test(a_bad_profile_for_the_scope) :-
    application_information_scope(not_a_list, input_problems([wrong_type(profile)]), []).
test(a_well_formed_profile_has_no_problem) :-
    dora_ctpp_information_to_lead_overseer_input_problems([attribute(relevant_information_clearly_located, unsure), attribute(provider_belongs_to_a_group, false)], Problems),
    Problems == [].
test(the_empty_profile_has_no_problem) :-
    dora_ctpp_information_to_lead_overseer_input_problems([], []).
test(an_atom_is_not_an_attribute_list) :-
    dora_ctpp_information_to_lead_overseer_input_problems(profile, [wrong_type(profile)]).
test(a_partial_list_is_not_an_attribute_list) :-
    dora_ctpp_information_to_lead_overseer_input_problems([attribute(provider_belongs_to_a_group, true)|_], Problems),
    Problems == [wrong_type(profile)].
test(a_foreign_element_is_not_an_attribute_list) :-
    dora_ctpp_information_to_lead_overseer_input_problems([attribute(provider_belongs_to_a_group, true), group], [wrong_type(profile)]).
test(unsure_is_wrong_type_for_a_fact_key) :-
    dora_ctpp_information_to_lead_overseer_input_problems([attribute(consistent_with_timeline_set_by_lead_overseer, unsure)], [wrong_type(consistent_with_timeline_set_by_lead_overseer)]).
test(a_number_is_wrong_type) :-
    dora_ctpp_information_to_lead_overseer_input_problems([attribute(provider_belongs_to_a_group, 1)], [wrong_type(provider_belongs_to_a_group)]).
test(an_unbound_value_is_wrong_type) :-
    dora_ctpp_information_to_lead_overseer_input_problems([attribute(relevant_information_clearly_located, _)], Problems),
    Problems == [wrong_type(relevant_information_clearly_located)].
test(an_unknown_key_value_is_not_checked) :-
    dora_ctpp_information_to_lead_overseer_input_problems([attribute(colour, 7)], [unknown_key(colour)]).
test(an_unbound_key_is_named_as_given) :-
    dora_ctpp_information_to_lead_overseer_input_problems([attribute(Key, true)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(two_distinct_variables_are_two_keys) :-
    dora_ctpp_information_to_lead_overseer_input_problems([attribute(FirstKey, true), attribute(SecondKey, true), attribute(FirstKey, false)], Problems),
    Problems = [unknown_key(FirstNamed), unknown_key(SecondNamed)],
    FirstNamed == FirstKey,
    SecondNamed == SecondKey.
test(a_duplicate_key_is_never_also_wrong_type) :-
    dora_ctpp_information_to_lead_overseer_input_problems([attribute(provider_belongs_to_a_group, maybe), attribute(provider_belongs_to_a_group, true)], [duplicate_key(provider_belongs_to_a_group)]).
test(problems_come_in_contract_order_then_unknown_keys) :-
    dora_ctpp_information_to_lead_overseer_input_problems([attribute(colour, red), attribute(provided_according_to_annex_template, maybe), attribute(provider_belongs_to_a_group, true), attribute(provider_belongs_to_a_group, false), attribute(colour, blue)], Problems),
    Problems == [duplicate_key(provider_belongs_to_a_group), wrong_type(provided_according_to_annex_template), unknown_key(colour)].
test(the_input_check_has_one_answer) :-
    findall(Problems, dora_ctpp_information_to_lead_overseer_input_problems(_, Problems), Answers),
    Answers == [[wrong_type(profile)]].

test(a_compliant_subject_with_not_compliant_bound, fail) :-
    dora_ctpp_information_to_lead_overseer_profile_for(template_all_met, Request),
    dora_ctpp_information_to_lead_overseer_status(Request, not_compliant).

cp_test_names([every_subject_holds_with_its_status_bound, a_compliant_subject_with_compliant_bound, the_list_of_financial_entities_is_required_bound, where_known_is_bound_as_where_available, the_remediation_plan_bound_with_its_one_citation, the_final_report_list_bound, a_template_element_category_bound, the_group_scope_bound, the_final_report_duties_bound, the_application_bound_whatever_the_profile_says, a_string_document_is_at_fault, a_number_document_is_at_fault, a_compound_document_is_at_fault, both_unbound_arguments_are_at_fault_in_order, only_the_content_item_at_fault, a_qualifier_atom_is_not_a_content_item, a_duty_atom_is_not_a_content_item, an_unbound_profile_for_compliance, profile_checked_for_the_application_too, a_bad_profile_for_the_scope, a_well_formed_profile_has_no_problem, the_empty_profile_has_no_problem, an_atom_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, a_foreign_element_is_not_an_attribute_list, unsure_is_wrong_type_for_a_fact_key, a_number_is_wrong_type, an_unbound_value_is_wrong_type, an_unknown_key_value_is_not_checked, an_unbound_key_is_named_as_given, two_distinct_variables_are_two_keys, a_duplicate_key_is_never_also_wrong_type, problems_come_in_contract_order_then_unknown_keys, the_input_check_has_one_answer]).
cp_test_fail_names([a_compliant_subject_with_not_compliant_bound]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
