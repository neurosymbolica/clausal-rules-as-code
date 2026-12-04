% SPDX-License-Identifier: EUPL-1.2
:- module(m__nl_cybersecurity_cbw_incident_reporting_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_cbw_incident_reporting, [cbw_incident_reporting_status/2, cbw_incident_reporting_status_values/1, incident_reporting_duty/4, incident_significance/4, incident_reporting_steps/3, reporting_step_timeliness/5, report_deadline_met/6, recipient_incident_information_duty/4, recipient_threat_information_duty/4, voluntary_report_possible/4]).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_fixtures, [cbw_incident_reporting_profile_for/2]).

duty_of(Subject, Result) :-
    cbw_incident_reporting_profile_for(Subject, Profile),
    incident_reporting_duty(Profile, Result, _, _).

status_of(Subject, Status) :-
    cbw_incident_reporting_profile_for(Subject, Profile),
    cbw_incident_reporting_status(Profile, Status).

test(the_status_table_holds_every_facade_status) :-
    cbw_incident_reporting_status_values(StatusValues),
    StatusValues == [report_required, report_not_required, facts_missing, referred_to_lawyer, input_rejected].
test(the_baseline_profile_is_report_required) :-
    status_of(reportable_essential_entity, report_required).
test(not_in_class_route_fires) :-
    duty_of(neither_class_entity, not_reportable(not_in_class)).
test(not_in_class_near_miss_is_reportable) :-
    duty_of(reportable_important_entity, reportable).
test(article_4_route_fires) :-
    duty_of(outside_dutch_scope, not_reportable(out_of_scope_article_4)).
test(article_4_near_miss_is_reportable) :-
    duty_of(reportable_essential_entity, reportable).
test(article_5_route_fires) :-
    duty_of(public_body_closed_trust_services, not_reportable(excluded_article_5)).
test(article_5_near_miss_open_trust_services_is_reportable) :-
    duty_of(public_body_open_trust_services, reportable).
test(article_6_route_fires) :-
    duty_of(root_name_server_entity, not_reportable(excluded_article_6)).
test(article_7_route_fires) :-
    duty_of(regulation_2022_2554_exempted_entity, not_reportable(excluded_article_7)).
test(article_32_route_fires) :-
    duty_of(ministerial_exemption_closed_services, not_reportable(exempted_article_32)).
test(article_32_near_miss_open_trust_services_is_reportable) :-
    duty_of(ministerial_exemption_open_trust_services, reportable).
test(article_31_route_fires) :-
    duty_of(equivalent_union_act_attested, not_reportable(sector_specific_act_article_31)).
test(near_miss_route_fires) :-
    duty_of(near_miss_event, not_reportable(not_an_incident)).
test(near_miss_is_not_significant) :-
    cbw_incident_reporting_profile_for(near_miss_event, Profile),
    incident_significance(Profile, not_significant, [], _).
test(not_significant_route_fires) :-
    duty_of(incident_meeting_neither_point, not_reportable(not_significant)).
test(not_significant_near_miss_point_b_is_reportable) :-
    duty_of(incident_meeting_point_b_only, reportable).
test(criteria_statement_is_referred) :-
    status_of(significance_criteria_attested, referred_to_lawyer).
test(absent_article_31_statement_is_referred) :-
    duty_of(union_act_statement_absent, needs_legal_review(cross_reference_unresolved(cite(nl_cbw_31_1), cite(nl_cbw_31_equivalent_union_reporting_act_statement)), _)).
test(unsure_point_a_is_referred) :-
    duty_of(point_a_unsure, needs_legal_review(open_textured(severe_operational_disruption_or_financial_loss, cite(nl_cbw_25_2_a)), _)).
test(unsure_point_a_near_miss_point_b_met_is_reportable) :-
    duty_of(point_a_unsure_point_b_met, reportable).
test(absent_class_is_asked_for) :-
    duty_of(class_absent, indeterminate([entity_class])).
test(misspelt_class_is_rejected) :-
    status_of(class_misspelt, input_rejected).
test(standard_reports_start_with_a_24_hour_early_warning) :-
    cbw_incident_reporting_profile_for(reportable_with_standard_reports, Profile),
    incident_reporting_steps(Profile, steps([step_due(early_warning, hours_after_awareness(24), _, _)|_]), _).
test(a_wbni_notification_is_the_early_warning) :-
    cbw_incident_reporting_profile_for(reportable_with_every_later_report, Profile),
    incident_reporting_steps(Profile, steps([step_due(early_warning, given_by_wbni_notification, _, _)|_]), _).
test(an_entity_outside_the_classes_has_no_reporting_steps) :-
    cbw_incident_reporting_profile_for(neither_class_entity, Profile),
    incident_reporting_steps(Profile, no_reporting_duty, _).
test(an_affected_service_must_be_reported_to_recipients) :-
    cbw_incident_reporting_profile_for(incident_affecting_service_provision, Profile),
    recipient_incident_information_duty(Profile, must_inform_recipients_without_delay, _, _).
test(an_unaffected_service_has_no_recipient_duty) :-
    cbw_incident_reporting_profile_for(incident_not_affecting_service_provision, Profile),
    recipient_incident_information_duty(Profile, no_duty, _, _).
test(an_affecting_threat_must_be_reported_to_recipients) :-
    cbw_incident_reporting_profile_for(threat_affecting_recipients, Profile),
    recipient_threat_information_duty(Profile, must_inform_recipients([measures_recipients_can_take|_]), _, _).
test(a_threat_not_affecting_recipients_has_no_duty) :-
    cbw_incident_reporting_profile_for(threat_not_affecting_recipients, Profile),
    recipient_threat_information_duty(Profile, no_duty, _, _).
test(an_early_warning_at_the_limit_is_on_time) :-
    reporting_step_timeliness([attribute(early_warning_without_delay_or_not_possible_earlier, true)], early_warning, 24, on_time, _).
test(an_early_warning_one_hour_past_the_limit_is_late) :-
    reporting_step_timeliness([attribute(early_warning_without_delay_or_not_possible_earlier, true)], early_warning, 25, late(hour_limit), _).
test(an_avoidable_delay_is_late_within_the_hours) :-
    reporting_step_timeliness([attribute(early_warning_without_delay_or_not_possible_earlier, false)], early_warning, 24, late(without_delay), _).
test(a_report_on_the_end_day_is_met) :-
    report_deadline_met([], final_report, date(2027, 1, 31), date(2027, 2, 28), met, _).
test(a_report_the_day_after_the_end_is_not_met) :-
    report_deadline_met([], final_report, date(2027, 1, 31), date(2027, 3, 1), not_met, _).
test(an_essential_entity_may_notify_its_own_csirt_of_an_incident) :-
    voluntary_report_possible([attribute(entity_class, essential_entity)], incident, possible([its_own_csirt, any_csirt]), _).
test(a_significant_incident_goes_to_any_csirt_only) :-
    voluntary_report_possible([attribute(entity_class, essential_entity)], significant_incident, possible([any_csirt]), _).

test(the_baseline_profile_yields_no_other_table_status, fail) :-
    cbw_incident_reporting_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, report_required),
    status_of(reportable_essential_entity, Other).
test(not_in_class_near_miss_is_not_excluded, fail) :-
    duty_of(reportable_important_entity, not_reportable(_)).
test(article_4_near_miss_is_not_out_of_scope, fail) :-
    duty_of(reportable_essential_entity, not_reportable(out_of_scope_article_4)).
test(article_5_near_miss_is_not_excluded, fail) :-
    duty_of(public_body_open_trust_services, not_reportable(excluded_article_5)).
test(article_6_route_is_not_reportable, fail) :-
    duty_of(root_name_server_entity, reportable).
test(article_7_route_is_not_reportable, fail) :-
    duty_of(regulation_2022_2554_exempted_entity, reportable).
test(article_32_near_miss_is_not_exempted, fail) :-
    duty_of(ministerial_exemption_open_trust_services, not_reportable(exempted_article_32)).
test(article_31_route_is_not_reportable, fail) :-
    duty_of(equivalent_union_act_attested, reportable).
test(near_miss_is_never_significant, fail) :-
    cbw_incident_reporting_profile_for(near_miss_event, Profile),
    incident_significance(Profile, significant, _, _).
test(not_significant_near_miss_is_not_dismissed, fail) :-
    duty_of(incident_meeting_point_b_only, not_reportable(not_significant)).
test(criteria_statement_is_not_settled, fail) :-
    status_of(significance_criteria_attested, report_required).
test(absent_article_31_statement_is_not_reportable, fail) :-
    duty_of(union_act_statement_absent, reportable).
test(unsure_point_a_near_miss_is_not_referred, fail) :-
    duty_of(point_a_unsure_point_b_met, needs_legal_review(_, _)).
test(absent_class_is_not_settled, fail) :-
    duty_of(class_absent, reportable).
test(misspelt_class_gets_no_duty_answer, fail) :-
    duty_of(class_misspelt, reportable).
test(a_wbni_notification_does_not_leave_the_hour_limit, fail) :-
    cbw_incident_reporting_profile_for(reportable_with_every_later_report, Profile),
    incident_reporting_steps(Profile, steps([step_due(early_warning, hours_after_awareness(24), _, _)|_]), _).
test(an_entity_outside_the_classes_has_no_step_list, fail) :-
    cbw_incident_reporting_profile_for(neither_class_entity, Profile),
    incident_reporting_steps(Profile, steps(_), _).
test(an_unaffected_service_does_not_oblige_informing, fail) :-
    cbw_incident_reporting_profile_for(incident_not_affecting_service_provision, Profile),
    recipient_incident_information_duty(Profile, must_inform_recipients_without_delay, _, _).
test(a_threat_not_affecting_recipients_gives_no_list, fail) :-
    cbw_incident_reporting_profile_for(threat_not_affecting_recipients, Profile),
    recipient_threat_information_duty(Profile, must_inform_recipients(_), _, _).
test(an_early_warning_one_hour_past_the_limit_is_not_on_time, fail) :-
    reporting_step_timeliness([attribute(early_warning_without_delay_or_not_possible_earlier, true)], early_warning, 25, on_time, _).
test(a_report_the_day_after_the_end_is_not_in_time, fail) :-
    report_deadline_met([], final_report, date(2027, 1, 31), date(2027, 3, 1), met, _).
test(a_significant_incident_is_not_notified_to_its_own_csirt, fail) :-
    voluntary_report_possible([attribute(entity_class, essential_entity)], significant_incident, possible([its_own_csirt, any_csirt]), _).

cp_test_names([the_status_table_holds_every_facade_status, the_baseline_profile_is_report_required, not_in_class_route_fires, not_in_class_near_miss_is_reportable, article_4_route_fires, article_4_near_miss_is_reportable, article_5_route_fires, article_5_near_miss_open_trust_services_is_reportable, article_6_route_fires, article_7_route_fires, article_32_route_fires, article_32_near_miss_open_trust_services_is_reportable, article_31_route_fires, near_miss_route_fires, near_miss_is_not_significant, not_significant_route_fires, not_significant_near_miss_point_b_is_reportable, criteria_statement_is_referred, absent_article_31_statement_is_referred, unsure_point_a_is_referred, unsure_point_a_near_miss_point_b_met_is_reportable, absent_class_is_asked_for, misspelt_class_is_rejected, standard_reports_start_with_a_24_hour_early_warning, a_wbni_notification_is_the_early_warning, an_entity_outside_the_classes_has_no_reporting_steps, an_affected_service_must_be_reported_to_recipients, an_unaffected_service_has_no_recipient_duty, an_affecting_threat_must_be_reported_to_recipients, a_threat_not_affecting_recipients_has_no_duty, an_early_warning_at_the_limit_is_on_time, an_early_warning_one_hour_past_the_limit_is_late, an_avoidable_delay_is_late_within_the_hours, a_report_on_the_end_day_is_met, a_report_the_day_after_the_end_is_not_met, an_essential_entity_may_notify_its_own_csirt_of_an_incident, a_significant_incident_goes_to_any_csirt_only]).
cp_test_fail_names([the_baseline_profile_yields_no_other_table_status, not_in_class_near_miss_is_not_excluded, article_4_near_miss_is_not_out_of_scope, article_5_near_miss_is_not_excluded, article_6_route_is_not_reportable, article_7_route_is_not_reportable, article_32_near_miss_is_not_exempted, article_31_route_is_not_reportable, near_miss_is_never_significant, not_significant_near_miss_is_not_dismissed, criteria_statement_is_not_settled, absent_article_31_statement_is_not_reportable, unsure_point_a_near_miss_is_not_referred, absent_class_is_not_settled, misspelt_class_gets_no_duty_answer, a_wbni_notification_does_not_leave_the_hour_limit, an_entity_outside_the_classes_has_no_step_list, an_unaffected_service_does_not_oblige_informing, a_threat_not_affecting_recipients_gives_no_list, an_early_warning_one_hour_past_the_limit_is_not_on_time, a_report_the_day_after_the_end_is_not_in_time, a_significant_incident_is_not_notified_to_its_own_csirt]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
