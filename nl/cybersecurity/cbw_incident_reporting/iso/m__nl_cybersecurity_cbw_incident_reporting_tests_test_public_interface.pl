% SPDX-License-Identifier: EUPL-1.2
:- module(m__nl_cybersecurity_cbw_incident_reporting_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2, subtract/3]).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_cbw_incident_reporting, [decide_cbw_incident_reporting/2, cbw_incident_reporting_status/2, cbw_incident_reporting_checklist/2, cbw_incident_reporting_decision_resolvable/1, cbw_incident_reporting_status_values/1, incident_significance/4, incident_reporting_duty/4, incident_reporting_steps/3, report_content/4, reporting_step_timeliness/5, report_period_end/5, report_deadline_met/6, recipient_incident_information_duty/4, recipient_threat_information_duty/4, voluntary_report_possible/4, where_relevant/0, possible_cross_border_impact/0, contact_details_of_responsible_officer/0, presumed_start_time_of_incident/0, nature_and_noticeable_effects_of_incident/0, forecast_of_recovery_time/0, relevant_updates_of_the_situation/0, detailed_description_with_severity_and_impact/0, type_of_threat_or_root_cause/0, mitigation_measures_applied_and_ongoing/0, cross_border_impact/0]).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_fixtures, [cbw_incident_reporting_subject/1, cbw_incident_reporting_profile_for/2, cbw_incident_reporting_assess/2]).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_queries, [cbw_incident_reporting_what_if/4]).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_kernel, [cbw_incident_reporting_input_problems/2]).

expected_duty(reportable_essential_entity, reportable).
expected_duty(reportable_important_entity, reportable).
expected_duty(neither_class_entity, not_reportable(not_in_class)).
expected_duty(outside_dutch_scope, not_reportable(out_of_scope_article_4)).
expected_duty(public_body_closed_trust_services, not_reportable(excluded_article_5)).
expected_duty(public_body_open_trust_services, reportable).
expected_duty(root_name_server_entity, not_reportable(excluded_article_6)).
expected_duty(regulation_2022_2554_exempted_entity, not_reportable(excluded_article_7)).
expected_duty(ministerial_exemption_closed_services, not_reportable(exempted_article_32)).
expected_duty(ministerial_exemption_open_trust_services, reportable).
expected_duty(equivalent_union_act_attested, not_reportable(sector_specific_act_article_31)).
expected_duty(near_miss_event, not_reportable(not_an_incident)).
expected_duty(incident_meeting_neither_point, not_reportable(not_significant)).
expected_duty(incident_meeting_point_b_only, reportable).
expected_duty(significance_criteria_attested, needs_legal_review(cross_reference_unresolved(cite(nl_cbw_25_3), cite(nl_cbw_25_significance_criteria_statement)), [resolution(cite(nl_cbw_25_significance_criteria_statement), not_attempted), inputs_relied_on([entity_class - essential_entity, within_dutch_scope_under_article_4 - true, public_body_excluded_by_article_5 - false, root_name_server - false, excluded_from_regulation_2022_2554_by_article_2_4 - false, exempted_by_ministerial_decision_under_article_32 - false, acts_as_open_trust_service_provider - false, event_is_incident - true, severe_operational_disruption_or_financial_loss - true, considerable_damage_to_other_entities - false, equivalent_sector_specific_union_reporting_act - false, significance_criteria_not_pinned_apply - true])])).
expected_duty(union_act_statement_absent, needs_legal_review(cross_reference_unresolved(cite(nl_cbw_31_1), cite(nl_cbw_31_equivalent_union_reporting_act_statement)), [resolution(cite(nl_cbw_31_equivalent_union_reporting_act_statement), not_attempted), inputs_relied_on([entity_class - essential_entity, within_dutch_scope_under_article_4 - true, public_body_excluded_by_article_5 - false, root_name_server - false, excluded_from_regulation_2022_2554_by_article_2_4 - false, exempted_by_ministerial_decision_under_article_32 - false, acts_as_open_trust_service_provider - false, event_is_incident - true, severe_operational_disruption_or_financial_loss - true, considerable_damage_to_other_entities - false, equivalent_sector_specific_union_reporting_act - absent, significance_criteria_not_pinned_apply - false])])).
expected_duty(point_a_unsure, needs_legal_review(open_textured(severe_operational_disruption_or_financial_loss, cite(nl_cbw_25_2_a)), [inputs_relied_on([entity_class - essential_entity, within_dutch_scope_under_article_4 - true, public_body_excluded_by_article_5 - false, root_name_server - false, excluded_from_regulation_2022_2554_by_article_2_4 - false, exempted_by_ministerial_decision_under_article_32 - false, acts_as_open_trust_service_provider - false, event_is_incident - true, severe_operational_disruption_or_financial_loss - unsure, considerable_damage_to_other_entities - false, equivalent_sector_specific_union_reporting_act - false, significance_criteria_not_pinned_apply - false])])).
expected_duty(point_a_unsure_point_b_met, reportable).
expected_duty(class_absent, indeterminate([entity_class])).
expected_duty(class_misspelt, input_problems([wrong_type(entity_class)])).
expected_duty(reportable_with_every_later_report, reportable).
expected_duty(reportable_with_standard_reports, reportable).
expected_duty(incident_affecting_service_provision, reportable).
expected_duty(incident_not_affecting_service_provision, reportable).
expected_duty(threat_affecting_recipients, reportable).
expected_duty(threat_not_affecting_recipients, reportable).

expected_status(reportable, report_required).
expected_status(not_reportable(_), report_not_required).
expected_status(needs_legal_review(_, _), referred_to_lawyer).
expected_status(indeterminate(_), facts_missing).
expected_status(input_problems(_), input_rejected).

subject_status(Subject, Status) :-
    expected_duty(Subject, Result),
    expected_status(Result, Status).

false_statement(attested(false, attestation(host, moment, statement, none))).

profile_with_article_31_evidence(Evidence, Statement, Profile) :-
    cbw_incident_reporting_profile_for(reportable_essential_entity, Baseline),
    select(attribute(equivalent_sector_specific_union_reporting_act, _), Baseline, Rest),
    Statement = attested(false, attestation(host, moment, statement, Evidence)),
    append(Rest, [attribute(equivalent_sector_specific_union_reporting_act, Statement)], Profile).

test(every_subject_resolves_to_exactly_its_expected_duty_result) :-
    findall(Subject - Result, (cbw_incident_reporting_subject(Subject), cbw_incident_reporting_profile_for(Subject, Profile), incident_reporting_duty(Profile, Result, _, _)), Observed),
    findall(Subject - Result, expected_duty(Subject, Result), Expected),
    Observed == Expected.
test(every_subject_resolves_to_exactly_its_expected_status) :-
    findall(Subject - Status, (cbw_incident_reporting_subject(Subject), cbw_incident_reporting_assess(Subject, cbw_incident_reporting_verdict(Status, _))), Observed),
    findall(Subject - Status, subject_status(Subject, Status), Expected),
    Observed == Expected.
test(every_status_is_a_declared_status_value) :-
    cbw_incident_reporting_status_values(StatusValues),
    findall(Status, (cbw_incident_reporting_subject(Subject), cbw_incident_reporting_status_of(Subject, Status)), Statuses),
    sort(Statuses, Distinct),
    subtract(Distinct, StatusValues, Undeclared),
    Undeclared == [].
test(every_subject_checklist_is_non_empty_and_cited) :-
    findall(Subject, (cbw_incident_reporting_subject(Subject), cbw_incident_reporting_profile_for(Subject, Profile), cbw_incident_reporting_checklist(Profile, [item(duty_to_report, _, cite(nl_cbw_25_1))|_])), Subjects),
    findall(Subject, cbw_incident_reporting_subject(Subject), Registered),
    Subjects == Registered.
test(every_subject_decision_is_resolvable) :-
    findall(Subject, (cbw_incident_reporting_subject(Subject), cbw_incident_reporting_profile_for(Subject, Profile), cbw_incident_reporting_decision_resolvable(Profile)), Subjects),
    findall(Subject, cbw_incident_reporting_subject(Subject), Registered),
    Subjects == Registered.
test(reportable_essential_entity_is_report_required) :-
    cbw_incident_reporting_assess(reportable_essential_entity, cbw_incident_reporting_verdict(report_required, [cite(nl_cbw_25_1)|_])).
test(reportable_essential_entity_cites_the_twenty_four_duty_provisions) :-
    cbw_incident_reporting_assess(reportable_essential_entity, cbw_incident_reporting_verdict(report_required, Citations)),
    length(Citations, 24).
test(reportable_essential_entity_relies_on_both_outside_facts) :-
    cbw_incident_reporting_profile_for(reportable_essential_entity, Profile),
    false_statement(Statement),
    incident_reporting_duty(Profile, reportable, [outside_fact(equivalent_sector_specific_union_reporting_act, Statement), outside_fact(significance_criteria_not_pinned_apply, Statement)], _).
test(neither_class_entity_is_report_not_required) :-
    cbw_incident_reporting_status_of(neither_class_entity, report_not_required).
test(neither_class_entity_has_an_empty_basis) :-
    cbw_incident_reporting_profile_for(neither_class_entity, Profile),
    incident_reporting_duty(Profile, not_reportable(not_in_class), [], [_|_]).
test(reportable_important_entity_is_report_required) :-
    cbw_incident_reporting_status_of(reportable_important_entity, report_required).
test(public_body_closed_trust_services_is_excluded) :-
    cbw_incident_reporting_status_of(public_body_closed_trust_services, report_not_required).
test(public_body_open_trust_services_is_report_required) :-
    cbw_incident_reporting_status_of(public_body_open_trust_services, report_required).
test(ministerial_exemption_closed_services_is_exempted) :-
    cbw_incident_reporting_status_of(ministerial_exemption_closed_services, report_not_required).
test(ministerial_exemption_open_trust_services_is_report_required) :-
    cbw_incident_reporting_status_of(ministerial_exemption_open_trust_services, report_required).
test(incident_meeting_neither_point_is_not_significant) :-
    cbw_incident_reporting_profile_for(incident_meeting_neither_point, Profile),
    incident_significance(Profile, not_significant, _, [_|_]).
test(incident_meeting_point_b_only_is_significant) :-
    cbw_incident_reporting_profile_for(incident_meeting_point_b_only, Profile),
    incident_significance(Profile, significant, _, [_|_]).
test(near_miss_event_is_not_significant) :-
    cbw_incident_reporting_profile_for(near_miss_event, Profile),
    incident_significance(Profile, not_significant, _, _).
test(point_a_unsure_is_referred_to_lawyer) :-
    cbw_incident_reporting_assess(point_a_unsure, cbw_incident_reporting_verdict(referred_to_lawyer, [])).
test(point_a_unsure_point_b_met_is_report_required) :-
    cbw_incident_reporting_status_of(point_a_unsure_point_b_met, report_required).
test(significance_criteria_attested_is_referred_in_the_significance_query) :-
    cbw_incident_reporting_profile_for(significance_criteria_attested, Profile),
    incident_significance(Profile, needs_legal_review(cross_reference_unresolved(cite(nl_cbw_25_3), cite(nl_cbw_25_significance_criteria_statement)), _), [], []).
test(class_absent_is_facts_missing) :-
    cbw_incident_reporting_assess(class_absent, cbw_incident_reporting_verdict(facts_missing, [])).
test(class_misspelt_is_input_rejected) :-
    cbw_incident_reporting_assess(class_misspelt, cbw_incident_reporting_verdict(input_rejected, [])).
test(url_evidence_is_a_well_formed_statement_copied_into_the_basis) :-
    profile_with_article_31_evidence(url(address, retrieved_at), Statement, Profile),
    cbw_incident_reporting_input_problems(Profile, []),
    incident_reporting_duty(Profile, reportable, Basis, _),
    member(outside_fact(equivalent_sector_specific_union_reporting_act, Statement), Basis).
test(document_evidence_is_a_well_formed_statement_copied_into_the_basis) :-
    profile_with_article_31_evidence(document(upload, checksum), Statement, Profile),
    cbw_incident_reporting_input_problems(Profile, []),
    incident_reporting_duty(Profile, reportable, Basis, _),
    member(outside_fact(equivalent_sector_specific_union_reporting_act, Statement), Basis).
test(provenance_is_an_optional_unemitted_context_element) :-
    cbw_incident_reporting_profile_for(point_a_unsure, Profile),
    incident_reporting_duty(Profile, needs_legal_review(_, Context), [], []),
    Context = [inputs_relied_on(_)].
test(what_if_the_neither_entity_were_essential) :-
    cbw_incident_reporting_profile_for(neither_class_entity, Profile),
    cbw_incident_reporting_what_if(Profile, entity_class, essential_entity, report_required).
test(what_if_the_event_were_a_near_miss) :-
    cbw_incident_reporting_profile_for(reportable_essential_entity, Profile),
    cbw_incident_reporting_what_if(Profile, event_is_incident, false, report_not_required).
test(standard_reports_are_three_steps) :-
    cbw_incident_reporting_profile_for(reportable_with_standard_reports, Profile),
    incident_reporting_steps(Profile, steps([step_due(early_warning, hours_after_awareness(24), [csirt, competent_authority], cite(nl_cbw_26_1)), step_due(incident_notification, hours_after_awareness(72), [csirt, competent_authority], cite(nl_cbw_27_1)), step_due(final_report, months_after_notification(1), [csirt, competent_authority], cite(nl_cbw_29_1))]), Citations),
    length(Citations, 38).
test(every_later_report_gives_five_steps) :-
    cbw_incident_reporting_profile_for(reportable_with_every_later_report, Profile),
    incident_reporting_steps(Profile, steps([step_due(early_warning, given_by_wbni_notification, [csirt, competent_authority], cite(nl_cbw_95_2)), step_due(incident_notification, hours_after_awareness(24), [csirt, competent_authority], cite(nl_cbw_27_2)), step_due(interim_report, no_limit_stated_in_pinned_text, [csirt, competent_authority], cite(nl_cbw_28)), step_due(progress_report, at_final_report_due, [csirt, competent_authority], cite(nl_cbw_29_2)), step_due(final_report_after_handling, months_after_handling(1), [csirt, competent_authority], cite(nl_cbw_29_2))]), _).
test(neither_class_entity_has_no_reporting_duty) :-
    cbw_incident_reporting_profile_for(neither_class_entity, Profile),
    incident_reporting_steps(Profile, no_reporting_duty, [_|_]).
test(class_absent_steps_ask_for_the_class) :-
    cbw_incident_reporting_profile_for(class_absent, Profile),
    incident_reporting_steps(Profile, indeterminate([entity_class]), []).
test(the_baseline_steps_ask_for_the_wbni_notification) :-
    cbw_incident_reporting_profile_for(reportable_essential_entity, Profile),
    incident_reporting_steps(Profile, indeterminate([wbni_notification_made_before_article_106]), []).
test(the_early_warning_holds_seven_items) :-
    report_content([], early_warning, items(Items), Citations),
    length(Items, 7),
    Items = [item(suspected_unlawful_or_malicious_cause, always, cite(nl_cbw_26_2_a))|_],
    last(Items, item(measures_to_limit_effects_or_prevent_recurrence, where_possible, cite(nl_cbesluit_24_d))),
    length(Citations, 9).
test(the_early_warning_items_in_text_order) :-
    possible_cross_border_impact,
    contact_details_of_responsible_officer,
    presumed_start_time_of_incident,
    nature_and_noticeable_effects_of_incident,
    forecast_of_recovery_time,
    report_content([], early_warning, items([item(suspected_unlawful_or_malicious_cause, always, cite(nl_cbw_26_2_a)), item(possible_cross_border_impact, always, cite(nl_cbw_26_2_b)), item(contact_details_of_responsible_officer, always, cite(nl_cbw_26_2_c)), item(presumed_start_time_of_incident, always, cite(nl_cbesluit_24_a)), item(nature_and_noticeable_effects_of_incident, where_possible, cite(nl_cbesluit_24_b)), item(forecast_of_recovery_time, where_possible, cite(nl_cbesluit_24_c)), item(measures_to_limit_effects_or_prevent_recurrence, where_possible, cite(nl_cbesluit_24_d))]), _).
test(the_notification_items_in_text_order) :-
    report_content([], incident_notification, items([item(update_of_early_warning_information, if_applicable, cite(nl_cbw_27_1_a)), item(initial_assessment_with_severity_and_impact, if_applicable, cite(nl_cbw_27_1_b)), item(indicators_of_compromise, if_applicable_and_available, cite(nl_cbw_27_1_c)), item(available_information_on_cross_border_impact, always, cite(nl_cbw_27_1_d))]), _).
test(the_interim_report_holds_the_relevant_updates) :-
    relevant_updates_of_the_situation,
    report_content([], interim_report, items([item(relevant_updates_of_the_situation, always, cite(nl_cbw_28))]), [cite(nl_cbw_28)]).
test(the_final_report_items_in_text_order) :-
    detailed_description_with_severity_and_impact,
    type_of_threat_or_root_cause,
    mitigation_measures_applied_and_ongoing,
    cross_border_impact,
    where_relevant,
    report_content([], final_report, items([item(detailed_description_with_severity_and_impact, always, cite(nl_cbw_29_1_a)), item(type_of_threat_or_root_cause, always, cite(nl_cbw_29_1_b)), item(mitigation_measures_applied_and_ongoing, always, cite(nl_cbw_29_1_c)), item(cross_border_impact, where_relevant, cite(nl_cbw_29_1_d))]), [cite(nl_cbw_29_1), cite(nl_cbw_29_1_a), cite(nl_cbw_29_1_b), cite(nl_cbw_29_1_c), cite(nl_cbw_29_1_d)]).
test(the_final_report_after_handling_has_the_same_aspects) :-
    report_content([], final_report_after_handling, items(HandlingItems), HandlingCitations),
    report_content([], final_report, items(FinalItems), _),
    HandlingItems == FinalItems,
    member(cite(nl_cbw_29_2), HandlingCitations).
test(the_progress_report_has_the_final_report_aspects) :-
    report_content([], progress_report, items(ProgressItems), _),
    report_content([], final_report, items(FinalItems), _),
    ProgressItems == FinalItems.
test(an_unknown_report_step_is_rejected) :-
    report_content([], closing_report, input_problems([wrong_type(report_step)]), []).
test(an_early_warning_at_24_hours_without_delay_is_on_time) :-
    reporting_step_timeliness([attribute(early_warning_without_delay_or_not_possible_earlier, true)], early_warning, 24, on_time, [cite(nl_cbw_26_1)]).
test(an_early_warning_at_25_hours_is_late) :-
    reporting_step_timeliness([attribute(early_warning_without_delay_or_not_possible_earlier, true)], early_warning, 25, late(hour_limit), [cite(nl_cbw_26_1)]).
test(an_avoidable_delay_within_the_hours_is_late) :-
    reporting_step_timeliness([attribute(early_warning_without_delay_or_not_possible_earlier, false)], early_warning, 24, late(without_delay), _).
test(an_unsure_delay_is_referred_with_its_pairs) :-
    reporting_step_timeliness([attribute(early_warning_without_delay_or_not_possible_earlier, unsure)], early_warning, 10, needs_legal_review(open_textured(early_warning_without_delay_or_not_possible_earlier, cite(nl_cbw_26_1)), [inputs_relied_on([timed_step - early_warning, hours_elapsed - 10, early_warning_without_delay_or_not_possible_earlier - unsure])]), []).
test(a_notification_at_72_hours_is_on_time) :-
    reporting_step_timeliness([attribute(provides_trust_service, false), attribute(notification_without_delay_or_not_possible_earlier, true)], incident_notification, 72, on_time, [cite(nl_cbw_27_1), cite(nl_cbw_27_2), cite(nl_cbw_1_trust_service)]).
test(a_notification_at_73_hours_is_late) :-
    reporting_step_timeliness([attribute(provides_trust_service, false), attribute(notification_without_delay_or_not_possible_earlier, true)], incident_notification, 73, late(hour_limit), _).
test(an_affected_trust_service_notification_at_24_hours_is_on_time) :-
    reporting_step_timeliness([attribute(provides_trust_service, true), attribute(incident_affects_trust_service_provision, true), attribute(notification_without_delay_or_not_possible_earlier, true)], incident_notification, 24, on_time, _).
test(an_affected_trust_service_notification_at_25_hours_is_late) :-
    reporting_step_timeliness([attribute(provides_trust_service, true), attribute(incident_affects_trust_service_provision, true), attribute(notification_without_delay_or_not_possible_earlier, true)], incident_notification, 25, late(hour_limit), _).
test(an_unaffected_trust_service_keeps_the_72_hours) :-
    reporting_step_timeliness([attribute(provides_trust_service, true), attribute(incident_affects_trust_service_provision, false), attribute(notification_without_delay_or_not_possible_earlier, true)], incident_notification, 25, on_time, _).
test(a_negative_hour_count_is_rejected) :-
    reporting_step_timeliness([], early_warning, -1, input_problems([wrong_type(hours_elapsed)]), []).
test(a_float_hour_count_is_rejected) :-
    reporting_step_timeliness([], incident_notification, 5.0, input_problems([wrong_type(hours_elapsed)]), []).
test(the_month_from_31_january_2027_ends_28_february) :-
    report_period_end([], final_report, date(2027, 1, 31), ends(date(2027, 2, 28)), [cite(nl_cbw_29_1)]).
test(the_month_from_31_january_2028_ends_on_the_leap_day) :-
    report_period_end([], final_report, date(2028, 1, 31), ends(date(2028, 2, 29)), _).
test(the_month_from_15_march_ends_15_april) :-
    report_period_end([], progress_report, date(2027, 3, 15), ends(date(2027, 4, 15)), [cite(nl_cbw_29_1), cite(nl_cbw_29_2)]).
test(the_month_from_december_crosses_the_year) :-
    report_period_end([], final_report_after_handling, date(2027, 12, 31), ends(date(2028, 1, 31)), [cite(nl_cbw_29_2)]).
test(december_9999_has_no_representable_end) :-
    report_period_end([], final_report, date(9999, 12, 1), no_representable_end, _).
test(november_9999_has_an_end) :-
    report_period_end([], final_report, date(9999, 11, 30), ends(date(9999, 12, 30)), _).
test(a_report_on_the_end_day_is_met) :-
    report_deadline_met([], final_report, date(2027, 1, 31), date(2027, 2, 28), met, [cite(nl_cbw_29_1)]).
test(a_report_the_day_after_the_end_is_not_met) :-
    report_deadline_met([], final_report, date(2027, 1, 31), date(2027, 3, 1), not_met, _).
test(a_report_across_the_year_after_the_end_is_not_met) :-
    report_deadline_met([], final_report_after_handling, date(2027, 12, 31), date(2028, 2, 1), not_met, _).
test(december_9999_deadline_has_no_representable_end) :-
    report_deadline_met([], final_report, date(9999, 12, 31), date(9999, 12, 31), no_representable_end, _).
test(bad_date_arguments_are_rejected_in_order) :-
    report_deadline_met([], monthly_report, date(2027, 2, 29), date(10000, 1, 1), input_problems([wrong_type(month_step), wrong_type(start_date), wrong_type(action_date)]), []).
test(an_incident_affecting_services_must_be_told_without_delay) :-
    cbw_incident_reporting_profile_for(incident_affecting_service_provision, Profile),
    incident_reporting_duty(Profile, reportable, _, _),
    recipient_incident_information_duty(Profile, must_inform_recipients_without_delay, [_, _], [cite(nl_cbw_30_1)|_]).
test(an_incident_not_affecting_services_has_no_duty) :-
    cbw_incident_reporting_profile_for(incident_not_affecting_service_provision, Profile),
    recipient_incident_information_duty(Profile, no_duty, [], [_|_]).
test(a_threat_affecting_recipients_lists_three_items) :-
    cbw_incident_reporting_profile_for(threat_affecting_recipients, Profile),
    false_statement(Statement),
    recipient_threat_information_duty(Profile, must_inform_recipients([measures_recipients_can_take, the_threat_itself, nature_of_threat_and_protective_measures_as_ordered]), [outside_fact(equivalent_sector_specific_union_reporting_act, Statement)], [cite(nl_cbw_30_2)|_]).
test(a_threat_not_affecting_recipients_has_no_duty) :-
    cbw_incident_reporting_profile_for(threat_not_affecting_recipients, Profile),
    recipient_threat_information_duty(Profile, no_duty, [], [_|_]).
test(anyone_may_notify_a_significant_incident) :-
    voluntary_report_possible([], significant_incident, possible([any_csirt]), [cite(nl_cbw_33_1)|_]).
test(an_essential_entity_may_notify_its_own_csirt_of_a_threat) :-
    voluntary_report_possible([attribute(entity_class, essential_entity)], cyber_threat, possible([its_own_csirt, any_csirt]), _).
test(a_neither_entity_notifies_any_csirt) :-
    voluntary_report_possible([attribute(entity_class, neither)], near_incident, possible([any_csirt]), _).
test(an_incident_without_a_class_asks_for_it) :-
    voluntary_report_possible([], incident, indeterminate([entity_class]), []).
test(an_unknown_subject_is_rejected) :-
    voluntary_report_possible([], rumour, input_problems([wrong_type(subject)]), []).
test(a_well_formed_profile_has_no_problem) :-
    cbw_incident_reporting_profile_for(reportable_essential_entity, Profile),
    cbw_incident_reporting_input_problems(Profile, []).
test(a_repeated_key_is_a_duplicate) :-
    cbw_incident_reporting_input_problems([attribute(entity_class, neither), attribute(entity_class, neither)], [duplicate_key(entity_class)]).
test(key_problems_come_before_unknown_keys) :-
    cbw_incident_reporting_input_problems([attribute(colour, red), attribute(root_name_server, maybe)], [wrong_type(root_name_server), unknown_key(colour)]).
test(a_non_list_is_not_a_profile) :-
    cbw_incident_reporting_input_problems(nonsense, [wrong_type(profile)]).
test(an_unbound_profile_is_not_a_profile) :-
    cbw_incident_reporting_input_problems(_, [wrong_type(profile)]).
test(an_attestation_of_three_arguments_is_wrong) :-
    cbw_incident_reporting_input_problems([attribute(significance_criteria_not_pinned_apply, attested(true, attestation(host, moment, statement)))], [wrong_type(significance_criteria_not_pinned_apply)]).
test(a_rejected_profile_gets_its_problems) :-
    incident_reporting_duty(nonsense, input_problems([wrong_type(profile)]), [], []).

cbw_incident_reporting_status_of(Subject, Status) :-
    cbw_incident_reporting_profile_for(Subject, Profile),
    cbw_incident_reporting_status(Profile, Status).

test(neither_class_entity_is_not_report_required, fail) :-
    cbw_incident_reporting_status_of(neither_class_entity, report_required).
test(public_body_open_trust_services_is_not_excluded, fail) :-
    cbw_incident_reporting_status_of(public_body_open_trust_services, report_not_required).
test(point_a_unsure_point_b_met_is_not_referred, fail) :-
    cbw_incident_reporting_status_of(point_a_unsure_point_b_met, referred_to_lawyer).
test(document_evidence_does_not_change_the_verdict, fail) :-
    profile_with_article_31_evidence(document(upload, checksum), _, Profile),
    incident_reporting_duty(Profile, not_reportable(_), _, _).
test(the_early_warning_forecast_is_not_always_due, fail) :-
    report_content([], early_warning, items(Items), _),
    member(item(forecast_of_recovery_time, always, _), Items).
test(the_final_report_cross_border_impact_is_not_always_due, fail) :-
    report_content([], final_report, items(Items), _),
    member(item(cross_border_impact, always, _), Items).
test(an_early_warning_at_25_hours_is_not_on_time, fail) :-
    reporting_step_timeliness([attribute(early_warning_without_delay_or_not_possible_earlier, true)], early_warning, 25, on_time, _).
test(a_report_the_day_after_the_end_is_not_met_as_met, fail) :-
    report_deadline_met([], final_report, date(2027, 1, 31), date(2027, 3, 1), met, _).
test(a_threat_not_affecting_recipients_has_no_list, fail) :-
    cbw_incident_reporting_profile_for(threat_not_affecting_recipients, Profile),
    recipient_threat_information_duty(Profile, must_inform_recipients(_), _, _).
test(a_rejected_profile_gets_no_duty_answer, fail) :-
    incident_reporting_duty(nonsense, reportable, _, _).

cp_test_names([every_subject_resolves_to_exactly_its_expected_duty_result, every_subject_resolves_to_exactly_its_expected_status, every_status_is_a_declared_status_value, every_subject_checklist_is_non_empty_and_cited, every_subject_decision_is_resolvable, reportable_essential_entity_is_report_required, reportable_essential_entity_cites_the_twenty_four_duty_provisions, reportable_essential_entity_relies_on_both_outside_facts, neither_class_entity_is_report_not_required, neither_class_entity_has_an_empty_basis, reportable_important_entity_is_report_required, public_body_closed_trust_services_is_excluded, public_body_open_trust_services_is_report_required, ministerial_exemption_closed_services_is_exempted, ministerial_exemption_open_trust_services_is_report_required, incident_meeting_neither_point_is_not_significant, incident_meeting_point_b_only_is_significant, near_miss_event_is_not_significant, point_a_unsure_is_referred_to_lawyer, point_a_unsure_point_b_met_is_report_required, significance_criteria_attested_is_referred_in_the_significance_query, class_absent_is_facts_missing, class_misspelt_is_input_rejected, url_evidence_is_a_well_formed_statement_copied_into_the_basis, document_evidence_is_a_well_formed_statement_copied_into_the_basis, provenance_is_an_optional_unemitted_context_element, what_if_the_neither_entity_were_essential, what_if_the_event_were_a_near_miss, standard_reports_are_three_steps, every_later_report_gives_five_steps, neither_class_entity_has_no_reporting_duty, class_absent_steps_ask_for_the_class, the_baseline_steps_ask_for_the_wbni_notification, the_early_warning_holds_seven_items, the_early_warning_items_in_text_order, the_notification_items_in_text_order, the_interim_report_holds_the_relevant_updates, the_final_report_items_in_text_order, the_final_report_after_handling_has_the_same_aspects, the_progress_report_has_the_final_report_aspects, an_unknown_report_step_is_rejected, an_early_warning_at_24_hours_without_delay_is_on_time, an_early_warning_at_25_hours_is_late, an_avoidable_delay_within_the_hours_is_late, an_unsure_delay_is_referred_with_its_pairs, a_notification_at_72_hours_is_on_time, a_notification_at_73_hours_is_late, an_affected_trust_service_notification_at_24_hours_is_on_time, an_affected_trust_service_notification_at_25_hours_is_late, an_unaffected_trust_service_keeps_the_72_hours, a_negative_hour_count_is_rejected, a_float_hour_count_is_rejected, the_month_from_31_january_2027_ends_28_february, the_month_from_31_january_2028_ends_on_the_leap_day, the_month_from_15_march_ends_15_april, the_month_from_december_crosses_the_year, december_9999_has_no_representable_end, november_9999_has_an_end, a_report_on_the_end_day_is_met, a_report_the_day_after_the_end_is_not_met, a_report_across_the_year_after_the_end_is_not_met, december_9999_deadline_has_no_representable_end, bad_date_arguments_are_rejected_in_order, an_incident_affecting_services_must_be_told_without_delay, an_incident_not_affecting_services_has_no_duty, a_threat_affecting_recipients_lists_three_items, a_threat_not_affecting_recipients_has_no_duty, anyone_may_notify_a_significant_incident, an_essential_entity_may_notify_its_own_csirt_of_a_threat, a_neither_entity_notifies_any_csirt, an_incident_without_a_class_asks_for_it, an_unknown_subject_is_rejected, a_well_formed_profile_has_no_problem, a_repeated_key_is_a_duplicate, key_problems_come_before_unknown_keys, a_non_list_is_not_a_profile, an_unbound_profile_is_not_a_profile, an_attestation_of_three_arguments_is_wrong, a_rejected_profile_gets_its_problems]).
cp_test_fail_names([neither_class_entity_is_not_report_required, public_body_open_trust_services_is_not_excluded, point_a_unsure_point_b_met_is_not_referred, document_evidence_does_not_change_the_verdict, the_early_warning_forecast_is_not_always_due, the_final_report_cross_border_impact_is_not_always_due, an_early_warning_at_25_hours_is_not_on_time, a_report_the_day_after_the_end_is_not_met_as_met, a_threat_not_affecting_recipients_has_no_list, a_rejected_profile_gets_no_duty_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
