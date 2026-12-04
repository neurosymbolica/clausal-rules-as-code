% SPDX-License-Identifier: EUPL-1.2
:- module(m__nl_cybersecurity_cbw_incident_reporting___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_kernel, [cbw_incident_reporting_input_problems/2]).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_citations, [citation/2, implements/1]).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_cbw_incident_reporting, [always/0, any_csirt/0, at_final_report_due/0, attestation/4, attested/2, available_information_on_cross_border_impact/0, cbw_incident_reporting_checklist/2, cbw_incident_reporting_decision_resolvable/1, cbw_incident_reporting_status/2, cbw_incident_reporting_status_values/1, competent_authority/0, contact_details_of_responsible_officer/0, cross_border_impact/0, cross_reference_unresolved/2, csirt/0, cyber_threat/0, decide_cbw_incident_reporting/2, detailed_description_with_severity_and_impact/0, document/2, duplicate_key/1, early_warning/0, ends/1, excluded_article_5/0, excluded_article_6/0, excluded_article_7/0, exempted_article_32/0, final_report/0, final_report_after_handling/0, forecast_of_recovery_time/0, given_by_wbni_notification/0, hour_limit/0, hours_after_awareness/1, if_applicable/0, if_applicable_and_available/0, incident/0, incident_notification/0, incident_reporting_duty/4, incident_reporting_steps/3, incident_significance/4, indeterminate/1, indicators_of_compromise/0, initial_assessment_with_severity_and_impact/0, input_problems/1, inputs_relied_on/1, interim_report/0, item/3, items/1, its_own_csirt/0, late/1, measures_recipients_can_take/0, measures_to_limit_effects_or_prevent_recurrence/0, met/0, mitigation_measures_applied_and_ongoing/0, months_after_handling/1, months_after_notification/1, must_inform_recipients/1, must_inform_recipients_without_delay/0, nature_and_noticeable_effects_of_incident/0, nature_of_threat_and_protective_measures_as_ordered/0, near_incident/0, needs_legal_review/2, no_duty/0, no_limit_stated_in_pinned_text/0, no_reporting_duty/0, no_representable_end/0, not_an_incident/0, not_in_class/0, not_met/0, not_reportable/1, not_significant/0, on_time/0, open_textured/2, out_of_scope_article_4/0, outside_fact/2, possible/1, possible_cross_border_impact/0, presumed_start_time_of_incident/0, progress_report/0, provenance/2, recipient_incident_information_duty/4, recipient_threat_information_duty/4, relevant_updates_of_the_situation/0, report_content/4, report_deadline_met/6, report_period_end/5, reportable/0, reporting_step_timeliness/5, resolution/2, sector_specific_act_article_31/0, significant/0, significant_incident/0, step_due/4, steps/1, suspected_unlawful_or_malicious_cause/0, the_threat_itself/0, type_of_threat_or_root_cause/0, unknown_key/1, update_of_early_warning_information/0, url/2, voluntary_report_possible/4, where_possible/0, where_relevant/0, without_delay/0, wrong_type/1]).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_queries, [cbw_incident_reporting_profile_keys/1, cbw_incident_reporting_what_if/4]).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_fixtures, [cbw_incident_reporting_assess/2, cbw_incident_reporting_profile_for/2, cbw_incident_reporting_subject/1]).

root_export(absent).
root_export(acts_as_open_trust_service_provider).
root_export(always).
root_export(any_csirt).
root_export(at_final_report_due).
root_export(available_information_on_cross_border_impact).
root_export(competent_authority).
root_export(competent_authority_ordered_threat_information).
root_export(considerable_damage_to_other_entities).
root_export(contact_details_of_responsible_officer).
root_export(cross_border_impact).
root_export(csirt).
root_export(cyber_threat).
root_export(detailed_description_with_severity_and_impact).
root_export(early_warning).
root_export(early_warning_without_delay_or_not_possible_earlier).
root_export(entity_class).
root_export(equivalent_sector_specific_union_reporting_act).
root_export(essential_entity).
root_export(event_is_incident).
root_export(excluded_article_5).
root_export(excluded_article_6).
root_export(excluded_article_7).
root_export(excluded_from_regulation_2022_2554_by_article_2_4).
root_export(exempted_article_32).
root_export(exempted_by_ministerial_decision_under_article_32).
root_export(final_report).
root_export(final_report_after_handling).
root_export(forecast_of_recovery_time).
root_export(given_by_wbni_notification).
root_export(hour_limit).
root_export(if_applicable).
root_export(if_applicable_and_available).
root_export(important_entity).
root_export(incident).
root_export(incident_affects_trust_service_provision).
root_export(incident_may_adversely_affect_service_provision).
root_export(incident_notification).
root_export(incident_ongoing_when_final_report_due).
root_export(indicators_of_compromise).
root_export(initial_assessment_with_severity_and_impact).
root_export(interim_report).
root_export(interim_report_requested).
root_export(its_own_csirt).
root_export(measures_recipients_can_take).
root_export(measures_to_limit_effects_or_prevent_recurrence).
root_export(met).
root_export(mitigation_measures_applied_and_ongoing).
root_export(must_inform_recipients_without_delay).
root_export(nature_and_noticeable_effects_of_incident).
root_export(nature_of_threat_and_protective_measures_as_ordered).
root_export(near_incident).
root_export(neither).
root_export(no_duty).
root_export(no_limit_stated_in_pinned_text).
root_export(no_reporting_duty).
root_export(no_representable_end).
root_export(not_an_incident).
root_export(not_attempted).
root_export(not_in_class).
root_export(not_met).
root_export(not_significant).
root_export(notification_without_delay_or_not_possible_earlier).
root_export(on_time).
root_export(out_of_scope_article_4).
root_export(possible_cross_border_impact).
root_export(presumed_start_time_of_incident).
root_export(progress_report).
root_export(provides_trust_service).
root_export(public_body_excluded_by_article_5).
root_export(recipients_possibly_affected_by_threat).
root_export(relevant_updates_of_the_situation).
root_export(reportable).
root_export(root_name_server).
root_export(sector_specific_act_article_31).
root_export(severe_operational_disruption_or_financial_loss).
root_export(significance_criteria_not_pinned_apply).
root_export(significant).
root_export(significant_cyber_threat).
root_export(significant_incident).
root_export(suspected_unlawful_or_malicious_cause).
root_export(the_threat_itself).
root_export(threat_notice_needed).
root_export(type_of_threat_or_root_cause).
root_export(unsure).
root_export(update_of_early_warning_information).
root_export(wbni_notification_made_before_article_106).
root_export(where_possible).
root_export(where_relevant).
root_export(within_dutch_scope_under_article_4).
root_export(without_delay).
