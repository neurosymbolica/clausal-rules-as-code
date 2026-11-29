% SPDX-License-Identifier: EUPL-1.2
:- module(m__de_cybersecurity_bsig_risk_and_reporting_duties_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_bsig_risk_and_reporting_duties, [decide_bsig_risk_and_reporting_duties/2, bsig_risk_and_reporting_duties_status/2, bsig_risk_and_reporting_duties_checklist/2, bsig_risk_and_reporting_duties_decision_resolvable/1, bsig_risk_and_reporting_duties_status_values/1, risk_management_measures_duty/4, critical_facility_operator_duties/4, incident_significance/4, incident_reporting_steps/3, reporting_step_timeliness/5, final_report_period_end/4, final_report_deadline_met/5, incident_recipient_information_duty/4, cyber_threat_information_duty/4, management_duties/4, management_liability/3, proportionality_factors/0, documentation_of_compliance/0, state_of_the_art_standards_and_all_hazards_approach/0, risk_analysis_and_information_security_concepts/0, handling_of_security_incidents/0, business_continuity_and_crisis_management/0, supply_chain_security/0, security_in_acquisition_development_and_maintenance/0, assessment_of_the_effectiveness_of_measures/0, basic_training_and_awareness/0, cryptographic_procedures/0, personnel_security_access_control_and_management_of_ict_systems/0, continuous_and_automatic_capture_and_evaluation/0, identifying_and_avoiding_threats_and_remedying_disruptions/0, state_of_the_art/0, effort_not_disproportionate/0, absent/0]).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_fixtures, [bsig_risk_and_reporting_duties_subject/1, bsig_risk_and_reporting_duties_profile_for/2, bsig_risk_and_reporting_duties_assess/2]).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_kernel, [bsig_risk_and_reporting_duties_input_problems/2]).

test(every_subject_has_one_facade_verdict) :-
    findall(Subject, bsig_risk_and_reporting_duties_subject(Subject), Subjects),
    length(Subjects, 29),
    findall(Subject - Verdict, (member(Subject, Subjects), bsig_risk_and_reporting_duties_assess(Subject, Verdict)), Verdicts),
    length(Verdicts, 29).
test(risk_important_entity_applies) :-
    bsig_risk_and_reporting_duties_assess(risk_important_entity_applies, bsig_risk_and_reporting_duties_verdict(applies, Citations)),
    length(Citations, 16),
    bsig_risk_and_reporting_duties_status_values(StatusValues),
    member(applies, StatusValues).
test(risk_important_entity_lists_the_measures) :-
    bsig_risk_and_reporting_duties_profile_for(risk_important_entity_applies, Profile),
    risk_management_measures_duty(Profile, applies, Basis, _),
    length(Basis, 14),
    Basis = [measure(appropriate_proportionate_and_effective_measures, cite(de_bsig_30_1_1))|_],
    last(Basis, measure(authentication_and_secured_communication, cite(de_bsig_30_2_2_nr_10))).
test(risk_measures_list_names_every_item_in_order) :-
    proportionality_factors,
    documentation_of_compliance,
    state_of_the_art_standards_and_all_hazards_approach,
    risk_analysis_and_information_security_concepts,
    handling_of_security_incidents,
    business_continuity_and_crisis_management,
    supply_chain_security,
    security_in_acquisition_development_and_maintenance,
    assessment_of_the_effectiveness_of_measures,
    basic_training_and_awareness,
    cryptographic_procedures,
    personnel_security_access_control_and_management_of_ict_systems,
    bsig_risk_and_reporting_duties_profile_for(risk_important_entity_applies, Profile),
    risk_management_measures_duty(Profile, applies, Basis, _),
    Basis == [measure(appropriate_proportionate_and_effective_measures, cite(de_bsig_30_1_1)), measure(proportionality_factors, cite(de_bsig_30_1_2)), measure(documentation_of_compliance, cite(de_bsig_30_1_3)), measure(state_of_the_art_standards_and_all_hazards_approach, cite(de_bsig_30_2_1)), measure(risk_analysis_and_information_security_concepts, cite(de_bsig_30_2_2_nr_1)), measure(handling_of_security_incidents, cite(de_bsig_30_2_2_nr_2)), measure(business_continuity_and_crisis_management, cite(de_bsig_30_2_2_nr_3)), measure(supply_chain_security, cite(de_bsig_30_2_2_nr_4)), measure(security_in_acquisition_development_and_maintenance, cite(de_bsig_30_2_2_nr_5)), measure(assessment_of_the_effectiveness_of_measures, cite(de_bsig_30_2_2_nr_6)), measure(basic_training_and_awareness, cite(de_bsig_30_2_2_nr_7)), measure(cryptographic_procedures, cite(de_bsig_30_2_2_nr_8)), measure(personnel_security_access_control_and_management_of_ict_systems, cite(de_bsig_30_2_2_nr_9)), measure(authentication_and_secured_communication, cite(de_bsig_30_2_2_nr_10))].
test(risk_named_type_has_priority) :-
    bsig_risk_and_reporting_duties_profile_for(risk_named_type_has_priority, Profile),
    bsig_risk_and_reporting_duties_status(Profile, applies_with_priority_of_commission_implementing_act),
    risk_management_measures_duty(Profile, applies_with_priority_of_commission_implementing_act, Basis, _),
    length(Basis, 14).
test(risk_neither_near_miss_does_not_apply) :-
    bsig_risk_and_reporting_duties_profile_for(risk_neither_near_miss, Profile),
    risk_management_measures_duty(Profile, does_not_apply, [], Citations),
    length(Citations, 16).
test(risk_class_missing_is_named) :-
    bsig_risk_and_reporting_duties_assess(risk_class_missing, bsig_risk_and_reporting_duties_verdict(indeterminate([entity_class]), [])).
test(risk_one_solution) :-
    bsig_risk_and_reporting_duties_profile_for(risk_important_entity_applies, Profile),
    findall(Result, risk_management_measures_duty(Profile, Result, _, _), Results),
    Results == [applies].
test(critical_facility_operator_applies) :-
    bsig_risk_and_reporting_duties_profile_for(critical_facility_operator, Profile),
    critical_facility_operator_duties(Profile, applies, Basis, Citations),
    Basis = [measure(further_measures_count_as_proportionate, cite(de_bsig_31_1_1)), measure(use_of_systems_for_attack_detection, cite(de_bsig_31_2_1))|_],
    length(Basis, 6),
    length(Citations, 8).
test(critical_facility_list_names_every_item_in_order) :-
    continuous_and_automatic_capture_and_evaluation,
    identifying_and_avoiding_threats_and_remedying_disruptions,
    state_of_the_art,
    effort_not_disproportionate,
    bsig_risk_and_reporting_duties_profile_for(critical_facility_operator, Profile),
    critical_facility_operator_duties(Profile, applies, Basis, _),
    Basis == [measure(further_measures_count_as_proportionate, cite(de_bsig_31_1_1)), measure(use_of_systems_for_attack_detection, cite(de_bsig_31_2_1)), measure(continuous_and_automatic_capture_and_evaluation, cite(de_bsig_31_2_2)), measure(identifying_and_avoiding_threats_and_remedying_disruptions, cite(de_bsig_31_2_3)), measure(state_of_the_art, cite(de_bsig_31_2_4)), measure(effort_not_disproportionate, cite(de_bsig_31_2_5))].
test(critical_facility_non_operator_does_not_apply) :-
    bsig_risk_and_reporting_duties_profile_for(critical_facility_non_operator_near_miss, Profile),
    critical_facility_operator_duties(Profile, does_not_apply, [], _).
test(incident_significant_with_outside_fact_basis) :-
    bsig_risk_and_reporting_duties_profile_for(incident_significant, Profile),
    incident_significance(Profile, significant, [outside_fact(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, none)))], Citations),
    length(Citations, 5).
test(incident_url_evidence_is_copied_into_the_basis) :-
    incident_significance([attribute(event_is_security_incident, true), attribute(severe_operational_disruption_or_financial_loss, true), attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, url(source_page, retrieved_time))))], significant, Basis, _),
    Basis == [outside_fact(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, url(source_page, retrieved_time))))].
test(incident_document_evidence_is_copied_into_the_basis) :-
    incident_significance([attribute(event_is_security_incident, true), attribute(considerable_damage_to_other_persons, true), attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, document(upload_one, digest_value))))], significant, Basis, _),
    Basis == [outside_fact(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, document(upload_one, digest_value))))].
test(incident_absent_outside_fact_is_named_absent_in_pairs) :-
    absent,
    incident_significance([attribute(event_is_security_incident, true), attribute(severe_operational_disruption_or_financial_loss, true)], needs_legal_review(_, [resolution(_, not_attempted), inputs_relied_on(Pairs)]), [], []),
    last(Pairs, significant_incident_defined_by_regulation_under_section_56_absatz_5 - absent).
test(incident_referral_context_carries_no_provenance) :-
    bsig_risk_and_reporting_duties_profile_for(incident_unsure_letter_a, Profile),
    incident_significance(Profile, needs_legal_review(_, Context), [], []),
    length(Context, 1).
test(incident_not_significant_near_miss) :-
    bsig_risk_and_reporting_duties_profile_for(incident_not_significant_near_miss, Profile),
    incident_significance(Profile, not_significant, [outside_fact(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, none)))], _).
test(incident_regulation_referral) :-
    bsig_risk_and_reporting_duties_profile_for(incident_regulation_referral, Profile),
    incident_significance(Profile, needs_legal_review(cross_reference_unresolved(cite(de_bsig_2_nr_11_schlussteil), cite(bsig_section_56_absatz_5_regulation_definition_statement)), [resolution(cite(bsig_section_56_absatz_5_regulation_definition_statement), not_attempted), inputs_relied_on([event_is_security_incident - true, severe_operational_disruption_or_financial_loss - true, significant_incident_defined_by_regulation_under_section_56_absatz_5 - true])]), [], []).
test(incident_unsure_letter_a_goes_to_a_lawyer) :-
    bsig_risk_and_reporting_duties_profile_for(incident_unsure_letter_a, Profile),
    incident_significance(Profile, needs_legal_review(open_textured(severe_operational_disruption_or_financial_loss, cite(de_bsig_2_nr_11_a)), [inputs_relied_on([event_is_security_incident - true, severe_operational_disruption_or_financial_loss - unsure, considerable_damage_to_other_persons - false, significant_incident_defined_by_regulation_under_section_56_absatz_5 - false])]), [], []).
test(reporting_three_steps) :-
    bsig_risk_and_reporting_duties_profile_for(reporting_three_steps, Profile),
    incident_reporting_steps(Profile, steps([step_due(early_initial_report, hours_after_awareness(24), cite(de_bsig_32_1_1_nr_1)), step_due(incident_report, hours_after_awareness(72), cite(de_bsig_32_1_1_nr_2)), step_due(final_report, months_after_incident_report(1), cite(de_bsig_32_1_1_nr_4))]), Citations),
    length(Citations, 14).
test(reporting_channel_not_established_near_miss) :-
    bsig_risk_and_reporting_duties_profile_for(reporting_channel_not_established_near_miss, Profile),
    incident_reporting_steps(Profile, no_reporting_duty, Citations),
    length(Citations, 14).
test(reporting_all_six_steps) :-
    bsig_risk_and_reporting_duties_profile_for(reporting_all_six_steps, Profile),
    incident_reporting_steps(Profile, steps([step_due(early_initial_report, hours_after_awareness(24), cite(de_bsig_32_1_1_nr_1)), step_due(incident_report, hours_after_awareness(72), cite(de_bsig_32_1_1_nr_2)), step_due(interim_report, on_request_of_bundesamt, cite(de_bsig_32_1_1_nr_3)), step_due(progress_report, at_final_report_due, cite(de_bsig_32_2_1)), step_due(final_report_after_handling, after_final_handling_no_period_stated, cite(de_bsig_32_2_2)), step_due(critical_facility_information, with_the_reports, cite(de_bsig_32_3_1))]), _).
test(reporting_critical_facility_unsure_goes_to_a_lawyer) :-
    bsig_risk_and_reporting_duties_profile_for(reporting_critical_facility_unsure, Profile),
    incident_reporting_steps(Profile, needs_legal_review(open_textured(incident_affects_or_could_affect_operated_critical_facility, cite(de_bsig_32_3_1)), [inputs_relied_on([entity_class - wichtige_einrichtung, event_is_security_incident - true, reporting_channel_established - true, severe_operational_disruption_or_financial_loss - true, bundesamt_requested_interim_report - false, incident_ongoing_at_final_report_due - false, operator_of_critical_facility - true, incident_affects_or_could_affect_operated_critical_facility - unsure, significant_incident_defined_by_regulation_under_section_56_absatz_5 - false])]), []).
test(reporting_one_solution) :-
    bsig_risk_and_reporting_duties_profile_for(reporting_all_six_steps, Profile),
    findall(Result, incident_reporting_steps(Profile, Result, _), Results),
    length(Results, 1).
test(timeliness_early_report_at_twenty_four_hours_on_time) :-
    bsig_risk_and_reporting_duties_profile_for(timeliness_both_reports_prompt, Profile),
    reporting_step_timeliness(Profile, early_initial_report, 24, on_time, [cite(de_bsig_32_1_1_nr_1)]).
test(timeliness_early_report_at_twenty_five_hours_late) :-
    bsig_risk_and_reporting_duties_profile_for(timeliness_both_reports_prompt, Profile),
    reporting_step_timeliness(Profile, early_initial_report, 25, late(hour_limit), [cite(de_bsig_32_1_1_nr_1)]).
test(timeliness_incident_report_at_seventy_two_on_time) :-
    bsig_risk_and_reporting_duties_profile_for(timeliness_both_reports_prompt, Profile),
    reporting_step_timeliness(Profile, incident_report, 72, on_time, [cite(de_bsig_32_1_1_nr_2)]).
test(timeliness_incident_report_at_seventy_three_late) :-
    bsig_risk_and_reporting_duties_profile_for(timeliness_both_reports_prompt, Profile),
    reporting_step_timeliness(Profile, incident_report, 73, late(hour_limit), _).
test(timeliness_incident_report_delayed_within_hours) :-
    bsig_risk_and_reporting_duties_profile_for(timeliness_incident_report_delayed, Profile),
    reporting_step_timeliness(Profile, incident_report, 72, late(without_undue_delay), [cite(de_bsig_32_1_1_nr_2)]).
test(timeliness_incident_report_delayed_over_hours_is_hour_limit) :-
    bsig_risk_and_reporting_duties_profile_for(timeliness_incident_report_delayed, Profile),
    reporting_step_timeliness(Profile, incident_report, 73, late(hour_limit), _).
test(timeliness_bad_hours_argument) :-
    bsig_risk_and_reporting_duties_profile_for(timeliness_both_reports_prompt, Profile),
    reporting_step_timeliness(Profile, early_initial_report, 5.0, input_problems([wrong_type(hours_elapsed)]), []).
test(period_end_short_month) :-
    bsig_risk_and_reporting_duties_profile_for(final_report_dates, Profile),
    final_report_period_end(Profile, date(2027, 1, 31), ends(date(2027, 2, 28)), [cite(de_bsig_32_1_1_nr_4), cite(de_bsig_32_2_1)]).
test(period_end_leap_year) :-
    bsig_risk_and_reporting_duties_profile_for(final_report_dates, Profile),
    final_report_period_end(Profile, date(2028, 1, 31), ends(date(2028, 2, 29)), _).
test(period_end_same_day_number) :-
    bsig_risk_and_reporting_duties_profile_for(final_report_dates, Profile),
    final_report_period_end(Profile, date(2027, 3, 15), ends(date(2027, 4, 15)), _).
test(period_end_year_ten_thousand) :-
    bsig_risk_and_reporting_duties_profile_for(final_report_dates, Profile),
    final_report_period_end(Profile, date(9999, 12, 15), ends(date(10000, 1, 15)), _).
test(period_end_not_a_real_day) :-
    bsig_risk_and_reporting_duties_profile_for(final_report_dates, Profile),
    final_report_period_end(Profile, date(2027, 2, 29), input_problems([wrong_type(incident_report_date)]), []).
test(deadline_met_on_the_end_day) :-
    bsig_risk_and_reporting_duties_profile_for(final_report_dates, Profile),
    final_report_deadline_met(Profile, date(2027, 1, 31), date(2027, 2, 28), met, [cite(de_bsig_32_1_1_nr_4), cite(de_bsig_32_2_1)]).
test(deadline_not_met_the_day_after) :-
    bsig_risk_and_reporting_duties_profile_for(final_report_dates, Profile),
    final_report_deadline_met(Profile, date(2027, 1, 31), date(2027, 3, 1), not_met, _).
test(recipient_ordered_significant_must_inform) :-
    bsig_risk_and_reporting_duties_profile_for(recipient_ordered_significant, Profile),
    incident_recipient_information_duty(Profile, must_inform_recipients_without_undue_delay, [outside_fact(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, none))), permitted_way(publication_on_the_entity_website, cite(de_bsig_35_1_3))], Citations),
    length(Citations, 7).
test(recipient_no_order_near_miss_no_duty) :-
    bsig_risk_and_reporting_duties_profile_for(recipient_no_order_near_miss, Profile),
    incident_recipient_information_duty(Profile, no_duty, [], Citations),
    length(Citations, 7).
test(cyber_threat_duty_applies) :-
    bsig_risk_and_reporting_duties_profile_for(cyber_threat_duty, Profile),
    cyber_threat_information_duty(Profile, must_inform_recipients_and_bundesamt, [duty(communicate_measures_to_recipients_and_bundesamt, cite(de_bsig_35_2_1)), duty(inform_recipients_of_the_threat, cite(de_bsig_35_2_2))], Citations),
    length(Citations, 5).
test(cyber_threat_interests_do_not_prevail_no_duty) :-
    bsig_risk_and_reporting_duties_profile_for(cyber_threat_interests_do_not_prevail_near_miss, Profile),
    cyber_threat_information_duty(Profile, no_duty, [], _).
test(management_duties_apply) :-
    bsig_risk_and_reporting_duties_profile_for(management_duties_apply, Profile),
    management_duties(Profile, applies, [duty(implement_risk_management_measures, cite(de_bsig_38_1_1)), duty(oversee_implementation, cite(de_bsig_38_1_1)), duty(attend_regular_training, cite(de_bsig_38_3_1))], Citations),
    length(Citations, 3).
test(management_federal_administration_does_not_apply) :-
    bsig_risk_and_reporting_duties_profile_for(management_federal_administration_near_miss, Profile),
    management_duties(Profile, does_not_apply, [], _).
test(liability_under_company_law) :-
    bsig_risk_and_reporting_duties_profile_for(liability_company_law, Profile),
    management_liability(Profile, liable_under_company_law_rules, [cite(de_bsig_38_2_1), cite(de_bsig_38_2_2)]).
test(liability_under_this_act) :-
    bsig_risk_and_reporting_duties_profile_for(liability_this_act, Profile),
    management_liability(Profile, liable_under_this_act, _).
test(liability_no_breach_near_miss) :-
    bsig_risk_and_reporting_duties_profile_for(liability_no_breach_near_miss, Profile),
    management_liability(Profile, no_liability_under_section_38, _).
test(liability_unsure_fault_goes_to_a_lawyer) :-
    bsig_risk_and_reporting_duties_profile_for(liability_unsure_fault, Profile),
    management_liability(Profile, needs_legal_review(open_textured(damage_culpably_caused, cite(de_bsig_38_2_1)), [inputs_relied_on([management_duty_breached - true, damage_culpably_caused - unsure, company_law_contains_liability_rule - true])]), []).
test(input_well_formed_profile_has_no_problem) :-
    bsig_risk_and_reporting_duties_profile_for(reporting_all_six_steps, Profile),
    bsig_risk_and_reporting_duties_input_problems(Profile, []).
test(input_unknown_key_is_reported) :-
    bsig_risk_and_reporting_duties_profile_for(input_unknown_key, Profile),
    bsig_risk_and_reporting_duties_input_problems(Profile, [unknown_key(colour)]),
    bsig_risk_and_reporting_duties_assess(input_unknown_key, bsig_risk_and_reporting_duties_verdict(input_problems([unknown_key(colour)]), [])).
test(input_wrong_type_is_reported) :-
    bsig_risk_and_reporting_duties_profile_for(input_wrong_type, Profile),
    bsig_risk_and_reporting_duties_input_problems(Profile, [wrong_type(entity_class)]),
    management_duties(Profile, input_problems([wrong_type(entity_class)]), [], []).
test(input_not_a_list) :-
    bsig_risk_and_reporting_duties_input_problems(nothing, [wrong_type(profile)]).
test(checklist_rows_carry_their_citations) :-
    bsig_risk_and_reporting_duties_profile_for(risk_important_entity_applies, Profile),
    bsig_risk_and_reporting_duties_decision_resolvable(Profile),
    bsig_risk_and_reporting_duties_checklist(Profile, Items),
    length(Items, 8),
    Items = [item(risk_management_measures_duty, applies, [cite(de_bsig_30_1_1)|_])|_].
test(checklist_one_solution) :-
    bsig_risk_and_reporting_duties_profile_for(cyber_threat_duty, Profile),
    findall(Items, bsig_risk_and_reporting_duties_checklist(Profile, Items), AllItems),
    length(AllItems, 1).
test(facade_decides_directly) :-
    bsig_risk_and_reporting_duties_profile_for(risk_neither_near_miss, Profile),
    decide_bsig_risk_and_reporting_duties(Profile, bsig_risk_and_reporting_duties_verdict(does_not_apply, _)).

test(risk_neither_lists_no_measure, fail) :-
    bsig_risk_and_reporting_duties_profile_for(risk_neither_near_miss, Profile),
    risk_management_measures_duty(Profile, _, Basis, _),
    member(measure(proportionality_factors, _), Basis).
test(risk_neither_near_miss_is_not_applies, fail) :-
    bsig_risk_and_reporting_duties_assess(risk_neither_near_miss, bsig_risk_and_reporting_duties_verdict(applies, _)).
test(critical_facility_non_operator_lists_no_measure, fail) :-
    bsig_risk_and_reporting_duties_profile_for(critical_facility_non_operator_near_miss, Profile),
    critical_facility_operator_duties(Profile, _, Basis, _),
    member(measure(state_of_the_art, _), Basis).
test(critical_facility_non_operator_is_not_applies, fail) :-
    bsig_risk_and_reporting_duties_profile_for(critical_facility_non_operator_near_miss, Profile),
    critical_facility_operator_duties(Profile, applies, _, _).
test(incident_present_outside_fact_is_not_named_absent, fail) :-
    bsig_risk_and_reporting_duties_profile_for(incident_regulation_referral, Profile),
    incident_significance(Profile, needs_legal_review(_, [resolution(_, not_attempted), inputs_relied_on(Pairs)]), [], []),
    member(significant_incident_defined_by_regulation_under_section_56_absatz_5 - absent, Pairs).
test(incident_referral_context_has_no_provenance_element, fail) :-
    bsig_risk_and_reporting_duties_profile_for(incident_unsure_letter_a, Profile),
    incident_significance(Profile, needs_legal_review(_, Context), [], []),
    member(provenance(_, _), Context).
test(incident_not_significant_near_miss_is_not_significant, fail) :-
    bsig_risk_and_reporting_duties_profile_for(incident_not_significant_near_miss, Profile),
    incident_significance(Profile, significant, _, _).
test(reporting_channel_not_established_has_no_steps, fail) :-
    bsig_risk_and_reporting_duties_profile_for(reporting_channel_not_established_near_miss, Profile),
    incident_reporting_steps(Profile, steps(_), _).
test(timeliness_early_report_at_twenty_four_is_not_late, fail) :-
    bsig_risk_and_reporting_duties_profile_for(timeliness_both_reports_prompt, Profile),
    reporting_step_timeliness(Profile, early_initial_report, 24, late(_), _).
test(timeliness_incident_report_delayed_is_not_on_time, fail) :-
    bsig_risk_and_reporting_duties_profile_for(timeliness_incident_report_delayed, Profile),
    reporting_step_timeliness(Profile, incident_report, 72, on_time, _).
test(deadline_the_day_after_is_not_met_only, fail) :-
    bsig_risk_and_reporting_duties_profile_for(final_report_dates, Profile),
    final_report_deadline_met(Profile, date(2027, 1, 31), date(2027, 3, 1), met, _).
test(deadline_end_day_is_not_not_met, fail) :-
    bsig_risk_and_reporting_duties_profile_for(final_report_dates, Profile),
    final_report_deadline_met(Profile, date(2027, 1, 31), date(2027, 2, 28), not_met, _).
test(recipient_no_order_is_not_must_inform, fail) :-
    bsig_risk_and_reporting_duties_profile_for(recipient_no_order_near_miss, Profile),
    incident_recipient_information_duty(Profile, must_inform_recipients_without_undue_delay, _, _).
test(cyber_threat_interests_do_not_prevail_is_not_a_duty, fail) :-
    bsig_risk_and_reporting_duties_profile_for(cyber_threat_interests_do_not_prevail_near_miss, Profile),
    cyber_threat_information_duty(Profile, must_inform_recipients_and_bundesamt, _, _).
test(management_federal_administration_is_not_applies, fail) :-
    bsig_risk_and_reporting_duties_profile_for(management_federal_administration_near_miss, Profile),
    management_duties(Profile, applies, _, _).
test(liability_no_breach_is_not_liable, fail) :-
    bsig_risk_and_reporting_duties_profile_for(liability_no_breach_near_miss, Profile),
    management_liability(Profile, liable_under_this_act, _).

cp_test_names([every_subject_has_one_facade_verdict, risk_important_entity_applies, risk_important_entity_lists_the_measures, risk_measures_list_names_every_item_in_order, risk_named_type_has_priority, risk_neither_near_miss_does_not_apply, risk_class_missing_is_named, risk_one_solution, critical_facility_operator_applies, critical_facility_list_names_every_item_in_order, critical_facility_non_operator_does_not_apply, incident_significant_with_outside_fact_basis, incident_url_evidence_is_copied_into_the_basis, incident_document_evidence_is_copied_into_the_basis, incident_absent_outside_fact_is_named_absent_in_pairs, incident_referral_context_carries_no_provenance, incident_not_significant_near_miss, incident_regulation_referral, incident_unsure_letter_a_goes_to_a_lawyer, reporting_three_steps, reporting_channel_not_established_near_miss, reporting_all_six_steps, reporting_critical_facility_unsure_goes_to_a_lawyer, reporting_one_solution, timeliness_early_report_at_twenty_four_hours_on_time, timeliness_early_report_at_twenty_five_hours_late, timeliness_incident_report_at_seventy_two_on_time, timeliness_incident_report_at_seventy_three_late, timeliness_incident_report_delayed_within_hours, timeliness_incident_report_delayed_over_hours_is_hour_limit, timeliness_bad_hours_argument, period_end_short_month, period_end_leap_year, period_end_same_day_number, period_end_year_ten_thousand, period_end_not_a_real_day, deadline_met_on_the_end_day, deadline_not_met_the_day_after, recipient_ordered_significant_must_inform, recipient_no_order_near_miss_no_duty, cyber_threat_duty_applies, cyber_threat_interests_do_not_prevail_no_duty, management_duties_apply, management_federal_administration_does_not_apply, liability_under_company_law, liability_under_this_act, liability_no_breach_near_miss, liability_unsure_fault_goes_to_a_lawyer, input_well_formed_profile_has_no_problem, input_unknown_key_is_reported, input_wrong_type_is_reported, input_not_a_list, checklist_rows_carry_their_citations, checklist_one_solution, facade_decides_directly]).
cp_test_fail_names([risk_neither_lists_no_measure, risk_neither_near_miss_is_not_applies, critical_facility_non_operator_lists_no_measure, critical_facility_non_operator_is_not_applies, incident_present_outside_fact_is_not_named_absent, incident_referral_context_has_no_provenance_element, incident_not_significant_near_miss_is_not_significant, reporting_channel_not_established_has_no_steps, timeliness_early_report_at_twenty_four_is_not_late, timeliness_incident_report_delayed_is_not_on_time, deadline_the_day_after_is_not_met_only, deadline_end_day_is_not_not_met, recipient_no_order_is_not_must_inform, cyber_threat_interests_do_not_prevail_is_not_a_duty, management_federal_administration_is_not_applies, liability_no_breach_is_not_liable]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
