% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_asset_management_and_cryptography_dora_rts_asset_management_and_cryptography, [rts_asset_management_and_cryptography_duties_required/3, rts_asset_management_and_cryptography_duties_complete/3, rts_asset_management_and_cryptography_duties_outstanding/3, decide_dora_rts_asset_management_and_cryptography/2, dora_rts_asset_management_and_cryptography_status/2, dora_rts_asset_management_and_cryptography_checklist/2, dora_rts_asset_management_and_cryptography_decision_resolvable/1, dora_rts_asset_management_and_cryptography_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_hof, [exclude/3]).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_kernel, [dora_rts_asset_management_and_cryptography_input_problems/2]).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_citations, [implements/1]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(library(reif), [memberd_t/3]).

dora_rts_asset_management_and_cryptography_status_values([complete, incomplete, simplified_framework_entity, indeterminate, needs_legal_review, input_problems]).

fixed_citations([cite(eu_reg_2024_1774_art_4_1), cite(eu_reg_2024_1774_art_4_2), cite(eu_reg_2024_1774_art_5_1), cite(eu_reg_2024_1774_art_5_2), cite(eu_reg_2024_1774_art_6_1), cite(eu_reg_2024_1774_art_6_2), cite(eu_reg_2024_1774_art_6_3), cite(eu_reg_2024_1774_art_6_4), cite(eu_reg_2024_1774_art_6_5), cite(eu_reg_2024_1774_art_7_1), cite(eu_reg_2024_1774_art_7_2), cite(eu_reg_2024_1774_art_7_3), cite(eu_reg_2024_1774_art_7_4), cite(eu_reg_2024_1774_art_7_5)]).

gate_citations([cite(eu_reg_2022_2554_art_16_1)]).

duty(ict_asset_management_policy, ict_asset_management_policy_developed_documented_and_implemented, always, cite(eu_reg_2024_1774_art_4_1)).
duty(ict_asset_lifecycle_monitoring_and_management, asset_policy_prescribes_monitoring_and_management_of_asset_lifecycle, always, cite(eu_reg_2024_1774_art_4_2_a)).
duty(ict_asset_records, asset_policy_prescribes_records_of_ict_assets, always, cite(eu_reg_2024_1774_art_4_2_b)).
duty(legacy_ict_system_risk_assessment_records, asset_policy_prescribes_records_for_legacy_system_risk_assessment, non_microenterprise, cite(eu_reg_2024_1774_art_4_2_c)).
duty(ict_asset_management_procedure, ict_asset_management_procedure_developed_documented_and_implemented, always, cite(eu_reg_2024_1774_art_5_1)).
duty(criticality_assessment_criteria, asset_procedure_specifies_criticality_assessment_criteria, always, cite(eu_reg_2024_1774_art_5_2)).
duty(encryption_and_cryptographic_controls_policy, encryption_policy_developed_documented_and_implemented, always, cite(eu_reg_2024_1774_art_6_1)).
duty(encryption_policy_design_basis, encryption_policy_designed_on_data_classification_and_ict_risk_assessment, always, cite(eu_reg_2024_1774_art_6_2)).
duty(rules_for_encryption_of_data_at_rest_and_in_transit, encryption_policy_has_rules_for_data_at_rest_and_in_transit, always, cite(eu_reg_2024_1774_art_6_2_a)).
duty(rules_for_encryption_of_data_in_use, encryption_policy_has_rules_for_data_in_use_where_necessary, always, cite(eu_reg_2024_1774_art_6_2_b)).
duty(rules_for_encryption_of_network_connections_and_external_traffic, encryption_policy_has_rules_for_network_connections_and_external_traffic, always, cite(eu_reg_2024_1774_art_6_2_c)).
duty(rules_for_cryptographic_key_management, encryption_policy_has_rules_for_cryptographic_key_management, always, cite(eu_reg_2024_1774_art_6_2_d)).
duty(protection_of_data_in_use_where_encryption_not_possible, data_in_use_protected_where_its_encryption_is_not_possible, always, cite(eu_reg_2024_1774_art_6_2)).
duty(cryptographic_technique_selection_criteria, encryption_policy_has_criteria_for_selecting_cryptographic_techniques, always, cite(eu_reg_2024_1774_art_6_3)).
duty(mitigation_where_leading_practices_not_followed, mitigation_and_monitoring_where_leading_practices_or_standards_not_followed, always, cite(eu_reg_2024_1774_art_6_3)).
duty(cryptographic_technology_update_provisions, encryption_policy_has_provisions_for_updating_cryptographic_technology, always, cite(eu_reg_2024_1774_art_6_4)).
duty(mitigation_where_cryptographic_technology_not_updated, mitigation_and_monitoring_where_cryptographic_technology_not_updated, always, cite(eu_reg_2024_1774_art_6_4)).
duty(recording_of_mitigation_and_monitoring_measures, encryption_policy_requires_recording_of_mitigation_measures_with_reasons, always, cite(eu_reg_2024_1774_art_6_5)).
duty(cryptographic_key_lifecycle_requirements, key_management_policy_has_requirements_for_whole_key_lifecycle, always, cite(eu_reg_2024_1774_art_7_1)).
duty(cryptographic_key_protection_controls, key_protection_controls_identified_and_implemented, always, cite(eu_reg_2024_1774_art_7_2)).
duty(key_protection_controls_design_basis, key_protection_controls_designed_on_data_classification_and_ict_risk_assessment, always, cite(eu_reg_2024_1774_art_7_2)).
duty(cryptographic_key_replacement_methods, key_replacement_methods_developed_and_implemented, always, cite(eu_reg_2024_1774_art_7_3)).
duty(certificate_register, certificate_register_created_maintained_and_kept_up_to_date, always, cite(eu_reg_2024_1774_art_7_4)).
duty(prompt_certificate_renewal, certificates_renewed_promptly_before_expiration, always, cite(eu_reg_2024_1774_art_7_5)).

key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, Value) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

root_keys([financial_entity_is_article_16_1_entity, financial_entity_is_microenterprise|DutyKeys]) :-
    findall(Key, duty(_, Key, _, _), DutyKeys).

relied_pairs(Profile, Pairs) :-
    root_keys(Keys),
    findall(Key - Value, present_pair(Profile, Keys, Key, Value), Pairs).

present_pair(Profile, Keys, Key, Value) :-
    member(Key, Keys),
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

gate_state(Profile, GateState) :-
    implements(eu_reg_2022_2554_art_16_1),
    implements(eu_reg_2022_2554_art_15),
    implements(eu_reg_2024_1774_art_1),
    implements(eu_reg_2024_1774_art_28_1),
    key_state(Profile, financial_entity_is_article_16_1_entity, GateState).

trigger_state(Profile, TriggerState) :-
    implements(eu_reg_2024_1774_art_4_2_c),
    key_state(Profile, financial_entity_is_microenterprise, TriggerState).

condition_state(always, _, holds).
condition_state(non_microenterprise, false, holds) :-
    implements(eu_reg_2024_1774_art_4_2_c).
condition_state(non_microenterprise, true, fails) :-
    implements(eu_reg_2024_1774_art_4_2_c).
condition_state(non_microenterprise, absent, open) :-
    implements(eu_reg_2024_1774_art_4_2_c).

open_condition(holds).
open_condition(open).

not_true(false).
not_true(unsure).
not_true(absent).

duty_records(Profile, TriggerState, Records) :-
    implements(eu_reg_2024_1774_art_4_1),
    findall(record(Duty, Key, ConditionState, KeyState, Citation), duty_record(Profile, TriggerState, Duty, Key, ConditionState, KeyState, Citation), Records).

duty_record(Profile, TriggerState, Duty, Key, ConditionState, KeyState, Citation) :-
    duty(Duty, Key, Condition, Citation),
    condition_state(Condition, TriggerState, ConditionState),
    key_state(Profile, Key, KeyState).

applying_duties(TriggerState, Duties) :-
    implements(eu_reg_2024_1774_art_4_1),
    implements(eu_reg_2022_2554_art_4_1),
    findall(Duty, applying_duty(TriggerState, Duty), Duties).

applying_duty(TriggerState, Duty) :-
    duty(Duty, _, Condition, _),
    condition_state(Condition, TriggerState, holds).

failing_duties(Records, Failing) :-
    implements(eu_reg_2024_1774_art_4_1),
    findall(Duty, member(record(Duty, _, holds, false, _), Records), Failing).

unsure_open_keys(Records, UnsureKeys) :-
    implements(eu_reg_2024_1774_art_4_1),
    findall(Key - Citation, unsure_open_key(Records, Key, Citation), UnsureKeys).

unsure_open_key(Records, Key, Citation) :-
    member(record(_, Key, ConditionState, unsure, Citation), Records),
    open_condition(ConditionState).

duty_key_candidates(Records, Candidates) :-
    implements(eu_reg_2024_1774_art_4_1),
    findall(candidate(Key, Strength), duty_key_candidate(Records, Key, Strength), Candidates).

duty_key_candidate(Records, Key, Strength) :-
    member(record(_, Key, ConditionState, absent, _), Records),
    condition_strength(ConditionState, Strength).

condition_strength(holds, alone).
condition_strength(open, weak).

open_not_true_states(Records, States) :-
    findall(KeyState, open_not_true_state(Records, KeyState), States).

open_not_true_state(Records, KeyState) :-
    member(record(_, _, open, KeyState, _), Records),
    not_true(KeyState).

complete_trigger_candidates(true, _, []).
complete_trigger_candidates(false, _, []).
complete_trigger_candidates(absent, Records, Candidates) :-
    implements(eu_reg_2024_1774_art_4_2_c),
    open_not_true_states(Records, States),
    complete_trigger_from_states(States, Candidates).

complete_trigger_from_states([], []).
complete_trigger_from_states([State|States], [candidate(financial_entity_is_microenterprise, Strength)]) :-
    memberd_t(false, [State|States], HasFalse),
    strength_of(HasFalse, Strength).

strength_of(true, alone).
strength_of(false, weak).

outstanding_trigger_candidates(true, _, []).
outstanding_trigger_candidates(false, _, []).
outstanding_trigger_candidates(absent, Records, Candidates) :-
    implements(eu_reg_2024_1774_art_4_2_c),
    open_not_true_states(Records, States),
    outstanding_trigger_from_states(States, Candidates).

outstanding_trigger_from_states([], []).
outstanding_trigger_from_states([_|_], [candidate(financial_entity_is_microenterprise, alone)]).

named_missing_key(Candidates, Named) :-
    findall(Key, member(candidate(Key, alone), Candidates), AloneKeys),
    findall(Key, member(candidate(Key, weak), Candidates), WeakKeys),
    first_named(AloneKeys, WeakKeys, Named).

first_named([Key|_], _, named(Key)).
first_named([], [Key|_], named(Key)).
first_named([], [], nothing).

rts_asset_management_and_cryptography_duties_required(Profile, Result, Citations) :-
    dora_rts_asset_management_and_cryptography_input_problems(Profile, Problems),
    required_after_check(Problems, Profile, Result, Citations).

required_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
required_after_check([], Profile, Result, Citations) :-
    gate_state(Profile, GateState),
    required_after_gate(GateState, Profile, Result, Citations).

required_after_gate(true, _, simplified_framework_entity, Citations) :-
    gate_citations(Citations).
required_after_gate(absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []).
required_after_gate(false, Profile, Result, Citations) :-
    trigger_state(Profile, TriggerState),
    required_after_trigger(TriggerState, Result, Citations).

required_after_trigger(absent, indeterminate([financial_entity_is_microenterprise]), []).
required_after_trigger(true, required(Duties), Citations) :-
    applying_duties(true, Duties),
    fixed_citations(Citations).
required_after_trigger(false, required(Duties), Citations) :-
    applying_duties(false, Duties),
    fixed_citations(Citations).

rts_asset_management_and_cryptography_duties_complete(Profile, Result, Citations) :-
    dora_rts_asset_management_and_cryptography_input_problems(Profile, Problems),
    complete_after_check(Problems, Profile, Result, Citations).

complete_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
complete_after_check([], Profile, Result, Citations) :-
    gate_state(Profile, GateState),
    complete_after_gate(GateState, Profile, Result, Citations).

complete_after_gate(true, _, simplified_framework_entity, Citations) :-
    gate_citations(Citations).
complete_after_gate(absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []).
complete_after_gate(false, Profile, Result, Citations) :-
    trigger_state(Profile, TriggerState),
    duty_records(Profile, TriggerState, Records),
    failing_duties(Records, Failing),
    complete_after_failures(Failing, Profile, TriggerState, Records, Result, Citations).

complete_after_failures([_|_], _, _, _, incomplete, Citations) :-
    fixed_citations(Citations).
complete_after_failures([], Profile, TriggerState, Records, Result, Citations) :-
    complete_trigger_candidates(TriggerState, Records, TriggerCandidates),
    duty_key_candidates(Records, DutyCandidates),
    append(TriggerCandidates, DutyCandidates, Candidates),
    named_missing_key(Candidates, Named),
    complete_after_missing(Named, Profile, Records, Result, Citations).

complete_after_missing(named(Key), _, _, indeterminate([Key]), []).
complete_after_missing(nothing, Profile, Records, Result, Citations) :-
    unsure_open_keys(Records, UnsureKeys),
    complete_after_unsure(UnsureKeys, Profile, Result, Citations).

complete_after_unsure([], _, complete, Citations) :-
    fixed_citations(Citations).
complete_after_unsure([Key - Citation|_], Profile, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]), []) :-
    relied_pairs(Profile, Pairs).

rts_asset_management_and_cryptography_duties_outstanding(Profile, Result, Citations) :-
    dora_rts_asset_management_and_cryptography_input_problems(Profile, Problems),
    outstanding_after_check(Problems, Profile, Result, Citations).

outstanding_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
outstanding_after_check([], Profile, Result, Citations) :-
    gate_state(Profile, GateState),
    outstanding_after_gate(GateState, Profile, Result, Citations).

outstanding_after_gate(true, _, simplified_framework_entity, Citations) :-
    gate_citations(Citations).
outstanding_after_gate(absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []).
outstanding_after_gate(false, Profile, Result, Citations) :-
    trigger_state(Profile, TriggerState),
    duty_records(Profile, TriggerState, Records),
    outstanding_trigger_candidates(TriggerState, Records, TriggerCandidates),
    duty_key_candidates(Records, DutyCandidates),
    append(TriggerCandidates, DutyCandidates, Candidates),
    named_missing_key(Candidates, Named),
    outstanding_after_missing(Named, Profile, Records, Result, Citations).

outstanding_after_missing(named(Key), _, _, indeterminate([Key]), []).
outstanding_after_missing(nothing, Profile, Records, Result, Citations) :-
    unsure_open_keys(Records, UnsureKeys),
    outstanding_after_unsure(UnsureKeys, Profile, Records, Result, Citations).

outstanding_after_unsure([Key - Citation|_], Profile, _, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]), []) :-
    relied_pairs(Profile, Pairs).
outstanding_after_unsure([], _, Records, Result, Citations) :-
    failing_duties(Records, Failing),
    outstanding_final(Failing, Result, Citations).

outstanding_final([], none_outstanding, Citations) :-
    fixed_citations(Citations).
outstanding_final([Duty|Duties], outstanding([Duty|Duties]), Citations) :-
    findall(Citation, duty_citation_of([Duty|Duties], Citation), RawCitations),
    sort(RawCitations, Citations).

duty_citation_of(Duties, Citation) :-
    member(Duty, Duties),
    duty(Duty, _, _, Citation).

decide_dora_rts_asset_management_and_cryptography(Profile, dora_rts_asset_management_and_cryptography_verdict(Status, Citations)) :-
    rts_asset_management_and_cryptography_duties_complete(Profile, Status, Citations).

dora_rts_asset_management_and_cryptography_status(Profile, Status) :-
    decide_dora_rts_asset_management_and_cryptography(Profile, dora_rts_asset_management_and_cryptography_verdict(Status, _Citations)).

dora_rts_asset_management_and_cryptography_checklist(Profile, Items) :-
    dora_rts_asset_management_and_cryptography_input_problems(Profile, Problems),
    checklist_after_check(Problems, Profile, Items).

checklist_after_check([Problem|Problems], _, [item(input_check, unmet(input_problems([Problem|Problems])), [])]).
checklist_after_check([], Profile, Items) :-
    gate_state(Profile, GateState),
    checklist_after_gate(GateState, Profile, Items).

checklist_after_gate(true, _, [item(article_16_1_entity, inapplicable, cite(eu_reg_2022_2554_art_16_1))]).
checklist_after_gate(absent, _, [item(article_16_1_entity, unknown([financial_entity_is_article_16_1_entity]), cite(eu_reg_2022_2554_art_16_1))]).
checklist_after_gate(false, Profile, [item(article_16_1_entity, met, cite(eu_reg_2022_2554_art_16_1))|Items]) :-
    trigger_state(Profile, TriggerState),
    duty_records(Profile, TriggerState, Records),
    maplist(record_item, Records, Items).

record_item(record(Duty, Key, ConditionState, KeyState, Citation), item(Duty, Status, Citation)) :-
    item_status(ConditionState, KeyState, Key, Status).

item_status(fails, _, _, inapplicable).
item_status(holds, true, _, met).
item_status(holds, false, Key, unmet(Key)).
item_status(holds, unsure, Key, unknown([Key])).
item_status(holds, absent, Key, unknown([Key])).
item_status(open, true, _, met).
item_status(open, false, _, unknown([financial_entity_is_microenterprise])).
item_status(open, unsure, _, unknown([financial_entity_is_microenterprise])).
item_status(open, absent, _, unknown([financial_entity_is_microenterprise])).

dora_rts_asset_management_and_cryptography_decision_resolvable(Profile) :-
    decide_dora_rts_asset_management_and_cryptography(Profile, _Verdict).

test_profile(GateValue, TriggerValue, DutyValue, Profile) :-
    findall(attribute(Key, DutyValue), duty(_, Key, _, _), DutyAttributes),
    Profile = [attribute(financial_entity_is_article_16_1_entity, GateValue), attribute(financial_entity_is_microenterprise, TriggerValue)|DutyAttributes].

with_value(Profile, Key, Value, NewProfile) :-
    maplist(replace_attribute(Key, Value), Profile, NewProfile).

replace_attribute(Key, Value, attribute(OtherKey, _), attribute(Key, Value)) :-
    OtherKey == Key.
replace_attribute(Key, _, attribute(OtherKey, OtherValue), attribute(OtherKey, OtherValue)) :-
    dif(OtherKey, Key).

without_key(Profile, Key, NewProfile) :-
    exclude(attribute_has_key(Key), Profile, NewProfile).

attribute_has_key(Key, attribute(OtherKey, _)) :-
    OtherKey == Key.

test(gate_true_is_simplified_framework_entity) :-
    test_profile(true, false, true, Profile),
    rts_asset_management_and_cryptography_duties_required(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    rts_asset_management_and_cryptography_duties_complete(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    rts_asset_management_and_cryptography_duties_outstanding(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(empty_profile_asks_the_gate) :-
    rts_asset_management_and_cryptography_duties_required([], indeterminate([financial_entity_is_article_16_1_entity]), []),
    rts_asset_management_and_cryptography_duties_complete([], indeterminate([financial_entity_is_article_16_1_entity]), []),
    rts_asset_management_and_cryptography_duties_outstanding([], indeterminate([financial_entity_is_article_16_1_entity]), []).
test(required_asks_the_trigger) :-
    rts_asset_management_and_cryptography_duties_required([attribute(financial_entity_is_article_16_1_entity, false)], indeterminate([financial_entity_is_microenterprise]), []).
test(microenterprise_has_twenty_three_duties) :-
    rts_asset_management_and_cryptography_duties_required([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, true)], required(Duties), Citations),
    length(Duties, 23),
    not_in_duties(legacy_ict_system_risk_assessment_records, Duties),
    length(Citations, 14).
test(non_microenterprise_has_twenty_four_duties) :-
    rts_asset_management_and_cryptography_duties_required([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false)], required(Duties), _),
    length(Duties, 24),
    Duties = [ict_asset_management_policy, ict_asset_lifecycle_monitoring_and_management, ict_asset_records, legacy_ict_system_risk_assessment_records|_].
test(all_performed_is_complete_and_none_outstanding) :-
    test_profile(false, false, true, Profile),
    rts_asset_management_and_cryptography_duties_complete(Profile, complete, Citations),
    length(Citations, 14),
    rts_asset_management_and_cryptography_duties_outstanding(Profile, none_outstanding, _).
test(a_false_duty_is_incomplete_before_the_trigger) :-
    test_profile(false, false, true, Full),
    without_key(Full, financial_entity_is_microenterprise, Partial),
    with_value(Partial, ict_asset_management_policy_developed_documented_and_implemented, false, Profile),
    rts_asset_management_and_cryptography_duties_complete(Profile, incomplete, _),
    rts_asset_management_and_cryptography_duties_outstanding(Profile, outstanding([ict_asset_management_policy]), [cite(eu_reg_2024_1774_art_4_1)]).
test(legacy_false_makes_the_trigger_decide_alone) :-
    Profile = [attribute(financial_entity_is_article_16_1_entity, false), attribute(asset_policy_prescribes_records_for_legacy_system_risk_assessment, false)],
    rts_asset_management_and_cryptography_duties_complete(Profile, indeterminate([financial_entity_is_microenterprise]), []).
test(legacy_unsure_puts_the_trigger_behind_always_keys) :-
    Profile = [attribute(financial_entity_is_article_16_1_entity, false), attribute(asset_policy_prescribes_records_for_legacy_system_risk_assessment, unsure)],
    rts_asset_management_and_cryptography_duties_complete(Profile, indeterminate([ict_asset_management_policy_developed_documented_and_implemented]), []).
test(only_legacy_and_trigger_absent_names_the_trigger) :-
    test_profile(false, false, true, Full),
    without_key(Full, financial_entity_is_microenterprise, WithoutTrigger),
    without_key(WithoutTrigger, asset_policy_prescribes_records_for_legacy_system_risk_assessment, Profile),
    rts_asset_management_and_cryptography_duties_complete(Profile, indeterminate([financial_entity_is_microenterprise]), []),
    rts_asset_management_and_cryptography_duties_outstanding(Profile, indeterminate([financial_entity_is_microenterprise]), []).
test(non_microenterprise_names_the_legacy_key) :-
    test_profile(false, false, true, Full),
    without_key(Full, asset_policy_prescribes_records_for_legacy_system_risk_assessment, Profile),
    rts_asset_management_and_cryptography_duties_outstanding(Profile, indeterminate([asset_policy_prescribes_records_for_legacy_system_risk_assessment]), []).
test(microenterprise_legacy_false_is_complete) :-
    test_profile(false, true, true, Full),
    with_value(Full, asset_policy_prescribes_records_for_legacy_system_risk_assessment, false, Profile),
    rts_asset_management_and_cryptography_duties_complete(Profile, complete, _).
test(non_microenterprise_legacy_false_is_incomplete) :-
    test_profile(false, false, true, Full),
    with_value(Full, asset_policy_prescribes_records_for_legacy_system_risk_assessment, false, Profile),
    rts_asset_management_and_cryptography_duties_complete(Profile, incomplete, _),
    rts_asset_management_and_cryptography_duties_outstanding(Profile, outstanding([legacy_ict_system_risk_assessment_records]), [cite(eu_reg_2024_1774_art_4_2_c)]).
test(unsure_duty_goes_to_a_lawyer) :-
    test_profile(false, false, true, Full),
    with_value(Full, certificates_renewed_promptly_before_expiration, unsure, Profile),
    rts_asset_management_and_cryptography_duties_complete(Profile, needs_legal_review(open_textured(certificates_renewed_promptly_before_expiration, cite(eu_reg_2024_1774_art_7_5)), [inputs_relied_on(Pairs)]), []),
    length(Pairs, 26).
test(unknown_key_is_an_input_problem) :-
    rts_asset_management_and_cryptography_duties_complete([attribute(foo, 1)], input_problems([unknown_key(foo)]), []).
test(every_query_answers_once) :-
    test_profile(false, false, false, Profile),
    findall(Result - Citations, rts_asset_management_and_cryptography_duties_complete(Profile, Result, Citations), CompleteAnswers),
    length(CompleteAnswers, 1),
    findall(Result - Citations, rts_asset_management_and_cryptography_duties_outstanding(Profile, Result, Citations), OutstandingAnswers),
    length(OutstandingAnswers, 1),
    findall(Result - Citations, rts_asset_management_and_cryptography_duties_required(Profile, Result, Citations), RequiredAnswers),
    length(RequiredAnswers, 1).
test(complete_is_given_when_no_duty_fails) :-
    test_profile(false, false, true, Profile),
    rts_asset_management_and_cryptography_duties_complete(Profile, complete, _).

test(complete_is_not_given_when_a_duty_fails, fail) :-
    test_profile(false, false, true, Full),
    with_value(Full, certificate_register_created_maintained_and_kept_up_to_date, false, Profile),
    rts_asset_management_and_cryptography_duties_complete(Profile, complete, _).

not_in_duties(Duty, Duties) :-
    memberd_t(Duty, Duties, false).
