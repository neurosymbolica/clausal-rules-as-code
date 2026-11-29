% SPDX-License-Identifier: EUPL-1.2
:- module(m__de_cybersecurity_bsig_risk_and_reporting_duties___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_kernel, [bsig_risk_and_reporting_duties_input_problems/2]).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_citations, [citation/2, implements/1]).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_bsig_risk_and_reporting_duties, [absent/0, after_final_handling_no_period_stated/0, applies/0, applies_with_priority_of_commission_implementing_act/0, appropriate_proportionate_and_effective_measures/0, assessment_of_the_effectiveness_of_measures/0, at_final_report_due/0, attend_regular_training/0, attestation/4, attested/2, authentication_and_secured_communication/0, basic_training_and_awareness/0, bsig_risk_and_reporting_duties_checklist/2, bsig_risk_and_reporting_duties_decision_resolvable/1, bsig_risk_and_reporting_duties_status/2, bsig_risk_and_reporting_duties_status_values/1, business_continuity_and_crisis_management/0, communicate_measures_to_recipients_and_bundesamt/0, continuous_and_automatic_capture_and_evaluation/0, critical_facility_information/0, critical_facility_operator_duties/4, cross_reference_unresolved/2, cryptographic_procedures/0, cyber_threat_information_duty/4, decide_bsig_risk_and_reporting_duties/2, document/2, documentation_of_compliance/0, does_not_apply/0, duplicate_key/1, duty/2, early_initial_report/0, effort_not_disproportionate/0, ends/1, final_report/0, final_report_after_handling/0, final_report_deadline_met/5, final_report_period_end/4, further_measures_count_as_proportionate/0, handling_of_security_incidents/0, hour_limit/0, hours_after_awareness/1, identifying_and_avoiding_threats_and_remedying_disruptions/0, implement_risk_management_measures/0, incident_recipient_information_duty/4, incident_report/0, incident_reporting_steps/3, incident_significance/4, indeterminate/1, inform_recipients_of_the_threat/0, input_problems/1, inputs_relied_on/1, interim_report/0, late/1, liable_under_company_law_rules/0, liable_under_this_act/0, management_duties/4, management_liability/3, measure/2, met/0, months_after_incident_report/1, must_inform_recipients_and_bundesamt/0, must_inform_recipients_without_undue_delay/0, needs_legal_review/2, no_duty/0, no_liability_under_section_38/0, no_reporting_duty/0, not_attempted/0, not_met/0, not_significant/0, on_request_of_bundesamt/0, on_time/0, open_textured/2, outside_fact/2, oversee_implementation/0, permitted_way/2, personnel_security_access_control_and_management_of_ict_systems/0, progress_report/0, proportionality_factors/0, provenance/2, publication_on_the_entity_website/0, reporting_step_timeliness/5, resolution/2, risk_analysis_and_information_security_concepts/0, risk_management_measures_duty/4, security_in_acquisition_development_and_maintenance/0, significant/0, state_of_the_art/0, state_of_the_art_standards_and_all_hazards_approach/0, step_due/3, steps/1, supply_chain_security/0, unknown_key/1, unsure/0, url/2, use_of_systems_for_attack_detection/0, with_the_reports/0, without_undue_delay/0, wrong_type/1]).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_queries, [bsig_risk_and_reporting_duties_profile_keys/1, bsig_risk_and_reporting_duties_what_if/4]).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_fixtures, [bsig_risk_and_reporting_duties_assess/2, bsig_risk_and_reporting_duties_profile_for/2, bsig_risk_and_reporting_duties_subject/1]).

root_export(absent).
root_export(after_final_handling_no_period_stated).
root_export(applies).
root_export(applies_with_priority_of_commission_implementing_act).
root_export(appropriate_proportionate_and_effective_measures).
root_export(assessment_of_the_effectiveness_of_measures).
root_export(at_final_report_due).
root_export(attend_regular_training).
root_export(authentication_and_secured_communication).
root_export(basic_training_and_awareness).
root_export(besonders_wichtige_einrichtung).
root_export(bundesamt_ordered_recipient_information).
root_export(bundesamt_requested_interim_report).
root_export(business_continuity_and_crisis_management).
root_export(communicate_measures_to_recipients_and_bundesamt).
root_export(company_law_contains_liability_rule).
root_export(considerable_damage_to_other_persons).
root_export(continuous_and_automatic_capture_and_evaluation).
root_export(critical_facility_information).
root_export(cryptographic_procedures).
root_export(damage_culpably_caused).
root_export(documentation_of_compliance).
root_export(does_not_apply).
root_export(early_initial_report).
root_export(early_initial_report_without_undue_delay).
root_export(effort_not_disproportionate).
root_export(einrichtungsart_named_in_section_30_absatz_3).
root_export(entity_class).
root_export(entity_in_a_sector_named_in_section_35_absatz_2).
root_export(entity_of_the_federal_administration).
root_export(event_is_security_incident).
root_export(final_report).
root_export(final_report_after_handling).
root_export(further_measures_count_as_proportionate).
root_export(handling_of_security_incidents).
root_export(hour_limit).
root_export(identifying_and_avoiding_threats_and_remedying_disruptions).
root_export(implement_risk_management_measures).
root_export(incident_affects_or_could_affect_operated_critical_facility).
root_export(incident_ongoing_at_final_report_due).
root_export(incident_report).
root_export(incident_report_without_undue_delay).
root_export(inform_recipients_of_the_threat).
root_export(interim_report).
root_export(liable_under_company_law_rules).
root_export(liable_under_this_act).
root_export(management_duty_breached).
root_export(met).
root_export(must_inform_recipients_and_bundesamt).
root_export(must_inform_recipients_without_undue_delay).
root_export(neither).
root_export(no_duty).
root_export(no_liability_under_section_38).
root_export(no_reporting_duty).
root_export(not_attempted).
root_export(not_met).
root_export(not_significant).
root_export(on_request_of_bundesamt).
root_export(on_time).
root_export(operator_of_critical_facility).
root_export(oversee_implementation).
root_export(personnel_security_access_control_and_management_of_ict_systems).
root_export(progress_report).
root_export(proportionality_factors).
root_export(publication_on_the_entity_website).
root_export(recipient_interests_prevail).
root_export(reporting_channel_established).
root_export(risk_analysis_and_information_security_concepts).
root_export(security_in_acquisition_development_and_maintenance).
root_export(severe_operational_disruption_or_financial_loss).
root_export(significant).
root_export(significant_cyber_threat).
root_export(significant_incident_defined_by_regulation_under_section_56_absatz_5).
root_export(state_of_the_art).
root_export(state_of_the_art_standards_and_all_hazards_approach).
root_export(supply_chain_security).
root_export(unsure).
root_export(use_of_systems_for_attack_detection).
root_export(wichtige_einrichtung).
root_export(with_the_reports).
root_export(without_undue_delay).
