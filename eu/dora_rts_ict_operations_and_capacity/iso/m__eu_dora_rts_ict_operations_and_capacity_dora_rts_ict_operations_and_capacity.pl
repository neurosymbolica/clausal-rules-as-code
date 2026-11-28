% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_ict_operations_and_capacity_dora_rts_ict_operations_and_capacity, [rts_ict_operations_and_capacity_duties_required/3, rts_ict_operations_and_capacity_duties_complete/3, rts_ict_operations_and_capacity_duties_outstanding/3, decide_dora_rts_ict_operations_and_capacity/2, dora_rts_ict_operations_and_capacity_status/2, dora_rts_ict_operations_and_capacity_checklist/2, dora_rts_ict_operations_and_capacity_decision_resolvable/1, dora_rts_ict_operations_and_capacity_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_keys/2]).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_kernel, [dora_rts_ict_operations_and_capacity_input_problems/2]).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_citations, [implements/1]).

dora_rts_ict_operations_and_capacity_status_values([complete, incomplete, simplified_framework_entity]).

fixed_citations([cite(eu_reg_2024_1774_art_8_1), cite(eu_reg_2024_1774_art_8_2), cite(eu_reg_2024_1774_art_9_1), cite(eu_reg_2024_1774_art_9_2)]).

duty(ict_operations_policies_and_procedures, ict_operations_policies_and_procedures_developed_documented_and_implemented, cite(eu_reg_2024_1774_art_8_1), cite(eu_reg_2024_1774_art_8_1), []).
duty(ict_operations_policies_specify_management_of_ict_assets, ict_operations_policies_specify_operation_monitoring_control_and_restoration_of_ict_assets, cite(eu_reg_2024_1774_art_8_1), cite(eu_reg_2024_1774_art_8_1), []).
duty(secure_installation_maintenance_configuration_and_deinstallation, ict_operations_policies_cover_secure_installation_to_deinstallation_of_ict_systems, cite(eu_reg_2024_1774_art_8_2_a_i), cite(eu_reg_2024_1774_art_8_2), []).
duty(management_of_information_assets, ict_operations_policies_cover_management_of_information_assets_used_by_ict_assets, cite(eu_reg_2024_1774_art_8_2_a_ii), cite(eu_reg_2024_1774_art_8_2), []).
duty(identification_and_control_of_legacy_ict_systems, ict_operations_policies_cover_identification_and_control_of_legacy_ict_systems, cite(eu_reg_2024_1774_art_8_2_a_iii), cite(eu_reg_2024_1774_art_8_2), []).
duty(backup_and_restore_requirements, ict_operations_policies_cover_backup_and_restore_requirements, cite(eu_reg_2024_1774_art_8_2_b_i), cite(eu_reg_2024_1774_art_8_2), []).
duty(scheduling_requirements, ict_operations_policies_cover_scheduling_requirements_considering_interdependencies, cite(eu_reg_2024_1774_art_8_2_b_ii), cite(eu_reg_2024_1774_art_8_2), []).
duty(audit_trail_and_system_log_protocols, ict_operations_policies_cover_audit_trail_and_system_log_protocols, cite(eu_reg_2024_1774_art_8_2_b_iii), cite(eu_reg_2024_1774_art_8_2), []).
duty(audit_and_testing_with_minimal_disruption, ict_operations_policies_cover_internal_audit_and_testing_minimising_disruption, cite(eu_reg_2024_1774_art_8_2_b_iv), cite(eu_reg_2024_1774_art_8_2), []).
duty(separation_of_production_environments, ict_operations_policies_cover_separation_of_production_from_non_production_environments, cite(eu_reg_2024_1774_art_8_2_b_v), cite(eu_reg_2024_1774_art_8_2), []).
duty(development_and_testing_in_separated_environments, ict_operations_policies_cover_development_and_testing_in_separated_environments, cite(eu_reg_2024_1774_art_8_2_b_vi), cite(eu_reg_2024_1774_art_8_2), []).
duty(development_and_testing_in_production_environments, ict_operations_policies_cover_development_and_testing_in_production_environments, cite(eu_reg_2024_1774_art_8_2_b_vii), cite(eu_reg_2024_1774_art_8_2), []).
duty(error_handling_procedures_and_protocols, ict_operations_policies_cover_error_handling_procedures_and_protocols, cite(eu_reg_2024_1774_art_8_2_c_i), cite(eu_reg_2024_1774_art_8_2), []).
duty(support_and_escalation_contacts, ict_operations_policies_cover_support_and_escalation_contacts, cite(eu_reg_2024_1774_art_8_2_c_ii), cite(eu_reg_2024_1774_art_8_2), []).
duty(restart_rollback_and_recovery_procedures, ict_operations_policies_cover_restart_rollback_and_recovery_procedures, cite(eu_reg_2024_1774_art_8_2_c_iii), cite(eu_reg_2024_1774_art_8_2), []).
duty(separation_considers_all_environment_components, environment_separation_considers_all_components_of_the_environment, cite(eu_reg_2024_1774_art_8_2), cite(eu_reg_2024_1774_art_8_2), []).
duty(production_testing_instances_identified_and_approved, production_testing_instances_identified_reasoned_time_limited_and_approved, cite(eu_reg_2024_1774_art_8_2), cite(eu_reg_2024_1774_art_8_2), []).
duty(security_during_production_testing, security_of_ict_systems_and_production_data_ensured_during_production_testing, cite(eu_reg_2024_1774_art_8_2), cite(eu_reg_2024_1774_art_8_2), [condition(development_or_testing_performed_in_production_environment, true)]).
duty(capacity_and_performance_management_procedures, capacity_and_performance_management_procedures_developed_documented_and_implemented, cite(eu_reg_2024_1774_art_9_1), cite(eu_reg_2024_1774_art_9_1), []).
duty(identification_of_capacity_requirements, capacity_procedures_identify_capacity_requirements_of_ict_systems, cite(eu_reg_2024_1774_art_9_1_a), cite(eu_reg_2024_1774_art_9_1), []).
duty(application_of_resource_optimisation, capacity_procedures_apply_resource_optimisation, cite(eu_reg_2024_1774_art_9_1_b), cite(eu_reg_2024_1774_art_9_1), []).
duty(monitoring_of_availability, capacity_monitoring_maintains_and_improves_availability_of_data_and_ict_systems, cite(eu_reg_2024_1774_art_9_1_c_i), cite(eu_reg_2024_1774_art_9_1), []).
duty(monitoring_of_efficiency, capacity_monitoring_maintains_and_improves_efficiency_of_ict_systems, cite(eu_reg_2024_1774_art_9_1_c_ii), cite(eu_reg_2024_1774_art_9_1), []).
duty(prevention_of_capacity_shortages, capacity_monitoring_maintains_and_improves_prevention_of_ict_capacity_shortages, cite(eu_reg_2024_1774_art_9_1_c_iii), cite(eu_reg_2024_1774_art_9_1), []).
duty(measures_for_long_procurement_or_resource_intensive_systems, capacity_procedures_ensure_measures_for_long_procurement_or_resource_intensive_systems, cite(eu_reg_2024_1774_art_9_2), cite(eu_reg_2024_1774_art_9_2), []).

profile_key_order(ProfileKeys) :-
    findall(DutyKey, duty(_, DutyKey, _, _, _), DutyKeys),
    ProfileKeys = [financial_entity_is_article_16_1_entity, development_or_testing_performed_in_production_environment|DutyKeys].

key_state(Profile, ProfileKey, KeyValue) :-
    profile_get(Profile, ProfileKey, KeyValue).
key_state(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).

first_of([], []).
first_of([FirstItem|_], [FirstItem]).

considered_standing(applies).
considered_standing(open).

relied_on_pairs(Profile, Pairs) :-
    profile_key_order(ProfileKeys),
    findall(ProfileKey - KeyValue, (member(ProfileKey, ProfileKeys), profile_get(Profile, ProfileKey, KeyValue)), Pairs).

conditions_standing(_, [], applies).
conditions_standing(Profile, [condition(TriggerKey, WantedValue)|RemainingConditions], Standing) :-
    implements(eu_reg_2024_1774_art_8_2),
    key_state(Profile, TriggerKey, TriggerValue),
    condition_status(TriggerValue, WantedValue, ConditionStatus),
    conditions_standing(Profile, RemainingConditions, RemainingStanding),
    combine_standing(ConditionStatus, RemainingStanding, Standing).

condition_status(absent, _, open).
condition_status(WantedValue, WantedValue, holds).
condition_status(TriggerValue, WantedValue, fails) :-
    dif(TriggerValue, absent),
    dif(TriggerValue, WantedValue).

combine_standing(holds, Standing, Standing).
combine_standing(fails, _, excluded).
combine_standing(open, applies, open).
combine_standing(open, open, open).
combine_standing(open, excluded, excluded).

duty_entries(Profile, Entries) :-
    implements(eu_reg_2024_1774_art_8_1),
    implements(eu_reg_2024_1774_art_9_1),
    findall(entry(DutyName, ProfileKey, JudgementValue, Standing, OwnCitation, ParagraphCitation), (duty(DutyName, ProfileKey, OwnCitation, ParagraphCitation, Conditions), key_state(Profile, ProfileKey, JudgementValue), conditions_standing(Profile, Conditions, Standing)), Entries).

failing_entries(Entries, Failing) :-
    implements(eu_reg_2024_1774_art_8_1),
    findall(entry(DutyName, ProfileKey, false, applies, OwnCitation, ParagraphCitation), member(entry(DutyName, ProfileKey, false, applies, OwnCitation, ParagraphCitation), Entries), Failing).

absent_applying_keys(Entries, ProfileKeys) :-
    findall(ProfileKey, member(entry(_, ProfileKey, absent, applies, _, _), Entries), ProfileKeys).

open_entry_keys(Entries, WantedValues, ProfileKeys) :-
    findall(ProfileKey, (member(entry(_, ProfileKey, JudgementValue, open, _, _), Entries), member(JudgementValue, WantedValues)), ProfileKeys).

first_unsure_key(Entries, UnsureKeys) :-
    findall(ProfileKey - OwnCitation, (member(entry(_, ProfileKey, unsure, Standing, OwnCitation, _), Entries), considered_standing(Standing)), AllUnsure),
    first_of(AllUnsure, UnsureKeys).

rts_ict_operations_and_capacity_duties_required(Profile, Result, Citations) :-
    query_answer(required_duties, Profile, Result, Citations).

rts_ict_operations_and_capacity_duties_complete(Profile, Result, Citations) :-
    query_answer(complete_duties, Profile, Result, Citations).

rts_ict_operations_and_capacity_duties_outstanding(Profile, Result, Citations) :-
    query_answer(outstanding_duties, Profile, Result, Citations).

query_answer(QueryName, Profile, Result, Citations) :-
    dora_rts_ict_operations_and_capacity_input_problems(Profile, Problems),
    problems_answer(Problems, QueryName, Profile, Result, Citations).

problems_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
problems_answer([], QueryName, Profile, Result, Citations) :-
    key_state(Profile, financial_entity_is_article_16_1_entity, GateValue),
    gate_answer(GateValue, QueryName, Profile, Result, Citations).

gate_answer(true, _, _, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    implements(eu_reg_2022_2554_art_16_1),
    implements(eu_reg_2024_1774_art_28_1).
gate_answer(absent, _, _, indeterminate([financial_entity_is_article_16_1_entity]), []) :-
    implements(eu_reg_2022_2554_art_16_1).
gate_answer(false, QueryName, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    key_state(Profile, development_or_testing_performed_in_production_environment, TriggerValue),
    duty_entries(Profile, Entries),
    query_after_gate(QueryName, TriggerValue, Entries, Profile, Result, Citations).

query_after_gate(required_duties, TriggerValue, Entries, _, Result, Citations) :-
    required_answer(TriggerValue, Entries, Result, Citations).
query_after_gate(complete_duties, TriggerValue, Entries, Profile, Result, Citations) :-
    complete_answer(TriggerValue, Entries, Profile, Result, Citations).
query_after_gate(outstanding_duties, TriggerValue, Entries, Profile, Result, Citations) :-
    outstanding_answer(TriggerValue, Entries, Profile, Result, Citations).

required_answer(absent, _, indeterminate([development_or_testing_performed_in_production_environment]), []) :-
    implements(eu_reg_2024_1774_art_8_2).
required_answer(TriggerValue, Entries, required(Duties), Citations) :-
    implements(eu_reg_2024_1774_art_8_1),
    dif(TriggerValue, absent),
    findall(DutyName, member(entry(DutyName, _, _, applies, _, _), Entries), Duties),
    findall(ParagraphCitation, member(entry(_, _, _, applies, _, ParagraphCitation), Entries), Paragraphs),
    sort(Paragraphs, Citations).

complete_answer(TriggerValue, Entries, Profile, Result, Citations) :-
    failing_entries(Entries, Failing),
    complete_after_failing(Failing, TriggerValue, Entries, Profile, Result, Citations).

complete_after_failing([_|_], _, _, _, incomplete, Citations) :-
    implements(eu_reg_2024_1774_art_8_1),
    fixed_citations(Citations).
complete_after_failing([], TriggerValue, Entries, Profile, Result, Citations) :-
    complete_missing_key(TriggerValue, Entries, Missing),
    missing_answer(Missing, complete_final, Entries, Profile, Result, Citations).

complete_missing_key(absent, Entries, Missing) :-
    implements(eu_reg_2024_1774_art_8_2),
    open_entry_keys(Entries, [false], OpenFalse),
    absent_applying_keys(Entries, AbsentApplying),
    open_entry_keys(Entries, [false, unsure, absent], OpenNotTrue),
    trigger_absent_missing(OpenFalse, AbsentApplying, OpenNotTrue, Missing).
complete_missing_key(TriggerValue, Entries, Missing) :-
    dif(TriggerValue, absent),
    absent_applying_keys(Entries, AbsentApplying),
    first_of(AbsentApplying, Missing).

trigger_absent_missing([_|_], _, _, [development_or_testing_performed_in_production_environment]).
trigger_absent_missing([], [ProfileKey|_], _, [ProfileKey]).
trigger_absent_missing([], [], [_|_], [development_or_testing_performed_in_production_environment]).
trigger_absent_missing([], [], [], []).

outstanding_answer(TriggerValue, Entries, Profile, Result, Citations) :-
    outstanding_missing_key(TriggerValue, Entries, Missing),
    missing_answer(Missing, outstanding_final, Entries, Profile, Result, Citations).

outstanding_missing_key(absent, Entries, Missing) :-
    implements(eu_reg_2024_1774_art_8_2),
    open_entry_keys(Entries, [false, unsure, absent], OpenNotTrue),
    absent_applying_keys(Entries, AbsentApplying),
    trigger_absent_list_missing(OpenNotTrue, AbsentApplying, Missing).
outstanding_missing_key(TriggerValue, Entries, Missing) :-
    dif(TriggerValue, absent),
    absent_applying_keys(Entries, AbsentApplying),
    first_of(AbsentApplying, Missing).

trigger_absent_list_missing([_|_], _, [development_or_testing_performed_in_production_environment]).
trigger_absent_list_missing([], AbsentApplying, Missing) :-
    first_of(AbsentApplying, Missing).

missing_answer([ProfileKey], _, _, _, indeterminate([ProfileKey]), []).
missing_answer([], FinalName, Entries, Profile, Result, Citations) :-
    first_unsure_key(Entries, UnsureKeys),
    unsure_answer(UnsureKeys, FinalName, Entries, Profile, Result, Citations).

unsure_answer([ProfileKey - cite(CitationKey)], _, _, Profile, needs_legal_review(open_textured(ProfileKey, cite(CitationKey)), [inputs_relied_on(Pairs)]), []) :-
    implements(eu_reg_2024_1774_art_8_1),
    relied_on_pairs(Profile, Pairs).
unsure_answer([], complete_final, _, _, complete, Citations) :-
    implements(eu_reg_2024_1774_art_9_2),
    fixed_citations(Citations).
unsure_answer([], outstanding_final, Entries, _, Result, Citations) :-
    failing_entries(Entries, Failing),
    outstanding_final_answer(Failing, Result, Citations).

outstanding_final_answer([], none_outstanding, Citations) :-
    implements(eu_reg_2024_1774_art_9_2),
    fixed_citations(Citations).
outstanding_final_answer([FirstFailing|OtherFailing], outstanding(Duties), Citations) :-
    implements(eu_reg_2024_1774_art_8_1),
    findall(DutyName, member(entry(DutyName, _, _, _, _, _), [FirstFailing|OtherFailing]), Duties),
    findall(OwnCitation, member(entry(_, _, _, _, OwnCitation, _), [FirstFailing|OtherFailing]), OwnCitations),
    sort(OwnCitations, Citations).

decide_dora_rts_ict_operations_and_capacity(Profile, dora_rts_ict_operations_and_capacity_verdict(Status, Citations)) :-
    rts_ict_operations_and_capacity_duties_complete(Profile, Status, Citations).

dora_rts_ict_operations_and_capacity_status(Profile, Status) :-
    decide_dora_rts_ict_operations_and_capacity(Profile, dora_rts_ict_operations_and_capacity_verdict(Status, _Citations)).

dora_rts_ict_operations_and_capacity_decision_resolvable(Profile) :-
    decide_dora_rts_ict_operations_and_capacity(Profile, _Verdict).

dora_rts_ict_operations_and_capacity_checklist(Profile, Items) :-
    dora_rts_ict_operations_and_capacity_input_problems(Profile, Problems),
    checklist_for(Problems, Profile, Items).

checklist_for([Problem|Problems], _, [item(input_check, unmet(input_problems([Problem|Problems])), [])]).
checklist_for([], Profile, Items) :-
    key_state(Profile, financial_entity_is_article_16_1_entity, GateValue),
    gate_checklist(GateValue, Profile, Items).

gate_checklist(true, _, [item(article_16_1_entity, met, [cite(eu_reg_2022_2554_art_16_1)])]) :-
    implements(eu_reg_2022_2554_art_16_1).
gate_checklist(absent, _, [item(article_16_1_entity, unknown([financial_entity_is_article_16_1_entity]), [cite(eu_reg_2022_2554_art_16_1)])]) :-
    implements(eu_reg_2022_2554_art_16_1).
gate_checklist(false, Profile, Items) :-
    implements(eu_reg_2022_2554_art_16_1),
    duty_entries(Profile, Entries),
    maplist(entry_item, Entries, Items).

entry_item(entry(DutyName, ProfileKey, JudgementValue, Standing, OwnCitation, _), item(DutyName, ItemStatus, [OwnCitation])) :-
    item_status(Standing, JudgementValue, ProfileKey, ItemStatus).

item_status(excluded, _, _, inapplicable).
item_status(Standing, true, _, met) :-
    considered_standing(Standing).
item_status(Standing, false, ProfileKey, unmet(ProfileKey)) :-
    considered_standing(Standing).
item_status(Standing, unsure, ProfileKey, unknown([ProfileKey])) :-
    considered_standing(Standing).
item_status(Standing, absent, ProfileKey, unknown([ProfileKey])) :-
    considered_standing(Standing).

test_profile(TriggerValue, Overrides, Profile) :-
    trigger_attributes(TriggerValue, TriggerAttributes),
    findall(attribute(ProfileKey, KeyValue), (duty(_, ProfileKey, _, _, _), override_value(Overrides, ProfileKey, KeyValue), dif(KeyValue, absent)), DutyAttributes),
    append([attribute(financial_entity_is_article_16_1_entity, false)|TriggerAttributes], DutyAttributes, Profile).

trigger_attributes(absent, []).
trigger_attributes(TriggerValue, [attribute(development_or_testing_performed_in_production_environment, TriggerValue)]) :-
    dif(TriggerValue, absent).

override_value(Overrides, ProfileKey, KeyValue) :-
    pairs_keys(Overrides, OverrideKeys),
    memberd_t(ProfileKey, OverrideKeys, FoundTruth),
    override_found(FoundTruth, Overrides, ProfileKey, KeyValue).

override_found(true, Overrides, ProfileKey, KeyValue) :-
    member(ProfileKey - KeyValue, Overrides).
override_found(false, _, _, true).

test(gate_true_is_simplified_framework_entity) :-
    rts_ict_operations_and_capacity_duties_complete([attribute(financial_entity_is_article_16_1_entity, true)], simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_true_in_required) :-
    rts_ict_operations_and_capacity_duties_required([attribute(financial_entity_is_article_16_1_entity, true)], simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_true_in_outstanding) :-
    rts_ict_operations_and_capacity_duties_outstanding([attribute(financial_entity_is_article_16_1_entity, true)], simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_absent_is_named_first) :-
    rts_ict_operations_and_capacity_duties_required([], indeterminate([financial_entity_is_article_16_1_entity]), []).
test(input_problem_comes_first) :-
    rts_ict_operations_and_capacity_duties_outstanding([attribute(financial_entity_is_article_16_1_entity, unsure)], input_problems([wrong_type(financial_entity_is_article_16_1_entity)]), []).
test(required_asks_the_trigger) :-
    test_profile(absent, [], Profile),
    rts_ict_operations_and_capacity_duties_required(Profile, indeterminate([development_or_testing_performed_in_production_environment]), []).
test(required_without_production_has_twenty_four_duties) :-
    test_profile(false, [], Profile),
    rts_ict_operations_and_capacity_duties_required(Profile, required(Duties), Citations),
    length(Duties, 24),
    sort(Citations, [cite(eu_reg_2024_1774_art_8_1), cite(eu_reg_2024_1774_art_8_2), cite(eu_reg_2024_1774_art_9_1), cite(eu_reg_2024_1774_art_9_2)]).
test(required_with_production_has_twenty_five_duties) :-
    test_profile(true, [], Profile),
    rts_ict_operations_and_capacity_duties_required(Profile, required(Duties), _),
    length(Duties, 25),
    nth1(18, Duties, security_during_production_testing),
    last(Duties, measures_for_long_procurement_or_resource_intensive_systems).
test(complete_when_all_performed) :-
    test_profile(false, [], Profile),
    rts_ict_operations_and_capacity_duties_complete(Profile, complete, Citations),
    sort(Citations, [cite(eu_reg_2024_1774_art_8_1), cite(eu_reg_2024_1774_art_8_2), cite(eu_reg_2024_1774_art_9_1), cite(eu_reg_2024_1774_art_9_2)]).
test(a_false_duty_is_incomplete_before_an_absent_key) :-
    test_profile(true, [capacity_procedures_apply_resource_optimisation - false, ict_operations_policies_cover_backup_and_restore_requirements - absent], Profile),
    rts_ict_operations_and_capacity_duties_complete(Profile, incomplete, _).
test(trigger_waits_for_an_always_duty) :-
    test_profile(absent, [security_of_ict_systems_and_production_data_ensured_during_production_testing - absent, capacity_procedures_apply_resource_optimisation - absent], Profile),
    rts_ict_operations_and_capacity_duties_complete(Profile, indeterminate([capacity_procedures_apply_resource_optimisation]), []).
test(trigger_decides_alone_when_dependent_duty_false) :-
    test_profile(absent, [security_of_ict_systems_and_production_data_ensured_during_production_testing - false, capacity_procedures_apply_resource_optimisation - absent], Profile),
    rts_ict_operations_and_capacity_duties_complete(Profile, indeterminate([development_or_testing_performed_in_production_environment]), []).
test(trigger_named_after_always_duties) :-
    test_profile(absent, [security_of_ict_systems_and_production_data_ensured_during_production_testing - absent], Profile),
    rts_ict_operations_and_capacity_duties_complete(Profile, indeterminate([development_or_testing_performed_in_production_environment]), []).
test(dependent_duty_true_needs_no_trigger) :-
    test_profile(absent, [], Profile),
    rts_ict_operations_and_capacity_duties_complete(Profile, complete, _).
test(an_unsure_duty_is_referred) :-
    test_profile(false, [capacity_procedures_apply_resource_optimisation - unsure], Profile),
    rts_ict_operations_and_capacity_duties_complete(Profile, needs_legal_review(open_textured(capacity_procedures_apply_resource_optimisation, cite(eu_reg_2024_1774_art_9_1_b)), [inputs_relied_on([financial_entity_is_article_16_1_entity - false, development_or_testing_performed_in_production_environment - false|_])]), []).
test(absent_key_before_unsure_judgement) :-
    test_profile(false, [ict_operations_policies_cover_backup_and_restore_requirements - unsure, capacity_procedures_apply_resource_optimisation - absent], Profile),
    rts_ict_operations_and_capacity_duties_complete(Profile, indeterminate([capacity_procedures_apply_resource_optimisation]), []).
test(outstanding_names_trigger_first) :-
    test_profile(absent, [security_of_ict_systems_and_production_data_ensured_during_production_testing - absent, capacity_procedures_apply_resource_optimisation - absent], Profile),
    rts_ict_operations_and_capacity_duties_outstanding(Profile, indeterminate([development_or_testing_performed_in_production_environment]), []).
test(outstanding_lists_failing_duties) :-
    test_profile(false, [ict_operations_policies_cover_backup_and_restore_requirements - false, capacity_procedures_apply_resource_optimisation - false], Profile),
    rts_ict_operations_and_capacity_duties_outstanding(Profile, outstanding([backup_and_restore_requirements, application_of_resource_optimisation]), Citations),
    sort(Citations, [cite(eu_reg_2024_1774_art_8_2_b_i), cite(eu_reg_2024_1774_art_9_1_b)]).
test(outstanding_none_with_production) :-
    test_profile(true, [], Profile),
    rts_ict_operations_and_capacity_duties_outstanding(Profile, none_outstanding, _).
test(excluded_duty_judged_false_is_not_outstanding) :-
    test_profile(false, [security_of_ict_systems_and_production_data_ensured_during_production_testing - false], Profile),
    rts_ict_operations_and_capacity_duties_outstanding(Profile, none_outstanding, _).
test(each_query_answers_once) :-
    test_profile(absent, [capacity_procedures_apply_resource_optimisation - unsure], Profile),
    findall(Result - Citations, rts_ict_operations_and_capacity_duties_complete(Profile, Result, Citations), CompleteAnswers),
    length(CompleteAnswers, 1),
    findall(Result - Citations, rts_ict_operations_and_capacity_duties_outstanding(Profile, Result, Citations), OutstandingAnswers),
    length(OutstandingAnswers, 1),
    findall(Result - Citations, rts_ict_operations_and_capacity_duties_required(Profile, Result, Citations), RequiredAnswers),
    length(RequiredAnswers, 1).
test(checklist_has_one_cited_row_per_duty) :-
    test_profile(false, [], Profile),
    dora_rts_ict_operations_and_capacity_checklist(Profile, Items),
    length(Items, 25),
    member(item(security_during_production_testing, inapplicable, [cite(eu_reg_2024_1774_art_8_2)]), Items).
test(verdict_projects_the_complete_query) :-
    test_profile(false, [], Profile),
    dora_rts_ict_operations_and_capacity_status(Profile, complete).

test(gate_absent_is_not_a_final_answer, fail) :-
    rts_ict_operations_and_capacity_duties_required([], required(_), _).
test(required_without_production_omits_security, fail) :-
    test_profile(false, [], Profile),
    rts_ict_operations_and_capacity_duties_required(Profile, required(Duties), _),
    member(security_during_production_testing, Duties).
test(a_false_duty_is_not_complete, fail) :-
    test_profile(true, [capacity_procedures_apply_resource_optimisation - false], Profile),
    rts_ict_operations_and_capacity_duties_complete(Profile, complete, _).
