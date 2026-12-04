% SPDX-License-Identifier: EUPL-1.2
:- module(m__it_cybersecurity_nis2_decree_incident_notification_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__it_cybersecurity_nis2_decree_incident_notification_queries, [nis2_decree_incident_notification_profile_keys/1, nis2_decree_incident_notification_what_if/4]).
:- use_module(m__it_cybersecurity_nis2_decree_incident_notification_kernel, [nis2_decree_incident_notification_input_problems/2]).
:- use_module(m__it_cybersecurity_nis2_decree_incident_notification_nis2_decree_incident_notification, [incident_notification_duty/4, nis2_decree_incident_notification_checklist/2, notification_step_timeliness/5, incident_notification_steps/3, report_period_end/5]).
:- use_module(m__it_cybersecurity_nis2_decree_incident_notification_fixtures, [nis2_decree_incident_notification_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    nis2_decree_incident_notification_profile_keys(ProfileKeys),
    ProfileKeys == [entity_class, under_italian_jurisdiction, excluded_by_article_4, exempted_from_regulation_2022_2554, dora_sector_entity, domain_name_registration_services_only, perimeter_listed_system_only, perimeter_entity_incident_notified_under_dl_105, recipient_information_appropriate_and_possible, event_is_incident, serious_operational_disruption_or_financial_loss, considerable_material_or_non_material_loss_to_others, trust_service_provider, incident_affects_trust_services, interim_report_requested, incident_ongoing_at_final_report, step_without_undue_delay, significant_cyber_threat_to_recipients, threat_nature_information_appropriate, public_administration_or_annex_iv_entity, repeated_specific_violation_within_five_years, article_25_obligations_apply_to_entity, acn_terms_under_article_31_differ].
test(input_problems_is_served_by_the_query_layer) :-
    nis2_decree_incident_notification_input_problems([attribute(colour, blue)], [unknown_key(colour)]).
test(what_if_a_near_miss_flips_the_duty) :-
    nis2_decree_incident_notification_profile_for(notifiable_essential_entity, Profile),
    nis2_decree_incident_notification_what_if(Profile, event_is_incident, false, not_notifiable(not_an_incident)).
test(what_if_the_same_value_keeps_the_duty) :-
    nis2_decree_incident_notification_profile_for(notifiable_essential_entity, Profile),
    nis2_decree_incident_notification_what_if(Profile, event_is_incident, true, notifiable).
test(what_if_supplies_a_missing_class) :-
    nis2_decree_incident_notification_profile_for(class_not_stated, Profile),
    nis2_decree_incident_notification_what_if(Profile, entity_class, important_entity, notifiable).
test(eligibility_query) :-
    nis2_decree_incident_notification_profile_for(dora_sector_entity_of_annex_i, Profile),
    incident_notification_duty(Profile, not_notifiable(dora_sector_article_3_14), [], [_|_]).
test(justification_query_cites_the_failing_scope_item) :-
    nis2_decree_incident_notification_profile_for(outside_italian_jurisdiction, Profile),
    nis2_decree_incident_notification_checklist(Profile, Items),
    member(item(under_italian_jurisdiction, unmet(not_under_italian_jurisdiction), cite(it_dlgs_138_2024_art_5_1)), Items).
test(compliance_check_query) :-
    notification_step_timeliness([attribute(trust_service_provider, false), attribute(step_without_undue_delay, true)], incident_notification, 48, on_time, _).
test(obligation_surfacing_query) :-
    nis2_decree_incident_notification_profile_for(notifiable_important_entity, Profile),
    incident_notification_steps(Profile, steps([step_due(pre_notification, hours_after_awareness(24), csirt_italia, _)|_]), _).
test(deadline_query) :-
    report_period_end([], final_report_after_handling, date(2027, 12, 15), ends(date(2028, 1, 15)), [cite(it_dlgs_138_2024_art_25_5_e)]).

test(what_if_the_same_value_does_not_flip, fail) :-
    nis2_decree_incident_notification_profile_for(notifiable_essential_entity, Profile),
    nis2_decree_incident_notification_what_if(Profile, event_is_incident, true, not_notifiable(_)).
test(what_if_needs_a_list, fail) :-
    nis2_decree_incident_notification_what_if(profile, entity_class, neither, _).

cp_test_names([profile_keys_are_the_contract_keys, input_problems_is_served_by_the_query_layer, what_if_a_near_miss_flips_the_duty, what_if_the_same_value_keeps_the_duty, what_if_supplies_a_missing_class, eligibility_query, justification_query_cites_the_failing_scope_item, compliance_check_query, obligation_surfacing_query, deadline_query]).
cp_test_fail_names([what_if_the_same_value_does_not_flip, what_if_needs_a_list]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
