% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_simplified_testing_continuity_and_report_fixtures, [dora_rts_simplified_testing_continuity_and_report_subject/1, dora_rts_simplified_testing_continuity_and_report_profile_for/2, dora_rts_simplified_testing_continuity_and_report_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_dora_rts_simplified_testing_continuity_and_report, [decide_dora_rts_simplified_testing_continuity_and_report/2]).

dora_rts_simplified_testing_continuity_and_report_subject(gate_false_entity).
dora_rts_simplified_testing_continuity_and_report_subject(gate_true_alone).
dora_rts_simplified_testing_continuity_and_report_subject(gate_absent_empty_profile).
dora_rts_simplified_testing_continuity_and_report_subject(all_performed_no_request).
dora_rts_simplified_testing_continuity_and_report_subject(one_base_duty_not_performed).
dora_rts_simplified_testing_continuity_and_report_subject(all_performed_request_both_reasons).
dora_rts_simplified_testing_continuity_and_report_subject(evidence_not_performed_supervisory_reason).
dora_rts_simplified_testing_continuity_and_report_subject(evidence_not_performed_no_supervisory_reason).
dora_rts_simplified_testing_continuity_and_report_subject(request_absent_base_performed).
dora_rts_simplified_testing_continuity_and_report_subject(reason_triggers_absent_all_performed).
dora_rts_simplified_testing_continuity_and_report_subject(base_duty_false_others_absent).
dora_rts_simplified_testing_continuity_and_report_subject(report_duty_false_request_absent).
dora_rts_simplified_testing_continuity_and_report_subject(report_duty_false_request_true).
dora_rts_simplified_testing_continuity_and_report_subject(unsure_base_duty).
dora_rts_simplified_testing_continuity_and_report_subject(unsure_report_duty_request_true).
dora_rts_simplified_testing_continuity_and_report_subject(several_duties_outstanding).
dora_rts_simplified_testing_continuity_and_report_subject(unknown_microenterprise_key).
dora_rts_simplified_testing_continuity_and_report_subject(duplicate_gate_key).
dora_rts_simplified_testing_continuity_and_report_subject(unsure_gate_wrong_type).
dora_rts_simplified_testing_continuity_and_report_subject(not_attribute_list).

base_duty_keys([ict_security_testing_plan_established_and_implemented, ict_security_measures_reviewed_assessed_and_tested, security_test_results_evaluated_and_measures_updated, ict_systems_acquisition_and_development_procedure_in_place, requirements_specified_and_approved_before_acquisition, ict_systems_tested_and_approved_before_use_and_changes, alteration_and_manipulation_risk_measures_identified, ict_project_management_procedure_in_place, ict_change_management_procedure_in_place, continuity_plans_developed_on_disruption_and_scenario_analysis, continuity_plans_approved_by_management_body, continuity_plans_documented_and_readily_accessible, continuity_plans_allocate_sufficient_resources, continuity_plans_establish_recovery_levels_and_timeframes, continuity_plans_identify_activation_conditions_and_actions, continuity_plans_identify_restoration_and_recovery_measures, continuity_plans_identify_backup_procedures_scope_and_frequency, continuity_plans_consider_alternative_options, continuity_plans_specify_communication_and_escalation, continuity_plans_updated_with_lessons_learned, continuity_plans_tested_yearly_and_on_major_change, continuity_plan_testing_demonstrates_viability_and_finds_deficiencies, continuity_test_results_documented_and_deficiencies_reported]).

report_duty_keys([review_report_submitted_in_searchable_electronic_format, review_report_describes_context, review_report_has_executive_summary, review_report_informs_on_reported_area, review_report_summarises_major_framework_changes, review_report_describes_impact_of_major_changes, review_report_states_approval_date_where_applicable, review_report_describes_reasons_for_review, review_report_gives_evidence_of_supervisory_instructions, review_report_lists_incidents_with_root_cause_analysis, review_report_states_review_period, review_report_names_person_responsible, review_report_summarises_findings_and_self_assessment, review_report_states_remedying_measures, review_report_states_overall_conclusions]).

attributes_with_changes([], _, _, []).
attributes_with_changes([Key|Keys], Default, Changes, [attribute(Key, Value)|Attributes]) :-
    value_for(Key, Default, Changes, Value),
    attributes_with_changes(Keys, Default, Changes, Attributes).

value_for(_, Default, [], Default).
value_for(Key, _, [Key - Value|_], Value).
value_for(Key, Default, [Other - _|Changes], Value) :-
    dif(Key, Other),
    value_for(Key, Default, Changes, Value).

base_attributes(Changes, Attributes) :-
    base_duty_keys(Keys),
    attributes_with_changes(Keys, true, Changes, Attributes).

report_attributes(Changes, Attributes) :-
    report_duty_keys(Keys),
    attributes_with_changes(Keys, true, Changes, Attributes).

dora_rts_simplified_testing_continuity_and_report_profile_for(gate_false_entity, [attribute(financial_entity_is_article_16_1_entity, false)]).
dora_rts_simplified_testing_continuity_and_report_profile_for(gate_true_alone, [attribute(financial_entity_is_article_16_1_entity, true)]).
dora_rts_simplified_testing_continuity_and_report_profile_for(gate_absent_empty_profile, []).
dora_rts_simplified_testing_continuity_and_report_profile_for(all_performed_no_request, Profile) :-
    base_attributes([], Base),
    Profile = [attribute(financial_entity_is_article_16_1_entity, true), attribute(authority_requested_framework_review_report, false)|Base].
dora_rts_simplified_testing_continuity_and_report_profile_for(one_base_duty_not_performed, Profile) :-
    base_attributes([ict_change_management_procedure_in_place - false], Base),
    Profile = [attribute(financial_entity_is_article_16_1_entity, true), attribute(authority_requested_framework_review_report, false)|Base].
dora_rts_simplified_testing_continuity_and_report_profile_for(all_performed_request_both_reasons, Profile) :-
    base_attributes([], Base),
    report_attributes([], Report),
    append(Base, Report, Duties),
    Profile = [attribute(financial_entity_is_article_16_1_entity, true), attribute(authority_requested_framework_review_report, true), attribute(framework_review_initiated_following_supervisory_instructions, true), attribute(framework_review_initiated_following_ict_related_incidents, true)|Duties].
dora_rts_simplified_testing_continuity_and_report_profile_for(evidence_not_performed_supervisory_reason, Profile) :-
    base_attributes([], Base),
    report_attributes([review_report_gives_evidence_of_supervisory_instructions - false], Report),
    append(Base, Report, Duties),
    Profile = [attribute(financial_entity_is_article_16_1_entity, true), attribute(authority_requested_framework_review_report, true), attribute(framework_review_initiated_following_supervisory_instructions, true), attribute(framework_review_initiated_following_ict_related_incidents, true)|Duties].
dora_rts_simplified_testing_continuity_and_report_profile_for(evidence_not_performed_no_supervisory_reason, Profile) :-
    base_attributes([], Base),
    report_attributes([review_report_gives_evidence_of_supervisory_instructions - false], Report),
    append(Base, Report, Duties),
    Profile = [attribute(financial_entity_is_article_16_1_entity, true), attribute(authority_requested_framework_review_report, true), attribute(framework_review_initiated_following_supervisory_instructions, false), attribute(framework_review_initiated_following_ict_related_incidents, true)|Duties].
dora_rts_simplified_testing_continuity_and_report_profile_for(request_absent_base_performed, Profile) :-
    base_attributes([], Base),
    Profile = [attribute(financial_entity_is_article_16_1_entity, true)|Base].
dora_rts_simplified_testing_continuity_and_report_profile_for(reason_triggers_absent_all_performed, Profile) :-
    base_attributes([], Base),
    report_attributes([], Report),
    append(Base, Report, Duties),
    Profile = [attribute(financial_entity_is_article_16_1_entity, true), attribute(authority_requested_framework_review_report, true)|Duties].
dora_rts_simplified_testing_continuity_and_report_profile_for(base_duty_false_others_absent, [attribute(financial_entity_is_article_16_1_entity, true), attribute(ict_change_management_procedure_in_place, false)]).
dora_rts_simplified_testing_continuity_and_report_profile_for(report_duty_false_request_absent, Profile) :-
    base_attributes([], Base),
    append(Base, [attribute(review_report_describes_context, false)], Duties),
    Profile = [attribute(financial_entity_is_article_16_1_entity, true)|Duties].
dora_rts_simplified_testing_continuity_and_report_profile_for(report_duty_false_request_true, Profile) :-
    base_attributes([], Base),
    report_attributes([review_report_describes_context - false], Report),
    append(Base, Report, Duties),
    Profile = [attribute(financial_entity_is_article_16_1_entity, true), attribute(authority_requested_framework_review_report, true), attribute(framework_review_initiated_following_supervisory_instructions, false), attribute(framework_review_initiated_following_ict_related_incidents, false)|Duties].
dora_rts_simplified_testing_continuity_and_report_profile_for(unsure_base_duty, Profile) :-
    base_attributes([continuity_plans_allocate_sufficient_resources - unsure], Base),
    Profile = [attribute(financial_entity_is_article_16_1_entity, true), attribute(authority_requested_framework_review_report, false)|Base].
dora_rts_simplified_testing_continuity_and_report_profile_for(unsure_report_duty_request_true, Profile) :-
    base_attributes([], Base),
    report_attributes([review_report_states_review_period - unsure], Report),
    append(Base, Report, Duties),
    Profile = [attribute(financial_entity_is_article_16_1_entity, true), attribute(authority_requested_framework_review_report, true), attribute(framework_review_initiated_following_supervisory_instructions, false), attribute(framework_review_initiated_following_ict_related_incidents, false)|Duties].
dora_rts_simplified_testing_continuity_and_report_profile_for(several_duties_outstanding, Profile) :-
    base_attributes([ict_security_testing_plan_established_and_implemented - false, continuity_plans_identify_backup_procedures_scope_and_frequency - false, continuity_test_results_documented_and_deficiencies_reported - false], Base),
    Profile = [attribute(financial_entity_is_article_16_1_entity, true), attribute(authority_requested_framework_review_report, false)|Base].
dora_rts_simplified_testing_continuity_and_report_profile_for(unknown_microenterprise_key, [attribute(financial_entity_is_article_16_1_entity, true), attribute(financial_entity_is_microenterprise, true)]).
dora_rts_simplified_testing_continuity_and_report_profile_for(duplicate_gate_key, [attribute(financial_entity_is_article_16_1_entity, true), attribute(financial_entity_is_article_16_1_entity, false)]).
dora_rts_simplified_testing_continuity_and_report_profile_for(unsure_gate_wrong_type, [attribute(financial_entity_is_article_16_1_entity, unsure)]).
dora_rts_simplified_testing_continuity_and_report_profile_for(not_attribute_list, [financial_entity_is_article_16_1_entity - true]).

dora_rts_simplified_testing_continuity_and_report_assess(Subject, Result) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(Subject, Profile),
    decide_dora_rts_simplified_testing_continuity_and_report(Profile, Result).
