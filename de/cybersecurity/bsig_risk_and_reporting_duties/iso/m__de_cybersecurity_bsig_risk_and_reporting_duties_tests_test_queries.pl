% SPDX-License-Identifier: EUPL-1.2
:- module(m__de_cybersecurity_bsig_risk_and_reporting_duties_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_queries, [bsig_risk_and_reporting_duties_profile_keys/1, bsig_risk_and_reporting_duties_what_if/4]).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_kernel, [bsig_risk_and_reporting_duties_input_problems/2]).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_bsig_risk_and_reporting_duties, [risk_management_measures_duty/4, incident_reporting_steps/3, reporting_step_timeliness/5, final_report_period_end/4, final_report_deadline_met/5]).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_bsig_risk_and_reporting_duties, [bsig_risk_and_reporting_duties_checklist/2]).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_fixtures, [bsig_risk_and_reporting_duties_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    bsig_risk_and_reporting_duties_profile_keys(ProfileKeys),
    ProfileKeys == [entity_class, einrichtungsart_named_in_section_30_absatz_3, entity_of_the_federal_administration, event_is_security_incident, reporting_channel_established, bundesamt_ordered_recipient_information, severe_operational_disruption_or_financial_loss, considerable_damage_to_other_persons, bundesamt_requested_interim_report, incident_ongoing_at_final_report_due, operator_of_critical_facility, incident_affects_or_could_affect_operated_critical_facility, early_initial_report_without_undue_delay, incident_report_without_undue_delay, entity_in_a_sector_named_in_section_35_absatz_2, significant_cyber_threat, recipient_interests_prevail, management_duty_breached, damage_culpably_caused, company_law_contains_liability_rule, significant_incident_defined_by_regulation_under_section_56_absatz_5].
test(profile_keys_are_twenty_one) :-
    bsig_risk_and_reporting_duties_profile_keys(ProfileKeys),
    length(ProfileKeys, 21).
test(input_check_is_re_exported) :-
    bsig_risk_and_reporting_duties_input_problems([attribute(colour, red)], Problems),
    Problems == [unknown_key(colour)].
test(eligibility_query_answers_once) :-
    bsig_risk_and_reporting_duties_profile_for(risk_important_entity_applies, Profile),
    findall(Result, risk_management_measures_duty(Profile, Result, _, _), Results),
    Results == [applies].
test(justification_checklist_rows) :-
    bsig_risk_and_reporting_duties_profile_for(risk_important_entity_applies, Profile),
    bsig_risk_and_reporting_duties_checklist(Profile, Items),
    length(Items, 8),
    Items = [item(risk_management_measures_duty, applies, [cite(de_bsig_30_1_1)|_])|_].
test(justification_status_rows_carry_no_citation) :-
    bsig_risk_and_reporting_duties_profile_for(risk_important_entity_applies, Profile),
    bsig_risk_and_reporting_duties_checklist(Profile, Items),
    member(item(critical_facility_operator_duties, indeterminate([operator_of_critical_facility]), Citations), Items),
    Citations == [].
test(compliance_check_report_in_time) :-
    bsig_risk_and_reporting_duties_profile_for(timeliness_both_reports_prompt, Profile),
    reporting_step_timeliness(Profile, incident_report, 72, on_time, [cite(de_bsig_32_1_1_nr_2)]).
test(compliance_check_report_late) :-
    bsig_risk_and_reporting_duties_profile_for(timeliness_both_reports_prompt, Profile),
    reporting_step_timeliness(Profile, incident_report, 73, late(hour_limit), _).
test(obligation_surfacing_lists_the_reports) :-
    bsig_risk_and_reporting_duties_profile_for(reporting_all_six_steps, Profile),
    incident_reporting_steps(Profile, steps(StepList), _),
    findall(ReportStep, member(step_due(ReportStep, _, _), StepList), ReportSteps),
    ReportSteps == [early_initial_report, incident_report, interim_report, progress_report, final_report_after_handling, critical_facility_information].
test(deadline_end_day) :-
    final_report_period_end([], date(2028, 1, 31), ends(date(2028, 2, 29)), [cite(de_bsig_32_1_1_nr_4), cite(de_bsig_32_2_1)]).
test(deadline_missed_consequence) :-
    final_report_deadline_met([], date(2028, 1, 31), date(2028, 3, 1), not_met, _).
test(what_if_changes_the_verdict) :-
    bsig_risk_and_reporting_duties_profile_for(risk_neither_near_miss, Profile),
    bsig_risk_and_reporting_duties_what_if(Profile, entity_class, wichtige_einrichtung, applies).
test(what_if_removes_duplicates_of_the_key) :-
    bsig_risk_and_reporting_duties_what_if([attribute(entity_class, neither), attribute(entity_class, neither)], entity_class, wichtige_einrichtung, indeterminate([einrichtungsart_named_in_section_30_absatz_3])).

test(what_if_does_not_keep_the_old_verdict, fail) :-
    bsig_risk_and_reporting_duties_profile_for(risk_neither_near_miss, Profile),
    bsig_risk_and_reporting_duties_what_if(Profile, entity_class, wichtige_einrichtung, does_not_apply).

cp_test_names([profile_keys_are_the_contract_keys, profile_keys_are_twenty_one, input_check_is_re_exported, eligibility_query_answers_once, justification_checklist_rows, justification_status_rows_carry_no_citation, compliance_check_report_in_time, compliance_check_report_late, obligation_surfacing_lists_the_reports, deadline_end_day, deadline_missed_consequence, what_if_changes_the_verdict, what_if_removes_duplicates_of_the_key]).
cp_test_fail_names([what_if_does_not_keep_the_old_verdict]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
