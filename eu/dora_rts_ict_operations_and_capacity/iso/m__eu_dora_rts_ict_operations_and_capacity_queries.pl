% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_ict_operations_and_capacity_queries, [dora_rts_ict_operations_and_capacity_profile_keys/1, dora_rts_ict_operations_and_capacity_what_if/4, dora_rts_ict_operations_and_capacity_compliance_check/3, complete/0, incomplete/0, none_outstanding/0, simplified_framework_entity/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_kernel, [dora_rts_ict_operations_and_capacity_input_problems/2]).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_dora_rts_ict_operations_and_capacity, [dora_rts_ict_operations_and_capacity_status/2, rts_ict_operations_and_capacity_duties_required/3, dora_rts_ict_operations_and_capacity_checklist/2]).

dora_rts_ict_operations_and_capacity_profile_keys([financial_entity_is_article_16_1_entity, development_or_testing_performed_in_production_environment, ict_operations_policies_and_procedures_developed_documented_and_implemented, ict_operations_policies_specify_operation_monitoring_control_and_restoration_of_ict_assets, ict_operations_policies_cover_secure_installation_to_deinstallation_of_ict_systems, ict_operations_policies_cover_management_of_information_assets_used_by_ict_assets, ict_operations_policies_cover_identification_and_control_of_legacy_ict_systems, ict_operations_policies_cover_backup_and_restore_requirements, ict_operations_policies_cover_scheduling_requirements_considering_interdependencies, ict_operations_policies_cover_audit_trail_and_system_log_protocols, ict_operations_policies_cover_internal_audit_and_testing_minimising_disruption, ict_operations_policies_cover_separation_of_production_from_non_production_environments, ict_operations_policies_cover_development_and_testing_in_separated_environments, ict_operations_policies_cover_development_and_testing_in_production_environments, ict_operations_policies_cover_error_handling_procedures_and_protocols, ict_operations_policies_cover_support_and_escalation_contacts, ict_operations_policies_cover_restart_rollback_and_recovery_procedures, environment_separation_considers_all_components_of_the_environment, production_testing_instances_identified_reasoned_time_limited_and_approved, security_of_ict_systems_and_production_data_ensured_during_production_testing, capacity_and_performance_management_procedures_developed_documented_and_implemented, capacity_procedures_identify_capacity_requirements_of_ict_systems, capacity_procedures_apply_resource_optimisation, capacity_monitoring_maintains_and_improves_availability_of_data_and_ict_systems, capacity_monitoring_maintains_and_improves_efficiency_of_ict_systems, capacity_monitoring_maintains_and_improves_prevention_of_ict_capacity_shortages, capacity_procedures_ensure_measures_for_long_procurement_or_resource_intensive_systems]).

complete.

incomplete.

none_outstanding.

simplified_framework_entity.

dora_rts_ict_operations_and_capacity_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    dora_rts_ict_operations_and_capacity_input_problems(Profile, Problems),
    what_if_for(Problems, Profile, OverriddenKey, NewValue, NewStatus).

what_if_for([_|_], Profile, _, _, NewStatus) :-
    dora_rts_ict_operations_and_capacity_status(Profile, NewStatus).
what_if_for([], Profile, OverriddenKey, NewValue, NewStatus) :-
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    dora_rts_ict_operations_and_capacity_status(Hypothesis, NewStatus).

override_attribute([], OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)]).
override_attribute([attribute(ElementKey, _)|Remaining], OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)|Kept]) :-
    ElementKey == OverriddenKey,
    remove_attribute(Remaining, OverriddenKey, Kept).
override_attribute([attribute(ElementKey, ElementValue)|Remaining], OverriddenKey, NewValue, [attribute(ElementKey, ElementValue)|Kept]) :-
    ElementKey \== OverriddenKey,
    override_attribute(Remaining, OverriddenKey, NewValue, Kept).

remove_attribute([], _, []).
remove_attribute([attribute(ElementKey, _)|Remaining], OverriddenKey, Kept) :-
    ElementKey == OverriddenKey,
    remove_attribute(Remaining, OverriddenKey, Kept).
remove_attribute([attribute(ElementKey, ElementValue)|Remaining], OverriddenKey, [attribute(ElementKey, ElementValue)|Kept]) :-
    ElementKey \== OverriddenKey,
    remove_attribute(Remaining, OverriddenKey, Kept).

dora_rts_ict_operations_and_capacity_compliance_check(Profile, omit(DutyName), Verdict) :-
    rts_ict_operations_and_capacity_duties_required(Profile, RequiredResult, _RequiredCitations),
    omission_verdict_for(RequiredResult, Profile, DutyName, Verdict).

omission_verdict_for(input_problems(Problems), _, _, input_problems(Problems)).
omission_verdict_for(simplified_framework_entity, _, _, simplified_framework_entity).
omission_verdict_for(indeterminate(MissingKeys), _, _, indeterminate(MissingKeys)).
omission_verdict_for(required(Duties), Profile, DutyName, Verdict) :-
    dora_rts_ict_operations_and_capacity_checklist(Profile, Items),
    findall(ItemName, member(item(ItemName, _, _), Items), DutyNames),
    memberd_t(DutyName, DutyNames, Known),
    known_duty_verdict(Known, Duties, Items, DutyName, Verdict).

known_duty_verdict(false, _, _, DutyName, unknown_action(omit(DutyName))).
known_duty_verdict(true, Duties, Items, DutyName, Verdict) :-
    member(item(DutyName, _, Citations), Items),
    memberd_t(DutyName, Duties, Applies),
    omission_verdict(Applies, DutyName, Citations, Verdict).

omission_verdict(true, DutyName, Citations, forbidden(omit(DutyName), Citations)).
omission_verdict(false, DutyName, Citations, permitted(omit(DutyName), Citations)).

test(the_schema_has_twenty_seven_keys) :-
    dora_rts_ict_operations_and_capacity_profile_keys(ProfileKeys),
    length(ProfileKeys, 27).
test(the_final_result_atoms_are_defined) :-
    complete,
    incomplete,
    none_outstanding,
    simplified_framework_entity.
test(the_result_constructors_build_and_destructure) :-
    Reason = open_textured(capacity_procedures_apply_resource_optimisation, cite(eu_reg_2024_1774_art_9_1_b)),
    Result = needs_legal_review(Reason, [inputs_relied_on([])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == capacity_procedures_apply_resource_optimisation,
    CitationKey == eu_reg_2024_1774_art_9_1_b,
    Pairs == [].
test(omitting_an_always_duty_is_forbidden) :-
    dora_rts_ict_operations_and_capacity_compliance_check([attribute(financial_entity_is_article_16_1_entity, false), attribute(development_or_testing_performed_in_production_environment, false)], omit(backup_and_restore_requirements), forbidden(omit(backup_and_restore_requirements), [cite(eu_reg_2024_1774_art_8_2_b_i)])).
test(omitting_production_security_without_production_is_permitted) :-
    dora_rts_ict_operations_and_capacity_compliance_check([attribute(financial_entity_is_article_16_1_entity, false), attribute(development_or_testing_performed_in_production_environment, false)], omit(security_during_production_testing), permitted(omit(security_during_production_testing), [cite(eu_reg_2024_1774_art_8_2)])).
test(omitting_production_security_with_production_is_forbidden) :-
    dora_rts_ict_operations_and_capacity_compliance_check([attribute(financial_entity_is_article_16_1_entity, false), attribute(development_or_testing_performed_in_production_environment, true)], omit(security_during_production_testing), forbidden(omit(security_during_production_testing), [cite(eu_reg_2024_1774_art_8_2)])).
test(compliance_check_gate_true) :-
    dora_rts_ict_operations_and_capacity_compliance_check([attribute(financial_entity_is_article_16_1_entity, true)], omit(backup_and_restore_requirements), simplified_framework_entity).
test(compliance_check_gate_absent) :-
    dora_rts_ict_operations_and_capacity_compliance_check([], omit(backup_and_restore_requirements), indeterminate([financial_entity_is_article_16_1_entity])).
test(compliance_check_unknown_duty) :-
    dora_rts_ict_operations_and_capacity_compliance_check([attribute(financial_entity_is_article_16_1_entity, false), attribute(development_or_testing_performed_in_production_environment, false)], omit(painting_the_office), unknown_action(omit(painting_the_office))).
test(compliance_check_answers_once) :-
    findall(Verdict, dora_rts_ict_operations_and_capacity_compliance_check([attribute(financial_entity_is_article_16_1_entity, false), attribute(development_or_testing_performed_in_production_environment, true)], omit(monitoring_of_efficiency), Verdict), Verdicts),
    length(Verdicts, 1).
test(what_if_the_gate_were_true) :-
    dora_rts_ict_operations_and_capacity_what_if([attribute(financial_entity_is_article_16_1_entity, false)], financial_entity_is_article_16_1_entity, true, simplified_framework_entity).
test(what_if_adds_an_absent_gate) :-
    dora_rts_ict_operations_and_capacity_what_if([], financial_entity_is_article_16_1_entity, true, simplified_framework_entity).
test(what_if_keeps_a_badly_formed_profile) :-
    dora_rts_ict_operations_and_capacity_what_if([attribute(financial_entity_is_article_16_1_entity, unsure)], financial_entity_is_article_16_1_entity, true, input_problems([wrong_type(financial_entity_is_article_16_1_entity)])).

test(omitting_an_always_duty_is_not_permitted, fail) :-
    dora_rts_ict_operations_and_capacity_compliance_check([attribute(financial_entity_is_article_16_1_entity, false), attribute(development_or_testing_performed_in_production_environment, false)], omit(backup_and_restore_requirements), permitted(_, _)).
