% SPDX-License-Identifier: EUPL-1.2
:- module(m__de_cybersecurity_bsig_risk_and_reporting_duties_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_bsig_risk_and_reporting_duties, [bsig_risk_and_reporting_duties_status/2, bsig_risk_and_reporting_duties_status_values/1, risk_management_measures_duty/4, critical_facility_operator_duties/4, incident_significance/4, incident_reporting_steps/3, reporting_step_timeliness/5, final_report_period_end/4, final_report_deadline_met/5, incident_recipient_information_duty/4, cyber_threat_information_duty/4, management_duties/4, management_liability/3]).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_kernel, [bsig_risk_and_reporting_duties_input_problems/2]).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_fixtures, [bsig_risk_and_reporting_duties_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    bsig_risk_and_reporting_duties_profile_for(todo_baseline_subject, Profile),
    findall(Status, bsig_risk_and_reporting_duties_status(Profile, Status), [BaselineStatus]),
    bsig_risk_and_reporting_duties_status(Profile, BaselineStatus).
test(risk_applies_bound) :-
    bsig_risk_and_reporting_duties_profile_for(risk_important_entity_applies, Profile),
    risk_management_measures_duty(Profile, applies, _, _).
test(risk_priority_bound) :-
    bsig_risk_and_reporting_duties_profile_for(risk_named_type_has_priority, Profile),
    risk_management_measures_duty(Profile, applies_with_priority_of_commission_implementing_act, _, _).
test(critical_applies_bound) :-
    bsig_risk_and_reporting_duties_profile_for(critical_facility_operator, Profile),
    critical_facility_operator_duties(Profile, applies, _, _).
test(significance_bound) :-
    bsig_risk_and_reporting_duties_profile_for(incident_significant, Profile),
    incident_significance(Profile, significant, _, _).
test(reporting_no_duty_bound) :-
    bsig_risk_and_reporting_duties_profile_for(reporting_channel_not_established_near_miss, Profile),
    incident_reporting_steps(Profile, no_reporting_duty, _).
test(timeliness_on_time_bound) :-
    bsig_risk_and_reporting_duties_profile_for(timeliness_both_reports_prompt, Profile),
    reporting_step_timeliness(Profile, early_initial_report, 24, on_time, [cite(de_bsig_32_1_1_nr_1)]).
test(timeliness_late_bound) :-
    bsig_risk_and_reporting_duties_profile_for(timeliness_both_reports_prompt, Profile),
    reporting_step_timeliness(Profile, incident_report, 73, late(hour_limit), [cite(de_bsig_32_1_1_nr_2)]).
test(period_end_bound) :-
    final_report_period_end([], date(2027, 1, 31), ends(date(2027, 2, 28)), _).
test(deadline_met_bound) :-
    final_report_deadline_met([], date(2027, 1, 31), date(2027, 2, 28), met, _).
test(recipient_bound) :-
    bsig_risk_and_reporting_duties_profile_for(recipient_ordered_significant, Profile),
    incident_recipient_information_duty(Profile, must_inform_recipients_without_undue_delay, _, _).
test(cyber_bound) :-
    bsig_risk_and_reporting_duties_profile_for(cyber_threat_duty, Profile),
    cyber_threat_information_duty(Profile, must_inform_recipients_and_bundesamt, _, _).
test(management_bound) :-
    bsig_risk_and_reporting_duties_profile_for(management_duties_apply, Profile),
    management_duties(Profile, applies, _, _).
test(liability_bound) :-
    bsig_risk_and_reporting_duties_profile_for(liability_company_law, Profile),
    management_liability(Profile, liable_under_company_law_rules, _).
test(empty_profile_has_no_problem) :-
    bsig_risk_and_reporting_duties_input_problems([], Problems),
    Problems == [].
test(unbound_profile_is_not_an_attribute_list) :-
    risk_management_measures_duty(_, input_problems([wrong_type(profile)]), [], []).
test(partial_list_is_not_an_attribute_list) :-
    bsig_risk_and_reporting_duties_input_problems([attribute(entity_class, neither)|_], Problems),
    Problems == [wrong_type(profile)].
test(pair_element_is_not_an_attribute) :-
    bsig_risk_and_reporting_duties_input_problems([entity_class - neither], Problems),
    Problems == [wrong_type(profile)].
test(atom_profile_is_not_an_attribute_list) :-
    bsig_risk_and_reporting_duties_input_problems(nothing, Problems),
    Problems == [wrong_type(profile)].
test(unbound_value_is_wrong_type) :-
    bsig_risk_and_reporting_duties_input_problems([attribute(entity_class, _)], Problems),
    Problems == [wrong_type(entity_class)].
test(number_value_is_wrong_type) :-
    bsig_risk_and_reporting_duties_input_problems([attribute(operator_of_critical_facility, 1)], Problems),
    Problems == [wrong_type(operator_of_critical_facility)].
test(unsure_on_a_crisp_key_is_wrong_type) :-
    bsig_risk_and_reporting_duties_input_problems([attribute(reporting_channel_established, unsure)], Problems),
    Problems == [wrong_type(reporting_channel_established)].
test(unsure_on_a_judgement_key_is_fine) :-
    bsig_risk_and_reporting_duties_input_problems([attribute(damage_culpably_caused, unsure)], Problems),
    Problems == [].
test(duplicate_key_reads_no_value) :-
    bsig_risk_and_reporting_duties_input_problems([attribute(entity_class, bad), attribute(entity_class, worse)], Problems),
    Problems == [duplicate_key(entity_class)].
test(wrong_type_comes_before_unknown_key) :-
    bsig_risk_and_reporting_duties_input_problems([attribute(zebra, 1), attribute(entity_class, large)], Problems),
    Problems == [wrong_type(entity_class), unknown_key(zebra)].
test(unknown_key_named_once) :-
    bsig_risk_and_reporting_duties_input_problems([attribute(zebra, 1), attribute(zebra, 2)], Problems),
    Problems == [unknown_key(zebra)].
test(unbound_key_is_reported_as_given) :-
    bsig_risk_and_reporting_duties_input_problems([attribute(FreeKey, red)], Problems),
    Problems == [unknown_key(FreeKey)].
test(same_unbound_key_twice_is_one_key) :-
    bsig_risk_and_reporting_duties_input_problems([attribute(FreeKey, red), attribute(FreeKey, blue)], Problems),
    Problems == [unknown_key(FreeKey)].
test(integer_and_float_keys_are_two_keys) :-
    bsig_risk_and_reporting_duties_input_problems([attribute(7, red), attribute(7.0, blue)], Problems),
    Problems == [unknown_key(7), unknown_key(7.0)].
test(attestation_with_three_arguments_is_wrong_type) :-
    bsig_risk_and_reporting_duties_input_problems([attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(true, attestation(host, time, reason)))], Problems),
    Problems == [wrong_type(significant_incident_defined_by_regulation_under_section_56_absatz_5)].
test(attested_value_outside_boolean_is_wrong_type) :-
    bsig_risk_and_reporting_duties_input_problems([attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(unsure, attestation(host, time, reason, none)))], Problems),
    Problems == [wrong_type(significant_incident_defined_by_regulation_under_section_56_absatz_5)].
test(attestation_with_unbound_argument_is_wrong_type) :-
    bsig_risk_and_reporting_duties_input_problems([attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(true, attestation(_, time, reason, none)))], Problems),
    Problems == [wrong_type(significant_incident_defined_by_regulation_under_section_56_absatz_5)].
test(bare_boolean_outside_fact_is_wrong_type) :-
    bsig_risk_and_reporting_duties_input_problems([attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, true)], Problems),
    Problems == [wrong_type(significant_incident_defined_by_regulation_under_section_56_absatz_5)].
test(an_unread_key_is_still_checked) :-
    critical_facility_operator_duties([attribute(operator_of_critical_facility, true), attribute(company_law_contains_liability_rule, maybe)], input_problems([wrong_type(company_law_contains_liability_rule)]), [], []).
test(step_and_hours_at_fault) :-
    reporting_step_timeliness([], other_report, -1, input_problems([wrong_type(step), wrong_type(hours_elapsed)]), []).
test(profile_problems_come_before_argument_problems) :-
    reporting_step_timeliness(nothing, other_report, 5.0, input_problems([wrong_type(profile), wrong_type(step), wrong_type(hours_elapsed)]), []).
test(unbound_step_is_at_fault) :-
    reporting_step_timeliness([], _, 3, input_problems([wrong_type(step)]), []).
test(unbound_hours_are_at_fault) :-
    reporting_step_timeliness([], incident_report, _, input_problems([wrong_type(hours_elapsed)]), []).
test(atom_hours_are_at_fault) :-
    reporting_step_timeliness([], incident_report, true, input_problems([wrong_type(hours_elapsed)]), []).
test(zero_hours_are_allowed) :-
    reporting_step_timeliness([attribute(incident_report_without_undue_delay, true)], incident_report, 0, on_time, _).
test(float_year_is_not_a_date) :-
    final_report_period_end([], date(2027.0, 1, 1), input_problems([wrong_type(incident_report_date)]), []).
test(year_ten_thousand_is_not_an_input_date) :-
    final_report_period_end([], date(10000, 1, 1), input_problems([wrong_type(incident_report_date)]), []).
test(february_twenty_ninth_of_a_common_year_is_not_a_date) :-
    final_report_period_end([], date(2027, 2, 29), input_problems([wrong_type(incident_report_date)]), []).
test(unbound_date_is_at_fault) :-
    final_report_period_end([], _, input_problems([wrong_type(incident_report_date)]), []).
test(both_dates_at_fault_in_order) :-
    final_report_deadline_met(nothing, date(2027, 2, 29), action, input_problems([wrong_type(profile), wrong_type(incident_report_date), wrong_type(action_date)]), []).

test(every_other_bound_status_is_rejected, fail) :-
    bsig_risk_and_reporting_duties_profile_for(todo_baseline_subject, Profile),
    findall(Status, bsig_risk_and_reporting_duties_status(Profile, Status), [BaselineStatus]),
    bsig_risk_and_reporting_duties_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    bsig_risk_and_reporting_duties_status(Profile, Other).
test(risk_applies_bound_wrong_verdict_rejected, fail) :-
    bsig_risk_and_reporting_duties_profile_for(risk_important_entity_applies, Profile),
    risk_management_measures_duty(Profile, does_not_apply, _, _).

cp_test_names([status_holds_with_the_verdict_bound, risk_applies_bound, risk_priority_bound, critical_applies_bound, significance_bound, reporting_no_duty_bound, timeliness_on_time_bound, timeliness_late_bound, period_end_bound, deadline_met_bound, recipient_bound, cyber_bound, management_bound, liability_bound, empty_profile_has_no_problem, unbound_profile_is_not_an_attribute_list, partial_list_is_not_an_attribute_list, pair_element_is_not_an_attribute, atom_profile_is_not_an_attribute_list, unbound_value_is_wrong_type, number_value_is_wrong_type, unsure_on_a_crisp_key_is_wrong_type, unsure_on_a_judgement_key_is_fine, duplicate_key_reads_no_value, wrong_type_comes_before_unknown_key, unknown_key_named_once, unbound_key_is_reported_as_given, same_unbound_key_twice_is_one_key, integer_and_float_keys_are_two_keys, attestation_with_three_arguments_is_wrong_type, attested_value_outside_boolean_is_wrong_type, attestation_with_unbound_argument_is_wrong_type, bare_boolean_outside_fact_is_wrong_type, an_unread_key_is_still_checked, step_and_hours_at_fault, profile_problems_come_before_argument_problems, unbound_step_is_at_fault, unbound_hours_are_at_fault, atom_hours_are_at_fault, zero_hours_are_allowed, float_year_is_not_a_date, year_ten_thousand_is_not_an_input_date, february_twenty_ninth_of_a_common_year_is_not_a_date, unbound_date_is_at_fault, both_dates_at_fault_in_order]).
cp_test_fail_names([every_other_bound_status_is_rejected, risk_applies_bound_wrong_verdict_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
