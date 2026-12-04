% SPDX-License-Identifier: EUPL-1.2
:- module(m__it_cybersecurity_nis2_decree_incident_notification_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__it_cybersecurity_nis2_decree_incident_notification_nis2_decree_incident_notification, [decide_nis2_decree_incident_notification/2, nis2_decree_incident_notification_status/2, nis2_decree_incident_notification_checklist/2, incident_notification_duty/4, incident_notification_steps/3, notification_content/4, report_period_end/5, recipient_information_duty/4, missed_notification_consequence/4]).
:- use_module(m__it_cybersecurity_nis2_decree_incident_notification_fixtures, [nis2_decree_incident_notification_subject/1, nis2_decree_incident_notification_profile_for/2]).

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
expected_status(application_not_stated, needs_legal_review(cross_reference_unresolved(cite(it_dlgs_138_2024_art_42_1_c), cite(it_dlgs_138_2024_article_25_application_statement)), _)).
expected_status(acn_terms_stated_to_differ, needs_legal_review(cross_reference_unresolved(cite(it_dlgs_138_2024_art_31_2), cite(it_dlgs_138_2024_acn_determination_terms_statement)), _)).
expected_status(acn_terms_not_stated, needs_legal_review(cross_reference_unresolved(cite(it_dlgs_138_2024_art_31_2), cite(it_dlgs_138_2024_acn_determination_terms_statement)), _)).
expected_status(event_unsure, needs_legal_review(open_textured(event_is_incident, cite(it_dlgs_138_2024_art_2_1_t)), _)).
expected_status(disruption_unsure, needs_legal_review(open_textured(serious_operational_disruption_or_financial_loss, cite(it_dlgs_138_2024_art_25_4_a)), _)).
expected_status(trust_service_provider_affected, notifiable).
expected_status(ongoing_incident_with_interim_report, notifiable).
expected_status(public_administration_without_repetition, notifiable).
expected_status(public_administration_with_repetition, notifiable).
expected_status(important_public_administration_with_repetition, notifiable).
expected_status(recipient_communication_not_appropriate, notifiable).
expected_status(threat_to_recipients, notifiable).

status_matches(Subject) :-
    expected_status(Subject, Pattern),
    nis2_decree_incident_notification_profile_for(Subject, Profile),
    findall(Status, nis2_decree_incident_notification_status(Profile, Status), [Single]),
    subsumes_term(Pattern, Single).

attestation_true(attested(true, attestation(host, recorded_at, stated_by_caller, none))).

attestation_false(attested(false, attestation(host, recorded_at, stated_by_caller, none))).

both_facts([outside_fact(article_25_obligations_apply_to_entity, Application), outside_fact(acn_terms_under_article_31_differ, Terms)]) :-
    attestation_true(Application),
    attestation_false(Terms).

cited_item(item(_, _, cite(_))).

test(the_expected_table_covers_every_subject) :-
    findall(Subject, nis2_decree_incident_notification_subject(Subject), Subjects),
    clausal_msort(Subjects, SortedSubjects),
    findall(Subject, expected_status(Subject, _), Expected),
    clausal_msort(Expected, SortedSubjects).
test(every_subject_reads_out_its_expected_status_once) :-
    findall(Subject, expected_status(Subject, _), Expected),
    findall(Subject, status_matches(Subject), Matched),
    Matched == Expected.
test(the_verdict_carries_a_citation) :-
    nis2_decree_incident_notification_profile_for(notifiable_essential_entity, Profile),
    decide_nis2_decree_incident_notification(Profile, nis2_decree_incident_notification_verdict(notifiable, [_FirstCitation|_OtherCitations])).
test(the_notifiable_basis_copies_both_outside_facts) :-
    nis2_decree_incident_notification_profile_for(notifiable_essential_entity, Profile),
    findall(Result - Basis, incident_notification_duty(Profile, Result, Basis, _), [Answer]),
    both_facts(Expected),
    Answer == notifiable - Expected.
test(the_absent_terms_referral_lists_its_pairs) :-
    nis2_decree_incident_notification_profile_for(acn_terms_not_stated, Profile),
    incident_notification_duty(Profile, Result, Basis, Citations),
    Result == needs_legal_review(cross_reference_unresolved(cite(it_dlgs_138_2024_art_31_2), cite(it_dlgs_138_2024_acn_determination_terms_statement)), [resolution(cite(it_dlgs_138_2024_acn_determination_terms_statement), not_attempted), inputs_relied_on([entity_class - essential_entity, under_italian_jurisdiction - true, excluded_by_article_4 - false, exempted_from_regulation_2022_2554 - false, dora_sector_entity - false, domain_name_registration_services_only - false, perimeter_listed_system_only - false, perimeter_entity_incident_notified_under_dl_105 - false, event_is_incident - true, serious_operational_disruption_or_financial_loss - true, considerable_material_or_non_material_loss_to_others - false, article_25_obligations_apply_to_entity - true, acn_terms_under_article_31_differ - absent])]),
    Basis == [],
    Citations == [].
test(the_checklist_cites_every_item) :-
    nis2_decree_incident_notification_profile_for(notifiable_essential_entity, Profile),
    findall(Items, nis2_decree_incident_notification_checklist(Profile, Items), [Items]),
    length(Items, 9),
    maplist(cited_item, Items).
test(the_ordinary_steps_are_read_out) :-
    nis2_decree_incident_notification_profile_for(notifiable_essential_entity, Profile),
    findall(Result, incident_notification_steps(Profile, Result, _), [Result]),
    Result == steps([step_due(pre_notification, hours_after_awareness(24), csirt_italia, cite(it_dlgs_138_2024_art_25_5_a)), step_due(incident_notification, hours_after_awareness(72), csirt_italia, cite(it_dlgs_138_2024_art_25_5_b)), step_due(final_report, months_after_notification_transmission(1), csirt_italia, cite(it_dlgs_138_2024_art_25_5_d))]).
test(the_six_steps_of_an_ongoing_incident) :-
    nis2_decree_incident_notification_profile_for(ongoing_incident_with_interim_report, Profile),
    incident_notification_steps(Profile, Result, _),
    Result == steps([step_due(pre_notification, hours_after_awareness(24), csirt_italia, cite(it_dlgs_138_2024_art_25_5_a)), step_due(incident_notification, hours_after_awareness(72), csirt_italia, cite(it_dlgs_138_2024_art_25_5_b)), step_due(interim_report, no_limit_stated_in_pinned_text, csirt_italia, cite(it_dlgs_138_2024_art_25_5_c)), step_due(final_report, months_after_notification_transmission(1), csirt_italia, cite(it_dlgs_138_2024_art_25_5_d)), step_due(monthly_progress_report, monthly, csirt_italia, cite(it_dlgs_138_2024_art_25_5_e)), step_due(final_report_after_handling, months_after_handling_conclusion(1), csirt_italia, cite(it_dlgs_138_2024_art_25_5_e))]).
test(the_trust_service_notification_is_due_in_24_hours) :-
    nis2_decree_incident_notification_profile_for(trust_service_provider_affected, Profile),
    incident_notification_steps(Profile, steps([_, Notification, _]), _),
    Notification == step_due(incident_notification, hours_after_awareness(24), csirt_italia, cite(it_dlgs_138_2024_art_25_6)).
test(the_final_report_content_is_read_out) :-
    findall(Result - Citations, notification_content([], final_report, Result, Citations), [Answer]),
    Answer == items([item(detailed_description_with_severity_and_impact, always, cite(it_dlgs_138_2024_art_25_5_d_1)), item(type_of_threat_or_root_cause, always, cite(it_dlgs_138_2024_art_25_5_d_2)), item(mitigation_measures_applied_and_ongoing, always, cite(it_dlgs_138_2024_art_25_5_d_3)), item(cross_border_impact, where_known, cite(it_dlgs_138_2024_art_25_5_d_4)), item(information_to_determine_cross_border_impact, always, cite(it_dlgs_138_2024_art_25_2))]) - [cite(it_dlgs_138_2024_art_25_5_d), cite(it_dlgs_138_2024_art_25_5_d_1), cite(it_dlgs_138_2024_art_25_5_d_2), cite(it_dlgs_138_2024_art_25_5_d_3), cite(it_dlgs_138_2024_art_25_5_d_4), cite(it_dlgs_138_2024_art_25_2)].
test(the_period_end_is_read_out) :-
    findall(Result, report_period_end([], final_report, date(2027, 3, 15), Result, _), Results),
    Results == [ends(date(2027, 4, 15))].
test(the_recipient_list_is_read_out_in_order) :-
    nis2_decree_incident_notification_profile_for(threat_to_recipients, Profile),
    findall(Result, recipient_information_duty(Profile, Result, _, _), Results),
    Results == [must_inform_recipients([significant_incident, remedial_or_mitigation_measures, nature_of_threat])].
test(the_public_administration_band_names_the_powers) :-
    nis2_decree_incident_notification_profile_for(public_administration_with_repetition, Profile),
    missed_notification_consequence(Profile, Result, Basis, _),
    Result == sanctionable(article_38_8_a, public_administration_essential_band),
    both_facts(Facts),
    append(Facts, [power(verification_and_inspection_powers_for_twelve_months, cite(it_dlgs_138_2024_art_38_14))], Expected),
    Basis == Expected.
test(an_important_public_administration_band) :-
    nis2_decree_incident_notification_profile_for(important_public_administration_with_repetition, Profile),
    missed_notification_consequence(Profile, sanctionable(article_38_8_a, public_administration_important_band), _, _).
test(no_duty_out_of_scope_has_an_empty_basis) :-
    nis2_decree_incident_notification_profile_for(neither_class_entity, Profile),
    findall(Result - Basis, missed_notification_consequence(Profile, Result, Basis, _), Answers),
    Answers == [no_duty - []].

cp_test_names([the_expected_table_covers_every_subject, every_subject_reads_out_its_expected_status_once, the_verdict_carries_a_citation, the_notifiable_basis_copies_both_outside_facts, the_absent_terms_referral_lists_its_pairs, the_checklist_cites_every_item, the_ordinary_steps_are_read_out, the_six_steps_of_an_ongoing_incident, the_trust_service_notification_is_due_in_24_hours, the_final_report_content_is_read_out, the_period_end_is_read_out, the_recipient_list_is_read_out_in_order, the_public_administration_band_names_the_powers, an_important_public_administration_band, no_duty_out_of_scope_has_an_empty_basis]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
