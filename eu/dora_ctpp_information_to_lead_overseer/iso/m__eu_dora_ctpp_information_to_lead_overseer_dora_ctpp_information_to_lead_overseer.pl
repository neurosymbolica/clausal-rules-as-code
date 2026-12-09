% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_information_to_lead_overseer_dora_ctpp_information_to_lead_overseer, [decide_dora_ctpp_information_to_lead_overseer/2, dora_ctpp_information_to_lead_overseer_status/2, dora_ctpp_information_to_lead_overseer_checklist/2, dora_ctpp_information_to_lead_overseer_decision_resolvable/1, dora_ctpp_information_to_lead_overseer_status_values/1, document_content_requirement/4, document_content_items/3, template_information_category/3, application_information_scope/3, submission_duties/3, submission_compliance/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_values/2]).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__eu_dora_ctpp_information_to_lead_overseer_kernel, [dora_ctpp_information_to_lead_overseer_input_problems/2]).
:- use_module(m__eu_dora_ctpp_information_to_lead_overseer_citations, [implements/1]).

dora_ctpp_information_to_lead_overseer_status_values([compliant, not_compliant, no_submission_duty_in_this_regulation]).

document_row(designation_application, applicant_document).
document_row(information_on_request, critical_provider_document).
document_row(remediation_plan_report, critical_provider_document).
document_row(interim_progress_report, critical_provider_document).
document_row(final_report, critical_provider_document).
document_row(subcontracting_template, critical_provider_document).

document_lead(designation_application, [cite(eu_reg_2025_295_art_1_1)]).
document_lead(information_on_request, [cite(eu_reg_2025_295_art_2_1), cite(eu_reg_2025_295_art_2_2)]).
document_lead(remediation_plan_report, [cite(eu_reg_2025_295_art_3_1)]).
document_lead(interim_progress_report, [cite(eu_reg_2025_295_art_3_2)]).
document_lead(final_report, [cite(eu_reg_2025_295_art_3_2)]).
document_lead(subcontracting_template, [cite(eu_reg_2025_295_art_5)]).

document_list_kind(designation_application, closed_list).
document_list_kind(information_on_request, minimum_list).
document_list_kind(remediation_plan_report, closed_list).
document_list_kind(interim_progress_report, closed_list).
document_list_kind(final_report, closed_list).
document_list_kind(subcontracting_template, closed_list).

content_cell(designation_application, name_of_the_legal_entity, required, [cite(eu_reg_2025_295_art_1_1_a)]).
content_cell(designation_application, legal_entity_identification_code, required, [cite(eu_reg_2025_295_art_1_1_b)]).
content_cell(designation_application, contact_person_name_and_contact_details, required, [cite(eu_reg_2025_295_art_1_1_c)]).
content_cell(designation_application, country_of_registered_office, required, [cite(eu_reg_2025_295_art_1_1_d)]).
content_cell(designation_application, description_of_the_corporate_structure, required, [cite(eu_reg_2025_295_art_1_1_e)]).
content_cell(designation_application, corporate_structure_names_of_the_legal_entities, required_where_applicable, [cite(eu_reg_2025_295_art_1_1_e), cite(eu_reg_2025_295_art_1_1_e_i)]).
content_cell(designation_application, corporate_structure_legal_entity_identification_code, required_where_applicable, [cite(eu_reg_2025_295_art_1_1_e), cite(eu_reg_2025_295_art_1_1_e_ii)]).
content_cell(designation_application, corporate_structure_country_of_registered_office, required_where_applicable, [cite(eu_reg_2025_295_art_1_1_e), cite(eu_reg_2025_295_art_1_1_e_iii)]).
content_cell(designation_application, estimation_of_market_share, required, [cite(eu_reg_2025_295_art_1_1_f)]).
content_cell(designation_application, description_of_each_ict_service, required, [cite(eu_reg_2025_295_art_1_1_g)]).
content_cell(designation_application, ict_service_nature_of_business_and_type_of_ict_services, required, [cite(eu_reg_2025_295_art_1_1_g), cite(eu_reg_2025_295_art_1_1_g_i)]).
content_cell(designation_application, ict_service_functions_of_financial_entities_supported, required_where_available, [cite(eu_reg_2025_295_art_1_1_g), cite(eu_reg_2025_295_art_1_1_g_ii)]).
content_cell(designation_application, ict_service_support_of_critical_or_important_functions, required_where_available, [cite(eu_reg_2025_295_art_1_1_g), cite(eu_reg_2025_295_art_1_1_g_iii)]).
content_cell(designation_application, list_of_financial_entities_serviced, required, [cite(eu_reg_2025_295_art_1_1_h)]).
content_cell(designation_application, financial_entity_name_of_the_legal_entity, required_where_available, [cite(eu_reg_2025_295_art_1_1_h), cite(eu_reg_2025_295_art_1_1_h_i)]).
content_cell(designation_application, financial_entity_legal_entity_identification_code, required_where_available, [cite(eu_reg_2025_295_art_1_1_h), cite(eu_reg_2025_295_art_1_1_h_ii)]).
content_cell(designation_application, financial_entity_type, required_where_available, [cite(eu_reg_2025_295_art_1_1_h), cite(eu_reg_2025_295_art_1_1_h_iii)]).
content_cell(designation_application, financial_entity_geographic_location_of_service_provision, required_where_available, [cite(eu_reg_2025_295_art_1_1_h), cite(eu_reg_2025_295_art_1_1_h_iv)]).
content_cell(designation_application, list_of_critical_providers_relying_on_the_applicant, required_where_available, [cite(eu_reg_2025_295_art_1_1_i)]).
content_cell(designation_application, self_assessment, required, [cite(eu_reg_2025_295_art_1_1_j)]).
content_cell(designation_application, self_assessment_degree_of_substitutability, required, [cite(eu_reg_2025_295_art_1_1_j), cite(eu_reg_2025_295_art_1_1_j_i)]).
content_cell(designation_application, self_assessment_availability_of_alternative_providers, required, [cite(eu_reg_2025_295_art_1_1_j), cite(eu_reg_2025_295_art_1_1_j_ii)]).
content_cell(designation_application, future_business_strategy, required, [cite(eu_reg_2025_295_art_1_1_k)]).
content_cell(designation_application, subcontractors_designated_as_critical, required, [cite(eu_reg_2025_295_art_1_1_l)]).
content_cell(designation_application, other_reasons_relevant_for_the_application, required, [cite(eu_reg_2025_295_art_1_1_m)]).
content_cell(information_on_request, arrangements_and_contractual_documents, required_on_request, [cite(eu_reg_2025_295_art_2_2_a)]).
content_cell(information_on_request, arrangements_with_financial_entities, required_on_request, [cite(eu_reg_2025_295_art_2_2_a), cite(eu_reg_2025_295_art_2_2_a_i)]).
content_cell(information_on_request, arrangements_with_subcontractors, required_on_request, [cite(eu_reg_2025_295_art_2_2_a), cite(eu_reg_2025_295_art_2_2_a_ii)]).
content_cell(information_on_request, organisational_and_group_structure, required_on_request, [cite(eu_reg_2025_295_art_2_2_b)]).
content_cell(information_on_request, major_shareholders, required_on_request, [cite(eu_reg_2025_295_art_2_2_c)]).
content_cell(information_on_request, shareholders_holding_25_percent_or_more_of_capital_or_voting_rights, required_on_request, [cite(eu_reg_2025_295_art_2_2_c), cite(eu_reg_2025_295_art_2_2_c_i)]).
content_cell(information_on_request, shareholders_with_right_to_appoint_or_remove_majority_of_body, required_on_request, [cite(eu_reg_2025_295_art_2_2_c), cite(eu_reg_2025_295_art_2_2_c_ii)]).
content_cell(information_on_request, shareholders_controlling_majority_of_voting_rights_by_agreement, required_on_request, [cite(eu_reg_2025_295_art_2_2_c), cite(eu_reg_2025_295_art_2_2_c_iii)]).
content_cell(information_on_request, market_share_per_type_of_services, required_on_request, [cite(eu_reg_2025_295_art_2_2_d)]).
content_cell(information_on_request, internal_governance_arrangements, required_on_request, [cite(eu_reg_2025_295_art_2_2_e)]).
content_cell(information_on_request, meeting_minutes_of_management_body_and_committees, required_on_request, [cite(eu_reg_2025_295_art_2_2_f)]).
content_cell(information_on_request, ict_security, required_on_request, [cite(eu_reg_2025_295_art_2_2_g)]).
content_cell(information_on_request, data_protection_and_data_confidentiality_measures, required_on_request, [cite(eu_reg_2025_295_art_2_2_h)]).
content_cell(information_on_request, data_portability_application_portability_and_interoperability_mechanisms, required_on_request, [cite(eu_reg_2025_295_art_2_2_i)]).
content_cell(information_on_request, location_of_data_centres_and_ict_production_centres, required_on_request, [cite(eu_reg_2025_295_art_2_2_j)]).
content_cell(information_on_request, provision_of_services_from_third_countries, required_on_request, [cite(eu_reg_2025_295_art_2_2_k)]).
content_cell(information_on_request, measures_addressing_risks_of_provision_from_third_countries, required_on_request, [cite(eu_reg_2025_295_art_2_2_l)]).
content_cell(information_on_request, risk_management_and_incident_management_frameworks, required_on_request, [cite(eu_reg_2025_295_art_2_2_m)]).
content_cell(information_on_request, change_management_framework, required_on_request, [cite(eu_reg_2025_295_art_2_2_n)]).
content_cell(information_on_request, response_and_recovery_framework, required_on_request, [cite(eu_reg_2025_295_art_2_2_o)]).
content_cell(information_on_request, performance_monitoring_security_monitoring_and_incident_tracking, required_on_request, [cite(eu_reg_2025_295_art_2_2_p)]).
content_cell(information_on_request, ict_third_party_management_framework, required_on_request, [cite(eu_reg_2025_295_art_2_2_q)]).
content_cell(information_on_request, extractions_from_monitoring_and_scanning_systems, required_on_request, [cite(eu_reg_2025_295_art_2_2_r)]).
content_cell(information_on_request, extractions_from_production_pre_production_and_test_systems, required_on_request, [cite(eu_reg_2025_295_art_2_2_s)]).
content_cell(information_on_request, compliance_and_audit_reports_and_certifications, required_on_request, [cite(eu_reg_2025_295_art_2_2_t)]).
content_cell(information_on_request, assessments_of_suitability_and_integrity_of_key_position_holders, required_on_request, [cite(eu_reg_2025_295_art_2_2_u)]).
content_cell(information_on_request, information_about_remediation_plans_and_implemented_remedies, required_on_request, [cite(eu_reg_2025_295_art_2_2_v)]).
content_cell(information_on_request, employee_training_schemes_and_security_awareness_programs, required_on_request, [cite(eu_reg_2025_295_art_2_2_w)]).
content_cell(information_on_request, activities_and_financial_statements, required_on_request, [cite(eu_reg_2025_295_art_2_2_x)]).
content_cell(remediation_plan_report, remediation_plan, required, []).
content_cell(interim_progress_report, progress_of_implementation_of_actions_and_measures, required_on_request, [cite(eu_reg_2025_295_art_3_2_a)]).
content_cell(interim_progress_report, related_supporting_documents, required_on_request, [cite(eu_reg_2025_295_art_3_2_a)]).
content_cell(final_report, actions_taken_or_remedies_implemented, required_on_request, [cite(eu_reg_2025_295_art_3_2_b)]).
content_cell(final_report, related_supporting_documents, required_on_request, [cite(eu_reg_2025_295_art_3_2_b)]).
content_cell(subcontracting_template, template_provider_name, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, template_provider_identification_code, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, template_provider_contact_person_name_and_contact_details, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, template_date_of_submission, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, mapping_of_the_subcontracting_arrangements, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, types_of_ict_services_subcontracted_and_their_significance, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, subcontractor_name_and_legal_entity_details, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, contact_information_of_staff_responsible_for_subcontracting_relationships, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, subcontractor_expertise_experience_and_qualifications, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, ict_services_provided_by_each_subcontractor, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, responsibilities_and_tasks_allocated_to_subcontractors, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, subcontractor_access_to_sensitive_data_or_systems, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, subcontractor_service_sites_and_measures_for_services_outside_the_union, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, contractual_and_governance_framework_for_subcontracting, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, processes_for_selecting_engaging_and_monitoring_subcontractors, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, subcontractor_performance_metrics_and_indicators, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, subcontractor_risk_profiles_and_potential_impact, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, subcontracting_risk_mitigation_measures, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, subcontractor_compliance_with_relevant_regulations, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, subcontractor_business_continuity_and_response_and_recovery_plans, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, arrangements_for_service_continuity, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, tests_of_subcontractor_continuity_and_recovery_plans, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, reporting_mechanisms_and_frequency_with_subcontractors, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, procedures_for_subcontractor_related_incidents_breaches_or_non_compliance, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, subcontractor_certifications_audits_or_assessments, required, [cite(eu_reg_2025_295_annex)]).
content_cell(subcontracting_template, date_and_frequency_of_provider_audits_of_subcontractors, required, [cite(eu_reg_2025_295_annex)]).

template_category(template_provider_name, general_information, cite(eu_reg_2025_295_annex)).
template_category(template_provider_identification_code, general_information, cite(eu_reg_2025_295_annex)).
template_category(template_provider_contact_person_name_and_contact_details, general_information, cite(eu_reg_2025_295_annex)).
template_category(template_date_of_submission, general_information, cite(eu_reg_2025_295_annex)).
template_category(mapping_of_the_subcontracting_arrangements, overview_of_subcontracting_arrangements, cite(eu_reg_2025_295_annex)).
template_category(types_of_ict_services_subcontracted_and_their_significance, overview_of_subcontracting_arrangements, cite(eu_reg_2025_295_annex)).
template_category(subcontractor_name_and_legal_entity_details, subcontractors_information, cite(eu_reg_2025_295_annex)).
template_category(contact_information_of_staff_responsible_for_subcontracting_relationships, subcontractors_information, cite(eu_reg_2025_295_annex)).
template_category(subcontractor_expertise_experience_and_qualifications, subcontractors_information, cite(eu_reg_2025_295_annex)).
template_category(ict_services_provided_by_each_subcontractor, description_of_services_provided_by_subcontractors, cite(eu_reg_2025_295_annex)).
template_category(responsibilities_and_tasks_allocated_to_subcontractors, description_of_services_provided_by_subcontractors, cite(eu_reg_2025_295_annex)).
template_category(subcontractor_access_to_sensitive_data_or_systems, description_of_services_provided_by_subcontractors, cite(eu_reg_2025_295_annex)).
template_category(subcontractor_service_sites_and_measures_for_services_outside_the_union, description_of_services_provided_by_subcontractors, cite(eu_reg_2025_295_annex)).
template_category(contractual_and_governance_framework_for_subcontracting, subcontracting_governance_and_oversight, cite(eu_reg_2025_295_annex)).
template_category(processes_for_selecting_engaging_and_monitoring_subcontractors, subcontracting_governance_and_oversight, cite(eu_reg_2025_295_annex)).
template_category(subcontractor_performance_metrics_and_indicators, subcontracting_governance_and_oversight, cite(eu_reg_2025_295_annex)).
template_category(subcontractor_risk_profiles_and_potential_impact, risk_management_and_compliance, cite(eu_reg_2025_295_annex)).
template_category(subcontracting_risk_mitigation_measures, risk_management_and_compliance, cite(eu_reg_2025_295_annex)).
template_category(subcontractor_compliance_with_relevant_regulations, risk_management_and_compliance, cite(eu_reg_2025_295_annex)).
template_category(subcontractor_business_continuity_and_response_and_recovery_plans, business_continuity_and_contingency_planning, cite(eu_reg_2025_295_annex)).
template_category(arrangements_for_service_continuity, business_continuity_and_contingency_planning, cite(eu_reg_2025_295_annex)).
template_category(tests_of_subcontractor_continuity_and_recovery_plans, business_continuity_and_contingency_planning, cite(eu_reg_2025_295_annex)).
template_category(reporting_mechanisms_and_frequency_with_subcontractors, reporting, cite(eu_reg_2025_295_annex)).
template_category(procedures_for_subcontractor_related_incidents_breaches_or_non_compliance, remediation_and_incident_management, cite(eu_reg_2025_295_annex)).
template_category(subcontractor_certifications_audits_or_assessments, certifications_and_audits, cite(eu_reg_2025_295_annex)).
template_category(date_and_frequency_of_provider_audits_of_subcontractors, certifications_and_audits, cite(eu_reg_2025_295_annex)).

requested_document(information_on_request, cite(eu_reg_2025_295_art_2_1)).
requested_document(interim_progress_report, cite(eu_reg_2025_295_art_3_2)).
requested_document(final_report, cite(eu_reg_2025_295_art_3_2)).
requested_document(subcontracting_template, cite(eu_reg_2025_295_art_5)).

timeline_document(remediation_plan_report, cite(eu_reg_2025_295_art_3_1)).

template_document(subcontracting_template, cite(eu_reg_2025_295_art_5)).

referral_row(relevant_information_clearly_located, cite(eu_reg_2025_295_art_4_2_b)).
referral_row(in_language_customary_in_international_finance, cite(eu_reg_2025_295_art_4_3)).

documents(Documents) :-
    findall(Document, document_row(Document, _), Documents).

content_items(ContentItems) :-
    findall(ContentItem, content_cell(_, ContentItem, _, _), ContentItems).

template_items(TemplateItems) :-
    findall(ContentItem, template_category(ContentItem, _, _), TemplateItems).

document_t(Document, Truth) :-
    documents(Documents),
    argument_t(Document, Documents, Truth).

content_item_t(ContentItem, Truth) :-
    content_items(ContentItems),
    argument_t(ContentItem, ContentItems, Truth).

argument_t(Argument, Allowed, Truth) :-
    term_variables(Argument, Variables),
    argument_variables_t(Variables, Argument, Allowed, Truth).

argument_variables_t([_|_], _, _, false).
argument_variables_t([], Argument, Allowed, Truth) :-
    memberd_t(Argument, Allowed, Truth).

fault_problems(true, _, Problems, Problems).
fault_problems(false, ArgumentName, Problems, [wrong_type(ArgumentName)|Problems]).

content_requirement_problems(Document, ContentItem, Problems) :-
    document_t(Document, DocumentValid),
    content_item_t(ContentItem, ContentItemValid),
    fault_problems(ContentItemValid, content_item, [], LaterProblems),
    fault_problems(DocumentValid, document, LaterProblems, Problems).

compliance_problems(Document, Profile, Problems) :-
    dora_ctpp_information_to_lead_overseer_input_problems(Profile, ProfileProblems),
    document_t(Document, DocumentValid),
    fault_problems(DocumentValid, document, [], DocumentProblems),
    append(ProfileProblems, DocumentProblems, Problems).

distinct_citations(Citations, Distinct) :-
    distinct_citations(Citations, [], Distinct).

distinct_citations([], _, []).
distinct_citations([Citation|Citations], Seen, Distinct) :-
    memberd_t(Citation, Seen, AlreadySeen),
    keep_citation(AlreadySeen, Citation, Citations, Seen, Distinct).

keep_citation(true, _, Citations, Seen, Distinct) :-
    distinct_citations(Citations, Seen, Distinct).
keep_citation(false, Citation, Citations, Seen, [Citation|Distinct]) :-
    distinct_citations(Citations, [Citation|Seen], Distinct).

collect_cells(Document, Cells) :-
    findall(cell(ContentItem, Qualifier, ItemCitations), content_cell(Document, ContentItem, Qualifier, ItemCitations), Cells).

document_cells(designation_application, Cells) :-
    implements(eu_reg_2025_295_art_1_1),
    collect_cells(designation_application, Cells).
document_cells(information_on_request, Cells) :-
    implements(eu_reg_2025_295_art_2_2),
    collect_cells(information_on_request, Cells).
document_cells(remediation_plan_report, Cells) :-
    implements(eu_reg_2025_295_art_3_1),
    collect_cells(remediation_plan_report, Cells).
document_cells(interim_progress_report, Cells) :-
    implements(eu_reg_2025_295_art_3_2_a),
    collect_cells(interim_progress_report, Cells).
document_cells(final_report, Cells) :-
    implements(eu_reg_2025_295_art_3_2_b),
    collect_cells(final_report, Cells).
document_cells(subcontracting_template, Cells) :-
    implements(eu_reg_2025_295_annex),
    collect_cells(subcontracting_template, Cells).

cell_content_item(cell(ContentItem, _, _), ContentItem).

cell_qualified_item(cell(ContentItem, Qualifier, _), item(ContentItem, Qualifier)).

cell_citations(cell(_, _, ItemCitations), ItemCitations).

cells_citations(Cells, Citations) :-
    maplist(cell_citations, Cells, NestedCitations),
    append(NestedCitations, Citations).

document_content_requirement(Document, ContentItem, input_problems([Problem|Problems]), []) :-
    content_requirement_problems(Document, ContentItem, [Problem|Problems]).
document_content_requirement(Document, ContentItem, Result, Citations) :-
    content_requirement_problems(Document, ContentItem, []),
    document_cells(Document, Cells),
    maplist(cell_content_item, Cells, ListedItems),
    memberd_t(ContentItem, ListedItems, Listed),
    content_answer(Listed, Document, ContentItem, Cells, Result, Citations).

content_answer(true, Document, ContentItem, Cells, Qualifier, Citations) :-
    member(cell(ContentItem, Qualifier, ItemCitations), Cells),
    document_lead(Document, LeadCitations),
    append(LeadCitations, ItemCitations, AllCitations),
    distinct_citations(AllCitations, Citations).
content_answer(false, Document, _, _, not_named_for_this_document, LeadCitations) :-
    document_lead(Document, LeadCitations).

document_content_items(Document, input_problems([wrong_type(document)]), []) :-
    document_t(Document, false).
document_content_items(Document, Result, Citations) :-
    document_t(Document, true),
    document_cells(Document, Cells),
    maplist(cell_qualified_item, Cells, QualifiedItems),
    document_list_kind(Document, ListKind),
    items_result(ListKind, QualifiedItems, Result),
    document_lead(Document, LeadCitations),
    cells_citations(Cells, ItemCitations),
    append(LeadCitations, ItemCitations, AllCitations),
    distinct_citations(AllCitations, Citations).

items_result(closed_list, QualifiedItems, items(QualifiedItems)).
items_result(minimum_list, QualifiedItems, minimum_items(QualifiedItems)) :-
    implements(eu_reg_2025_295_art_2_2).

template_information_category(ContentItem, input_problems([wrong_type(content_item)]), []) :-
    content_item_t(ContentItem, false).
template_information_category(ContentItem, Result, [cite(eu_reg_2025_295_art_5), cite(eu_reg_2025_295_annex)]) :-
    content_item_t(ContentItem, true),
    template_items(TemplateItems),
    memberd_t(ContentItem, TemplateItems, IsTemplateItem),
    category_answer(IsTemplateItem, ContentItem, Result).

category_answer(true, ContentItem, category(Category)) :-
    implements(eu_reg_2025_295_annex),
    template_category(ContentItem, Category, _).
category_answer(false, _, not_a_template_item) :-
    implements(eu_reg_2025_295_art_5).

application_information_scope(Profile, input_problems([Problem|Problems]), []) :-
    dora_ctpp_information_to_lead_overseer_input_problems(Profile, [Problem|Problems]).
application_information_scope(Profile, indeterminate([provider_belongs_to_a_group]), []) :-
    dora_ctpp_information_to_lead_overseer_input_problems(Profile, []),
    profile_lacks(Profile, provider_belongs_to_a_group).
application_information_scope(Profile, ict_services_of_the_group_as_a_whole, [cite(eu_reg_2025_295_art_1_1), cite(eu_reg_2025_295_art_1_2)]) :-
    implements(eu_reg_2025_295_art_1_2),
    dora_ctpp_information_to_lead_overseer_input_problems(Profile, []),
    profile_get(Profile, provider_belongs_to_a_group, true).
application_information_scope(Profile, ict_services_of_the_provider, [cite(eu_reg_2025_295_art_1_1), cite(eu_reg_2025_295_art_1_2)]) :-
    implements(eu_reg_2025_295_art_1_2),
    dora_ctpp_information_to_lead_overseer_input_problems(Profile, []),
    profile_get(Profile, provider_belongs_to_a_group, false).

applicable_duty(Document, use_dedicated_secure_electronic_channel_indicated_in_request, provided_through_channel_indicated_in_request, [cite(eu_reg_2025_295_art_4_1)]) :-
    implements(eu_reg_2025_295_art_4_1),
    requested_document(Document, _).
applicable_duty(Document, use_form_set_out_by_lead_overseer, provided_in_form_set_out_by_lead_overseer, [cite(eu_reg_2025_295_art_4_1)]) :-
    implements(eu_reg_2025_295_art_4_1),
    requested_document(Document, _).
applicable_duty(Document, follow_structure_indicated_in_information_request, follows_structure_indicated_in_request, [cite(eu_reg_2025_295_art_4_2), cite(eu_reg_2025_295_art_4_2_a)]) :-
    implements(eu_reg_2025_295_art_4_2_a),
    requested_document(Document, _).
applicable_duty(Document, clearly_locate_relevant_information, relevant_information_clearly_located, [cite(eu_reg_2025_295_art_4_2), cite(eu_reg_2025_295_art_4_2_b)]) :-
    implements(eu_reg_2025_295_art_4_2_b),
    document_row(Document, critical_provider_document).
applicable_duty(Document, use_language_customary_in_international_finance, in_language_customary_in_international_finance, [cite(eu_reg_2025_295_art_4_3)]) :-
    implements(eu_reg_2025_295_art_4_3),
    document_row(Document, critical_provider_document).
applicable_duty(Document, be_consistent_with_timeline_set_by_lead_overseer, consistent_with_timeline_set_by_lead_overseer, [cite(eu_reg_2025_295_art_3_1)]) :-
    implements(eu_reg_2025_295_art_3_1),
    timeline_document(Document, _).
applicable_duty(Document, use_annex_template, provided_according_to_annex_template, [cite(eu_reg_2025_295_art_5)]) :-
    implements(eu_reg_2025_295_art_5),
    template_document(Document, _).

document_duty_rows(Document, DutyRows) :-
    findall(duty(Duty, ProfileKey, DutyCitations), applicable_duty(Document, Duty, ProfileKey, DutyCitations), DutyRows).

duty_name(duty(Duty, _, _), Duty).

duty_citations(duty(_, _, DutyCitations), DutyCitations).

duty_rows_citations(DutyRows, Citations) :-
    maplist(duty_citations, DutyRows, NestedCitations),
    append(NestedCitations, AllCitations),
    distinct_citations(AllCitations, Citations).

submission_duties(Document, input_problems([wrong_type(document)]), []) :-
    document_t(Document, false).
submission_duties(Document, Result, Citations) :-
    document_t(Document, true),
    document_row(Document, DocumentKind),
    duties_answer(DocumentKind, Document, Result, Citations).

duties_answer(applicant_document, _, no_submission_duty_in_this_regulation, [cite(eu_reg_2025_295_art_4_1)]) :-
    implements(eu_reg_2025_295_art_4_1).
duties_answer(critical_provider_document, Document, duties(Duties), Citations) :-
    document_duty_rows(Document, DutyRows),
    maplist(duty_name, DutyRows, Duties),
    duty_rows_citations(DutyRows, Citations).

submission_compliance(Document, Profile, input_problems([Problem|Problems]), []) :-
    compliance_problems(Document, Profile, [Problem|Problems]).
submission_compliance(Document, Profile, Result, Citations) :-
    compliance_problems(Document, Profile, []),
    document_row(Document, DocumentKind),
    compliance_answer(DocumentKind, Document, Profile, Result, Citations).

compliance_answer(applicant_document, _, _, no_submission_duty_in_this_regulation, [cite(eu_reg_2025_295_art_4_1)]) :-
    implements(eu_reg_2025_295_art_4_1).
compliance_answer(critical_provider_document, Document, Profile, Result, Citations) :-
    document_duty_rows(Document, DutyRows),
    maplist(duty_key_state(Profile), DutyRows, KeyStates),
    duty_rows_citations(DutyRows, DutyCitations),
    pairs_values(KeyStates, States),
    memberd_t(false, States, HasFalse),
    memberd_t(absent, States, HasAbsent),
    memberd_t(unsure, States, HasUnsure),
    compliance_outcome(HasFalse, HasAbsent, HasUnsure, KeyStates, DutyCitations, Result, Citations).

key_state(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).
key_state(Profile, ProfileKey, Value) :-
    profile_get(Profile, ProfileKey, Value).

duty_key_state(Profile, duty(_, ProfileKey, _), ProfileKey - State) :-
    key_state(Profile, ProfileKey, State).

compliance_outcome(true, _, _, _, DutyCitations, not_compliant, DutyCitations) :-
    implements(eu_reg_2025_295_art_4_2).
compliance_outcome(false, true, _, KeyStates, _, indeterminate([MissingKey]), []) :-
    first_key_with(absent, KeyStates, MissingKey).
compliance_outcome(false, false, true, KeyStates, _, needs_legal_review(open_textured(UnsureKey, ReferralCitation), [inputs_relied_on(KeyStates)]), []) :-
    first_key_with(unsure, KeyStates, UnsureKey),
    referral_row(UnsureKey, ReferralCitation).
compliance_outcome(false, false, false, _, DutyCitations, compliant, DutyCitations) :-
    implements(eu_reg_2025_295_art_4_2).

first_key_with(State, [ProfileKey - Value|_], ProfileKey) :-
    Value == State.
first_key_with(State, [_ - Value|KeyStates], ProfileKey) :-
    dif(Value, State),
    first_key_with(State, KeyStates, ProfileKey).

decide_dora_ctpp_information_to_lead_overseer(submission(Document, Profile), dora_ctpp_information_to_lead_overseer_verdict(Result, Citations)) :-
    submission_compliance(Document, Profile, Result, Citations).

dora_ctpp_information_to_lead_overseer_status(Case, Status) :-
    decide_dora_ctpp_information_to_lead_overseer(Case, dora_ctpp_information_to_lead_overseer_verdict(Status, _Citations)).

dora_ctpp_information_to_lead_overseer_checklist(submission(Document, Profile), [item(input_check, unmet(input_problems([Problem|Problems])), [])]) :-
    compliance_problems(Document, Profile, [Problem|Problems]).
dora_ctpp_information_to_lead_overseer_checklist(submission(Document, Profile), Checklist) :-
    compliance_problems(Document, Profile, []),
    document_row(Document, DocumentKind),
    kind_checklist(DocumentKind, Document, Profile, Checklist).

kind_checklist(applicant_document, _, _, [item(no_submission_duty_in_this_regulation, inapplicable, [cite(eu_reg_2025_295_art_4_1)])]).
kind_checklist(critical_provider_document, Document, Profile, Checklist) :-
    document_duty_rows(Document, DutyRows),
    maplist(duty_check_item(Profile), DutyRows, Checklist).

duty_check_item(Profile, duty(Duty, ProfileKey, DutyCitations), item(Duty, Status, DutyCitations)) :-
    key_state(Profile, ProfileKey, State),
    state_status(State, ProfileKey, Status).

state_status(true, _, met).
state_status(false, ProfileKey, unmet(ProfileKey)).
state_status(absent, ProfileKey, unknown([ProfileKey])).
state_status(unsure, ProfileKey, unknown([ProfileKey])).

dora_ctpp_information_to_lead_overseer_decision_resolvable(Case) :-
    decide_dora_ctpp_information_to_lead_overseer(Case, _Verdict).

test(a_where_applicable_sub_point_of_point_e) :-
    document_content_requirement(designation_application, corporate_structure_names_of_the_legal_entities, Result, Citations),
    Result == required_where_applicable,
    sort(Citations, Sorted),
    sort([cite(eu_reg_2025_295_art_1_1), cite(eu_reg_2025_295_art_1_1_e), cite(eu_reg_2025_295_art_1_1_e_i)], Sorted).
test(where_known_is_where_available) :-
    document_content_requirement(designation_application, financial_entity_legal_entity_identification_code, required_where_available, _).
test(information_on_request_item_is_on_request) :-
    document_content_requirement(information_on_request, ict_security, Result, Citations),
    Result == required_on_request,
    sort(Citations, Sorted),
    sort([cite(eu_reg_2025_295_art_2_1), cite(eu_reg_2025_295_art_2_2), cite(eu_reg_2025_295_art_2_2_g)], Sorted).
test(an_item_of_another_document_is_not_named) :-
    document_content_requirement(designation_application, remediation_plan, Result, Citations),
    Result == not_named_for_this_document,
    Citations == [cite(eu_reg_2025_295_art_1_1)].
test(supporting_documents_of_the_final_report) :-
    document_content_requirement(final_report, related_supporting_documents, required_on_request, Citations),
    sort(Citations, Sorted),
    sort([cite(eu_reg_2025_295_art_3_2), cite(eu_reg_2025_295_art_3_2_b)], Sorted).
test(both_arguments_at_fault) :-
    document_content_requirement(memo, banana, Result, Citations),
    Result == input_problems([wrong_type(document), wrong_type(content_item)]),
    Citations == [].
test(an_unbound_document_has_one_answer) :-
    findall(Result, document_content_items(_, Result, _), Results),
    Results == [input_problems([wrong_type(document)])].
test(the_application_has_twenty_five_items) :-
    document_content_items(designation_application, items(QualifiedItems), _),
    length(QualifiedItems, 25).
test(information_on_request_is_a_minimum_of_twenty_nine) :-
    document_content_items(information_on_request, minimum_items(QualifiedItems), _),
    length(QualifiedItems, 29).
test(the_template_has_twenty_six_items) :-
    document_content_items(subcontracting_template, items(QualifiedItems), Citations),
    length(QualifiedItems, 26),
    sort(Citations, Sorted),
    sort([cite(eu_reg_2025_295_art_5), cite(eu_reg_2025_295_annex)], Sorted).
test(the_interim_report_items_in_order) :-
    document_content_items(interim_progress_report, Result, _),
    Result == items([item(progress_of_implementation_of_actions_and_measures, required_on_request), item(related_supporting_documents, required_on_request)]).
test(a_template_element_has_its_category) :-
    template_information_category(reporting_mechanisms_and_frequency_with_subcontractors, Result, _),
    Result == category(reporting).
test(a_content_item_outside_the_annex) :-
    template_information_category(remediation_plan, Result, Citations),
    Result == not_a_template_item,
    Citations == [cite(eu_reg_2025_295_art_5), cite(eu_reg_2025_295_annex)].
test(a_category_atom_is_not_a_content_item) :-
    template_information_category(reporting, input_problems([wrong_type(content_item)]), []).
test(a_group_relates_to_the_group_as_a_whole) :-
    application_information_scope([attribute(provider_belongs_to_a_group, true)], ict_services_of_the_group_as_a_whole, _).
test(no_group_relates_to_the_provider) :-
    application_information_scope([attribute(provider_belongs_to_a_group, false)], ict_services_of_the_provider, _).
test(an_absent_group_key_is_named) :-
    application_information_scope([], indeterminate([provider_belongs_to_a_group]), []).
test(the_duties_of_the_remediation_plan_report) :-
    submission_duties(remediation_plan_report, Result, Citations),
    Result == duties([clearly_locate_relevant_information, use_language_customary_in_international_finance, be_consistent_with_timeline_set_by_lead_overseer]),
    sort(Citations, Sorted),
    sort([cite(eu_reg_2025_295_art_4_2), cite(eu_reg_2025_295_art_4_2_b), cite(eu_reg_2025_295_art_4_3), cite(eu_reg_2025_295_art_3_1)], Sorted).
test(no_duty_for_the_application) :-
    submission_duties(designation_application, no_submission_duty_in_this_regulation, [cite(eu_reg_2025_295_art_4_1)]).
test(a_false_value_decides_before_an_absent_key) :-
    submission_compliance(information_on_request, [attribute(in_language_customary_in_international_finance, false)], not_compliant, _).
test(the_first_absent_key_is_named) :-
    submission_compliance(information_on_request, [attribute(relevant_information_clearly_located, unsure)], Result, Citations),
    Result == indeterminate([provided_through_channel_indicated_in_request]),
    Citations == [].
test(an_unsure_language_is_referred) :-
    submission_compliance(remediation_plan_report, [attribute(relevant_information_clearly_located, true), attribute(in_language_customary_in_international_finance, unsure), attribute(consistent_with_timeline_set_by_lead_overseer, true), attribute(provider_belongs_to_a_group, false)], Result, Citations),
    Result == needs_legal_review(open_textured(in_language_customary_in_international_finance, cite(eu_reg_2025_295_art_4_3)), [inputs_relied_on([relevant_information_clearly_located - true, in_language_customary_in_international_finance - unsure, consistent_with_timeline_set_by_lead_overseer - true])]),
    Citations == [].
test(every_duty_met_is_compliant) :-
    submission_compliance(remediation_plan_report, [attribute(relevant_information_clearly_located, true), attribute(in_language_customary_in_international_finance, true), attribute(consistent_with_timeline_set_by_lead_overseer, true), attribute(provided_according_to_annex_template, false)], compliant, _).
test(the_application_has_no_submission_duty) :-
    submission_compliance(designation_application, [], no_submission_duty_in_this_regulation, [cite(eu_reg_2025_295_art_4_1)]).
test(profile_problems_then_document_problem) :-
    submission_compliance(memo, [attribute(provider_belongs_to_a_group, maybe)], Result, Citations),
    Result == input_problems([wrong_type(provider_belongs_to_a_group), wrong_type(document)]),
    Citations == [].
test(compliance_has_one_answer) :-
    findall(Result, submission_compliance(subcontracting_template, [], Result, _), Results),
    Results == [indeterminate([provided_through_channel_indicated_in_request])].
test(the_checklist_carries_a_row_per_duty) :-
    dora_ctpp_information_to_lead_overseer_checklist(submission(remediation_plan_report, [attribute(relevant_information_clearly_located, true)]), Checklist),
    length(Checklist, 3).

test(a_where_applicable_sub_point_is_not_plain_required, fail) :-
    document_content_requirement(designation_application, corporate_structure_names_of_the_legal_entities, required, _).
test(information_on_request_is_not_a_closed_list, fail) :-
    document_content_items(information_on_request, items(_), _).
test(no_group_is_not_the_group, fail) :-
    application_information_scope([attribute(provider_belongs_to_a_group, false)], ict_services_of_the_group_as_a_whole, _).
test(every_duty_met_is_not_not_compliant, fail) :-
    submission_compliance(remediation_plan_report, [attribute(relevant_information_clearly_located, true), attribute(in_language_customary_in_international_finance, true), attribute(consistent_with_timeline_set_by_lead_overseer, true), attribute(provided_according_to_annex_template, false)], not_compliant, _).
