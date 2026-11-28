% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_simplified_testing_continuity_and_report_dora_rts_simplified_testing_continuity_and_report, [simplified_testing_continuity_and_report_duties_required/3, simplified_testing_continuity_and_report_duties_complete/3, simplified_testing_continuity_and_report_duties_outstanding/3, decide_dora_rts_simplified_testing_continuity_and_report/2, dora_rts_simplified_testing_continuity_and_report_status/2, dora_rts_simplified_testing_continuity_and_report_checklist/2, dora_rts_simplified_testing_continuity_and_report_decision_resolvable/1, dora_rts_simplified_testing_continuity_and_report_status_values/1, complete/0, incomplete/0, none_outstanding/0, not_article_16_1_entity/0, required/1, outstanding/1, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, provenance/2, input_problems/1, wrong_type/1, duplicate_key/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [(=)/3]).
:- use_module(clausal_lists_extra, [subtract/3, clausal_is_list/1]).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_kernel, [dora_rts_simplified_testing_continuity_and_report_input_problems/2]).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_citations, [implements/1]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(library(reif), [if_/3, memberd_t/3]).

complete.

incomplete.

none_outstanding.

not_article_16_1_entity.

required(Duties) :-
    clausal_is_list(Duties).

outstanding(Duties) :-
    clausal_is_list(Duties).

indeterminate(MissingKeys) :-
    clausal_is_list(MissingKeys).

needs_legal_review(open_textured(Key, Citation), Context) :-
    open_textured(Key, Citation),
    clausal_is_list(Context).

open_textured(Key, cite(CitationKey)) :-
    atom(Key),
    atom(CitationKey).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

provenance(Clause, Citations) :-
    callable(Clause),
    clausal_is_list(Citations).

input_problems(Problems) :-
    clausal_is_list(Problems).

wrong_type(Key) :-
    atom(Key).

duplicate_key(Key) :-
    atom(Key).

dora_rts_simplified_testing_continuity_and_report_status_values([complete, incomplete, not_article_16_1_entity, indeterminate, needs_legal_review, input_problems]).

fixed_citations([cite(eu_reg_2022_2554_art_16_1), cite(eu_reg_2024_1774_art_36_1), cite(eu_reg_2024_1774_art_36_2), cite(eu_reg_2024_1774_art_36_3), cite(eu_reg_2024_1774_art_37), cite(eu_reg_2024_1774_art_38_1), cite(eu_reg_2024_1774_art_38_2), cite(eu_reg_2024_1774_art_39_1), cite(eu_reg_2024_1774_art_39_2), cite(eu_reg_2024_1774_art_40_1), cite(eu_reg_2024_1774_art_40_2), cite(eu_reg_2024_1774_art_40_3), cite(eu_reg_2024_1774_art_41_1), cite(eu_reg_2024_1774_art_41_2)]).

trigger_keys([authority_requested_framework_review_report, framework_review_initiated_following_supervisory_instructions, framework_review_initiated_following_ict_related_incidents]).

duty(ict_security_testing_plan, ict_security_testing_plan_established_and_implemented, cite(eu_reg_2024_1774_art_36_1), []).
duty(review_and_testing_of_security_measures, ict_security_measures_reviewed_assessed_and_tested, cite(eu_reg_2024_1774_art_36_2), []).
duty(evaluation_of_security_test_results, security_test_results_evaluated_and_measures_updated, cite(eu_reg_2024_1774_art_36_3), []).
duty(acquisition_development_and_maintenance_procedure, ict_systems_acquisition_and_development_procedure_in_place, cite(eu_reg_2024_1774_art_37), []).
duty(requirements_specified_before_acquisition, requirements_specified_and_approved_before_acquisition, cite(eu_reg_2024_1774_art_37), []).
duty(testing_and_approval_before_use, ict_systems_tested_and_approved_before_use_and_changes, cite(eu_reg_2024_1774_art_37), []).
duty(manipulation_risk_measures, alteration_and_manipulation_risk_measures_identified, cite(eu_reg_2024_1774_art_37), []).
duty(ict_project_management_procedure, ict_project_management_procedure_in_place, cite(eu_reg_2024_1774_art_38_1), []).
duty(ict_change_management_procedure, ict_change_management_procedure_in_place, cite(eu_reg_2024_1774_art_38_2), []).
duty(continuity_plans_based_on_disruption_analysis, continuity_plans_developed_on_disruption_and_scenario_analysis, cite(eu_reg_2024_1774_art_39_1), []).
duty(management_body_approval_of_continuity_plans, continuity_plans_approved_by_management_body, cite(eu_reg_2024_1774_art_39_2), []).
duty(continuity_plans_documented_and_accessible, continuity_plans_documented_and_readily_accessible, cite(eu_reg_2024_1774_art_39_2), []).
duty(continuity_plan_resources, continuity_plans_allocate_sufficient_resources, cite(eu_reg_2024_1774_art_39_2), []).
duty(recovery_levels_and_timeframes, continuity_plans_establish_recovery_levels_and_timeframes, cite(eu_reg_2024_1774_art_39_2), []).
duty(activation_conditions_and_actions, continuity_plans_identify_activation_conditions_and_actions, cite(eu_reg_2024_1774_art_39_2), []).
duty(restoration_and_recovery_measures, continuity_plans_identify_restoration_and_recovery_measures, cite(eu_reg_2024_1774_art_39_2), []).
duty(backup_procedures, continuity_plans_identify_backup_procedures_scope_and_frequency, cite(eu_reg_2024_1774_art_39_2), []).
duty(alternative_options, continuity_plans_consider_alternative_options, cite(eu_reg_2024_1774_art_39_2), []).
duty(communication_arrangements, continuity_plans_specify_communication_and_escalation, cite(eu_reg_2024_1774_art_39_2), []).
duty(updating_of_continuity_plans, continuity_plans_updated_with_lessons_learned, cite(eu_reg_2024_1774_art_39_2), []).
duty(testing_of_continuity_plans, continuity_plans_tested_yearly_and_on_major_change, cite(eu_reg_2024_1774_art_40_1), []).
duty(continuity_testing_demonstrates_viability, continuity_plan_testing_demonstrates_viability_and_finds_deficiencies, cite(eu_reg_2024_1774_art_40_2), []).
duty(continuity_test_results_and_deficiencies, continuity_test_results_documented_and_deficiencies_reported, cite(eu_reg_2024_1774_art_40_3), []).
duty(review_report_in_searchable_electronic_format, review_report_submitted_in_searchable_electronic_format, cite(eu_reg_2024_1774_art_41_1), [authority_requested_framework_review_report]).
duty(report_context_description, review_report_describes_context, cite(eu_reg_2024_1774_art_41_2), [authority_requested_framework_review_report]).
duty(report_executive_summary, review_report_has_executive_summary, cite(eu_reg_2024_1774_art_41_2), [authority_requested_framework_review_report]).
duty(report_reported_area, review_report_informs_on_reported_area, cite(eu_reg_2024_1774_art_41_2), [authority_requested_framework_review_report]).
duty(report_major_framework_changes, review_report_summarises_major_framework_changes, cite(eu_reg_2024_1774_art_41_2), [authority_requested_framework_review_report]).
duty(report_impact_of_major_changes, review_report_describes_impact_of_major_changes, cite(eu_reg_2024_1774_art_41_2), [authority_requested_framework_review_report]).
duty(report_approval_date, review_report_states_approval_date_where_applicable, cite(eu_reg_2024_1774_art_41_2), [authority_requested_framework_review_report]).
duty(report_reasons_for_review, review_report_describes_reasons_for_review, cite(eu_reg_2024_1774_art_41_2), [authority_requested_framework_review_report]).
duty(report_evidence_of_supervisory_instructions, review_report_gives_evidence_of_supervisory_instructions, cite(eu_reg_2024_1774_art_41_2), [authority_requested_framework_review_report, framework_review_initiated_following_supervisory_instructions]).
duty(report_incidents_and_root_cause_analysis, review_report_lists_incidents_with_root_cause_analysis, cite(eu_reg_2024_1774_art_41_2), [authority_requested_framework_review_report, framework_review_initiated_following_ict_related_incidents]).
duty(report_review_period, review_report_states_review_period, cite(eu_reg_2024_1774_art_41_2), [authority_requested_framework_review_report]).
duty(report_person_responsible, review_report_names_person_responsible, cite(eu_reg_2024_1774_art_41_2), [authority_requested_framework_review_report]).
duty(report_findings_and_self_assessment, review_report_summarises_findings_and_self_assessment, cite(eu_reg_2024_1774_art_41_2), [authority_requested_framework_review_report]).
duty(report_remedying_measures, review_report_states_remedying_measures, cite(eu_reg_2024_1774_art_41_2), [authority_requested_framework_review_report]).
duty(report_overall_conclusions, review_report_states_overall_conclusions, cite(eu_reg_2024_1774_art_41_2), [authority_requested_framework_review_report]).

contract_key_order(Keys) :-
    trigger_keys(TriggerKeys),
    findall(DutyKey, duty(_, DutyKey, _, _), DutyKeys),
    append([financial_entity_is_article_16_1_entity|TriggerKeys], DutyKeys, Keys).

key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, Value) :-
    profile_get(Profile, Key, Value).

snapshot(Profile, TriggerStates, Records) :-
    trigger_keys(TriggerKeys),
    trigger_states(TriggerKeys, Profile, TriggerStates),
    findall(row(Duty, Key, Citation, Conditions), duty(Duty, Key, Citation, Conditions), Rows),
    duty_records(Rows, Profile, TriggerStates, Records).

trigger_states([], _, []).
trigger_states([Key|Keys], Profile, [Key - State|States]) :-
    key_state(Profile, Key, State),
    trigger_states(Keys, Profile, States).

duty_records([], _, _, []).
duty_records([row(Duty, Key, Citation, Conditions)|Rows], Profile, TriggerStates, [record(Duty, Key, Citation, Conditions, ConditionStatus, KeyState)|Records]) :-
    conditions_status(Conditions, TriggerStates, ConditionStatus),
    key_state(Profile, Key, KeyState),
    duty_records(Rows, Profile, TriggerStates, Records).

conditions_status(Conditions, TriggerStates, Status) :-
    implements(eu_reg_2022_2554_art_16_2),
    conditions_fold(Conditions, TriggerStates, applies, Status).

conditions_fold([], _, Status, Status).
conditions_fold([Condition|Conditions], TriggerStates, Accumulated, Status) :-
    implements(eu_reg_2024_1774_art_41_2),
    member(Condition - ConditionState, TriggerStates),
    condition_step(Accumulated, ConditionState, Next),
    conditions_fold(Conditions, TriggerStates, Next, Status).

condition_step(applies, true, applies).
condition_step(applies, absent, pending).
condition_step(applies, false, inapplicable).
condition_step(pending, true, pending).
condition_step(pending, absent, pending).
condition_step(pending, false, inapplicable).
condition_step(inapplicable, true, inapplicable).
condition_step(inapplicable, absent, inapplicable).
condition_step(inapplicable, false, inapplicable).

truth_and(true, Truth, Truth).
truth_and(false, _, false).

truth_not(true, false).
truth_not(false, true).

open_t(applies, true).
open_t(pending, true).
open_t(inapplicable, false).

applies_t(applies, true).
applies_t(pending, false).
applies_t(inapplicable, false).

not_true_t(true, false).
not_true_t(false, true).
not_true_t(unsure, true).
not_true_t(absent, true).

key_false_t(true, false).
key_false_t(false, true).
key_false_t(unsure, false).
key_false_t(absent, false).

duty_fails_t(applies, false, true) :-
    implements(eu_reg_2022_2554_art_16_1).
duty_fails_t(applies, true, false).
duty_fails_t(applies, unsure, false).
duty_fails_t(applies, absent, false).
duty_fails_t(pending, _, false).
duty_fails_t(inapplicable, _, false).

gate_state(Profile, GateState) :-
    implements(eu_reg_2022_2554_art_16_1),
    key_state(Profile, financial_entity_is_article_16_1_entity, GateState).

simplified_testing_continuity_and_report_duties_required(Profile, Result, Citations) :-
    dora_rts_simplified_testing_continuity_and_report_input_problems(Profile, Problems),
    required_after_check(Problems, Profile, Result, Citations).

required_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
required_after_check([], Profile, Result, Citations) :-
    gate_state(Profile, GateState),
    required_after_gate(GateState, Profile, Result, Citations).

required_after_gate(false, _, not_article_16_1_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    implements(eu_reg_2022_2554_art_16_1).
required_after_gate(absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []).
required_after_gate(true, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    snapshot(Profile, TriggerStates, Records),
    first_trigger_carrying_open_condition(TriggerStates, Records, Pick),
    required_after_triggers(Pick, Records, Result, Citations).

first_trigger_carrying_open_condition([], _, none).
first_trigger_carrying_open_condition([Key - State|Rest], Records, Pick) :-
    trigger_carries_open_condition_t(State, Key, Records, Carries),
    trigger_pick(Carries, Key, Rest, Records, Pick).

trigger_pick(true, Key, _, _, key(Key)).
trigger_pick(false, _, Rest, Records, Pick) :-
    first_trigger_carrying_open_condition(Rest, Records, Pick).

trigger_carries_open_condition_t(true, _, _, false).
trigger_carries_open_condition_t(false, _, _, false).
trigger_carries_open_condition_t(absent, Key, Records, Truth) :-
    some_open_duty_under_t(Records, Key, Truth).

some_open_duty_under_t([], _, false).
some_open_duty_under_t([record(_, _, _, Conditions, ConditionStatus, _)|Records], Key, Truth) :-
    if_(open_under_t(Key, Conditions, ConditionStatus), Truth = true, some_open_duty_under_t(Records, Key, Truth)).

open_under_t(Key, Conditions, ConditionStatus, Truth) :-
    memberd_t(Key, Conditions, Under),
    open_t(ConditionStatus, Open),
    truth_and(Under, Open, Truth).

required_after_triggers(key(Key), _, indeterminate([Key]), []).
required_after_triggers(none, Records, required(Duties), Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    applying_duties(Records, Duties, DutyCitations),
    sort([cite(eu_reg_2022_2554_art_16_1)|DutyCitations], Citations).

applying_duties([], [], []).
applying_duties([record(Duty, _, Citation, _, applies, _)|Records], [Duty|Duties], [Citation|Citations]) :-
    applying_duties(Records, Duties, Citations).
applying_duties([record(_, _, _, _, pending, _)|Records], Duties, Citations) :-
    applying_duties(Records, Duties, Citations).
applying_duties([record(_, _, _, _, inapplicable, _)|Records], Duties, Citations) :-
    applying_duties(Records, Duties, Citations).

simplified_testing_continuity_and_report_duties_complete(Profile, Result, Citations) :-
    dora_rts_simplified_testing_continuity_and_report_input_problems(Profile, Problems),
    complete_after_check(Problems, Profile, Result, Citations).

complete_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
complete_after_check([], Profile, Result, Citations) :-
    gate_state(Profile, GateState),
    complete_after_gate(GateState, Profile, Result, Citations).

complete_after_gate(false, _, not_article_16_1_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    implements(eu_reg_2022_2554_art_16_1).
complete_after_gate(absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []).
complete_after_gate(true, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    snapshot(Profile, TriggerStates, Records),
    some_duty_fails_t(Records, Fails),
    complete_after_failure(Fails, Profile, TriggerStates, Records, Result, Citations).

some_duty_fails_t([], false).
some_duty_fails_t([record(_, _, _, _, ConditionStatus, KeyState)|Records], Truth) :-
    if_(duty_fails_t(ConditionStatus, KeyState), Truth = true, some_duty_fails_t(Records, Truth)).

complete_after_failure(true, _, _, _, incomplete, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    fixed_citations(Citations).
complete_after_failure(false, Profile, TriggerStates, Records, Result, Citations) :-
    trigger_candidates(TriggerStates, TriggerStates, Records, TriggerCandidates),
    duty_key_candidates(Records, TriggerStates, Records, DutyCandidates),
    append(TriggerCandidates, DutyCandidates, Candidates),
    name_candidate(Candidates, Pick),
    complete_after_missing(Pick, Profile, TriggerStates, Records, Result, Citations).

add_candidate(true, Key, Alone, Later, [candidate(Key, Alone)|Later]).
add_candidate(false, _, _, Later, Later).

trigger_candidates([], _, _, []).
trigger_candidates([Key - State|Rest], TriggerStates, Records, Candidates) :-
    trigger_changes_answer_t(State, Key, TriggerStates, Records, Changes),
    trigger_decides_alone_t(Records, Key, TriggerStates, Alone),
    trigger_candidates(Rest, TriggerStates, Records, Later),
    add_candidate(Changes, Key, Alone, Later, Candidates).

trigger_changes_answer_t(true, _, _, _, false).
trigger_changes_answer_t(false, _, _, _, false).
trigger_changes_answer_t(absent, Key, TriggerStates, Records, Truth) :-
    some_duty_needs_trigger_t(Records, Key, TriggerStates, Records, Truth).

some_duty_needs_trigger_t([], _, _, _, false).
some_duty_needs_trigger_t([Record|Records], Key, TriggerStates, All, Truth) :-
    if_(duty_needs_trigger_t(Key, TriggerStates, All, Record), Truth = true, some_duty_needs_trigger_t(Records, Key, TriggerStates, All, Truth)).

duty_needs_trigger_t(Key, TriggerStates, All, record(Duty, _, _, Conditions, ConditionStatus, KeyState), Truth) :-
    memberd_t(Key, Conditions, Under),
    open_t(ConditionStatus, Open),
    not_true_t(KeyState, NotTrue),
    truth_and(Under, Open, UnderAndOpen),
    truth_and(UnderAndOpen, NotTrue, Relevant),
    trigger_unblocked(Relevant, Key, Duty, Conditions, TriggerStates, All, Truth).

trigger_unblocked(false, _, _, _, _, _, false).
trigger_unblocked(true, Key, Duty, Conditions, TriggerStates, All, Truth) :-
    subtract(Conditions, [Key], OtherConditions),
    some_blocks_t(All, OtherConditions, Duty, TriggerStates, Blocked),
    truth_not(Blocked, Truth).

trigger_decides_alone_t([], _, _, false).
trigger_decides_alone_t([Record|Records], Key, TriggerStates, Truth) :-
    if_(record_lets_trigger_decide_t(Key, TriggerStates, Record), Truth = true, trigger_decides_alone_t(Records, Key, TriggerStates, Truth)).

record_lets_trigger_decide_t(Key, TriggerStates, record(_, _, _, Conditions, _, KeyState), Truth) :-
    memberd_t(Key, Conditions, Under),
    key_false_t(KeyState, IsFalse),
    truth_and(Under, IsFalse, Relevant),
    other_conditions_hold(Relevant, Key, Conditions, TriggerStates, Truth).

other_conditions_hold(false, _, _, _, false).
other_conditions_hold(true, Key, Conditions, TriggerStates, Truth) :-
    subtract(Conditions, [Key], OtherConditions),
    conditions_covered_t(OtherConditions, [], TriggerStates, Truth).

duty_key_candidates([], _, _, []).
duty_key_candidates([record(Duty, Key, Citation, Conditions, ConditionStatus, KeyState)|Records], TriggerStates, All, Candidates) :-
    duty_key_changes_answer_t(KeyState, record(Duty, Key, Citation, Conditions, ConditionStatus, KeyState), TriggerStates, All, Changes),
    applies_t(ConditionStatus, Alone),
    duty_key_candidates(Records, TriggerStates, All, Later),
    add_candidate(Changes, Key, Alone, Later, Candidates).

duty_key_changes_answer_t(absent, Record, TriggerStates, All, Truth) :-
    duty_key_matters_t(Record, TriggerStates, All, Truth).
duty_key_changes_answer_t(true, _, _, _, false).
duty_key_changes_answer_t(false, _, _, _, false).
duty_key_changes_answer_t(unsure, _, _, _, false).

duty_key_matters_t(record(Duty, _, _, Conditions, ConditionStatus, _), TriggerStates, All, Truth) :-
    open_t(ConditionStatus, Open),
    duty_key_unblocked(Open, Duty, Conditions, TriggerStates, All, Truth).

duty_key_unblocked(false, _, _, _, _, false).
duty_key_unblocked(true, Duty, Conditions, TriggerStates, All, Truth) :-
    some_blocks_t(All, Conditions, Duty, TriggerStates, Blocked),
    truth_not(Blocked, Truth).

some_blocks_t([], _, _, _, false).
some_blocks_t([Record|Records], Covering, Duty, TriggerStates, Truth) :-
    if_(blocks_t(Covering, Duty, TriggerStates, Record), Truth = true, some_blocks_t(Records, Covering, Duty, TriggerStates, Truth)).

blocks_t(Covering, Duty, TriggerStates, record(OtherDuty, _, _, OtherConditions, _, OtherKeyState), Truth) :-
    if_(OtherDuty = Duty, Truth = false, blocks_other_t(OtherKeyState, OtherConditions, Covering, TriggerStates, Truth)).

blocks_other_t(false, OtherConditions, Covering, TriggerStates, Truth) :-
    conditions_covered_t(OtherConditions, Covering, TriggerStates, Truth).
blocks_other_t(true, _, _, _, false).
blocks_other_t(unsure, _, _, _, false).
blocks_other_t(absent, _, _, _, false).

conditions_covered_t([], _, _, true).
conditions_covered_t([Condition|Conditions], Covering, TriggerStates, Truth) :-
    member(Condition - ConditionState, TriggerStates),
    condition_covered_t(ConditionState, Condition, Covering, Covered),
    covered_rest(Covered, Conditions, Covering, TriggerStates, Truth).

condition_covered_t(true, _, _, true).
condition_covered_t(false, Condition, Covering, Truth) :-
    memberd_t(Condition, Covering, Truth).
condition_covered_t(absent, Condition, Covering, Truth) :-
    memberd_t(Condition, Covering, Truth).

covered_rest(true, Conditions, Covering, TriggerStates, Truth) :-
    conditions_covered_t(Conditions, Covering, TriggerStates, Truth).
covered_rest(false, _, _, _, false).

name_candidate([], none).
name_candidate([candidate(Key, Alone)|Rest], key(Named)) :-
    first_alone([candidate(Key, Alone)|Rest], AlonePick),
    named_key(AlonePick, Key, Named).

first_alone([], none).
first_alone([candidate(Key, true)|_], key(Key)).
first_alone([candidate(_, false)|Rest], Pick) :-
    first_alone(Rest, Pick).

named_key(key(Key), _, Key).
named_key(none, Key, Key).

complete_after_missing(key(Key), _, _, _, indeterminate([Key]), []).
complete_after_missing(none, Profile, TriggerStates, Records, Result, Citations) :-
    first_unsure_mattering(Records, TriggerStates, Records, Pick),
    complete_after_unsure(Pick, Profile, Result, Citations).

first_unsure_mattering([], _, _, none).
first_unsure_mattering([record(Duty, Key, Citation, Conditions, ConditionStatus, KeyState)|Records], TriggerStates, All, Pick) :-
    unsure_key_matters_t(KeyState, record(Duty, Key, Citation, Conditions, ConditionStatus, KeyState), TriggerStates, All, Matters),
    unsure_pick(Matters, Key, Citation, Records, TriggerStates, All, Pick).

unsure_key_matters_t(unsure, Record, TriggerStates, All, Truth) :-
    duty_key_matters_t(Record, TriggerStates, All, Truth).
unsure_key_matters_t(true, _, _, _, false).
unsure_key_matters_t(false, _, _, _, false).
unsure_key_matters_t(absent, _, _, _, false).

unsure_pick(true, Key, Citation, _, _, _, referral(Key, Citation)).
unsure_pick(false, _, _, Records, TriggerStates, All, Pick) :-
    first_unsure_mattering(Records, TriggerStates, All, Pick).

complete_after_unsure(referral(Key, Citation), Profile, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]), []) :-
    relied_pairs(Profile, Pairs).
complete_after_unsure(none, _, complete, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    fixed_citations(Citations).

simplified_testing_continuity_and_report_duties_outstanding(Profile, Result, Citations) :-
    dora_rts_simplified_testing_continuity_and_report_input_problems(Profile, Problems),
    outstanding_after_check(Problems, Profile, Result, Citations).

outstanding_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
outstanding_after_check([], Profile, Result, Citations) :-
    gate_state(Profile, GateState),
    outstanding_after_gate(GateState, Profile, Result, Citations).

outstanding_after_gate(false, _, not_article_16_1_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    implements(eu_reg_2022_2554_art_16_1).
outstanding_after_gate(absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []).
outstanding_after_gate(true, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    snapshot(Profile, TriggerStates, Records),
    list_trigger_keys(TriggerStates, Records, TriggerKeys),
    list_duty_keys(Records, DutyKeys),
    append(TriggerKeys, DutyKeys, Keys),
    first_key(Keys, Pick),
    outstanding_after_missing(Pick, Profile, Records, Result, Citations).

add_key(true, Key, Later, [Key|Later]).
add_key(false, _, Later, Later).

list_trigger_keys([], _, []).
list_trigger_keys([Key - State|Rest], Records, Keys) :-
    trigger_changes_list_t(State, Key, Records, Changes),
    list_trigger_keys(Rest, Records, Later),
    add_key(Changes, Key, Later, Keys).

trigger_changes_list_t(true, _, _, false).
trigger_changes_list_t(false, _, _, false).
trigger_changes_list_t(absent, Key, Records, Truth) :-
    some_open_unsettled_under_t(Records, Key, Truth).

some_open_unsettled_under_t([], _, false).
some_open_unsettled_under_t([Record|Records], Key, Truth) :-
    if_(open_unsettled_under_t(Key, Record), Truth = true, some_open_unsettled_under_t(Records, Key, Truth)).

open_unsettled_under_t(Key, record(_, _, _, Conditions, ConditionStatus, KeyState), Truth) :-
    memberd_t(Key, Conditions, Under),
    open_t(ConditionStatus, Open),
    not_true_t(KeyState, NotTrue),
    truth_and(Under, Open, UnderAndOpen),
    truth_and(UnderAndOpen, NotTrue, Truth).

list_duty_keys([], []).
list_duty_keys([record(_, Key, _, _, ConditionStatus, KeyState)|Records], Keys) :-
    duty_key_changes_list_t(KeyState, ConditionStatus, Changes),
    list_duty_keys(Records, Later),
    add_key(Changes, Key, Later, Keys).

duty_key_changes_list_t(absent, ConditionStatus, Truth) :-
    open_t(ConditionStatus, Truth).
duty_key_changes_list_t(true, _, false).
duty_key_changes_list_t(false, _, false).
duty_key_changes_list_t(unsure, _, false).

first_key([], none).
first_key([Key|_], key(Key)).

outstanding_after_missing(key(Key), _, _, indeterminate([Key]), []).
outstanding_after_missing(none, Profile, Records, Result, Citations) :-
    first_open_unsure(Records, Pick),
    outstanding_after_unsure(Pick, Profile, Records, Result, Citations).

first_open_unsure([], none).
first_open_unsure([record(_, Key, Citation, _, ConditionStatus, KeyState)|Records], Pick) :-
    open_unsure_t(KeyState, ConditionStatus, Matters),
    open_unsure_pick(Matters, Key, Citation, Records, Pick).

open_unsure_t(unsure, ConditionStatus, Truth) :-
    open_t(ConditionStatus, Truth).
open_unsure_t(true, _, false).
open_unsure_t(false, _, false).
open_unsure_t(absent, _, false).

open_unsure_pick(true, Key, Citation, _, referral(Key, Citation)).
open_unsure_pick(false, _, _, Records, Pick) :-
    first_open_unsure(Records, Pick).

outstanding_after_unsure(referral(Key, Citation), Profile, _, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]), []) :-
    relied_pairs(Profile, Pairs).
outstanding_after_unsure(none, _, Records, Result, Citations) :-
    failing_duties(Records, Duties, DutyCitations),
    outstanding_final(Duties, DutyCitations, Result, Citations).

failing_duties([], [], []).
failing_duties([record(Duty, _, Citation, _, ConditionStatus, KeyState)|Records], Duties, Citations) :-
    duty_fails_t(ConditionStatus, KeyState, Fails),
    collect_failing(Fails, Duty, Citation, Records, Duties, Citations).

collect_failing(true, Duty, Citation, Records, [Duty|Duties], [Citation|Citations]) :-
    failing_duties(Records, Duties, Citations).
collect_failing(false, _, _, Records, Duties, Citations) :-
    failing_duties(Records, Duties, Citations).

outstanding_final([], [], none_outstanding, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    fixed_citations(Citations).
outstanding_final([Duty|Duties], DutyCitations, outstanding([Duty|Duties]), Citations) :-
    sort(DutyCitations, Citations).

relied_pairs(Profile, Pairs) :-
    contract_key_order(Keys),
    present_pairs(Keys, Profile, Pairs).

present_pairs([], _, []).
present_pairs([Key|Keys], Profile, Pairs) :-
    key_state(Profile, Key, State),
    present_pairs(Keys, Profile, Later),
    add_pair(State, Key, Later, Pairs).

add_pair(absent, _, Later, Later).
add_pair(true, Key, Later, [Key - true|Later]).
add_pair(false, Key, Later, [Key - false|Later]).
add_pair(unsure, Key, Later, [Key - unsure|Later]).

decide_dora_rts_simplified_testing_continuity_and_report(Profile, dora_rts_simplified_testing_continuity_and_report_verdict(Status, Citations)) :-
    simplified_testing_continuity_and_report_duties_complete(Profile, Status, Citations).

dora_rts_simplified_testing_continuity_and_report_status(Profile, Status) :-
    decide_dora_rts_simplified_testing_continuity_and_report(Profile, dora_rts_simplified_testing_continuity_and_report_verdict(Status, _Citations)).

dora_rts_simplified_testing_continuity_and_report_checklist(Profile, Items) :-
    dora_rts_simplified_testing_continuity_and_report_input_problems(Profile, Problems),
    checklist_after_check(Problems, Profile, Items).

checklist_after_check([Problem|Problems], _, [item(input_check, unmet(input_problems([Problem|Problems])), cite(eu_reg_2022_2554_art_16_1))]).
checklist_after_check([], Profile, [item(article_16_1_entity, GateStatus, cite(eu_reg_2022_2554_art_16_1))|DutyItems]) :-
    gate_state(Profile, GateState),
    gate_item_status(GateState, GateStatus),
    snapshot(Profile, TriggerStates, Records),
    duty_items(Records, GateState, TriggerStates, DutyItems).

gate_item_status(true, met).
gate_item_status(false, unmet(not_article_16_1_entity)).
gate_item_status(absent, unknown([financial_entity_is_article_16_1_entity])).

duty_items([], _, _, []).
duty_items([record(Duty, Key, Citation, Conditions, ConditionStatus, KeyState)|Records], GateState, TriggerStates, [item(Duty, Status, Citation)|Items]) :-
    duty_item_status(GateState, ConditionStatus, KeyState, Key, Conditions, TriggerStates, Status),
    duty_items(Records, GateState, TriggerStates, Items).

duty_item_status(false, _, _, _, _, _, inapplicable).
duty_item_status(absent, _, _, _, _, _, unknown([financial_entity_is_article_16_1_entity])).
duty_item_status(true, ConditionStatus, KeyState, Key, Conditions, TriggerStates, Status) :-
    applying_item_status(ConditionStatus, KeyState, Key, Conditions, TriggerStates, Status).

applying_item_status(inapplicable, _, _, _, _, inapplicable).
applying_item_status(pending, _, _, Conditions, TriggerStates, unknown(AbsentConditions)) :-
    absent_conditions(Conditions, TriggerStates, AbsentConditions).
applying_item_status(applies, true, _, _, _, met).
applying_item_status(applies, false, _, _, _, unmet(not_performed)).
applying_item_status(applies, unsure, Key, _, _, unknown([Key])).
applying_item_status(applies, absent, Key, _, _, unknown([Key])).

absent_conditions([], _, []).
absent_conditions([Condition|Conditions], TriggerStates, AbsentConditions) :-
    member(Condition - ConditionState, TriggerStates),
    absent_conditions(Conditions, TriggerStates, Later),
    add_absent(ConditionState, Condition, Later, AbsentConditions).

add_absent(absent, Condition, Later, [Condition|Later]).
add_absent(true, _, Later, Later).
add_absent(false, _, Later, Later).

dora_rts_simplified_testing_continuity_and_report_decision_resolvable(Profile) :-
    decide_dora_rts_simplified_testing_continuity_and_report(Profile, _Verdict).

performed_unconditional_attributes(Value, Attributes) :-
    findall(attribute(Key, Value), duty(_, Key, _, []), Attributes).

performed_conditional_attributes(Value, Attributes) :-
    findall(attribute(Key, Value), duty(_, Key, _, [_|_]), Attributes).

test(a_false_gate_settles_every_query) :-
    Profile = [attribute(financial_entity_is_article_16_1_entity, false)],
    findall(Result - Citations, simplified_testing_continuity_and_report_duties_required(Profile, Result, Citations), RequiredAnswers),
    RequiredAnswers == [not_article_16_1_entity - [cite(eu_reg_2022_2554_art_16_1)]],
    findall(Result - Citations, simplified_testing_continuity_and_report_duties_complete(Profile, Result, Citations), CompleteAnswers),
    CompleteAnswers == [not_article_16_1_entity - [cite(eu_reg_2022_2554_art_16_1)]],
    findall(Result - Citations, simplified_testing_continuity_and_report_duties_outstanding(Profile, Result, Citations), OutstandingAnswers),
    OutstandingAnswers == [not_article_16_1_entity - [cite(eu_reg_2022_2554_art_16_1)]].
test(an_empty_profile_asks_for_the_gate) :-
    findall(Result - Citations, simplified_testing_continuity_and_report_duties_complete([], Result, Citations), Answers),
    Answers == [indeterminate([financial_entity_is_article_16_1_entity]) - []].
test(the_gate_alone_asks_the_request_or_the_first_duty) :-
    Profile = [attribute(financial_entity_is_article_16_1_entity, true)],
    simplified_testing_continuity_and_report_duties_required(Profile, indeterminate([authority_requested_framework_review_report]), []),
    simplified_testing_continuity_and_report_duties_complete(Profile, indeterminate([ict_security_testing_plan_established_and_implemented]), []),
    simplified_testing_continuity_and_report_duties_outstanding(Profile, indeterminate([authority_requested_framework_review_report]), []).
test(no_request_and_every_duty_performed_is_complete) :-
    performed_unconditional_attributes(true, Performed),
    Profile = [attribute(financial_entity_is_article_16_1_entity, true), attribute(authority_requested_framework_review_report, false)|Performed],
    findall(Result, simplified_testing_continuity_and_report_duties_required(Profile, Result, _), [required(Duties)]),
    length(Duties, 23),
    findall(Result - Citations, simplified_testing_continuity_and_report_duties_complete(Profile, Result, Citations), [complete - CompleteCitations]),
    length(CompleteCitations, 14),
    simplified_testing_continuity_and_report_duties_outstanding(Profile, none_outstanding, _).
test(a_request_with_both_reasons_requires_every_duty) :-
    Profile = [attribute(financial_entity_is_article_16_1_entity, true), attribute(authority_requested_framework_review_report, true), attribute(framework_review_initiated_following_supervisory_instructions, true), attribute(framework_review_initiated_following_ict_related_incidents, true)],
    simplified_testing_continuity_and_report_duties_required(Profile, required(Duties), Citations),
    length(Duties, 38),
    length(Citations, 14).
test(a_duty_not_performed_is_incomplete_and_outstanding) :-
    findall(attribute(Key, true), (duty(_, Key, _, []), dif(Key, ict_change_management_procedure_in_place)), Performed),
    Profile = [attribute(financial_entity_is_article_16_1_entity, true), attribute(authority_requested_framework_review_report, false), attribute(ict_change_management_procedure_in_place, false)|Performed],
    simplified_testing_continuity_and_report_duties_complete(Profile, incomplete, _),
    findall(Result - Citations, simplified_testing_continuity_and_report_duties_outstanding(Profile, Result, Citations), Answers),
    Answers == [outstanding([ict_change_management_procedure]) - [cite(eu_reg_2024_1774_art_38_2)]].
test(a_false_duty_decides_before_absent_keys) :-
    Profile = [attribute(financial_entity_is_article_16_1_entity, true), attribute(ict_change_management_procedure_in_place, false)],
    simplified_testing_continuity_and_report_duties_complete(Profile, incomplete, _),
    simplified_testing_continuity_and_report_duties_outstanding(Profile, indeterminate([authority_requested_framework_review_report]), []).
test(an_unsure_judgement_goes_to_a_lawyer) :-
    findall(attribute(Key, true), (duty(_, Key, _, []), dif(Key, continuity_plans_allocate_sufficient_resources)), Performed),
    Profile = [attribute(financial_entity_is_article_16_1_entity, true), attribute(authority_requested_framework_review_report, false), attribute(continuity_plans_allocate_sufficient_resources, unsure)|Performed],
    simplified_testing_continuity_and_report_duties_complete(Profile, needs_legal_review(open_textured(continuity_plans_allocate_sufficient_resources, cite(eu_reg_2024_1774_art_39_2)), [inputs_relied_on(Pairs)]), []),
    length(Pairs, 25),
    Pairs = [financial_entity_is_article_16_1_entity - true, authority_requested_framework_review_report - false|_].
test(a_false_report_duty_names_the_request_first) :-
    performed_unconditional_attributes(true, Performed),
    Profile = [attribute(financial_entity_is_article_16_1_entity, true), attribute(review_report_describes_context, false)|Performed],
    simplified_testing_continuity_and_report_duties_complete(Profile, indeterminate([authority_requested_framework_review_report]), []),
    simplified_testing_continuity_and_report_duties_complete([attribute(authority_requested_framework_review_report, true)|Profile], incomplete, _).
test(a_reason_for_the_review_is_asked_only_where_it_can_matter) :-
    performed_unconditional_attributes(true, Performed),
    performed_conditional_attributes(true, Reported),
    append(Performed, Reported, Keys),
    Profile = [attribute(financial_entity_is_article_16_1_entity, true), attribute(authority_requested_framework_review_report, true)|Keys],
    simplified_testing_continuity_and_report_duties_required(Profile, indeterminate([framework_review_initiated_following_supervisory_instructions]), []),
    simplified_testing_continuity_and_report_duties_complete(Profile, complete, _),
    simplified_testing_continuity_and_report_duties_outstanding(Profile, none_outstanding, _).
test(an_unknown_key_is_an_input_problem) :-
    findall(Result - Citations, simplified_testing_continuity_and_report_duties_complete([attribute(dora_entity_type, bank)], Result, Citations), Answers),
    Answers == [input_problems([unknown_key(dora_entity_type)]) - []].
test(the_checklist_cites_every_item) :-
    performed_unconditional_attributes(true, Performed),
    Profile = [attribute(financial_entity_is_article_16_1_entity, true), attribute(authority_requested_framework_review_report, false)|Performed],
    dora_rts_simplified_testing_continuity_and_report_checklist(Profile, Items),
    length(Items, 39),
    Items = [item(article_16_1_entity, met, cite(eu_reg_2022_2554_art_16_1))|_].

test(a_false_gate_is_not_complete, fail) :-
    simplified_testing_continuity_and_report_duties_complete([attribute(financial_entity_is_article_16_1_entity, false)], complete, _).
