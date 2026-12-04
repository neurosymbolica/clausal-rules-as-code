% SPDX-License-Identifier: EUPL-1.2
:- module(m__it_cybersecurity_nis2_decree_incident_notification_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__it_cybersecurity_nis2_decree_incident_notification_nis2_decree_incident_notification, [decide_nis2_decree_incident_notification/2, nis2_decree_incident_notification_status/2, nis2_decree_incident_notification_checklist/2, nis2_decree_incident_notification_decision_resolvable/1, nis2_decree_incident_notification_status_values/1, incident_significance/3, incident_notification_duty/4, incident_notification_steps/3, notification_content/4, notification_step_timeliness/5, report_period_end/5, report_deadline_met/6, recipient_information_duty/4, missed_notification_consequence/4, voluntary_notification_possible/4, whether_unlawful_or_malicious_acts/0, whether_cross_border_impact/0, relevant_status_updates/0, detailed_description_with_severity_and_impact/0, type_of_threat_or_root_cause/0, mitigation_measures_applied_and_ongoing/0, progress_of_the_incident/0, near_miss/0]).
:- use_module(m__it_cybersecurity_nis2_decree_incident_notification_fixtures, [nis2_decree_incident_notification_subject/1, nis2_decree_incident_notification_profile_for/2, nis2_decree_incident_notification_assess/2]).
:- use_module(m__it_cybersecurity_nis2_decree_incident_notification_kernel, [nis2_decree_incident_notification_input_problems/2]).

expected_status(notifiable_essential_entity, notifiable).
expected_status(notifiable_important_entity, notifiable).
expected_status(neither_class_entity, not_notifiable(not_in_class)).
expected_status(outside_italian_jurisdiction, not_notifiable(not_under_italian_jurisdiction)).
expected_status(article_4_security_body, not_notifiable(excluded_article_4)).
expected_status(exempted_from_regulation_2022_2554_entity, not_notifiable(exempted_from_regulation_2022_2554_article_3_15)).
expected_status(dora_sector_entity_of_annex_i, not_notifiable(dora_sector_article_3_14)).
expected_status(domain_registration_only_entity, not_notifiable(domain_registration_only_article_32_3)).
expected_status(perimeter_listed_system_incident, not_notifiable(perimeter_system_article_33_1_b)).
expected_status(obligations_not_yet_applicable_entity, not_notifiable(obligations_not_yet_applicable)).
expected_status(near_miss_event, not_notifiable(not_an_incident)).
expected_status(incident_without_significant_impact, not_notifiable(not_significant)).
expected_status(incident_with_losses_to_others_only, notifiable).
expected_status(perimeter_notified_incident, not_notifiable(perimeter_notification_article_33_1_c)).
expected_status(class_not_stated, indeterminate([entity_class])).
expected_status(trust_service_provider_affected, notifiable).
expected_status(ongoing_incident_with_interim_report, notifiable).
expected_status(public_administration_without_repetition, notifiable).
expected_status(public_administration_with_repetition, notifiable).
expected_status(important_public_administration_with_repetition, notifiable).
expected_status(recipient_communication_not_appropriate, notifiable).
expected_status(threat_to_recipients, notifiable).

all_expected([]).
all_expected([Subject|Subjects]) :-
    expected_status(Subject, Expected),
    nis2_decree_incident_notification_assess(Subject, nis2_decree_incident_notification_verdict(Status, _)),
    Status == Expected,
    all_expected(Subjects).

single_answer_everywhere([]).
single_answer_everywhere([Subject|Subjects]) :-
    nis2_decree_incident_notification_profile_for(Subject, Profile),
    findall(Result, incident_notification_duty(Profile, Result, _, _), Duties),
    length(Duties, 1),
    findall(Result, incident_notification_steps(Profile, Result, _), Steps),
    length(Steps, 1),
    findall(Result, recipient_information_duty(Profile, Result, _, _), Recipients),
    length(Recipients, 1),
    findall(Result, missed_notification_consequence(Profile, Result, _, _), Consequences),
    length(Consequences, 1),
    findall(Result, incident_significance(Profile, Result, _), Significances),
    length(Significances, 1),
    single_answer_everywhere(Subjects).

all_resolve([], _).
all_resolve([Subject|Subjects], StatusValues) :-
    nis2_decree_incident_notification_assess(Subject, nis2_decree_incident_notification_verdict(Status, _)),
    functor(Status, Name, _),
    member(Name, StatusValues),
    nis2_decree_incident_notification_profile_for(Subject, Profile),
    nis2_decree_incident_notification_decision_resolvable(Profile),
    all_resolve(Subjects, StatusValues).

test(every_subject_resolves_to_a_declared_status) :-
    findall(Subject, nis2_decree_incident_notification_subject(Subject), Subjects),
    nis2_decree_incident_notification_status_values(StatusValues),
    all_resolve(Subjects, StatusValues).
test(every_tabled_subject_gets_its_expected_status) :-
    findall(Subject, expected_status(Subject, _), Subjects),
    all_expected(Subjects).
test(every_query_yields_one_answer_on_every_subject) :-
    findall(Subject, nis2_decree_incident_notification_subject(Subject), Subjects),
    single_answer_everywhere(Subjects).
test(notifiable_essential_entity_is_notifiable) :-
    nis2_decree_incident_notification_assess(notifiable_essential_entity, nis2_decree_incident_notification_verdict(notifiable, Citations)),
    length(Citations, 18),
    member(cite(it_dlgs_138_2024_art_25_1), Citations).
test(neither_class_entity_is_not_in_class) :-
    nis2_decree_incident_notification_assess(neither_class_entity, nis2_decree_incident_notification_verdict(not_notifiable(not_in_class), [_|_])).
test(outside_jurisdiction_ground) :-
    nis2_decree_incident_notification_status_of(outside_italian_jurisdiction, not_notifiable(not_under_italian_jurisdiction)).
test(article_4_ground) :-
    nis2_decree_incident_notification_status_of(article_4_security_body, not_notifiable(excluded_article_4)).
test(regulation_2022_2554_ground) :-
    nis2_decree_incident_notification_status_of(exempted_from_regulation_2022_2554_entity, not_notifiable(exempted_from_regulation_2022_2554_article_3_15)).
test(dora_sector_ground) :-
    nis2_decree_incident_notification_status_of(dora_sector_entity_of_annex_i, not_notifiable(dora_sector_article_3_14)).
test(domain_registration_ground) :-
    nis2_decree_incident_notification_status_of(domain_registration_only_entity, not_notifiable(domain_registration_only_article_32_3)).
test(perimeter_system_ground) :-
    nis2_decree_incident_notification_status_of(perimeter_listed_system_incident, not_notifiable(perimeter_system_article_33_1_b)).
test(not_yet_applicable_ground_carries_the_outside_fact) :-
    nis2_decree_incident_notification_profile_for(obligations_not_yet_applicable_entity, Profile),
    incident_notification_duty(Profile, not_notifiable(obligations_not_yet_applicable), [outside_fact(article_25_obligations_apply_to_entity, attested(false, _))], [_|_]).
test(near_miss_event_is_not_an_incident) :-
    nis2_decree_incident_notification_status_of(near_miss_event, not_notifiable(not_an_incident)).
test(no_letter_met_is_not_significant) :-
    nis2_decree_incident_notification_status_of(incident_without_significant_impact, not_notifiable(not_significant)).
test(letter_b_alone_is_notifiable) :-
    nis2_decree_incident_notification_status_of(incident_with_losses_to_others_only, notifiable).
test(perimeter_notified_incident_ground) :-
    nis2_decree_incident_notification_status_of(perimeter_notified_incident, not_notifiable(perimeter_notification_article_33_1_c)).
test(missing_class_is_asked_for) :-
    nis2_decree_incident_notification_assess(class_not_stated, nis2_decree_incident_notification_verdict(indeterminate([entity_class]), [])).
test(absent_application_refers) :-
    nis2_decree_incident_notification_status_of(application_not_stated, needs_legal_review(cross_reference_unresolved(cite(it_dlgs_138_2024_art_42_1_c), cite(it_dlgs_138_2024_article_25_application_statement)), [resolution(cite(it_dlgs_138_2024_article_25_application_statement), not_attempted), inputs_relied_on(Pairs)])),
    last(Pairs, acn_terms_under_article_31_differ - false),
    member(article_25_obligations_apply_to_entity - absent, Pairs).
test(acn_terms_attested_true_refers) :-
    nis2_decree_incident_notification_status_of(acn_terms_stated_to_differ, needs_legal_review(cross_reference_unresolved(cite(it_dlgs_138_2024_art_31_2), cite(it_dlgs_138_2024_acn_determination_terms_statement)), [resolution(cite(it_dlgs_138_2024_acn_determination_terms_statement), not_attempted), inputs_relied_on(Pairs)])),
    last(Pairs, acn_terms_under_article_31_differ - true).
test(acn_terms_absent_refers) :-
    nis2_decree_incident_notification_status_of(acn_terms_not_stated, needs_legal_review(cross_reference_unresolved(cite(it_dlgs_138_2024_art_31_2), cite(it_dlgs_138_2024_acn_determination_terms_statement)), [resolution(cite(it_dlgs_138_2024_acn_determination_terms_statement), not_attempted), inputs_relied_on(Pairs)])),
    last(Pairs, acn_terms_under_article_31_differ - absent).
test(unsure_event_goes_to_a_lawyer) :-
    nis2_decree_incident_notification_status_of(event_unsure, needs_legal_review(open_textured(event_is_incident, cite(it_dlgs_138_2024_art_2_1_t)), [inputs_relied_on(_)])).
test(unsure_disruption_goes_to_a_lawyer_with_its_pairs) :-
    nis2_decree_incident_notification_profile_for(disruption_unsure, Profile),
    incident_notification_duty(Profile, Result, Basis, Citations),
    Basis == [],
    Citations == [],
    Result == needs_legal_review(open_textured(serious_operational_disruption_or_financial_loss, cite(it_dlgs_138_2024_art_25_4_a)), [inputs_relied_on([entity_class - essential_entity, under_italian_jurisdiction - true, excluded_by_article_4 - false, exempted_from_regulation_2022_2554 - false, dora_sector_entity - false, domain_name_registration_services_only - false, perimeter_listed_system_only - false, perimeter_entity_incident_notified_under_dl_105 - false, event_is_incident - true, serious_operational_disruption_or_financial_loss - unsure, considerable_material_or_non_material_loss_to_others - false, article_25_obligations_apply_to_entity - true, acn_terms_under_article_31_differ - false])]).
test(status_projection_matches_the_verdict) :-
    nis2_decree_incident_notification_profile_for(notifiable_important_entity, Profile),
    nis2_decree_incident_notification_status(Profile, notifiable).
test(url_evidence_is_copied_into_the_basis) :-
    Attested = attested(false, attestation(host, recorded_at, stated_by_caller, url(address, retrieved_at))),
    scope_profile_with_application(Attested, Profile),
    nis2_decree_incident_notification_input_problems(Profile, []),
    incident_notification_duty(Profile, not_notifiable(obligations_not_yet_applicable), Basis, [_|_]),
    Basis == [outside_fact(article_25_obligations_apply_to_entity, attested(false, attestation(host, recorded_at, stated_by_caller, url(address, retrieved_at))))].
test(document_evidence_is_copied_into_the_basis) :-
    Attested = attested(false, attestation(host, recorded_at, stated_by_caller, document(upload_one, digest_one))),
    scope_profile_with_application(Attested, Profile),
    nis2_decree_incident_notification_input_problems(Profile, []),
    incident_notification_duty(Profile, not_notifiable(obligations_not_yet_applicable), Basis, _),
    Basis == [outside_fact(article_25_obligations_apply_to_entity, attested(false, attestation(host, recorded_at, stated_by_caller, document(upload_one, digest_one))))].
test(document_evidence_with_an_unbound_part_is_wrong_type) :-
    scope_profile_with_application(attested(true, attestation(host, recorded_at, stated_by_caller, document(_, digest_one))), Profile),
    nis2_decree_incident_notification_input_problems(Profile, [wrong_type(article_25_obligations_apply_to_entity)]).
test(provenance_is_a_result_constructor) :-
    Term = provenance(clause_one, [cite(it_dlgs_138_2024_art_25_1)]),
    functor(Term, provenance, 2).
test(checklist_is_cited_and_carries_the_duty) :-
    nis2_decree_incident_notification_profile_for(notifiable_essential_entity, Profile),
    nis2_decree_incident_notification_checklist(Profile, Items),
    length(Items, 9),
    member(item(entity_class, met, cite(it_dlgs_138_2024_art_6_3)), Items),
    member(item(incident_significance, met, cite(it_dlgs_138_2024_art_25_4)), Items),
    member(item(incident_notification_duty, notifiable, cite(it_dlgs_138_2024_art_25_1)), Items).
test(checklist_names_the_excluding_scope_key) :-
    nis2_decree_incident_notification_profile_for(article_4_security_body, Profile),
    nis2_decree_incident_notification_checklist(Profile, Items),
    member(item(excluded_by_article_4, unmet(excluded_article_4), cite(it_dlgs_138_2024_art_4_3)), Items).
test(checklist_reports_an_input_problem) :-
    nis2_decree_incident_notification_checklist(not_a_profile, [item(input_check, unmet(input_problems([wrong_type(profile)])), cite(it_dlgs_138_2024_art_25_1))]).
test(significance_of_the_base_incident) :-
    nis2_decree_incident_notification_profile_for(notifiable_essential_entity, Profile),
    incident_significance(Profile, significant, [_, _, _, _]).
test(significance_of_a_near_miss) :-
    nis2_decree_incident_notification_profile_for(near_miss_event, Profile),
    incident_significance(Profile, not_significant, [_|_]).
test(steps_of_an_ordinary_incident) :-
    nis2_decree_incident_notification_profile_for(notifiable_essential_entity, Profile),
    incident_notification_steps(Profile, Result, Citations),
    length(Citations, 27),
    Result == steps([step_due(pre_notification, hours_after_awareness(24), csirt_italia, cite(it_dlgs_138_2024_art_25_5_a)), step_due(incident_notification, hours_after_awareness(72), csirt_italia, cite(it_dlgs_138_2024_art_25_5_b)), step_due(final_report, months_after_notification_transmission(1), csirt_italia, cite(it_dlgs_138_2024_art_25_5_d))]).
test(steps_of_an_affected_trust_service_provider) :-
    nis2_decree_incident_notification_profile_for(trust_service_provider_affected, Profile),
    incident_notification_steps(Profile, Result, _),
    Result == steps([step_due(pre_notification, hours_after_awareness(24), csirt_italia, cite(it_dlgs_138_2024_art_25_5_a)), step_due(incident_notification, hours_after_awareness(24), csirt_italia, cite(it_dlgs_138_2024_art_25_6)), step_due(final_report, months_after_notification_transmission(1), csirt_italia, cite(it_dlgs_138_2024_art_25_5_d))]).
test(steps_of_an_ongoing_incident_with_interim_report) :-
    nis2_decree_incident_notification_profile_for(ongoing_incident_with_interim_report, Profile),
    incident_notification_steps(Profile, Result, _),
    Result == steps([step_due(pre_notification, hours_after_awareness(24), csirt_italia, cite(it_dlgs_138_2024_art_25_5_a)), step_due(incident_notification, hours_after_awareness(72), csirt_italia, cite(it_dlgs_138_2024_art_25_5_b)), step_due(interim_report, no_limit_stated_in_pinned_text, csirt_italia, cite(it_dlgs_138_2024_art_25_5_c)), step_due(final_report, months_after_notification_transmission(1), csirt_italia, cite(it_dlgs_138_2024_art_25_5_d)), step_due(monthly_progress_report, monthly, csirt_italia, cite(it_dlgs_138_2024_art_25_5_e)), step_due(final_report_after_handling, months_after_handling_conclusion(1), csirt_italia, cite(it_dlgs_138_2024_art_25_5_e))]).
test(steps_out_of_class) :-
    nis2_decree_incident_notification_profile_for(neither_class_entity, Profile),
    incident_notification_steps(Profile, no_notification_duty, [_|_]).
test(steps_for_a_perimeter_notified_incident) :-
    nis2_decree_incident_notification_profile_for(perimeter_notified_incident, Profile),
    incident_notification_steps(Profile, no_notification_duty, _).
test(content_of_the_final_report) :-
    notification_content([], final_report, items(Items), Citations),
    length(Items, 5),
    last(Items, item(information_to_determine_cross_border_impact, always, cite(it_dlgs_138_2024_art_25_2))),
    member(item(cross_border_impact, where_known, cite(it_dlgs_138_2024_art_25_5_d_4)), Items),
    length(Citations, 6).
test(content_of_the_incident_notification) :-
    notification_content([], incident_notification, items([item(update_of_pre_notification_information, where_possible, _), item(initial_assessment_with_severity_and_impact, where_possible, _), item(indicators_of_compromise, where_available, _), item(information_to_determine_cross_border_impact, always, _)]), _).
test(content_with_a_bad_step) :-
    notification_content([], quarterly_report, input_problems([wrong_type(content_step)]), []).
test(content_item_atoms_are_public) :-
    whether_unlawful_or_malicious_acts,
    whether_cross_border_impact,
    relevant_status_updates,
    detailed_description_with_severity_and_impact,
    type_of_threat_or_root_cause,
    mitigation_measures_applied_and_ongoing,
    progress_of_the_incident.
test(content_of_the_pre_notification_names_both_indications) :-
    notification_content([], pre_notification, Result, Citations),
    Result == items([item(whether_unlawful_or_malicious_acts, where_possible, cite(it_dlgs_138_2024_art_25_5_a)), item(whether_cross_border_impact, where_possible, cite(it_dlgs_138_2024_art_25_5_a)), item(information_to_determine_cross_border_impact, always, cite(it_dlgs_138_2024_art_25_2))]),
    Citations == [cite(it_dlgs_138_2024_art_25_5_a), cite(it_dlgs_138_2024_art_25_2)].
test(content_of_the_interim_report) :-
    notification_content([], interim_report, Result, _),
    Result == items([item(relevant_status_updates, always, cite(it_dlgs_138_2024_art_25_5_c)), item(information_to_determine_cross_border_impact, always, cite(it_dlgs_138_2024_art_25_2))]).
test(content_of_the_monthly_progress_report) :-
    notification_content([], monthly_progress_report, Result, _),
    Result == items([item(progress_of_the_incident, always, cite(it_dlgs_138_2024_art_25_5_e)), item(information_to_determine_cross_border_impact, always, cite(it_dlgs_138_2024_art_25_2))]).
test(content_of_the_final_report_after_handling) :-
    notification_content([], final_report_after_handling, items(Items), _),
    Items = [item(detailed_description_with_severity_and_impact, always, cite(it_dlgs_138_2024_art_25_5_d_1)), item(type_of_threat_or_root_cause, always, cite(it_dlgs_138_2024_art_25_5_d_2)), item(mitigation_measures_applied_and_ongoing, always, cite(it_dlgs_138_2024_art_25_5_d_3)), item(cross_border_impact, where_known, cite(it_dlgs_138_2024_art_25_5_d_4)), item(information_to_determine_cross_border_impact, always, cite(it_dlgs_138_2024_art_25_2))].
test(recipients_informed_of_the_incident) :-
    nis2_decree_incident_notification_profile_for(notifiable_essential_entity, Profile),
    recipient_information_duty(Profile, must_inform_recipients([significant_incident]), [outside_fact(article_25_obligations_apply_to_entity, _), outside_fact(acn_terms_under_article_31_differ, _)], [_|_]).
test(recipients_not_informed_when_not_appropriate) :-
    nis2_decree_incident_notification_profile_for(recipient_communication_not_appropriate, Profile),
    recipient_information_duty(Profile, no_duty, _, [_|_]).
test(recipients_informed_of_the_threat) :-
    nis2_decree_incident_notification_profile_for(threat_to_recipients, Profile),
    recipient_information_duty(Profile, must_inform_recipients([significant_incident, remedial_or_mitigation_measures, nature_of_threat]), _, _).
test(pre_notification_at_twenty_four_hours_is_on_time) :-
    notification_step_timeliness([attribute(step_without_undue_delay, true)], pre_notification, 24, on_time, [cite(it_dlgs_138_2024_art_25_5_a)]).
test(pre_notification_at_twenty_five_hours_is_late) :-
    notification_step_timeliness([attribute(step_without_undue_delay, true)], pre_notification, 25, late(hour_limit), [cite(it_dlgs_138_2024_art_25_5_a)]).
test(notification_at_seventy_two_hours_is_on_time) :-
    notification_step_timeliness([attribute(trust_service_provider, false), attribute(step_without_undue_delay, true)], incident_notification, 72, on_time, [_, _, _]).
test(notification_at_seventy_three_hours_is_late) :-
    notification_step_timeliness([attribute(trust_service_provider, false), attribute(step_without_undue_delay, true)], incident_notification, 73, late(hour_limit), _).
test(trust_service_notification_at_twenty_four_hours_is_on_time) :-
    notification_step_timeliness([attribute(trust_service_provider, true), attribute(incident_affects_trust_services, true), attribute(step_without_undue_delay, true)], incident_notification, 24, on_time, _).
test(trust_service_notification_at_twenty_five_hours_is_late) :-
    notification_step_timeliness([attribute(trust_service_provider, true), attribute(incident_affects_trust_services, true), attribute(step_without_undue_delay, true)], incident_notification, 25, late(hour_limit), _).
test(notification_after_twenty_four_hours_asks_for_the_trust_key) :-
    notification_step_timeliness([attribute(step_without_undue_delay, true)], incident_notification, 25, indeterminate([trust_service_provider]), []).
test(within_the_hours_but_with_undue_delay) :-
    notification_step_timeliness([attribute(step_without_undue_delay, false)], pre_notification, 10, late(undue_delay), _).
test(unsure_undue_delay_goes_to_a_lawyer) :-
    notification_step_timeliness([attribute(step_without_undue_delay, unsure)], pre_notification, 5, Result, Citations),
    Citations == [],
    Result == needs_legal_review(open_textured(step_without_undue_delay, cite(it_dlgs_138_2024_art_25_5_a)), [inputs_relied_on([notification_step - pre_notification, hours_elapsed - 5, step_without_undue_delay - unsure])]).
test(negative_hours_are_an_input_problem) :-
    notification_step_timeliness([], pre_notification, -1, input_problems([wrong_type(hours_elapsed)]), []).
test(one_month_from_the_last_of_january_2027) :-
    report_period_end([], final_report, date(2027, 1, 31), ends(date(2027, 2, 28)), [cite(it_dlgs_138_2024_art_25_5_d)]).
test(one_month_from_the_last_of_january_2028) :-
    report_period_end([], final_report, date(2028, 1, 31), ends(date(2028, 2, 29)), _).
test(one_month_in_a_century_year_without_leap_day) :-
    report_period_end([], final_report, date(1900, 1, 31), ends(date(1900, 2, 28)), _).
test(one_month_from_mid_march) :-
    report_period_end([], final_report_after_handling, date(2027, 3, 15), ends(date(2027, 4, 15)), [cite(it_dlgs_138_2024_art_25_5_e)]).
test(one_month_in_november_9999_is_representable) :-
    report_period_end([], final_report, date(9999, 11, 30), ends(date(9999, 12, 30)), _).
test(one_month_in_december_9999_is_not_representable) :-
    report_period_end([], final_report, date(9999, 12, 1), no_representable_end, _).
test(report_on_the_end_day_is_met) :-
    report_deadline_met([], final_report, date(2027, 3, 15), date(2027, 4, 15), met, [cite(it_dlgs_138_2024_art_25_5_d)]).
test(report_the_day_after_is_not_met) :-
    report_deadline_met([], final_report, date(2027, 3, 15), date(2027, 4, 16), not_met, _).
test(an_unreal_day_is_an_input_problem) :-
    report_period_end([], final_report, date(2027, 2, 29), input_problems([wrong_type(start_date)]), []).
test(an_unreal_action_day_is_an_input_problem) :-
    report_deadline_met([], final_report, date(2027, 3, 15), date(2027, 4, 31), input_problems([wrong_type(action_date)]), []).
test(essential_entity_band) :-
    nis2_decree_incident_notification_profile_for(notifiable_essential_entity, Profile),
    missed_notification_consequence(Profile, sanctionable(article_38_8_a, essential_entity_band), [_, _], Citations),
    length(Citations, 26).
test(important_entity_band) :-
    nis2_decree_incident_notification_profile_for(notifiable_important_entity, Profile),
    missed_notification_consequence(Profile, sanctionable(article_38_8_a, important_entity_band), _, _).
test(public_administration_without_repetition) :-
    nis2_decree_incident_notification_profile_for(public_administration_without_repetition, Profile),
    missed_notification_consequence(Profile, sanctionable_only_on_specific_repetition, [_, _, power(verification_and_inspection_powers_for_twelve_months, cite(it_dlgs_138_2024_art_38_14))], [_|_]).
test(public_administration_essential_band) :-
    nis2_decree_incident_notification_profile_for(public_administration_with_repetition, Profile),
    missed_notification_consequence(Profile, sanctionable(article_38_8_a, public_administration_essential_band), [_, _, power(verification_and_inspection_powers_for_twelve_months, _)], _).
test(public_administration_important_band) :-
    nis2_decree_incident_notification_profile_for(important_public_administration_with_repetition, Profile),
    missed_notification_consequence(Profile, sanctionable(article_38_8_a, public_administration_important_band), _, _).
test(no_consequence_without_a_duty) :-
    nis2_decree_incident_notification_profile_for(neither_class_entity, Profile),
    missed_notification_consequence(Profile, no_duty, [], [_|_]).
test(voluntary_cyber_threat_without_a_class) :-
    voluntary_notification_possible([], cyber_threat, possible(csirt_italia), [_, _, _, _, _]).
test(near_miss_atom_is_public) :-
    near_miss.
test(voluntary_near_miss_without_a_class) :-
    voluntary_notification_possible([], near_miss, possible(csirt_italia), [_, _, _, _, _]).
test(voluntary_near_miss_of_a_classed_entity) :-
    voluntary_notification_possible([attribute(entity_class, essential_entity)], near_miss, possible(csirt_italia), _).
test(voluntary_near_miss_of_another_entity) :-
    voluntary_notification_possible([attribute(entity_class, neither)], near_miss, possible(csirt_italia), _).
test(voluntary_significant_incident_of_a_classed_entity) :-
    voluntary_notification_possible([attribute(entity_class, essential_entity)], significant_incident, not_provided_for, _).
test(voluntary_minor_incident_of_a_classed_entity) :-
    voluntary_notification_possible([attribute(entity_class, important_entity)], incident_not_significant, possible(csirt_italia), _).
test(voluntary_significant_incident_of_another_entity) :-
    voluntary_notification_possible([attribute(entity_class, neither)], significant_incident, possible(csirt_italia), _).
test(voluntary_bad_subject) :-
    voluntary_notification_possible([], rumour, input_problems([wrong_type(subject)]), []).
test(input_check_well_formed_fixture) :-
    nis2_decree_incident_notification_profile_for(notifiable_essential_entity, Profile),
    nis2_decree_incident_notification_input_problems(Profile, []).
test(input_check_not_a_list) :-
    nis2_decree_incident_notification_input_problems(not_a_profile, [wrong_type(profile)]).
test(input_check_duplicate_key) :-
    nis2_decree_incident_notification_input_problems([attribute(event_is_incident, true), attribute(event_is_incident, false)], [duplicate_key(event_is_incident)]).
test(input_check_wrong_type_and_unknown_key) :-
    nis2_decree_incident_notification_input_problems([attribute(colour, blue), attribute(entity_class, large)], [wrong_type(entity_class), unknown_key(colour)]).
test(input_check_unbound_key_is_reported_as_itself) :-
    nis2_decree_incident_notification_input_problems([attribute(Key, value)], [unknown_key(Reported)]),
    Reported == Key.
test(input_check_unbound_value_is_wrong_type) :-
    nis2_decree_incident_notification_input_problems([attribute(entity_class, _)], [wrong_type(entity_class)]).
test(input_problem_answers_the_duty_query) :-
    incident_notification_duty([attribute(entity_class, large)], input_problems([wrong_type(entity_class)]), [], []).

test(notifiable_essential_entity_is_not_excluded, fail) :-
    nis2_decree_incident_notification_assess(notifiable_essential_entity, nis2_decree_incident_notification_verdict(not_notifiable(_), _)).
test(neither_class_entity_is_not_notifiable, fail) :-
    nis2_decree_incident_notification_assess(neither_class_entity, nis2_decree_incident_notification_verdict(notifiable, _)).
test(near_miss_event_is_not_notifiable, fail) :-
    nis2_decree_incident_notification_status_of(near_miss_event, notifiable).
test(significance_of_a_near_miss_is_not_significant, fail) :-
    nis2_decree_incident_notification_profile_for(near_miss_event, Profile),
    incident_significance(Profile, significant, _).
test(steps_out_of_class_are_not_listed, fail) :-
    nis2_decree_incident_notification_profile_for(neither_class_entity, Profile),
    incident_notification_steps(Profile, steps(_), _).
test(interim_report_has_no_progress_item, fail) :-
    notification_content([], interim_report, items(Items), _),
    member(item(progress_of_the_incident, _, _), Items).
test(recipients_not_informed_is_not_a_duty_to_inform, fail) :-
    nis2_decree_incident_notification_profile_for(recipient_communication_not_appropriate, Profile),
    recipient_information_duty(Profile, must_inform_recipients(_), _, _).
test(pre_notification_at_twenty_five_hours_is_not_on_time, fail) :-
    notification_step_timeliness([attribute(step_without_undue_delay, true)], pre_notification, 25, on_time, _).
test(report_the_day_after_is_not_met_negative, fail) :-
    report_deadline_met([], final_report, date(2027, 3, 15), date(2027, 4, 16), met, _).
test(public_administration_without_repetition_is_not_banded, fail) :-
    nis2_decree_incident_notification_profile_for(public_administration_without_repetition, Profile),
    missed_notification_consequence(Profile, sanctionable(_, _), _, _).
test(voluntary_near_miss_is_never_not_provided_for, fail) :-
    voluntary_notification_possible([attribute(entity_class, neither)], near_miss, not_provided_for, _).

nis2_decree_incident_notification_status_of(Subject, Status) :-
    nis2_decree_incident_notification_profile_for(Subject, Profile),
    nis2_decree_incident_notification_status(Profile, Status).

scope_profile_with_application(Attested, [attribute(entity_class, essential_entity), attribute(under_italian_jurisdiction, true), attribute(excluded_by_article_4, false), attribute(exempted_from_regulation_2022_2554, false), attribute(dora_sector_entity, false), attribute(domain_name_registration_services_only, false), attribute(perimeter_listed_system_only, false), attribute(article_25_obligations_apply_to_entity, Attested)]).

cp_test_names([every_subject_resolves_to_a_declared_status, every_tabled_subject_gets_its_expected_status, every_query_yields_one_answer_on_every_subject, notifiable_essential_entity_is_notifiable, neither_class_entity_is_not_in_class, outside_jurisdiction_ground, article_4_ground, regulation_2022_2554_ground, dora_sector_ground, domain_registration_ground, perimeter_system_ground, not_yet_applicable_ground_carries_the_outside_fact, near_miss_event_is_not_an_incident, no_letter_met_is_not_significant, letter_b_alone_is_notifiable, perimeter_notified_incident_ground, missing_class_is_asked_for, absent_application_refers, acn_terms_attested_true_refers, acn_terms_absent_refers, unsure_event_goes_to_a_lawyer, unsure_disruption_goes_to_a_lawyer_with_its_pairs, status_projection_matches_the_verdict, url_evidence_is_copied_into_the_basis, document_evidence_is_copied_into_the_basis, document_evidence_with_an_unbound_part_is_wrong_type, provenance_is_a_result_constructor, checklist_is_cited_and_carries_the_duty, checklist_names_the_excluding_scope_key, checklist_reports_an_input_problem, significance_of_the_base_incident, significance_of_a_near_miss, steps_of_an_ordinary_incident, steps_of_an_affected_trust_service_provider, steps_of_an_ongoing_incident_with_interim_report, steps_out_of_class, steps_for_a_perimeter_notified_incident, content_of_the_final_report, content_of_the_incident_notification, content_with_a_bad_step, content_item_atoms_are_public, content_of_the_pre_notification_names_both_indications, content_of_the_interim_report, content_of_the_monthly_progress_report, content_of_the_final_report_after_handling, recipients_informed_of_the_incident, recipients_not_informed_when_not_appropriate, recipients_informed_of_the_threat, pre_notification_at_twenty_four_hours_is_on_time, pre_notification_at_twenty_five_hours_is_late, notification_at_seventy_two_hours_is_on_time, notification_at_seventy_three_hours_is_late, trust_service_notification_at_twenty_four_hours_is_on_time, trust_service_notification_at_twenty_five_hours_is_late, notification_after_twenty_four_hours_asks_for_the_trust_key, within_the_hours_but_with_undue_delay, unsure_undue_delay_goes_to_a_lawyer, negative_hours_are_an_input_problem, one_month_from_the_last_of_january_2027, one_month_from_the_last_of_january_2028, one_month_in_a_century_year_without_leap_day, one_month_from_mid_march, one_month_in_november_9999_is_representable, one_month_in_december_9999_is_not_representable, report_on_the_end_day_is_met, report_the_day_after_is_not_met, an_unreal_day_is_an_input_problem, an_unreal_action_day_is_an_input_problem, essential_entity_band, important_entity_band, public_administration_without_repetition, public_administration_essential_band, public_administration_important_band, no_consequence_without_a_duty, voluntary_cyber_threat_without_a_class, near_miss_atom_is_public, voluntary_near_miss_without_a_class, voluntary_near_miss_of_a_classed_entity, voluntary_near_miss_of_another_entity, voluntary_significant_incident_of_a_classed_entity, voluntary_minor_incident_of_a_classed_entity, voluntary_significant_incident_of_another_entity, voluntary_bad_subject, input_check_well_formed_fixture, input_check_not_a_list, input_check_duplicate_key, input_check_wrong_type_and_unknown_key, input_check_unbound_key_is_reported_as_itself, input_check_unbound_value_is_wrong_type, input_problem_answers_the_duty_query]).
cp_test_fail_names([notifiable_essential_entity_is_not_excluded, neither_class_entity_is_not_notifiable, near_miss_event_is_not_notifiable, significance_of_a_near_miss_is_not_significant, steps_out_of_class_are_not_listed, interim_report_has_no_progress_item, recipients_not_informed_is_not_a_duty_to_inform, pre_notification_at_twenty_five_hours_is_not_on_time, report_the_day_after_is_not_met_negative, public_administration_without_repetition_is_not_banded, voluntary_near_miss_is_never_not_provided_for]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
