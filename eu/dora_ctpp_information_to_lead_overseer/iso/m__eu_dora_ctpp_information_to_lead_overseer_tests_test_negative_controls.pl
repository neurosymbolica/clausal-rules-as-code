% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_information_to_lead_overseer_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ctpp_information_to_lead_overseer_dora_ctpp_information_to_lead_overseer, [dora_ctpp_information_to_lead_overseer_status/2, dora_ctpp_information_to_lead_overseer_status_values/1, document_content_requirement/4, document_content_items/3, template_information_category/3, application_information_scope/3, submission_duties/3]).
:- use_module(m__eu_dora_ctpp_information_to_lead_overseer_fixtures, [dora_ctpp_information_to_lead_overseer_profile_for/2]).

subject_status(Subject, Status) :-
    dora_ctpp_information_to_lead_overseer_profile_for(Subject, Request),
    dora_ctpp_information_to_lead_overseer_status(Request, Status).

test(the_near_miss_atoms_are_verdict_atoms) :-
    dora_ctpp_information_to_lead_overseer_status_values(StatusValues),
    StatusValues == [compliant, not_compliant, no_submission_duty_in_this_regulation].
test(template_all_met_is_compliant) :-
    subject_status(template_all_met, compliant).
test(template_off_annex_is_not_compliant) :-
    subject_status(template_off_annex, not_compliant).
test(remediation_all_met_is_compliant) :-
    subject_status(remediation_all_met, compliant).
test(remediation_timeline_missing_names_the_key) :-
    subject_status(remediation_timeline_missing, indeterminate([consistent_with_timeline_set_by_lead_overseer])).
test(request_language_unsure_is_referred) :-
    subject_status(request_language_unsure, needs_legal_review(open_textured(in_language_customary_in_international_finance, cite(eu_reg_2025_295_art_4_3)), _)).
test(request_language_true_is_compliant) :-
    subject_status(request_language_true, compliant).
test(final_channel_false_is_not_compliant) :-
    subject_status(final_channel_false_language_unsure, not_compliant).
test(final_channel_true_is_referred) :-
    subject_status(final_channel_true_language_unsure, needs_legal_review(open_textured(in_language_customary_in_international_finance, cite(eu_reg_2025_295_art_4_3)), _)).
test(interim_absent_before_unsure_names_the_channel) :-
    subject_status(interim_absent_before_unsure, indeterminate([provided_through_channel_indicated_in_request])).
test(interim_channel_given_refers_the_location) :-
    subject_status(interim_channel_given_unsure, needs_legal_review(open_textured(relevant_information_clearly_located, cite(eu_reg_2025_295_art_4_2_b)), _)).
test(application_no_duty) :-
    subject_status(application_no_duty, no_submission_duty_in_this_regulation).
test(application_bad_profile_is_refused) :-
    subject_status(application_bad_profile, input_problems([wrong_type(provided_through_channel_indicated_in_request)])).
test(template_bad_profile_is_refused) :-
    subject_status(template_bad_profile, input_problems([wrong_type(provider_belongs_to_a_group)])).
test(template_irrelevant_group_key_is_compliant) :-
    subject_status(template_irrelevant_group_key, compliant).
test(remediation_plan_named_for_its_report) :-
    document_content_requirement(remediation_plan_report, remediation_plan, required, _).
test(remediation_plan_not_named_for_the_final_report) :-
    document_content_requirement(final_report, remediation_plan, not_named_for_this_document, [cite(eu_reg_2025_295_art_3_2)]).
test(point_e_is_required) :-
    document_content_requirement(designation_application, description_of_the_corporate_structure, required, _).
test(point_e_i_is_where_applicable) :-
    document_content_requirement(designation_application, corporate_structure_names_of_the_legal_entities, required_where_applicable, _).
test(point_h_is_required) :-
    document_content_requirement(designation_application, list_of_financial_entities_serviced, required, _).
test(point_h_iv_is_where_available) :-
    document_content_requirement(designation_application, financial_entity_geographic_location_of_service_provision, required_where_available, _).
test(information_on_request_is_a_minimum) :-
    document_content_items(information_on_request, minimum_items(_), _).
test(the_application_is_a_closed_list) :-
    document_content_items(designation_application, items(_), _).
test(a_template_element_has_a_category) :-
    template_information_category(subcontracting_risk_mitigation_measures, category(risk_management_and_compliance), _).
test(an_application_item_is_not_a_template_item) :-
    template_information_category(name_of_the_legal_entity, not_a_template_item, _).
test(a_group_is_the_group_as_a_whole) :-
    application_information_scope([attribute(provider_belongs_to_a_group, true)], ict_services_of_the_group_as_a_whole, _).
test(no_group_is_the_provider) :-
    application_information_scope([attribute(provider_belongs_to_a_group, false)], ict_services_of_the_provider, _).
test(the_application_has_no_duty) :-
    submission_duties(designation_application, no_submission_duty_in_this_regulation, _).
test(the_remediation_report_has_duties) :-
    submission_duties(remediation_plan_report, duties(_), _).

test(template_off_annex_is_not_compliant_only, fail) :-
    subject_status(template_off_annex, compliant).
test(remediation_timeline_missing_is_not_compliant_yet, fail) :-
    subject_status(remediation_timeline_missing, compliant).
test(request_language_unsure_is_not_compliant_answer, fail) :-
    subject_status(request_language_unsure, compliant).
test(final_channel_false_is_not_referred, fail) :-
    subject_status(final_channel_false_language_unsure, needs_legal_review(_, _)).
test(interim_absent_before_unsure_is_not_referred, fail) :-
    subject_status(interim_absent_before_unsure, needs_legal_review(_, _)).
test(application_bad_profile_has_no_duty_answer, fail) :-
    subject_status(application_bad_profile, no_submission_duty_in_this_regulation).
test(template_bad_profile_is_not_compliant_answer, fail) :-
    subject_status(template_bad_profile, compliant).
test(remediation_plan_not_required_in_the_final_report, fail) :-
    document_content_requirement(final_report, remediation_plan, required, _).
test(point_e_is_not_where_applicable, fail) :-
    document_content_requirement(designation_application, description_of_the_corporate_structure, required_where_applicable, _).
test(point_h_is_not_where_available, fail) :-
    document_content_requirement(designation_application, list_of_financial_entities_serviced, required_where_available, _).
test(the_application_is_not_a_minimum, fail) :-
    document_content_items(designation_application, minimum_items(_), _).
test(an_application_item_has_no_category, fail) :-
    template_information_category(name_of_the_legal_entity, category(_), _).
test(a_group_is_not_the_provider_alone, fail) :-
    application_information_scope([attribute(provider_belongs_to_a_group, true)], ict_services_of_the_provider, _).
test(the_remediation_report_has_no_channel_duty, fail) :-
    submission_duties(remediation_plan_report, duties(Duties), _),
    member(use_dedicated_secure_electronic_channel_indicated_in_request, Duties).

cp_test_names([the_near_miss_atoms_are_verdict_atoms, template_all_met_is_compliant, template_off_annex_is_not_compliant, remediation_all_met_is_compliant, remediation_timeline_missing_names_the_key, request_language_unsure_is_referred, request_language_true_is_compliant, final_channel_false_is_not_compliant, final_channel_true_is_referred, interim_absent_before_unsure_names_the_channel, interim_channel_given_refers_the_location, application_no_duty, application_bad_profile_is_refused, template_bad_profile_is_refused, template_irrelevant_group_key_is_compliant, remediation_plan_named_for_its_report, remediation_plan_not_named_for_the_final_report, point_e_is_required, point_e_i_is_where_applicable, point_h_is_required, point_h_iv_is_where_available, information_on_request_is_a_minimum, the_application_is_a_closed_list, a_template_element_has_a_category, an_application_item_is_not_a_template_item, a_group_is_the_group_as_a_whole, no_group_is_the_provider, the_application_has_no_duty, the_remediation_report_has_duties]).
cp_test_fail_names([template_off_annex_is_not_compliant_only, remediation_timeline_missing_is_not_compliant_yet, request_language_unsure_is_not_compliant_answer, final_channel_false_is_not_referred, interim_absent_before_unsure_is_not_referred, application_bad_profile_has_no_duty_answer, template_bad_profile_is_not_compliant_answer, remediation_plan_not_required_in_the_final_report, point_e_is_not_where_applicable, point_h_is_not_where_available, the_application_is_not_a_minimum, an_application_item_has_no_category, a_group_is_not_the_provider_alone, the_remediation_report_has_no_channel_duty]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
