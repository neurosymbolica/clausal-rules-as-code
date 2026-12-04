% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_content_dora_incident_report_content, [decide_dora_incident_report_content/2, dora_incident_report_content_status/2, dora_incident_report_content_checklist/2, dora_incident_report_content_decision_resolvable/1, dora_incident_report_content_status_values/1, incident_field_requirement/5, report_field_type/3, incident_report_duties/4, joint_submission_status/3, recurring_incidents_status/3, secure_channel_status/3, reclassification_status/3, outsourcing_notification_status/3, aggregated_reporting_status/3, cyber_threat_notification_duties/3, cyber_threat_field_requirement/4, required/0, may_complete_where_information_held/0, not_required/0, not_named_for_reclassification/0, alphanumeric/0, choice_single/0, choice_multiple/0, choice_multiple_iso_3166_country_codes/0, choice_iso_4217_currency_code/0, lei_code/0, iso_8601_utc_date_time/0, boolean_yes_or_no/0, numerical_integer/0, percentage/0, monetary/0, duration_days_hours_minutes/0, use_annex_i_template/0, complete_required_fields/0, complete_reclassification_fields/0, ensure_complete_and_accurate/0, provide_estimated_values/0, update_previously_provided_information/0, follow_annex_ii_glossary/0, submit_individual_report_on_request/0, use_annex_iii_template/0, follow_annex_iv_glossary/0, third_party_name/0, third_party_contact_details/0, third_party_identification_code/0, may_combine/0, may_not_combine/0, provide_in_aggregated_form/0, no_aggregation_duty/0, use_secure_electronic_channel/0, inform_through_other_agreed_secure_means/0, resubmit_through_secure_electronic_channel/0, no_reclassification_notification/0, inform_of_end_of_outsourcing/0, no_outsourcing_notification/0, may_aggregate/0, may_not_aggregate/0, no_cyber_threat_template_duty/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__eu_dora_incident_report_content_kernel, [dora_incident_report_content_input_problems/2]).
:- use_module(m__eu_dora_incident_report_content_citations, [implements/1]).

required.

may_complete_where_information_held.

not_required.

not_named_for_reclassification.

alphanumeric.

choice_single.

choice_multiple.

choice_multiple_iso_3166_country_codes.

choice_iso_4217_currency_code.

lei_code.

iso_8601_utc_date_time.

boolean_yes_or_no.

numerical_integer.

percentage.

monetary.

duration_days_hours_minutes.

use_annex_i_template.

complete_required_fields.

complete_reclassification_fields.

ensure_complete_and_accurate.

provide_estimated_values.

update_previously_provided_information.

follow_annex_ii_glossary.

submit_individual_report_on_request.

use_annex_iii_template.

follow_annex_iv_glossary.

third_party_name.

third_party_contact_details.

third_party_identification_code.

may_combine.

may_not_combine.

provide_in_aggregated_form.

no_aggregation_duty.

use_secure_electronic_channel.

inform_through_other_agreed_secure_means.

resubmit_through_secure_electronic_channel.

no_reclassification_notification.

inform_of_end_of_outsourcing.

no_outsourcing_notification.

may_aggregate.

may_not_aggregate.

no_cyber_threat_template_duty.

incident_field_row(incident_field_1_1, yes, yes, yes, no_condition, choice_single, cite(eu_reg_2025_302_annex_i_1_1), cite(eu_reg_2025_302_annex_ii_1_1)).
incident_field_row(incident_field_1_2, yes, yes, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_i_1_2), cite(eu_reg_2025_302_annex_ii_1_2)).
incident_field_row(incident_field_1_3, yes, yes, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_i_1_3), cite(eu_reg_2025_302_annex_ii_1_3)).
incident_field_row(incident_field_1_4, yes, yes, yes, no_condition, choice_multiple, cite(eu_reg_2025_302_annex_i_1_4), cite(eu_reg_2025_302_annex_ii_1_4)).
incident_field_row(incident_field_1_5, yes_if, yes_if, yes_if, condition(affected_entity_differs_from_submitting_entity), alphanumeric, cite(eu_reg_2025_302_annex_i_1_5), cite(eu_reg_2025_302_annex_ii_1_5)).
incident_field_row(incident_field_1_6, yes_if, yes_if, yes_if, condition(affected_entity_differs_from_submitting_entity), lei_code, cite(eu_reg_2025_302_annex_i_1_6), cite(eu_reg_2025_302_annex_ii_1_6)).
incident_field_row(incident_field_1_7, yes, yes, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_i_1_7), cite(eu_reg_2025_302_annex_ii_1_7)).
incident_field_row(incident_field_1_8, yes, yes, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_i_1_8), cite(eu_reg_2025_302_annex_ii_1_8)).
incident_field_row(incident_field_1_9, yes, yes, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_i_1_9), cite(eu_reg_2025_302_annex_ii_1_9)).
incident_field_row(incident_field_1_10, yes, yes, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_i_1_10), cite(eu_reg_2025_302_annex_ii_1_10)).
incident_field_row(incident_field_1_11, yes, yes, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_i_1_11), cite(eu_reg_2025_302_annex_ii_1_11)).
incident_field_row(incident_field_1_12, yes, yes, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_i_1_12), cite(eu_reg_2025_302_annex_ii_1_12)).
incident_field_row(incident_field_1_13, yes_if, yes_if, yes_if, condition(financial_entity_belongs_to_group), alphanumeric, cite(eu_reg_2025_302_annex_i_1_13), cite(eu_reg_2025_302_annex_ii_1_13)).
incident_field_row(incident_field_1_14, yes_if, yes_if, yes_if, condition(financial_entity_belongs_to_group), lei_code, cite(eu_reg_2025_302_annex_i_1_14), cite(eu_reg_2025_302_annex_ii_1_14)).
incident_field_row(incident_field_1_15, yes, yes, yes, no_condition, choice_iso_4217_currency_code, cite(eu_reg_2025_302_annex_i_1_15), cite(eu_reg_2025_302_annex_ii_1_15)).
incident_field_row(incident_field_2_1, yes, yes, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_i_2_1), cite(eu_reg_2025_302_annex_ii_2_1)).
incident_field_row(incident_field_2_2, yes, yes, yes, no_condition, iso_8601_utc_date_time, cite(eu_reg_2025_302_annex_i_2_2), cite(eu_reg_2025_302_annex_ii_2_2)).
incident_field_row(incident_field_2_3, yes, yes, yes, no_condition, iso_8601_utc_date_time, cite(eu_reg_2025_302_annex_i_2_3), cite(eu_reg_2025_302_annex_ii_2_3)).
incident_field_row(incident_field_2_4, yes, yes, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_i_2_4), cite(eu_reg_2025_302_annex_ii_2_4)).
incident_field_row(incident_field_2_5, yes, yes, yes, no_condition, choice_multiple, cite(eu_reg_2025_302_annex_i_2_5), cite(eu_reg_2025_302_annex_ii_2_5)).
incident_field_row(incident_field_2_6, yes_if, yes_if, yes_if, condition(geographical_spread_threshold_met), choice_multiple_iso_3166_country_codes, cite(eu_reg_2025_302_annex_i_2_6), cite(eu_reg_2025_302_annex_ii_2_6)).
incident_field_row(incident_field_2_7, yes, yes, yes, no_condition, choice_single, cite(eu_reg_2025_302_annex_i_2_7), cite(eu_reg_2025_302_annex_ii_2_7)).
incident_field_row(incident_field_2_8, yes_if, yes_if, yes_if, condition(incident_originates_from_third_party_provider_or_other_financial_entity), alphanumeric, cite(eu_reg_2025_302_annex_i_2_8), cite(eu_reg_2025_302_annex_ii_2_8)).
incident_field_row(incident_field_2_9, yes, yes, yes, no_condition, boolean_yes_or_no, cite(eu_reg_2025_302_annex_i_2_9), cite(eu_reg_2025_302_annex_ii_2_9)).
incident_field_row(incident_field_2_10, yes_if, yes_if, yes_if, condition(other_information_not_covered_by_template), alphanumeric, cite(eu_reg_2025_302_annex_i_2_10), cite(eu_reg_2025_302_annex_ii_2_10)).
incident_field_row(incident_field_3_1, no, yes_if, yes_if, condition(competent_authority_reference_code_provided), alphanumeric, cite(eu_reg_2025_302_annex_i_3_1), cite(eu_reg_2025_302_annex_ii_3_1)).
incident_field_row(incident_field_3_2, no, yes, yes, no_condition, iso_8601_utc_date_time, cite(eu_reg_2025_302_annex_i_3_2), cite(eu_reg_2025_302_annex_ii_3_2)).
incident_field_row(incident_field_3_3, no, yes_if, yes_if, condition(incident_caused_service_downtime), iso_8601_utc_date_time, cite(eu_reg_2025_302_annex_i_3_3), cite(eu_reg_2025_302_annex_ii_3_3)).
incident_field_row(incident_field_3_4, no, yes, yes, no_condition, numerical_integer, cite(eu_reg_2025_302_annex_i_3_4), cite(eu_reg_2025_302_annex_ii_3_4)).
incident_field_row(incident_field_3_5, no, yes, yes, no_condition, percentage, cite(eu_reg_2025_302_annex_i_3_5), cite(eu_reg_2025_302_annex_ii_3_5)).
incident_field_row(incident_field_3_6, no, yes, yes, no_condition, numerical_integer, cite(eu_reg_2025_302_annex_i_3_6), cite(eu_reg_2025_302_annex_ii_3_6)).
incident_field_row(incident_field_3_7, no, yes, yes, no_condition, percentage, cite(eu_reg_2025_302_annex_i_3_7), cite(eu_reg_2025_302_annex_ii_3_7)).
incident_field_row(incident_field_3_8, no, yes_if, yes_if, condition(relevant_clients_or_financial_counterparts_threshold_met), boolean_yes_or_no, cite(eu_reg_2025_302_annex_i_3_8), cite(eu_reg_2025_302_annex_ii_3_8)).
incident_field_row(incident_field_3_9, no, yes_if, yes_if, condition(transactions_affected), numerical_integer, cite(eu_reg_2025_302_annex_i_3_9), cite(eu_reg_2025_302_annex_ii_3_9)).
incident_field_row(incident_field_3_10, no, yes_if, yes_if, condition(transactions_affected), percentage, cite(eu_reg_2025_302_annex_i_3_10), cite(eu_reg_2025_302_annex_ii_3_10)).
incident_field_row(incident_field_3_11, no, yes_if, yes_if, condition(transactions_affected), monetary, cite(eu_reg_2025_302_annex_i_3_11), cite(eu_reg_2025_302_annex_ii_3_11)).
incident_field_row(incident_field_3_12, no, yes, yes, no_condition, choice_multiple, cite(eu_reg_2025_302_annex_i_3_12), cite(eu_reg_2025_302_annex_ii_3_12)).
incident_field_row(incident_field_3_13, no, yes_if, yes_if, condition(reputational_impact_threshold_met), choice_multiple, cite(eu_reg_2025_302_annex_i_3_13), cite(eu_reg_2025_302_annex_ii_3_13)).
incident_field_row(incident_field_3_14, no, yes_if, yes_if, condition(reputational_impact_threshold_met), alphanumeric, cite(eu_reg_2025_302_annex_i_3_14), cite(eu_reg_2025_302_annex_ii_3_14)).
incident_field_row(incident_field_3_15, no, yes, yes, no_condition, duration_days_hours_minutes, cite(eu_reg_2025_302_annex_i_3_15), cite(eu_reg_2025_302_annex_ii_3_15)).
incident_field_row(incident_field_3_16, no, yes_if, yes_if, condition(incident_caused_service_downtime), duration_days_hours_minutes, cite(eu_reg_2025_302_annex_i_3_16), cite(eu_reg_2025_302_annex_ii_3_16)).
incident_field_row(incident_field_3_17, no, yes_if, yes_if, condition(duration_and_service_downtime_threshold_met), choice_single, cite(eu_reg_2025_302_annex_i_3_17), cite(eu_reg_2025_302_annex_ii_3_17)).
incident_field_row(incident_field_3_18, no, yes_if, yes_if, condition(geographical_spread_threshold_met), choice_multiple, cite(eu_reg_2025_302_annex_i_3_18), cite(eu_reg_2025_302_annex_ii_3_18)).
incident_field_row(incident_field_3_19, no, yes_if, yes_if, condition(geographical_spread_threshold_met), alphanumeric, cite(eu_reg_2025_302_annex_i_3_19), cite(eu_reg_2025_302_annex_ii_3_19)).
incident_field_row(incident_field_3_20, no, yes_if, yes_if, condition(data_losses_threshold_met), choice_multiple, cite(eu_reg_2025_302_annex_i_3_20), cite(eu_reg_2025_302_annex_ii_3_20)).
incident_field_row(incident_field_3_21, no, yes_if, yes_if, condition(data_losses_threshold_met), alphanumeric, cite(eu_reg_2025_302_annex_i_3_21), cite(eu_reg_2025_302_annex_ii_3_21)).
incident_field_row(incident_field_3_22, no, yes, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_i_3_22), cite(eu_reg_2025_302_annex_ii_3_22)).
incident_field_row(incident_field_3_23, no, yes, yes, no_condition, choice_multiple, cite(eu_reg_2025_302_annex_i_3_23), cite(eu_reg_2025_302_annex_ii_3_23)).
incident_field_row(incident_field_3_24, no, yes_if, yes_if, condition(other_incident_type_selected), alphanumeric, cite(eu_reg_2025_302_annex_i_3_24), cite(eu_reg_2025_302_annex_ii_3_24)).
incident_field_row(incident_field_3_25, no, yes_if, yes_if, condition(cybersecurity_related_incident_type_selected), choice_multiple, cite(eu_reg_2025_302_annex_i_3_25), cite(eu_reg_2025_302_annex_ii_3_25)).
incident_field_row(incident_field_3_26, no, yes_if, yes_if, conditions(cybersecurity_related_incident_type_selected, other_threat_technique_selected), alphanumeric, cite(eu_reg_2025_302_annex_i_3_26), cite(eu_reg_2025_302_annex_ii_3_26)).
incident_field_row(incident_field_3_27, no, yes, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_i_3_27), cite(eu_reg_2025_302_annex_ii_3_27)).
incident_field_row(incident_field_3_28, no, yes, yes, no_condition, choice_single, cite(eu_reg_2025_302_annex_i_3_28), cite(eu_reg_2025_302_annex_ii_3_28)).
incident_field_row(incident_field_3_29, no, yes_if, yes_if, condition(infrastructure_components_affected), alphanumeric, cite(eu_reg_2025_302_annex_i_3_29), cite(eu_reg_2025_302_annex_ii_3_29)).
incident_field_row(incident_field_3_30, no, yes, yes, no_condition, choice_single, cite(eu_reg_2025_302_annex_i_3_30), cite(eu_reg_2025_302_annex_ii_3_30)).
incident_field_row(incident_field_3_31, no, yes, yes, no_condition, choice_multiple, cite(eu_reg_2025_302_annex_i_3_31), cite(eu_reg_2025_302_annex_ii_3_31)).
incident_field_row(incident_field_3_32, no, yes_if, yes_if, condition(other_authorities_informed), alphanumeric, cite(eu_reg_2025_302_annex_i_3_32), cite(eu_reg_2025_302_annex_ii_3_32)).
incident_field_row(incident_field_3_33, no, yes, yes, no_condition, boolean_yes_or_no, cite(eu_reg_2025_302_annex_i_3_33), cite(eu_reg_2025_302_annex_ii_3_33)).
incident_field_row(incident_field_3_34, no, yes_if, yes_if, condition(temporary_actions_taken_or_planned), alphanumeric, cite(eu_reg_2025_302_annex_i_3_34), cite(eu_reg_2025_302_annex_ii_3_34)).
incident_field_row(incident_field_3_35, no, yes_if, yes_if, condition(cybersecurity_related_incident_type_selected), alphanumeric, cite(eu_reg_2025_302_annex_i_3_35), cite(eu_reg_2025_302_annex_ii_3_35)).
incident_field_row(incident_field_4_1, no, no, yes, no_condition, choice_multiple, cite(eu_reg_2025_302_annex_i_4_1), cite(eu_reg_2025_302_annex_ii_4_1)).
incident_field_row(incident_field_4_2, no, no, yes, no_condition, choice_multiple, cite(eu_reg_2025_302_annex_i_4_2), cite(eu_reg_2025_302_annex_ii_4_2)).
incident_field_row(incident_field_4_3, no, no, yes, no_condition, choice_multiple, cite(eu_reg_2025_302_annex_i_4_3), cite(eu_reg_2025_302_annex_ii_4_3)).
incident_field_row(incident_field_4_4, no, no, yes_if, condition(other_root_cause_type_selected), alphanumeric, cite(eu_reg_2025_302_annex_i_4_4), cite(eu_reg_2025_302_annex_ii_4_4)).
incident_field_row(incident_field_4_5, no, no, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_i_4_5), cite(eu_reg_2025_302_annex_ii_4_5)).
incident_field_row(incident_field_4_6, no, no, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_i_4_6), cite(eu_reg_2025_302_annex_ii_4_6)).
incident_field_row(incident_field_4_7, no, no, yes, no_condition, iso_8601_utc_date_time, cite(eu_reg_2025_302_annex_i_4_7), cite(eu_reg_2025_302_annex_ii_4_7)).
incident_field_row(incident_field_4_8, no, no, yes, no_condition, iso_8601_utc_date_time, cite(eu_reg_2025_302_annex_i_4_8), cite(eu_reg_2025_302_annex_ii_4_8)).
incident_field_row(incident_field_4_9, no, no, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_i_4_9), cite(eu_reg_2025_302_annex_ii_4_9)).
incident_field_row(incident_field_4_10, no, no, yes_if, condition(risk_to_critical_functions_for_resolution), alphanumeric, cite(eu_reg_2025_302_annex_i_4_10), cite(eu_reg_2025_302_annex_ii_4_10)).
incident_field_row(incident_field_4_11, no, no, yes_if, condition(resolvability_affected), alphanumeric, cite(eu_reg_2025_302_annex_i_4_11), cite(eu_reg_2025_302_annex_ii_4_11)).
incident_field_row(incident_field_4_12, no, no, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_i_4_12), cite(eu_reg_2025_302_annex_ii_4_12)).
incident_field_row(incident_field_4_13, no, no, yes, no_condition, monetary, cite(eu_reg_2025_302_annex_i_4_13), cite(eu_reg_2025_302_annex_ii_4_13)).
incident_field_row(incident_field_4_14, no, no, yes, no_condition, monetary, cite(eu_reg_2025_302_annex_i_4_14), cite(eu_reg_2025_302_annex_ii_4_14)).
incident_field_row(incident_field_4_15, no, no, yes_if, condition(major_incident_comprises_recurring_incidents), alphanumeric, cite(eu_reg_2025_302_annex_i_4_15), cite(eu_reg_2025_302_annex_ii_4_15)).
incident_field_row(incident_field_4_16, no, no, yes_if, condition(major_incident_comprises_recurring_incidents), iso_8601_utc_date_time, cite(eu_reg_2025_302_annex_i_4_16), cite(eu_reg_2025_302_annex_ii_4_16)).

cyber_threat_field_row(cyber_threat_field_1, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_iii_1), cite(eu_reg_2025_302_annex_iv_1)).
cyber_threat_field_row(cyber_threat_field_2, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_iii_2), cite(eu_reg_2025_302_annex_iv_2)).
cyber_threat_field_row(cyber_threat_field_3, yes_if, condition(report_not_provided_by_affected_entity_directly), choice_multiple, cite(eu_reg_2025_302_annex_iii_3), cite(eu_reg_2025_302_annex_iv_3)).
cyber_threat_field_row(cyber_threat_field_4, yes_if, condition(notifying_entity_differs_from_submitting_entity), alphanumeric, cite(eu_reg_2025_302_annex_iii_4), cite(eu_reg_2025_302_annex_iv_4)).
cyber_threat_field_row(cyber_threat_field_5, yes_if, condition(notifying_entity_differs_from_submitting_entity), lei_code, cite(eu_reg_2025_302_annex_iii_5), cite(eu_reg_2025_302_annex_iv_5)).
cyber_threat_field_row(cyber_threat_field_6, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_iii_6), cite(eu_reg_2025_302_annex_iv_6)).
cyber_threat_field_row(cyber_threat_field_7, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_iii_7), cite(eu_reg_2025_302_annex_iv_7)).
cyber_threat_field_row(cyber_threat_field_8, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_iii_8), cite(eu_reg_2025_302_annex_iv_8)).
cyber_threat_field_row(cyber_threat_field_9, yes_if, condition(second_contact_name_available), alphanumeric, cite(eu_reg_2025_302_annex_iii_9), cite(eu_reg_2025_302_annex_iv_9)).
cyber_threat_field_row(cyber_threat_field_10, yes_if, condition(second_contact_email_available), alphanumeric, cite(eu_reg_2025_302_annex_iii_10), cite(eu_reg_2025_302_annex_iv_10)).
cyber_threat_field_row(cyber_threat_field_11, yes_if, condition(second_contact_telephone_available), alphanumeric, cite(eu_reg_2025_302_annex_iii_11), cite(eu_reg_2025_302_annex_iv_11)).
cyber_threat_field_row(cyber_threat_field_12, yes, no_condition, iso_8601_utc_date_time, cite(eu_reg_2025_302_annex_iii_12), cite(eu_reg_2025_302_annex_iv_12)).
cyber_threat_field_row(cyber_threat_field_13, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_iii_13), cite(eu_reg_2025_302_annex_iv_13)).
cyber_threat_field_row(cyber_threat_field_14, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_iii_14), cite(eu_reg_2025_302_annex_iv_14)).
cyber_threat_field_row(cyber_threat_field_15, yes, no_condition, choice_multiple, cite(eu_reg_2025_302_annex_iii_15), cite(eu_reg_2025_302_annex_iv_15)).
cyber_threat_field_row(cyber_threat_field_16, yes, no_condition, choice_single, cite(eu_reg_2025_302_annex_iii_16), cite(eu_reg_2025_302_annex_iv_16)).
cyber_threat_field_row(cyber_threat_field_17, yes, no_condition, alphanumeric, cite(eu_reg_2025_302_annex_iii_17), cite(eu_reg_2025_302_annex_iv_17)).
cyber_threat_field_row(cyber_threat_field_18, yes_if, condition(other_stakeholders_informed_of_threat), alphanumeric, cite(eu_reg_2025_302_annex_iii_18), cite(eu_reg_2025_302_annex_iv_18)).
cyber_threat_field_row(cyber_threat_field_19, yes_if, condition(indicators_of_compromise_available), alphanumeric, cite(eu_reg_2025_302_annex_iii_19), cite(eu_reg_2025_302_annex_iv_19)).
cyber_threat_field_row(cyber_threat_field_20, yes_if, condition(other_threat_information_available), alphanumeric, cite(eu_reg_2025_302_annex_iii_20), cite(eu_reg_2025_302_annex_iv_20)).

aggregation_condition(provider_reporting_obligations_outsourced, true, cite(eu_reg_2025_302_art_7_1)).
aggregation_condition(incident_originates_from_third_party_ict_service_provider, true, cite(eu_reg_2025_302_art_7_1_a)).
aggregation_condition(provider_serves_more_than_one_entity_or_group, true, cite(eu_reg_2025_302_art_7_1_b)).
aggregation_condition(classified_major_by_each_covered_entity, true, cite(eu_reg_2025_302_art_7_1_c)).
aggregation_condition(affected_entities_in_single_member_state, true, cite(eu_reg_2025_302_art_7_1_d)).
aggregation_condition(covered_entities_supervised_by_same_authority, true, cite(eu_reg_2025_302_art_7_1_d)).
aggregation_condition(authorities_explicitly_permitted_aggregation, true, cite(eu_reg_2025_302_art_7_1_e)).
aggregation_condition(covered_entities_include_excluded_type, false, cite(eu_reg_2025_302_art_7_2)).

aggregation_citations([cite(eu_reg_2025_302_art_7_1), cite(eu_reg_2025_302_art_7_1_a), cite(eu_reg_2025_302_art_7_1_b), cite(eu_reg_2025_302_art_7_1_c), cite(eu_reg_2025_302_art_7_1_d), cite(eu_reg_2025_302_art_7_1_e), cite(eu_reg_2025_302_art_7_2)]).

duty_keys(initial_notification, [accurate_data_available, competent_authority_requested_individual_report]).
duty_keys(intermediate_report, [accurate_data_available, previously_provided_information_changed, competent_authority_requested_individual_report]).
duty_keys(final_report, [previously_provided_information_changed, competent_authority_requested_individual_report]).

duty_citations(initial_notification, [cite(eu_reg_2025_302_art_1_1), cite(eu_reg_2025_302_art_1_1_a), cite(eu_reg_2025_302_art_1_2), cite(eu_reg_2025_302_art_1_3), cite(eu_reg_2025_302_art_1_5), cite(eu_reg_2025_302_art_7_3)]).
duty_citations(intermediate_report, [cite(eu_reg_2025_302_art_1_1), cite(eu_reg_2025_302_art_1_1_b), cite(eu_reg_2025_302_art_1_2), cite(eu_reg_2025_302_art_1_3), cite(eu_reg_2025_302_art_1_4), cite(eu_reg_2025_302_art_1_5), cite(eu_reg_2025_302_art_7_3)]).
duty_citations(final_report, [cite(eu_reg_2025_302_art_1_1), cite(eu_reg_2025_302_art_1_1_c), cite(eu_reg_2025_302_art_1_2), cite(eu_reg_2025_302_art_1_4), cite(eu_reg_2025_302_art_1_5), cite(eu_reg_2025_302_art_7_3)]).

report_types([initial_notification, intermediate_report, final_report, major_incident_reclassified_as_non_major]).

key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, Value) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

key_presence(absent, absent).
key_presence(true, present).
key_presence(false, present).
key_presence(unsure, present).

first_absent(_, [], all_present).
first_absent(Profile, [Key|Keys], Presence) :-
    key_state(Profile, Key, State),
    key_presence(State, KeyPresence),
    absent_step(KeyPresence, Key, Profile, Keys, Presence).

absent_step(absent, Key, _, _, missing(Key)).
absent_step(present, _, Profile, Keys, Presence) :-
    first_absent(Profile, Keys, Presence).

both_conditions(false, _, _, _, some_false).
both_conditions(true, false, _, _, some_false).
both_conditions(absent, false, _, _, some_false).
both_conditions(absent, true, FirstKey, _, missing(FirstKey)).
both_conditions(absent, absent, FirstKey, _, missing(FirstKey)).
both_conditions(true, absent, _, SecondKey, missing(SecondKey)).
both_conditions(true, true, _, _, all_true).

outcome_answer(final(Result), Citations, Result, Citations).
outcome_answer(status(Status), _, Status, []).

cited_answer(final(Result, Citations), Result, Citations).
cited_answer(status(Status), Status, []).

enumeration_problems(Name, Value, Members, Problems) :-
    enumeration_member_t(Value, Members, Truth),
    enumeration_problem(Truth, Name, Problems).

enumeration_member_t(Value, _, false) :-
    var(Value).
enumeration_member_t(Value, Members, Truth) :-
    nonvar(Value),
    memberd_t(Value, Members, Truth).

enumeration_problem(true, _, []).
enumeration_problem(false, Name, [wrong_type(Name)]).

incident_fields(Fields) :-
    findall(Field, incident_field_row(Field, _, _, _, _, _, _, _), Fields).

cyber_threat_fields(Fields) :-
    findall(Field, cyber_threat_field_row(Field, _, _, _, _, _), Fields).

report_type_problems(ReportType, Problems) :-
    report_types(ReportTypes),
    enumeration_problems(report_type, ReportType, ReportTypes, Problems).

incident_field_problems(IncidentField, Problems) :-
    incident_fields(Fields),
    enumeration_problems(incident_field, IncidentField, Fields, Problems).

cyber_threat_field_problems(CyberThreatField, Problems) :-
    cyber_threat_fields(Fields),
    enumeration_problems(cyber_threat_field, CyberThreatField, Fields, Problems).

report_field_problems(ReportField, Problems) :-
    incident_fields(IncidentFields),
    cyber_threat_fields(CyberThreatFields),
    append(IncidentFields, CyberThreatFields, Fields),
    enumeration_problems(report_field, ReportField, Fields, Problems).

condition_test(Profile, condition(Key), ReferralCite, Test) :-
    implements(eu_reg_2025_302_art_1_5),
    key_state(Profile, Key, State),
    single_condition_test(State, Key, ReferralCite, Test).
condition_test(Profile, conditions(FirstKey, SecondKey), _, Test) :-
    implements(eu_reg_2025_302_art_1_5),
    key_state(Profile, FirstKey, FirstState),
    key_state(Profile, SecondKey, SecondState),
    both_conditions(FirstState, SecondState, FirstKey, SecondKey, Joint),
    joint_condition_test(Joint, Test).

single_condition_test(true, _, _, value(true)).
single_condition_test(false, _, _, value(false)).
single_condition_test(absent, Key, _, status(indeterminate([Key]))).
single_condition_test(unsure, Key, ReferralCite, status(needs_legal_review(open_textured(Key, ReferralCite), [inputs_relied_on([Key - unsure])]))).

joint_condition_test(all_true, value(true)).
joint_condition_test(some_false, value(false)).
joint_condition_test(missing(Key), status(indeterminate([Key]))).

test_outcome(value(true), Positive, final(Positive)).
test_outcome(value(false), _, final(not_required)).
test_outcome(status(Status), _, status(Status)).

incident_field_requirement(Profile, ReportType, IncidentField, Result, Citations) :-
    dora_incident_report_content_input_problems(Profile, ProfileProblems),
    report_type_problems(ReportType, ReportTypeProblems),
    incident_field_problems(IncidentField, FieldProblems),
    append(ProfileProblems, ReportTypeProblems, FirstProblems),
    append(FirstProblems, FieldProblems, Problems),
    incident_field_checked(Problems, Profile, ReportType, IncidentField, Result, Citations).

incident_field_checked([], Profile, ReportType, IncidentField, Result, Citations) :-
    incident_field_route(Profile, ReportType, IncidentField, Result, Citations).
incident_field_checked([Problem|Problems], _, _, _, input_problems([Problem|Problems]), []).

incident_field_route(_, major_incident_reclassified_as_non_major, IncidentField, Result, [cite(eu_reg_2025_302_art_5), AnnexOneCite, AnnexTwoCite]) :-
    implements(eu_reg_2025_302_art_5),
    incident_field_row(IncidentField, _, _, _, _, _, AnnexOneCite, AnnexTwoCite),
    reclassification_field_result(IncidentField, Result).
incident_field_route(Profile, ReportType, IncidentField, Result, Citations) :-
    implements(eu_reg_2025_302_art_1_1),
    report_point(ReportType, PointCite),
    incident_field_row(IncidentField, InitialColumn, IntermediateColumn, FinalColumn, Condition, _, AnnexOneCite, AnnexTwoCite),
    report_columns(ReportType, [InitialColumn, IntermediateColumn, FinalColumn], Column, LaterColumns),
    column_outcome(Column, LaterColumns, Profile, Condition, AnnexTwoCite, Outcome),
    outcome_answer(Outcome, [cite(eu_reg_2025_302_art_1_1), PointCite, cite(eu_reg_2025_302_art_1_5), AnnexOneCite, AnnexTwoCite], Result, Citations).

reclassification_field_result(IncidentField, Result) :-
    implements(eu_reg_2025_302_art_5),
    memberd_t(IncidentField, [incident_field_1_1, incident_field_2_10], Named),
    reclassification_named(Named, Result).

reclassification_named(true, required).
reclassification_named(false, not_named_for_reclassification).

report_point(initial_notification, cite(eu_reg_2025_302_art_1_1_a)) :-
    implements(eu_reg_2025_302_art_1_1_a).
report_point(intermediate_report, cite(eu_reg_2025_302_art_1_1_b)) :-
    implements(eu_reg_2025_302_art_1_1_b).
report_point(final_report, cite(eu_reg_2025_302_art_1_1_c)) :-
    implements(eu_reg_2025_302_art_1_1_c).

report_columns(initial_notification, [InitialColumn, IntermediateColumn, FinalColumn], InitialColumn, [IntermediateColumn, FinalColumn]).
report_columns(intermediate_report, [_, IntermediateColumn, FinalColumn], IntermediateColumn, [FinalColumn]).
report_columns(final_report, [_, _, FinalColumn], FinalColumn, []).

column_outcome(yes, _, _, _, _, final(required)) :-
    implements(eu_reg_2025_302_art_1_5).
column_outcome(yes_if, _, Profile, Condition, ReferralCite, Outcome) :-
    implements(eu_reg_2025_302_art_1_5),
    condition_test(Profile, Condition, ReferralCite, Test),
    test_outcome(Test, required, Outcome).
column_outcome(no, LaterColumns, Profile, Condition, ReferralCite, Outcome) :-
    implements(eu_reg_2025_302_art_1_1),
    first_later_column(LaterColumns, LaterColumn),
    later_column_outcome(LaterColumn, Profile, Condition, ReferralCite, Outcome).

first_later_column([no|Columns], LaterColumn) :-
    first_later_column(Columns, LaterColumn).
first_later_column([yes|_], yes).
first_later_column([yes_if|_], yes_if).

later_column_outcome(yes, _, _, _, final(may_complete_where_information_held)) :-
    implements(eu_reg_2025_302_art_1_1).
later_column_outcome(yes_if, Profile, Condition, ReferralCite, Outcome) :-
    implements(eu_reg_2025_302_art_1_1),
    condition_test(Profile, Condition, ReferralCite, Test),
    test_outcome(Test, may_complete_where_information_held, Outcome).

report_field_type(ReportField, Result, Citations) :-
    report_field_problems(ReportField, Problems),
    report_field_checked(Problems, ReportField, Result, Citations).

report_field_checked([], ReportField, Result, Citations) :-
    field_type_answer(ReportField, Result, Citations).
report_field_checked([Problem|Problems], _, input_problems([Problem|Problems]), []).

field_type_answer(ReportField, FieldType, [cite(eu_reg_2025_302_art_1_5), AnnexTwoCite]) :-
    implements(eu_reg_2025_302_art_1_5),
    incident_field_row(ReportField, _, _, _, _, FieldType, _, AnnexTwoCite).
field_type_answer(ReportField, FieldType, [cite(eu_reg_2025_302_art_8_1), AnnexFourCite]) :-
    implements(eu_reg_2025_302_art_8_1),
    cyber_threat_field_row(ReportField, _, _, FieldType, _, AnnexFourCite).

incident_report_duties(Profile, ReportType, Result, Citations) :-
    dora_incident_report_content_input_problems(Profile, ProfileProblems),
    report_type_problems(ReportType, ReportTypeProblems),
    append(ProfileProblems, ReportTypeProblems, Problems),
    incident_report_duties_checked(Problems, Profile, ReportType, Result, Citations).

incident_report_duties_checked([], Profile, ReportType, Result, Citations) :-
    duties_route(Profile, ReportType, Outcome),
    cited_answer(Outcome, Result, Citations).
incident_report_duties_checked([Problem|Problems], _, _, input_problems([Problem|Problems]), []).

duties_route(_, major_incident_reclassified_as_non_major, final(duties([use_annex_i_template, complete_reclassification_fields, follow_annex_ii_glossary]), [cite(eu_reg_2025_302_art_5), cite(eu_reg_2025_302_art_1_5)])) :-
    implements(eu_reg_2025_302_art_5).
duties_route(Profile, ReportType, Outcome) :-
    implements(eu_reg_2025_302_art_1_1),
    duty_keys(ReportType, Keys),
    first_absent(Profile, Keys, Presence),
    duties_presence(Presence, Profile, ReportType, Outcome).

duties_presence(missing(Key), _, _, status(indeterminate([Key]))).
duties_presence(all_present, Profile, ReportType, final(duties([use_annex_i_template, complete_required_fields, ensure_complete_and_accurate|LaterDuties]), Citations)) :-
    implements(eu_reg_2025_302_art_1_2),
    duty_citations(ReportType, Citations),
    estimate_duties(ReportType, Profile, EstimateDuties),
    update_duties(ReportType, Profile, UpdateDuties),
    request_duties(Profile, RequestDuties),
    append(EstimateDuties, UpdateDuties, MiddleDuties),
    append(MiddleDuties, [follow_annex_ii_glossary|RequestDuties], LaterDuties).

estimate_duties(initial_notification, Profile, Duties) :-
    implements(eu_reg_2025_302_art_1_3),
    key_state(Profile, accurate_data_available, Available),
    estimate_for_value(Available, Duties).
estimate_duties(intermediate_report, Profile, Duties) :-
    implements(eu_reg_2025_302_art_1_3),
    key_state(Profile, accurate_data_available, Available),
    estimate_for_value(Available, Duties).
estimate_duties(final_report, _, []) :-
    implements(eu_reg_2025_302_art_1_3).

estimate_for_value(false, [provide_estimated_values]).
estimate_for_value(true, []).

update_duties(initial_notification, _, []) :-
    implements(eu_reg_2025_302_art_1_4).
update_duties(intermediate_report, Profile, Duties) :-
    implements(eu_reg_2025_302_art_1_4),
    key_state(Profile, previously_provided_information_changed, Changed),
    update_for_value(Changed, Duties).
update_duties(final_report, Profile, Duties) :-
    implements(eu_reg_2025_302_art_1_4),
    key_state(Profile, previously_provided_information_changed, Changed),
    update_for_value(Changed, Duties).

update_for_value(true, [update_previously_provided_information]).
update_for_value(false, []).

request_duties(Profile, Duties) :-
    implements(eu_reg_2025_302_art_7_3),
    key_state(Profile, competent_authority_requested_individual_report, Requested),
    request_for_value(Requested, Duties).

request_for_value(true, [submit_individual_report_on_request]).
request_for_value(false, []).

joint_submission_status(Profile, Result, Citations) :-
    dora_incident_report_content_input_problems(Profile, Problems),
    joint_submission_checked(Problems, Profile, Result, Citations).

joint_submission_checked([], Profile, Result, Citations) :-
    implements(eu_reg_2025_302_art_2),
    key_state(Profile, time_limits_met, TimeLimits),
    key_state(Profile, regular_activities_recovered, Recovered),
    key_state(Profile, root_cause_analysis_completed, RootCause),
    recovery_or_root_cause(Recovered, RootCause, Alternative),
    joint_submission_outcome(TimeLimits, Alternative, Outcome),
    outcome_answer(Outcome, [cite(eu_reg_2025_302_art_2)], Result, Citations).
joint_submission_checked([Problem|Problems], _, input_problems([Problem|Problems]), []).

recovery_or_root_cause(true, _, some_true).
recovery_or_root_cause(false, true, some_true).
recovery_or_root_cause(absent, true, some_true).
recovery_or_root_cause(false, false, both_false).
recovery_or_root_cause(false, absent, missing(root_cause_analysis_completed)).
recovery_or_root_cause(absent, false, missing(regular_activities_recovered)).
recovery_or_root_cause(absent, absent, missing(regular_activities_recovered)).

joint_submission_outcome(false, _, final(may_not_combine)) :-
    implements(eu_reg_2025_302_art_2).
joint_submission_outcome(true, some_true, final(may_combine)) :-
    implements(eu_reg_2025_302_art_2).
joint_submission_outcome(true, both_false, final(may_not_combine)) :-
    implements(eu_reg_2025_302_art_2).
joint_submission_outcome(true, missing(Key), status(indeterminate([Key]))).
joint_submission_outcome(absent, both_false, final(may_not_combine)) :-
    implements(eu_reg_2025_302_art_2).
joint_submission_outcome(absent, some_true, status(indeterminate([time_limits_met]))).
joint_submission_outcome(absent, missing(_), status(indeterminate([time_limits_met]))).

recurring_incidents_status(Profile, Result, Citations) :-
    dora_incident_report_content_input_problems(Profile, Problems),
    recurring_incidents_checked(Problems, Profile, Result, Citations).

recurring_incidents_checked([], Profile, Result, Citations) :-
    implements(eu_reg_2025_302_art_3),
    key_state(Profile, providing_information_on_non_major_recurring_incidents, Providing),
    key_state(Profile, recurring_incidents_cumulatively_meet_major_conditions, Cumulative),
    recurring_incidents_outcome(Providing, Cumulative, Outcome),
    outcome_answer(Outcome, [cite(eu_reg_2025_302_art_3)], Result, Citations).
recurring_incidents_checked([Problem|Problems], _, input_problems([Problem|Problems]), []).

recurring_incidents_outcome(false, _, final(no_aggregation_duty)) :-
    implements(eu_reg_2025_302_art_3).
recurring_incidents_outcome(true, false, final(no_aggregation_duty)) :-
    implements(eu_reg_2025_302_art_3).
recurring_incidents_outcome(absent, false, final(no_aggregation_duty)) :-
    implements(eu_reg_2025_302_art_3).
recurring_incidents_outcome(absent, true, status(indeterminate([providing_information_on_non_major_recurring_incidents]))).
recurring_incidents_outcome(absent, absent, status(indeterminate([providing_information_on_non_major_recurring_incidents]))).
recurring_incidents_outcome(absent, unsure, status(indeterminate([providing_information_on_non_major_recurring_incidents]))).
recurring_incidents_outcome(true, absent, status(indeterminate([recurring_incidents_cumulatively_meet_major_conditions]))).
recurring_incidents_outcome(true, unsure, status(needs_legal_review(open_textured(recurring_incidents_cumulatively_meet_major_conditions, cite(eu_reg_2025_302_art_3)), [inputs_relied_on([providing_information_on_non_major_recurring_incidents - true, recurring_incidents_cumulatively_meet_major_conditions - unsure])]))) :-
    implements(eu_reg_2025_302_art_3).
recurring_incidents_outcome(true, true, final(provide_in_aggregated_form)) :-
    implements(eu_reg_2025_302_art_3).

secure_channel_status(Profile, Result, Citations) :-
    dora_incident_report_content_input_problems(Profile, Problems),
    secure_channel_checked(Problems, Profile, Result, Citations).

secure_channel_checked([], Profile, Result, Citations) :-
    implements(eu_reg_2025_302_art_4_1),
    key_state(Profile, able_to_use_secure_electronic_channel, Able),
    key_state(Profile, competent_authority_requires_resubmission, Requires),
    key_state(Profile, now_able_to_use_secure_electronic_channel, NowAble),
    secure_channel_outcome(Able, Requires, NowAble, Outcome),
    cited_answer(Outcome, Result, Citations).
secure_channel_checked([Problem|Problems], _, input_problems([Problem|Problems]), []).

secure_channel_outcome(true, _, _, final(use_secure_electronic_channel, [cite(eu_reg_2025_302_art_4_1)])) :-
    implements(eu_reg_2025_302_art_4_1).
secure_channel_outcome(absent, _, _, status(indeterminate([able_to_use_secure_electronic_channel]))).
secure_channel_outcome(false, Requires, NowAble, Outcome) :-
    implements(eu_reg_2025_302_art_4_2),
    both_conditions(Requires, NowAble, competent_authority_requires_resubmission, now_able_to_use_secure_electronic_channel, Joint),
    resubmission_outcome(Joint, Outcome).

resubmission_outcome(some_false, final(inform_through_other_agreed_secure_means, [cite(eu_reg_2025_302_art_4_1), cite(eu_reg_2025_302_art_4_2)])) :-
    implements(eu_reg_2025_302_art_4_2).
resubmission_outcome(all_true, final(resubmit_through_secure_electronic_channel, [cite(eu_reg_2025_302_art_4_1), cite(eu_reg_2025_302_art_4_2)])) :-
    implements(eu_reg_2025_302_art_4_2).
resubmission_outcome(missing(Key), status(indeterminate([Key]))).

reclassification_status(Profile, Result, Citations) :-
    dora_incident_report_content_input_problems(Profile, Problems),
    reclassification_checked(Problems, Profile, Result, Citations).

reclassification_checked([], Profile, Result, Citations) :-
    implements(eu_reg_2025_302_art_5),
    key_state(Profile, incident_previously_reported_as_major, Reported),
    key_state(Profile, entity_concluded_criteria_never_fulfilled, Concluded),
    both_conditions(Reported, Concluded, incident_previously_reported_as_major, entity_concluded_criteria_never_fulfilled, Joint),
    reclassification_outcome(Joint, Outcome),
    outcome_answer(Outcome, [cite(eu_reg_2025_302_art_5)], Result, Citations).
reclassification_checked([Problem|Problems], _, input_problems([Problem|Problems]), []).

reclassification_outcome(some_false, final(no_reclassification_notification)) :-
    implements(eu_reg_2025_302_art_5).
reclassification_outcome(all_true, final(notify_reclassification([incident_field_1_1, incident_field_2_10]))) :-
    implements(eu_reg_2025_302_art_5).
reclassification_outcome(missing(Key), status(indeterminate([Key]))).

outsourcing_notification_status(Profile, Result, Citations) :-
    dora_incident_report_content_input_problems(Profile, Problems),
    outsourcing_notification_checked(Problems, Profile, Result, Citations).

outsourcing_notification_checked([], Profile, Result, Citations) :-
    implements(eu_reg_2025_302_art_6_1),
    key_state(Profile, reporting_obligation_outsourced, Outsourced),
    key_state(Profile, outsourcing_ended, Ended),
    outsourcing_outcome(Outsourced, Ended, Outcome),
    cited_answer(Outcome, Result, Citations).
outsourcing_notification_checked([Problem|Problems], _, input_problems([Problem|Problems]), []).

outsourcing_outcome(true, _, final(inform_of_outsourcing([third_party_name, third_party_contact_details, third_party_identification_code]), [cite(eu_reg_2025_302_art_6_1), cite(eu_reg_2025_302_art_6_2)])) :-
    implements(eu_reg_2025_302_art_6_2).
outsourcing_outcome(absent, _, status(indeterminate([reporting_obligation_outsourced]))).
outsourcing_outcome(false, true, final(inform_of_end_of_outsourcing, [cite(eu_reg_2025_302_art_6_3)])) :-
    implements(eu_reg_2025_302_art_6_3).
outsourcing_outcome(false, absent, status(indeterminate([outsourcing_ended]))).
outsourcing_outcome(false, false, final(no_outsourcing_notification, [cite(eu_reg_2025_302_art_6_1), cite(eu_reg_2025_302_art_6_3)])) :-
    implements(eu_reg_2025_302_art_6_3).

aggregated_reporting_status(Profile, Result, Citations) :-
    dora_incident_report_content_input_problems(Profile, Problems),
    aggregated_reporting_checked(Problems, Profile, Result, Citations).

aggregated_reporting_checked([], Profile, Result, Citations) :-
    implements(eu_reg_2025_302_art_7_1),
    findall(Key - Wanted, aggregation_condition(Key, Wanted, _), Conditions),
    maplist(aggregation_condition_state(Profile), Conditions, States),
    memberd_t(failed, States, AnyFailed),
    aggregation_outcome(AnyFailed, States, Outcome),
    cited_answer(Outcome, Result, Citations).
aggregated_reporting_checked([Problem|Problems], _, input_problems([Problem|Problems]), []).

aggregation_condition_state(Profile, Key - Wanted, State) :-
    implements(eu_reg_2025_302_art_7_2),
    key_state(Profile, Key, Value),
    wanted_state(Value, Wanted, Key, State).

wanted_state(absent, _, Key, missing(Key)).
wanted_state(true, true, _, met).
wanted_state(false, false, _, met).
wanted_state(true, false, _, failed).
wanted_state(false, true, _, failed).

aggregation_outcome(true, _, final(may_not_aggregate, Citations)) :-
    implements(eu_reg_2025_302_art_7_1),
    aggregation_citations(Citations).
aggregation_outcome(false, States, Outcome) :-
    first_missing_state(States, Missing),
    aggregation_missing_outcome(Missing, Outcome).

first_missing_state([], none).
first_missing_state([met|States], Missing) :-
    first_missing_state(States, Missing).
first_missing_state([missing(Key)|_], missing(Key)).

aggregation_missing_outcome(none, final(may_aggregate, Citations)) :-
    implements(eu_reg_2025_302_art_7_1),
    aggregation_citations(Citations).
aggregation_missing_outcome(missing(Key), status(indeterminate([Key]))).

cyber_threat_notification_duties(Profile, Result, Citations) :-
    dora_incident_report_content_input_problems(Profile, Problems),
    cyber_threat_duties_checked(Problems, Profile, Result, Citations).

cyber_threat_duties_checked([], Profile, Result, Citations) :-
    implements(eu_reg_2025_302_art_8_1),
    key_state(Profile, notifying_significant_cyber_threat, Notifying),
    cyber_threat_duties_outcome(Notifying, Outcome),
    cited_answer(Outcome, Result, Citations).
cyber_threat_duties_checked([Problem|Problems], _, input_problems([Problem|Problems]), []).

cyber_threat_duties_outcome(false, final(no_cyber_threat_template_duty, [cite(eu_reg_2025_302_art_8_1)])) :-
    implements(eu_reg_2025_302_art_8_1).
cyber_threat_duties_outcome(absent, status(indeterminate([notifying_significant_cyber_threat]))).
cyber_threat_duties_outcome(true, final(duties([use_annex_iii_template, follow_annex_iv_glossary, ensure_complete_and_accurate]), [cite(eu_reg_2025_302_art_8_1), cite(eu_reg_2025_302_art_8_2)])) :-
    implements(eu_reg_2025_302_art_8_2).

cyber_threat_field_requirement(Profile, CyberThreatField, Result, Citations) :-
    dora_incident_report_content_input_problems(Profile, ProfileProblems),
    cyber_threat_field_problems(CyberThreatField, FieldProblems),
    append(ProfileProblems, FieldProblems, Problems),
    cyber_threat_field_checked(Problems, Profile, CyberThreatField, Result, Citations).

cyber_threat_field_checked([], Profile, CyberThreatField, Result, Citations) :-
    implements(eu_reg_2025_302_art_8_1),
    cyber_threat_field_row(CyberThreatField, Column, Condition, _, AnnexThreeCite, AnnexFourCite),
    cyber_threat_column_outcome(Column, Profile, Condition, AnnexFourCite, Outcome),
    outcome_answer(Outcome, [cite(eu_reg_2025_302_art_8_1), AnnexThreeCite, AnnexFourCite], Result, Citations).
cyber_threat_field_checked([Problem|Problems], _, _, input_problems([Problem|Problems]), []).

cyber_threat_column_outcome(yes, _, _, _, final(required)) :-
    implements(eu_reg_2025_302_art_8_1).
cyber_threat_column_outcome(yes_if, Profile, Condition, ReferralCite, Outcome) :-
    implements(eu_reg_2025_302_art_8_1),
    condition_test(Profile, Condition, ReferralCite, Test),
    test_outcome(Test, required, Outcome).

dora_incident_report_content_status_values([determined, open, refused]).

dora_incident_report_content_checklist(Profile, [item(joint_submission, JointResult, JointCitations), item(recurring_incidents, RecurringResult, RecurringCitations), item(secure_channel, SecureResult, SecureCitations), item(reclassification, ReclassificationResult, ReclassificationCitations), item(outsourcing_notification, OutsourcingResult, OutsourcingCitations), item(aggregated_reporting, AggregatedResult, AggregatedCitations), item(cyber_threat_notification, CyberResult, CyberCitations)]) :-
    joint_submission_status(Profile, JointResult, JointCitations),
    recurring_incidents_status(Profile, RecurringResult, RecurringCitations),
    secure_channel_status(Profile, SecureResult, SecureCitations),
    reclassification_status(Profile, ReclassificationResult, ReclassificationCitations),
    outsourcing_notification_status(Profile, OutsourcingResult, OutsourcingCitations),
    aggregated_reporting_status(Profile, AggregatedResult, AggregatedCitations),
    cyber_threat_notification_duties(Profile, CyberResult, CyberCitations).

decide_dora_incident_report_content(Profile, dora_incident_report_content_verdict(Status, Citations)) :-
    dora_incident_report_content_checklist(Profile, Items),
    findall(Kind, (member(item(_, Result, _), Items), result_kind(Result, Kind)), Kinds),
    memberd_t(refused, Kinds, AnyRefused),
    memberd_t(open, Kinds, AnyOpen),
    overall_status(AnyRefused, AnyOpen, Status),
    findall(Citation, (member(item(_, _, ItemCitations), Items), member(Citation, ItemCitations)), AllCitations),
    sort(AllCitations, Citations).

overall_status(true, _, refused).
overall_status(false, true, open).
overall_status(false, false, determined).

result_kind(input_problems(_), refused).
result_kind(indeterminate(_), open).
result_kind(needs_legal_review(_, _), open).
result_kind(may_combine, final).
result_kind(may_not_combine, final).
result_kind(provide_in_aggregated_form, final).
result_kind(no_aggregation_duty, final).
result_kind(use_secure_electronic_channel, final).
result_kind(inform_through_other_agreed_secure_means, final).
result_kind(resubmit_through_secure_electronic_channel, final).
result_kind(notify_reclassification(_), final).
result_kind(no_reclassification_notification, final).
result_kind(inform_of_outsourcing(_), final).
result_kind(inform_of_end_of_outsourcing, final).
result_kind(no_outsourcing_notification, final).
result_kind(may_aggregate, final).
result_kind(may_not_aggregate, final).
result_kind(duties(_), final).
result_kind(no_cyber_threat_template_duty, final).

dora_incident_report_content_status(Profile, Status) :-
    decide_dora_incident_report_content(Profile, dora_incident_report_content_verdict(Status, _Citations)).

dora_incident_report_content_decision_resolvable(Profile) :-
    decide_dora_incident_report_content(Profile, _Verdict).

test(field_1_1_required_in_initial_notification) :-
    findall(Result - Citations, incident_field_requirement([], initial_notification, incident_field_1_1, Result, Citations), Answers),
    Answers == [required - [cite(eu_reg_2025_302_art_1_1), cite(eu_reg_2025_302_art_1_1_a), cite(eu_reg_2025_302_art_1_5), cite(eu_reg_2025_302_annex_i_1_1), cite(eu_reg_2025_302_annex_ii_1_1)]].
test(field_3_1_initial_may_complete_when_code_provided) :-
    incident_field_requirement([attribute(competent_authority_reference_code_provided, true)], initial_notification, incident_field_3_1, may_complete_where_information_held, _).
test(field_3_1_initial_not_required_without_code) :-
    incident_field_requirement([attribute(competent_authority_reference_code_provided, false)], initial_notification, incident_field_3_1, not_required, _).
test(field_3_1_missing_key_is_named) :-
    findall(Result - Citations, incident_field_requirement([], intermediate_report, incident_field_3_1, Result, Citations), Answers),
    Answers == [indeterminate([competent_authority_reference_code_provided]) - []].
test(field_2_6_unsure_is_referred) :-
    incident_field_requirement([attribute(geographical_spread_threshold_met, unsure)], final_report, incident_field_2_6, Result, Citations),
    Result == needs_legal_review(open_textured(geographical_spread_threshold_met, cite(eu_reg_2025_302_annex_ii_2_6)), [inputs_relied_on([geographical_spread_threshold_met - unsure])]),
    Citations == [].
test(field_3_26_false_cybersecurity_decides_alone) :-
    incident_field_requirement([attribute(cybersecurity_related_incident_type_selected, false)], intermediate_report, incident_field_3_26, not_required, _).
test(field_3_26_absent_cybersecurity_is_named) :-
    incident_field_requirement([attribute(other_threat_technique_selected, true)], intermediate_report, incident_field_3_26, indeterminate([cybersecurity_related_incident_type_selected]), []).
test(field_4_1_intermediate_may_complete) :-
    incident_field_requirement([], intermediate_report, incident_field_4_1, may_complete_where_information_held, _).
test(field_4_4_initial_reads_final_condition) :-
    incident_field_requirement([], initial_notification, incident_field_4_4, indeterminate([other_root_cause_type_selected]), []).
test(reclassification_names_field_2_10) :-
    incident_field_requirement([], major_incident_reclassified_as_non_major, incident_field_2_10, required, [cite(eu_reg_2025_302_art_5), cite(eu_reg_2025_302_annex_i_2_10), cite(eu_reg_2025_302_annex_ii_2_10)]).
test(reclassification_does_not_name_field_3_4) :-
    incident_field_requirement([], major_incident_reclassified_as_non_major, incident_field_3_4, not_named_for_reclassification, _).
test(bad_arguments_are_listed_after_profile) :-
    findall(Result, incident_field_requirement(foo, bar, cyber_threat_field_1, Result, _), Results),
    Results == [input_problems([wrong_type(profile), wrong_type(report_type), wrong_type(incident_field)])].
test(unbound_field_is_wrong_type) :-
    incident_field_requirement([], initial_notification, _, input_problems([wrong_type(incident_field)]), []).
test(field_type_of_cyber_threat_field_5) :-
    report_field_type(cyber_threat_field_5, lei_code, [cite(eu_reg_2025_302_art_8_1), cite(eu_reg_2025_302_annex_iv_5)]).
test(field_type_of_incident_field_3_15) :-
    report_field_type(incident_field_3_15, duration_days_hours_minutes, [cite(eu_reg_2025_302_art_1_5), cite(eu_reg_2025_302_annex_ii_3_15)]).
test(field_type_of_unknown_field) :-
    report_field_type(foo, input_problems([wrong_type(report_field)]), []).
test(intermediate_duties) :-
    incident_report_duties([attribute(accurate_data_available, false), attribute(previously_provided_information_changed, true), attribute(competent_authority_requested_individual_report, false)], intermediate_report, Result, _),
    Result == duties([use_annex_i_template, complete_required_fields, ensure_complete_and_accurate, provide_estimated_values, update_previously_provided_information, follow_annex_ii_glossary]).
test(initial_duties_name_first_missing_key) :-
    incident_report_duties([attribute(competent_authority_requested_individual_report, true)], initial_notification, indeterminate([accurate_data_available]), []).
test(final_duties_do_not_read_accurate_data) :-
    incident_report_duties([attribute(previously_provided_information_changed, false), attribute(competent_authority_requested_individual_report, true)], final_report, duties([use_annex_i_template, complete_required_fields, ensure_complete_and_accurate, follow_annex_ii_glossary, submit_individual_report_on_request]), _).
test(reclassification_duties) :-
    incident_report_duties([], major_incident_reclassified_as_non_major, duties([use_annex_i_template, complete_reclassification_fields, follow_annex_ii_glossary]), [cite(eu_reg_2025_302_art_5), cite(eu_reg_2025_302_art_1_5)]).
test(missed_time_limits_decide_alone) :-
    joint_submission_status([attribute(time_limits_met, false)], may_not_combine, [cite(eu_reg_2025_302_art_2)]).
test(absent_time_limits_named) :-
    joint_submission_status([attribute(regular_activities_recovered, true)], indeterminate([time_limits_met]), []).
test(joint_submission_may_combine) :-
    joint_submission_status([attribute(time_limits_met, true), attribute(root_cause_analysis_completed, true)], may_combine, _).
test(recurring_unsure_is_referred) :-
    recurring_incidents_status([attribute(providing_information_on_non_major_recurring_incidents, true), attribute(recurring_incidents_cumulatively_meet_major_conditions, unsure)], Result, []),
    Result == needs_legal_review(open_textured(recurring_incidents_cumulatively_meet_major_conditions, cite(eu_reg_2025_302_art_3)), [inputs_relied_on([providing_information_on_non_major_recurring_incidents - true, recurring_incidents_cumulatively_meet_major_conditions - unsure])]).
test(recurring_missing_fact_before_referral) :-
    recurring_incidents_status([attribute(recurring_incidents_cumulatively_meet_major_conditions, unsure)], indeterminate([providing_information_on_non_major_recurring_incidents]), []).
test(secure_channel_unable_names_now_able) :-
    secure_channel_status([attribute(able_to_use_secure_electronic_channel, false), attribute(competent_authority_requires_resubmission, true)], indeterminate([now_able_to_use_secure_electronic_channel]), []).
test(secure_channel_resubmit) :-
    secure_channel_status([attribute(able_to_use_secure_electronic_channel, false), attribute(competent_authority_requires_resubmission, true), attribute(now_able_to_use_secure_electronic_channel, true)], resubmit_through_secure_electronic_channel, [cite(eu_reg_2025_302_art_4_1), cite(eu_reg_2025_302_art_4_2)]).
test(reclassification_notified) :-
    reclassification_status([attribute(incident_previously_reported_as_major, true), attribute(entity_concluded_criteria_never_fulfilled, true)], notify_reclassification([incident_field_1_1, incident_field_2_10]), [cite(eu_reg_2025_302_art_5)]).
test(outsourcing_end_missing) :-
    outsourcing_notification_status([attribute(reporting_obligation_outsourced, false)], indeterminate([outsourcing_ended]), []).
test(aggregation_allowed) :-
    aggregated_reporting_status([attribute(provider_reporting_obligations_outsourced, true), attribute(incident_originates_from_third_party_ict_service_provider, true), attribute(provider_serves_more_than_one_entity_or_group, true), attribute(classified_major_by_each_covered_entity, true), attribute(affected_entities_in_single_member_state, true), attribute(covered_entities_supervised_by_same_authority, true), attribute(authorities_explicitly_permitted_aggregation, true), attribute(covered_entities_include_excluded_type, false)], may_aggregate, _).
test(excluded_type_bars_aggregation) :-
    aggregated_reporting_status([attribute(covered_entities_include_excluded_type, true)], may_not_aggregate, _).
test(cyber_threat_duties) :-
    cyber_threat_notification_duties([attribute(notifying_significant_cyber_threat, true)], duties([use_annex_iii_template, follow_annex_iv_glossary, ensure_complete_and_accurate]), _).
test(cyber_threat_field_9_missing) :-
    cyber_threat_field_requirement([], cyber_threat_field_9, indeterminate([second_contact_name_available]), []).
test(cyber_threat_field_1_required) :-
    cyber_threat_field_requirement([], cyber_threat_field_1, required, [cite(eu_reg_2025_302_art_8_1), cite(eu_reg_2025_302_annex_iii_1), cite(eu_reg_2025_302_annex_iv_1)]).
test(empty_profile_verdict_is_open) :-
    dora_incident_report_content_status([], open).

test(field_1_1_is_not_not_required, fail) :-
    incident_field_requirement([], initial_notification, incident_field_1_1, not_required, _).
