% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_policies_and_risk_management_fixtures, [dora_rts_policies_and_risk_management_subject/1, dora_rts_policies_and_risk_management_profile_for/2, dora_rts_policies_and_risk_management_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [(=)/3]).
:- use_module(m__eu_dora_rts_policies_and_risk_management_dora_rts_policies_and_risk_management, [decide_dora_rts_policies_and_risk_management/2]).
:- use_module(library(reif), [if_/3]).

dora_rts_policies_and_risk_management_subject(all_performed).
dora_rts_policies_and_risk_management_subject(one_failing_network_security).
dora_rts_policies_and_risk_management_subject(article_16_1_entity).
dora_rts_policies_and_risk_management_subject(gate_true_with_failing_duty).
dora_rts_policies_and_risk_management_subject(gate_absent).
dora_rts_policies_and_risk_management_subject(one_duty_absent).
dora_rts_policies_and_risk_management_subject(unsure_review).
dora_rts_policies_and_risk_management_subject(failing_and_absent).
dora_rts_policies_and_risk_management_subject(absent_before_unsure).
dora_rts_policies_and_risk_management_subject(second_paragraph_failing).
dora_rts_policies_and_risk_management_subject(unsure_gate).
dora_rts_policies_and_risk_management_subject(duplicate_and_unknown_keys).
dora_rts_policies_and_risk_management_subject(not_an_attribute_list).

dora_rts_policies_and_risk_management_profile_for(Subject, Profile) :-
    subject_edits(Subject, ProfileEdits),
    base_profile(BaseProfile),
    foldl(apply_edit, ProfileEdits, BaseProfile, Profile).
dora_rts_policies_and_risk_management_profile_for(not_an_attribute_list, [financial_entity_is_article_16_1_entity - false]).

subject_edits(all_performed, []).
subject_edits(one_failing_network_security, [set(security_policies_ensure_security_of_networks, false)]).
subject_edits(article_16_1_entity, [set(financial_entity_is_article_16_1_entity, true)]).
subject_edits(gate_true_with_failing_duty, [set(financial_entity_is_article_16_1_entity, true), set(security_policies_ensure_security_of_networks, false)]).
subject_edits(gate_absent, [drop(financial_entity_is_article_16_1_entity)]).
subject_edits(one_duty_absent, [drop(risk_treatment_procedure_ensures_assessment_of_corrective_actions)]).
subject_edits(unsure_review, [set(security_policies_reviewed_in_accordance_with_article_6_5, unsure)]).
subject_edits(failing_and_absent, [set(security_policies_ensure_security_of_networks, false), drop(size_risk_profile_and_complexity_taken_into_account)]).
subject_edits(absent_before_unsure, [set(size_risk_profile_and_complexity_taken_into_account, unsure), drop(risk_treatment_procedure_ensures_assessment_of_corrective_actions)]).
subject_edits(second_paragraph_failing, [set(risk_treatment_procedure_ensures_assessment_of_corrective_actions, false)]).
subject_edits(unsure_gate, [set(financial_entity_is_article_16_1_entity, unsure)]).
subject_edits(duplicate_and_unknown_keys, [add(attribute(security_policies_ensure_security_of_networks, true)), add(attribute(entity_type, credit_institution))]).

base_profile([attribute(financial_entity_is_article_16_1_entity, false), attribute(size_risk_profile_and_complexity_taken_into_account, true), attribute(ict_security_policies_embedded_in_ict_risk_management_framework, true), attribute(security_policies_ensure_security_of_networks, true), attribute(security_policies_contain_safeguards_against_intrusions_and_data_misuse, true), attribute(security_policies_preserve_availability_authenticity_integrity_and_confidentiality_of_data, true), attribute(security_policies_guarantee_accurate_and_prompt_data_transmission, true), attribute(security_policies_aligned_to_information_security_objectives, true), attribute(security_policies_indicate_date_of_management_body_approval, true), attribute(security_policies_contain_indicators_and_measures_for_implementation_and_exceptions, true), attribute(security_policies_specify_staff_responsibilities_for_ict_security, true), attribute(security_policies_specify_consequences_of_staff_non_compliance, true), attribute(security_policies_list_documentation_to_be_maintained, true), attribute(security_policies_specify_segregation_of_duties_arrangements, true), attribute(security_policies_consider_leading_practices_and_standards, true), attribute(security_policies_identify_roles_for_development_implementation_and_maintenance, true), attribute(security_policies_reviewed_in_accordance_with_article_6_5, true), attribute(security_policies_take_material_changes_into_account, true), attribute(ict_risk_management_policies_and_procedures_developed_documented_and_implemented, true), attribute(risk_management_policies_indicate_approval_of_risk_tolerance_level, true), attribute(risk_management_policies_contain_risk_assessment_procedure_and_methodology, true), attribute(risk_management_policies_contain_risk_treatment_procedure, true), attribute(risk_management_policies_contain_residual_risk_provisions, true), attribute(risk_management_policies_contain_risk_monitoring_provisions, true), attribute(risk_management_policies_contain_process_for_strategy_changes, true), attribute(risk_treatment_procedure_ensures_monitoring_of_treatment_effectiveness, true), attribute(risk_treatment_procedure_ensures_assessment_of_risk_tolerance_attainment, true), attribute(risk_treatment_procedure_ensures_assessment_of_corrective_actions, true)]).

apply_edit(set(ProfileKey, NewValue), ProfileIn, ProfileOut) :-
    set_value(ProfileIn, ProfileKey, NewValue, ProfileOut).
apply_edit(drop(ProfileKey), ProfileIn, ProfileOut) :-
    drop_key(ProfileIn, ProfileKey, ProfileOut).
apply_edit(add(Attribute), ProfileIn, ProfileOut) :-
    append(ProfileIn, [Attribute], ProfileOut).

set_value([], _, _, []).
set_value([attribute(AttributeKey, Value)|Attributes], ProfileKey, NewValue, [attribute(AttributeKey, Written)|Rewritten]) :-
    if_(AttributeKey = ProfileKey, Written = NewValue, Written = Value),
    set_value(Attributes, ProfileKey, NewValue, Rewritten).

drop_key([], _, []).
drop_key([attribute(AttributeKey, Value)|Attributes], ProfileKey, Remaining) :-
    if_(AttributeKey = ProfileKey, Remaining = Rewritten, Remaining = [attribute(AttributeKey, Value)|Rewritten]),
    drop_key(Attributes, ProfileKey, Rewritten).

dora_rts_policies_and_risk_management_assess(Subject, Result) :-
    dora_rts_policies_and_risk_management_profile_for(Subject, Profile),
    decide_dora_rts_policies_and_risk_management(Profile, Result).
