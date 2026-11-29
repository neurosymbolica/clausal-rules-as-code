% SPDX-License-Identifier: EUPL-1.2
:- module(m__de_cybersecurity_bsig_risk_and_reporting_duties_fixtures, [bsig_risk_and_reporting_duties_subject/1, bsig_risk_and_reporting_duties_profile_for/2, bsig_risk_and_reporting_duties_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_bsig_risk_and_reporting_duties, [decide_bsig_risk_and_reporting_duties/2]).

bsig_risk_and_reporting_duties_subject(risk_important_entity_applies).
bsig_risk_and_reporting_duties_subject(risk_named_type_has_priority).
bsig_risk_and_reporting_duties_subject(risk_neither_near_miss).
bsig_risk_and_reporting_duties_subject(risk_class_missing).
bsig_risk_and_reporting_duties_subject(critical_facility_operator).
bsig_risk_and_reporting_duties_subject(critical_facility_non_operator_near_miss).
bsig_risk_and_reporting_duties_subject(incident_significant).
bsig_risk_and_reporting_duties_subject(incident_not_significant_near_miss).
bsig_risk_and_reporting_duties_subject(incident_regulation_referral).
bsig_risk_and_reporting_duties_subject(incident_unsure_letter_a).
bsig_risk_and_reporting_duties_subject(reporting_three_steps).
bsig_risk_and_reporting_duties_subject(reporting_channel_not_established_near_miss).
bsig_risk_and_reporting_duties_subject(reporting_all_six_steps).
bsig_risk_and_reporting_duties_subject(reporting_critical_facility_unsure).
bsig_risk_and_reporting_duties_subject(timeliness_both_reports_prompt).
bsig_risk_and_reporting_duties_subject(timeliness_incident_report_delayed).
bsig_risk_and_reporting_duties_subject(final_report_dates).
bsig_risk_and_reporting_duties_subject(recipient_ordered_significant).
bsig_risk_and_reporting_duties_subject(recipient_no_order_near_miss).
bsig_risk_and_reporting_duties_subject(cyber_threat_duty).
bsig_risk_and_reporting_duties_subject(cyber_threat_interests_do_not_prevail_near_miss).
bsig_risk_and_reporting_duties_subject(management_duties_apply).
bsig_risk_and_reporting_duties_subject(management_federal_administration_near_miss).
bsig_risk_and_reporting_duties_subject(liability_company_law).
bsig_risk_and_reporting_duties_subject(liability_this_act).
bsig_risk_and_reporting_duties_subject(liability_no_breach_near_miss).
bsig_risk_and_reporting_duties_subject(liability_unsure_fault).
bsig_risk_and_reporting_duties_subject(input_unknown_key).
bsig_risk_and_reporting_duties_subject(input_wrong_type).

bsig_risk_and_reporting_duties_profile_for(todo_baseline_subject, [attribute(entity_class, wichtige_einrichtung), attribute(einrichtungsart_named_in_section_30_absatz_3, false)]).
bsig_risk_and_reporting_duties_profile_for(risk_important_entity_applies, [attribute(entity_class, wichtige_einrichtung), attribute(einrichtungsart_named_in_section_30_absatz_3, false)]).
bsig_risk_and_reporting_duties_profile_for(risk_named_type_has_priority, [attribute(entity_class, besonders_wichtige_einrichtung), attribute(einrichtungsart_named_in_section_30_absatz_3, true)]).
bsig_risk_and_reporting_duties_profile_for(risk_neither_near_miss, [attribute(entity_class, neither), attribute(einrichtungsart_named_in_section_30_absatz_3, false)]).
bsig_risk_and_reporting_duties_profile_for(risk_class_missing, [attribute(einrichtungsart_named_in_section_30_absatz_3, false)]).
bsig_risk_and_reporting_duties_profile_for(critical_facility_operator, [attribute(operator_of_critical_facility, true)]).
bsig_risk_and_reporting_duties_profile_for(critical_facility_non_operator_near_miss, [attribute(operator_of_critical_facility, false)]).
bsig_risk_and_reporting_duties_profile_for(incident_significant, [attribute(event_is_security_incident, true), attribute(severe_operational_disruption_or_financial_loss, true), attribute(considerable_damage_to_other_persons, false), attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, none)))]).
bsig_risk_and_reporting_duties_profile_for(incident_not_significant_near_miss, [attribute(event_is_security_incident, true), attribute(severe_operational_disruption_or_financial_loss, false), attribute(considerable_damage_to_other_persons, false), attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, none)))]).
bsig_risk_and_reporting_duties_profile_for(incident_regulation_referral, [attribute(event_is_security_incident, true), attribute(severe_operational_disruption_or_financial_loss, true), attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(true, attestation(host, time, reason, none)))]).
bsig_risk_and_reporting_duties_profile_for(incident_unsure_letter_a, [attribute(event_is_security_incident, true), attribute(severe_operational_disruption_or_financial_loss, unsure), attribute(considerable_damage_to_other_persons, false), attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, none)))]).
bsig_risk_and_reporting_duties_profile_for(reporting_three_steps, [attribute(entity_class, wichtige_einrichtung), attribute(event_is_security_incident, true), attribute(reporting_channel_established, true), attribute(considerable_damage_to_other_persons, true), attribute(bundesamt_requested_interim_report, false), attribute(incident_ongoing_at_final_report_due, false), attribute(operator_of_critical_facility, false), attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, none)))]).
bsig_risk_and_reporting_duties_profile_for(reporting_channel_not_established_near_miss, [attribute(entity_class, wichtige_einrichtung), attribute(event_is_security_incident, true), attribute(reporting_channel_established, false), attribute(considerable_damage_to_other_persons, true), attribute(bundesamt_requested_interim_report, false), attribute(incident_ongoing_at_final_report_due, false), attribute(operator_of_critical_facility, false), attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, none)))]).
bsig_risk_and_reporting_duties_profile_for(reporting_all_six_steps, [attribute(entity_class, besonders_wichtige_einrichtung), attribute(event_is_security_incident, true), attribute(reporting_channel_established, true), attribute(severe_operational_disruption_or_financial_loss, true), attribute(bundesamt_requested_interim_report, true), attribute(incident_ongoing_at_final_report_due, true), attribute(operator_of_critical_facility, true), attribute(incident_affects_or_could_affect_operated_critical_facility, true), attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, none)))]).
bsig_risk_and_reporting_duties_profile_for(reporting_critical_facility_unsure, [attribute(entity_class, wichtige_einrichtung), attribute(event_is_security_incident, true), attribute(reporting_channel_established, true), attribute(severe_operational_disruption_or_financial_loss, true), attribute(bundesamt_requested_interim_report, false), attribute(incident_ongoing_at_final_report_due, false), attribute(operator_of_critical_facility, true), attribute(incident_affects_or_could_affect_operated_critical_facility, unsure), attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, none)))]).
bsig_risk_and_reporting_duties_profile_for(timeliness_both_reports_prompt, [attribute(early_initial_report_without_undue_delay, true), attribute(incident_report_without_undue_delay, true)]).
bsig_risk_and_reporting_duties_profile_for(timeliness_incident_report_delayed, [attribute(early_initial_report_without_undue_delay, true), attribute(incident_report_without_undue_delay, false)]).
bsig_risk_and_reporting_duties_profile_for(final_report_dates, []).
bsig_risk_and_reporting_duties_profile_for(recipient_ordered_significant, [attribute(entity_class, wichtige_einrichtung), attribute(event_is_security_incident, true), attribute(bundesamt_ordered_recipient_information, true), attribute(severe_operational_disruption_or_financial_loss, true), attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, none)))]).
bsig_risk_and_reporting_duties_profile_for(recipient_no_order_near_miss, [attribute(entity_class, wichtige_einrichtung), attribute(event_is_security_incident, true), attribute(bundesamt_ordered_recipient_information, false), attribute(severe_operational_disruption_or_financial_loss, true), attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, none)))]).
bsig_risk_and_reporting_duties_profile_for(cyber_threat_duty, [attribute(entity_class, besonders_wichtige_einrichtung), attribute(entity_in_a_sector_named_in_section_35_absatz_2, true), attribute(significant_cyber_threat, true), attribute(recipient_interests_prevail, true)]).
bsig_risk_and_reporting_duties_profile_for(cyber_threat_interests_do_not_prevail_near_miss, [attribute(entity_class, besonders_wichtige_einrichtung), attribute(entity_in_a_sector_named_in_section_35_absatz_2, true), attribute(significant_cyber_threat, true), attribute(recipient_interests_prevail, false)]).
bsig_risk_and_reporting_duties_profile_for(management_duties_apply, [attribute(entity_class, wichtige_einrichtung), attribute(entity_of_the_federal_administration, false)]).
bsig_risk_and_reporting_duties_profile_for(management_federal_administration_near_miss, [attribute(entity_class, wichtige_einrichtung), attribute(entity_of_the_federal_administration, true)]).
bsig_risk_and_reporting_duties_profile_for(liability_company_law, [attribute(management_duty_breached, true), attribute(damage_culpably_caused, true), attribute(company_law_contains_liability_rule, true)]).
bsig_risk_and_reporting_duties_profile_for(liability_this_act, [attribute(management_duty_breached, true), attribute(damage_culpably_caused, true), attribute(company_law_contains_liability_rule, false)]).
bsig_risk_and_reporting_duties_profile_for(liability_no_breach_near_miss, [attribute(management_duty_breached, false), attribute(damage_culpably_caused, true), attribute(company_law_contains_liability_rule, false)]).
bsig_risk_and_reporting_duties_profile_for(liability_unsure_fault, [attribute(management_duty_breached, true), attribute(damage_culpably_caused, unsure), attribute(company_law_contains_liability_rule, true)]).
bsig_risk_and_reporting_duties_profile_for(input_unknown_key, [attribute(colour, red)]).
bsig_risk_and_reporting_duties_profile_for(input_wrong_type, [attribute(entity_class, large)]).

bsig_risk_and_reporting_duties_assess(Subject, Result) :-
    bsig_risk_and_reporting_duties_profile_for(Subject, Profile),
    decide_bsig_risk_and_reporting_duties(Profile, Result).
