% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_review_report_format_queries, [dora_rts_review_report_format_profile_keys/1, dora_rts_review_report_format_what_if/4, dora_rts_review_report_format_compliance_check/3, dora_rts_review_report_format_assessment/2, complete/0, incomplete/0, none_outstanding/0, simplified_framework_entity/0, framework_review_report_not_requested/0, unsure/0, financial_entity_is_article_16_1_entity/0, authority_requested_framework_review_report/0, financial_entity_is_microenterprise/0, review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions/0, review_initiated_following_ict_related_incidents/0, identified_weaknesses_not_subject_to_corrective_measures/0, past_corrective_measures_proved_ineffective_or_created_unexpected_challenges/0, review_report_in_searchable_electronic_format/0, review_report_identifies_entity_and_group_structure/0, review_report_describes_context/0, review_report_summarises_changes_since_previous_report/0, review_report_gives_executive_summary/0, review_report_states_approval_date/0, review_report_describes_reason_for_review/0, review_report_references_initiating_instructions_or_conclusions/0, review_report_lists_incidents_with_root_cause_analysis/0, review_report_states_review_period_dates/0, review_report_indicates_responsible_function/0, review_report_describes_major_changes_and_improvements/0, review_report_analyses_impact_of_changes/0, review_report_summarises_findings_and_severity/0, review_report_summarises_remediation_measures/0, review_report_gives_measure_dates_and_progress/0, review_report_gives_measure_tools_and_functions/0, review_report_describes_resource_impact/0, review_report_informs_on_authority_information_process/0, review_report_explains_residual_risk_acceptance/0, review_report_informs_on_planned_developments/0, review_report_states_conclusions/0, review_report_lists_past_reviews/0, review_report_states_corrective_measure_implementation/0, review_report_describes_corrective_measure_improvements/0, review_report_uses_internal_audit_results/0, review_report_uses_compliance_assessments/0, review_report_uses_resilience_testing_results/0, review_report_uses_external_sources/0, report_in_searchable_electronic_format/0, report_identifies_entity_and_group_structure/0, report_describes_context/0, report_summarises_changes_since_previous_report/0, report_gives_executive_summary/0, report_states_approval_date/0, report_describes_reason_for_review/0, report_references_initiating_instructions_or_conclusions/0, report_lists_incidents_with_root_cause_analysis/0, report_states_review_period_dates/0, report_indicates_responsible_function/0, report_describes_major_changes_and_improvements/0, report_analyses_impact_of_changes/0, report_summarises_findings_and_severity/0, report_summarises_remediation_measures/0, report_gives_measure_dates_and_progress/0, report_gives_measure_tools_and_functions/0, report_describes_resource_impact/0, report_informs_on_authority_information_process/0, report_explains_residual_risk_acceptance/0, report_informs_on_planned_developments/0, report_states_conclusions/0, report_lists_past_reviews/0, report_states_corrective_measure_implementation/0, report_describes_corrective_measure_improvements/0, report_uses_internal_audit_results/0, report_uses_compliance_assessments/0, report_uses_resilience_testing_results/0, report_uses_external_sources/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(formalize_lib, [assess/6]).
:- use_module(m__eu_dora_rts_review_report_format_kernel, [dora_rts_review_report_format_input_problems/2]).
:- use_module(m__eu_dora_rts_review_report_format_citations, [implements/1]).
:- use_module(m__eu_dora_rts_review_report_format_dora_rts_review_report_format, [decide_dora_rts_review_report_format/2, dora_rts_review_report_format_status/2, dora_rts_review_report_format_checklist/2]).

dora_rts_review_report_format_profile_keys([financial_entity_is_article_16_1_entity, authority_requested_framework_review_report, financial_entity_is_microenterprise, review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions, review_initiated_following_ict_related_incidents, identified_weaknesses_not_subject_to_corrective_measures, past_corrective_measures_proved_ineffective_or_created_unexpected_challenges, review_report_in_searchable_electronic_format, review_report_identifies_entity_and_group_structure, review_report_describes_context, review_report_summarises_changes_since_previous_report, review_report_gives_executive_summary, review_report_states_approval_date, review_report_describes_reason_for_review, review_report_references_initiating_instructions_or_conclusions, review_report_lists_incidents_with_root_cause_analysis, review_report_states_review_period_dates, review_report_indicates_responsible_function, review_report_describes_major_changes_and_improvements, review_report_analyses_impact_of_changes, review_report_summarises_findings_and_severity, review_report_summarises_remediation_measures, review_report_gives_measure_dates_and_progress, review_report_gives_measure_tools_and_functions, review_report_describes_resource_impact, review_report_informs_on_authority_information_process, review_report_explains_residual_risk_acceptance, review_report_informs_on_planned_developments, review_report_states_conclusions, review_report_lists_past_reviews, review_report_states_corrective_measure_implementation, review_report_describes_corrective_measure_improvements, review_report_uses_internal_audit_results, review_report_uses_compliance_assessments, review_report_uses_resilience_testing_results, review_report_uses_external_sources]).

dora_rts_review_report_format_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    clausal_is_list(Profile),
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    dora_rts_review_report_format_status(Hypothesis, NewStatus).

override_attribute([], Key, Value, [attribute(Key, Value)]).
override_attribute([attribute(ElementKey, _)|Elements], Key, Value, [attribute(Key, Value)|Elements]) :-
    ElementKey == Key.
override_attribute([attribute(ElementKey, ElementValue)|Elements], Key, Value, [attribute(ElementKey, ElementValue)|LaterElements]) :-
    ElementKey \== Key,
    override_attribute(Elements, Key, Value, LaterElements).

dora_rts_review_report_format_compliance_check(Profile, submit_review_report, Answer) :-
    implements(eu_reg_2024_1774_art_42),
    implements(eu_reg_2024_1774_art_27_1),
    implements(eu_reg_2024_1774_art_27_2),
    decide_dora_rts_review_report_format(Profile, dora_rts_review_report_format_verdict(Result, _Citations)),
    compliance_answer(Result, Answer).
dora_rts_review_report_format_compliance_check(_, Action, not_applicable) :-
    implements(eu_reg_2024_1774_art_27_1),
    dif(Action, submit_review_report).

compliance_answer(complete, permitted).
compliance_answer(incomplete, not_permitted).
compliance_answer(simplified_framework_entity, not_applicable).
compliance_answer(framework_review_report_not_requested, not_applicable).
compliance_answer(indeterminate(_), missing_information).
compliance_answer(needs_legal_review(_, _), referred_to_lawyer).
compliance_answer(input_problems(_), malformed_profile).

requirement(Duty, Profile, Status, Citation) :-
    implements(eu_reg_2024_1774_art_27_2),
    dora_rts_review_report_format_checklist(Profile, Items),
    member(item(Duty, SliceStatus, [Citation|_]), Items),
    kit_status(SliceStatus, Status).

kit_status(met, met).
kit_status(unmet(Key), unmet(missing_from_report(Key))).
kit_status(unknown(Keys), unknown(Keys)).

dora_rts_review_report_format_assessment(Profile, Assessment) :-
    dora_rts_review_report_format_checklist(Profile, Items),
    findall(Duty, (member(item(Duty, SliceStatus, _), Items), kit_status(SliceStatus, _)), Duties),
    assessment_from_duties(Duties, Profile, Items, Assessment).

assessment_from_duties([], _, Items, assessment(review_report, not_applicable, Items)) :-
    implements(eu_reg_2024_1774_art_27_2).
assessment_from_duties([Duty|LaterDuties], Profile, _, Assessment) :-
    implements(eu_reg_2024_1774_art_27_2),
    assess(review_report, [Duty|LaterDuties], Profile, requirement, labels(complete, missing_information, incomplete), Assessment).

complete.

incomplete.

none_outstanding.

simplified_framework_entity.

framework_review_report_not_requested.

unsure.

financial_entity_is_article_16_1_entity.

authority_requested_framework_review_report.

financial_entity_is_microenterprise.

review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions.

review_initiated_following_ict_related_incidents.

identified_weaknesses_not_subject_to_corrective_measures.

past_corrective_measures_proved_ineffective_or_created_unexpected_challenges.

review_report_in_searchable_electronic_format.

review_report_identifies_entity_and_group_structure.

review_report_describes_context.

review_report_summarises_changes_since_previous_report.

review_report_gives_executive_summary.

review_report_states_approval_date.

review_report_describes_reason_for_review.

review_report_references_initiating_instructions_or_conclusions.

review_report_lists_incidents_with_root_cause_analysis.

review_report_states_review_period_dates.

review_report_indicates_responsible_function.

review_report_describes_major_changes_and_improvements.

review_report_analyses_impact_of_changes.

review_report_summarises_findings_and_severity.

review_report_summarises_remediation_measures.

review_report_gives_measure_dates_and_progress.

review_report_gives_measure_tools_and_functions.

review_report_describes_resource_impact.

review_report_informs_on_authority_information_process.

review_report_explains_residual_risk_acceptance.

review_report_informs_on_planned_developments.

review_report_states_conclusions.

review_report_lists_past_reviews.

review_report_states_corrective_measure_implementation.

review_report_describes_corrective_measure_improvements.

review_report_uses_internal_audit_results.

review_report_uses_compliance_assessments.

review_report_uses_resilience_testing_results.

review_report_uses_external_sources.

report_in_searchable_electronic_format.

report_identifies_entity_and_group_structure.

report_describes_context.

report_summarises_changes_since_previous_report.

report_gives_executive_summary.

report_states_approval_date.

report_describes_reason_for_review.

report_references_initiating_instructions_or_conclusions.

report_lists_incidents_with_root_cause_analysis.

report_states_review_period_dates.

report_indicates_responsible_function.

report_describes_major_changes_and_improvements.

report_analyses_impact_of_changes.

report_summarises_findings_and_severity.

report_summarises_remediation_measures.

report_gives_measure_dates_and_progress.

report_gives_measure_tools_and_functions.

report_describes_resource_impact.

report_informs_on_authority_information_process.

report_explains_residual_risk_acceptance.

report_informs_on_planned_developments.

report_states_conclusions.

report_lists_past_reviews.

report_states_corrective_measure_implementation.

report_describes_corrective_measure_improvements.

report_uses_internal_audit_results.

report_uses_compliance_assessments.

report_uses_resilience_testing_results.

report_uses_external_sources.
