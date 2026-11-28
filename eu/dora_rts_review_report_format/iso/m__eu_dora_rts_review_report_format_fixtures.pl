% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_review_report_format_fixtures, [dora_rts_review_report_format_subject/1, dora_rts_review_report_format_profile_for/2, dora_rts_review_report_format_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__eu_dora_rts_review_report_format_dora_rts_review_report_format, [decide_dora_rts_review_report_format/2]).
:- use_module(m__eu_dora_rts_review_report_format_queries, [dora_rts_review_report_format_profile_keys/1]).

dora_rts_review_report_format_subject(complete_report_non_microenterprise).
dora_rts_review_report_format_subject(approval_date_missing).
dora_rts_review_report_format_subject(approval_date_and_external_sources_missing).
dora_rts_review_report_format_subject(article_16_1_entity).
dora_rts_review_report_format_subject(report_not_requested).
dora_rts_review_report_format_subject(article_16_1_status_not_stated).
dora_rts_review_report_format_subject(request_not_stated).
dora_rts_review_report_format_subject(gate_and_request_only).
dora_rts_review_report_format_subject(format_false_rest_absent).
dora_rts_review_report_format_subject(entity_identification_unsure).
dora_rts_review_report_format_subject(unsure_judgement_with_absent_key).
dora_rts_review_report_format_subject(microenterprise_all_triggers).
dora_rts_review_report_format_subject(non_microenterprise_internal_audit_not_stated).
dora_rts_review_report_format_subject(supervisory_references_missing).
dora_rts_review_report_format_subject(supervisory_not_initiated_references_missing).
dora_rts_review_report_format_subject(incident_list_missing).
dora_rts_review_report_format_subject(incident_not_initiated_list_missing).
dora_rts_review_report_format_subject(residual_risk_explanation_missing).
dora_rts_review_report_format_subject(no_uncorrected_weakness_explanation_missing).
dora_rts_review_report_format_subject(corrective_improvements_missing).
dora_rts_review_report_format_subject(effective_measures_improvements_missing).
dora_rts_review_report_format_subject(duplicate_and_unknown_keys).
dora_rts_review_report_format_subject(fact_key_given_unsure).
dora_rts_review_report_format_subject(not_an_attribute_list).

fixture_overrides(complete_report_non_microenterprise, []).
fixture_overrides(approval_date_missing, [review_report_states_approval_date - false]).
fixture_overrides(approval_date_and_external_sources_missing, [review_report_states_approval_date - false, review_report_uses_external_sources - false]).
fixture_overrides(article_16_1_entity, [financial_entity_is_article_16_1_entity - true, authority_requested_framework_review_report - absent]).
fixture_overrides(report_not_requested, [authority_requested_framework_review_report - false]).
fixture_overrides(article_16_1_status_not_stated, [financial_entity_is_article_16_1_entity - absent]).
fixture_overrides(request_not_stated, [authority_requested_framework_review_report - absent]).
fixture_overrides(entity_identification_unsure, [review_report_identifies_entity_and_group_structure - unsure]).
fixture_overrides(unsure_judgement_with_absent_key, [review_report_identifies_entity_and_group_structure - unsure, review_report_uses_external_sources - absent]).
fixture_overrides(microenterprise_all_triggers, [financial_entity_is_microenterprise - true, review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions - true, review_initiated_following_ict_related_incidents - true, identified_weaknesses_not_subject_to_corrective_measures - true, past_corrective_measures_proved_ineffective_or_created_unexpected_challenges - true, review_report_uses_internal_audit_results - absent]).
fixture_overrides(non_microenterprise_internal_audit_not_stated, [review_report_uses_internal_audit_results - absent]).
fixture_overrides(supervisory_references_missing, [review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions - true, review_report_references_initiating_instructions_or_conclusions - false]).
fixture_overrides(supervisory_not_initiated_references_missing, [review_report_references_initiating_instructions_or_conclusions - false]).
fixture_overrides(incident_list_missing, [review_initiated_following_ict_related_incidents - true, review_report_lists_incidents_with_root_cause_analysis - false]).
fixture_overrides(incident_not_initiated_list_missing, [review_report_lists_incidents_with_root_cause_analysis - false]).
fixture_overrides(residual_risk_explanation_missing, [identified_weaknesses_not_subject_to_corrective_measures - true, review_report_explains_residual_risk_acceptance - false]).
fixture_overrides(no_uncorrected_weakness_explanation_missing, [review_report_explains_residual_risk_acceptance - false]).
fixture_overrides(corrective_improvements_missing, [past_corrective_measures_proved_ineffective_or_created_unexpected_challenges - true, review_report_describes_corrective_measure_improvements - false]).
fixture_overrides(effective_measures_improvements_missing, [review_report_describes_corrective_measure_improvements - false]).
fixture_overrides(fact_key_given_unsure, [financial_entity_is_microenterprise - unsure]).

dora_rts_review_report_format_profile_for(Subject, Profile) :-
    fixture_overrides(Subject, Overrides),
    build_profile(Overrides, Profile).
dora_rts_review_report_format_profile_for(gate_and_request_only, [attribute(financial_entity_is_article_16_1_entity, false), attribute(authority_requested_framework_review_report, true)]).
dora_rts_review_report_format_profile_for(format_false_rest_absent, [attribute(financial_entity_is_article_16_1_entity, false), attribute(authority_requested_framework_review_report, true), attribute(review_report_in_searchable_electronic_format, false)]).
dora_rts_review_report_format_profile_for(duplicate_and_unknown_keys, [attribute(financial_entity_is_microenterprise, unsure), attribute(foo, 1), attribute(financial_entity_is_microenterprise, true)]).
dora_rts_review_report_format_profile_for(not_an_attribute_list, foo).

build_profile(Overrides, Profile) :-
    dora_rts_review_report_format_profile_keys(ContractKeys),
    build_attributes(ContractKeys, Overrides, Profile).

build_attributes([], _, []).
build_attributes([Key|LaterKeys], Overrides, Attributes) :-
    fixture_value(Key, Overrides, Value),
    build_attributes(LaterKeys, Overrides, LaterAttributes),
    add_attribute(Value, Key, LaterAttributes, Attributes).

add_attribute(absent, _, Later, Later).
add_attribute(Value, Key, Later, [attribute(Key, Value)|Later]) :-
    dif(Value, absent).

fixture_value(Key, Overrides, Value) :-
    findall(Override, member(Key - Override, Overrides), Found),
    override_or_baseline(Found, Key, Value).

override_or_baseline([Value|_], _, Value).
override_or_baseline([], Key, Value) :-
    baseline_value(Key, Value).

fact_keys([financial_entity_is_article_16_1_entity, authority_requested_framework_review_report, financial_entity_is_microenterprise, review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions, review_initiated_following_ict_related_incidents, identified_weaknesses_not_subject_to_corrective_measures, past_corrective_measures_proved_ineffective_or_created_unexpected_challenges]).

fact_baseline(financial_entity_is_article_16_1_entity, false).
fact_baseline(authority_requested_framework_review_report, true).
fact_baseline(financial_entity_is_microenterprise, false).
fact_baseline(review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions, false).
fact_baseline(review_initiated_following_ict_related_incidents, false).
fact_baseline(identified_weaknesses_not_subject_to_corrective_measures, false).
fact_baseline(past_corrective_measures_proved_ineffective_or_created_unexpected_challenges, false).

baseline_value(Key, Value) :-
    fact_keys(FactKeys),
    memberd_t(Key, FactKeys, IsFact),
    baseline_for(IsFact, Key, Value).

baseline_for(true, Key, Value) :-
    fact_baseline(Key, Value).
baseline_for(false, _, true).

dora_rts_review_report_format_assess(Subject, Result) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    decide_dora_rts_review_report_format(Profile, Result).
