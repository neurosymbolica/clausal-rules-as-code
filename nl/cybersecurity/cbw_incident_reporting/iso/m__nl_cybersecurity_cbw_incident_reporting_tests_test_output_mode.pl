% SPDX-License-Identifier: EUPL-1.2
:- module(m__nl_cybersecurity_cbw_incident_reporting_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_cbw_incident_reporting, [decide_cbw_incident_reporting/2, cbw_incident_reporting_status/2, cbw_incident_reporting_checklist/2, incident_reporting_duty/4, incident_reporting_steps/3, report_content/4, reporting_step_timeliness/5, report_period_end/5, report_deadline_met/6, recipient_incident_information_duty/4, recipient_threat_information_duty/4, voluntary_report_possible/4]).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_fixtures, [cbw_incident_reporting_profile_for/2]).

subject_duty(Subject, Result) :-
    cbw_incident_reporting_profile_for(Subject, Profile),
    incident_reporting_duty(Profile, Result, _, _).

test(the_baseline_profile_yields_exactly_one_status) :-
    cbw_incident_reporting_profile_for(reportable_essential_entity, Profile),
    findall(Status, cbw_incident_reporting_status(Profile, Status), Statuses),
    Statuses == [report_required].
test(the_verdict_carries_a_citation) :-
    cbw_incident_reporting_profile_for(reportable_essential_entity, Profile),
    decide_cbw_incident_reporting(Profile, cbw_incident_reporting_verdict(Status, [FirstCitation|_])),
    Status == report_required,
    FirstCitation == cite(nl_cbw_25_1).
test(the_checklist_item_cites_article_25_1) :-
    cbw_incident_reporting_profile_for(neither_class_entity, Profile),
    cbw_incident_reporting_checklist(Profile, Checklist),
    Checklist == [item(duty_to_report, not_reportable(not_in_class), cite(nl_cbw_25_1))].
test(each_route_reads_out_its_duty_answer) :-
    findall(Subject - Result, (member(Subject, [reportable_essential_entity, neither_class_entity, outside_dutch_scope, public_body_closed_trust_services, public_body_open_trust_services, root_name_server_entity, regulation_2022_2554_exempted_entity, ministerial_exemption_closed_services, ministerial_exemption_open_trust_services, equivalent_union_act_attested, near_miss_event, incident_meeting_neither_point, incident_meeting_point_b_only, class_absent, class_misspelt]), subject_duty(Subject, Result)), Pairs),
    Pairs == [reportable_essential_entity - reportable, neither_class_entity - not_reportable(not_in_class), outside_dutch_scope - not_reportable(out_of_scope_article_4), public_body_closed_trust_services - not_reportable(excluded_article_5), public_body_open_trust_services - reportable, root_name_server_entity - not_reportable(excluded_article_6), regulation_2022_2554_exempted_entity - not_reportable(excluded_article_7), ministerial_exemption_closed_services - not_reportable(exempted_article_32), ministerial_exemption_open_trust_services - reportable, equivalent_union_act_attested - not_reportable(sector_specific_act_article_31), near_miss_event - not_reportable(not_an_incident), incident_meeting_neither_point - not_reportable(not_significant), incident_meeting_point_b_only - reportable, class_absent - indeterminate([entity_class]), class_misspelt - input_problems([wrong_type(entity_class)])].
test(the_reportable_basis_holds_both_outside_facts) :-
    cbw_incident_reporting_profile_for(reportable_essential_entity, Profile),
    incident_reporting_duty(Profile, reportable, Basis, _),
    Basis == [outside_fact(equivalent_sector_specific_union_reporting_act, attested(false, attestation(host, moment, statement, none))), outside_fact(significance_criteria_not_pinned_apply, attested(false, attestation(host, moment, statement, none)))].
test(a_class_ground_relies_on_no_outside_fact) :-
    cbw_incident_reporting_profile_for(neither_class_entity, Profile),
    incident_reporting_duty(Profile, _, Basis, _),
    Basis == [].
test(the_article_31_ground_relies_on_its_own_fact_only) :-
    cbw_incident_reporting_profile_for(equivalent_union_act_attested, Profile),
    incident_reporting_duty(Profile, _, Basis, _),
    Basis == [outside_fact(equivalent_sector_specific_union_reporting_act, attested(true, attestation(host, moment, statement, none)))].
test(an_absent_article_31_statement_is_referred_with_its_pairs) :-
    cbw_incident_reporting_profile_for(union_act_statement_absent, Profile),
    incident_reporting_duty(Profile, Result, Basis, Citations),
    Result == needs_legal_review(cross_reference_unresolved(cite(nl_cbw_31_1), cite(nl_cbw_31_equivalent_union_reporting_act_statement)), [resolution(cite(nl_cbw_31_equivalent_union_reporting_act_statement), not_attempted), inputs_relied_on([entity_class - essential_entity, within_dutch_scope_under_article_4 - true, public_body_excluded_by_article_5 - false, root_name_server - false, excluded_from_regulation_2022_2554_by_article_2_4 - false, exempted_by_ministerial_decision_under_article_32 - false, acts_as_open_trust_service_provider - false, event_is_incident - true, severe_operational_disruption_or_financial_loss - true, considerable_damage_to_other_entities - false, equivalent_sector_specific_union_reporting_act - absent, significance_criteria_not_pinned_apply - false])]),
    Basis == [],
    Citations == [].
test(an_unsure_point_a_is_referred_with_its_pairs) :-
    cbw_incident_reporting_profile_for(point_a_unsure, Profile),
    incident_reporting_duty(Profile, Result, _, _),
    Result == needs_legal_review(open_textured(severe_operational_disruption_or_financial_loss, cite(nl_cbw_25_2_a)), [inputs_relied_on([entity_class - essential_entity, within_dutch_scope_under_article_4 - true, public_body_excluded_by_article_5 - false, root_name_server - false, excluded_from_regulation_2022_2554_by_article_2_4 - false, exempted_by_ministerial_decision_under_article_32 - false, acts_as_open_trust_service_provider - false, event_is_incident - true, severe_operational_disruption_or_financial_loss - unsure, considerable_damage_to_other_entities - false, equivalent_sector_specific_union_reporting_act - false, significance_criteria_not_pinned_apply - false])]).
test(the_criteria_statement_is_referred) :-
    cbw_incident_reporting_profile_for(significance_criteria_attested, Profile),
    incident_reporting_duty(Profile, needs_legal_review(Reason, _), [], []),
    Reason == cross_reference_unresolved(cite(nl_cbw_25_3), cite(nl_cbw_25_significance_criteria_statement)).
test(the_standard_reports_are_read_out_in_order) :-
    cbw_incident_reporting_profile_for(reportable_with_standard_reports, Profile),
    incident_reporting_steps(Profile, Result, _),
    Result == steps([step_due(early_warning, hours_after_awareness(24), [csirt, competent_authority], cite(nl_cbw_26_1)), step_due(incident_notification, hours_after_awareness(72), [csirt, competent_authority], cite(nl_cbw_27_1)), step_due(final_report, months_after_notification(1), [csirt, competent_authority], cite(nl_cbw_29_1))]).
test(every_later_report_is_read_out_in_order) :-
    cbw_incident_reporting_profile_for(reportable_with_every_later_report, Profile),
    incident_reporting_steps(Profile, Result, _),
    Result == steps([step_due(early_warning, given_by_wbni_notification, [csirt, competent_authority], cite(nl_cbw_95_2)), step_due(incident_notification, hours_after_awareness(24), [csirt, competent_authority], cite(nl_cbw_27_2)), step_due(interim_report, no_limit_stated_in_pinned_text, [csirt, competent_authority], cite(nl_cbw_28)), step_due(progress_report, at_final_report_due, [csirt, competent_authority], cite(nl_cbw_29_2)), step_due(final_report_after_handling, months_after_handling(1), [csirt, competent_authority], cite(nl_cbw_29_2))]).
test(the_steps_of_a_reportable_incident_ask_for_the_wbni_notification) :-
    cbw_incident_reporting_profile_for(reportable_essential_entity, Profile),
    incident_reporting_steps(Profile, Result, Citations),
    Result == indeterminate([wbni_notification_made_before_article_106]),
    Citations == [].
test(the_early_warning_holds_seven_items_in_the_order_of_the_text) :-
    report_content([], early_warning, items(Items), _),
    findall(Name - Qualifier, member(item(Name, Qualifier, _), Items), NameQualifiers),
    NameQualifiers == [suspected_unlawful_or_malicious_cause - always, possible_cross_border_impact - always, contact_details_of_responsible_officer - always, presumed_start_time_of_incident - always, nature_and_noticeable_effects_of_incident - where_possible, forecast_of_recovery_time - where_possible, measures_to_limit_effects_or_prevent_recurrence - where_possible].
test(the_incident_notification_items_carry_their_qualifiers) :-
    report_content([], incident_notification, items(Items), Citations),
    findall(Name - Qualifier, member(item(Name, Qualifier, _), Items), NameQualifiers),
    NameQualifiers == [update_of_early_warning_information - if_applicable, initial_assessment_with_severity_and_impact - if_applicable, indicators_of_compromise - if_applicable_and_available, available_information_on_cross_border_impact - always],
    Citations == [cite(nl_cbw_27_1), cite(nl_cbw_27_1_a), cite(nl_cbw_27_1_b), cite(nl_cbw_27_1_c), cite(nl_cbw_27_1_d), cite(nl_cbw_27_2)].
test(the_progress_report_shares_the_final_report_items) :-
    report_content([], final_report, FinalItems, FinalCitations),
    report_content([], progress_report, ProgressItems, ProgressCitations),
    FinalItems == ProgressItems,
    FinalCitations == [cite(nl_cbw_29_1), cite(nl_cbw_29_1_a), cite(nl_cbw_29_1_b), cite(nl_cbw_29_1_c), cite(nl_cbw_29_1_d)],
    ProgressCitations == [cite(nl_cbw_29_1), cite(nl_cbw_29_1_a), cite(nl_cbw_29_1_b), cite(nl_cbw_29_1_c), cite(nl_cbw_29_1_d), cite(nl_cbw_29_2)].
test(an_early_warning_at_24_hours_without_delay_is_on_time) :-
    reporting_step_timeliness([attribute(early_warning_without_delay_or_not_possible_earlier, true)], early_warning, 24, Result, Citations),
    Result == on_time,
    Citations == [cite(nl_cbw_26_1)].
test(an_early_warning_at_25_hours_is_late_whatever_the_judgement) :-
    reporting_step_timeliness([attribute(early_warning_without_delay_or_not_possible_earlier, true)], early_warning, 25, Result, _),
    Result == late(hour_limit).
test(an_avoidable_delay_within_the_hours_is_late) :-
    reporting_step_timeliness([attribute(early_warning_without_delay_or_not_possible_earlier, false)], early_warning, 10, Result, _),
    Result == late(without_delay).
test(a_trust_service_notification_after_24_hours_is_late) :-
    reporting_step_timeliness([attribute(provides_trust_service, true), attribute(incident_affects_trust_service_provision, true), attribute(notification_without_delay_or_not_possible_earlier, true)], incident_notification, 25, Result, Citations),
    Result == late(hour_limit),
    Citations == [cite(nl_cbw_27_1), cite(nl_cbw_27_2), cite(nl_cbw_1_trust_service)].
test(an_ordinary_notification_at_72_hours_is_on_time) :-
    reporting_step_timeliness([attribute(provides_trust_service, false), attribute(notification_without_delay_or_not_possible_earlier, true)], incident_notification, 72, Result, _),
    Result == on_time.
test(any_notification_after_72_hours_is_late) :-
    reporting_step_timeliness([], incident_notification, 73, Result, _),
    Result == late(hour_limit).
test(an_unsure_judgement_within_the_hours_is_referred) :-
    reporting_step_timeliness([attribute(early_warning_without_delay_or_not_possible_earlier, unsure)], early_warning, 10, Result, Citations),
    Result == needs_legal_review(open_textured(early_warning_without_delay_or_not_possible_earlier, cite(nl_cbw_26_1)), [inputs_relied_on([timed_step - early_warning, hours_elapsed - 10, early_warning_without_delay_or_not_possible_earlier - unsure])]),
    Citations == [].
test(an_unsure_trust_service_effect_is_referred) :-
    reporting_step_timeliness([attribute(provides_trust_service, true), attribute(incident_affects_trust_service_provision, unsure), attribute(notification_without_delay_or_not_possible_earlier, true)], incident_notification, 30, Result, _),
    Result == needs_legal_review(open_textured(incident_affects_trust_service_provision, cite(nl_cbw_27_2)), [inputs_relied_on([timed_step - incident_notification, hours_elapsed - 30, provides_trust_service - true, incident_affects_trust_service_provision - unsure, notification_without_delay_or_not_possible_earlier - true])]).
test(the_period_ends_are_read_out) :-
    findall(Start - End, (member(Start, [date(2027, 1, 31), date(2028, 1, 31), date(1900, 1, 31), date(2000, 1, 31), date(2027, 3, 15), date(2027, 12, 31), date(2027, 8, 31)]), report_period_end([], final_report, Start, End, _)), Pairs),
    Pairs == [date(2027, 1, 31) - ends(date(2027, 2, 28)), date(2028, 1, 31) - ends(date(2028, 2, 29)), date(1900, 1, 31) - ends(date(1900, 2, 28)), date(2000, 1, 31) - ends(date(2000, 2, 29)), date(2027, 3, 15) - ends(date(2027, 4, 15)), date(2027, 12, 31) - ends(date(2028, 1, 31)), date(2027, 8, 31) - ends(date(2027, 9, 30))].
test(december_9999_has_no_representable_end) :-
    report_period_end([], progress_report, date(9999, 12, 1), Result, Citations),
    Result == no_representable_end,
    Citations == [cite(nl_cbw_29_1), cite(nl_cbw_29_2)].
test(the_deadline_answers_are_read_out) :-
    findall(Action - Result, (member(Action, [date(2027, 1, 1), date(2027, 4, 14), date(2027, 4, 15), date(2027, 4, 16), date(2028, 1, 1)]), report_deadline_met([], final_report_after_handling, date(2027, 3, 15), Action, Result, _)), Pairs),
    Pairs == [date(2027, 1, 1) - met, date(2027, 4, 14) - met, date(2027, 4, 15) - met, date(2027, 4, 16) - not_met, date(2028, 1, 1) - not_met].
test(a_deadline_from_december_9999_has_no_representable_end) :-
    report_deadline_met([], final_report, date(9999, 12, 31), date(9999, 12, 31), Result, _),
    Result == no_representable_end.
test(recipient_incident_duties_are_read_out) :-
    findall(Subject - Result, (member(Subject, [incident_affecting_service_provision, incident_not_affecting_service_provision, neither_class_entity]), cbw_incident_reporting_profile_for(Subject, Profile), recipient_incident_information_duty(Profile, Result, _, _)), Pairs),
    Pairs == [incident_affecting_service_provision - must_inform_recipients_without_delay, incident_not_affecting_service_provision - no_duty, neither_class_entity - no_duty].
test(the_threat_items_are_read_out_in_order) :-
    cbw_incident_reporting_profile_for(threat_affecting_recipients, Profile),
    recipient_threat_information_duty(Profile, Result, Basis, _),
    Result == must_inform_recipients([measures_recipients_can_take, the_threat_itself, nature_of_threat_and_protective_measures_as_ordered]),
    Basis == [outside_fact(equivalent_sector_specific_union_reporting_act, attested(false, attestation(host, moment, statement, none)))].
test(the_voluntary_recipients_of_an_essential_entity_are_read_out) :-
    findall(Subject - Result, (member(Subject, [significant_incident, incident, near_incident, cyber_threat]), voluntary_report_possible([attribute(entity_class, essential_entity)], Subject, Result, _)), Pairs),
    Pairs == [significant_incident - possible([any_csirt]), incident - possible([its_own_csirt, any_csirt]), near_incident - possible([its_own_csirt, any_csirt]), cyber_threat - possible([its_own_csirt, any_csirt])].
test(the_voluntary_recipients_of_an_entity_outside_the_classes_are_read_out) :-
    findall(Subject - Result, (member(Subject, [significant_incident, incident, near_incident, cyber_threat]), voluntary_report_possible([attribute(entity_class, neither)], Subject, Result, _)), Pairs),
    Pairs == [significant_incident - possible([any_csirt]), incident - possible([any_csirt]), near_incident - possible([any_csirt]), cyber_threat - possible([any_csirt])].

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, the_checklist_item_cites_article_25_1, each_route_reads_out_its_duty_answer, the_reportable_basis_holds_both_outside_facts, a_class_ground_relies_on_no_outside_fact, the_article_31_ground_relies_on_its_own_fact_only, an_absent_article_31_statement_is_referred_with_its_pairs, an_unsure_point_a_is_referred_with_its_pairs, the_criteria_statement_is_referred, the_standard_reports_are_read_out_in_order, every_later_report_is_read_out_in_order, the_steps_of_a_reportable_incident_ask_for_the_wbni_notification, the_early_warning_holds_seven_items_in_the_order_of_the_text, the_incident_notification_items_carry_their_qualifiers, the_progress_report_shares_the_final_report_items, an_early_warning_at_24_hours_without_delay_is_on_time, an_early_warning_at_25_hours_is_late_whatever_the_judgement, an_avoidable_delay_within_the_hours_is_late, a_trust_service_notification_after_24_hours_is_late, an_ordinary_notification_at_72_hours_is_on_time, any_notification_after_72_hours_is_late, an_unsure_judgement_within_the_hours_is_referred, an_unsure_trust_service_effect_is_referred, the_period_ends_are_read_out, december_9999_has_no_representable_end, the_deadline_answers_are_read_out, a_deadline_from_december_9999_has_no_representable_end, recipient_incident_duties_are_read_out, the_threat_items_are_read_out_in_order, the_voluntary_recipients_of_an_essential_entity_are_read_out, the_voluntary_recipients_of_an_entity_outside_the_classes_are_read_out]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
