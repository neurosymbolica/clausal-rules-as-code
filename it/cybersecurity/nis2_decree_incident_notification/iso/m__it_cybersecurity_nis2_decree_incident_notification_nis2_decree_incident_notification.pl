% SPDX-License-Identifier: EUPL-1.2
:- module(m__it_cybersecurity_nis2_decree_incident_notification_nis2_decree_incident_notification, [decide_nis2_decree_incident_notification/2, nis2_decree_incident_notification_status/2, nis2_decree_incident_notification_checklist/2, nis2_decree_incident_notification_decision_resolvable/1, nis2_decree_incident_notification_status_values/1, incident_significance/3, incident_notification_duty/4, incident_notification_steps/3, notification_content/4, notification_step_timeliness/5, report_period_end/5, report_deadline_met/6, recipient_information_duty/4, missed_notification_consequence/4, voluntary_notification_possible/4, significant/0, not_significant/0, notifiable/0, no_notification_duty/0, on_time/0, met/0, not_met/0, no_representable_end/0, no_duty/0, sanctionable_only_on_specific_repetition/0, not_provided_for/0, not_in_class/0, not_under_italian_jurisdiction/0, excluded_article_4/0, exempted_from_regulation_2022_2554_article_3_15/0, dora_sector_article_3_14/0, domain_registration_only_article_32_3/0, perimeter_system_article_33_1_b/0, obligations_not_yet_applicable/0, not_an_incident/0, perimeter_notification_article_33_1_c/0, pre_notification/0, incident_notification/0, interim_report/0, final_report/0, monthly_progress_report/0, final_report_after_handling/0, no_limit_stated_in_pinned_text/0, monthly/0, hour_limit/0, undue_delay/0, whether_unlawful_or_malicious_acts/0, whether_cross_border_impact/0, information_to_determine_cross_border_impact/0, update_of_pre_notification_information/0, initial_assessment_with_severity_and_impact/0, indicators_of_compromise/0, relevant_status_updates/0, detailed_description_with_severity_and_impact/0, type_of_threat_or_root_cause/0, mitigation_measures_applied_and_ongoing/0, cross_border_impact/0, progress_of_the_incident/0, always/0, where_possible/0, where_available/0, where_known/0, essential_entity_band/0, important_entity_band/0, public_administration_essential_band/0, public_administration_important_band/0, csirt_italia/0, article_38_8_a/0, verification_and_inspection_powers_for_twelve_months/0, significant_incident/0, remedial_or_mitigation_measures/0, nature_of_threat/0, incident_not_significant/0, cyber_threat/0, near_miss/0, unsure/0, absent/0, not_attempted/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__it_cybersecurity_nis2_decree_incident_notification_kernel, [nis2_decree_incident_notification_input_problems/2]).
:- use_module(m__it_cybersecurity_nis2_decree_incident_notification_citations, [implements/1]).

significant.

not_significant.

notifiable.

no_notification_duty.

on_time.

met.

not_met.

no_representable_end.

no_duty.

sanctionable_only_on_specific_repetition.

not_provided_for.

not_in_class.

not_under_italian_jurisdiction.

excluded_article_4.

exempted_from_regulation_2022_2554_article_3_15.

dora_sector_article_3_14.

domain_registration_only_article_32_3.

perimeter_system_article_33_1_b.

obligations_not_yet_applicable.

not_an_incident.

perimeter_notification_article_33_1_c.

pre_notification.

incident_notification.

interim_report.

final_report.

monthly_progress_report.

final_report_after_handling.

no_limit_stated_in_pinned_text.

monthly.

hour_limit.

undue_delay.

whether_unlawful_or_malicious_acts.

whether_cross_border_impact.

information_to_determine_cross_border_impact.

update_of_pre_notification_information.

initial_assessment_with_severity_and_impact.

indicators_of_compromise.

relevant_status_updates.

detailed_description_with_severity_and_impact.

type_of_threat_or_root_cause.

mitigation_measures_applied_and_ongoing.

cross_border_impact.

progress_of_the_incident.

always.

where_possible.

where_available.

where_known.

essential_entity_band.

important_entity_band.

public_administration_essential_band.

public_administration_important_band.

csirt_italia.

article_38_8_a.

verification_and_inspection_powers_for_twelve_months.

significant_incident.

remedial_or_mitigation_measures.

nature_of_threat.

incident_not_significant.

cyber_threat.

near_miss.

unsure.

absent.

not_attempted.

hour_limit_value(pre_notification, 24, cite(it_dlgs_138_2024_art_25_5_a)).
hour_limit_value(incident_notification, 72, cite(it_dlgs_138_2024_art_25_5_b)).
hour_limit_value(trust_service_notification, 24, cite(it_dlgs_138_2024_art_25_6)).

report_period_months_value(final_report, 1, cite(it_dlgs_138_2024_art_25_5_d)).
report_period_months_value(final_report_after_handling, 1, cite(it_dlgs_138_2024_art_25_5_e)).

notification_recipient(csirt_italia, cite(it_dlgs_138_2024_art_2_1_i)).

provision_read(definitions, cite(it_dlgs_138_2024_art_2_1)).
provision_read(article_25_obligations_apply_to_entity, cite(it_dlgs_138_2024_art_2_1_b)).
provision_read(acn_terms_under_article_31_differ, cite(it_dlgs_138_2024_art_2_1_d)).
provision_read(domain_name_registration_services_only, cite(it_dlgs_138_2024_art_2_1_qq)).
provision_read(entity_class, cite(it_dlgs_138_2024_art_6_1_a)).
provision_read(entity_class, cite(it_dlgs_138_2024_art_6_1_b)).
provision_read(entity_class, cite(it_dlgs_138_2024_art_6_1_c)).
provision_read(entity_class, cite(it_dlgs_138_2024_art_6_1_d)).
provision_read(entity_class, cite(it_dlgs_138_2024_art_6_1_e)).
provision_read(entity_class, cite(it_dlgs_138_2024_art_6_2)).
provision_read(entity_class, cite(it_dlgs_138_2024_art_7_2)).
provision_read(entity_class, cite(it_dlgs_138_2024_art_7_3)).
provision_read(article_25_obligations_apply_to_entity, cite(it_dlgs_138_2024_art_7_3_a)).
provision_read(article_25_obligations_apply_to_entity, cite(it_dlgs_138_2024_art_7_3_b)).
provision_read(entity_class, cite(it_dlgs_138_2024_art_7_3_c)).
provision_read(under_italian_jurisdiction, cite(it_dlgs_138_2024_art_5_1_a)).
provision_read(under_italian_jurisdiction, cite(it_dlgs_138_2024_art_5_1_b)).
provision_read(under_italian_jurisdiction, cite(it_dlgs_138_2024_art_5_1_c)).
provision_read(excluded_by_article_4, cite(it_dlgs_138_2024_art_4_6)).
provision_read(excluded_by_article_4, cite(it_dlgs_138_2024_capo_iv)).
provision_read(dora_sector_entity, cite(it_dlgs_138_2024_capo_iv)).
provision_read(acn_terms_under_article_31_differ, cite(it_dlgs_138_2024_art_10_1)).
provision_read(excluded_by_article_4, cite(it_dlgs_138_2024_art_10_1_f)).
provision_read(notification_recipient, cite(it_dlgs_138_2024_art_15_1)).
provision_read(notification_recipient, cite(it_dlgs_138_2024_art_15_1_a)).
provision_read(acn_terms_under_article_31_differ, cite(it_dlgs_138_2024_art_31_1)).
provision_read(acn_terms_under_article_31_differ, cite(it_dlgs_138_2024_art_31_2_a)).
provision_read(acn_terms_under_article_31_differ, cite(it_dlgs_138_2024_art_31_2_b)).
provision_read(acn_terms_under_article_31_differ, cite(it_dlgs_138_2024_art_31_2_c)).
provision_read(acn_terms_under_article_31_differ, cite(it_dlgs_138_2024_art_31_3)).
provision_read(acn_terms_under_article_31_differ, cite(it_dlgs_138_2024_art_31_4)).
provision_read(acn_terms_under_article_31_differ, cite(it_dlgs_138_2024_art_32_1)).
provision_read(acn_terms_under_article_31_differ, cite(it_dlgs_138_2024_art_32_2)).
provision_read(acn_terms_under_article_31_differ, cite(it_dlgs_138_2024_art_32_2_a)).
provision_read(acn_terms_under_article_31_differ, cite(it_dlgs_138_2024_art_32_2_b)).
provision_read(acn_terms_under_article_31_differ, cite(it_dlgs_138_2024_art_40_5)).
provision_read(acn_terms_under_article_31_differ, cite(it_dlgs_138_2024_art_40_5_l)).
provision_read(article_25_obligations_apply_to_entity, cite(it_dlgs_138_2024_art_41_1)).
provision_read(article_25_obligations_apply_to_entity, cite(it_dlgs_138_2024_art_42_1)).
provision_read(perimeter_listed_system_only, cite(it_dlgs_138_2024_art_33_1)).
provision_read(perimeter_entity_incident_notified_under_dl_105, cite(it_dlgs_138_2024_art_33_1)).

calendar_year_range(1, 9999).

scope_keys([entity_class, under_italian_jurisdiction, excluded_by_article_4, exempted_from_regulation_2022_2554, dora_sector_entity, domain_name_registration_services_only, perimeter_listed_system_only]).

scope_exclusion(entity_class, neither, not_in_class, cite(it_dlgs_138_2024_art_6_3)).
scope_exclusion(under_italian_jurisdiction, false, not_under_italian_jurisdiction, cite(it_dlgs_138_2024_art_5_1)).
scope_exclusion(excluded_by_article_4, true, excluded_article_4, cite(it_dlgs_138_2024_art_4_3)).
scope_exclusion(exempted_from_regulation_2022_2554, true, exempted_from_regulation_2022_2554_article_3_15, cite(it_dlgs_138_2024_art_3_15)).
scope_exclusion(dora_sector_entity, true, dora_sector_article_3_14, cite(it_dlgs_138_2024_art_3_14)).
scope_exclusion(domain_name_registration_services_only, true, domain_registration_only_article_32_3, cite(it_dlgs_138_2024_art_32_3)).
scope_exclusion(perimeter_listed_system_only, true, perimeter_system_article_33_1_b, cite(it_dlgs_138_2024_art_33_1_b)).

sanction_band(essential_entity, false, essential_entity_band, cite(it_dlgs_138_2024_art_38_9_a)).
sanction_band(important_entity, false, important_entity_band, cite(it_dlgs_138_2024_art_38_9_b)).
sanction_band(essential_entity, true, public_administration_essential_band, cite(it_dlgs_138_2024_art_38_9_c)).
sanction_band(important_entity, true, public_administration_important_band, cite(it_dlgs_138_2024_art_38_9_d)).

violation_row(article_38_8_a, cite(it_dlgs_138_2024_art_38_8_a)).

power_row(power(verification_and_inspection_powers_for_twelve_months, cite(it_dlgs_138_2024_art_38_14))).

class_group(essential_entity, classed).
class_group(important_entity, classed).
class_group(neither, other).

voluntary_row(classed, incident_not_significant, provided, cite(it_dlgs_138_2024_art_26_1_a)).
voluntary_row(classed, cyber_threat, provided, cite(it_dlgs_138_2024_art_26_1_a)).
voluntary_row(classed, near_miss, provided, cite(it_dlgs_138_2024_art_26_1_a)).
voluntary_row(classed, significant_incident, not_provided, cite(it_dlgs_138_2024_art_26_1_a)).
voluntary_row(other, significant_incident, provided, cite(it_dlgs_138_2024_art_26_1_b)).
voluntary_row(other, cyber_threat, provided, cite(it_dlgs_138_2024_art_26_1_b)).
voluntary_row(other, near_miss, provided, cite(it_dlgs_138_2024_art_26_1_b)).
voluntary_row(other, incident_not_significant, not_provided, cite(it_dlgs_138_2024_art_26_1_b)).

always_voluntary(cyber_threat, true).
always_voluntary(near_miss, true).
always_voluntary(incident_not_significant, false).
always_voluntary(significant_incident, false).

judgement_citation(event_is_incident, it_dlgs_138_2024_art_2_1_t).
judgement_citation(serious_operational_disruption_or_financial_loss, it_dlgs_138_2024_art_25_4_a).
judgement_citation(considerable_material_or_non_material_loss_to_others, it_dlgs_138_2024_art_25_4_b).
judgement_citation(incident_affects_trust_services, it_dlgs_138_2024_art_25_6).
judgement_citation(recipient_information_appropriate_and_possible, it_dlgs_138_2024_art_25_9).
judgement_citation(significant_cyber_threat_to_recipients, it_dlgs_138_2024_art_25_10).
judgement_citation(threat_nature_information_appropriate, it_dlgs_138_2024_art_25_10).

step_delay_citation(pre_notification, it_dlgs_138_2024_art_25_5_a).
step_delay_citation(incident_notification, it_dlgs_138_2024_art_25_5_b).

content_items(pre_notification, [item(whether_unlawful_or_malicious_acts, where_possible, cite(it_dlgs_138_2024_art_25_5_a)), item(whether_cross_border_impact, where_possible, cite(it_dlgs_138_2024_art_25_5_a)), item(information_to_determine_cross_border_impact, always, cite(it_dlgs_138_2024_art_25_2))]).
content_items(incident_notification, [item(update_of_pre_notification_information, where_possible, cite(it_dlgs_138_2024_art_25_5_b)), item(initial_assessment_with_severity_and_impact, where_possible, cite(it_dlgs_138_2024_art_25_5_b)), item(indicators_of_compromise, where_available, cite(it_dlgs_138_2024_art_25_5_b)), item(information_to_determine_cross_border_impact, always, cite(it_dlgs_138_2024_art_25_2))]).
content_items(interim_report, [item(relevant_status_updates, always, cite(it_dlgs_138_2024_art_25_5_c)), item(information_to_determine_cross_border_impact, always, cite(it_dlgs_138_2024_art_25_2))]).
content_items(final_report, [item(detailed_description_with_severity_and_impact, always, cite(it_dlgs_138_2024_art_25_5_d_1)), item(type_of_threat_or_root_cause, always, cite(it_dlgs_138_2024_art_25_5_d_2)), item(mitigation_measures_applied_and_ongoing, always, cite(it_dlgs_138_2024_art_25_5_d_3)), item(cross_border_impact, where_known, cite(it_dlgs_138_2024_art_25_5_d_4)), item(information_to_determine_cross_border_impact, always, cite(it_dlgs_138_2024_art_25_2))]).
content_items(monthly_progress_report, [item(progress_of_the_incident, always, cite(it_dlgs_138_2024_art_25_5_e)), item(information_to_determine_cross_border_impact, always, cite(it_dlgs_138_2024_art_25_2))]).
content_items(final_report_after_handling, [item(detailed_description_with_severity_and_impact, always, cite(it_dlgs_138_2024_art_25_5_d_1)), item(type_of_threat_or_root_cause, always, cite(it_dlgs_138_2024_art_25_5_d_2)), item(mitigation_measures_applied_and_ongoing, always, cite(it_dlgs_138_2024_art_25_5_d_3)), item(cross_border_impact, where_known, cite(it_dlgs_138_2024_art_25_5_d_4)), item(information_to_determine_cross_border_impact, always, cite(it_dlgs_138_2024_art_25_2))]).

content_citations(pre_notification, [cite(it_dlgs_138_2024_art_25_5_a), cite(it_dlgs_138_2024_art_25_2)]).
content_citations(incident_notification, [cite(it_dlgs_138_2024_art_25_5_b), cite(it_dlgs_138_2024_art_25_6), cite(it_dlgs_138_2024_art_25_2)]).
content_citations(interim_report, [cite(it_dlgs_138_2024_art_25_5_c), cite(it_dlgs_138_2024_art_25_2)]).
content_citations(final_report, [cite(it_dlgs_138_2024_art_25_5_d), cite(it_dlgs_138_2024_art_25_5_d_1), cite(it_dlgs_138_2024_art_25_5_d_2), cite(it_dlgs_138_2024_art_25_5_d_3), cite(it_dlgs_138_2024_art_25_5_d_4), cite(it_dlgs_138_2024_art_25_2)]).
content_citations(monthly_progress_report, [cite(it_dlgs_138_2024_art_25_5_e), cite(it_dlgs_138_2024_art_25_2)]).
content_citations(final_report_after_handling, [cite(it_dlgs_138_2024_art_25_5_e), cite(it_dlgs_138_2024_art_25_5_d_1), cite(it_dlgs_138_2024_art_25_5_d_2), cite(it_dlgs_138_2024_art_25_5_d_3), cite(it_dlgs_138_2024_art_25_5_d_4), cite(it_dlgs_138_2024_art_25_2)]).

timeliness_citations(pre_notification, [cite(it_dlgs_138_2024_art_25_5_a)]).
timeliness_citations(incident_notification, [cite(it_dlgs_138_2024_art_25_5_b), cite(it_dlgs_138_2024_art_25_6), cite(it_dlgs_138_2024_art_2_1_tt)]).

report_citations(final_report, [cite(it_dlgs_138_2024_art_25_5_d)]).
report_citations(final_report_after_handling, [cite(it_dlgs_138_2024_art_25_5_e)]).

query_citations(incident_significance, [cite(it_dlgs_138_2024_art_25_4), cite(it_dlgs_138_2024_art_25_4_a), cite(it_dlgs_138_2024_art_25_4_b), cite(it_dlgs_138_2024_art_2_1_t)]).
query_citations(incident_notification_duty, [cite(it_dlgs_138_2024_art_25_1), cite(it_dlgs_138_2024_art_6_1), cite(it_dlgs_138_2024_art_6_3), cite(it_dlgs_138_2024_art_5_1), cite(it_dlgs_138_2024_art_4_3), cite(it_dlgs_138_2024_art_4_4), cite(it_dlgs_138_2024_art_4_5), cite(it_dlgs_138_2024_art_3_15), cite(it_dlgs_138_2024_art_3_14), cite(it_dlgs_138_2024_art_32_3), cite(it_dlgs_138_2024_art_33_1_b), cite(it_dlgs_138_2024_art_42_1_c), cite(it_dlgs_138_2024_art_31_2), cite(it_dlgs_138_2024_art_25_4), cite(it_dlgs_138_2024_art_25_4_a), cite(it_dlgs_138_2024_art_25_4_b), cite(it_dlgs_138_2024_art_2_1_t), cite(it_dlgs_138_2024_art_33_1_c)]).
query_citations(incident_notification_steps, [cite(it_dlgs_138_2024_art_25_1), cite(it_dlgs_138_2024_art_6_1), cite(it_dlgs_138_2024_art_6_3), cite(it_dlgs_138_2024_art_5_1), cite(it_dlgs_138_2024_art_4_3), cite(it_dlgs_138_2024_art_4_4), cite(it_dlgs_138_2024_art_4_5), cite(it_dlgs_138_2024_art_3_15), cite(it_dlgs_138_2024_art_3_14), cite(it_dlgs_138_2024_art_32_3), cite(it_dlgs_138_2024_art_33_1_b), cite(it_dlgs_138_2024_art_42_1_c), cite(it_dlgs_138_2024_art_31_2), cite(it_dlgs_138_2024_art_25_4), cite(it_dlgs_138_2024_art_25_4_a), cite(it_dlgs_138_2024_art_25_4_b), cite(it_dlgs_138_2024_art_2_1_t), cite(it_dlgs_138_2024_art_33_1_c), cite(it_dlgs_138_2024_art_25_5), cite(it_dlgs_138_2024_art_25_5_a), cite(it_dlgs_138_2024_art_25_5_b), cite(it_dlgs_138_2024_art_25_5_c), cite(it_dlgs_138_2024_art_25_5_d), cite(it_dlgs_138_2024_art_25_5_e), cite(it_dlgs_138_2024_art_25_6), cite(it_dlgs_138_2024_art_2_1_tt), cite(it_dlgs_138_2024_art_2_1_i)]).
query_citations(recipient_information_duty, [cite(it_dlgs_138_2024_art_25_1), cite(it_dlgs_138_2024_art_6_1), cite(it_dlgs_138_2024_art_6_3), cite(it_dlgs_138_2024_art_5_1), cite(it_dlgs_138_2024_art_4_3), cite(it_dlgs_138_2024_art_4_4), cite(it_dlgs_138_2024_art_4_5), cite(it_dlgs_138_2024_art_3_15), cite(it_dlgs_138_2024_art_3_14), cite(it_dlgs_138_2024_art_32_3), cite(it_dlgs_138_2024_art_33_1_b), cite(it_dlgs_138_2024_art_42_1_c), cite(it_dlgs_138_2024_art_31_2), cite(it_dlgs_138_2024_art_25_4), cite(it_dlgs_138_2024_art_25_4_a), cite(it_dlgs_138_2024_art_25_4_b), cite(it_dlgs_138_2024_art_2_1_t), cite(it_dlgs_138_2024_art_25_9), cite(it_dlgs_138_2024_art_25_10), cite(it_dlgs_138_2024_art_2_1_cc), cite(it_dlgs_138_2024_art_2_1_bb)]).
query_citations(missed_notification_consequence, [cite(it_dlgs_138_2024_art_25_1), cite(it_dlgs_138_2024_art_6_1), cite(it_dlgs_138_2024_art_6_3), cite(it_dlgs_138_2024_art_5_1), cite(it_dlgs_138_2024_art_4_3), cite(it_dlgs_138_2024_art_4_4), cite(it_dlgs_138_2024_art_4_5), cite(it_dlgs_138_2024_art_3_15), cite(it_dlgs_138_2024_art_3_14), cite(it_dlgs_138_2024_art_32_3), cite(it_dlgs_138_2024_art_33_1_b), cite(it_dlgs_138_2024_art_42_1_c), cite(it_dlgs_138_2024_art_31_2), cite(it_dlgs_138_2024_art_25_4), cite(it_dlgs_138_2024_art_25_4_a), cite(it_dlgs_138_2024_art_25_4_b), cite(it_dlgs_138_2024_art_2_1_t), cite(it_dlgs_138_2024_art_33_1_c), cite(it_dlgs_138_2024_art_38_8), cite(it_dlgs_138_2024_art_38_8_a), cite(it_dlgs_138_2024_art_38_9), cite(it_dlgs_138_2024_art_38_9_a), cite(it_dlgs_138_2024_art_38_9_b), cite(it_dlgs_138_2024_art_38_9_c), cite(it_dlgs_138_2024_art_38_9_d), cite(it_dlgs_138_2024_art_38_14)]).
query_citations(voluntary_notification_possible, [cite(it_dlgs_138_2024_art_26_1), cite(it_dlgs_138_2024_art_26_1_a), cite(it_dlgs_138_2024_art_26_1_b), cite(it_dlgs_138_2024_art_2_1_u), cite(it_dlgs_138_2024_art_2_1_bb)]).

read_list(incident_significance, [event_is_incident, serious_operational_disruption_or_financial_loss, considerable_material_or_non_material_loss_to_others]).
read_list(incident_notification_duty, [entity_class, under_italian_jurisdiction, excluded_by_article_4, exempted_from_regulation_2022_2554, dora_sector_entity, domain_name_registration_services_only, perimeter_listed_system_only, perimeter_entity_incident_notified_under_dl_105, event_is_incident, serious_operational_disruption_or_financial_loss, considerable_material_or_non_material_loss_to_others, article_25_obligations_apply_to_entity, acn_terms_under_article_31_differ]).
read_list(incident_notification_steps, [entity_class, under_italian_jurisdiction, excluded_by_article_4, exempted_from_regulation_2022_2554, dora_sector_entity, domain_name_registration_services_only, perimeter_listed_system_only, perimeter_entity_incident_notified_under_dl_105, event_is_incident, serious_operational_disruption_or_financial_loss, considerable_material_or_non_material_loss_to_others, trust_service_provider, incident_affects_trust_services, interim_report_requested, incident_ongoing_at_final_report, article_25_obligations_apply_to_entity, acn_terms_under_article_31_differ]).
read_list(recipient_information_duty, [entity_class, under_italian_jurisdiction, excluded_by_article_4, exempted_from_regulation_2022_2554, dora_sector_entity, domain_name_registration_services_only, perimeter_listed_system_only, recipient_information_appropriate_and_possible, event_is_incident, serious_operational_disruption_or_financial_loss, considerable_material_or_non_material_loss_to_others, significant_cyber_threat_to_recipients, threat_nature_information_appropriate, article_25_obligations_apply_to_entity, acn_terms_under_article_31_differ]).
read_list(missed_notification_consequence, [entity_class, under_italian_jurisdiction, excluded_by_article_4, exempted_from_regulation_2022_2554, dora_sector_entity, domain_name_registration_services_only, perimeter_listed_system_only, perimeter_entity_incident_notified_under_dl_105, event_is_incident, serious_operational_disruption_or_financial_loss, considerable_material_or_non_material_loss_to_others, public_administration_or_annex_iv_entity, repeated_specific_violation_within_five_years, article_25_obligations_apply_to_entity, acn_terms_under_article_31_differ]).
read_list(timeliness(pre_notification), [step_without_undue_delay]).
read_list(timeliness(incident_notification), [trust_service_provider, incident_affects_trust_services, step_without_undue_delay]).

content_step_values([pre_notification, incident_notification, interim_report, final_report, monthly_progress_report, final_report_after_handling]).

notification_step_values([pre_notification, incident_notification]).

report_step_values([final_report, final_report_after_handling]).

subject_values([incident_not_significant, cyber_threat, near_miss, significant_incident]).

key_kind(entity_class, plain).
key_kind(under_italian_jurisdiction, plain).
key_kind(excluded_by_article_4, plain).
key_kind(exempted_from_regulation_2022_2554, plain).
key_kind(dora_sector_entity, plain).
key_kind(domain_name_registration_services_only, plain).
key_kind(perimeter_listed_system_only, plain).
key_kind(perimeter_entity_incident_notified_under_dl_105, plain).
key_kind(recipient_information_appropriate_and_possible, plain).
key_kind(event_is_incident, plain).
key_kind(serious_operational_disruption_or_financial_loss, plain).
key_kind(considerable_material_or_non_material_loss_to_others, plain).
key_kind(trust_service_provider, plain).
key_kind(incident_affects_trust_services, plain).
key_kind(interim_report_requested, plain).
key_kind(incident_ongoing_at_final_report, plain).
key_kind(step_without_undue_delay, plain).
key_kind(significant_cyber_threat_to_recipients, plain).
key_kind(threat_nature_information_appropriate, plain).
key_kind(public_administration_or_annex_iv_entity, plain).
key_kind(repeated_specific_violation_within_five_years, plain).
key_kind(article_25_obligations_apply_to_entity, outside).
key_kind(acn_terms_under_article_31_differ, outside).

key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, State) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value),
    key_kind(Key, Kind),
    present_state(Kind, Value, State).

present_state(plain, Value, Value).
present_state(outside, attested(Value, _Attestation), Value).

same_t(Left, Right, true) :-
    Left == Right.
same_t(Left, Right, false) :-
    Left \== Right.

negation_t(true, false).
negation_t(false, true).

both_t(true, Truth, Truth).
both_t(false, _, false).

either_t(true, _, true).
either_t(false, Truth, Truth).

state_is_t(Profile, Key, Value, Truth) :-
    key_state(Profile, Key, State),
    same_t(State, Value, Truth).

state_not_t(Profile, Key, Value, Truth) :-
    state_is_t(Profile, Key, Value, Same),
    negation_t(Same, Truth).

identical_member_t(_, [], false).
identical_member_t(Element, [Candidate|_], true) :-
    Element == Candidate.
identical_member_t(Element, [Candidate|Candidates], Truth) :-
    Element \== Candidate,
    identical_member_t(Element, Candidates, Truth).

greater_t(Value, Limit, true) :-
    Value #> Limit.
greater_t(Value, Limit, false) :-
    Value #=< Limit.

inputs_pairs(_, [], []).
inputs_pairs(Profile, [Key|Keys], Pairs) :-
    key_kind(Key, Kind),
    key_state(Profile, Key, State),
    pair_entry(Kind, State, Key, Later, Pairs),
    inputs_pairs(Profile, Keys, Later).

pair_entry(outside, State, Key, Later, [Key - State|Later]).
pair_entry(plain, absent, _, Later, Later).
pair_entry(plain, State, Key, Later, [Key - State|Later]) :-
    State \== absent.

outside_basis(_, [], []).
outside_basis(Profile, [Key|Keys], Basis) :-
    key_state(Profile, Key, State),
    outside_basis_entry(State, Profile, Key, Later, Basis),
    outside_basis(Profile, Keys, Later).

outside_basis_entry(absent, _, _, Later, Later).
outside_basis_entry(State, Profile, Key, Later, [outside_fact(Key, Attested)|Later]) :-
    State \== absent,
    profile_get(Profile, Key, Attested).

both_outside_basis(Profile, Basis) :-
    outside_basis(Profile, [article_25_obligations_apply_to_entity, acn_terms_under_article_31_differ], Basis).

power_basis(Profile, Basis) :-
    both_outside_basis(Profile, Facts),
    power_row(Power),
    append(Facts, [Power], Basis).

referral_term(application_absent, Pairs, needs_legal_review(cross_reference_unresolved(cite(it_dlgs_138_2024_art_42_1_c), cite(it_dlgs_138_2024_article_25_application_statement)), [resolution(cite(it_dlgs_138_2024_article_25_application_statement), not_attempted), inputs_relied_on(Pairs)])) :-
    implements(it_dlgs_138_2024_art_42_1_c).
referral_term(terms_differ, Pairs, needs_legal_review(cross_reference_unresolved(cite(it_dlgs_138_2024_art_31_2), cite(it_dlgs_138_2024_acn_determination_terms_statement)), [resolution(cite(it_dlgs_138_2024_acn_determination_terms_statement), not_attempted), inputs_relied_on(Pairs)])) :-
    implements(it_dlgs_138_2024_art_31_2).
referral_term(terms_absent, Pairs, needs_legal_review(cross_reference_unresolved(cite(it_dlgs_138_2024_art_31_2), cite(it_dlgs_138_2024_acn_determination_terms_statement)), [resolution(cite(it_dlgs_138_2024_acn_determination_terms_statement), not_attempted), inputs_relied_on(Pairs)])) :-
    implements(it_dlgs_138_2024_art_31_2).

open_textured_term(Key, Citation, Pairs, needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)])).

open_textured_result(Key, Pairs, Result) :-
    judgement_citation(Key, Citation),
    open_textured_term(Key, Citation, Pairs, Result).

open_referral(Query, Profile, Key, status(Result)) :-
    read_list(Query, Keys),
    inputs_pairs(Profile, Keys, Pairs),
    open_textured_result(Key, Pairs, Result).

outside_referral(Query, Profile, Kind, status(Result)) :-
    read_list(Query, Keys),
    inputs_pairs(Profile, Keys, Pairs),
    referral_term(Kind, Pairs, Result).

outside_fact_step(Profile, Step) :-
    key_state(Profile, article_25_obligations_apply_to_entity, Application),
    application_step(Application, Profile, Step).

application_step(absent, _, application_absent).
application_step(Application, Profile, Step) :-
    Application \== absent,
    key_state(Profile, acn_terms_under_article_31_differ, Terms),
    terms_step(Terms, Step).

terms_step(true, terms_differ).
terms_step(absent, terms_absent).
terms_step(false, none).

missing_when(true, Key, _, status(indeterminate([Key]))).
missing_when(false, _, Continue, Answer) :-
    call(Continue, Answer).

missing_branch(missing(Key), _, status(indeterminate([Key]))).
missing_branch(none, Continue, Answer) :-
    call(Continue, Answer).

open_when(true, Query, Profile, Key, _, Answer) :-
    open_referral(Query, Profile, Key, Answer).
open_when(false, _, _, _, Continue, Answer) :-
    call(Continue, Answer).

unsure_branch(open(Key), Query, Profile, _, Answer) :-
    open_referral(Query, Profile, Key, Answer).
unsure_branch(none, _, _, Continue, Answer) :-
    call(Continue, Answer).

outside_branch(none, _, _, Continue, Answer) :-
    call(Continue, Answer).
outside_branch(application_absent, Query, Profile, _, Answer) :-
    outside_referral(Query, Profile, application_absent, Answer).
outside_branch(terms_differ, Query, Profile, _, Answer) :-
    outside_referral(Query, Profile, terms_differ, Answer).
outside_branch(terms_absent, Query, Profile, _, Answer) :-
    outside_referral(Query, Profile, terms_absent, Answer).

scope_absent_branch(absent(Key), _, status(indeterminate([Key]))).
scope_absent_branch(none, Continue, Answer) :-
    call(Continue, Answer).

plain_outcome(final(Result), Citations, Result, Citations).
plain_outcome(status(Result), _, Result, []).

basis_outcome(final(Result, Basis), Citations, Result, Basis, Citations).
basis_outcome(status(Result), _, Result, [], []).

scope_walk(_, [], none).
scope_walk(Profile, [Key|Keys], Scope) :-
    key_state(Profile, Key, State),
    scope_exclusion(Key, Value, Ground, _),
    scope_case(State, Value, Ground, Key, Profile, Keys, Scope).

scope_case(absent, _, _, Key, _, _, absent(Key)).
scope_case(State, Value, Ground, _, _, _, excludes(Ground)) :-
    implements(it_dlgs_138_2024_art_25_1),
    State == Value.
scope_case(State, Value, _, _, Profile, Keys, Scope) :-
    State \== absent,
    State \== Value,
    scope_walk(Profile, Keys, Scope).

scope_excludes_t(Profile, Truth) :-
    scope_keys(Keys),
    any_excludes_t(Keys, Profile, Truth).

any_excludes_t([], _, false).
any_excludes_t([Key|Keys], Profile, Truth) :-
    implements(it_dlgs_138_2024_art_3_1),
    key_state(Profile, Key, State),
    scope_exclusion(Key, Value, _, _),
    same_t(State, Value, Here),
    any_excludes_rest(Here, Keys, Profile, Truth).

any_excludes_rest(true, _, _, true).
any_excludes_rest(false, Keys, Profile, Truth) :-
    any_excludes_t(Keys, Profile, Truth).

letters_not_false_t(Profile, Truth) :-
    state_not_t(Profile, serious_operational_disruption_or_financial_loss, false, DisruptionOpen),
    state_not_t(Profile, considerable_material_or_non_material_loss_to_others, false, LossesOpen),
    either_t(DisruptionOpen, LossesOpen, Truth).

letter_true_t(Profile, Truth) :-
    implements(it_dlgs_138_2024_art_25_4),
    state_is_t(Profile, serious_operational_disruption_or_financial_loss, true, Disruption),
    state_is_t(Profile, considerable_material_or_non_material_loss_to_others, true, Losses),
    either_t(Disruption, Losses, Truth).

neither_letter_true_t(Profile, Truth) :-
    letter_true_t(Profile, Any),
    negation_t(Any, Truth).

significance_possible_t(Profile, Truth) :-
    implements(it_dlgs_138_2024_art_25_4),
    state_not_t(Profile, event_is_incident, false, EventOpen),
    letters_not_false_t(Profile, LettersOpen),
    both_t(EventOpen, LettersOpen, Truth).

significance_settled_t(Profile, Truth) :-
    implements(it_dlgs_138_2024_art_25_4),
    state_is_t(Profile, event_is_incident, true, Event),
    letter_true_t(Profile, Letter),
    both_t(Event, Letter, Truth).

not_significant_settled_t(Profile, Truth) :-
    implements(it_dlgs_138_2024_art_2_1_t),
    state_is_t(Profile, event_is_incident, false, NoEvent),
    state_is_t(Profile, serious_operational_disruption_or_financial_loss, false, NoDisruption),
    state_is_t(Profile, considerable_material_or_non_material_loss_to_others, false, NoLosses),
    both_t(NoDisruption, NoLosses, NoLetter),
    either_t(NoEvent, NoLetter, Truth).

event_open_neither_t(Profile, Truth) :-
    state_not_t(Profile, event_is_incident, false, EventOpen),
    neither_letter_true_t(Profile, Neither),
    both_t(EventOpen, Neither, Truth).

letter_absent_pick(false, _, none).
letter_absent_pick(true, Profile, Pick) :-
    key_state(Profile, serious_operational_disruption_or_financial_loss, Disruption),
    key_state(Profile, considerable_material_or_non_material_loss_to_others, Losses),
    first_absent_letter(Disruption, Losses, Pick).

first_absent_letter(absent, _, missing(serious_operational_disruption_or_financial_loss)).
first_absent_letter(Disruption, absent, missing(considerable_material_or_non_material_loss_to_others)) :-
    Disruption \== absent.
first_absent_letter(Disruption, Losses, none) :-
    Disruption \== absent,
    Losses \== absent.

letter_unsure_pick(false, _, none).
letter_unsure_pick(true, Profile, Pick) :-
    key_state(Profile, serious_operational_disruption_or_financial_loss, Disruption),
    key_state(Profile, considerable_material_or_non_material_loss_to_others, Losses),
    first_unsure_letter(Disruption, Losses, Pick).

first_unsure_letter(unsure, _, open(serious_operational_disruption_or_financial_loss)).
first_unsure_letter(Disruption, unsure, open(considerable_material_or_non_material_loss_to_others)) :-
    Disruption \== unsure.
first_unsure_letter(Disruption, Losses, none) :-
    Disruption \== unsure,
    Losses \== unsure.

significance_keys(Profile, Pick) :-
    state_is_t(Profile, event_is_incident, absent, EventAbsent),
    letters_not_false_t(Profile, LettersOpen),
    both_t(EventAbsent, LettersOpen, FirstStep),
    significance_keys_first(FirstStep, Profile, Pick).

significance_keys_first(true, _, missing(event_is_incident)).
significance_keys_first(false, Profile, Pick) :-
    event_open_neither_t(Profile, SecondStep),
    letter_absent_pick(SecondStep, Profile, Pick).

unsure_significance(Profile, Pick) :-
    state_is_t(Profile, event_is_incident, unsure, EventUnsure),
    unsure_significance_first(EventUnsure, Profile, Pick).

unsure_significance_first(true, _, open(event_is_incident)).
unsure_significance_first(false, Profile, Pick) :-
    neither_letter_true_t(Profile, Neither),
    letter_unsure_pick(Neither, Profile, Pick).

no_duty_settled_t(Profile, Truth) :-
    implements(it_dlgs_138_2024_art_25_1),
    scope_excludes_t(Profile, Excluded),
    state_is_t(Profile, article_25_obligations_apply_to_entity, false, NotYetApplicable),
    state_is_t(Profile, perimeter_entity_incident_notified_under_dl_105, true, PerimeterNotified),
    state_is_t(Profile, acn_terms_under_article_31_differ, false, TermsSame),
    not_significant_settled_t(Profile, NotSignificant),
    both_t(TermsSame, NotSignificant, TextNotSignificant),
    either_t(Excluded, NotYetApplicable, First),
    either_t(First, PerimeterNotified, Second),
    either_t(Second, TextNotSignificant, Truth).

incident_significance(Profile, Result, Citations) :-
    nis2_decree_incident_notification_input_problems(Profile, Problems),
    significance_answer(Problems, Profile, Result, Citations).

significance_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
significance_answer([], Profile, Result, Citations) :-
    significance_ladder(Profile, Outcome),
    query_citations(incident_significance, FinalCitations),
    plain_outcome(Outcome, FinalCitations, Result, Citations).

significance_ladder(Profile, Answer) :-
    not_significant_settled_t(Profile, Settled),
    significance_route(Settled, Profile, Answer).

significance_route(true, _, final(not_significant)) :-
    implements(it_dlgs_138_2024_art_25_4).
significance_route(false, Profile, Answer) :-
    state_is_t(Profile, event_is_incident, absent, EventAbsent),
    missing_when(EventAbsent, event_is_incident, significance_letters(Profile), Answer).

significance_letters(Profile, Answer) :-
    neither_letter_true_t(Profile, Neither),
    letter_absent_pick(Neither, Profile, Pick),
    missing_branch(Pick, significance_unsure(Profile), Answer).

significance_unsure(Profile, Answer) :-
    unsure_significance(Profile, Pick),
    unsure_branch(Pick, incident_significance, Profile, significance_holds(Profile), Answer).

significance_holds(_, final(significant)) :-
    implements(it_dlgs_138_2024_art_25_4).

incident_notification_duty(Profile, Result, Basis, Citations) :-
    nis2_decree_incident_notification_input_problems(Profile, Problems),
    duty_answer(Problems, Profile, Result, Basis, Citations).

duty_answer([Problem|Problems], _, input_problems([Problem|Problems]), [], []).
duty_answer([], Profile, Result, Basis, Citations) :-
    duty_ladder(Profile, Outcome),
    query_citations(incident_notification_duty, FinalCitations),
    basis_outcome(Outcome, FinalCitations, Result, Basis, Citations).

duty_ladder(Profile, Answer) :-
    scope_keys(Keys),
    scope_walk(Profile, Keys, Scope),
    duty_scope(Scope, Profile, Answer).

duty_scope(absent(Key), _, status(indeterminate([Key]))).
duty_scope(excludes(Ground), _, final(not_notifiable(Ground), [])) :-
    implements(it_dlgs_138_2024_art_25_1).
duty_scope(none, Profile, Answer) :-
    state_is_t(Profile, article_25_obligations_apply_to_entity, false, NotYetApplicable),
    duty_application(NotYetApplicable, Profile, Answer).

duty_application(true, Profile, final(not_notifiable(obligations_not_yet_applicable), Basis)) :-
    implements(it_dlgs_138_2024_art_42_1_c),
    outside_basis(Profile, [article_25_obligations_apply_to_entity], Basis).
duty_application(false, Profile, Answer) :-
    state_is_t(Profile, event_is_incident, absent, EventAbsent),
    missing_when(EventAbsent, event_is_incident, duty_decisive_letter(Profile), Answer).

duty_decisive_letter(Profile, Answer) :-
    key_state(Profile, event_is_incident, Event),
    key_state(Profile, serious_operational_disruption_or_financial_loss, Disruption),
    key_state(Profile, considerable_material_or_non_material_loss_to_others, Losses),
    decisive_letter_pick(Event, Disruption, Losses, Pick),
    missing_branch(Pick, duty_perimeter_key(Profile), Answer).

decisive_letter_pick(false, _, _, none).
decisive_letter_pick(Event, absent, false, missing(serious_operational_disruption_or_financial_loss)) :-
    Event \== false.
decisive_letter_pick(Event, false, absent, missing(considerable_material_or_non_material_loss_to_others)) :-
    Event \== false.
decisive_letter_pick(Event, Disruption, Losses, none) :-
    Event \== false,
    Disruption - Losses \== absent - false,
    Disruption - Losses \== false - absent.

duty_perimeter_key(Profile, Answer) :-
    significance_possible_t(Profile, Possible),
    state_is_t(Profile, perimeter_entity_incident_notified_under_dl_105, absent, PerimeterAbsent),
    both_t(Possible, PerimeterAbsent, Missing),
    missing_when(Missing, perimeter_entity_incident_notified_under_dl_105, duty_letters(Profile), Answer).

duty_letters(Profile, Answer) :-
    event_open_neither_t(Profile, Open),
    letter_absent_pick(Open, Profile, Pick),
    missing_branch(Pick, duty_outside(Profile), Answer).

duty_outside(Profile, Answer) :-
    outside_fact_step(Profile, Step),
    outside_branch(Step, incident_notification_duty, Profile, duty_not_incident(Profile), Answer).

duty_not_incident(Profile, Answer) :-
    state_is_t(Profile, event_is_incident, false, NoEvent),
    duty_not_incident_route(NoEvent, Profile, Answer).

duty_not_incident_route(true, Profile, final(not_notifiable(not_an_incident), Basis)) :-
    implements(it_dlgs_138_2024_art_2_1_t),
    both_outside_basis(Profile, Basis).
duty_not_incident_route(false, Profile, Answer) :-
    unsure_significance(Profile, Pick),
    unsure_branch(Pick, incident_notification_duty, Profile, duty_significant(Profile), Answer).

duty_significant(Profile, Answer) :-
    letter_true_t(Profile, Significant),
    duty_significant_route(Significant, Profile, Answer).

duty_significant_route(true, Profile, Answer) :-
    key_state(Profile, perimeter_entity_incident_notified_under_dl_105, Perimeter),
    duty_perimeter_route(Perimeter, Profile, Answer).
duty_significant_route(false, Profile, final(not_notifiable(not_significant), Basis)) :-
    implements(it_dlgs_138_2024_art_25_4),
    both_outside_basis(Profile, Basis).

duty_perimeter_route(true, Profile, final(not_notifiable(perimeter_notification_article_33_1_c), Basis)) :-
    implements(it_dlgs_138_2024_art_33_1_c),
    both_outside_basis(Profile, Basis).
duty_perimeter_route(false, Profile, final(notifiable, Basis)) :-
    implements(it_dlgs_138_2024_art_25_1),
    both_outside_basis(Profile, Basis).

incident_notification_steps(Profile, Result, Citations) :-
    nis2_decree_incident_notification_input_problems(Profile, Problems),
    steps_answer(Problems, Profile, Result, Citations).

steps_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
steps_answer([], Profile, Result, Citations) :-
    steps_ladder(Profile, Outcome),
    query_citations(incident_notification_steps, FinalCitations),
    plain_outcome(Outcome, FinalCitations, Result, Citations).

steps_ladder(Profile, Answer) :-
    no_duty_settled_t(Profile, NoDuty),
    steps_route(NoDuty, Profile, Answer).

steps_route(true, _, final(no_notification_duty)) :-
    implements(it_dlgs_138_2024_art_25_1).
steps_route(false, Profile, Answer) :-
    scope_keys(Keys),
    scope_walk(Profile, Keys, Scope),
    scope_absent_branch(Scope, steps_perimeter_key(Profile), Answer).

steps_perimeter_key(Profile, Answer) :-
    state_is_t(Profile, perimeter_entity_incident_notified_under_dl_105, absent, PerimeterAbsent),
    missing_when(PerimeterAbsent, perimeter_entity_incident_notified_under_dl_105, steps_significance_keys(Profile), Answer).

steps_significance_keys(Profile, Answer) :-
    significance_keys(Profile, Pick),
    missing_branch(Pick, steps_step_keys(Profile), Answer).

steps_step_keys(Profile, Answer) :-
    significance_possible_t(Profile, Possible),
    steps_step_keys_route(Possible, Profile, Answer).

steps_step_keys_route(true, Profile, Answer) :-
    key_state(Profile, trust_service_provider, Provider),
    key_state(Profile, incident_affects_trust_services, Affects),
    key_state(Profile, interim_report_requested, Interim),
    key_state(Profile, incident_ongoing_at_final_report, Ongoing),
    step_keys_pick(Provider, Affects, Interim, Ongoing, Pick),
    missing_branch(Pick, steps_outside(Profile), Answer).
steps_step_keys_route(false, Profile, Answer) :-
    steps_outside(Profile, Answer).

step_keys_pick(Provider, Affects, Interim, Ongoing, Pick) :-
    same_t(Provider, absent, ProviderAbsent),
    same_t(Affects, false, AffectsFalse),
    negation_t(AffectsFalse, AffectsOpen),
    both_t(ProviderAbsent, AffectsOpen, First),
    step_keys_first(First, Provider, Affects, Interim, Ongoing, Pick).

step_keys_first(true, _, _, _, _, missing(trust_service_provider)).
step_keys_first(false, Provider, Affects, Interim, Ongoing, Pick) :-
    same_t(Provider, true, ProviderTrue),
    same_t(Affects, absent, AffectsAbsent),
    both_t(ProviderTrue, AffectsAbsent, Second),
    step_keys_second(Second, Interim, Ongoing, Pick).

step_keys_second(true, _, _, missing(incident_affects_trust_services)).
step_keys_second(false, Interim, Ongoing, Pick) :-
    step_keys_later(Interim, Ongoing, Pick).

step_keys_later(absent, _, missing(interim_report_requested)).
step_keys_later(Interim, absent, missing(incident_ongoing_at_final_report)) :-
    Interim \== absent.
step_keys_later(Interim, Ongoing, none) :-
    Interim \== absent,
    Ongoing \== absent.

steps_outside(Profile, Answer) :-
    outside_fact_step(Profile, Step),
    outside_branch(Step, incident_notification_steps, Profile, steps_unsure(Profile), Answer).

steps_unsure(Profile, Answer) :-
    unsure_significance(Profile, Pick),
    unsure_branch(Pick, incident_notification_steps, Profile, steps_trust_unsure(Profile), Answer).

steps_trust_unsure(Profile, Answer) :-
    state_is_t(Profile, trust_service_provider, true, Provider),
    state_is_t(Profile, incident_affects_trust_services, unsure, AffectsUnsure),
    both_t(Provider, AffectsUnsure, Refer),
    open_when(Refer, incident_notification_steps, Profile, incident_affects_trust_services, steps_due(Profile), Answer).

steps_due(Profile, final(steps(List))) :-
    implements(it_dlgs_138_2024_art_25_5),
    steps_list(Profile, List).

steps_list(Profile, List) :-
    pre_notification_step(PreNotification),
    state_is_t(Profile, trust_service_provider, true, Provider),
    state_is_t(Profile, incident_affects_trust_services, true, Affects),
    both_t(Provider, Affects, Derogation),
    incident_notification_step(Derogation, Notification),
    key_state(Profile, interim_report_requested, Interim),
    interim_steps(Interim, InterimSteps),
    final_report_step(FinalReport),
    key_state(Profile, incident_ongoing_at_final_report, Ongoing),
    ongoing_steps(Ongoing, OngoingSteps),
    append([[PreNotification, Notification], InterimSteps, [FinalReport], OngoingSteps], List).

pre_notification_step(step_due(pre_notification, hours_after_awareness(Hours), Recipient, Citation)) :-
    implements(it_dlgs_138_2024_art_25_5_a),
    hour_limit_value(pre_notification, Hours, Citation),
    notification_recipient(Recipient, _).

incident_notification_step(true, step_due(incident_notification, hours_after_awareness(Hours), Recipient, Citation)) :-
    implements(it_dlgs_138_2024_art_25_6),
    hour_limit_value(trust_service_notification, Hours, Citation),
    notification_recipient(Recipient, _).
incident_notification_step(false, step_due(incident_notification, hours_after_awareness(Hours), Recipient, Citation)) :-
    implements(it_dlgs_138_2024_art_25_5_b),
    hour_limit_value(incident_notification, Hours, Citation),
    notification_recipient(Recipient, _).

interim_steps(true, [step_due(interim_report, no_limit_stated_in_pinned_text, Recipient, cite(it_dlgs_138_2024_art_25_5_c))]) :-
    implements(it_dlgs_138_2024_art_25_5_c),
    notification_recipient(Recipient, _).
interim_steps(false, []).

final_report_step(step_due(final_report, months_after_notification_transmission(Months), Recipient, Citation)) :-
    implements(it_dlgs_138_2024_art_25_5_d),
    report_period_months_value(final_report, Months, Citation),
    notification_recipient(Recipient, _).

ongoing_steps(true, [step_due(monthly_progress_report, monthly, Recipient, cite(it_dlgs_138_2024_art_25_5_e)), step_due(final_report_after_handling, months_after_handling_conclusion(Months), Recipient, Citation)]) :-
    implements(it_dlgs_138_2024_art_25_5_e),
    report_period_months_value(final_report_after_handling, Months, Citation),
    notification_recipient(Recipient, _).
ongoing_steps(false, []).

query_problems(Profile, Checks, Problems) :-
    nis2_decree_incident_notification_input_problems(Profile, ProfileProblems),
    argument_problems(Checks, ArgumentProblems),
    append(ProfileProblems, ArgumentProblems, Problems).

argument_problems([], []).
argument_problems([Name - Valid|Checks], Problems) :-
    argument_problem(Valid, Name, Later, Problems),
    argument_problems(Checks, Later).

argument_problem(true, _, Later, Later).
argument_problem(false, Name, Later, [wrong_type(Name)|Later]).

integer_t(Term, Truth) :-
    findall(integer_found, integer(Term), Found),
    found_truth(Found, Truth).

found_truth([], false).
found_truth([integer_found], true).

hours_argument_t(Hours, Truth) :-
    integer_t(Hours, IsInteger),
    hours_range_t(IsInteger, Hours, Truth).

hours_range_t(false, _, false).
hours_range_t(true, Hours, true) :-
    Hours #>= 0.
hours_range_t(true, Hours, false) :-
    Hours #< 0.

range_t(Value, Low, High, true) :-
    Value #>= Low,
    Value #=< High.
range_t(Value, Low, _, false) :-
    Value #< Low.
range_t(Value, _, High, false) :-
    Value #> High.

date_argument_t(Term, false) :-
    var(Term).
date_argument_t(Term, Truth) :-
    nonvar(Term),
    date_shape_t(Term, Truth).

date_shape_t(date(Year, Month, Day), Truth) :-
    integer_t(Year, YearInteger),
    integer_t(Month, MonthInteger),
    integer_t(Day, DayInteger),
    both_t(YearInteger, MonthInteger, Partial),
    both_t(Partial, DayInteger, Integers),
    calendar_year_t(Integers, Year, Month, Day, Truth).
date_shape_t(Term, false) :-
    Term \= date(_, _, _).

calendar_year_t(false, _, _, _, false).
calendar_year_t(true, Year, Month, Day, Truth) :-
    calendar_year_range(FirstYear, LastYear),
    range_t(Year, FirstYear, LastYear, YearValid),
    calendar_month_t(YearValid, Year, Month, Day, Truth).

calendar_month_t(false, _, _, _, false).
calendar_month_t(true, Year, Month, Day, Truth) :-
    range_t(Month, 1, 12, MonthValid),
    calendar_day_t(MonthValid, Year, Month, Day, Truth).

calendar_day_t(false, _, _, _, false).
calendar_day_t(true, Year, Month, Day, Truth) :-
    month_length(Year, Month, LastDay),
    range_t(Day, 1, LastDay, Truth).

month_kind(1, long).
month_kind(2, february).
month_kind(3, long).
month_kind(4, short).
month_kind(5, long).
month_kind(6, short).
month_kind(7, long).
month_kind(8, long).
month_kind(9, short).
month_kind(10, long).
month_kind(11, short).
month_kind(12, long).

month_length(Year, Month, Length) :-
    month_kind(Month, Kind),
    kind_length(Kind, Year, Length).

kind_length(long, _, 31).
kind_length(short, _, 30).
kind_length(february, Year, 29) :-
    leap_year_t(Year, true).
kind_length(february, Year, 28) :-
    leap_year_t(Year, false).

leap_year_t(Year, true) :-
    0 #= Year mod 400.
leap_year_t(Year, true) :-
    0 #= Year mod 4,
    0 #\= Year mod 100.
leap_year_t(Year, false) :-
    0 #\= Year mod 4.
leap_year_t(Year, false) :-
    0 #= Year mod 100,
    0 #\= Year mod 400.

notification_content(Profile, ContentStep, Result, Citations) :-
    content_step_values(Values),
    identical_member_t(ContentStep, Values, StepValid),
    query_problems(Profile, [content_step - StepValid], Problems),
    content_answer(Problems, ContentStep, Result, Citations).

content_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
content_answer([], ContentStep, items(Items), Citations) :-
    implements(it_dlgs_138_2024_art_25_2),
    content_items(ContentStep, Items),
    content_citations(ContentStep, Citations).

notification_step_timeliness(Profile, NotificationStep, HoursElapsed, Result, Citations) :-
    notification_step_values(Values),
    identical_member_t(NotificationStep, Values, StepValid),
    hours_argument_t(HoursElapsed, HoursValid),
    query_problems(Profile, [notification_step - StepValid, hours_elapsed - HoursValid], Problems),
    timeliness_answer(Problems, Profile, NotificationStep, HoursElapsed, Result, Citations).

timeliness_answer([Problem|Problems], _, _, _, input_problems([Problem|Problems]), []).
timeliness_answer([], Profile, Step, Hours, Result, Citations) :-
    timeliness_ladder(Profile, Step, Hours, Outcome),
    timeliness_citations(Step, FinalCitations),
    plain_outcome(Outcome, FinalCitations, Result, Citations).

timeliness_ladder(Profile, Step, Hours, Answer) :-
    hour_limit_exceeded_t(Step, Profile, Hours, Exceeded),
    timeliness_hours(Exceeded, Profile, Step, Hours, Answer).

hour_limit_exceeded_t(pre_notification, _, Hours, Truth) :-
    implements(it_dlgs_138_2024_art_25_5_a),
    hour_limit_value(pre_notification, Limit, _),
    greater_t(Hours, Limit, Truth).
hour_limit_exceeded_t(incident_notification, Profile, Hours, Truth) :-
    implements(it_dlgs_138_2024_art_25_5_b),
    hour_limit_value(incident_notification, Limit, _),
    greater_t(Hours, Limit, OverOrdinary),
    trust_window_t(incident_notification, Hours, OverTrust),
    state_is_t(Profile, trust_service_provider, true, Provider),
    state_is_t(Profile, incident_affects_trust_services, true, Affects),
    both_t(OverTrust, Provider, Partial),
    both_t(Partial, Affects, OverDerogation),
    either_t(OverOrdinary, OverDerogation, Truth).

trust_window_t(pre_notification, _, false).
trust_window_t(incident_notification, Hours, Truth) :-
    implements(it_dlgs_138_2024_art_25_6),
    hour_limit_value(trust_service_notification, Limit, _),
    greater_t(Hours, Limit, Truth).

timeliness_hours(true, _, _, _, final(late(hour_limit))) :-
    implements(it_dlgs_138_2024_art_25_5).
timeliness_hours(false, Profile, Step, Hours, Answer) :-
    trust_window_t(Step, Hours, Window),
    timeliness_trust_keys(Window, Profile, Step, Hours, Answer).

timeliness_trust_keys(true, Profile, Step, Hours, Answer) :-
    key_state(Profile, trust_service_provider, Provider),
    key_state(Profile, incident_affects_trust_services, Affects),
    trust_pick(Provider, Affects, Pick),
    missing_branch(Pick, timeliness_delay_key(Profile, Step, Hours), Answer).
timeliness_trust_keys(false, Profile, Step, Hours, Answer) :-
    timeliness_delay_key(Profile, Step, Hours, Answer).

trust_pick(absent, Affects, missing(trust_service_provider)) :-
    Affects \== false.
trust_pick(absent, false, none).
trust_pick(true, absent, missing(incident_affects_trust_services)).
trust_pick(true, Affects, none) :-
    Affects \== absent.
trust_pick(false, _, none).

timeliness_delay_key(Profile, Step, Hours, Answer) :-
    state_is_t(Profile, step_without_undue_delay, absent, DelayAbsent),
    missing_when(DelayAbsent, step_without_undue_delay, timeliness_trust_unsure(Profile, Step, Hours), Answer).

timeliness_trust_unsure(Profile, Step, Hours, Answer) :-
    trust_window_t(Step, Hours, Window),
    state_is_t(Profile, trust_service_provider, true, Provider),
    state_is_t(Profile, incident_affects_trust_services, unsure, AffectsUnsure),
    both_t(Window, Provider, Partial),
    both_t(Partial, AffectsUnsure, Refer),
    timeliness_trust_route(Refer, Profile, Step, Hours, Answer).

timeliness_trust_route(true, Profile, Step, Hours, status(Result)) :-
    timeliness_pairs(Profile, Step, Hours, Pairs),
    open_textured_result(incident_affects_trust_services, Pairs, Result).
timeliness_trust_route(false, Profile, Step, Hours, Answer) :-
    key_state(Profile, step_without_undue_delay, Delay),
    timeliness_delay_route(Delay, Profile, Step, Hours, Answer).

timeliness_delay_route(false, _, _, _, final(late(undue_delay))) :-
    implements(it_dlgs_138_2024_art_25_5).
timeliness_delay_route(unsure, Profile, Step, Hours, status(Result)) :-
    timeliness_pairs(Profile, Step, Hours, Pairs),
    step_delay_citation(Step, Citation),
    open_textured_term(step_without_undue_delay, Citation, Pairs, Result).
timeliness_delay_route(true, _, _, _, final(on_time)) :-
    implements(it_dlgs_138_2024_art_25_5).

timeliness_pairs(Profile, Step, Hours, [notification_step - Step, hours_elapsed - Hours|Pairs]) :-
    read_list(timeliness(Step), Keys),
    inputs_pairs(Profile, Keys, Pairs).

report_period_end(Profile, ReportStep, StartDate, Result, Citations) :-
    report_step_values(Values),
    identical_member_t(ReportStep, Values, StepValid),
    date_argument_t(StartDate, StartValid),
    query_problems(Profile, [report_step - StepValid, start_date - StartValid], Problems),
    report_end_answer(Problems, ReportStep, StartDate, Result, Citations).

report_end_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
report_end_answer([], ReportStep, StartDate, Result, Citations) :-
    report_period(ReportStep, StartDate, Period),
    period_end_result(Period, Result),
    report_citations(ReportStep, Citations).

period_end_result(no_end, no_representable_end).
period_end_result(end(End), ends(End)).

report_deadline_met(Profile, ReportStep, StartDate, ActionDate, Result, Citations) :-
    report_step_values(Values),
    identical_member_t(ReportStep, Values, StepValid),
    date_argument_t(StartDate, StartValid),
    date_argument_t(ActionDate, ActionValid),
    query_problems(Profile, [report_step - StepValid, start_date - StartValid, action_date - ActionValid], Problems),
    report_met_answer(Problems, ReportStep, StartDate, ActionDate, Result, Citations).

report_met_answer([Problem|Problems], _, _, _, input_problems([Problem|Problems]), []).
report_met_answer([], ReportStep, StartDate, ActionDate, Result, Citations) :-
    report_period(ReportStep, StartDate, Period),
    deadline_result(Period, ActionDate, Result),
    report_citations(ReportStep, Citations).

deadline_result(no_end, _, no_representable_end).
deadline_result(end(End), ActionDate, Result) :-
    date_not_later_t(ActionDate, End, InTime),
    deadline_met_result(InTime, Result).

deadline_met_result(true, met) :-
    implements(it_dlgs_138_2024_art_25_5_d).
deadline_met_result(false, not_met) :-
    implements(it_dlgs_138_2024_art_25_5_d).

report_period(ReportStep, date(Year, Month, Day), Period) :-
    implements(it_dlgs_138_2024_art_25_5_d),
    report_period_months_value(ReportStep, Months, _),
    MonthIndex #= Year * 12 + Month - 1 + Months,
    EndYear #= MonthIndex // 12,
    EndMonth #= MonthIndex mod 12 + 1,
    calendar_year_range(_, LastYear),
    representable_t(EndYear, LastYear, Representable),
    period_from_end(Representable, EndYear, EndMonth, Day, Period).

representable_t(Year, LastYear, true) :-
    Year #=< LastYear.
representable_t(Year, LastYear, false) :-
    Year #> LastYear.

period_from_end(false, _, _, _, no_end).
period_from_end(true, Year, Month, Day, end(date(Year, Month, EndDay))) :-
    month_length(Year, Month, LastDay),
    clamp_day(Day, LastDay, EndDay).

clamp_day(Day, LastDay, Day) :-
    Day #=< LastDay.
clamp_day(Day, LastDay, LastDay) :-
    Day #> LastDay.

date_not_later_t(date(Year, Month, Day), date(EndYear, EndMonth, EndDay), Truth) :-
    compare(Order, moment(Year, Month, Day), moment(EndYear, EndMonth, EndDay)),
    order_truth(Order, Truth).

order_truth(<, true).
order_truth(=, true).
order_truth(>, false).

recipient_information_duty(Profile, Result, Basis, Citations) :-
    nis2_decree_incident_notification_input_problems(Profile, Problems),
    recipient_answer(Problems, Profile, Result, Basis, Citations).

recipient_answer([Problem|Problems], _, input_problems([Problem|Problems]), [], []).
recipient_answer([], Profile, Result, Basis, Citations) :-
    recipient_ladder(Profile, Outcome),
    query_citations(recipient_information_duty, FinalCitations),
    basis_outcome(Outcome, FinalCitations, Result, Basis, Citations).

recipient_no_duty_t(Profile, Truth) :-
    implements(it_dlgs_138_2024_art_25_9),
    scope_excludes_t(Profile, Excluded),
    state_is_t(Profile, article_25_obligations_apply_to_entity, false, NotYetApplicable),
    state_is_t(Profile, acn_terms_under_article_31_differ, false, TermsSame),
    state_is_t(Profile, significant_cyber_threat_to_recipients, false, NoThreat),
    not_significant_settled_t(Profile, NotSignificant),
    state_is_t(Profile, recipient_information_appropriate_and_possible, false, NotAppropriate),
    either_t(NotSignificant, NotAppropriate, NoIncidentItem),
    both_t(TermsSame, NoThreat, Partial),
    both_t(Partial, NoIncidentItem, NothingOwed),
    either_t(Excluded, NotYetApplicable, First),
    either_t(First, NothingOwed, Truth).

recipient_ladder(Profile, Answer) :-
    recipient_no_duty_t(Profile, NoDuty),
    recipient_route(NoDuty, Profile, Answer).

recipient_route(true, Profile, final(no_duty, Basis)) :-
    implements(it_dlgs_138_2024_art_25_9),
    recipient_no_duty_basis(Profile, Basis).
recipient_route(false, Profile, Answer) :-
    scope_keys(Keys),
    scope_walk(Profile, Keys, Scope),
    scope_absent_branch(Scope, recipient_appropriate_key(Profile), Answer).

recipient_no_duty_basis(Profile, Basis) :-
    scope_excludes_t(Profile, Excluded),
    recipient_basis_scope(Excluded, Profile, Basis).

recipient_basis_scope(true, _, []).
recipient_basis_scope(false, Profile, Basis) :-
    state_is_t(Profile, article_25_obligations_apply_to_entity, false, NotYetApplicable),
    recipient_basis_application(NotYetApplicable, Profile, Basis).

recipient_basis_application(true, Profile, Basis) :-
    outside_basis(Profile, [article_25_obligations_apply_to_entity], Basis).
recipient_basis_application(false, Profile, Basis) :-
    both_outside_basis(Profile, Basis).

recipient_appropriate_key(Profile, Answer) :-
    state_is_t(Profile, recipient_information_appropriate_and_possible, absent, AppropriateAbsent),
    significance_possible_t(Profile, Possible),
    both_t(AppropriateAbsent, Possible, Missing),
    missing_when(Missing, recipient_information_appropriate_and_possible, recipient_event_key(Profile), Answer).

recipient_event_key(Profile, Answer) :-
    state_is_t(Profile, event_is_incident, absent, EventAbsent),
    letters_not_false_t(Profile, LettersOpen),
    state_not_t(Profile, recipient_information_appropriate_and_possible, false, AppropriateOpen),
    both_t(EventAbsent, LettersOpen, Partial),
    both_t(Partial, AppropriateOpen, Missing),
    missing_when(Missing, event_is_incident, recipient_letter_keys(Profile), Answer).

recipient_letter_keys(Profile, Answer) :-
    event_open_neither_t(Profile, Open),
    state_not_t(Profile, recipient_information_appropriate_and_possible, false, AppropriateOpen),
    both_t(Open, AppropriateOpen, Applies),
    letter_absent_pick(Applies, Profile, Pick),
    missing_branch(Pick, recipient_threat_key(Profile), Answer).

recipient_threat_key(Profile, Answer) :-
    state_is_t(Profile, significant_cyber_threat_to_recipients, absent, ThreatAbsent),
    missing_when(ThreatAbsent, significant_cyber_threat_to_recipients, recipient_nature_key(Profile), Answer).

recipient_nature_key(Profile, Answer) :-
    state_is_t(Profile, threat_nature_information_appropriate, absent, NatureAbsent),
    state_not_t(Profile, significant_cyber_threat_to_recipients, false, ThreatOpen),
    both_t(NatureAbsent, ThreatOpen, Missing),
    missing_when(Missing, threat_nature_information_appropriate, recipient_outside(Profile), Answer).

recipient_outside(Profile, Answer) :-
    outside_fact_step(Profile, Step),
    outside_branch(Step, recipient_information_duty, Profile, recipient_appropriate_unsure(Profile), Answer).

recipient_appropriate_unsure(Profile, Answer) :-
    state_is_t(Profile, recipient_information_appropriate_and_possible, unsure, AppropriateUnsure),
    significance_possible_t(Profile, Possible),
    both_t(AppropriateUnsure, Possible, Refer),
    open_when(Refer, recipient_information_duty, Profile, recipient_information_appropriate_and_possible, recipient_event_unsure(Profile), Answer).

recipient_event_unsure(Profile, Answer) :-
    state_is_t(Profile, event_is_incident, unsure, EventUnsure),
    letters_not_false_t(Profile, LettersOpen),
    state_not_t(Profile, recipient_information_appropriate_and_possible, false, AppropriateOpen),
    both_t(EventUnsure, LettersOpen, Partial),
    both_t(Partial, AppropriateOpen, Refer),
    open_when(Refer, recipient_information_duty, Profile, event_is_incident, recipient_letter_unsure(Profile), Answer).

recipient_letter_unsure(Profile, Answer) :-
    event_open_neither_t(Profile, Open),
    state_not_t(Profile, recipient_information_appropriate_and_possible, false, AppropriateOpen),
    both_t(Open, AppropriateOpen, Applies),
    letter_unsure_pick(Applies, Profile, Pick),
    unsure_branch(Pick, recipient_information_duty, Profile, recipient_threat_unsure(Profile), Answer).

recipient_threat_unsure(Profile, Answer) :-
    state_is_t(Profile, significant_cyber_threat_to_recipients, unsure, ThreatUnsure),
    open_when(ThreatUnsure, recipient_information_duty, Profile, significant_cyber_threat_to_recipients, recipient_nature_unsure(Profile), Answer).

recipient_nature_unsure(Profile, Answer) :-
    state_is_t(Profile, threat_nature_information_appropriate, unsure, NatureUnsure),
    state_is_t(Profile, significant_cyber_threat_to_recipients, true, Threat),
    both_t(NatureUnsure, Threat, Refer),
    open_when(Refer, recipient_information_duty, Profile, threat_nature_information_appropriate, recipient_duty_list(Profile), Answer).

recipient_duty_list(Profile, Answer) :-
    recipient_items(Profile, Items),
    both_outside_basis(Profile, Basis),
    recipient_list_route(Items, Basis, Answer).

recipient_list_route([], Basis, final(no_duty, Basis)) :-
    implements(it_dlgs_138_2024_art_25_9).
recipient_list_route([Item|Items], Basis, final(must_inform_recipients([Item|Items]), Basis)) :-
    implements(it_dlgs_138_2024_art_25_9).

recipient_items(Profile, Items) :-
    significance_settled_t(Profile, Significant),
    state_is_t(Profile, recipient_information_appropriate_and_possible, true, Appropriate),
    both_t(Significant, Appropriate, IncidentOwed),
    state_is_t(Profile, significant_cyber_threat_to_recipients, true, Threat),
    state_is_t(Profile, threat_nature_information_appropriate, true, Nature),
    both_t(Threat, Nature, NatureOwed),
    incident_item(IncidentOwed, First),
    measures_item(Threat, Second),
    nature_item(NatureOwed, Third),
    append([First, Second, Third], Items).

incident_item(true, [significant_incident]) :-
    implements(it_dlgs_138_2024_art_25_9).
incident_item(false, []).

measures_item(true, [remedial_or_mitigation_measures]) :-
    implements(it_dlgs_138_2024_art_2_1_cc).
measures_item(false, []).

nature_item(true, [nature_of_threat]) :-
    implements(it_dlgs_138_2024_art_25_10).
nature_item(false, []).

missed_notification_consequence(Profile, Result, Basis, Citations) :-
    nis2_decree_incident_notification_input_problems(Profile, Problems),
    consequence_answer(Problems, Profile, Result, Basis, Citations).

consequence_answer([Problem|Problems], _, input_problems([Problem|Problems]), [], []).
consequence_answer([], Profile, Result, Basis, Citations) :-
    consequence_ladder(Profile, Outcome),
    query_citations(missed_notification_consequence, FinalCitations),
    basis_outcome(Outcome, FinalCitations, Result, Basis, Citations).

consequence_ladder(Profile, Answer) :-
    no_duty_settled_t(Profile, NoDuty),
    consequence_route(NoDuty, Profile, Answer).

consequence_route(true, Profile, final(no_duty, Basis)) :-
    implements(it_dlgs_138_2024_art_38_8_a),
    consequence_no_duty_basis(Profile, Basis).
consequence_route(false, Profile, Answer) :-
    scope_keys(Keys),
    scope_walk(Profile, Keys, Scope),
    scope_absent_branch(Scope, consequence_perimeter_key(Profile), Answer).

consequence_no_duty_basis(Profile, Basis) :-
    scope_excludes_t(Profile, Excluded),
    consequence_basis_scope(Excluded, Profile, Basis).

consequence_basis_scope(true, _, []).
consequence_basis_scope(false, Profile, Basis) :-
    state_is_t(Profile, article_25_obligations_apply_to_entity, false, NotYetApplicable),
    consequence_basis_application(NotYetApplicable, Profile, Basis).

consequence_basis_application(true, Profile, Basis) :-
    outside_basis(Profile, [article_25_obligations_apply_to_entity], Basis).
consequence_basis_application(false, Profile, Basis) :-
    state_is_t(Profile, perimeter_entity_incident_notified_under_dl_105, true, PerimeterNotified),
    consequence_basis_perimeter(PerimeterNotified, Profile, Basis).

consequence_basis_perimeter(true, Profile, Basis) :-
    outside_basis(Profile, [article_25_obligations_apply_to_entity], Basis).
consequence_basis_perimeter(false, Profile, Basis) :-
    both_outside_basis(Profile, Basis).

consequence_perimeter_key(Profile, Answer) :-
    state_is_t(Profile, perimeter_entity_incident_notified_under_dl_105, absent, PerimeterAbsent),
    missing_when(PerimeterAbsent, perimeter_entity_incident_notified_under_dl_105, consequence_significance_keys(Profile), Answer).

consequence_significance_keys(Profile, Answer) :-
    significance_keys(Profile, Pick),
    missing_branch(Pick, consequence_entity_keys(Profile), Answer).

consequence_entity_keys(Profile, Answer) :-
    significance_possible_t(Profile, Possible),
    consequence_entity_route(Possible, Profile, Answer).

consequence_entity_route(true, Profile, Answer) :-
    key_state(Profile, public_administration_or_annex_iv_entity, PublicEntity),
    key_state(Profile, repeated_specific_violation_within_five_years, Repetition),
    public_administration_pick(PublicEntity, Repetition, Pick),
    missing_branch(Pick, consequence_outside(Profile), Answer).
consequence_entity_route(false, Profile, Answer) :-
    consequence_outside(Profile, Answer).

public_administration_pick(absent, _, missing(public_administration_or_annex_iv_entity)).
public_administration_pick(true, absent, missing(repeated_specific_violation_within_five_years)).
public_administration_pick(true, Repetition, none) :-
    Repetition \== absent.
public_administration_pick(false, _, none).

consequence_outside(Profile, Answer) :-
    outside_fact_step(Profile, Step),
    outside_branch(Step, missed_notification_consequence, Profile, consequence_unsure(Profile), Answer).

consequence_unsure(Profile, Answer) :-
    unsure_significance(Profile, Pick),
    unsure_branch(Pick, missed_notification_consequence, Profile, consequence_band(Profile), Answer).

consequence_band(Profile, Answer) :-
    key_state(Profile, public_administration_or_annex_iv_entity, PublicEntity),
    key_state(Profile, repeated_specific_violation_within_five_years, Repetition),
    key_state(Profile, entity_class, Class),
    sanction_route(PublicEntity, Repetition, Class, Profile, Answer).

sanction_route(true, false, _, Profile, final(sanctionable_only_on_specific_repetition, Basis)) :-
    implements(it_dlgs_138_2024_art_38_14),
    power_basis(Profile, Basis).
sanction_route(true, true, Class, Profile, final(sanctionable(Violation, Band), Basis)) :-
    implements(it_dlgs_138_2024_art_38_14),
    violation_row(Violation, _),
    sanction_band(Class, true, Band, _),
    power_basis(Profile, Basis).
sanction_route(false, _, Class, Profile, final(sanctionable(Violation, Band), Basis)) :-
    implements(it_dlgs_138_2024_art_38_9),
    violation_row(Violation, _),
    sanction_band(Class, false, Band, _),
    both_outside_basis(Profile, Basis).

voluntary_notification_possible(Profile, Subject, Result, Citations) :-
    subject_values(Values),
    identical_member_t(Subject, Values, SubjectValid),
    query_problems(Profile, [subject - SubjectValid], Problems),
    voluntary_answer(Problems, Profile, Subject, Result, Citations).

voluntary_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
voluntary_answer([], Profile, Subject, Result, Citations) :-
    key_state(Profile, entity_class, Class),
    voluntary_route(Class, Subject, Outcome),
    query_citations(voluntary_notification_possible, FinalCitations),
    plain_outcome(Outcome, FinalCitations, Result, Citations).

voluntary_route(absent, Subject, Outcome) :-
    always_voluntary(Subject, Always),
    voluntary_unclassed(Always, Outcome).
voluntary_route(Class, Subject, Outcome) :-
    class_group(Class, Group),
    voluntary_row(Group, Subject, Provision, _),
    voluntary_outcome(Provision, Outcome).

voluntary_unclassed(true, final(possible(Recipient))) :-
    implements(it_dlgs_138_2024_art_26_1),
    notification_recipient(Recipient, _).
voluntary_unclassed(false, status(indeterminate([entity_class]))).

voluntary_outcome(provided, final(possible(Recipient))) :-
    implements(it_dlgs_138_2024_art_26_1),
    notification_recipient(Recipient, _).
voluntary_outcome(not_provided, final(not_provided_for)) :-
    implements(it_dlgs_138_2024_art_26_1).

nis2_decree_incident_notification_status_values([notifiable, not_notifiable, indeterminate, needs_legal_review, input_problems]).

decide_nis2_decree_incident_notification(Profile, nis2_decree_incident_notification_verdict(Status, Citations)) :-
    incident_notification_duty(Profile, Status, _Basis, Citations).

nis2_decree_incident_notification_status(Profile, Status) :-
    decide_nis2_decree_incident_notification(Profile, nis2_decree_incident_notification_verdict(Status, _Citations)).

nis2_decree_incident_notification_checklist(Profile, Items) :-
    nis2_decree_incident_notification_input_problems(Profile, Problems),
    checklist_for(Problems, Profile, Items).

checklist_for([Problem|Problems], _, [item(input_check, unmet(input_problems([Problem|Problems])), cite(it_dlgs_138_2024_art_25_1))]).
checklist_for([], Profile, Items) :-
    scope_keys(Keys),
    scope_items(Keys, Profile, ScopeItems),
    incident_significance(Profile, Significance, _),
    significance_item_status(Significance, SignificanceStatus),
    incident_notification_duty(Profile, Duty, _, _),
    append(ScopeItems, [item(incident_significance, SignificanceStatus, cite(it_dlgs_138_2024_art_25_4)), item(incident_notification_duty, Duty, cite(it_dlgs_138_2024_art_25_1))], Items).

scope_items([], _, []).
scope_items([Key|Keys], Profile, [item(Key, Status, Citation)|Items]) :-
    key_state(Profile, Key, State),
    scope_exclusion(Key, Value, Ground, Citation),
    scope_item_status(State, Value, Ground, Key, Status),
    scope_items(Keys, Profile, Items).

scope_item_status(absent, _, _, Key, unknown([Key])).
scope_item_status(State, Value, Ground, _, unmet(Ground)) :-
    State == Value.
scope_item_status(State, Value, _, _, met) :-
    State \== absent,
    State \== Value.

significance_item_status(significant, met).
significance_item_status(not_significant, unmet(not_significant)).
significance_item_status(indeterminate(Keys), unknown(Keys)).
significance_item_status(needs_legal_review(open_textured(Key, _), _), unknown([Key])).

nis2_decree_incident_notification_decision_resolvable(Profile) :-
    decide_nis2_decree_incident_notification(Profile, _Verdict).

notifiable_test_profile([attribute(entity_class, essential_entity), attribute(under_italian_jurisdiction, true), attribute(excluded_by_article_4, false), attribute(exempted_from_regulation_2022_2554, false), attribute(dora_sector_entity, false), attribute(domain_name_registration_services_only, false), attribute(perimeter_listed_system_only, false), attribute(perimeter_entity_incident_notified_under_dl_105, false), attribute(event_is_incident, true), attribute(serious_operational_disruption_or_financial_loss, true), attribute(article_25_obligations_apply_to_entity, attested(true, attestation(host, moment, stated, none))), attribute(acn_terms_under_article_31_differ, attested(false, attestation(host, moment, stated, none)))]).

test(significance_significant) :-
    incident_significance([attribute(event_is_incident, true), attribute(serious_operational_disruption_or_financial_loss, true)], significant, [_|_]).
test(significance_not_an_incident_is_not_significant) :-
    incident_significance([attribute(event_is_incident, false)], not_significant, [_|_]).
test(significance_empty_profile_asks_for_the_event) :-
    incident_significance([], indeterminate([event_is_incident]), []).
test(significance_unsure_event_goes_to_a_lawyer) :-
    incident_significance([attribute(event_is_incident, unsure), attribute(serious_operational_disruption_or_financial_loss, true)], needs_legal_review(open_textured(event_is_incident, cite(it_dlgs_138_2024_art_2_1_t)), [inputs_relied_on([event_is_incident - unsure, serious_operational_disruption_or_financial_loss - true])]), []).
test(significance_unknown_key_is_an_input_problem) :-
    incident_significance([attribute(colour, blue)], input_problems([unknown_key(colour)]), []).
test(duty_notifiable) :-
    notifiable_test_profile(Profile),
    findall(Result - Basis, incident_notification_duty(Profile, Result, Basis, _), Answers),
    Answers == [notifiable - [outside_fact(article_25_obligations_apply_to_entity, attested(true, attestation(host, moment, stated, none))), outside_fact(acn_terms_under_article_31_differ, attested(false, attestation(host, moment, stated, none)))]].
test(duty_empty_profile_asks_for_the_class) :-
    incident_notification_duty([], indeterminate([entity_class]), [], []).
test(duty_neither_class_is_not_in_class) :-
    incident_notification_duty([attribute(entity_class, neither)], not_notifiable(not_in_class), [], [_|_]).
test(duty_absent_application_refers) :-
    incident_notification_duty([attribute(entity_class, important_entity), attribute(under_italian_jurisdiction, true), attribute(excluded_by_article_4, false), attribute(exempted_from_regulation_2022_2554, false), attribute(dora_sector_entity, false), attribute(domain_name_registration_services_only, false), attribute(perimeter_listed_system_only, false), attribute(perimeter_entity_incident_notified_under_dl_105, false), attribute(event_is_incident, true), attribute(serious_operational_disruption_or_financial_loss, true)], needs_legal_review(cross_reference_unresolved(cite(it_dlgs_138_2024_art_42_1_c), cite(it_dlgs_138_2024_article_25_application_statement)), _), [], []).
test(steps_ordinary_incident) :-
    notifiable_test_profile(Base),
    append(Base, [attribute(trust_service_provider, false), attribute(interim_report_requested, false), attribute(incident_ongoing_at_final_report, false)], Profile),
    incident_notification_steps(Profile, steps([step_due(pre_notification, hours_after_awareness(24), csirt_italia, cite(it_dlgs_138_2024_art_25_5_a)), step_due(incident_notification, hours_after_awareness(72), csirt_italia, cite(it_dlgs_138_2024_art_25_5_b)), step_due(final_report, months_after_notification_transmission(1), csirt_italia, cite(it_dlgs_138_2024_art_25_5_d))]), [_|_]).
test(steps_ask_for_the_trust_service_key) :-
    notifiable_test_profile(Profile),
    incident_notification_steps(Profile, indeterminate([trust_service_provider]), []).
test(content_pre_notification) :-
    notification_content([], pre_notification, items([item(whether_unlawful_or_malicious_acts, where_possible, cite(it_dlgs_138_2024_art_25_5_a)), item(whether_cross_border_impact, where_possible, cite(it_dlgs_138_2024_art_25_5_a)), item(information_to_determine_cross_border_impact, always, cite(it_dlgs_138_2024_art_25_2))]), _).
test(content_bad_step_is_an_input_problem) :-
    notification_content([], weekly_report, input_problems([wrong_type(content_step)]), []).
test(timeliness_pre_notification_over_the_hours) :-
    notification_step_timeliness([], pre_notification, 25, late(hour_limit), [cite(it_dlgs_138_2024_art_25_5_a)]).
test(timeliness_pre_notification_on_time) :-
    notification_step_timeliness([attribute(step_without_undue_delay, true)], pre_notification, 24, on_time, _).
test(timeliness_undue_delay) :-
    notification_step_timeliness([attribute(step_without_undue_delay, false)], incident_notification, 10, late(undue_delay), _).
test(timeliness_negative_hours) :-
    notification_step_timeliness([], pre_notification, -1, input_problems([wrong_type(hours_elapsed)]), []).
test(period_end_short_month) :-
    report_period_end([], final_report, date(2027, 1, 31), ends(date(2027, 2, 28)), [cite(it_dlgs_138_2024_art_25_5_d)]).
test(period_end_leap_year) :-
    report_period_end([], final_report, date(2028, 1, 31), ends(date(2028, 2, 29)), _).
test(period_end_year_turn) :-
    report_period_end([], final_report_after_handling, date(2027, 12, 15), ends(date(2028, 1, 15)), [cite(it_dlgs_138_2024_art_25_5_e)]).
test(period_end_year_ten_thousand) :-
    report_period_end([], final_report, date(9999, 12, 5), no_representable_end, _).
test(deadline_end_day_is_met) :-
    report_deadline_met([], final_report, date(2027, 3, 15), date(2027, 4, 15), met, _).
test(deadline_day_after_is_not_met) :-
    report_deadline_met([], final_report, date(2027, 3, 15), date(2027, 4, 16), not_met, _).
test(recipients_informed_of_the_incident) :-
    notifiable_test_profile(Base),
    append(Base, [attribute(recipient_information_appropriate_and_possible, true), attribute(significant_cyber_threat_to_recipients, false)], Profile),
    recipient_information_duty(Profile, must_inform_recipients([significant_incident]), [_, _], [_|_]).
test(consequence_essential_band) :-
    notifiable_test_profile(Base),
    append(Base, [attribute(public_administration_or_annex_iv_entity, false)], Profile),
    missed_notification_consequence(Profile, sanctionable(article_38_8_a, essential_entity_band), [_, _], [_|_]).
test(consequence_public_administration_without_repetition) :-
    notifiable_test_profile(Base),
    append(Base, [attribute(public_administration_or_annex_iv_entity, true), attribute(repeated_specific_violation_within_five_years, false)], Profile),
    missed_notification_consequence(Profile, sanctionable_only_on_specific_repetition, [_, _, power(verification_and_inspection_powers_for_twelve_months, cite(it_dlgs_138_2024_art_38_14))], _).
test(voluntary_threat_without_class) :-
    voluntary_notification_possible([], cyber_threat, possible(csirt_italia), [_|_]).
test(voluntary_incident_without_class_asks) :-
    voluntary_notification_possible([], significant_incident, indeterminate([entity_class]), []).
test(voluntary_other_entity_not_significant) :-
    voluntary_notification_possible([attribute(entity_class, neither)], incident_not_significant, not_provided_for, _).
test(voluntary_other_entity_significant) :-
    voluntary_notification_possible([attribute(entity_class, neither)], significant_incident, possible(csirt_italia), _).

test(significance_not_an_incident_is_not_significant_negative, fail) :-
    incident_significance([attribute(event_is_incident, false)], significant, _).
test(duty_notifiable_is_not_excluded, fail) :-
    notifiable_test_profile(Profile),
    incident_notification_duty(Profile, not_notifiable(_), _, _).
test(timeliness_pre_notification_on_time_is_not_late, fail) :-
    notification_step_timeliness([attribute(step_without_undue_delay, true)], pre_notification, 24, late(_), _).
test(deadline_day_after_is_not_met_negative, fail) :-
    report_deadline_met([], final_report, date(2027, 3, 15), date(2027, 4, 16), met, _).
