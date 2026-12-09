% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_content_dora_incident_report_content, [incident_field_requirement/5, report_field_type/3, incident_report_duties/4, joint_submission_status/3, recurring_incidents_status/3, secure_channel_status/3, reclassification_status/3, outsourcing_notification_status/3, aggregated_reporting_status/3, cyber_threat_notification_duties/3, cyber_threat_field_requirement/4, report_information_requirement/4, report_information_items/3, decide_dora_incident_report_content/2, dora_incident_report_content_status/2, dora_incident_report_content_checklist/2, dora_incident_report_content_decision_resolvable/1, dora_incident_report_content_status_values/1, required/0, may_complete_where_information_held/0, not_required/0, not_named_for_reclassification/0, alphanumeric/0, choice_single/0, choice_multiple/0, choice_multiple_iso_3166_country_codes/0, choice_iso_4217_currency_code/0, lei_code/0, iso_8601_utc_date_time/0, boolean_yes_or_no/0, numerical_integer/0, percentage/0, monetary/0, duration_days_hours_minutes/0, use_annex_i_template/0, complete_required_fields/0, complete_reclassification_fields/0, ensure_complete_and_accurate/0, provide_estimated_values/0, update_previously_provided_information/0, follow_annex_ii_glossary/0, submit_individual_report_on_request/0, use_annex_iii_template/0, follow_annex_iv_glossary/0, third_party_name/0, third_party_contact_details/0, third_party_identification_code/0, may_combine/0, may_not_combine/0, provide_in_aggregated_form/0, no_aggregation_duty/0, use_secure_electronic_channel/0, inform_through_other_agreed_secure_means/0, resubmit_through_secure_electronic_channel/0, no_reclassification_notification/0, inform_of_end_of_outsourcing/0, no_outsourcing_notification/0, may_aggregate/0, may_not_aggregate/0, no_cyber_threat_template_duty/0, required_where_applicable/0, required_where_available/0, not_named_for_this_document/0, duties/1, notify_reclassification/1, inform_of_outsourcing/1, items/1, minimum_items/1, item/2, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, input_problems/1, wrong_type/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_keys/2]).
:- use_module(library(reif), [(=)/3]).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__eu_dora_incident_report_content_kernel, [dora_incident_report_content_input_problems/2]).
:- use_module(m__eu_dora_incident_report_content_citations, [implements/1]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(library(reif), [if_/3, memberd_t/3]).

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

required_where_applicable.

required_where_available.

not_named_for_this_document.

duties(DutyList) :-
    clausal_is_list(DutyList).

notify_reclassification(FieldList) :-
    clausal_is_list(FieldList).

inform_of_outsourcing(ItemList) :-
    clausal_is_list(ItemList).

items(ItemList) :-
    clausal_is_list(ItemList).

minimum_items(ItemList) :-
    clausal_is_list(ItemList).

item(InformationItem, Qualifier) :-
    atom(InformationItem),
    atom(Qualifier).

indeterminate(MissingKeys) :-
    clausal_is_list(MissingKeys).

needs_legal_review(open_textured(_ReasonKey, _ReasonCitation), Context) :-
    clausal_is_list(Context).

open_textured(InputKey, cite(_CitationKey)) :-
    atom(InputKey).

inputs_relied_on(PairList) :-
    clausal_is_list(PairList).

input_problems(ProblemList) :-
    clausal_is_list(ProblemList).

wrong_type(ArgumentName) :-
    atom(ArgumentName).

incident_field_row(incident_field_1_1, yes, yes, yes, [], choice_single, cite(eu_reg_2025_302_annex_i_1_1), cite(eu_reg_2025_302_annex_ii_1_1)).
incident_field_row(incident_field_1_2, yes, yes, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_i_1_2), cite(eu_reg_2025_302_annex_ii_1_2)).
incident_field_row(incident_field_1_3, yes, yes, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_i_1_3), cite(eu_reg_2025_302_annex_ii_1_3)).
incident_field_row(incident_field_1_4, yes, yes, yes, [], choice_multiple, cite(eu_reg_2025_302_annex_i_1_4), cite(eu_reg_2025_302_annex_ii_1_4)).
incident_field_row(incident_field_1_5, yes_if, yes_if, yes_if, [affected_entity_differs_from_submitting_entity], alphanumeric, cite(eu_reg_2025_302_annex_i_1_5), cite(eu_reg_2025_302_annex_ii_1_5)).
incident_field_row(incident_field_1_6, yes_if, yes_if, yes_if, [affected_entity_differs_from_submitting_entity], lei_code, cite(eu_reg_2025_302_annex_i_1_6), cite(eu_reg_2025_302_annex_ii_1_6)).
incident_field_row(incident_field_1_7, yes, yes, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_i_1_7), cite(eu_reg_2025_302_annex_ii_1_7)).
incident_field_row(incident_field_1_8, yes, yes, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_i_1_8), cite(eu_reg_2025_302_annex_ii_1_8)).
incident_field_row(incident_field_1_9, yes, yes, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_i_1_9), cite(eu_reg_2025_302_annex_ii_1_9)).
incident_field_row(incident_field_1_10, yes, yes, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_i_1_10), cite(eu_reg_2025_302_annex_ii_1_10)).
incident_field_row(incident_field_1_11, yes, yes, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_i_1_11), cite(eu_reg_2025_302_annex_ii_1_11)).
incident_field_row(incident_field_1_12, yes, yes, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_i_1_12), cite(eu_reg_2025_302_annex_ii_1_12)).
incident_field_row(incident_field_1_13, yes_if, yes_if, yes_if, [financial_entity_belongs_to_group], alphanumeric, cite(eu_reg_2025_302_annex_i_1_13), cite(eu_reg_2025_302_annex_ii_1_13)).
incident_field_row(incident_field_1_14, yes_if, yes_if, yes_if, [financial_entity_belongs_to_group], lei_code, cite(eu_reg_2025_302_annex_i_1_14), cite(eu_reg_2025_302_annex_ii_1_14)).
incident_field_row(incident_field_1_15, yes, yes, yes, [], choice_iso_4217_currency_code, cite(eu_reg_2025_302_annex_i_1_15), cite(eu_reg_2025_302_annex_ii_1_15)).
incident_field_row(incident_field_2_1, yes, yes, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_i_2_1), cite(eu_reg_2025_302_annex_ii_2_1)).
incident_field_row(incident_field_2_2, yes, yes, yes, [], iso_8601_utc_date_time, cite(eu_reg_2025_302_annex_i_2_2), cite(eu_reg_2025_302_annex_ii_2_2)).
incident_field_row(incident_field_2_3, yes, yes, yes, [], iso_8601_utc_date_time, cite(eu_reg_2025_302_annex_i_2_3), cite(eu_reg_2025_302_annex_ii_2_3)).
incident_field_row(incident_field_2_4, yes, yes, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_i_2_4), cite(eu_reg_2025_302_annex_ii_2_4)).
incident_field_row(incident_field_2_5, yes, yes, yes, [], choice_multiple, cite(eu_reg_2025_302_annex_i_2_5), cite(eu_reg_2025_302_annex_ii_2_5)).
incident_field_row(incident_field_2_6, yes_if, yes_if, yes_if, [geographical_spread_threshold_met], choice_multiple_iso_3166_country_codes, cite(eu_reg_2025_302_annex_i_2_6), cite(eu_reg_2025_302_annex_ii_2_6)).
incident_field_row(incident_field_2_7, yes, yes, yes, [], choice_single, cite(eu_reg_2025_302_annex_i_2_7), cite(eu_reg_2025_302_annex_ii_2_7)).
incident_field_row(incident_field_2_8, yes_if, yes_if, yes_if, [incident_originates_from_third_party_provider_or_other_financial_entity], alphanumeric, cite(eu_reg_2025_302_annex_i_2_8), cite(eu_reg_2025_302_annex_ii_2_8)).
incident_field_row(incident_field_2_9, yes, yes, yes, [], boolean_yes_or_no, cite(eu_reg_2025_302_annex_i_2_9), cite(eu_reg_2025_302_annex_ii_2_9)).
incident_field_row(incident_field_2_10, yes_if, yes_if, yes_if, [other_information_not_covered_by_template], alphanumeric, cite(eu_reg_2025_302_annex_i_2_10), cite(eu_reg_2025_302_annex_ii_2_10)).
incident_field_row(incident_field_3_1, no, yes_if, yes_if, [competent_authority_reference_code_provided], alphanumeric, cite(eu_reg_2025_302_annex_i_3_1), cite(eu_reg_2025_302_annex_ii_3_1)).
incident_field_row(incident_field_3_2, no, yes, yes, [], iso_8601_utc_date_time, cite(eu_reg_2025_302_annex_i_3_2), cite(eu_reg_2025_302_annex_ii_3_2)).
incident_field_row(incident_field_3_3, no, yes_if, yes_if, [incident_caused_service_downtime], iso_8601_utc_date_time, cite(eu_reg_2025_302_annex_i_3_3), cite(eu_reg_2025_302_annex_ii_3_3)).
incident_field_row(incident_field_3_4, no, yes, yes, [], numerical_integer, cite(eu_reg_2025_302_annex_i_3_4), cite(eu_reg_2025_302_annex_ii_3_4)).
incident_field_row(incident_field_3_5, no, yes, yes, [], percentage, cite(eu_reg_2025_302_annex_i_3_5), cite(eu_reg_2025_302_annex_ii_3_5)).
incident_field_row(incident_field_3_6, no, yes, yes, [], numerical_integer, cite(eu_reg_2025_302_annex_i_3_6), cite(eu_reg_2025_302_annex_ii_3_6)).
incident_field_row(incident_field_3_7, no, yes, yes, [], percentage, cite(eu_reg_2025_302_annex_i_3_7), cite(eu_reg_2025_302_annex_ii_3_7)).
incident_field_row(incident_field_3_8, no, yes_if, yes_if, [relevant_clients_or_financial_counterparts_threshold_met], boolean_yes_or_no, cite(eu_reg_2025_302_annex_i_3_8), cite(eu_reg_2025_302_annex_ii_3_8)).
incident_field_row(incident_field_3_9, no, yes_if, yes_if, [transactions_affected], numerical_integer, cite(eu_reg_2025_302_annex_i_3_9), cite(eu_reg_2025_302_annex_ii_3_9)).
incident_field_row(incident_field_3_10, no, yes_if, yes_if, [transactions_affected], percentage, cite(eu_reg_2025_302_annex_i_3_10), cite(eu_reg_2025_302_annex_ii_3_10)).
incident_field_row(incident_field_3_11, no, yes_if, yes_if, [transactions_affected], monetary, cite(eu_reg_2025_302_annex_i_3_11), cite(eu_reg_2025_302_annex_ii_3_11)).
incident_field_row(incident_field_3_12, no, yes, yes, [], choice_multiple, cite(eu_reg_2025_302_annex_i_3_12), cite(eu_reg_2025_302_annex_ii_3_12)).
incident_field_row(incident_field_3_13, no, yes_if, yes_if, [reputational_impact_threshold_met], choice_multiple, cite(eu_reg_2025_302_annex_i_3_13), cite(eu_reg_2025_302_annex_ii_3_13)).
incident_field_row(incident_field_3_14, no, yes_if, yes_if, [reputational_impact_threshold_met], alphanumeric, cite(eu_reg_2025_302_annex_i_3_14), cite(eu_reg_2025_302_annex_ii_3_14)).
incident_field_row(incident_field_3_15, no, yes, yes, [], duration_days_hours_minutes, cite(eu_reg_2025_302_annex_i_3_15), cite(eu_reg_2025_302_annex_ii_3_15)).
incident_field_row(incident_field_3_16, no, yes_if, yes_if, [incident_caused_service_downtime], duration_days_hours_minutes, cite(eu_reg_2025_302_annex_i_3_16), cite(eu_reg_2025_302_annex_ii_3_16)).
incident_field_row(incident_field_3_17, no, yes_if, yes_if, [duration_and_service_downtime_threshold_met], choice_single, cite(eu_reg_2025_302_annex_i_3_17), cite(eu_reg_2025_302_annex_ii_3_17)).
incident_field_row(incident_field_3_18, no, yes_if, yes_if, [geographical_spread_threshold_met], choice_multiple, cite(eu_reg_2025_302_annex_i_3_18), cite(eu_reg_2025_302_annex_ii_3_18)).
incident_field_row(incident_field_3_19, no, yes_if, yes_if, [geographical_spread_threshold_met], alphanumeric, cite(eu_reg_2025_302_annex_i_3_19), cite(eu_reg_2025_302_annex_ii_3_19)).
incident_field_row(incident_field_3_20, no, yes_if, yes_if, [data_losses_threshold_met], choice_multiple, cite(eu_reg_2025_302_annex_i_3_20), cite(eu_reg_2025_302_annex_ii_3_20)).
incident_field_row(incident_field_3_21, no, yes_if, yes_if, [data_losses_threshold_met], alphanumeric, cite(eu_reg_2025_302_annex_i_3_21), cite(eu_reg_2025_302_annex_ii_3_21)).
incident_field_row(incident_field_3_22, no, yes, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_i_3_22), cite(eu_reg_2025_302_annex_ii_3_22)).
incident_field_row(incident_field_3_23, no, yes, yes, [], choice_multiple, cite(eu_reg_2025_302_annex_i_3_23), cite(eu_reg_2025_302_annex_ii_3_23)).
incident_field_row(incident_field_3_24, no, yes_if, yes_if, [other_incident_type_selected], alphanumeric, cite(eu_reg_2025_302_annex_i_3_24), cite(eu_reg_2025_302_annex_ii_3_24)).
incident_field_row(incident_field_3_25, no, yes_if, yes_if, [cybersecurity_related_incident_type_selected], choice_multiple, cite(eu_reg_2025_302_annex_i_3_25), cite(eu_reg_2025_302_annex_ii_3_25)).
incident_field_row(incident_field_3_26, no, yes_if, yes_if, [cybersecurity_related_incident_type_selected, other_threat_technique_selected], alphanumeric, cite(eu_reg_2025_302_annex_i_3_26), cite(eu_reg_2025_302_annex_ii_3_26)).
incident_field_row(incident_field_3_27, no, yes, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_i_3_27), cite(eu_reg_2025_302_annex_ii_3_27)).
incident_field_row(incident_field_3_28, no, yes, yes, [], choice_single, cite(eu_reg_2025_302_annex_i_3_28), cite(eu_reg_2025_302_annex_ii_3_28)).
incident_field_row(incident_field_3_29, no, yes_if, yes_if, [infrastructure_components_affected], alphanumeric, cite(eu_reg_2025_302_annex_i_3_29), cite(eu_reg_2025_302_annex_ii_3_29)).
incident_field_row(incident_field_3_30, no, yes, yes, [], choice_single, cite(eu_reg_2025_302_annex_i_3_30), cite(eu_reg_2025_302_annex_ii_3_30)).
incident_field_row(incident_field_3_31, no, yes, yes, [], choice_multiple, cite(eu_reg_2025_302_annex_i_3_31), cite(eu_reg_2025_302_annex_ii_3_31)).
incident_field_row(incident_field_3_32, no, yes_if, yes_if, [other_authorities_informed], alphanumeric, cite(eu_reg_2025_302_annex_i_3_32), cite(eu_reg_2025_302_annex_ii_3_32)).
incident_field_row(incident_field_3_33, no, yes, yes, [], boolean_yes_or_no, cite(eu_reg_2025_302_annex_i_3_33), cite(eu_reg_2025_302_annex_ii_3_33)).
incident_field_row(incident_field_3_34, no, yes_if, yes_if, [temporary_actions_taken_or_planned], alphanumeric, cite(eu_reg_2025_302_annex_i_3_34), cite(eu_reg_2025_302_annex_ii_3_34)).
incident_field_row(incident_field_3_35, no, yes_if, yes_if, [cybersecurity_related_incident_type_selected], alphanumeric, cite(eu_reg_2025_302_annex_i_3_35), cite(eu_reg_2025_302_annex_ii_3_35)).
incident_field_row(incident_field_4_1, no, no, yes, [], choice_multiple, cite(eu_reg_2025_302_annex_i_4_1), cite(eu_reg_2025_302_annex_ii_4_1)).
incident_field_row(incident_field_4_2, no, no, yes, [], choice_multiple, cite(eu_reg_2025_302_annex_i_4_2), cite(eu_reg_2025_302_annex_ii_4_2)).
incident_field_row(incident_field_4_3, no, no, yes, [], choice_multiple, cite(eu_reg_2025_302_annex_i_4_3), cite(eu_reg_2025_302_annex_ii_4_3)).
incident_field_row(incident_field_4_4, no, no, yes_if, [other_root_cause_type_selected], alphanumeric, cite(eu_reg_2025_302_annex_i_4_4), cite(eu_reg_2025_302_annex_ii_4_4)).
incident_field_row(incident_field_4_5, no, no, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_i_4_5), cite(eu_reg_2025_302_annex_ii_4_5)).
incident_field_row(incident_field_4_6, no, no, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_i_4_6), cite(eu_reg_2025_302_annex_ii_4_6)).
incident_field_row(incident_field_4_7, no, no, yes, [], iso_8601_utc_date_time, cite(eu_reg_2025_302_annex_i_4_7), cite(eu_reg_2025_302_annex_ii_4_7)).
incident_field_row(incident_field_4_8, no, no, yes, [], iso_8601_utc_date_time, cite(eu_reg_2025_302_annex_i_4_8), cite(eu_reg_2025_302_annex_ii_4_8)).
incident_field_row(incident_field_4_9, no, no, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_i_4_9), cite(eu_reg_2025_302_annex_ii_4_9)).
incident_field_row(incident_field_4_10, no, no, yes_if, [risk_to_critical_functions_for_resolution], alphanumeric, cite(eu_reg_2025_302_annex_i_4_10), cite(eu_reg_2025_302_annex_ii_4_10)).
incident_field_row(incident_field_4_11, no, no, yes_if, [resolvability_affected], alphanumeric, cite(eu_reg_2025_302_annex_i_4_11), cite(eu_reg_2025_302_annex_ii_4_11)).
incident_field_row(incident_field_4_12, no, no, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_i_4_12), cite(eu_reg_2025_302_annex_ii_4_12)).
incident_field_row(incident_field_4_13, no, no, yes, [], monetary, cite(eu_reg_2025_302_annex_i_4_13), cite(eu_reg_2025_302_annex_ii_4_13)).
incident_field_row(incident_field_4_14, no, no, yes, [], monetary, cite(eu_reg_2025_302_annex_i_4_14), cite(eu_reg_2025_302_annex_ii_4_14)).
incident_field_row(incident_field_4_15, no, no, yes_if, [major_incident_comprises_recurring_incidents], alphanumeric, cite(eu_reg_2025_302_annex_i_4_15), cite(eu_reg_2025_302_annex_ii_4_15)).
incident_field_row(incident_field_4_16, no, no, yes_if, [major_incident_comprises_recurring_incidents], iso_8601_utc_date_time, cite(eu_reg_2025_302_annex_i_4_16), cite(eu_reg_2025_302_annex_ii_4_16)).

cyber_threat_field_row(cyber_threat_field_1, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_iii_1), cite(eu_reg_2025_302_annex_iv_1)).
cyber_threat_field_row(cyber_threat_field_2, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_iii_2), cite(eu_reg_2025_302_annex_iv_2)).
cyber_threat_field_row(cyber_threat_field_3, yes_if, [report_not_provided_by_affected_entity_directly], choice_multiple, cite(eu_reg_2025_302_annex_iii_3), cite(eu_reg_2025_302_annex_iv_3)).
cyber_threat_field_row(cyber_threat_field_4, yes_if, [notifying_entity_differs_from_submitting_entity], alphanumeric, cite(eu_reg_2025_302_annex_iii_4), cite(eu_reg_2025_302_annex_iv_4)).
cyber_threat_field_row(cyber_threat_field_5, yes_if, [notifying_entity_differs_from_submitting_entity], lei_code, cite(eu_reg_2025_302_annex_iii_5), cite(eu_reg_2025_302_annex_iv_5)).
cyber_threat_field_row(cyber_threat_field_6, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_iii_6), cite(eu_reg_2025_302_annex_iv_6)).
cyber_threat_field_row(cyber_threat_field_7, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_iii_7), cite(eu_reg_2025_302_annex_iv_7)).
cyber_threat_field_row(cyber_threat_field_8, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_iii_8), cite(eu_reg_2025_302_annex_iv_8)).
cyber_threat_field_row(cyber_threat_field_9, yes_if, [second_contact_name_available], alphanumeric, cite(eu_reg_2025_302_annex_iii_9), cite(eu_reg_2025_302_annex_iv_9)).
cyber_threat_field_row(cyber_threat_field_10, yes_if, [second_contact_email_available], alphanumeric, cite(eu_reg_2025_302_annex_iii_10), cite(eu_reg_2025_302_annex_iv_10)).
cyber_threat_field_row(cyber_threat_field_11, yes_if, [second_contact_telephone_available], alphanumeric, cite(eu_reg_2025_302_annex_iii_11), cite(eu_reg_2025_302_annex_iv_11)).
cyber_threat_field_row(cyber_threat_field_12, yes, [], iso_8601_utc_date_time, cite(eu_reg_2025_302_annex_iii_12), cite(eu_reg_2025_302_annex_iv_12)).
cyber_threat_field_row(cyber_threat_field_13, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_iii_13), cite(eu_reg_2025_302_annex_iv_13)).
cyber_threat_field_row(cyber_threat_field_14, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_iii_14), cite(eu_reg_2025_302_annex_iv_14)).
cyber_threat_field_row(cyber_threat_field_15, yes, [], choice_multiple, cite(eu_reg_2025_302_annex_iii_15), cite(eu_reg_2025_302_annex_iv_15)).
cyber_threat_field_row(cyber_threat_field_16, yes, [], choice_single, cite(eu_reg_2025_302_annex_iii_16), cite(eu_reg_2025_302_annex_iv_16)).
cyber_threat_field_row(cyber_threat_field_17, yes, [], alphanumeric, cite(eu_reg_2025_302_annex_iii_17), cite(eu_reg_2025_302_annex_iv_17)).
cyber_threat_field_row(cyber_threat_field_18, yes_if, [other_stakeholders_informed_of_threat], alphanumeric, cite(eu_reg_2025_302_annex_iii_18), cite(eu_reg_2025_302_annex_iv_18)).
cyber_threat_field_row(cyber_threat_field_19, yes_if, [indicators_of_compromise_available], alphanumeric, cite(eu_reg_2025_302_annex_iii_19), cite(eu_reg_2025_302_annex_iv_19)).
cyber_threat_field_row(cyber_threat_field_20, yes_if, [other_threat_information_available], alphanumeric, cite(eu_reg_2025_302_annex_iii_20), cite(eu_reg_2025_302_annex_iv_20)).

reclassification_fields([incident_field_1_1, incident_field_2_10], cite(eu_reg_2025_302_art_5)).

information_row(1, type_of_submission, required, cite(eu_reg_2025_301_art_1_a)).
information_row(1, financial_entity_name_lei_code_and_type, required, cite(eu_reg_2025_301_art_1_b)).
information_row(1, submitting_entity_name_and_identification_code, required, cite(eu_reg_2025_301_art_1_c)).
information_row(1, covered_financial_entities_names_and_lei_codes, required_where_applicable, cite(eu_reg_2025_301_art_1_d)).
information_row(1, contact_details_of_persons_responsible_for_communication, required, cite(eu_reg_2025_301_art_1_e)).
information_row(1, parent_undertaking_of_group_identification, required_where_applicable, cite(eu_reg_2025_301_art_1_f)).
information_row(1, currency_of_amounts, required_where_applicable, cite(eu_reg_2025_301_art_1_g)).
information_row(2, incident_reference_code_assigned_by_financial_entity, required, cite(eu_reg_2025_301_art_2_a)).
information_row(2, detection_date_time_and_classification, required, cite(eu_reg_2025_301_art_2_b)).
information_row(2, description_of_incident, required, cite(eu_reg_2025_301_art_2_c)).
information_row(2, criteria_for_classification_as_major, required, cite(eu_reg_2025_301_art_2_d)).
information_row(2, impacted_member_states, required, cite(eu_reg_2025_301_art_2_e)).
information_row(2, how_incident_was_discovered, required, cite(eu_reg_2025_301_art_2_f)).
information_row(2, origin_of_incident, required_where_available, cite(eu_reg_2025_301_art_2_g)).
information_row(2, business_continuity_plan_activation, required, cite(eu_reg_2025_301_art_2_h)).
information_row(2, reclassification_from_major_to_non_major, required_where_applicable, cite(eu_reg_2025_301_art_2_i)).
information_row(2, any_other_relevant_information, required_where_available, cite(eu_reg_2025_301_art_2_j)).
information_row(3, incident_reference_code_provided_by_competent_authority, required_where_applicable, cite(eu_reg_2025_301_art_3_a)).
information_row(3, occurrence_date_and_time, required, cite(eu_reg_2025_301_art_3_b)).
information_row(3, recovery_of_regular_activities_date_and_time, required_where_applicable, cite(eu_reg_2025_301_art_3_c)).
information_row(3, how_classification_criteria_were_fulfilled, required, cite(eu_reg_2025_301_art_3_d)).
information_row(3, type_of_incident, required, cite(eu_reg_2025_301_art_3_e)).
information_row(3, threats_and_techniques_used_by_threat_actor, required_where_applicable, cite(eu_reg_2025_301_art_3_f)).
information_row(3, affected_functional_areas_and_business_processes, required, cite(eu_reg_2025_301_art_3_g)).
information_row(3, affected_infrastructure_components, required, cite(eu_reg_2025_301_art_3_h)).
information_row(3, impact_on_financial_interest_of_clients, required, cite(eu_reg_2025_301_art_3_i)).
information_row(3, reporting_to_other_authorities, required, cite(eu_reg_2025_301_art_3_j)).
information_row(3, temporary_actions_or_measures_to_recover, required, cite(eu_reg_2025_301_art_3_k)).
information_row(3, information_on_indicators_of_compromise, required_where_applicable, cite(eu_reg_2025_301_art_3_l)).
information_row(4, root_causes, required, cite(eu_reg_2025_301_art_4_a)).
information_row(4, resolution_and_root_cause_addressed_dates_and_times, required, cite(eu_reg_2025_301_art_4_b)).
information_row(4, resolution_of_incident, required, cite(eu_reg_2025_301_art_4_c)).
information_row(4, information_relevant_for_resolution_authorities, required_where_applicable, cite(eu_reg_2025_301_art_4_d)).
information_row(4, costs_losses_and_financial_recoveries, required, cite(eu_reg_2025_301_art_4_e)).
information_row(4, recurring_incidents_information, required_where_applicable, cite(eu_reg_2025_301_art_4_f)).
information_row(6, general_information_about_notifying_financial_entity, required, cite(eu_reg_2025_301_art_6_a)).
information_row(6, cyber_threat_detection_date_time_and_other_timestamps, required, cite(eu_reg_2025_301_art_6_b)).
information_row(6, description_of_cyber_threat, required, cite(eu_reg_2025_301_art_6_c)).
information_row(6, potential_impact_of_cyber_threat, required, cite(eu_reg_2025_301_art_6_d)).
information_row(6, classification_criteria_that_would_have_triggered_major_incident_report, required, cite(eu_reg_2025_301_art_6_e)).
information_row(6, cyber_threat_status_and_changes_in_threat_activity, required, cite(eu_reg_2025_301_art_6_f)).
information_row(6, actions_taken_to_prevent_materialisation, required_where_applicable, cite(eu_reg_2025_301_art_6_g)).
information_row(6, notification_of_cyber_threat_to_other_entities_or_authorities, required, cite(eu_reg_2025_301_art_6_h)).
information_row(6, information_on_indicators_of_compromise, required_where_applicable, cite(eu_reg_2025_301_art_6_i)).
information_row(6, any_other_relevant_information, required_where_available, cite(eu_reg_2025_301_art_6_j)).

article_lead(1, cite(eu_reg_2025_301_art_1)).
article_lead(2, cite(eu_reg_2025_301_art_2)).
article_lead(3, cite(eu_reg_2025_301_art_3)).
article_lead(4, cite(eu_reg_2025_301_art_4)).
article_lead(6, cite(eu_reg_2025_301_art_6)).

document_articles(initial_notification, [1, 2]).
document_articles(intermediate_report, [1, 3]).
document_articles(final_report, [1, 4]).
document_articles(voluntary_notification, [6]).

report_types([initial_notification, intermediate_report, final_report, major_incident_reclassified_as_non_major]).

documents([initial_notification, intermediate_report, final_report, voluntary_notification]).

incident_fields(Fields) :-
    findall(Field, incident_field_row(Field, _, _, _, _, _, _, _), Fields).

cyber_threat_fields(Fields) :-
    findall(Field, cyber_threat_field_row(Field, _, _, _, _, _), Fields).

report_fields(Fields) :-
    incident_fields(IncidentFields),
    cyber_threat_fields(CyberThreatFields),
    append(IncidentFields, CyberThreatFields, Fields).

information_items(Items) :-
    findall(Item, information_row(_, Item, _, _), Items).

enumeration_t(Argument, _, false) :-
    var(Argument).
enumeration_t(Argument, Enumeration, Truth) :-
    nonvar(Argument),
    memberd_t(Argument, Enumeration, Truth).

argument_problems(Argument, Enumeration, Name, Problems) :-
    enumeration_t(Argument, Enumeration, Known),
    argument_problem(Known, Name, Problems).

argument_problem(true, _, []).
argument_problem(false, Name, [wrong_type(Name)]).

key_reading(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_reading(Profile, Key, present(Value)) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

first_missing(_, [], none_missing).
first_missing(Profile, [Key|Keys], Outcome) :-
    key_reading(Profile, Key, Reading),
    missing_step(Reading, Key, Profile, Keys, Outcome).

missing_step(absent, Key, _, _, missing(Key)).
missing_step(present(_), _, Profile, Keys, Outcome) :-
    first_missing(Profile, Keys, Outcome).

profile_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
profile_answer([], Decision, Profile, Result, Citations) :-
    call(Decision, Profile, Result, Citations).

condition_test(Profile, [Key], ReferralCitation, Outcome) :-
    key_reading(Profile, Key, Reading),
    single_condition(Reading, Key, ReferralCitation, Outcome).
condition_test(Profile, [FirstKey, SecondKey], _, Outcome) :-
    key_reading(Profile, FirstKey, FirstReading),
    key_reading(Profile, SecondKey, SecondReading),
    two_conditions(FirstReading, SecondReading, FirstKey, SecondKey, Outcome).

single_condition(present(true), _, _, condition_holds(true)).
single_condition(present(false), _, _, condition_holds(false)).
single_condition(absent, Key, _, condition_status(indeterminate([Key]))).
single_condition(present(unsure), Key, ReferralCitation, condition_status(needs_legal_review(open_textured(Key, ReferralCitation), [inputs_relied_on([Key - unsure])]))) :-
    implements(eu_reg_2025_302_art_1_5).

two_conditions(present(false), _, _, _, condition_holds(false)).
two_conditions(FirstReading, present(false), _, _, condition_holds(false)) :-
    dif(FirstReading, present(false)).
two_conditions(absent, SecondReading, FirstKey, _, condition_status(indeterminate([FirstKey]))) :-
    dif(SecondReading, present(false)).
two_conditions(present(true), absent, _, SecondKey, condition_status(indeterminate([SecondKey]))).
two_conditions(present(true), present(true), _, _, condition_holds(true)).

conditional_outcome(condition_holds(true), Holding, final(Holding)).
conditional_outcome(condition_holds(false), _, final(not_required)).
conditional_outcome(condition_status(Status), _, status(Status)).

outcome_answer(final(Result), Citations, Result, Citations).
outcome_answer(status(Status), _, Status, []).

incident_field_requirement(Profile, ReportType, IncidentField, Result, Citations) :-
    dora_incident_report_content_input_problems(Profile, ProfileProblems),
    report_types(ReportTypes),
    argument_problems(ReportType, ReportTypes, report_type, ReportTypeProblems),
    incident_fields(IncidentFields),
    argument_problems(IncidentField, IncidentFields, incident_field, FieldProblems),
    append(ProfileProblems, ReportTypeProblems, EarlierProblems),
    append(EarlierProblems, FieldProblems, Problems),
    field_requirement_answer(Problems, Profile, ReportType, IncidentField, Result, Citations).

field_requirement_answer([Problem|Problems], _, _, _, input_problems([Problem|Problems]), []).
field_requirement_answer([], Profile, ReportType, IncidentField, Result, Citations) :-
    field_answer(ReportType, Profile, IncidentField, Result, Citations).

field_answer(major_incident_reclassified_as_non_major, _, Field, Result, [ArticleCitation, AnnexOne, AnnexTwo]) :-
    implements(eu_reg_2025_302_art_5),
    reclassification_fields(NamedFields, ArticleCitation),
    incident_field_row(Field, _, _, _, _, _, AnnexOne, AnnexTwo),
    memberd_t(Field, NamedFields, Named),
    named_for_reclassification(Named, Result).
field_answer(ReportType, Profile, Field, Result, Citations) :-
    implements(eu_reg_2025_302_art_1_1),
    report_point(ReportType, Point),
    incident_field_row(Field, Initial, Intermediate, Final, Conditions, _, AnnexOne, AnnexTwo),
    report_columns(ReportType, Initial, Intermediate, Final, Column, LaterColumns),
    column_outcome(Column, LaterColumns, Profile, Conditions, AnnexTwo, Outcome),
    outcome_answer(Outcome, [cite(eu_reg_2025_302_art_1_1), Point, cite(eu_reg_2025_302_art_1_5), AnnexOne, AnnexTwo], Result, Citations).

named_for_reclassification(true, required).
named_for_reclassification(false, not_named_for_reclassification).

report_point(initial_notification, cite(eu_reg_2025_302_art_1_1_a)).
report_point(intermediate_report, cite(eu_reg_2025_302_art_1_1_b)).
report_point(final_report, cite(eu_reg_2025_302_art_1_1_c)).

report_columns(initial_notification, Initial, Intermediate, Final, Initial, [Intermediate, Final]).
report_columns(intermediate_report, _, Intermediate, Final, Intermediate, [Final]).
report_columns(final_report, _, _, Final, Final, []).

column_outcome(yes, _, _, _, _, final(required)) :-
    implements(eu_reg_2025_302_art_1_5).
column_outcome(yes_if, _, Profile, Conditions, ReferralCitation, Outcome) :-
    implements(eu_reg_2025_302_art_1_5),
    condition_test(Profile, Conditions, ReferralCitation, Test),
    conditional_outcome(Test, required, Outcome).
column_outcome(no, LaterColumns, Profile, Conditions, ReferralCitation, Outcome) :-
    implements(eu_reg_2025_302_art_1_1_a),
    first_later_column(LaterColumns, LaterColumn),
    later_outcome(LaterColumn, Profile, Conditions, ReferralCitation, Outcome).

first_later_column([no|Columns], First) :-
    first_later_column(Columns, First).
first_later_column([yes|_], yes).
first_later_column([yes_if|_], yes_if).

later_outcome(yes, _, _, _, final(may_complete_where_information_held)) :-
    implements(eu_reg_2025_302_art_1_1_b).
later_outcome(yes_if, Profile, Conditions, ReferralCitation, Outcome) :-
    implements(eu_reg_2025_302_art_1_1_b),
    condition_test(Profile, Conditions, ReferralCitation, Test),
    conditional_outcome(Test, may_complete_where_information_held, Outcome).

report_field_type(ReportField, Result, Citations) :-
    report_fields(Fields),
    enumeration_t(ReportField, Fields, Known),
    field_type_answer(Known, ReportField, Result, Citations).

field_type_answer(false, _, input_problems([wrong_type(report_field)]), []).
field_type_answer(true, Field, FieldType, [cite(eu_reg_2025_302_art_1_5), AnnexTwo]) :-
    implements(eu_reg_2025_302_art_1_5),
    incident_field_row(Field, _, _, _, _, FieldType, _, AnnexTwo).
field_type_answer(true, Field, FieldType, [cite(eu_reg_2025_302_art_8_1), AnnexFour]) :-
    implements(eu_reg_2025_302_art_8_1),
    cyber_threat_field_row(Field, _, _, FieldType, _, AnnexFour).

incident_report_duties(Profile, ReportType, Result, Citations) :-
    dora_incident_report_content_input_problems(Profile, ProfileProblems),
    report_types(ReportTypes),
    argument_problems(ReportType, ReportTypes, report_type, ReportTypeProblems),
    append(ProfileProblems, ReportTypeProblems, Problems),
    duties_answer(Problems, Profile, ReportType, Result, Citations).

duties_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
duties_answer([], _, major_incident_reclassified_as_non_major, duties([use_annex_i_template, complete_reclassification_fields, follow_annex_ii_glossary]), [cite(eu_reg_2025_302_art_5), cite(eu_reg_2025_302_art_1_5)]) :-
    implements(eu_reg_2025_302_art_5).
duties_answer([], Profile, ReportType, Result, Citations) :-
    duty_keys(ReportType, Keys),
    first_missing(Profile, Keys, Missing),
    duties_by_missing(Missing, Profile, ReportType, Result, Citations).

duty_keys(initial_notification, [accurate_data_available, competent_authority_requested_individual_report]).
duty_keys(intermediate_report, [accurate_data_available, previously_provided_information_changed, competent_authority_requested_individual_report]).
duty_keys(final_report, [previously_provided_information_changed, competent_authority_requested_individual_report]).

duties_by_missing(missing(Key), _, _, indeterminate([Key]), []).
duties_by_missing(none_missing, Profile, ReportType, duties(Duties), Citations) :-
    implements(eu_reg_2025_302_art_1_1),
    estimate_duties(ReportType, Profile, Estimates),
    update_duties(ReportType, Profile, Updates),
    individual_duties(Profile, Individual),
    append([use_annex_i_template, complete_required_fields, ensure_complete_and_accurate], Estimates, FirstDuties),
    append(FirstDuties, Updates, SecondDuties),
    append(SecondDuties, [follow_annex_ii_glossary|Individual], Duties),
    duty_citations(ReportType, Citations).

estimate_duties(initial_notification, Profile, Estimates) :-
    implements(eu_reg_2025_302_art_1_3),
    profile_get(Profile, accurate_data_available, Accurate),
    estimate_duty(Accurate, Estimates).
estimate_duties(intermediate_report, Profile, Estimates) :-
    implements(eu_reg_2025_302_art_1_3),
    profile_get(Profile, accurate_data_available, Accurate),
    estimate_duty(Accurate, Estimates).
estimate_duties(final_report, _, []).

estimate_duty(false, [provide_estimated_values]).
estimate_duty(true, []).

update_duties(initial_notification, _, []).
update_duties(intermediate_report, Profile, Updates) :-
    implements(eu_reg_2025_302_art_1_4),
    profile_get(Profile, previously_provided_information_changed, Changed),
    update_duty(Changed, Updates).
update_duties(final_report, Profile, Updates) :-
    implements(eu_reg_2025_302_art_1_4),
    profile_get(Profile, previously_provided_information_changed, Changed),
    update_duty(Changed, Updates).

update_duty(true, [update_previously_provided_information]).
update_duty(false, []).

individual_duties(Profile, Individual) :-
    implements(eu_reg_2025_302_art_7_3),
    profile_get(Profile, competent_authority_requested_individual_report, Requested),
    individual_duty(Requested, Individual).

individual_duty(true, [submit_individual_report_on_request]).
individual_duty(false, []).

duty_citations(initial_notification, [cite(eu_reg_2025_302_art_1_1), cite(eu_reg_2025_302_art_1_1_a), cite(eu_reg_2025_302_art_1_2), cite(eu_reg_2025_302_art_1_3), cite(eu_reg_2025_302_art_1_5), cite(eu_reg_2025_302_art_7_3)]).
duty_citations(intermediate_report, [cite(eu_reg_2025_302_art_1_1), cite(eu_reg_2025_302_art_1_1_b), cite(eu_reg_2025_302_art_1_2), cite(eu_reg_2025_302_art_1_3), cite(eu_reg_2025_302_art_1_4), cite(eu_reg_2025_302_art_1_5), cite(eu_reg_2025_302_art_7_3)]).
duty_citations(final_report, [cite(eu_reg_2025_302_art_1_1), cite(eu_reg_2025_302_art_1_1_c), cite(eu_reg_2025_302_art_1_2), cite(eu_reg_2025_302_art_1_4), cite(eu_reg_2025_302_art_1_5), cite(eu_reg_2025_302_art_7_3)]).

joint_submission_status(Profile, Result, Citations) :-
    dora_incident_report_content_input_problems(Profile, Problems),
    profile_answer(Problems, joint_submission_decision, Profile, Result, Citations).

joint_submission_decision(Profile, Result, Citations) :-
    key_reading(Profile, time_limits_met, TimeLimits),
    key_reading(Profile, regular_activities_recovered, Recovered),
    key_reading(Profile, root_cause_analysis_completed, Completed),
    joint_submission_outcome(TimeLimits, Recovered, Completed, Result, Citations).

joint_submission_outcome(present(false), _, _, may_not_combine, [cite(eu_reg_2025_302_art_2)]) :-
    implements(eu_reg_2025_302_art_2).
joint_submission_outcome(TimeLimits, present(false), present(false), may_not_combine, [cite(eu_reg_2025_302_art_2)]) :-
    implements(eu_reg_2025_302_art_2),
    dif(TimeLimits, present(false)).
joint_submission_outcome(present(true), present(true), _, may_combine, [cite(eu_reg_2025_302_art_2)]) :-
    implements(eu_reg_2025_302_art_2).
joint_submission_outcome(present(true), Recovered, present(true), may_combine, [cite(eu_reg_2025_302_art_2)]) :-
    implements(eu_reg_2025_302_art_2),
    dif(Recovered, present(true)).
joint_submission_outcome(absent, Recovered, Completed, indeterminate([time_limits_met]), []) :-
    not_both_false(Recovered, Completed).
joint_submission_outcome(present(true), absent, Completed, indeterminate([regular_activities_recovered]), []) :-
    dif(Completed, present(true)).
joint_submission_outcome(present(true), present(false), absent, indeterminate([root_cause_analysis_completed]), []).

not_both_false(present(true), _).
not_both_false(absent, _).
not_both_false(present(false), Completed) :-
    dif(Completed, present(false)).

recurring_incidents_status(Profile, Result, Citations) :-
    dora_incident_report_content_input_problems(Profile, Problems),
    profile_answer(Problems, recurring_incidents_decision, Profile, Result, Citations).

recurring_incidents_decision(Profile, Result, Citations) :-
    key_reading(Profile, providing_information_on_non_major_recurring_incidents, Providing),
    key_reading(Profile, recurring_incidents_cumulatively_meet_major_conditions, Cumulative),
    recurring_incidents_outcome(Providing, Cumulative, Result, Citations).

recurring_incidents_outcome(present(false), _, no_aggregation_duty, [cite(eu_reg_2025_302_art_3)]) :-
    implements(eu_reg_2025_302_art_3).
recurring_incidents_outcome(Providing, present(false), no_aggregation_duty, [cite(eu_reg_2025_302_art_3)]) :-
    implements(eu_reg_2025_302_art_3),
    dif(Providing, present(false)).
recurring_incidents_outcome(absent, Cumulative, indeterminate([providing_information_on_non_major_recurring_incidents]), []) :-
    dif(Cumulative, present(false)).
recurring_incidents_outcome(present(true), absent, indeterminate([recurring_incidents_cumulatively_meet_major_conditions]), []).
recurring_incidents_outcome(present(true), present(unsure), needs_legal_review(open_textured(recurring_incidents_cumulatively_meet_major_conditions, cite(eu_reg_2025_302_art_3)), [inputs_relied_on([providing_information_on_non_major_recurring_incidents - true, recurring_incidents_cumulatively_meet_major_conditions - unsure])]), []) :-
    implements(eu_reg_2025_302_art_3).
recurring_incidents_outcome(present(true), present(true), provide_in_aggregated_form, [cite(eu_reg_2025_302_art_3)]) :-
    implements(eu_reg_2025_302_art_3).

secure_channel_status(Profile, Result, Citations) :-
    dora_incident_report_content_input_problems(Profile, Problems),
    profile_answer(Problems, secure_channel_decision, Profile, Result, Citations).

secure_channel_decision(Profile, Result, Citations) :-
    key_reading(Profile, able_to_use_secure_electronic_channel, Able),
    key_reading(Profile, competent_authority_requires_resubmission, Requires),
    key_reading(Profile, now_able_to_use_secure_electronic_channel, NowAble),
    secure_channel_outcome(Able, Requires, NowAble, Result, Citations).

secure_channel_outcome(present(true), _, _, use_secure_electronic_channel, [cite(eu_reg_2025_302_art_4_1)]) :-
    implements(eu_reg_2025_302_art_4_1).
secure_channel_outcome(absent, _, _, indeterminate([able_to_use_secure_electronic_channel]), []).
secure_channel_outcome(present(false), present(false), _, inform_through_other_agreed_secure_means, [cite(eu_reg_2025_302_art_4_1), cite(eu_reg_2025_302_art_4_2)]) :-
    implements(eu_reg_2025_302_art_4_2).
secure_channel_outcome(present(false), Requires, present(false), inform_through_other_agreed_secure_means, [cite(eu_reg_2025_302_art_4_1), cite(eu_reg_2025_302_art_4_2)]) :-
    implements(eu_reg_2025_302_art_4_2),
    dif(Requires, present(false)).
secure_channel_outcome(present(false), absent, NowAble, indeterminate([competent_authority_requires_resubmission]), []) :-
    dif(NowAble, present(false)).
secure_channel_outcome(present(false), present(true), absent, indeterminate([now_able_to_use_secure_electronic_channel]), []).
secure_channel_outcome(present(false), present(true), present(true), resubmit_through_secure_electronic_channel, [cite(eu_reg_2025_302_art_4_1), cite(eu_reg_2025_302_art_4_2)]) :-
    implements(eu_reg_2025_302_art_4_2).

reclassification_status(Profile, Result, Citations) :-
    dora_incident_report_content_input_problems(Profile, Problems),
    profile_answer(Problems, reclassification_decision, Profile, Result, Citations).

reclassification_decision(Profile, Result, Citations) :-
    key_reading(Profile, incident_previously_reported_as_major, Reported),
    key_reading(Profile, entity_concluded_criteria_never_fulfilled, Concluded),
    reclassification_outcome(Reported, Concluded, Result, Citations).

reclassification_outcome(present(false), _, no_reclassification_notification, [cite(eu_reg_2025_302_art_5)]) :-
    implements(eu_reg_2025_302_art_5).
reclassification_outcome(Reported, present(false), no_reclassification_notification, [cite(eu_reg_2025_302_art_5)]) :-
    implements(eu_reg_2025_302_art_5),
    dif(Reported, present(false)).
reclassification_outcome(absent, Concluded, indeterminate([incident_previously_reported_as_major]), []) :-
    dif(Concluded, present(false)).
reclassification_outcome(present(true), absent, indeterminate([entity_concluded_criteria_never_fulfilled]), []).
reclassification_outcome(present(true), present(true), notify_reclassification(Fields), [ArticleCitation]) :-
    implements(eu_reg_2025_302_art_5),
    reclassification_fields(Fields, ArticleCitation).

outsourcing_notification_status(Profile, Result, Citations) :-
    dora_incident_report_content_input_problems(Profile, Problems),
    profile_answer(Problems, outsourcing_decision, Profile, Result, Citations).

outsourcing_decision(Profile, Result, Citations) :-
    key_reading(Profile, reporting_obligation_outsourced, Outsourced),
    key_reading(Profile, outsourcing_ended, Ended),
    outsourcing_outcome(Outsourced, Ended, Result, Citations).

outsourcing_outcome(present(true), _, inform_of_outsourcing([third_party_name, third_party_contact_details, third_party_identification_code]), [cite(eu_reg_2025_302_art_6_1), cite(eu_reg_2025_302_art_6_2)]) :-
    implements(eu_reg_2025_302_art_6_2).
outsourcing_outcome(absent, _, indeterminate([reporting_obligation_outsourced]), []).
outsourcing_outcome(present(false), present(true), inform_of_end_of_outsourcing, [cite(eu_reg_2025_302_art_6_3)]) :-
    implements(eu_reg_2025_302_art_6_3).
outsourcing_outcome(present(false), absent, indeterminate([outsourcing_ended]), []).
outsourcing_outcome(present(false), present(false), no_outsourcing_notification, [cite(eu_reg_2025_302_art_6_1), cite(eu_reg_2025_302_art_6_3)]) :-
    implements(eu_reg_2025_302_art_6_1).

aggregation_condition(provider_reporting_obligations_outsourced, present(false)).
aggregation_condition(incident_originates_from_third_party_ict_service_provider, present(false)).
aggregation_condition(provider_serves_more_than_one_entity_or_group, present(false)).
aggregation_condition(classified_major_by_each_covered_entity, present(false)).
aggregation_condition(affected_entities_in_single_member_state, present(false)).
aggregation_condition(covered_entities_supervised_by_same_authority, present(false)).
aggregation_condition(authorities_explicitly_permitted_aggregation, present(false)).
aggregation_condition(covered_entities_include_excluded_type, present(true)).

aggregation_citations([cite(eu_reg_2025_302_art_7_1), cite(eu_reg_2025_302_art_7_1_a), cite(eu_reg_2025_302_art_7_1_b), cite(eu_reg_2025_302_art_7_1_c), cite(eu_reg_2025_302_art_7_1_d), cite(eu_reg_2025_302_art_7_1_e), cite(eu_reg_2025_302_art_7_2)]).

aggregated_reporting_status(Profile, Result, Citations) :-
    dora_incident_report_content_input_problems(Profile, Problems),
    profile_answer(Problems, aggregated_reporting_decision, Profile, Result, Citations).

aggregated_reporting_decision(Profile, Result, Citations) :-
    findall(Key - Blocking, aggregation_condition(Key, Blocking), Conditions),
    aggregation_blocked_t(Conditions, Profile, Blocked),
    pairs_keys(Conditions, Keys),
    aggregation_outcome(Blocked, Profile, Keys, Result, Citations).

aggregation_blocked_t([], _, false).
aggregation_blocked_t([Key - Blocking|Conditions], Profile, Blocked) :-
    key_reading(Profile, Key, Reading),
    if_(Reading = Blocking, Blocked = true, aggregation_blocked_t(Conditions, Profile, Blocked)).

aggregation_outcome(true, _, _, may_not_aggregate, Citations) :-
    implements(eu_reg_2025_302_art_7_2),
    aggregation_citations(Citations).
aggregation_outcome(false, Profile, Keys, Result, Citations) :-
    first_missing(Profile, Keys, Missing),
    aggregation_by_missing(Missing, Result, Citations).

aggregation_by_missing(missing(Key), indeterminate([Key]), []).
aggregation_by_missing(none_missing, may_aggregate, Citations) :-
    implements(eu_reg_2025_302_art_7_1),
    aggregation_citations(Citations).

cyber_threat_notification_duties(Profile, Result, Citations) :-
    dora_incident_report_content_input_problems(Profile, Problems),
    profile_answer(Problems, cyber_threat_notification_decision, Profile, Result, Citations).

cyber_threat_notification_decision(Profile, Result, Citations) :-
    key_reading(Profile, notifying_significant_cyber_threat, Notifying),
    cyber_threat_notification_outcome(Notifying, Result, Citations).

cyber_threat_notification_outcome(present(false), no_cyber_threat_template_duty, [cite(eu_reg_2025_302_art_8_1)]) :-
    implements(eu_reg_2025_302_art_8_1).
cyber_threat_notification_outcome(absent, indeterminate([notifying_significant_cyber_threat]), []).
cyber_threat_notification_outcome(present(true), duties([use_annex_iii_template, follow_annex_iv_glossary, ensure_complete_and_accurate]), [cite(eu_reg_2025_302_art_8_1), cite(eu_reg_2025_302_art_8_2)]) :-
    implements(eu_reg_2025_302_art_8_2).

cyber_threat_field_requirement(Profile, CyberThreatField, Result, Citations) :-
    dora_incident_report_content_input_problems(Profile, ProfileProblems),
    cyber_threat_fields(Fields),
    argument_problems(CyberThreatField, Fields, cyber_threat_field, FieldProblems),
    append(ProfileProblems, FieldProblems, Problems),
    cyber_threat_field_answer(Problems, Profile, CyberThreatField, Result, Citations).

cyber_threat_field_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
cyber_threat_field_answer([], Profile, Field, Result, Citations) :-
    cyber_threat_field_row(Field, Column, Conditions, _, AnnexThree, AnnexFour),
    cyber_threat_column_outcome(Column, Profile, Conditions, AnnexFour, Outcome),
    outcome_answer(Outcome, [cite(eu_reg_2025_302_art_8_1), AnnexThree, AnnexFour], Result, Citations).

cyber_threat_column_outcome(yes, _, _, _, final(required)) :-
    implements(eu_reg_2025_302_art_8_1).
cyber_threat_column_outcome(yes_if, Profile, Conditions, ReferralCitation, Outcome) :-
    implements(eu_reg_2025_302_art_8_1),
    condition_test(Profile, Conditions, ReferralCitation, Test),
    conditional_outcome(Test, required, Outcome).

report_information_requirement(Document, InformationItem, Result, Citations) :-
    documents(Documents),
    argument_problems(Document, Documents, document, DocumentProblems),
    information_items(Items),
    argument_problems(InformationItem, Items, information_item, ItemProblems),
    append(DocumentProblems, ItemProblems, Problems),
    information_requirement_answer(Problems, Document, InformationItem, Result, Citations).

information_requirement_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
information_requirement_answer([], Document, Item, Result, Citations) :-
    document_items(Document, DocumentItems),
    memberd_t(Item, DocumentItems, Named),
    named_information_answer(Named, Document, Item, Result, Citations).

named_information_answer(true, initial_notification, Item, Qualifier, [Lead, Point]) :-
    implements(eu_reg_2025_301_art_2),
    named_row(initial_notification, Item, Qualifier, Lead, Point).
named_information_answer(true, intermediate_report, Item, Qualifier, [Lead, Point]) :-
    implements(eu_reg_2025_301_art_3),
    named_row(intermediate_report, Item, Qualifier, Lead, Point).
named_information_answer(true, final_report, Item, Qualifier, [Lead, Point]) :-
    implements(eu_reg_2025_301_art_4),
    named_row(final_report, Item, Qualifier, Lead, Point).
named_information_answer(true, voluntary_notification, Item, Qualifier, [Lead, Point]) :-
    implements(eu_reg_2025_301_art_6),
    named_row(voluntary_notification, Item, Qualifier, Lead, Point).
named_information_answer(false, initial_notification, _, not_named_for_this_document, Leads) :-
    implements(eu_reg_2025_301_art_2),
    document_leads(initial_notification, Leads).
named_information_answer(false, intermediate_report, _, not_named_for_this_document, Leads) :-
    implements(eu_reg_2025_301_art_3),
    document_leads(intermediate_report, Leads).
named_information_answer(false, final_report, _, not_named_for_this_document, Leads) :-
    implements(eu_reg_2025_301_art_4),
    document_leads(final_report, Leads).
named_information_answer(false, voluntary_notification, _, not_named_for_this_document, Leads) :-
    implements(eu_reg_2025_301_art_6),
    document_leads(voluntary_notification, Leads).

named_row(Document, Item, Qualifier, Lead, Point) :-
    document_articles(Document, Articles),
    member(Article, Articles),
    information_row(Article, Item, Qualifier, Point),
    article_lead(Article, Lead).

document_items(Document, Items) :-
    findall(Item, (document_articles(Document, Articles), member(Article, Articles), information_row(Article, Item, _, _)), Items).

document_leads(Document, Leads) :-
    findall(Lead, (document_articles(Document, Articles), member(Article, Articles), article_lead(Article, Lead)), Leads).

document_points(Document, Points) :-
    findall(Point, (document_articles(Document, Articles), member(Article, Articles), information_row(Article, _, _, Point)), Points).

report_information_items(Document, Result, Citations) :-
    documents(Documents),
    enumeration_t(Document, Documents, Known),
    information_items_answer(Known, Document, Result, Citations).

information_items_answer(false, _, input_problems([wrong_type(document)]), []).
information_items_answer(true, Document, Result, Citations) :-
    implements(eu_reg_2025_301_art_1),
    findall(item(Item, Qualifier), (document_articles(Document, Articles), member(Article, Articles), information_row(Article, Item, Qualifier, _)), List),
    list_form(Document, List, Result),
    document_leads(Document, Leads),
    document_points(Document, Points),
    append(Leads, Points, Citations).

list_form(initial_notification, List, minimum_items(List)) :-
    implements(eu_reg_2025_301_art_2).
list_form(intermediate_report, List, minimum_items(List)) :-
    implements(eu_reg_2025_301_art_3).
list_form(final_report, List, items(List)) :-
    implements(eu_reg_2025_301_art_4).
list_form(voluntary_notification, List, items(List)) :-
    implements(eu_reg_2025_301_art_6).

dora_incident_report_content_status_values([profile_rejected, facts_missing, referred_to_lawyer, obligations_determined]).

profile_checklist_items(Profile, [item(joint_submission, JointResult, JointCitations), item(recurring_incidents, RecurringResult, RecurringCitations), item(secure_channel, ChannelResult, ChannelCitations), item(reclassification, ReclassificationResult, ReclassificationCitations), item(outsourcing_notification, OutsourcingResult, OutsourcingCitations), item(aggregated_reporting, AggregationResult, AggregationCitations), item(cyber_threat_notification, CyberThreatResult, CyberThreatCitations)]) :-
    joint_submission_status(Profile, JointResult, JointCitations),
    recurring_incidents_status(Profile, RecurringResult, RecurringCitations),
    secure_channel_status(Profile, ChannelResult, ChannelCitations),
    reclassification_status(Profile, ReclassificationResult, ReclassificationCitations),
    outsourcing_notification_status(Profile, OutsourcingResult, OutsourcingCitations),
    aggregated_reporting_status(Profile, AggregationResult, AggregationCitations),
    cyber_threat_notification_duties(Profile, CyberThreatResult, CyberThreatCitations).

result_kind(indeterminate(_), missing).
result_kind(needs_legal_review(_, _), referral).
result_kind(Result, final) :-
    atom(Result).
result_kind(duties(_), final).
result_kind(notify_reclassification(_), final).
result_kind(inform_of_outsourcing(_), final).

item_kind(item(_, Result, _), Kind) :-
    result_kind(Result, Kind).

summary_status(true, _, facts_missing).
summary_status(false, true, referred_to_lawyer).
summary_status(false, false, obligations_determined).

decide_dora_incident_report_content(Profile, dora_incident_report_content_verdict(profile_rejected, [])) :-
    dora_incident_report_content_input_problems(Profile, [_|_]).
decide_dora_incident_report_content(Profile, dora_incident_report_content_verdict(Status, Citations)) :-
    dora_incident_report_content_input_problems(Profile, []),
    profile_checklist_items(Profile, Items),
    maplist(item_kind, Items, Kinds),
    memberd_t(missing, Kinds, HasMissing),
    memberd_t(referral, Kinds, HasReferral),
    summary_status(HasMissing, HasReferral, Status),
    findall(Citation, (member(item(_, _, ItemCitations), Items), member(Citation, ItemCitations)), AllCitations),
    sort(AllCitations, Citations).

dora_incident_report_content_status(Profile, Status) :-
    decide_dora_incident_report_content(Profile, dora_incident_report_content_verdict(Status, _Citations)).

dora_incident_report_content_checklist(Profile, [item(input_check, input_problems([Problem|Problems]), [])]) :-
    dora_incident_report_content_input_problems(Profile, [Problem|Problems]).
dora_incident_report_content_checklist(Profile, Items) :-
    dora_incident_report_content_input_problems(Profile, []),
    profile_checklist_items(Profile, Items).

dora_incident_report_content_decision_resolvable(Profile) :-
    decide_dora_incident_report_content(Profile, _Verdict).

test(field_one_one_is_required_for_the_initial_notification) :-
    incident_field_requirement([], initial_notification, incident_field_1_1, required, Citations),
    Citations == [cite(eu_reg_2025_302_art_1_1), cite(eu_reg_2025_302_art_1_1_a), cite(eu_reg_2025_302_art_1_5), cite(eu_reg_2025_302_annex_i_1_1), cite(eu_reg_2025_302_annex_ii_1_1)].
test(field_one_one_has_one_answer) :-
    findall(Result - Citations, incident_field_requirement([], initial_notification, incident_field_1_1, Result, Citations), Answers),
    length(Answers, 1).
test(field_three_one_absent_key_is_named) :-
    incident_field_requirement([], initial_notification, incident_field_3_1, indeterminate([competent_authority_reference_code_provided]), []).
test(field_three_one_may_be_completed_in_advance) :-
    incident_field_requirement([attribute(competent_authority_reference_code_provided, true)], initial_notification, incident_field_3_1, may_complete_where_information_held, _).
test(field_three_one_not_required_when_no_code) :-
    incident_field_requirement([attribute(competent_authority_reference_code_provided, false)], initial_notification, incident_field_3_1, not_required, _).
test(field_three_two_may_be_completed_in_the_initial_notification) :-
    incident_field_requirement([], initial_notification, incident_field_3_2, may_complete_where_information_held, _).
test(field_four_one_may_be_completed_in_the_intermediate_report) :-
    incident_field_requirement([], intermediate_report, incident_field_4_1, may_complete_where_information_held, _).
test(field_four_four_not_required_without_other_root_cause) :-
    incident_field_requirement([attribute(other_root_cause_type_selected, false)], intermediate_report, incident_field_4_4, not_required, _).
test(field_two_six_unsure_is_referred) :-
    incident_field_requirement([attribute(geographical_spread_threshold_met, unsure)], intermediate_report, incident_field_2_6, needs_legal_review(open_textured(geographical_spread_threshold_met, cite(eu_reg_2025_302_annex_ii_2_6)), [inputs_relied_on([geographical_spread_threshold_met - unsure])]), []).
test(field_three_twenty_six_one_false_settles) :-
    incident_field_requirement([attribute(other_threat_technique_selected, false)], final_report, incident_field_3_26, not_required, _).
test(field_three_twenty_six_names_the_first_key) :-
    incident_field_requirement([], final_report, incident_field_3_26, indeterminate([cybersecurity_related_incident_type_selected]), []).
test(field_three_twenty_six_both_true_is_required) :-
    incident_field_requirement([attribute(cybersecurity_related_incident_type_selected, true), attribute(other_threat_technique_selected, true)], final_report, incident_field_3_26, required, _).
test(reclassification_does_not_name_field_one_four) :-
    incident_field_requirement([], major_incident_reclassified_as_non_major, incident_field_1_4, not_named_for_reclassification, [cite(eu_reg_2025_302_art_5), cite(eu_reg_2025_302_annex_i_1_4), cite(eu_reg_2025_302_annex_ii_1_4)]).
test(reclassification_requires_field_two_ten) :-
    incident_field_requirement([], major_incident_reclassified_as_non_major, incident_field_2_10, required, _).
test(bad_arguments_are_listed_in_order) :-
    incident_field_requirement(profile_term, oops, cyber_threat_field_1, input_problems([wrong_type(profile), wrong_type(report_type), wrong_type(incident_field)]), []).
test(unbound_arguments_are_at_fault) :-
    incident_field_requirement([], _, _, input_problems([wrong_type(report_type), wrong_type(incident_field)]), []).
test(field_type_of_cyber_threat_field_five) :-
    report_field_type(cyber_threat_field_5, lei_code, [cite(eu_reg_2025_302_art_8_1), cite(eu_reg_2025_302_annex_iv_5)]).
test(field_type_of_incident_field_three_fifteen) :-
    report_field_type(incident_field_3_15, duration_days_hours_minutes, _).
test(field_type_of_an_unknown_field) :-
    report_field_type(field_nine, input_problems([wrong_type(report_field)]), []).
test(initial_notification_duties) :-
    incident_report_duties([attribute(accurate_data_available, false), attribute(competent_authority_requested_individual_report, true)], initial_notification, duties([use_annex_i_template, complete_required_fields, ensure_complete_and_accurate, provide_estimated_values, follow_annex_ii_glossary, submit_individual_report_on_request]), _).
test(intermediate_report_duties_name_the_first_missing_key) :-
    incident_report_duties([], intermediate_report, indeterminate([accurate_data_available]), []).
test(final_report_duties) :-
    incident_report_duties([attribute(previously_provided_information_changed, true), attribute(competent_authority_requested_individual_report, false)], final_report, duties([use_annex_i_template, complete_required_fields, ensure_complete_and_accurate, update_previously_provided_information, follow_annex_ii_glossary]), _).
test(reclassification_duties) :-
    incident_report_duties([], major_incident_reclassified_as_non_major, duties([use_annex_i_template, complete_reclassification_fields, follow_annex_ii_glossary]), [cite(eu_reg_2025_302_art_5), cite(eu_reg_2025_302_art_1_5)]).
test(missed_time_limits_settle_joint_submission) :-
    joint_submission_status([attribute(time_limits_met, false)], may_not_combine, [cite(eu_reg_2025_302_art_2)]).
test(joint_submission_names_time_limits_first) :-
    joint_submission_status([], indeterminate([time_limits_met]), []).
test(joint_submission_both_unmet_conditions_settle) :-
    joint_submission_status([attribute(regular_activities_recovered, false), attribute(root_cause_analysis_completed, false)], may_not_combine, _).
test(joint_submission_may_combine) :-
    joint_submission_status([attribute(time_limits_met, true), attribute(root_cause_analysis_completed, true)], may_combine, _).
test(joint_submission_names_recovery) :-
    joint_submission_status([attribute(time_limits_met, true), attribute(root_cause_analysis_completed, false)], indeterminate([regular_activities_recovered]), []).
test(recurring_incidents_unsure_is_referred) :-
    recurring_incidents_status([attribute(providing_information_on_non_major_recurring_incidents, true), attribute(recurring_incidents_cumulatively_meet_major_conditions, unsure)], needs_legal_review(open_textured(recurring_incidents_cumulatively_meet_major_conditions, cite(eu_reg_2025_302_art_3)), [inputs_relied_on([providing_information_on_non_major_recurring_incidents - true, recurring_incidents_cumulatively_meet_major_conditions - unsure])]), []).
test(recurring_incidents_missing_fact_before_referral) :-
    recurring_incidents_status([attribute(recurring_incidents_cumulatively_meet_major_conditions, unsure)], indeterminate([providing_information_on_non_major_recurring_incidents]), []).
test(secure_channel_unable_names_resubmission) :-
    secure_channel_status([attribute(able_to_use_secure_electronic_channel, false)], indeterminate([competent_authority_requires_resubmission]), []).
test(secure_channel_unable_and_still_unable_informs) :-
    secure_channel_status([attribute(able_to_use_secure_electronic_channel, false), attribute(now_able_to_use_secure_electronic_channel, false)], inform_through_other_agreed_secure_means, _).
test(reclassification_is_notified) :-
    reclassification_status([attribute(incident_previously_reported_as_major, true), attribute(entity_concluded_criteria_never_fulfilled, true)], notify_reclassification([incident_field_1_1, incident_field_2_10]), [cite(eu_reg_2025_302_art_5)]).
test(outsourcing_names_end_when_not_outsourced) :-
    outsourcing_notification_status([attribute(reporting_obligation_outsourced, false)], indeterminate([outsourcing_ended]), []).
test(outsourcing_is_notified) :-
    outsourcing_notification_status([attribute(reporting_obligation_outsourced, true)], inform_of_outsourcing([third_party_name, third_party_contact_details, third_party_identification_code]), _).
test(excluded_type_bars_aggregation) :-
    aggregated_reporting_status([attribute(covered_entities_include_excluded_type, true)], may_not_aggregate, _).
test(aggregation_names_the_first_key) :-
    aggregated_reporting_status([], indeterminate([provider_reporting_obligations_outsourced]), []).
test(cyber_threat_notification_names_its_key) :-
    cyber_threat_notification_duties([], indeterminate([notifying_significant_cyber_threat]), []).
test(cyber_threat_field_nine_not_required) :-
    cyber_threat_field_requirement([attribute(second_contact_name_available, false)], cyber_threat_field_9, not_required, [cite(eu_reg_2025_302_art_8_1), cite(eu_reg_2025_302_annex_iii_9), cite(eu_reg_2025_302_annex_iv_9)]).
test(cyber_threat_field_one_required) :-
    cyber_threat_field_requirement([], cyber_threat_field_1, required, _).
test(type_of_submission_for_the_initial_notification) :-
    report_information_requirement(initial_notification, type_of_submission, required, [cite(eu_reg_2025_301_art_1), cite(eu_reg_2025_301_art_1_a)]).
test(type_of_submission_not_named_for_the_voluntary_notification) :-
    report_information_requirement(voluntary_notification, type_of_submission, not_named_for_this_document, [cite(eu_reg_2025_301_art_6)]).
test(shared_atom_for_the_voluntary_notification) :-
    report_information_requirement(voluntary_notification, any_other_relevant_information, required_where_available, [cite(eu_reg_2025_301_art_6), cite(eu_reg_2025_301_art_6_j)]).
test(information_arguments_at_fault) :-
    report_information_requirement(bad, bad, input_problems([wrong_type(document), wrong_type(information_item)]), []).
test(reclassification_is_not_a_document) :-
    report_information_items(major_incident_reclassified_as_non_major, input_problems([wrong_type(document)]), []).
test(final_report_items) :-
    report_information_items(final_report, items(List), _),
    length(List, 13).
test(initial_notification_items_are_a_minimum) :-
    report_information_items(initial_notification, minimum_items([item(type_of_submission, required)|_]), _).
test(an_empty_profile_has_facts_missing) :-
    dora_incident_report_content_status([], facts_missing).
test(a_bad_profile_is_rejected) :-
    dora_incident_report_content_status(profile_term, profile_rejected).
test(a_duties_term_has_its_shape) :-
    duties([use_annex_i_template]).

test(field_three_one_absent_key_is_not_not_required, fail) :-
    incident_field_requirement([], initial_notification, incident_field_3_1, not_required, _).
test(a_non_list_is_not_a_duties_term, fail) :-
    duties(use_annex_i_template).
