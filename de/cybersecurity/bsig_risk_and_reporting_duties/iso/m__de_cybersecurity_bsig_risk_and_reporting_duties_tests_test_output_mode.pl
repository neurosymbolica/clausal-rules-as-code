% SPDX-License-Identifier: EUPL-1.2
:- module(m__de_cybersecurity_bsig_risk_and_reporting_duties_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2, clausal_msort/2]).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_bsig_risk_and_reporting_duties, [decide_bsig_risk_and_reporting_duties/2, bsig_risk_and_reporting_duties_status/2, risk_management_measures_duty/4, critical_facility_operator_duties/4, incident_significance/4, incident_reporting_steps/3, reporting_step_timeliness/5, final_report_period_end/4, final_report_deadline_met/5, incident_recipient_information_duty/4, cyber_threat_information_duty/4, management_duties/4, management_liability/3]).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_fixtures, [bsig_risk_and_reporting_duties_profile_for/2]).

attested_false(attested(false, attestation(host, time, reason, none))).

test(the_baseline_profile_yields_exactly_one_status) :-
    bsig_risk_and_reporting_duties_profile_for(todo_baseline_subject, Profile),
    findall(Status, bsig_risk_and_reporting_duties_status(Profile, Status), Statuses),
    Statuses = [_].
test(the_verdict_carries_a_citation) :-
    bsig_risk_and_reporting_duties_profile_for(todo_baseline_subject, Profile),
    decide_bsig_risk_and_reporting_duties(Profile, bsig_risk_and_reporting_duties_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(risk_answer_read_out_whole) :-
    bsig_risk_and_reporting_duties_profile_for(risk_important_entity_applies, Profile),
    findall(Result - Basis, risk_management_measures_duty(Profile, Result, Basis, _), Answers),
    Answers = [applies - Basis],
    length(Basis, 14),
    last(Basis, measure(authentication_and_secured_communication, cite(de_bsig_30_2_2_nr_10))).
test(risk_citations_read_out_as_a_set) :-
    bsig_risk_and_reporting_duties_profile_for(risk_named_type_has_priority, Profile),
    risk_management_measures_duty(Profile, _, _, Citations),
    clausal_msort(Citations, Sorted),
    clausal_msort([cite(de_bsig_30_1_1), cite(de_bsig_30_1_2), cite(de_bsig_30_1_3), cite(de_bsig_30_2_1), cite(de_bsig_30_2_2), cite(de_bsig_30_2_2_nr_1), cite(de_bsig_30_2_2_nr_2), cite(de_bsig_30_2_2_nr_3), cite(de_bsig_30_2_2_nr_4), cite(de_bsig_30_2_2_nr_5), cite(de_bsig_30_2_2_nr_6), cite(de_bsig_30_2_2_nr_7), cite(de_bsig_30_2_2_nr_8), cite(de_bsig_30_2_2_nr_9), cite(de_bsig_30_2_2_nr_10), cite(de_bsig_30_3_1)], Expected),
    Sorted == Expected.
test(critical_basis_names_in_order) :-
    bsig_risk_and_reporting_duties_profile_for(critical_facility_operator, Profile),
    critical_facility_operator_duties(Profile, applies, Basis, _),
    findall(MeasureName, member(measure(MeasureName, _), Basis), MeasureNames),
    MeasureNames == [further_measures_count_as_proportionate, use_of_systems_for_attack_detection, continuous_and_automatic_capture_and_evaluation, identifying_and_avoiding_threats_and_remedying_disruptions, state_of_the_art, effort_not_disproportionate].
test(significance_not_significant_keeps_the_outside_fact) :-
    bsig_risk_and_reporting_duties_profile_for(incident_not_significant_near_miss, Profile),
    attested_false(Attested),
    findall(Result - Basis, incident_significance(Profile, Result, Basis, _), Answers),
    Answers == [not_significant - [outside_fact(significant_incident_defined_by_regulation_under_section_56_absatz_5, Attested)]].
test(significance_regulation_referral_read_out) :-
    bsig_risk_and_reporting_duties_profile_for(incident_regulation_referral, Profile),
    findall(Result, incident_significance(Profile, Result, [], []), Results),
    Results == [needs_legal_review(cross_reference_unresolved(cite(de_bsig_2_nr_11_schlussteil), cite(bsig_section_56_absatz_5_regulation_definition_statement)), [resolution(cite(bsig_section_56_absatz_5_regulation_definition_statement), not_attempted), inputs_relied_on([event_is_security_incident - true, severe_operational_disruption_or_financial_loss - true, significant_incident_defined_by_regulation_under_section_56_absatz_5 - true])])].
test(significance_unsure_letter_a_read_out) :-
    bsig_risk_and_reporting_duties_profile_for(incident_unsure_letter_a, Profile),
    incident_significance(Profile, Result, Basis, Citations),
    Result == needs_legal_review(open_textured(severe_operational_disruption_or_financial_loss, cite(de_bsig_2_nr_11_a)), [inputs_relied_on([event_is_security_incident - true, severe_operational_disruption_or_financial_loss - unsure, considerable_damage_to_other_persons - false, significant_incident_defined_by_regulation_under_section_56_absatz_5 - false])]),
    Basis == [],
    Citations == [].
test(reporting_all_six_steps_read_out) :-
    bsig_risk_and_reporting_duties_profile_for(reporting_all_six_steps, Profile),
    findall(Result, incident_reporting_steps(Profile, Result, _), Results),
    Results == [steps([step_due(early_initial_report, hours_after_awareness(24), cite(de_bsig_32_1_1_nr_1)), step_due(incident_report, hours_after_awareness(72), cite(de_bsig_32_1_1_nr_2)), step_due(interim_report, on_request_of_bundesamt, cite(de_bsig_32_1_1_nr_3)), step_due(progress_report, at_final_report_due, cite(de_bsig_32_2_1)), step_due(final_report_after_handling, after_final_handling_no_period_stated, cite(de_bsig_32_2_2)), step_due(critical_facility_information, with_the_reports, cite(de_bsig_32_3_1))])].
test(reporting_three_steps_read_out) :-
    bsig_risk_and_reporting_duties_profile_for(reporting_three_steps, Profile),
    incident_reporting_steps(Profile, Result, Citations),
    Result == steps([step_due(early_initial_report, hours_after_awareness(24), cite(de_bsig_32_1_1_nr_1)), step_due(incident_report, hours_after_awareness(72), cite(de_bsig_32_1_1_nr_2)), step_due(final_report, months_after_incident_report(1), cite(de_bsig_32_1_1_nr_4))]),
    length(Citations, 14).
test(reporting_critical_facility_unsure_read_out) :-
    bsig_risk_and_reporting_duties_profile_for(reporting_critical_facility_unsure, Profile),
    incident_reporting_steps(Profile, Result, Citations),
    Result == needs_legal_review(open_textured(incident_affects_or_could_affect_operated_critical_facility, cite(de_bsig_32_3_1)), [inputs_relied_on([entity_class - wichtige_einrichtung, event_is_security_incident - true, reporting_channel_established - true, severe_operational_disruption_or_financial_loss - true, bundesamt_requested_interim_report - false, incident_ongoing_at_final_report_due - false, operator_of_critical_facility - true, incident_affects_or_could_affect_operated_critical_facility - unsure, significant_incident_defined_by_regulation_under_section_56_absatz_5 - false])]),
    Citations == [].
test(timeliness_results_read_out) :-
    bsig_risk_and_reporting_duties_profile_for(timeliness_incident_report_delayed, Profile),
    findall(Hours - Result, (member(Hours, [10, 72, 73]), reporting_step_timeliness(Profile, incident_report, Hours, Result, _)), Answers),
    Answers == [10 - late(without_undue_delay), 72 - late(without_undue_delay), 73 - late(hour_limit)].
test(period_end_table_read_out) :-
    findall(StartDate, period_end_case(StartDate, _), StartDates),
    findall(StartDate, period_end_matches(StartDate), MatchedDates),
    MatchedDates == StartDates.
test(deadline_results_read_out) :-
    findall(ActionDate - Result, (member(ActionDate, [date(2027, 2, 1), date(2027, 2, 28), date(2027, 3, 1)]), final_report_deadline_met([], date(2027, 1, 31), ActionDate, Result, _)), Answers),
    Answers == [date(2027, 2, 1) - met, date(2027, 2, 28) - met, date(2027, 3, 1) - not_met].
test(recipient_basis_read_out) :-
    bsig_risk_and_reporting_duties_profile_for(recipient_ordered_significant, Profile),
    attested_false(Attested),
    findall(Result - Basis, incident_recipient_information_duty(Profile, Result, Basis, _), Answers),
    Answers == [must_inform_recipients_without_undue_delay - [outside_fact(significant_incident_defined_by_regulation_under_section_56_absatz_5, Attested), permitted_way(publication_on_the_entity_website, cite(de_bsig_35_1_3))]].
test(cyber_basis_read_out) :-
    bsig_risk_and_reporting_duties_profile_for(cyber_threat_duty, Profile),
    cyber_threat_information_duty(Profile, Result, Basis, Citations),
    Result == must_inform_recipients_and_bundesamt,
    Basis == [duty(communicate_measures_to_recipients_and_bundesamt, cite(de_bsig_35_2_1)), duty(inform_recipients_of_the_threat, cite(de_bsig_35_2_2))],
    length(Citations, 5).
test(management_basis_read_out) :-
    bsig_risk_and_reporting_duties_profile_for(management_duties_apply, Profile),
    management_duties(Profile, Result, Basis, _),
    Result == applies,
    Basis == [duty(implement_risk_management_measures, cite(de_bsig_38_1_1)), duty(oversee_implementation, cite(de_bsig_38_1_1)), duty(attend_regular_training, cite(de_bsig_38_3_1))].
test(liability_unsure_read_out) :-
    bsig_risk_and_reporting_duties_profile_for(liability_unsure_fault, Profile),
    findall(Result - Citations, management_liability(Profile, Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(damage_culpably_caused, cite(de_bsig_38_2_1)), [inputs_relied_on([management_duty_breached - true, damage_culpably_caused - unsure, company_law_contains_liability_rule - true])]) - []].

period_end_case(date(2027, 1, 31), date(2027, 2, 28)).
period_end_case(date(2028, 1, 31), date(2028, 2, 29)).
period_end_case(date(2027, 3, 15), date(2027, 4, 15)).
period_end_case(date(2027, 3, 31), date(2027, 4, 30)).
period_end_case(date(2027, 12, 31), date(2028, 1, 31)).
period_end_case(date(2100, 1, 31), date(2100, 2, 28)).
period_end_case(date(2000, 1, 31), date(2000, 2, 29)).
period_end_case(date(9999, 12, 15), date(10000, 1, 15)).
period_end_case(date(1, 1, 1), date(1, 2, 1)).

period_end_matches(StartDate) :-
    period_end_case(StartDate, EndDate),
    final_report_period_end([], StartDate, ends(EndDate), [cite(de_bsig_32_1_1_nr_4), cite(de_bsig_32_2_1)]).

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, risk_answer_read_out_whole, risk_citations_read_out_as_a_set, critical_basis_names_in_order, significance_not_significant_keeps_the_outside_fact, significance_regulation_referral_read_out, significance_unsure_letter_a_read_out, reporting_all_six_steps_read_out, reporting_three_steps_read_out, reporting_critical_facility_unsure_read_out, timeliness_results_read_out, period_end_table_read_out, deadline_results_read_out, recipient_basis_read_out, cyber_basis_read_out, management_basis_read_out, liability_unsure_read_out]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
