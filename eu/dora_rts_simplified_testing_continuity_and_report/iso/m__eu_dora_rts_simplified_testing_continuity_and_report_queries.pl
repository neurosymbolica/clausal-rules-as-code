% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_simplified_testing_continuity_and_report_queries, [dora_rts_simplified_testing_continuity_and_report_profile_keys/1, dora_rts_simplified_testing_continuity_and_report_what_if/4, dora_rts_simplified_testing_continuity_and_report_compliance_check/3]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [(=)/3]).
:- use_module(library(reif), [if_/3, memberd_t/3]).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_kernel, [dora_rts_simplified_testing_continuity_and_report_input_problems/2]).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_citations, [implements/1]).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_dora_rts_simplified_testing_continuity_and_report, [dora_rts_simplified_testing_continuity_and_report_status/2, dora_rts_simplified_testing_continuity_and_report_checklist/2, simplified_testing_continuity_and_report_duties_required/3]).

dora_rts_simplified_testing_continuity_and_report_profile_keys([financial_entity_is_article_16_1_entity, authority_requested_framework_review_report, framework_review_initiated_following_supervisory_instructions, framework_review_initiated_following_ict_related_incidents, ict_security_testing_plan_established_and_implemented, ict_security_measures_reviewed_assessed_and_tested, security_test_results_evaluated_and_measures_updated, ict_systems_acquisition_and_development_procedure_in_place, requirements_specified_and_approved_before_acquisition, ict_systems_tested_and_approved_before_use_and_changes, alteration_and_manipulation_risk_measures_identified, ict_project_management_procedure_in_place, ict_change_management_procedure_in_place, continuity_plans_developed_on_disruption_and_scenario_analysis, continuity_plans_approved_by_management_body, continuity_plans_documented_and_readily_accessible, continuity_plans_allocate_sufficient_resources, continuity_plans_establish_recovery_levels_and_timeframes, continuity_plans_identify_activation_conditions_and_actions, continuity_plans_identify_restoration_and_recovery_measures, continuity_plans_identify_backup_procedures_scope_and_frequency, continuity_plans_consider_alternative_options, continuity_plans_specify_communication_and_escalation, continuity_plans_updated_with_lessons_learned, continuity_plans_tested_yearly_and_on_major_change, continuity_plan_testing_demonstrates_viability_and_finds_deficiencies, continuity_test_results_documented_and_deficiencies_reported, review_report_submitted_in_searchable_electronic_format, review_report_describes_context, review_report_has_executive_summary, review_report_informs_on_reported_area, review_report_summarises_major_framework_changes, review_report_describes_impact_of_major_changes, review_report_states_approval_date_where_applicable, review_report_describes_reasons_for_review, review_report_gives_evidence_of_supervisory_instructions, review_report_lists_incidents_with_root_cause_analysis, review_report_states_review_period, review_report_names_person_responsible, review_report_summarises_findings_and_self_assessment, review_report_states_remedying_measures, review_report_states_overall_conclusions]).

dora_rts_simplified_testing_continuity_and_report_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    dora_rts_simplified_testing_continuity_and_report_status(Hypothesis, NewStatus).

override_attribute(Profile, OverriddenKey, NewValue, Hypothesis) :-
    attributes_without_key(Profile, OverriddenKey, KeptAttributes),
    append(KeptAttributes, [attribute(OverriddenKey, NewValue)], Hypothesis).

attributes_without_key([], _, []).
attributes_without_key([attribute(ElementKey, ElementValue)|Elements], OverriddenKey, KeptAttributes) :-
    if_(ElementKey = OverriddenKey, KeptAttributes = LaterAttributes, KeptAttributes = [attribute(ElementKey, ElementValue)|LaterAttributes]),
    attributes_without_key(Elements, OverriddenKey, LaterAttributes).

result_form(input_problems(_), status).
result_form(indeterminate(_), status).
result_form(needs_legal_review(open_textured(_, _), [inputs_relied_on(_)|_]), status).
result_form(complete, final).
result_form(incomplete, final).
result_form(none_outstanding, final).
result_form(not_article_16_1_entity, final).
result_form(required(_), final).
result_form(outstanding(_), final).

dora_rts_simplified_testing_continuity_and_report_compliance_check(Profile, Action, compliance_verdict(Status, Citations)) :-
    proposed_duty(Action, ProposedDuty),
    simplified_testing_continuity_and_report_duties_required(Profile, Result, RequiredCitations),
    result_form(Result, Form),
    compliance_after_required(Form, Result, RequiredCitations, Profile, Action, ProposedDuty, Status, Citations).

proposed_duty(omit(ProposedDuty), ProposedDuty).
proposed_duty(perform(ProposedDuty), ProposedDuty).

compliance_after_required(status, Result, _, _, _, _, Result, []).
compliance_after_required(final, not_article_16_1_entity, RequiredCitations, _, _, _, allowed, RequiredCitations) :-
    implements(eu_reg_2022_2554_art_16_1).
compliance_after_required(final, required(ApplyingDuties), _, Profile, Action, ProposedDuty, Status, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    dora_rts_simplified_testing_continuity_and_report_checklist(Profile, [_GateItem|DutyItems]),
    member(item(ProposedDuty, _, DutyCitation), DutyItems),
    memberd_t(ProposedDuty, ApplyingDuties, Applies),
    action_status(Applies, Action, DutyCitation, Status, Citations).

action_status(true, omit(_), DutyCitation, not_allowed, [DutyCitation]) :-
    implements(eu_reg_2022_2554_art_16_1).
action_status(true, perform(_), DutyCitation, allowed, [DutyCitation]) :-
    implements(eu_reg_2022_2554_art_16_1).
action_status(false, omit(_), DutyCitation, allowed, [DutyCitation]).
action_status(false, perform(_), DutyCitation, allowed, [DutyCitation]).
