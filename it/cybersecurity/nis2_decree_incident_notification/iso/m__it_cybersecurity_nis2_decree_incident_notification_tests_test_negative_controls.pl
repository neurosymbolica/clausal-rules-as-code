% SPDX-License-Identifier: EUPL-1.2
:- module(m__it_cybersecurity_nis2_decree_incident_notification_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__it_cybersecurity_nis2_decree_incident_notification_nis2_decree_incident_notification, [nis2_decree_incident_notification_status/2, nis2_decree_incident_notification_status_values/1, incident_significance/3, incident_notification_duty/4, incident_notification_steps/3, notification_content/4, notification_step_timeliness/5, report_period_end/5, report_deadline_met/6, recipient_information_duty/4, missed_notification_consequence/4, voluntary_notification_possible/4]).
:- use_module(m__it_cybersecurity_nis2_decree_incident_notification_fixtures, [nis2_decree_incident_notification_profile_for/2]).

duty_of(Subject, Result) :-
    nis2_decree_incident_notification_profile_for(Subject, Profile),
    incident_notification_duty(Profile, Result, _, _).

steps_of(Subject, Result) :-
    nis2_decree_incident_notification_profile_for(Subject, Profile),
    incident_notification_steps(Profile, Result, _).

recipients_of(Subject, Result) :-
    nis2_decree_incident_notification_profile_for(Subject, Profile),
    recipient_information_duty(Profile, Result, _, _).

consequence_of(Subject, Result) :-
    nis2_decree_incident_notification_profile_for(Subject, Profile),
    missed_notification_consequence(Profile, Result, _, _).

significance_of(Subject, Result) :-
    nis2_decree_incident_notification_profile_for(Subject, Profile),
    incident_significance(Profile, Result, _).

test(the_status_table_has_a_near_miss_atom) :-
    nis2_decree_incident_notification_status_values(StatusValues),
    StatusValues = [_, _|_].
test(the_baseline_profile_yields_exactly_one_status) :-
    nis2_decree_incident_notification_profile_for(notifiable_essential_entity, Profile),
    findall(Status, nis2_decree_incident_notification_status(Profile, Status), [notifiable]).
test(an_essential_entity_must_notify) :-
    duty_of(notifiable_essential_entity, notifiable).
test(a_neither_entity_is_out_of_class) :-
    duty_of(neither_class_entity, not_notifiable(not_in_class)).
test(outside_jurisdiction_ground) :-
    duty_of(outside_italian_jurisdiction, not_notifiable(not_under_italian_jurisdiction)).
test(article_4_ground) :-
    duty_of(article_4_security_body, not_notifiable(excluded_article_4)).
test(regulation_2022_2554_exemption_ground) :-
    duty_of(exempted_from_regulation_2022_2554_entity, not_notifiable(exempted_from_regulation_2022_2554_article_3_15)).
test(dora_sector_ground) :-
    duty_of(dora_sector_entity_of_annex_i, not_notifiable(dora_sector_article_3_14)).
test(domain_registration_ground) :-
    duty_of(domain_registration_only_entity, not_notifiable(domain_registration_only_article_32_3)).
test(perimeter_system_ground) :-
    duty_of(perimeter_listed_system_incident, not_notifiable(perimeter_system_article_33_1_b)).
test(obligations_not_yet_applicable_ground) :-
    duty_of(obligations_not_yet_applicable_entity, not_notifiable(obligations_not_yet_applicable)).
test(a_near_miss_is_not_an_incident) :-
    duty_of(near_miss_event, not_notifiable(not_an_incident)).
test(an_incident_without_impact_is_not_significant) :-
    duty_of(incident_without_significant_impact, not_notifiable(not_significant)).
test(losses_to_others_alone_make_it_notifiable) :-
    duty_of(incident_with_losses_to_others_only, notifiable).
test(perimeter_notified_ground) :-
    duty_of(perimeter_notified_incident, not_notifiable(perimeter_notification_article_33_1_c)).
test(base_is_significant) :-
    significance_of(notifiable_essential_entity, significant).
test(no_impact_is_not_significant) :-
    significance_of(incident_without_significant_impact, not_significant).
test(a_missing_class_is_asked_for) :-
    duty_of(class_not_stated, indeterminate([entity_class])).
test(an_absent_application_refers) :-
    duty_of(application_not_stated, needs_legal_review(cross_reference_unresolved(cite(it_dlgs_138_2024_art_42_1_c), cite(it_dlgs_138_2024_article_25_application_statement)), _)).
test(differing_terms_refer) :-
    duty_of(acn_terms_stated_to_differ, needs_legal_review(cross_reference_unresolved(cite(it_dlgs_138_2024_art_31_2), cite(it_dlgs_138_2024_acn_determination_terms_statement)), _)).
test(differing_terms_settle_a_scope_ground_alone) :-
    nis2_decree_incident_notification_profile_for(acn_terms_stated_to_differ, Profile),
    incident_notification_duty([attribute(entity_class, neither)|Profile], Result, _, _),
    Result == input_problems([duplicate_key(entity_class)]).
test(an_unsure_event_goes_to_a_lawyer) :-
    duty_of(event_unsure, needs_legal_review(open_textured(event_is_incident, cite(it_dlgs_138_2024_art_2_1_t)), _)).
test(an_unsure_letter_a_goes_to_a_lawyer) :-
    duty_of(disruption_unsure, needs_legal_review(open_textured(serious_operational_disruption_or_financial_loss, cite(it_dlgs_138_2024_art_25_4_a)), _)).
test(base_notification_within_72_hours) :-
    steps_of(notifiable_essential_entity, steps([_, step_due(incident_notification, hours_after_awareness(72), csirt_italia, _), _])).
test(trust_provider_notification_within_24_hours) :-
    steps_of(trust_service_provider_affected, steps([_, step_due(incident_notification, hours_after_awareness(24), csirt_italia, cite(it_dlgs_138_2024_art_25_6)), _])).
test(out_of_class_has_no_steps) :-
    steps_of(neither_class_entity, no_notification_duty).
test(pre_notification_indications_are_where_possible) :-
    notification_content([], pre_notification, items([item(whether_unlawful_or_malicious_acts, where_possible, _)|_]), _).
test(pre_notification_at_24_hours_is_on_time) :-
    notification_step_timeliness([attribute(step_without_undue_delay, true)], pre_notification, 24, on_time, [cite(it_dlgs_138_2024_art_25_5_a)]).
test(pre_notification_at_25_hours_is_late) :-
    notification_step_timeliness([attribute(step_without_undue_delay, true)], pre_notification, 25, late(hour_limit), _).
test(notification_at_72_hours_is_on_time) :-
    notification_step_timeliness([attribute(trust_service_provider, false), attribute(step_without_undue_delay, true)], incident_notification, 72, on_time, _).
test(notification_at_73_hours_is_late) :-
    notification_step_timeliness([attribute(trust_service_provider, false), attribute(step_without_undue_delay, true)], incident_notification, 73, late(hour_limit), _).
test(affected_trust_provider_at_25_hours_is_late) :-
    notification_step_timeliness([attribute(trust_service_provider, true), attribute(incident_affects_trust_services, true), attribute(step_without_undue_delay, true)], incident_notification, 25, late(hour_limit), _).
test(unaffected_trust_provider_at_25_hours_is_on_time) :-
    notification_step_timeliness([attribute(trust_service_provider, true), attribute(incident_affects_trust_services, false), attribute(step_without_undue_delay, true)], incident_notification, 25, on_time, _).
test(within_the_hours_with_undue_delay_is_late) :-
    notification_step_timeliness([attribute(step_without_undue_delay, false)], pre_notification, 10, late(undue_delay), _).
test(an_unsure_delay_goes_to_a_lawyer) :-
    notification_step_timeliness([attribute(step_without_undue_delay, unsure)], pre_notification, 10, needs_legal_review(open_textured(step_without_undue_delay, cite(it_dlgs_138_2024_art_25_5_a)), [inputs_relied_on([notification_step - pre_notification, hours_elapsed - 10, step_without_undue_delay - unsure])]), []).
test(between_24_and_72_hours_asks_for_the_trust_key) :-
    notification_step_timeliness([], incident_notification, 30, indeterminate([trust_service_provider]), []).
test(a_month_from_31_january_ends_28_february) :-
    report_period_end([], final_report, date(2027, 1, 31), ends(date(2027, 2, 28)), _).
test(a_month_from_31_january_in_a_leap_year_ends_29_february) :-
    report_period_end([], final_report, date(2028, 1, 31), ends(date(2028, 2, 29)), _).
test(the_end_day_is_met) :-
    report_deadline_met([], final_report, date(2027, 1, 31), date(2027, 2, 28), met, _).
test(the_day_after_the_end_is_not_met) :-
    report_deadline_met([], final_report, date(2027, 1, 31), date(2027, 3, 1), not_met, _).
test(december_9999_has_no_representable_end) :-
    report_deadline_met([], final_report_after_handling, date(9999, 12, 1), date(9999, 12, 2), no_representable_end, [cite(it_dlgs_138_2024_art_25_5_e)]).
test(november_9999_has_an_end) :-
    report_period_end([], final_report, date(9999, 11, 30), ends(date(9999, 12, 30)), _).
test(base_must_inform_recipients_of_the_incident) :-
    recipients_of(notifiable_essential_entity, must_inform_recipients([significant_incident])).
test(a_communication_not_appropriate_gives_no_duty) :-
    recipients_of(recipient_communication_not_appropriate, no_duty).
test(an_essential_entity_band) :-
    consequence_of(notifiable_essential_entity, sanctionable(article_38_8_a, essential_entity_band)).
test(an_important_entity_band) :-
    consequence_of(notifiable_important_entity, sanctionable(article_38_8_a, important_entity_band)).
test(a_public_administration_without_repetition) :-
    consequence_of(public_administration_without_repetition, sanctionable_only_on_specific_repetition).
test(a_public_administration_with_repetition) :-
    consequence_of(public_administration_with_repetition, sanctionable(article_38_8_a, public_administration_essential_band)).
test(out_of_class_has_no_consequence) :-
    consequence_of(neither_class_entity, no_duty).
test(a_classed_entity_may_notify_an_insignificant_incident) :-
    voluntary_notification_possible([attribute(entity_class, essential_entity)], incident_not_significant, possible(csirt_italia), _).
test(a_classed_entity_significant_incident_is_not_voluntary) :-
    voluntary_notification_possible([attribute(entity_class, essential_entity)], significant_incident, not_provided_for, _).
test(another_entity_may_notify_a_significant_incident) :-
    voluntary_notification_possible([attribute(entity_class, neither)], significant_incident, possible(csirt_italia), _).
test(another_entity_insignificant_incident_is_not_provided_for) :-
    voluntary_notification_possible([attribute(entity_class, neither)], incident_not_significant, not_provided_for, _).
test(a_near_miss_needs_no_class) :-
    voluntary_notification_possible([], near_miss, possible(csirt_italia), _).
test(an_incident_needs_the_class) :-
    voluntary_notification_possible([], incident_not_significant, indeterminate([entity_class]), []).

test(an_essential_entity_is_not_out_of_class, fail) :-
    duty_of(notifiable_essential_entity, not_notifiable(not_in_class)).
test(a_neither_entity_need_not_notify, fail) :-
    duty_of(neither_class_entity, notifiable).
test(base_is_not_outside_jurisdiction, fail) :-
    duty_of(notifiable_essential_entity, not_notifiable(not_under_italian_jurisdiction)).
test(base_is_not_article_4, fail) :-
    duty_of(notifiable_essential_entity, not_notifiable(excluded_article_4)).
test(base_is_not_exempted, fail) :-
    duty_of(notifiable_essential_entity, not_notifiable(exempted_from_regulation_2022_2554_article_3_15)).
test(base_is_not_dora_sector, fail) :-
    duty_of(notifiable_essential_entity, not_notifiable(dora_sector_article_3_14)).
test(base_is_not_domain_registration_only, fail) :-
    duty_of(notifiable_essential_entity, not_notifiable(domain_registration_only_article_32_3)).
test(base_is_not_a_perimeter_system, fail) :-
    duty_of(notifiable_essential_entity, not_notifiable(perimeter_system_article_33_1_b)).
test(base_obligations_apply, fail) :-
    duty_of(notifiable_essential_entity, not_notifiable(obligations_not_yet_applicable)).
test(base_is_an_incident, fail) :-
    duty_of(notifiable_essential_entity, not_notifiable(not_an_incident)).
test(losses_to_others_alone_are_not_insignificant, fail) :-
    duty_of(incident_with_losses_to_others_only, not_notifiable(_)).
test(base_is_not_perimeter_notified, fail) :-
    duty_of(notifiable_essential_entity, not_notifiable(perimeter_notification_article_33_1_c)).
test(base_is_not_insignificant, fail) :-
    significance_of(notifiable_essential_entity, not_significant).
test(base_asks_for_nothing, fail) :-
    duty_of(notifiable_essential_entity, indeterminate(_)).
test(base_does_not_refer, fail) :-
    duty_of(notifiable_essential_entity, needs_legal_review(_, _)).
test(base_notification_is_not_within_24_hours, fail) :-
    steps_of(notifiable_essential_entity, steps([_, step_due(incident_notification, hours_after_awareness(24), csirt_italia, _), _])).
test(trust_provider_notification_is_not_within_72_hours, fail) :-
    steps_of(trust_service_provider_affected, steps([_, step_due(incident_notification, hours_after_awareness(72), csirt_italia, _), _])).
test(base_has_a_duty_to_notify, fail) :-
    steps_of(notifiable_essential_entity, no_notification_duty).
test(pre_notification_indications_are_not_always, fail) :-
    notification_content([], pre_notification, items([item(whether_unlawful_or_malicious_acts, always, _)|_]), _).
test(pre_notification_at_25_hours_is_not_on_time, fail) :-
    notification_step_timeliness([attribute(step_without_undue_delay, true)], pre_notification, 25, on_time, _).
test(within_the_hours_with_undue_delay_is_not_on_time, fail) :-
    notification_step_timeliness([attribute(step_without_undue_delay, false)], pre_notification, 10, on_time, _).
test(a_month_from_31_january_does_not_end_3_march, fail) :-
    report_period_end([], final_report, date(2027, 1, 31), ends(date(2027, 3, 3)), _).
test(the_day_after_the_end_is_not_met_negative, fail) :-
    report_deadline_met([], final_report, date(2027, 1, 31), date(2027, 3, 1), met, _).
test(base_has_a_duty_towards_recipients, fail) :-
    recipients_of(notifiable_essential_entity, no_duty).
test(a_communication_not_appropriate_owes_nothing, fail) :-
    recipients_of(recipient_communication_not_appropriate, must_inform_recipients(_)).
test(an_essential_entity_is_not_in_the_important_band, fail) :-
    consequence_of(notifiable_essential_entity, sanctionable(article_38_8_a, important_entity_band)).
test(a_public_administration_without_repetition_has_no_band, fail) :-
    consequence_of(public_administration_without_repetition, sanctionable(_, _)).
test(a_classed_entity_significant_incident_is_not_possible, fail) :-
    voluntary_notification_possible([attribute(entity_class, essential_entity)], significant_incident, possible(_), _).

cp_test_names([the_status_table_has_a_near_miss_atom, the_baseline_profile_yields_exactly_one_status, an_essential_entity_must_notify, a_neither_entity_is_out_of_class, outside_jurisdiction_ground, article_4_ground, regulation_2022_2554_exemption_ground, dora_sector_ground, domain_registration_ground, perimeter_system_ground, obligations_not_yet_applicable_ground, a_near_miss_is_not_an_incident, an_incident_without_impact_is_not_significant, losses_to_others_alone_make_it_notifiable, perimeter_notified_ground, base_is_significant, no_impact_is_not_significant, a_missing_class_is_asked_for, an_absent_application_refers, differing_terms_refer, differing_terms_settle_a_scope_ground_alone, an_unsure_event_goes_to_a_lawyer, an_unsure_letter_a_goes_to_a_lawyer, base_notification_within_72_hours, trust_provider_notification_within_24_hours, out_of_class_has_no_steps, pre_notification_indications_are_where_possible, pre_notification_at_24_hours_is_on_time, pre_notification_at_25_hours_is_late, notification_at_72_hours_is_on_time, notification_at_73_hours_is_late, affected_trust_provider_at_25_hours_is_late, unaffected_trust_provider_at_25_hours_is_on_time, within_the_hours_with_undue_delay_is_late, an_unsure_delay_goes_to_a_lawyer, between_24_and_72_hours_asks_for_the_trust_key, a_month_from_31_january_ends_28_february, a_month_from_31_january_in_a_leap_year_ends_29_february, the_end_day_is_met, the_day_after_the_end_is_not_met, december_9999_has_no_representable_end, november_9999_has_an_end, base_must_inform_recipients_of_the_incident, a_communication_not_appropriate_gives_no_duty, an_essential_entity_band, an_important_entity_band, a_public_administration_without_repetition, a_public_administration_with_repetition, out_of_class_has_no_consequence, a_classed_entity_may_notify_an_insignificant_incident, a_classed_entity_significant_incident_is_not_voluntary, another_entity_may_notify_a_significant_incident, another_entity_insignificant_incident_is_not_provided_for, a_near_miss_needs_no_class, an_incident_needs_the_class]).
cp_test_fail_names([an_essential_entity_is_not_out_of_class, a_neither_entity_need_not_notify, base_is_not_outside_jurisdiction, base_is_not_article_4, base_is_not_exempted, base_is_not_dora_sector, base_is_not_domain_registration_only, base_is_not_a_perimeter_system, base_obligations_apply, base_is_an_incident, losses_to_others_alone_are_not_insignificant, base_is_not_perimeter_notified, base_is_not_insignificant, base_asks_for_nothing, base_does_not_refer, base_notification_is_not_within_24_hours, trust_provider_notification_is_not_within_72_hours, base_has_a_duty_to_notify, pre_notification_indications_are_not_always, pre_notification_at_25_hours_is_not_on_time, within_the_hours_with_undue_delay_is_not_on_time, a_month_from_31_january_does_not_end_3_march, the_day_after_the_end_is_not_met_negative, base_has_a_duty_towards_recipients, a_communication_not_appropriate_owes_nothing, an_essential_entity_is_not_in_the_important_band, a_public_administration_without_repetition_has_no_band, a_classed_entity_significant_incident_is_not_possible]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
