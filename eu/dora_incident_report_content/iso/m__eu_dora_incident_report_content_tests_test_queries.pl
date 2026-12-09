% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_content_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_content_queries, [dora_incident_report_content_profile_keys/1, dora_incident_report_content_what_if/4]).
:- use_module(m__eu_dora_incident_report_content_kernel, [dora_incident_report_content_input_problems/2]).
:- use_module(m__eu_dora_incident_report_content_dora_incident_report_content, [dora_incident_report_content_status/2, dora_incident_report_content_checklist/2, report_field_type/3, incident_report_duties/4]).
:- use_module(m__eu_dora_incident_report_content_fixtures, [dora_incident_report_content_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    dora_incident_report_content_profile_keys(ProfileKeys),
    ProfileKeys == [accurate_data_available, previously_provided_information_changed, competent_authority_requested_individual_report, time_limits_met, regular_activities_recovered, root_cause_analysis_completed, providing_information_on_non_major_recurring_incidents, recurring_incidents_cumulatively_meet_major_conditions, able_to_use_secure_electronic_channel, competent_authority_requires_resubmission, now_able_to_use_secure_electronic_channel, incident_previously_reported_as_major, entity_concluded_criteria_never_fulfilled, reporting_obligation_outsourced, outsourcing_ended, provider_reporting_obligations_outsourced, incident_originates_from_third_party_ict_service_provider, provider_serves_more_than_one_entity_or_group, classified_major_by_each_covered_entity, affected_entities_in_single_member_state, covered_entities_supervised_by_same_authority, authorities_explicitly_permitted_aggregation, covered_entities_include_excluded_type, notifying_significant_cyber_threat, affected_entity_differs_from_submitting_entity, financial_entity_belongs_to_group, geographical_spread_threshold_met, incident_originates_from_third_party_provider_or_other_financial_entity, other_information_not_covered_by_template, competent_authority_reference_code_provided, incident_caused_service_downtime, relevant_clients_or_financial_counterparts_threshold_met, transactions_affected, reputational_impact_threshold_met, duration_and_service_downtime_threshold_met, data_losses_threshold_met, other_incident_type_selected, cybersecurity_related_incident_type_selected, other_threat_technique_selected, infrastructure_components_affected, other_authorities_informed, temporary_actions_taken_or_planned, other_root_cause_type_selected, risk_to_critical_functions_for_resolution, resolvability_affected, major_incident_comprises_recurring_incidents, report_not_provided_by_affected_entity_directly, notifying_entity_differs_from_submitting_entity, second_contact_name_available, second_contact_email_available, second_contact_telephone_available, other_stakeholders_informed_of_threat, indicators_of_compromise_available, other_threat_information_available].
test(every_profile_key_accepts_true) :-
    dora_incident_report_content_profile_keys(ProfileKeys),
    findall(attribute(Key, true), member(Key, ProfileKeys), Profile),
    dora_incident_report_content_input_problems(Profile, []).
test(input_problems_through_the_query_layer) :-
    dora_incident_report_content_input_problems([attribute(outsourcing_ended, unsure), attribute(extra_key, true)], [wrong_type(outsourcing_ended), unknown_key(extra_key)]).
test(what_if_unsure_judgement_refers) :-
    dora_incident_report_content_profile_for(baseline_all_obligations_determined, Profile),
    dora_incident_report_content_what_if(Profile, recurring_incidents_cumulatively_meet_major_conditions, unsure, referred_to_lawyer).
test(what_if_supplying_the_missing_fact_determines) :-
    dora_incident_report_content_profile_for(cyber_threat_fact_missing, Profile),
    dora_incident_report_content_what_if(Profile, notifying_significant_cyber_threat, false, obligations_determined).
test(factual_lookup_field_type) :-
    report_field_type(incident_field_2_6, choice_multiple_iso_3166_country_codes, [cite(eu_reg_2025_302_art_1_5), cite(eu_reg_2025_302_annex_ii_2_6)]).
test(status_determination_baseline) :-
    dora_incident_report_content_profile_for(secure_channel_resubmission, Profile),
    dora_incident_report_content_status(Profile, obligations_determined).
test(justification_every_item_is_cited) :-
    dora_incident_report_content_profile_for(baseline_all_obligations_determined, Profile),
    dora_incident_report_content_checklist(Profile, Items),
    length(Items, 7),
    findall(Name, (member(item(Name, _, Citations), Items), Citations = [cite(_)|_]), CitedNames),
    length(CitedNames, 7).
test(obligation_surfacing_final_report) :-
    incident_report_duties([attribute(previously_provided_information_changed, false), attribute(competent_authority_requested_individual_report, true)], final_report, duties([use_annex_i_template, complete_required_fields, ensure_complete_and_accurate, follow_annex_ii_glossary, submit_individual_report_on_request]), _).

test(what_if_supplying_the_missing_fact_is_no_longer_missing, fail) :-
    dora_incident_report_content_profile_for(cyber_threat_fact_missing, Profile),
    dora_incident_report_content_what_if(Profile, notifying_significant_cyber_threat, false, facts_missing).

cp_test_names([profile_keys_are_the_contract_keys, every_profile_key_accepts_true, input_problems_through_the_query_layer, what_if_unsure_judgement_refers, what_if_supplying_the_missing_fact_determines, factual_lookup_field_type, status_determination_baseline, justification_every_item_is_cited, obligation_surfacing_final_report]).
cp_test_fail_names([what_if_supplying_the_missing_fact_is_no_longer_missing]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
