% SPDX-License-Identifier: EUPL-1.2
:- module(m__nl_cybersecurity_cbw_incident_reporting_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_queries, [cbw_incident_reporting_profile_keys/1, cbw_incident_reporting_what_if/4]).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_kernel, [cbw_incident_reporting_input_problems/2]).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_fixtures, [cbw_incident_reporting_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    cbw_incident_reporting_profile_keys(ProfileKeys),
    ProfileKeys == [entity_class, within_dutch_scope_under_article_4, public_body_excluded_by_article_5, root_name_server, excluded_from_regulation_2022_2554_by_article_2_4, exempted_by_ministerial_decision_under_article_32, acts_as_open_trust_service_provider, event_is_incident, severe_operational_disruption_or_financial_loss, considerable_damage_to_other_entities, wbni_notification_made_before_article_106, provides_trust_service, incident_affects_trust_service_provision, interim_report_requested, incident_ongoing_when_final_report_due, early_warning_without_delay_or_not_possible_earlier, notification_without_delay_or_not_possible_earlier, incident_may_adversely_affect_service_provision, significant_cyber_threat, recipients_possibly_affected_by_threat, threat_notice_needed, competent_authority_ordered_threat_information, equivalent_sector_specific_union_reporting_act, significance_criteria_not_pinned_apply].
test(the_profile_keys_are_distinct) :-
    cbw_incident_reporting_profile_keys(ProfileKeys),
    sort(ProfileKeys, SortedKeys),
    length(SortedKeys, 24).
test(the_input_check_is_served_through_the_query_layer) :-
    cbw_incident_reporting_input_problems([attribute(colour, red)], [unknown_key(colour)]).
test(what_if_flips_the_baseline_out_of_class) :-
    cbw_incident_reporting_profile_for(reportable_essential_entity, Profile),
    cbw_incident_reporting_what_if(Profile, entity_class, neither, report_not_required).
test(what_if_restores_an_absent_class) :-
    cbw_incident_reporting_profile_for(class_absent, Profile),
    cbw_incident_reporting_what_if(Profile, entity_class, important_entity, report_required).
test(what_if_corrects_a_misspelt_class) :-
    cbw_incident_reporting_profile_for(class_misspelt, Profile),
    cbw_incident_reporting_what_if(Profile, entity_class, essential_entity, report_required).
test(what_if_supplies_the_article_31_statement) :-
    cbw_incident_reporting_profile_for(union_act_statement_absent, Profile),
    cbw_incident_reporting_what_if(Profile, equivalent_sector_specific_union_reporting_act, attested(true, attestation(host, moment, statement, none)), report_not_required).
test(what_if_an_unsure_judgement_is_referred) :-
    cbw_incident_reporting_profile_for(reportable_essential_entity, Profile),
    cbw_incident_reporting_what_if(Profile, severe_operational_disruption_or_financial_loss, unsure, referred_to_lawyer).
test(what_if_gives_one_status) :-
    cbw_incident_reporting_profile_for(reportable_essential_entity, Profile),
    findall(Status, cbw_incident_reporting_what_if(Profile, root_name_server, true, Status), Statuses),
    Statuses == [report_not_required].
test(what_if_with_a_wrong_value_is_rejected) :-
    cbw_incident_reporting_profile_for(reportable_essential_entity, Profile),
    cbw_incident_reporting_what_if(Profile, root_name_server, maybe, input_rejected).
test(what_if_on_a_non_list_is_rejected) :-
    cbw_incident_reporting_what_if(nonsense, entity_class, neither, input_rejected).

test(what_if_does_not_keep_the_old_class, fail) :-
    cbw_incident_reporting_profile_for(reportable_essential_entity, Profile),
    cbw_incident_reporting_what_if(Profile, entity_class, neither, report_required).

cp_test_names([profile_keys_are_the_contract_keys, the_profile_keys_are_distinct, the_input_check_is_served_through_the_query_layer, what_if_flips_the_baseline_out_of_class, what_if_restores_an_absent_class, what_if_corrects_a_misspelt_class, what_if_supplies_the_article_31_statement, what_if_an_unsure_judgement_is_referred, what_if_gives_one_status, what_if_with_a_wrong_value_is_rejected, what_if_on_a_non_list_is_rejected]).
cp_test_fail_names([what_if_does_not_keep_the_old_class]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
