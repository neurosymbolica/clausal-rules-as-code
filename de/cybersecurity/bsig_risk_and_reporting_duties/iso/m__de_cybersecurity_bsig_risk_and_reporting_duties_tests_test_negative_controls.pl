% SPDX-License-Identifier: EUPL-1.2
:- module(m__de_cybersecurity_bsig_risk_and_reporting_duties_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_bsig_risk_and_reporting_duties, [bsig_risk_and_reporting_duties_status/2, bsig_risk_and_reporting_duties_status_values/1, risk_management_measures_duty/4, critical_facility_operator_duties/4, incident_significance/4, incident_reporting_steps/3, reporting_step_timeliness/5, final_report_deadline_met/5, incident_recipient_information_duty/4, cyber_threat_information_duty/4, management_duties/4, management_liability/3]).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_fixtures, [bsig_risk_and_reporting_duties_profile_for/2]).

test(the_status_table_has_a_near_miss_atom) :-
    bsig_risk_and_reporting_duties_status_values(StatusValues),
    StatusValues = [_, _|_],
    member(applies, StatusValues),
    member(does_not_apply, StatusValues).
test(the_baseline_profile_yields_exactly_one_status) :-
    bsig_risk_and_reporting_duties_profile_for(todo_baseline_subject, Profile),
    findall(Status, bsig_risk_and_reporting_duties_status(Profile, Status), [_]).
test(risk_route_applies) :-
    bsig_risk_and_reporting_duties_profile_for(risk_important_entity_applies, Profile),
    risk_management_measures_duty(Profile, applies, _, _).
test(risk_route_near_miss_does_not_apply) :-
    bsig_risk_and_reporting_duties_profile_for(risk_neither_near_miss, Profile),
    risk_management_measures_duty(Profile, does_not_apply, [], _).
test(priority_route_positive) :-
    bsig_risk_and_reporting_duties_profile_for(risk_named_type_has_priority, Profile),
    risk_management_measures_duty(Profile, applies_with_priority_of_commission_implementing_act, _, _).
test(priority_route_near_miss_applies) :-
    risk_management_measures_duty([attribute(entity_class, besonders_wichtige_einrichtung), attribute(einrichtungsart_named_in_section_30_absatz_3, false)], applies, _, _).
test(critical_route_applies) :-
    bsig_risk_and_reporting_duties_profile_for(critical_facility_operator, Profile),
    critical_facility_operator_duties(Profile, applies, _, _).
test(critical_route_near_miss_does_not_apply) :-
    bsig_risk_and_reporting_duties_profile_for(critical_facility_non_operator_near_miss, Profile),
    critical_facility_operator_duties(Profile, does_not_apply, [], _).
test(significance_route_significant) :-
    bsig_risk_and_reporting_duties_profile_for(incident_significant, Profile),
    incident_significance(Profile, significant, _, _).
test(significance_route_near_miss_not_significant) :-
    bsig_risk_and_reporting_duties_profile_for(incident_not_significant_near_miss, Profile),
    incident_significance(Profile, not_significant, _, _).
test(regulation_route_referral) :-
    bsig_risk_and_reporting_duties_profile_for(incident_regulation_referral, Profile),
    incident_significance(Profile, needs_legal_review(cross_reference_unresolved(_, _), _), [], []).
test(regulation_route_near_miss_attested_false_is_significant) :-
    incident_significance([attribute(event_is_security_incident, true), attribute(severe_operational_disruption_or_financial_loss, true), attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, time, reason, none)))], significant, _, _).
test(reporting_route_steps) :-
    bsig_risk_and_reporting_duties_profile_for(reporting_three_steps, Profile),
    incident_reporting_steps(Profile, steps([_, _, _]), _).
test(reporting_route_near_miss_no_duty) :-
    bsig_risk_and_reporting_duties_profile_for(reporting_channel_not_established_near_miss, Profile),
    incident_reporting_steps(Profile, no_reporting_duty, _).
test(progress_route_positive) :-
    bsig_risk_and_reporting_duties_profile_for(reporting_all_six_steps, Profile),
    incident_reporting_steps(Profile, steps(StepList), _),
    member(step_due(progress_report, at_final_report_due, cite(de_bsig_32_2_1)), StepList).
test(hour_route_at_the_limit_on_time) :-
    bsig_risk_and_reporting_duties_profile_for(timeliness_both_reports_prompt, Profile),
    reporting_step_timeliness(Profile, early_initial_report, 24, on_time, _).
test(hour_route_one_hour_over_is_late) :-
    bsig_risk_and_reporting_duties_profile_for(timeliness_both_reports_prompt, Profile),
    reporting_step_timeliness(Profile, early_initial_report, 25, late(hour_limit), _).
test(undue_delay_route_prompt_on_time) :-
    bsig_risk_and_reporting_duties_profile_for(timeliness_both_reports_prompt, Profile),
    reporting_step_timeliness(Profile, incident_report, 10, on_time, _).
test(undue_delay_route_delayed_is_late) :-
    bsig_risk_and_reporting_duties_profile_for(timeliness_incident_report_delayed, Profile),
    reporting_step_timeliness(Profile, incident_report, 10, late(without_undue_delay), _).
test(month_route_end_day_met) :-
    final_report_deadline_met([], date(2027, 1, 31), date(2027, 2, 28), met, _).
test(month_route_next_day_not_met) :-
    final_report_deadline_met([], date(2027, 1, 31), date(2027, 3, 1), not_met, _).
test(recipient_route_must_inform) :-
    bsig_risk_and_reporting_duties_profile_for(recipient_ordered_significant, Profile),
    incident_recipient_information_duty(Profile, must_inform_recipients_without_undue_delay, _, _).
test(recipient_route_near_miss_no_duty) :-
    bsig_risk_and_reporting_duties_profile_for(recipient_no_order_near_miss, Profile),
    incident_recipient_information_duty(Profile, no_duty, [], _).
test(cyber_route_must_inform) :-
    bsig_risk_and_reporting_duties_profile_for(cyber_threat_duty, Profile),
    cyber_threat_information_duty(Profile, must_inform_recipients_and_bundesamt, _, _).
test(cyber_route_near_miss_no_duty) :-
    bsig_risk_and_reporting_duties_profile_for(cyber_threat_interests_do_not_prevail_near_miss, Profile),
    cyber_threat_information_duty(Profile, no_duty, [], _).
test(management_route_applies) :-
    bsig_risk_and_reporting_duties_profile_for(management_duties_apply, Profile),
    management_duties(Profile, applies, _, _).
test(management_route_near_miss_does_not_apply) :-
    bsig_risk_and_reporting_duties_profile_for(management_federal_administration_near_miss, Profile),
    management_duties(Profile, does_not_apply, [], _).
test(liability_route_company_law) :-
    bsig_risk_and_reporting_duties_profile_for(liability_company_law, Profile),
    management_liability(Profile, liable_under_company_law_rules, _).
test(liability_route_this_act) :-
    bsig_risk_and_reporting_duties_profile_for(liability_this_act, Profile),
    management_liability(Profile, liable_under_this_act, _).
test(liability_route_near_miss_no_liability) :-
    bsig_risk_and_reporting_duties_profile_for(liability_no_breach_near_miss, Profile),
    management_liability(Profile, no_liability_under_section_38, _).
test(input_route_unknown_key) :-
    bsig_risk_and_reporting_duties_profile_for(input_unknown_key, Profile),
    risk_management_measures_duty(Profile, input_problems([unknown_key(colour)]), [], []).
test(input_route_wrong_type) :-
    bsig_risk_and_reporting_duties_profile_for(input_wrong_type, Profile),
    risk_management_measures_duty(Profile, input_problems([wrong_type(entity_class)]), [], []).
test(input_route_near_miss_empty_profile_is_indeterminate) :-
    risk_management_measures_duty([], indeterminate([entity_class]), [], []).

test(the_baseline_profile_yields_no_other_table_status, fail) :-
    bsig_risk_and_reporting_duties_profile_for(todo_baseline_subject, Profile),
    findall(Status, bsig_risk_and_reporting_duties_status(Profile, Status), [BaselineStatus]),
    bsig_risk_and_reporting_duties_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    bsig_risk_and_reporting_duties_status(Profile, Other).
test(risk_route_near_miss_is_not_applies, fail) :-
    bsig_risk_and_reporting_duties_profile_for(risk_neither_near_miss, Profile),
    risk_management_measures_duty(Profile, applies, _, _).
test(priority_route_near_miss_has_no_priority, fail) :-
    risk_management_measures_duty([attribute(entity_class, besonders_wichtige_einrichtung), attribute(einrichtungsart_named_in_section_30_absatz_3, false)], applies_with_priority_of_commission_implementing_act, _, _).
test(critical_route_near_miss_is_not_applies, fail) :-
    bsig_risk_and_reporting_duties_profile_for(critical_facility_non_operator_near_miss, Profile),
    critical_facility_operator_duties(Profile, applies, _, _).
test(significance_route_near_miss_is_not_significant_verdict, fail) :-
    bsig_risk_and_reporting_duties_profile_for(incident_not_significant_near_miss, Profile),
    incident_significance(Profile, significant, _, _).
test(regulation_route_attested_true_is_not_significant_verdict, fail) :-
    bsig_risk_and_reporting_duties_profile_for(incident_regulation_referral, Profile),
    incident_significance(Profile, significant, _, _).
test(reporting_route_near_miss_has_no_steps, fail) :-
    bsig_risk_and_reporting_duties_profile_for(reporting_channel_not_established_near_miss, Profile),
    incident_reporting_steps(Profile, steps(_), _).
test(progress_route_has_no_plain_final_report, fail) :-
    bsig_risk_and_reporting_duties_profile_for(reporting_all_six_steps, Profile),
    incident_reporting_steps(Profile, steps(StepList), _),
    member(step_due(final_report, _, _), StepList).
test(hour_route_one_hour_over_is_not_on_time, fail) :-
    bsig_risk_and_reporting_duties_profile_for(timeliness_both_reports_prompt, Profile),
    reporting_step_timeliness(Profile, early_initial_report, 25, on_time, _).
test(undue_delay_route_delayed_is_not_on_time, fail) :-
    bsig_risk_and_reporting_duties_profile_for(timeliness_incident_report_delayed, Profile),
    reporting_step_timeliness(Profile, incident_report, 10, on_time, _).
test(month_route_next_day_is_not_met_verdict, fail) :-
    final_report_deadline_met([], date(2027, 1, 31), date(2027, 3, 1), met, _).
test(recipient_route_near_miss_is_not_must_inform, fail) :-
    bsig_risk_and_reporting_duties_profile_for(recipient_no_order_near_miss, Profile),
    incident_recipient_information_duty(Profile, must_inform_recipients_without_undue_delay, _, _).
test(cyber_route_near_miss_is_not_must_inform, fail) :-
    bsig_risk_and_reporting_duties_profile_for(cyber_threat_interests_do_not_prevail_near_miss, Profile),
    cyber_threat_information_duty(Profile, must_inform_recipients_and_bundesamt, _, _).
test(management_route_near_miss_is_not_applies, fail) :-
    bsig_risk_and_reporting_duties_profile_for(management_federal_administration_near_miss, Profile),
    management_duties(Profile, applies, _, _).
test(liability_route_this_act_is_not_company_law, fail) :-
    bsig_risk_and_reporting_duties_profile_for(liability_this_act, Profile),
    management_liability(Profile, liable_under_company_law_rules, _).
test(liability_route_near_miss_is_not_liable, fail) :-
    bsig_risk_and_reporting_duties_profile_for(liability_no_breach_near_miss, Profile),
    management_liability(Profile, liable_under_this_act, _).
test(input_route_near_miss_has_no_problems, fail) :-
    risk_management_measures_duty([], input_problems(_), _, _).

cp_test_names([the_status_table_has_a_near_miss_atom, the_baseline_profile_yields_exactly_one_status, risk_route_applies, risk_route_near_miss_does_not_apply, priority_route_positive, priority_route_near_miss_applies, critical_route_applies, critical_route_near_miss_does_not_apply, significance_route_significant, significance_route_near_miss_not_significant, regulation_route_referral, regulation_route_near_miss_attested_false_is_significant, reporting_route_steps, reporting_route_near_miss_no_duty, progress_route_positive, hour_route_at_the_limit_on_time, hour_route_one_hour_over_is_late, undue_delay_route_prompt_on_time, undue_delay_route_delayed_is_late, month_route_end_day_met, month_route_next_day_not_met, recipient_route_must_inform, recipient_route_near_miss_no_duty, cyber_route_must_inform, cyber_route_near_miss_no_duty, management_route_applies, management_route_near_miss_does_not_apply, liability_route_company_law, liability_route_this_act, liability_route_near_miss_no_liability, input_route_unknown_key, input_route_wrong_type, input_route_near_miss_empty_profile_is_indeterminate]).
cp_test_fail_names([the_baseline_profile_yields_no_other_table_status, risk_route_near_miss_is_not_applies, priority_route_near_miss_has_no_priority, critical_route_near_miss_is_not_applies, significance_route_near_miss_is_not_significant_verdict, regulation_route_attested_true_is_not_significant_verdict, reporting_route_near_miss_has_no_steps, progress_route_has_no_plain_final_report, hour_route_one_hour_over_is_not_on_time, undue_delay_route_delayed_is_not_on_time, month_route_next_day_is_not_met_verdict, recipient_route_near_miss_is_not_must_inform, cyber_route_near_miss_is_not_must_inform, management_route_near_miss_is_not_applies, liability_route_this_act_is_not_company_law, liability_route_near_miss_is_not_liable, input_route_near_miss_has_no_problems]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
