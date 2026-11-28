% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_review_report_format_fixtures, [dora_rts_review_report_format_subject/1, dora_rts_review_report_format_profile_for/2, dora_rts_review_report_format_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_review_report_format_dora_rts_review_report_format, [decide_dora_rts_review_report_format/2]).

dora_rts_review_report_format_subject(complete_report_all_triggers).
dora_rts_review_report_format_subject(incomplete_report_conclusions_missing).
dora_rts_review_report_format_subject(simplified_framework_entity_report).
dora_rts_review_report_format_subject(report_not_requested).
dora_rts_review_report_format_subject(gate_unanswered).
dora_rts_review_report_format_subject(request_unanswered).
dora_rts_review_report_format_subject(microenterprise_without_internal_audit).
dora_rts_review_report_format_subject(non_microenterprise_without_internal_audit).
dora_rts_review_report_format_subject(no_uncorrected_weaknesses_without_explanation).
dora_rts_review_report_format_subject(uncorrected_weaknesses_without_explanation).
dora_rts_review_report_format_subject(context_judgement_unsure).
dora_rts_review_report_format_subject(gate_given_unsure).
dora_rts_review_report_format_subject(trigger_decides_alone).
dora_rts_review_report_format_subject(trigger_behind_present_key).

dora_rts_review_report_format_profile_for(complete_report_all_triggers, Profile) :-
    baseline_profile([], Profile).
dora_rts_review_report_format_profile_for(incomplete_report_conclusions_missing, Profile) :-
    baseline_profile([review_report_states_conclusions - false], Profile).
dora_rts_review_report_format_profile_for(simplified_framework_entity_report, Profile) :-
    baseline_profile([financial_entity_is_article_16_1_entity - true], Profile).
dora_rts_review_report_format_profile_for(report_not_requested, Profile) :-
    baseline_profile([authority_requested_framework_review_report - false], Profile).
dora_rts_review_report_format_profile_for(gate_unanswered, []).
dora_rts_review_report_format_profile_for(request_unanswered, [attribute(financial_entity_is_article_16_1_entity, false)]).
dora_rts_review_report_format_profile_for(microenterprise_without_internal_audit, Profile) :-
    baseline_profile([financial_entity_is_microenterprise - true, review_report_uses_internal_audit_results - false], Profile).
dora_rts_review_report_format_profile_for(non_microenterprise_without_internal_audit, Profile) :-
    baseline_profile([review_report_uses_internal_audit_results - false], Profile).
dora_rts_review_report_format_profile_for(no_uncorrected_weaknesses_without_explanation, Profile) :-
    baseline_profile([identified_weaknesses_not_subject_to_corrective_measures - false, review_report_explains_residual_risk_acceptance - false], Profile).
dora_rts_review_report_format_profile_for(uncorrected_weaknesses_without_explanation, Profile) :-
    baseline_profile([review_report_explains_residual_risk_acceptance - false], Profile).
dora_rts_review_report_format_profile_for(context_judgement_unsure, Profile) :-
    baseline_profile([review_report_describes_context - unsure], Profile).
dora_rts_review_report_format_profile_for(gate_given_unsure, Profile) :-
    baseline_profile([financial_entity_is_article_16_1_entity - unsure], Profile).
dora_rts_review_report_format_profile_for(trigger_decides_alone, [attribute(financial_entity_is_article_16_1_entity, false), attribute(authority_requested_framework_review_report, true), attribute(review_report_explains_residual_risk_acceptance, false)]).
dora_rts_review_report_format_profile_for(trigger_behind_present_key, [attribute(financial_entity_is_article_16_1_entity, false), attribute(authority_requested_framework_review_report, true), attribute(review_report_explains_residual_risk_acceptance, true)]).

baseline_values([financial_entity_is_article_16_1_entity - false, authority_requested_framework_review_report - true, financial_entity_is_microenterprise - false, review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions - true, review_initiated_following_ict_related_incidents - true, identified_weaknesses_not_subject_to_corrective_measures - true, past_corrective_measures_proved_ineffective_or_created_unexpected_challenges - true, review_report_in_searchable_electronic_format - true, review_report_identifies_entity_and_group_structure - true, review_report_describes_context - true, review_report_summarises_changes_since_previous_report - true, review_report_gives_executive_summary - true, review_report_states_approval_date - true, review_report_describes_reason_for_review - true, review_report_references_initiating_instructions_or_conclusions - true, review_report_lists_incidents_with_root_cause_analysis - true, review_report_states_review_period_dates - true, review_report_indicates_responsible_function - true, review_report_describes_major_changes_and_improvements - true, review_report_analyses_impact_of_changes - true, review_report_summarises_findings_and_severity - true, review_report_summarises_remediation_measures - true, review_report_gives_measure_dates_and_progress - true, review_report_gives_measure_tools_and_functions - true, review_report_describes_resource_impact - true, review_report_informs_on_authority_information_process - true, review_report_explains_residual_risk_acceptance - true, review_report_informs_on_planned_developments - true, review_report_states_conclusions - true, review_report_lists_past_reviews - true, review_report_states_corrective_measure_implementation - true, review_report_describes_corrective_measure_improvements - true, review_report_uses_internal_audit_results - true, review_report_uses_compliance_assessments - true, review_report_uses_resilience_testing_results - true, review_report_uses_external_sources - true]).

baseline_profile(Overrides, Profile) :-
    baseline_values(Pairs),
    maplist(baseline_attribute(Overrides), Pairs, Profile).

baseline_attribute(Overrides, ProfileKey - Default, attribute(ProfileKey, KeyValue)) :-
    override_value(Overrides, ProfileKey, Default, KeyValue).

override_value([], _, Default, Default).
override_value([ProfileKey - KeyValue|_], ProfileKey, _, KeyValue).
override_value([OtherKey - _|Remaining], ProfileKey, Default, KeyValue) :-
    dif(OtherKey, ProfileKey),
    override_value(Remaining, ProfileKey, Default, KeyValue).

dora_rts_review_report_format_assess(Subject, Result) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    decide_dora_rts_review_report_format(Profile, Result).
