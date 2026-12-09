% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_information_to_lead_overseer_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ctpp_information_to_lead_overseer_dora_ctpp_information_to_lead_overseer, [decide_dora_ctpp_information_to_lead_overseer/2, dora_ctpp_information_to_lead_overseer_status/2, dora_ctpp_information_to_lead_overseer_checklist/2, dora_ctpp_information_to_lead_overseer_decision_resolvable/1, dora_ctpp_information_to_lead_overseer_status_values/1, document_content_requirement/4, document_content_items/3, template_information_category/3, application_information_scope/3, submission_duties/3, submission_compliance/4]).
:- use_module(m__eu_dora_ctpp_information_to_lead_overseer_fixtures, [dora_ctpp_information_to_lead_overseer_subject/1, dora_ctpp_information_to_lead_overseer_profile_for/2, dora_ctpp_information_to_lead_overseer_assess/2]).
:- use_module(m__eu_dora_ctpp_information_to_lead_overseer_queries, [dora_ctpp_information_to_lead_overseer_what_if/4, overview_of_subcontracting_arrangements/0, subcontractors_information/0, description_of_services_provided_by_subcontractors/0, subcontracting_governance_and_oversight/0, risk_management_and_compliance/0, business_continuity_and_contingency_planning/0, reporting/0, remediation_and_incident_management/0, certifications_and_audits/0, be_consistent_with_timeline_set_by_lead_overseer/0]).
:- use_module(m__eu_dora_ctpp_information_to_lead_overseer_kernel, [dora_ctpp_information_to_lead_overseer_input_problems/2]).

subject_result(Subject, Result) :-
    dora_ctpp_information_to_lead_overseer_assess(Subject, dora_ctpp_information_to_lead_overseer_verdict(Result, _Citations)).

subject_citations(Subject, Citations) :-
    dora_ctpp_information_to_lead_overseer_assess(Subject, dora_ctpp_information_to_lead_overseer_verdict(_Result, Citations)).

subject_status(Subject, Status) :-
    dora_ctpp_information_to_lead_overseer_profile_for(Subject, Request),
    dora_ctpp_information_to_lead_overseer_status(Request, Status).

one_verdict(Subject) :-
    findall(Verdict, dora_ctpp_information_to_lead_overseer_assess(Subject, Verdict), Verdicts),
    length(Verdicts, 1).

resolvable_with_checklist(Subject) :-
    dora_ctpp_information_to_lead_overseer_profile_for(Subject, Request),
    dora_ctpp_information_to_lead_overseer_decision_resolvable(Request),
    dora_ctpp_information_to_lead_overseer_checklist(Request, [_FirstItem|_OtherItems]).

met_with_cite(item(_Duty, met, [cite(_Key)|_OtherCitations])).

test(every_fixture_has_exactly_one_verdict) :-
    findall(Subject, dora_ctpp_information_to_lead_overseer_subject(Subject), Subjects),
    length(Subjects, 14),
    maplist(one_verdict, Subjects).
test(every_fixture_is_resolvable_with_a_non_empty_checklist) :-
    findall(Subject, dora_ctpp_information_to_lead_overseer_subject(Subject), Subjects),
    maplist(resolvable_with_checklist, Subjects).
test(a_final_verdict_is_in_the_status_vocabulary) :-
    subject_result(template_all_met, Result),
    dora_ctpp_information_to_lead_overseer_status_values(StatusValues),
    member(Result, StatusValues).
test(template_all_met_is_compliant) :-
    subject_result(template_all_met, Result),
    Result == compliant,
    subject_citations(template_all_met, Citations),
    sort(Citations, Sorted),
    sort([cite(eu_reg_2025_295_art_4_1), cite(eu_reg_2025_295_art_4_2), cite(eu_reg_2025_295_art_4_2_a), cite(eu_reg_2025_295_art_4_2_b), cite(eu_reg_2025_295_art_4_3), cite(eu_reg_2025_295_art_5)], Sorted).
test(template_off_annex_is_not_compliant) :-
    subject_result(template_off_annex, Result),
    Result == not_compliant,
    subject_citations(template_off_annex, Citations),
    subject_citations(template_all_met, SameCitations),
    Citations == SameCitations.
test(remediation_all_met_is_compliant) :-
    subject_result(remediation_all_met, Result),
    Result == compliant.
test(remediation_timeline_missing_names_the_timeline) :-
    subject_result(remediation_timeline_missing, Result),
    Result == indeterminate([consistent_with_timeline_set_by_lead_overseer]),
    subject_citations(remediation_timeline_missing, Citations),
    Citations == [].
test(request_language_unsure_is_referred) :-
    subject_result(request_language_unsure, Result),
    Result == needs_legal_review(open_textured(in_language_customary_in_international_finance, cite(eu_reg_2025_295_art_4_3)), [inputs_relied_on([provided_through_channel_indicated_in_request - true, provided_in_form_set_out_by_lead_overseer - true, follows_structure_indicated_in_request - true, relevant_information_clearly_located - true, in_language_customary_in_international_finance - unsure])]),
    subject_citations(request_language_unsure, Citations),
    Citations == [].
test(request_language_true_is_compliant) :-
    subject_result(request_language_true, Result),
    Result == compliant.
test(final_channel_false_decides_before_the_unsure_language) :-
    subject_result(final_channel_false_language_unsure, Result),
    Result == not_compliant.
test(final_channel_true_refers_the_unsure_language) :-
    subject_result(final_channel_true_language_unsure, Result),
    Result == needs_legal_review(open_textured(in_language_customary_in_international_finance, cite(eu_reg_2025_295_art_4_3)), [inputs_relied_on([provided_through_channel_indicated_in_request - true, provided_in_form_set_out_by_lead_overseer - true, follows_structure_indicated_in_request - true, relevant_information_clearly_located - true, in_language_customary_in_international_finance - unsure])]).
test(interim_absent_key_is_named_before_the_unsure_judgement) :-
    subject_result(interim_absent_before_unsure, Result),
    Result == indeterminate([provided_through_channel_indicated_in_request]).
test(interim_channel_given_refers_the_location) :-
    subject_result(interim_channel_given_unsure, Result),
    Result == needs_legal_review(open_textured(relevant_information_clearly_located, cite(eu_reg_2025_295_art_4_2_b)), [inputs_relied_on([provided_through_channel_indicated_in_request - true, provided_in_form_set_out_by_lead_overseer - true, follows_structure_indicated_in_request - true, relevant_information_clearly_located - unsure, in_language_customary_in_international_finance - true])]).
test(application_has_no_submission_duty) :-
    subject_result(application_no_duty, Result),
    Result == no_submission_duty_in_this_regulation,
    subject_citations(application_no_duty, Citations),
    Citations == [cite(eu_reg_2025_295_art_4_1)].
test(application_bad_profile_is_refused) :-
    subject_result(application_bad_profile, Result),
    Result == input_problems([wrong_type(provided_through_channel_indicated_in_request)]),
    subject_citations(application_bad_profile, Citations),
    Citations == [].
test(template_bad_profile_is_refused) :-
    subject_result(template_bad_profile, Result),
    Result == input_problems([wrong_type(provider_belongs_to_a_group)]).
test(template_irrelevant_group_key_is_compliant) :-
    subject_result(template_irrelevant_group_key, Result),
    Result == compliant.
test(the_template_checklist_has_six_met_rows_with_cites) :-
    dora_ctpp_information_to_lead_overseer_profile_for(template_all_met, Request),
    dora_ctpp_information_to_lead_overseer_checklist(Request, Checklist),
    length(Checklist, 6),
    maplist(met_with_cite, Checklist).
test(the_off_annex_checklist_marks_the_template_row_unmet) :-
    dora_ctpp_information_to_lead_overseer_profile_for(template_off_annex, Request),
    dora_ctpp_information_to_lead_overseer_checklist(Request, Checklist),
    member(item(use_annex_template, unmet(provided_according_to_annex_template), [cite(eu_reg_2025_295_art_5)]), Checklist).
test(what_if_the_off_annex_template_follows_the_annex) :-
    dora_ctpp_information_to_lead_overseer_profile_for(template_off_annex, Request),
    dora_ctpp_information_to_lead_overseer_what_if(Request, provided_according_to_annex_template, true, Status),
    Status == compliant.
test(the_list_of_financial_entities_is_required) :-
    document_content_requirement(designation_application, list_of_financial_entities_serviced, Result, Citations),
    Result == required,
    sort(Citations, Sorted),
    sort([cite(eu_reg_2025_295_art_1_1), cite(eu_reg_2025_295_art_1_1_h)], Sorted).
test(a_detail_of_a_financial_entity_is_where_available) :-
    document_content_requirement(designation_application, financial_entity_type, Result, _),
    Result == required_where_available.
test(an_item_not_named_cites_the_lead_keys_alone) :-
    document_content_requirement(information_on_request, remediation_plan, Result, Citations),
    Result == not_named_for_this_document,
    sort(Citations, Sorted),
    sort([cite(eu_reg_2025_295_art_2_1), cite(eu_reg_2025_295_art_2_2)], Sorted).
test(the_final_report_items) :-
    document_content_items(final_report, Result, Citations),
    Result == items([item(actions_taken_or_remedies_implemented, required_on_request), item(related_supporting_documents, required_on_request)]),
    sort(Citations, Sorted),
    sort([cite(eu_reg_2025_295_art_3_2), cite(eu_reg_2025_295_art_3_2_b)], Sorted).
test(the_remediation_plan_report_items) :-
    document_content_items(remediation_plan_report, Result, Citations),
    Result == items([item(remediation_plan, required)]),
    Citations == [cite(eu_reg_2025_295_art_3_1)].
test(information_on_request_is_a_minimum) :-
    document_content_items(information_on_request, minimum_items(QualifiedItems), _),
    length(QualifiedItems, 29).
test(a_template_element_has_its_category) :-
    template_information_category(template_date_of_submission, Result, Citations),
    Result == category(general_information),
    Citations == [cite(eu_reg_2025_295_art_5), cite(eu_reg_2025_295_annex)].
test(ict_security_is_not_a_template_item) :-
    template_information_category(ict_security, Result, _),
    Result == not_a_template_item.
test(a_group_relates_to_the_group_as_a_whole) :-
    application_information_scope([attribute(provider_belongs_to_a_group, true)], Result, Citations),
    Result == ict_services_of_the_group_as_a_whole,
    Citations == [cite(eu_reg_2025_295_art_1_1), cite(eu_reg_2025_295_art_1_2)].
test(no_group_relates_to_the_provider) :-
    application_information_scope([attribute(provider_belongs_to_a_group, false)], Result, _),
    Result == ict_services_of_the_provider.
test(an_absent_group_key_is_named) :-
    application_information_scope([attribute(provided_according_to_annex_template, true)], Result, Citations),
    Result == indeterminate([provider_belongs_to_a_group]),
    Citations == [].
test(overview_of_subcontracting_arrangements_category) :-
    overview_of_subcontracting_arrangements,
    template_information_category(mapping_of_the_subcontracting_arrangements, Result, _),
    Result == category(overview_of_subcontracting_arrangements).
test(subcontractors_information_category) :-
    subcontractors_information,
    template_information_category(subcontractor_name_and_legal_entity_details, Result, _),
    Result == category(subcontractors_information).
test(description_of_services_provided_by_subcontractors_category) :-
    description_of_services_provided_by_subcontractors,
    template_information_category(ict_services_provided_by_each_subcontractor, Result, _),
    Result == category(description_of_services_provided_by_subcontractors).
test(subcontracting_governance_and_oversight_category) :-
    subcontracting_governance_and_oversight,
    template_information_category(processes_for_selecting_engaging_and_monitoring_subcontractors, Result, _),
    Result == category(subcontracting_governance_and_oversight).
test(risk_management_and_compliance_category) :-
    risk_management_and_compliance,
    template_information_category(subcontracting_risk_mitigation_measures, Result, _),
    Result == category(risk_management_and_compliance).
test(business_continuity_and_contingency_planning_category) :-
    business_continuity_and_contingency_planning,
    template_information_category(arrangements_for_service_continuity, Result, _),
    Result == category(business_continuity_and_contingency_planning).
test(reporting_category) :-
    reporting,
    template_information_category(reporting_mechanisms_and_frequency_with_subcontractors, Result, _),
    Result == category(reporting).
test(remediation_and_incident_management_category) :-
    remediation_and_incident_management,
    template_information_category(procedures_for_subcontractor_related_incidents_breaches_or_non_compliance, Result, _),
    Result == category(remediation_and_incident_management).
test(certifications_and_audits_category) :-
    certifications_and_audits,
    template_information_category(date_and_frequency_of_provider_audits_of_subcontractors, Result, _),
    Result == category(certifications_and_audits).
test(the_duties_of_the_subcontracting_template) :-
    submission_duties(subcontracting_template, Result, _),
    Result == duties([use_dedicated_secure_electronic_channel_indicated_in_request, use_form_set_out_by_lead_overseer, follow_structure_indicated_in_information_request, clearly_locate_relevant_information, use_language_customary_in_international_finance, use_annex_template]).
test(the_timeline_duty_binds_the_remediation_plan_report) :-
    be_consistent_with_timeline_set_by_lead_overseer,
    submission_duties(remediation_plan_report, duties(Duties), Citations),
    member(be_consistent_with_timeline_set_by_lead_overseer, Duties),
    member(cite(eu_reg_2025_295_art_3_1), Citations).
test(the_final_report_duties_are_listed) :-
    submission_duties(final_report, duties(Duties), _),
    length(Duties, 5).
test(the_application_has_no_duty_in_this_regulation) :-
    submission_duties(designation_application, Result, Citations),
    Result == no_submission_duty_in_this_regulation,
    Citations == [cite(eu_reg_2025_295_art_4_1)].
test(a_bad_document_is_refused) :-
    submission_duties(memorandum, Result, Citations),
    Result == input_problems([wrong_type(document)]),
    Citations == [].
test(compliance_profile_problem_then_document_problem) :-
    submission_compliance(memorandum, [attribute(relevant_information_clearly_located, maybe)], Result, Citations),
    Result == input_problems([wrong_type(relevant_information_clearly_located), wrong_type(document)]),
    Citations == [].
test(provenance_is_a_result_constructor) :-
    Term = provenance(compliance_outcome, [cite(eu_reg_2025_295_art_4_3)]),
    Term = provenance(Clause, _Citations),
    Clause == compliance_outcome.
test(a_well_formed_profile_has_no_problem) :-
    dora_ctpp_information_to_lead_overseer_input_problems([attribute(relevant_information_clearly_located, unsure)], Problems),
    Problems == [].
test(duplicate_then_unknown) :-
    dora_ctpp_information_to_lead_overseer_input_problems([attribute(provider_belongs_to_a_group, true), attribute(stray_key, 1), attribute(provider_belongs_to_a_group, true)], Problems),
    Problems == [duplicate_key(provider_belongs_to_a_group), unknown_key(stray_key)].
test(a_non_list_is_not_a_profile) :-
    dora_ctpp_information_to_lead_overseer_input_problems(not_a_profile, Problems),
    Problems == [wrong_type(profile)].
test(each_query_yields_one_solution) :-
    findall(Result, document_content_requirement(final_report, related_supporting_documents, Result, _), RequirementResults),
    length(RequirementResults, 1),
    findall(Result, document_content_items(subcontracting_template, Result, _), ItemsResults),
    length(ItemsResults, 1),
    findall(Result, template_information_category(reporting_mechanisms_and_frequency_with_subcontractors, Result, _), CategoryResults),
    length(CategoryResults, 1),
    findall(Result, application_information_scope([], Result, _), ScopeResults),
    length(ScopeResults, 1),
    findall(Result, submission_duties(final_report, Result, _), DutiesResults),
    length(DutiesResults, 1),
    findall(Result, submission_compliance(final_report, [], Result, _), ComplianceResults),
    length(ComplianceResults, 1).

test(template_all_met_is_not_not_compliant, fail) :-
    subject_status(template_all_met, not_compliant).
test(template_off_annex_is_not_compliant_status_only, fail) :-
    subject_status(template_off_annex, compliant).
test(remediation_timeline_missing_is_not_compliant_status, fail) :-
    subject_status(remediation_timeline_missing, compliant).
test(request_language_unsure_is_not_compliant_status, fail) :-
    subject_status(request_language_unsure, compliant).
test(final_channel_true_is_not_not_compliant, fail) :-
    subject_status(final_channel_true_language_unsure, not_compliant).
test(interim_channel_given_is_not_indeterminate, fail) :-
    subject_status(interim_channel_given_unsure, indeterminate(_)).
test(application_bad_profile_gets_no_duty_answer, fail) :-
    subject_status(application_bad_profile, no_submission_duty_in_this_regulation).
test(template_bad_profile_is_not_compliant_status, fail) :-
    subject_status(template_bad_profile, compliant).
test(a_detail_of_a_financial_entity_is_not_plain_required, fail) :-
    document_content_requirement(designation_application, financial_entity_type, required, _).
test(a_reporting_element_is_not_under_certifications_and_audits, fail) :-
    template_information_category(reporting_mechanisms_and_frequency_with_subcontractors, category(certifications_and_audits), _).
test(the_timeline_duty_does_not_bind_the_final_report, fail) :-
    submission_duties(final_report, duties(Duties), _),
    member(be_consistent_with_timeline_set_by_lead_overseer, Duties).

cp_test_names([every_fixture_has_exactly_one_verdict, every_fixture_is_resolvable_with_a_non_empty_checklist, a_final_verdict_is_in_the_status_vocabulary, template_all_met_is_compliant, template_off_annex_is_not_compliant, remediation_all_met_is_compliant, remediation_timeline_missing_names_the_timeline, request_language_unsure_is_referred, request_language_true_is_compliant, final_channel_false_decides_before_the_unsure_language, final_channel_true_refers_the_unsure_language, interim_absent_key_is_named_before_the_unsure_judgement, interim_channel_given_refers_the_location, application_has_no_submission_duty, application_bad_profile_is_refused, template_bad_profile_is_refused, template_irrelevant_group_key_is_compliant, the_template_checklist_has_six_met_rows_with_cites, the_off_annex_checklist_marks_the_template_row_unmet, what_if_the_off_annex_template_follows_the_annex, the_list_of_financial_entities_is_required, a_detail_of_a_financial_entity_is_where_available, an_item_not_named_cites_the_lead_keys_alone, the_final_report_items, the_remediation_plan_report_items, information_on_request_is_a_minimum, a_template_element_has_its_category, ict_security_is_not_a_template_item, a_group_relates_to_the_group_as_a_whole, no_group_relates_to_the_provider, an_absent_group_key_is_named, overview_of_subcontracting_arrangements_category, subcontractors_information_category, description_of_services_provided_by_subcontractors_category, subcontracting_governance_and_oversight_category, risk_management_and_compliance_category, business_continuity_and_contingency_planning_category, reporting_category, remediation_and_incident_management_category, certifications_and_audits_category, the_duties_of_the_subcontracting_template, the_timeline_duty_binds_the_remediation_plan_report, the_final_report_duties_are_listed, the_application_has_no_duty_in_this_regulation, a_bad_document_is_refused, compliance_profile_problem_then_document_problem, provenance_is_a_result_constructor, a_well_formed_profile_has_no_problem, duplicate_then_unknown, a_non_list_is_not_a_profile, each_query_yields_one_solution]).
cp_test_fail_names([template_all_met_is_not_not_compliant, template_off_annex_is_not_compliant_status_only, remediation_timeline_missing_is_not_compliant_status, request_language_unsure_is_not_compliant_status, final_channel_true_is_not_not_compliant, interim_channel_given_is_not_indeterminate, application_bad_profile_gets_no_duty_answer, template_bad_profile_is_not_compliant_status, a_detail_of_a_financial_entity_is_not_plain_required, a_reporting_element_is_not_under_certifications_and_audits, the_timeline_duty_does_not_bind_the_final_report]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
