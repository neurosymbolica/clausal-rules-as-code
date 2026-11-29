% SPDX-License-Identifier: EUPL-1.2
:- module(m__de_cybersecurity_bsig_risk_and_reporting_duties_bsig_risk_and_reporting_duties, [decide_bsig_risk_and_reporting_duties/2, bsig_risk_and_reporting_duties_status/2, bsig_risk_and_reporting_duties_checklist/2, bsig_risk_and_reporting_duties_decision_resolvable/1, bsig_risk_and_reporting_duties_status_values/1, risk_management_measures_duty/4, critical_facility_operator_duties/4, incident_significance/4, incident_reporting_steps/3, reporting_step_timeliness/5, final_report_period_end/4, final_report_deadline_met/5, incident_recipient_information_duty/4, cyber_threat_information_duty/4, management_duties/4, management_liability/3, applies/0, applies_with_priority_of_commission_implementing_act/0, does_not_apply/0, significant/0, not_significant/0, no_reporting_duty/0, on_time/0, met/0, not_met/0, must_inform_recipients_without_undue_delay/0, must_inform_recipients_and_bundesamt/0, no_duty/0, liable_under_company_law_rules/0, liable_under_this_act/0, no_liability_under_section_38/0, early_initial_report/0, incident_report/0, interim_report/0, final_report/0, progress_report/0, final_report_after_handling/0, critical_facility_information/0, on_request_of_bundesamt/0, at_final_report_due/0, after_final_handling_no_period_stated/0, with_the_reports/0, hour_limit/0, without_undue_delay/0, appropriate_proportionate_and_effective_measures/0, proportionality_factors/0, documentation_of_compliance/0, state_of_the_art_standards_and_all_hazards_approach/0, risk_analysis_and_information_security_concepts/0, handling_of_security_incidents/0, business_continuity_and_crisis_management/0, supply_chain_security/0, security_in_acquisition_development_and_maintenance/0, assessment_of_the_effectiveness_of_measures/0, basic_training_and_awareness/0, cryptographic_procedures/0, personnel_security_access_control_and_management_of_ict_systems/0, authentication_and_secured_communication/0, further_measures_count_as_proportionate/0, use_of_systems_for_attack_detection/0, continuous_and_automatic_capture_and_evaluation/0, identifying_and_avoiding_threats_and_remedying_disruptions/0, state_of_the_art/0, effort_not_disproportionate/0, publication_on_the_entity_website/0, communicate_measures_to_recipients_and_bundesamt/0, inform_recipients_of_the_threat/0, implement_risk_management_measures/0, oversee_implementation/0, attend_regular_training/0, unsure/0, absent/0, not_attempted/0, steps/1, step_due/3, hours_after_awareness/1, months_after_incident_report/1, late/1, ends/1, measure/2, duty/2, permitted_way/2, outside_fact/2, attested/2, attestation/4, url/2, document/2, indeterminate/1, needs_legal_review/2, open_textured/2, cross_reference_unresolved/2, resolution/2, inputs_relied_on/1, provenance/2, input_problems/1, unknown_key/1, wrong_type/1, duplicate_key/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(error), [must_be/2]).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(library(clpz)).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_kernel, [bsig_risk_and_reporting_duties_input_problems/2]).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_citations, [implements/1]).

applies.

applies_with_priority_of_commission_implementing_act.

does_not_apply.

significant.

not_significant.

no_reporting_duty.

on_time.

met.

not_met.

must_inform_recipients_without_undue_delay.

must_inform_recipients_and_bundesamt.

no_duty.

liable_under_company_law_rules.

liable_under_this_act.

no_liability_under_section_38.

early_initial_report.

incident_report.

interim_report.

final_report.

progress_report.

final_report_after_handling.

critical_facility_information.

on_request_of_bundesamt.

at_final_report_due.

after_final_handling_no_period_stated.

with_the_reports.

hour_limit.

without_undue_delay.

appropriate_proportionate_and_effective_measures.

proportionality_factors.

documentation_of_compliance.

state_of_the_art_standards_and_all_hazards_approach.

risk_analysis_and_information_security_concepts.

handling_of_security_incidents.

business_continuity_and_crisis_management.

supply_chain_security.

security_in_acquisition_development_and_maintenance.

assessment_of_the_effectiveness_of_measures.

basic_training_and_awareness.

cryptographic_procedures.

personnel_security_access_control_and_management_of_ict_systems.

authentication_and_secured_communication.

further_measures_count_as_proportionate.

use_of_systems_for_attack_detection.

continuous_and_automatic_capture_and_evaluation.

identifying_and_avoiding_threats_and_remedying_disruptions.

state_of_the_art.

effort_not_disproportionate.

publication_on_the_entity_website.

communicate_measures_to_recipients_and_bundesamt.

inform_recipients_of_the_threat.

implement_risk_management_measures.

oversee_implementation.

attend_regular_training.

unsure.

absent.

not_attempted.

steps([_|_]).

step_due(Step, _, cite(_)) :-
    atom(Step).

hours_after_awareness(Hours) :-
    integer(Hours).

months_after_incident_report(Months) :-
    integer(Months).

late(hour_limit).
late(without_undue_delay).

ends(date(_, _, _)).

measure(Name, cite(_)) :-
    atom(Name).

duty(Name, cite(_)) :-
    atom(Name).

permitted_way(Name, cite(_)) :-
    atom(Name).

outside_fact(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(_, _)).

attested(true, attestation(_, _, _, _)).
attested(false, attestation(_, _, _, _)).

attestation(_, _, _, none).
attestation(_, _, _, url(_, _)).
attestation(_, _, _, document(_, _)).

url(Location, RetrievedAt) :-
    nonvar(Location),
    nonvar(RetrievedAt).

document(UploadIdentifier, Digest) :-
    nonvar(UploadIdentifier),
    nonvar(Digest).

indeterminate([_]).

needs_legal_review(open_textured(_, cite(_)), [_|_]).
needs_legal_review(cross_reference_unresolved(cite(_), cite(_)), [_|_]).

open_textured(Key, cite(_)) :-
    atom(Key).

cross_reference_unresolved(cite(_), cite(_)).

resolution(cite(_), not_attempted).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

provenance(Clause, Citations) :-
    nonvar(Clause),
    clausal_is_list(Citations).

input_problems([_|_]).

unknown_key(Key) :-
    nonvar(Key).

wrong_type(Key) :-
    atom(Key).

duplicate_key(Key) :-
    atom(Key).

bsig_risk_and_reporting_duties_status_values([applies, applies_with_priority_of_commission_implementing_act, does_not_apply]).

reporting_hour_limit(early_initial_report, 24, early_initial_report_without_undue_delay, cite(de_bsig_32_1_1_nr_1)).
reporting_hour_limit(incident_report, 72, incident_report_without_undue_delay, cite(de_bsig_32_1_1_nr_2)).

final_report_period_months(1, cite(de_bsig_32_1_1_nr_4)).

reporting_step_limit(interim_report, on_request_of_bundesamt, cite(de_bsig_32_1_1_nr_3)).
reporting_step_limit(progress_report, at_final_report_due, cite(de_bsig_32_2_1)).
reporting_step_limit(final_report_after_handling, after_final_handling_no_period_stated, cite(de_bsig_32_2_2)).
reporting_step_limit(critical_facility_information, with_the_reports, cite(de_bsig_32_3_1)).

judgement_citation(severe_operational_disruption_or_financial_loss, cite(de_bsig_2_nr_11_a)).
judgement_citation(considerable_damage_to_other_persons, cite(de_bsig_2_nr_11_b)).
judgement_citation(incident_affects_or_could_affect_operated_critical_facility, cite(de_bsig_32_3_1)).
judgement_citation(early_initial_report_without_undue_delay, cite(de_bsig_32_1_1_nr_1)).
judgement_citation(incident_report_without_undue_delay, cite(de_bsig_32_1_1_nr_2)).
judgement_citation(significant_cyber_threat, cite(de_bsig_2_nr_10)).
judgement_citation(recipient_interests_prevail, cite(de_bsig_35_2_3)).
judgement_citation(damage_culpably_caused, cite(de_bsig_38_2_1)).

regulation_cross_reference(cite(de_bsig_2_nr_11_schlussteil), cite(bsig_section_56_absatz_5_regulation_definition_statement)).

risk_management_measures([measure(appropriate_proportionate_and_effective_measures, cite(de_bsig_30_1_1)), measure(proportionality_factors, cite(de_bsig_30_1_2)), measure(documentation_of_compliance, cite(de_bsig_30_1_3)), measure(state_of_the_art_standards_and_all_hazards_approach, cite(de_bsig_30_2_1)), measure(risk_analysis_and_information_security_concepts, cite(de_bsig_30_2_2_nr_1)), measure(handling_of_security_incidents, cite(de_bsig_30_2_2_nr_2)), measure(business_continuity_and_crisis_management, cite(de_bsig_30_2_2_nr_3)), measure(supply_chain_security, cite(de_bsig_30_2_2_nr_4)), measure(security_in_acquisition_development_and_maintenance, cite(de_bsig_30_2_2_nr_5)), measure(assessment_of_the_effectiveness_of_measures, cite(de_bsig_30_2_2_nr_6)), measure(basic_training_and_awareness, cite(de_bsig_30_2_2_nr_7)), measure(cryptographic_procedures, cite(de_bsig_30_2_2_nr_8)), measure(personnel_security_access_control_and_management_of_ict_systems, cite(de_bsig_30_2_2_nr_9)), measure(authentication_and_secured_communication, cite(de_bsig_30_2_2_nr_10))]).

critical_facility_measures([measure(further_measures_count_as_proportionate, cite(de_bsig_31_1_1)), measure(use_of_systems_for_attack_detection, cite(de_bsig_31_2_1)), measure(continuous_and_automatic_capture_and_evaluation, cite(de_bsig_31_2_2)), measure(identifying_and_avoiding_threats_and_remedying_disruptions, cite(de_bsig_31_2_3)), measure(state_of_the_art, cite(de_bsig_31_2_4)), measure(effort_not_disproportionate, cite(de_bsig_31_2_5))]).

cyber_threat_duties([duty(communicate_measures_to_recipients_and_bundesamt, cite(de_bsig_35_2_1)), duty(inform_recipients_of_the_threat, cite(de_bsig_35_2_2))]).

management_body_duties([duty(implement_risk_management_measures, cite(de_bsig_38_1_1)), duty(oversee_implementation, cite(de_bsig_38_1_1)), duty(attend_regular_training, cite(de_bsig_38_3_1))]).

query_citations(risk_management_measures_duty, [cite(de_bsig_30_1_1), cite(de_bsig_30_1_2), cite(de_bsig_30_1_3), cite(de_bsig_30_2_1), cite(de_bsig_30_2_2), cite(de_bsig_30_2_2_nr_1), cite(de_bsig_30_2_2_nr_2), cite(de_bsig_30_2_2_nr_3), cite(de_bsig_30_2_2_nr_4), cite(de_bsig_30_2_2_nr_5), cite(de_bsig_30_2_2_nr_6), cite(de_bsig_30_2_2_nr_7), cite(de_bsig_30_2_2_nr_8), cite(de_bsig_30_2_2_nr_9), cite(de_bsig_30_2_2_nr_10), cite(de_bsig_30_3_1)]).
query_citations(critical_facility_operator_duties, [cite(de_bsig_31_1_1), cite(de_bsig_31_2_1), cite(de_bsig_31_2_2), cite(de_bsig_31_2_3), cite(de_bsig_31_2_4), cite(de_bsig_31_2_5), cite(de_bsig_2_nr_22), cite(de_bsig_2_nr_41)]).
query_citations(incident_significance, [cite(de_bsig_2_nr_11), cite(de_bsig_2_nr_11_a), cite(de_bsig_2_nr_11_b), cite(de_bsig_2_nr_11_schlussteil), cite(de_bsig_2_nr_40)]).
query_citations(incident_reporting_steps, [cite(de_bsig_32_1_1), cite(de_bsig_32_1_1_nr_1), cite(de_bsig_32_1_1_nr_2), cite(de_bsig_32_1_1_nr_3), cite(de_bsig_32_1_1_nr_4), cite(de_bsig_32_1_2), cite(de_bsig_32_2_1), cite(de_bsig_32_2_2), cite(de_bsig_32_3_1), cite(de_bsig_2_nr_11), cite(de_bsig_2_nr_11_a), cite(de_bsig_2_nr_11_b), cite(de_bsig_2_nr_11_schlussteil), cite(de_bsig_2_nr_40)]).
query_citations(reporting_step_timeliness(Step), [Citation]) :-
    reporting_hour_limit(Step, _, _, Citation).
query_citations(final_report_period_end, [cite(de_bsig_32_1_1_nr_4), cite(de_bsig_32_2_1)]).
query_citations(final_report_deadline_met, [cite(de_bsig_32_1_1_nr_4), cite(de_bsig_32_2_1)]).
query_citations(incident_recipient_information_duty, [cite(de_bsig_35_1_1), cite(de_bsig_35_1_3), cite(de_bsig_2_nr_11), cite(de_bsig_2_nr_11_a), cite(de_bsig_2_nr_11_b), cite(de_bsig_2_nr_11_schlussteil), cite(de_bsig_2_nr_40)]).
query_citations(cyber_threat_information_duty, [cite(de_bsig_35_2_1), cite(de_bsig_35_2_2), cite(de_bsig_35_2_3), cite(de_bsig_2_nr_10), cite(de_bsig_2_nr_6)]).
query_citations(management_duties, [cite(de_bsig_38_1_1), cite(de_bsig_38_3_1), cite(de_bsig_2_nr_13)]).
query_citations(management_liability, [cite(de_bsig_38_2_1), cite(de_bsig_38_2_2)]).

query_read_list(risk_management_measures_duty, [entity_class, einrichtungsart_named_in_section_30_absatz_3]).
query_read_list(critical_facility_operator_duties, [operator_of_critical_facility]).
query_read_list(incident_significance, [event_is_security_incident, severe_operational_disruption_or_financial_loss, considerable_damage_to_other_persons, significant_incident_defined_by_regulation_under_section_56_absatz_5]).
query_read_list(incident_reporting_steps, [entity_class, event_is_security_incident, reporting_channel_established, severe_operational_disruption_or_financial_loss, considerable_damage_to_other_persons, bundesamt_requested_interim_report, incident_ongoing_at_final_report_due, operator_of_critical_facility, incident_affects_or_could_affect_operated_critical_facility, significant_incident_defined_by_regulation_under_section_56_absatz_5]).
query_read_list(incident_recipient_information_duty, [entity_class, event_is_security_incident, bundesamt_ordered_recipient_information, severe_operational_disruption_or_financial_loss, considerable_damage_to_other_persons, significant_incident_defined_by_regulation_under_section_56_absatz_5]).
query_read_list(cyber_threat_information_duty, [entity_class, entity_in_a_sector_named_in_section_35_absatz_2, significant_cyber_threat, recipient_interests_prevail]).
query_read_list(management_duties, [entity_class, entity_of_the_federal_administration]).
query_read_list(management_liability, [management_duty_breached, damage_culpably_caused, company_law_contains_liability_rule]).

query_ladder(risk_management_measures_duty, [step(cite(de_bsig_30_1_1), answer_when(has(entity_class, neither), final(does_not_apply))), step(cite(de_bsig_30_1_1), first_key(missing, always, [entity_class])), step(cite(de_bsig_30_3_1), first_key(missing, always, [einrichtungsart_named_in_section_30_absatz_3])), step(cite(de_bsig_30_3_1), answer_when(has(einrichtungsart_named_in_section_30_absatz_3, true), final(applies_with_priority_of_commission_implementing_act))), step(cite(de_bsig_30_1_1), answer_when(has(einrichtungsart_named_in_section_30_absatz_3, false), final(applies)))]).
query_ladder(critical_facility_operator_duties, [step(cite(de_bsig_31_2_1), first_key(missing, always, [operator_of_critical_facility])), step(cite(de_bsig_31_2_1), answer_when(has(operator_of_critical_facility, false), final(does_not_apply))), step(cite(de_bsig_31_2_1), answer_when(has(operator_of_critical_facility, true), final(applies)))]).
query_ladder(incident_significance, [step(cite(de_bsig_2_nr_11), answer_when(not_significant_settled, final(not_significant))), step(cite(de_bsig_2_nr_40), first_key(missing, always, [event_is_security_incident])), step(cite(de_bsig_2_nr_11_schlussteil), answer_when(all([letter_a_or_b_met, has(significant_incident_defined_by_regulation_under_section_56_absatz_5, false)]), final(significant))), step(cite(de_bsig_2_nr_11_schlussteil), answer_when(letter_a_or_b_met, regulation_referral)), step(cite(de_bsig_2_nr_11), first_key(missing, always, [severe_operational_disruption_or_financial_loss, considerable_damage_to_other_persons])), step(cite(de_bsig_2_nr_11_schlussteil), answer_when(regulation_question_open, regulation_referral)), step(cite(de_bsig_2_nr_11), first_key(unsure, always, [severe_operational_disruption_or_financial_loss, considerable_damage_to_other_persons]))]).
query_ladder(incident_reporting_steps, [step(cite(de_bsig_32_1_1), answer_when(has(entity_class, neither), final(no_reporting_duty))), step(cite(de_bsig_32_1_2), answer_when(has(reporting_channel_established, false), final(no_reporting_duty))), step(cite(de_bsig_2_nr_11), answer_when(not_significant_settled, final(no_reporting_duty))), step(cite(de_bsig_32_1_1), first_key(missing, always, [entity_class, event_is_security_incident, reporting_channel_established])), step(cite(de_bsig_2_nr_11), first_key(missing, none_of([letter_a_or_b_met]), [severe_operational_disruption_or_financial_loss, considerable_damage_to_other_persons])), step(cite(de_bsig_32_1_1_nr_3), first_key(missing, always, [bundesamt_requested_interim_report])), step(cite(de_bsig_32_2_1), first_key(missing, always, [incident_ongoing_at_final_report_due])), step(cite(de_bsig_32_3_1), answer_when(all([has(operator_of_critical_facility, absent), none_of([has(incident_affects_or_could_affect_operated_critical_facility, false)])]), missing(operator_of_critical_facility))), step(cite(de_bsig_32_3_1), answer_when(all([has(operator_of_critical_facility, true), has(incident_affects_or_could_affect_operated_critical_facility, absent)]), missing(incident_affects_or_could_affect_operated_critical_facility))), step(cite(de_bsig_2_nr_11_schlussteil), answer_when(regulation_question_open, regulation_referral)), step(cite(de_bsig_2_nr_11), first_key(unsure, none_of([letter_a_or_b_met]), [severe_operational_disruption_or_financial_loss, considerable_damage_to_other_persons])), step(cite(de_bsig_32_3_1), first_key(unsure, has(operator_of_critical_facility, true), [incident_affects_or_could_affect_operated_critical_facility])), step(cite(de_bsig_32_1_1), answer_when(always, reporting_steps))]).
query_ladder(incident_recipient_information_duty, [step(cite(de_bsig_35_1_1), answer_when(has(entity_class, neither), final(no_duty))), step(cite(de_bsig_35_1_1), answer_when(has(bundesamt_ordered_recipient_information, false), final(no_duty))), step(cite(de_bsig_2_nr_11), answer_when(not_significant_settled, final(no_duty))), step(cite(de_bsig_35_1_1), first_key(missing, always, [entity_class, event_is_security_incident, bundesamt_ordered_recipient_information])), step(cite(de_bsig_35_1_1), answer_when(all([letter_a_or_b_met, has(significant_incident_defined_by_regulation_under_section_56_absatz_5, false)]), final(must_inform_recipients_without_undue_delay))), step(cite(de_bsig_2_nr_11_schlussteil), answer_when(letter_a_or_b_met, regulation_referral)), step(cite(de_bsig_2_nr_11), first_key(missing, always, [severe_operational_disruption_or_financial_loss, considerable_damage_to_other_persons])), step(cite(de_bsig_2_nr_11_schlussteil), answer_when(regulation_question_open, regulation_referral)), step(cite(de_bsig_2_nr_11), first_key(unsure, always, [severe_operational_disruption_or_financial_loss, considerable_damage_to_other_persons]))]).
query_ladder(cyber_threat_information_duty, [step(cite(de_bsig_35_2_1), answer_when(any([has(entity_class, neither), has(entity_in_a_sector_named_in_section_35_absatz_2, false)]), final(no_duty))), step(cite(de_bsig_2_nr_10), answer_when(has(significant_cyber_threat, false), final(no_duty))), step(cite(de_bsig_35_2_3), answer_when(has(recipient_interests_prevail, false), final(no_duty))), step(cite(de_bsig_35_2_1), first_key(missing, always, [entity_class, entity_in_a_sector_named_in_section_35_absatz_2, significant_cyber_threat, recipient_interests_prevail])), step(cite(de_bsig_35_2_3), first_key(unsure, always, [significant_cyber_threat, recipient_interests_prevail])), step(cite(de_bsig_35_2_1), answer_when(always, final(must_inform_recipients_and_bundesamt)))]).
query_ladder(management_duties, [step(cite(de_bsig_38_1_1), answer_when(has(entity_class, neither), final(does_not_apply))), step(cite(de_bsig_2_nr_13), answer_when(has(entity_of_the_federal_administration, true), final(does_not_apply))), step(cite(de_bsig_38_1_1), first_key(missing, always, [entity_class, entity_of_the_federal_administration])), step(cite(de_bsig_38_1_1), answer_when(always, final(applies)))]).
query_ladder(management_liability, [step(cite(de_bsig_38_2_1), answer_when(any([has(management_duty_breached, false), has(damage_culpably_caused, false)]), final(no_liability_under_section_38))), step(cite(de_bsig_38_2_1), first_key(missing, always, [management_duty_breached, damage_culpably_caused, company_law_contains_liability_rule])), step(cite(de_bsig_38_2_1), first_key(unsure, always, [damage_culpably_caused])), step(cite(de_bsig_38_2_1), answer_when(has(company_law_contains_liability_rule, true), final(liable_under_company_law_rules))), step(cite(de_bsig_38_2_2), answer_when(has(company_law_contains_liability_rule, false), final(liable_under_this_act)))]).

timeliness_ladder(LimitHours, JudgementKey, Citation, [step(Citation, answer_when(hours_over(LimitHours), final(late(hour_limit)))), step(Citation, answer_when(has(JudgementKey, false), final(late(without_undue_delay)))), step(Citation, first_key(missing, always, [JudgementKey])), step(Citation, first_key(unsure, always, [JudgementKey])), step(Citation, answer_when(has(JudgementKey, true), final(on_time)))]).

risk_management_measures_duty(Profile, Result, Basis, Citations) :-
    bsig_risk_and_reporting_duties_input_problems(Profile, Problems),
    profile_query(Problems, risk_management_measures_duty, Profile, Result, Basis, Citations).

critical_facility_operator_duties(Profile, Result, Basis, Citations) :-
    bsig_risk_and_reporting_duties_input_problems(Profile, Problems),
    profile_query(Problems, critical_facility_operator_duties, Profile, Result, Basis, Citations).

incident_significance(Profile, Result, Basis, Citations) :-
    bsig_risk_and_reporting_duties_input_problems(Profile, Problems),
    profile_query(Problems, incident_significance, Profile, Result, Basis, Citations).

incident_reporting_steps(Profile, Result, Citations) :-
    bsig_risk_and_reporting_duties_input_problems(Profile, Problems),
    profile_query(Problems, incident_reporting_steps, Profile, Result, _Basis, Citations).

incident_recipient_information_duty(Profile, Result, Basis, Citations) :-
    bsig_risk_and_reporting_duties_input_problems(Profile, Problems),
    profile_query(Problems, incident_recipient_information_duty, Profile, Result, Basis, Citations).

cyber_threat_information_duty(Profile, Result, Basis, Citations) :-
    bsig_risk_and_reporting_duties_input_problems(Profile, Problems),
    profile_query(Problems, cyber_threat_information_duty, Profile, Result, Basis, Citations).

management_duties(Profile, Result, Basis, Citations) :-
    bsig_risk_and_reporting_duties_input_problems(Profile, Problems),
    profile_query(Problems, management_duties, Profile, Result, Basis, Citations).

management_liability(Profile, Result, Citations) :-
    bsig_risk_and_reporting_duties_input_problems(Profile, Problems),
    profile_query(Problems, management_liability, Profile, Result, _Basis, Citations).

reporting_step_timeliness(Profile, Step, HoursElapsed, Result, Citations) :-
    bsig_risk_and_reporting_duties_input_problems(Profile, ProfileProblems),
    step_argument_problems(Step, StepProblems),
    hours_argument_problems(HoursElapsed, HoursProblems),
    append([ProfileProblems, StepProblems, HoursProblems], Problems),
    timeliness_query(Problems, Profile, Step, HoursElapsed, Result, Citations).

final_report_period_end(Profile, IncidentReportDate, Result, Citations) :-
    bsig_risk_and_reporting_duties_input_problems(Profile, ProfileProblems),
    date_argument_problems(IncidentReportDate, incident_report_date, DateProblems),
    append(ProfileProblems, DateProblems, Problems),
    period_end_query(Problems, IncidentReportDate, Result, Citations).

final_report_deadline_met(Profile, IncidentReportDate, ActionDate, Result, Citations) :-
    bsig_risk_and_reporting_duties_input_problems(Profile, ProfileProblems),
    date_argument_problems(IncidentReportDate, incident_report_date, ReportDateProblems),
    date_argument_problems(ActionDate, action_date, ActionDateProblems),
    append([ProfileProblems, ReportDateProblems, ActionDateProblems], Problems),
    deadline_query(Problems, IncidentReportDate, ActionDate, Result, Citations).

profile_query([Problem|Problems], _, _, input_problems([Problem|Problems]), [], []).
profile_query([], Query, Profile, Result, Basis, Citations) :-
    query_read_list(Query, Keys),
    read_values(Profile, Keys, Values),
    query_ladder(Query, Ladder),
    ladder_answer(Query, Profile, Values, Ladder, Result, Basis, Citations).

timeliness_query([Problem|Problems], _, _, _, input_problems([Problem|Problems]), []).
timeliness_query([], Profile, Step, HoursElapsed, Result, Citations) :-
    reporting_hour_limit(Step, LimitHours, JudgementKey, Citation),
    profile_value(Profile, JudgementKey, JudgementValue),
    timeliness_ladder(LimitHours, JudgementKey, Citation, Ladder),
    ladder_answer(reporting_step_timeliness(Step), Profile, [step - Step, hours_elapsed - HoursElapsed, JudgementKey - JudgementValue], Ladder, Result, _Basis, Citations).

ladder_answer(Query, Profile, Values, Ladder, Result, Basis, Citations) :-
    run_ladder(Ladder, Values, Outcome),
    resolve_outcome(Outcome, Values, Resolved),
    query_answer(Resolved, Query, Profile, Values, Result, Basis, Citations).

run_ladder([step(cite(_StepKey), Test)|Steps], Values, Outcome) :-
    step_result(Test, Values, StepResult),
    ladder_continue(StepResult, Steps, Values, Outcome).

ladder_continue(done(Outcome), _, _, Outcome).
ladder_continue(next, Steps, Values, Outcome) :-
    run_ladder(Steps, Values, Outcome).

step_result(answer_when(Condition, Answer), Values, StepResult) :-
    condition_t(Condition, Values, Truth),
    answer_on(Truth, Answer, StepResult).
step_result(first_key(Kind, Condition, Keys), Values, StepResult) :-
    condition_t(Condition, Values, Truth),
    first_key_on(Truth, Kind, Keys, Values, StepResult).

answer_on(true, Answer, done(Answer)).
answer_on(false, _, next).

first_key_on(false, _, _, _, next).
first_key_on(true, Kind, Keys, Values, StepResult) :-
    kind_value(Kind, Wanted),
    first_with_value(Keys, Values, Wanted, Found),
    found_result(Found, Kind, StepResult).

kind_value(missing, absent).
kind_value(unsure, unsure).

first_with_value([], _, _, none).
first_with_value([Key|Keys], Values, Wanted, Found) :-
    value_at(Values, Key, Value),
    equal_t(Value, Wanted, Truth),
    first_found(Truth, Key, Keys, Values, Wanted, Found).

first_found(true, Key, _, _, _, found(Key)).
first_found(false, _, Keys, Values, Wanted, Found) :-
    first_with_value(Keys, Values, Wanted, Found).

found_result(none, _, next).
found_result(found(Key), missing, done(missing(Key))).
found_result(found(Key), unsure, done(unsure(Key))).

condition_t(always, _, true).
condition_t(has(Key, Wanted), Values, Truth) :-
    value_at(Values, Key, Value),
    equal_t(Value, Wanted, Truth).
condition_t(any(Conditions), Values, Truth) :-
    any_t(Conditions, Values, Truth).
condition_t(all(Conditions), Values, Truth) :-
    all_t(Conditions, Values, Truth).
condition_t(none_of(Conditions), Values, Truth) :-
    any_t(Conditions, Values, AnyTruth),
    truth_not(AnyTruth, Truth).
condition_t(not_significant_settled, Values, Truth) :-
    implements(de_bsig_2),
    implements(de_bsig_2_nr_11),
    condition_t(any([has(event_is_security_incident, false), all([has(severe_operational_disruption_or_financial_loss, false), has(considerable_damage_to_other_persons, false), has(significant_incident_defined_by_regulation_under_section_56_absatz_5, false)])]), Values, Truth).
condition_t(letter_a_or_b_met, Values, Truth) :-
    implements(de_bsig_2_nr_11),
    condition_t(any([has(severe_operational_disruption_or_financial_loss, true), has(considerable_damage_to_other_persons, true)]), Values, Truth).
condition_t(regulation_question_open, Values, Truth) :-
    implements(de_bsig_2_nr_11_schlussteil),
    condition_t(none_of([has(significant_incident_defined_by_regulation_under_section_56_absatz_5, false)]), Values, Truth).
condition_t(hours_over(LimitHours), Values, Truth) :-
    implements(de_bsig_32_1_1),
    value_at(Values, hours_elapsed, HoursElapsed),
    over_t(HoursElapsed, LimitHours, Truth).

any_t([], _, false).
any_t([Condition|Conditions], Values, Truth) :-
    condition_t(Condition, Values, FirstTruth),
    any_rest(FirstTruth, Conditions, Values, Truth).

any_rest(true, _, _, true).
any_rest(false, Conditions, Values, Truth) :-
    any_t(Conditions, Values, Truth).

all_t([], _, true).
all_t([Condition|Conditions], Values, Truth) :-
    condition_t(Condition, Values, FirstTruth),
    all_rest(FirstTruth, Conditions, Values, Truth).

all_rest(false, _, _, false).
all_rest(true, Conditions, Values, Truth) :-
    all_t(Conditions, Values, Truth).

over_t(HoursElapsed, LimitHours, true) :-
    HoursElapsed #> LimitHours.
over_t(HoursElapsed, LimitHours, false) :-
    HoursElapsed #=< LimitHours.

equal_t(Left, Right, true) :-
    Left == Right.
equal_t(Left, Right, false) :-
    Left \== Right.

truth_not(true, false).
truth_not(false, true).

truth_and(true, Truth, Truth).
truth_and(false, _, false).

value_at(Values, Key, Value) :-
    member(Key - Value, Values).

read_values(_, [], []).
read_values(Profile, [Key|Keys], [Key - Value|Values]) :-
    profile_value(Profile, Key, Value),
    read_values(Profile, Keys, Values).

profile_value(Profile, significant_incident_defined_by_regulation_under_section_56_absatz_5, State) :-
    outside_fact_reading(Profile, State, _).
profile_value(Profile, Key, Value) :-
    dif(Key, significant_incident_defined_by_regulation_under_section_56_absatz_5),
    plain_value(Profile, Key, Value).

plain_value(Profile, Key, Value) :-
    profile_get(Profile, Key, Value).
plain_value(Profile, Key, absent) :-
    profile_lacks(Profile, Key).

outside_fact_reading(Profile, State, Attested) :-
    profile_get(Profile, significant_incident_defined_by_regulation_under_section_56_absatz_5, Attested),
    Attested = attested(State, _).
outside_fact_reading(Profile, absent, none) :-
    profile_lacks(Profile, significant_incident_defined_by_regulation_under_section_56_absatz_5).

resolve_outcome(reporting_steps, Values, final(steps(List))) :-
    reporting_step_list(Values, List).
resolve_outcome(Outcome, _, Outcome) :-
    dif(Outcome, reporting_steps).

query_answer(missing(Key), _, _, _, indeterminate([Key]), [], []).
query_answer(unsure(Key), _, _, Values, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]), [], []) :-
    judgement_citation(Key, Citation),
    relied_pairs(Values, Pairs).
query_answer(regulation_referral, _, _, Values, needs_legal_review(cross_reference_unresolved(Citation, Target), [resolution(Target, not_attempted), inputs_relied_on(Pairs)]), [], []) :-
    implements(de_bsig_2_nr_11_schlussteil),
    regulation_cross_reference(Citation, Target),
    relied_pairs(Values, Pairs).
query_answer(final(Result), Query, Profile, Values, Result, Basis, Citations) :-
    query_citations(Query, Citations),
    final_basis(Query, Result, Profile, Values, Basis).

relied_pairs([], []).
relied_pairs([Key - Value|Values], Pairs) :-
    pair_kept_t(Key, Value, Kept),
    relied_pairs(Values, LaterPairs),
    kept_pairs(Kept, Key - Value, LaterPairs, Pairs).

pair_kept_t(significant_incident_defined_by_regulation_under_section_56_absatz_5, _, true).
pair_kept_t(Key, Value, true) :-
    Key \== significant_incident_defined_by_regulation_under_section_56_absatz_5,
    Value \== absent.
pair_kept_t(Key, absent, false) :-
    Key \== significant_incident_defined_by_regulation_under_section_56_absatz_5.

kept_pairs(true, Pair, LaterPairs, [Pair|LaterPairs]).
kept_pairs(false, _, LaterPairs, LaterPairs).

final_basis(Query, Result, _, _, Basis) :-
    fixed_basis(Query, Result, Basis).
final_basis(incident_significance, _, Profile, Values, Basis) :-
    implements(de_bsig_2_nr_11_schlussteil),
    condition_t(all([none_of([has(significant_incident_defined_by_regulation_under_section_56_absatz_5, absent)]), none_of([has(event_is_security_incident, false)])]), Values, Truth),
    outside_fact_basis(Truth, Profile, Basis).
final_basis(incident_recipient_information_duty, Result, Profile, Values, Basis) :-
    implements(de_bsig_35_1_3),
    condition_t(all([none_of([has(significant_incident_defined_by_regulation_under_section_56_absatz_5, absent)]), none_of([has(entity_class, neither)]), none_of([has(bundesamt_ordered_recipient_information, false)]), none_of([has(event_is_security_incident, false)])]), Values, Truth),
    outside_fact_basis(Truth, Profile, OutsideBasis),
    recipient_way_basis(Result, WayBasis),
    append(OutsideBasis, WayBasis, Basis).

outside_fact_basis(true, Profile, [outside_fact(significant_incident_defined_by_regulation_under_section_56_absatz_5, Attested)]) :-
    outside_fact_reading(Profile, _, Attested).
outside_fact_basis(false, _, []).

recipient_way_basis(must_inform_recipients_without_undue_delay, [permitted_way(publication_on_the_entity_website, cite(de_bsig_35_1_3))]).
recipient_way_basis(no_duty, []).

fixed_basis(risk_management_measures_duty, applies, Measures) :-
    implements(de_bsig_30_2_2),
    risk_management_measures(Measures).
fixed_basis(risk_management_measures_duty, applies_with_priority_of_commission_implementing_act, Measures) :-
    implements(de_bsig_30_3_1),
    risk_management_measures(Measures).
fixed_basis(risk_management_measures_duty, does_not_apply, []).
fixed_basis(critical_facility_operator_duties, applies, Measures) :-
    implements(de_bsig_31_2_1),
    critical_facility_measures(Measures).
fixed_basis(critical_facility_operator_duties, does_not_apply, []).
fixed_basis(incident_reporting_steps, no_reporting_duty, []).
fixed_basis(incident_reporting_steps, steps(_), []).
fixed_basis(reporting_step_timeliness(_), on_time, []).
fixed_basis(reporting_step_timeliness(_), late(_), []).
fixed_basis(cyber_threat_information_duty, must_inform_recipients_and_bundesamt, Duties) :-
    implements(de_bsig_35_2_1),
    cyber_threat_duties(Duties).
fixed_basis(cyber_threat_information_duty, no_duty, []).
fixed_basis(management_duties, applies, Duties) :-
    implements(de_bsig_38_1_1),
    management_body_duties(Duties).
fixed_basis(management_duties, does_not_apply, []).
fixed_basis(management_liability, liable_under_company_law_rules, []).
fixed_basis(management_liability, liable_under_this_act, []).
fixed_basis(management_liability, no_liability_under_section_38, []).

reporting_step_list(Values, List) :-
    implements(de_bsig_32_1_1),
    hour_limit_step(early_initial_report, EarlyStep),
    hour_limit_step(incident_report, IncidentStep),
    reporting_step(interim_report, InterimStep),
    final_report_step(FinalStep),
    reporting_step(progress_report, ProgressStep),
    reporting_step(final_report_after_handling, HandlingStep),
    reporting_step(critical_facility_information, CriticalStep),
    condition_part(has(bundesamt_requested_interim_report, true), [InterimStep], Values, InterimPart),
    condition_part(has(incident_ongoing_at_final_report_due, false), [FinalStep], Values, FinalPart),
    condition_part(has(incident_ongoing_at_final_report_due, true), [ProgressStep, HandlingStep], Values, ProgressPart),
    condition_part(all([has(operator_of_critical_facility, true), has(incident_affects_or_could_affect_operated_critical_facility, true)]), [CriticalStep], Values, CriticalPart),
    append([[EarlyStep, IncidentStep], InterimPart, FinalPart, ProgressPart, CriticalPart], List).

hour_limit_step(Step, step_due(Step, hours_after_awareness(LimitHours), Citation)) :-
    implements(de_bsig_32_1_1),
    reporting_hour_limit(Step, LimitHours, _, Citation).

final_report_step(step_due(final_report, months_after_incident_report(Months), Citation)) :-
    implements(de_bsig_32_1_1_nr_4),
    final_report_period_months(Months, Citation).

reporting_step(Step, step_due(Step, Limit, Citation)) :-
    reporting_step_limit(Step, Limit, Citation).

condition_part(Condition, Steps, Values, Part) :-
    condition_t(Condition, Values, Truth),
    part_when(Truth, Steps, Part).

part_when(true, Steps, Steps).
part_when(false, _, []).

period_end_query([Problem|Problems], _, input_problems([Problem|Problems]), []).
period_end_query([], IncidentReportDate, ends(EndDate), Citations) :-
    final_report_period_end_date(IncidentReportDate, EndDate),
    query_citations(final_report_period_end, Citations).

deadline_query([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
deadline_query([], IncidentReportDate, ActionDate, Result, Citations) :-
    final_report_period_end_date(IncidentReportDate, EndDate),
    date_order_number(ActionDate, ActionNumber),
    date_order_number(EndDate, EndNumber),
    deadline_result(ActionNumber, EndNumber, Result),
    query_citations(final_report_deadline_met, Citations).

deadline_result(ActionNumber, EndNumber, met) :-
    implements(de_bsig_32_1_1_nr_4),
    ActionNumber #=< EndNumber.
deadline_result(ActionNumber, EndNumber, not_met) :-
    implements(de_bsig_32_1_1_nr_4),
    ActionNumber #> EndNumber.

final_report_period_end_date(date(Year, Month, Day), date(EndYear, EndMonth, EndDay)) :-
    implements(de_bsig_32_1_1_nr_4),
    final_report_period_months(Months, _),
    MonthIndex #= Year * 12 + Month - 1 + Months,
    EndYear #= MonthIndex // 12,
    EndMonth #= MonthIndex mod 12 + 1,
    days_in_month(EndYear, EndMonth, LastDay),
    EndDay #= min(Day, LastDay).

date_order_number(date(Year, Month, Day), Number) :-
    Number #= Year * 10000 + Month * 100 + Day.

days_in_month(Year, 2, 29) :-
    implements(de_bsig_32_1_1_nr_4),
    leap_year(Year).
days_in_month(Year, 2, 28) :-
    implements(de_bsig_32_1_1_nr_4),
    common_year(Year).
days_in_month(_, Month, 30) :-
    implements(de_bsig_32_1_1_nr_4),
    member(Month, [4, 6, 9, 11]).
days_in_month(_, Month, 31) :-
    implements(de_bsig_32_1_1_nr_4),
    member(Month, [1, 3, 5, 7, 8, 10, 12]).

leap_year(Year) :-
    Year mod 400 #= 0.
leap_year(Year) :-
    Year mod 4 #= 0,
    Year mod 100 #\= 0.

common_year(Year) :-
    Year mod 4 #\= 0.
common_year(Year) :-
    Year mod 100 #= 0,
    Year mod 400 #\= 0.

problems_when_invalid(true, _, []).
problems_when_invalid(false, Problem, [Problem]).

step_argument_problems(Step, Problems) :-
    step_argument_t(Step, Valid),
    problems_when_invalid(Valid, wrong_type(step), Problems).

step_argument_t(Step, true) :-
    Step == early_initial_report.
step_argument_t(Step, true) :-
    Step == incident_report.
step_argument_t(Step, false) :-
    Step \== early_initial_report,
    Step \== incident_report.

hours_argument_problems(HoursElapsed, Problems) :-
    integer_t(HoursElapsed, IsInteger),
    non_negative_t(IsInteger, HoursElapsed, Valid),
    problems_when_invalid(Valid, wrong_type(hours_elapsed), Problems).

non_negative_t(false, _, false).
non_negative_t(true, HoursElapsed, true) :-
    HoursElapsed #>= 0.
non_negative_t(true, HoursElapsed, false) :-
    HoursElapsed #< 0.

integer_t(Term, Truth) :-
    catch(integer_check(Term, Truth), error(_, _), Truth = false).

integer_check(Term, true) :-
    must_be(integer, Term).

date_argument_problems(Date, Name, Problems) :-
    input_date_t(Date, Valid),
    problems_when_invalid(Valid, wrong_type(Name), Problems).

input_date_t(Date, false) :-
    var(Date).
input_date_t(Date, Truth) :-
    nonvar(Date),
    functor(Date, Name, Arity),
    date_functor_t(Name, Arity, Date, Truth).

date_functor_t(date, 3, Date, Truth) :-
    arg(1, Date, Year),
    arg(2, Date, Month),
    arg(3, Date, Day),
    integer_t(Year, YearInteger),
    integer_t(Month, MonthInteger),
    integer_t(Day, DayInteger),
    truth_and(YearInteger, MonthInteger, YearMonthInteger),
    truth_and(YearMonthInteger, DayInteger, AllIntegers),
    integers_calendar_t(AllIntegers, Year, Month, Day, Truth).
date_functor_t(Name, Arity, _, false) :-
    dif(Name - Arity, date - 3).

integers_calendar_t(false, _, _, _, false).
integers_calendar_t(true, Year, Month, Day, Truth) :-
    calendar_day_t(Year, Month, Day, Truth).

calendar_day_t(Year, Month, Day, Truth) :-
    range_t(Year, 1, 9999, YearInRange),
    range_t(Month, 1, 12, MonthInRange),
    truth_and(YearInRange, MonthInRange, BothInRange),
    day_range_t(BothInRange, Year, Month, Day, Truth).

day_range_t(false, _, _, _, false).
day_range_t(true, Year, Month, Day, Truth) :-
    days_in_month(Year, Month, LastDay),
    range_t(Day, 1, LastDay, Truth).

range_t(Number, Lowest, Highest, true) :-
    Number #>= Lowest,
    Number #=< Highest.
range_t(Number, Lowest, _, false) :-
    Number #< Lowest.
range_t(Number, _, Highest, false) :-
    Number #> Highest.

decide_bsig_risk_and_reporting_duties(Profile, bsig_risk_and_reporting_duties_verdict(Status, Citations)) :-
    risk_management_measures_duty(Profile, Status, _Basis, Citations).

bsig_risk_and_reporting_duties_status(Profile, Status) :-
    decide_bsig_risk_and_reporting_duties(Profile, bsig_risk_and_reporting_duties_verdict(Status, _Citations)).

bsig_risk_and_reporting_duties_checklist(Profile, [item(risk_management_measures_duty, RiskResult, RiskCitations), item(critical_facility_operator_duties, CriticalResult, CriticalCitations), item(incident_significance, SignificanceResult, SignificanceCitations), item(incident_reporting_steps, ReportingResult, ReportingCitations), item(incident_recipient_information_duty, RecipientResult, RecipientCitations), item(cyber_threat_information_duty, ThreatResult, ThreatCitations), item(management_duties, ManagementResult, ManagementCitations), item(management_liability, LiabilityResult, LiabilityCitations)]) :-
    risk_management_measures_duty(Profile, RiskResult, _, RiskCitations),
    critical_facility_operator_duties(Profile, CriticalResult, _, CriticalCitations),
    incident_significance(Profile, SignificanceResult, _, SignificanceCitations),
    incident_reporting_steps(Profile, ReportingResult, ReportingCitations),
    incident_recipient_information_duty(Profile, RecipientResult, _, RecipientCitations),
    cyber_threat_information_duty(Profile, ThreatResult, _, ThreatCitations),
    management_duties(Profile, ManagementResult, _, ManagementCitations),
    management_liability(Profile, LiabilityResult, LiabilityCitations).

bsig_risk_and_reporting_duties_decision_resolvable(Profile) :-
    decide_bsig_risk_and_reporting_duties(Profile, _Verdict).

test(risk_neither_does_not_apply) :-
    risk_management_measures_duty([attribute(entity_class, neither)], does_not_apply, [], Citations),
    length(Citations, 16).
test(risk_important_entity_applies) :-
    risk_management_measures_duty([attribute(entity_class, wichtige_einrichtung), attribute(einrichtungsart_named_in_section_30_absatz_3, false)], applies, Basis, _),
    length(Basis, 14),
    Basis = [measure(appropriate_proportionate_and_effective_measures, cite(de_bsig_30_1_1))|_].
test(risk_named_type_has_priority) :-
    risk_management_measures_duty([attribute(entity_class, besonders_wichtige_einrichtung), attribute(einrichtungsart_named_in_section_30_absatz_3, true)], applies_with_priority_of_commission_implementing_act, _, _).
test(risk_one_solution) :-
    findall(Result, risk_management_measures_duty([attribute(entity_class, wichtige_einrichtung), attribute(einrichtungsart_named_in_section_30_absatz_3, false)], Result, _, _), Results),
    Results == [applies].
test(risk_class_absent_is_named) :-
    risk_management_measures_duty([], indeterminate([entity_class]), [], []).
test(risk_type_absent_is_named) :-
    risk_management_measures_duty([attribute(entity_class, wichtige_einrichtung)], indeterminate([einrichtungsart_named_in_section_30_absatz_3]), [], []).
test(risk_unknown_key_is_reported) :-
    risk_management_measures_duty([attribute(colour, red)], input_problems([unknown_key(colour)]), [], []).
test(risk_duplicate_key_is_reported) :-
    risk_management_measures_duty([attribute(entity_class, neither), attribute(entity_class, neither)], input_problems([duplicate_key(entity_class)]), [], []).
test(risk_not_a_list) :-
    risk_management_measures_duty(nothing, input_problems([wrong_type(profile)]), [], []).
test(critical_operator_applies) :-
    critical_facility_operator_duties([attribute(operator_of_critical_facility, true)], applies, Basis, Citations),
    length(Basis, 6),
    length(Citations, 8).
test(critical_absent_is_named) :-
    critical_facility_operator_duties([], indeterminate([operator_of_critical_facility]), [], []).
test(significance_empty_profile) :-
    incident_significance([], indeterminate([event_is_security_incident]), [], []).
test(significance_not_an_incident) :-
    incident_significance([attribute(event_is_security_incident, false)], not_significant, [], _).
test(significance_significant_with_basis) :-
    incident_significance([attribute(event_is_security_incident, true), attribute(severe_operational_disruption_or_financial_loss, true), attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, none)))], significant, [outside_fact(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, none)))], Citations),
    length(Citations, 5).
test(significance_absent_fact_referral) :-
    incident_significance([attribute(event_is_security_incident, true), attribute(severe_operational_disruption_or_financial_loss, true)], needs_legal_review(cross_reference_unresolved(cite(de_bsig_2_nr_11_schlussteil), cite(bsig_section_56_absatz_5_regulation_definition_statement)), [resolution(cite(bsig_section_56_absatz_5_regulation_definition_statement), not_attempted), inputs_relied_on([event_is_security_incident - true, severe_operational_disruption_or_financial_loss - true, significant_incident_defined_by_regulation_under_section_56_absatz_5 - absent])]), [], []).
test(significance_unsure_letter_b) :-
    incident_significance([attribute(event_is_security_incident, true), attribute(severe_operational_disruption_or_financial_loss, false), attribute(considerable_damage_to_other_persons, unsure), attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, none)))], needs_legal_review(open_textured(considerable_damage_to_other_persons, cite(de_bsig_2_nr_11_b)), [inputs_relied_on([event_is_security_incident - true, severe_operational_disruption_or_financial_loss - false, considerable_damage_to_other_persons - unsure, significant_incident_defined_by_regulation_under_section_56_absatz_5 - false])]), [], []).
test(reporting_all_six_steps) :-
    incident_reporting_steps([attribute(entity_class, besonders_wichtige_einrichtung), attribute(event_is_security_incident, true), attribute(reporting_channel_established, true), attribute(severe_operational_disruption_or_financial_loss, true), attribute(bundesamt_requested_interim_report, true), attribute(incident_ongoing_at_final_report_due, true), attribute(operator_of_critical_facility, true), attribute(incident_affects_or_could_affect_operated_critical_facility, true), attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, none)))], steps([step_due(early_initial_report, hours_after_awareness(24), cite(de_bsig_32_1_1_nr_1)), step_due(incident_report, hours_after_awareness(72), cite(de_bsig_32_1_1_nr_2)), step_due(interim_report, on_request_of_bundesamt, cite(de_bsig_32_1_1_nr_3)), step_due(progress_report, at_final_report_due, cite(de_bsig_32_2_1)), step_due(final_report_after_handling, after_final_handling_no_period_stated, cite(de_bsig_32_2_2)), step_due(critical_facility_information, with_the_reports, cite(de_bsig_32_3_1))]), Citations),
    length(Citations, 14).
test(reporting_three_steps) :-
    incident_reporting_steps([attribute(entity_class, wichtige_einrichtung), attribute(event_is_security_incident, true), attribute(reporting_channel_established, true), attribute(considerable_damage_to_other_persons, true), attribute(bundesamt_requested_interim_report, false), attribute(incident_ongoing_at_final_report_due, false), attribute(operator_of_critical_facility, false), attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, none)))], steps([step_due(early_initial_report, hours_after_awareness(24), cite(de_bsig_32_1_1_nr_1)), step_due(incident_report, hours_after_awareness(72), cite(de_bsig_32_1_1_nr_2)), step_due(final_report, months_after_incident_report(1), cite(de_bsig_32_1_1_nr_4))]), _).
test(reporting_regulation_referral) :-
    incident_reporting_steps([attribute(entity_class, wichtige_einrichtung), attribute(event_is_security_incident, true), attribute(reporting_channel_established, true), attribute(severe_operational_disruption_or_financial_loss, true), attribute(bundesamt_requested_interim_report, false), attribute(incident_ongoing_at_final_report_due, false), attribute(operator_of_critical_facility, false), attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(true, attestation(host, time, reason, none)))], needs_legal_review(cross_reference_unresolved(cite(de_bsig_2_nr_11_schlussteil), cite(bsig_section_56_absatz_5_regulation_definition_statement)), [resolution(cite(bsig_section_56_absatz_5_regulation_definition_statement), not_attempted), inputs_relied_on([entity_class - wichtige_einrichtung, event_is_security_incident - true, reporting_channel_established - true, severe_operational_disruption_or_financial_loss - true, bundesamt_requested_interim_report - false, incident_ongoing_at_final_report_due - false, operator_of_critical_facility - false, significant_incident_defined_by_regulation_under_section_56_absatz_5 - true])]), []).
test(reporting_missing_interim_key) :-
    incident_reporting_steps([attribute(entity_class, wichtige_einrichtung), attribute(event_is_security_incident, true), attribute(reporting_channel_established, true), attribute(severe_operational_disruption_or_financial_loss, true)], indeterminate([bundesamt_requested_interim_report]), []).
test(reporting_no_channel) :-
    incident_reporting_steps([attribute(reporting_channel_established, false)], no_reporting_duty, _).
test(timeliness_over_the_hours) :-
    reporting_step_timeliness([], early_initial_report, 25, late(hour_limit), [cite(de_bsig_32_1_1_nr_1)]).
test(timeliness_at_the_limit_on_time) :-
    reporting_step_timeliness([attribute(early_initial_report_without_undue_delay, true)], early_initial_report, 24, on_time, [cite(de_bsig_32_1_1_nr_1)]).
test(timeliness_not_without_undue_delay) :-
    reporting_step_timeliness([attribute(early_initial_report_without_undue_delay, false)], early_initial_report, 3, late(without_undue_delay), _).
test(timeliness_missing_judgement) :-
    reporting_step_timeliness([], incident_report, 72, indeterminate([incident_report_without_undue_delay]), []).
test(timeliness_unsure_judgement) :-
    reporting_step_timeliness([attribute(early_initial_report_without_undue_delay, unsure)], early_initial_report, 10, needs_legal_review(open_textured(early_initial_report_without_undue_delay, cite(de_bsig_32_1_1_nr_1)), [inputs_relied_on([step - early_initial_report, hours_elapsed - 10, early_initial_report_without_undue_delay - unsure])]), []).
test(timeliness_bad_arguments) :-
    reporting_step_timeliness([], other_report, -1, input_problems([wrong_type(step), wrong_type(hours_elapsed)]), []).
test(period_end_short_month) :-
    final_report_period_end([], date(2027, 1, 31), ends(date(2027, 2, 28)), [cite(de_bsig_32_1_1_nr_4), cite(de_bsig_32_2_1)]).
test(period_end_leap_year) :-
    final_report_period_end([], date(2028, 1, 31), ends(date(2028, 2, 29)), _).
test(period_end_same_day) :-
    final_report_period_end([], date(2027, 3, 15), ends(date(2027, 4, 15)), _).
test(period_end_year_ten_thousand) :-
    final_report_period_end([], date(9999, 12, 15), ends(date(10000, 1, 15)), _).
test(period_end_not_a_day) :-
    final_report_period_end([], date(2027, 2, 29), input_problems([wrong_type(incident_report_date)]), []).
test(deadline_met_on_the_end_day) :-
    final_report_deadline_met([], date(2027, 1, 31), date(2027, 2, 28), met, _).
test(deadline_not_met_next_day) :-
    final_report_deadline_met([], date(2027, 1, 31), date(2027, 3, 1), not_met, _).
test(recipient_must_inform) :-
    incident_recipient_information_duty([attribute(entity_class, wichtige_einrichtung), attribute(event_is_security_incident, true), attribute(bundesamt_ordered_recipient_information, true), attribute(severe_operational_disruption_or_financial_loss, true), attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, none)))], must_inform_recipients_without_undue_delay, [outside_fact(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, none))), permitted_way(publication_on_the_entity_website, cite(de_bsig_35_1_3))], _).
test(recipient_no_order) :-
    incident_recipient_information_duty([attribute(bundesamt_ordered_recipient_information, false)], no_duty, [], _).
test(cyber_unsure_threat) :-
    cyber_threat_information_duty([attribute(entity_class, wichtige_einrichtung), attribute(entity_in_a_sector_named_in_section_35_absatz_2, true), attribute(significant_cyber_threat, unsure), attribute(recipient_interests_prevail, true)], needs_legal_review(open_textured(significant_cyber_threat, cite(de_bsig_2_nr_10)), [inputs_relied_on([entity_class - wichtige_einrichtung, entity_in_a_sector_named_in_section_35_absatz_2 - true, significant_cyber_threat - unsure, recipient_interests_prevail - true])]), [], []).
test(cyber_duty_applies) :-
    cyber_threat_information_duty([attribute(entity_class, besonders_wichtige_einrichtung), attribute(entity_in_a_sector_named_in_section_35_absatz_2, true), attribute(significant_cyber_threat, true), attribute(recipient_interests_prevail, true)], must_inform_recipients_and_bundesamt, [duty(communicate_measures_to_recipients_and_bundesamt, cite(de_bsig_35_2_1)), duty(inform_recipients_of_the_threat, cite(de_bsig_35_2_2))], _).
test(management_federal_administration) :-
    management_duties([attribute(entity_class, wichtige_einrichtung), attribute(entity_of_the_federal_administration, true)], does_not_apply, [], _).
test(management_applies) :-
    management_duties([attribute(entity_class, wichtige_einrichtung), attribute(entity_of_the_federal_administration, false)], applies, Basis, _),
    length(Basis, 3).
test(liability_under_this_act) :-
    management_liability([attribute(management_duty_breached, true), attribute(damage_culpably_caused, true), attribute(company_law_contains_liability_rule, false)], liable_under_this_act, [cite(de_bsig_38_2_1), cite(de_bsig_38_2_2)]).
test(liability_no_breach) :-
    management_liability([attribute(management_duty_breached, false)], no_liability_under_section_38, _).
test(facade_decides) :-
    decide_bsig_risk_and_reporting_duties([attribute(entity_class, neither)], bsig_risk_and_reporting_duties_verdict(does_not_apply, _)).
test(checklist_has_eight_rows) :-
    bsig_risk_and_reporting_duties_checklist([], Items),
    length(Items, 8).
test(constructor_shapes_hold_for_built_terms) :-
    steps([step_due(early_initial_report, hours_after_awareness(24), cite(de_bsig_32_1_1_nr_1))]),
    step_due(early_initial_report, hours_after_awareness(24), cite(de_bsig_32_1_1_nr_1)),
    late(hour_limit),
    ends(date(2027, 2, 28)),
    indeterminate([entity_class]),
    resolution(cite(bsig_section_56_absatz_5_regulation_definition_statement), not_attempted).

test(risk_neither_is_not_applies, fail) :-
    risk_management_measures_duty([attribute(entity_class, neither)], applies, _, _).
test(timeliness_at_the_limit_is_not_late, fail) :-
    reporting_step_timeliness([attribute(early_initial_report_without_undue_delay, true)], early_initial_report, 24, late(_), _).
test(deadline_next_day_is_not_met_only, fail) :-
    final_report_deadline_met([], date(2027, 1, 31), date(2027, 3, 1), met, _).
test(constructor_shape_rejects_an_empty_steps_list, fail) :-
    steps([]).
