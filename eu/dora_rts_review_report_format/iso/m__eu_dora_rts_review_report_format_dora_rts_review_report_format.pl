% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_review_report_format_dora_rts_review_report_format, [decide_dora_rts_review_report_format/2, dora_rts_review_report_format_status/2, dora_rts_review_report_format_checklist/2, dora_rts_review_report_format_decision_resolvable/1, dora_rts_review_report_format_status_values/1, ict_risk_framework_review_report_duties_required/3, ict_risk_framework_review_report_duties_complete/3, ict_risk_framework_review_report_duties_outstanding/3]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2, not_member/2]).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__eu_dora_rts_review_report_format_kernel, [dora_rts_review_report_format_input_problems/2]).
:- use_module(m__eu_dora_rts_review_report_format_citations, [implements/1]).

dora_rts_review_report_format_status_values([complete, incomplete, simplified_framework_entity, framework_review_report_not_requested]).

fixed_citations([cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)]).

key_order([financial_entity_is_article_16_1_entity, authority_requested_framework_review_report, financial_entity_is_microenterprise, review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions, review_initiated_following_ict_related_incidents, identified_weaknesses_not_subject_to_corrective_measures, past_corrective_measures_proved_ineffective_or_created_unexpected_challenges, review_report_in_searchable_electronic_format, review_report_identifies_entity_and_group_structure, review_report_describes_context, review_report_summarises_changes_since_previous_report, review_report_gives_executive_summary, review_report_states_approval_date, review_report_describes_reason_for_review, review_report_references_initiating_instructions_or_conclusions, review_report_lists_incidents_with_root_cause_analysis, review_report_states_review_period_dates, review_report_indicates_responsible_function, review_report_describes_major_changes_and_improvements, review_report_analyses_impact_of_changes, review_report_summarises_findings_and_severity, review_report_summarises_remediation_measures, review_report_gives_measure_dates_and_progress, review_report_gives_measure_tools_and_functions, review_report_describes_resource_impact, review_report_informs_on_authority_information_process, review_report_explains_residual_risk_acceptance, review_report_informs_on_planned_developments, review_report_states_conclusions, review_report_lists_past_reviews, review_report_states_corrective_measure_implementation, review_report_describes_corrective_measure_improvements, review_report_uses_internal_audit_results, review_report_uses_compliance_assessments, review_report_uses_resilience_testing_results, review_report_uses_external_sources]).

trigger_order([financial_entity_is_microenterprise, review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions, review_initiated_following_ict_related_incidents, identified_weaknesses_not_subject_to_corrective_measures, past_corrective_measures_proved_ineffective_or_created_unexpected_challenges]).

duty_order([report_in_searchable_electronic_format, report_identifies_entity_and_group_structure, report_describes_context, report_summarises_changes_since_previous_report, report_gives_executive_summary, report_states_approval_date, report_describes_reason_for_review, report_references_initiating_instructions_or_conclusions, report_lists_incidents_with_root_cause_analysis, report_states_review_period_dates, report_indicates_responsible_function, report_describes_major_changes_and_improvements, report_analyses_impact_of_changes, report_summarises_findings_and_severity, report_summarises_remediation_measures, report_gives_measure_dates_and_progress, report_gives_measure_tools_and_functions, report_describes_resource_impact, report_informs_on_authority_information_process, report_explains_residual_risk_acceptance, report_informs_on_planned_developments, report_states_conclusions, report_lists_past_reviews, report_states_corrective_measure_implementation, report_describes_corrective_measure_improvements, report_uses_internal_audit_results, report_uses_compliance_assessments, report_uses_resilience_testing_results, report_uses_external_sources]).

duty(report_in_searchable_electronic_format, review_report_in_searchable_electronic_format, [], [cite(eu_reg_2024_1774_art_27_1)]).
duty(report_identifies_entity_and_group_structure, review_report_identifies_entity_and_group_structure, [], [cite(eu_reg_2024_1774_art_27_2_a_i)]).
duty(report_describes_context, review_report_describes_context, [], [cite(eu_reg_2024_1774_art_27_2_a_ii)]).
duty(report_summarises_changes_since_previous_report, review_report_summarises_changes_since_previous_report, [], [cite(eu_reg_2024_1774_art_27_2_a_iii)]).
duty(report_gives_executive_summary, review_report_gives_executive_summary, [], [cite(eu_reg_2024_1774_art_27_2_a_iv)]).
duty(report_states_approval_date, review_report_states_approval_date, [], [cite(eu_reg_2024_1774_art_27_2_b)]).
duty(report_describes_reason_for_review, review_report_describes_reason_for_review, [], [cite(eu_reg_2024_1774_art_27_2_c)]).
duty(report_references_initiating_instructions_or_conclusions, review_report_references_initiating_instructions_or_conclusions, [condition(review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions, true)], [cite(eu_reg_2024_1774_art_27_2_c), cite(eu_reg_2024_1774_art_27_2)]).
duty(report_lists_incidents_with_root_cause_analysis, review_report_lists_incidents_with_root_cause_analysis, [condition(review_initiated_following_ict_related_incidents, true)], [cite(eu_reg_2024_1774_art_27_2_c), cite(eu_reg_2024_1774_art_27_2)]).
duty(report_states_review_period_dates, review_report_states_review_period_dates, [], [cite(eu_reg_2024_1774_art_27_2_d)]).
duty(report_indicates_responsible_function, review_report_indicates_responsible_function, [], [cite(eu_reg_2024_1774_art_27_2_e)]).
duty(report_describes_major_changes_and_improvements, review_report_describes_major_changes_and_improvements, [], [cite(eu_reg_2024_1774_art_27_2_f)]).
duty(report_analyses_impact_of_changes, review_report_analyses_impact_of_changes, [], [cite(eu_reg_2024_1774_art_27_2_f), cite(eu_reg_2024_1774_art_27_2)]).
duty(report_summarises_findings_and_severity, review_report_summarises_findings_and_severity, [], [cite(eu_reg_2024_1774_art_27_2_g)]).
duty(report_summarises_remediation_measures, review_report_summarises_remediation_measures, [], [cite(eu_reg_2024_1774_art_27_2_h_i)]).
duty(report_gives_measure_dates_and_progress, review_report_gives_measure_dates_and_progress, [], [cite(eu_reg_2024_1774_art_27_2_h_ii)]).
duty(report_gives_measure_tools_and_functions, review_report_gives_measure_tools_and_functions, [], [cite(eu_reg_2024_1774_art_27_2_h_iii)]).
duty(report_describes_resource_impact, review_report_describes_resource_impact, [], [cite(eu_reg_2024_1774_art_27_2_h_iv)]).
duty(report_informs_on_authority_information_process, review_report_informs_on_authority_information_process, [], [cite(eu_reg_2024_1774_art_27_2_h_v)]).
duty(report_explains_residual_risk_acceptance, review_report_explains_residual_risk_acceptance, [condition(identified_weaknesses_not_subject_to_corrective_measures, true)], [cite(eu_reg_2024_1774_art_27_2_h_vi)]).
duty(report_informs_on_planned_developments, review_report_informs_on_planned_developments, [], [cite(eu_reg_2024_1774_art_27_2_i)]).
duty(report_states_conclusions, review_report_states_conclusions, [], [cite(eu_reg_2024_1774_art_27_2_j)]).
duty(report_lists_past_reviews, review_report_lists_past_reviews, [], [cite(eu_reg_2024_1774_art_27_2_k_i)]).
duty(report_states_corrective_measure_implementation, review_report_states_corrective_measure_implementation, [], [cite(eu_reg_2024_1774_art_27_2_k_ii)]).
duty(report_describes_corrective_measure_improvements, review_report_describes_corrective_measure_improvements, [condition(past_corrective_measures_proved_ineffective_or_created_unexpected_challenges, true)], [cite(eu_reg_2024_1774_art_27_2_k_iii)]).
duty(report_uses_internal_audit_results, review_report_uses_internal_audit_results, [condition(financial_entity_is_microenterprise, false)], [cite(eu_reg_2024_1774_art_27_2_l_i)]).
duty(report_uses_compliance_assessments, review_report_uses_compliance_assessments, [], [cite(eu_reg_2024_1774_art_27_2_l_ii)]).
duty(report_uses_resilience_testing_results, review_report_uses_resilience_testing_results, [], [cite(eu_reg_2024_1774_art_27_2_l_iii)]).
duty(report_uses_external_sources, review_report_uses_external_sources, [], [cite(eu_reg_2024_1774_art_27_2_l_iv)]).

referral(report_in_searchable_electronic_format_unclear, review_report_in_searchable_electronic_format, cite(eu_reg_2024_1774_art_27_1)).
referral(report_identifies_entity_and_group_structure_unclear, review_report_identifies_entity_and_group_structure, cite(eu_reg_2024_1774_art_27_2_a_i)).
referral(report_describes_context_unclear, review_report_describes_context, cite(eu_reg_2024_1774_art_27_2_a_ii)).
referral(report_summarises_changes_since_previous_report_unclear, review_report_summarises_changes_since_previous_report, cite(eu_reg_2024_1774_art_27_2_a_iii)).
referral(report_gives_executive_summary_unclear, review_report_gives_executive_summary, cite(eu_reg_2024_1774_art_27_2_a_iv)).
referral(report_states_approval_date_unclear, review_report_states_approval_date, cite(eu_reg_2024_1774_art_27_2_b)).
referral(report_describes_reason_for_review_unclear, review_report_describes_reason_for_review, cite(eu_reg_2024_1774_art_27_2_c)).
referral(report_references_initiating_instructions_or_conclusions_unclear, review_report_references_initiating_instructions_or_conclusions, cite(eu_reg_2024_1774_art_27_2_c)).
referral(report_lists_incidents_with_root_cause_analysis_unclear, review_report_lists_incidents_with_root_cause_analysis, cite(eu_reg_2024_1774_art_27_2_c)).
referral(report_states_review_period_dates_unclear, review_report_states_review_period_dates, cite(eu_reg_2024_1774_art_27_2_d)).
referral(report_indicates_responsible_function_unclear, review_report_indicates_responsible_function, cite(eu_reg_2024_1774_art_27_2_e)).
referral(report_describes_major_changes_and_improvements_unclear, review_report_describes_major_changes_and_improvements, cite(eu_reg_2024_1774_art_27_2_f)).
referral(report_analyses_impact_of_changes_unclear, review_report_analyses_impact_of_changes, cite(eu_reg_2024_1774_art_27_2_f)).
referral(report_summarises_findings_and_severity_unclear, review_report_summarises_findings_and_severity, cite(eu_reg_2024_1774_art_27_2_g)).
referral(report_summarises_remediation_measures_unclear, review_report_summarises_remediation_measures, cite(eu_reg_2024_1774_art_27_2_h_i)).
referral(report_gives_measure_dates_and_progress_unclear, review_report_gives_measure_dates_and_progress, cite(eu_reg_2024_1774_art_27_2_h_ii)).
referral(report_gives_measure_tools_and_functions_unclear, review_report_gives_measure_tools_and_functions, cite(eu_reg_2024_1774_art_27_2_h_iii)).
referral(report_describes_resource_impact_unclear, review_report_describes_resource_impact, cite(eu_reg_2024_1774_art_27_2_h_iv)).
referral(report_informs_on_authority_information_process_unclear, review_report_informs_on_authority_information_process, cite(eu_reg_2024_1774_art_27_2_h_v)).
referral(report_explains_residual_risk_acceptance_unclear, review_report_explains_residual_risk_acceptance, cite(eu_reg_2024_1774_art_27_2_h_vi)).
referral(report_informs_on_planned_developments_unclear, review_report_informs_on_planned_developments, cite(eu_reg_2024_1774_art_27_2_i)).
referral(report_states_conclusions_unclear, review_report_states_conclusions, cite(eu_reg_2024_1774_art_27_2_j)).
referral(report_lists_past_reviews_unclear, review_report_lists_past_reviews, cite(eu_reg_2024_1774_art_27_2_k_i)).
referral(report_states_corrective_measure_implementation_unclear, review_report_states_corrective_measure_implementation, cite(eu_reg_2024_1774_art_27_2_k_ii)).
referral(report_describes_corrective_measure_improvements_unclear, review_report_describes_corrective_measure_improvements, cite(eu_reg_2024_1774_art_27_2_k_iii)).
referral(report_uses_internal_audit_results_unclear, review_report_uses_internal_audit_results, cite(eu_reg_2024_1774_art_27_2_l_i)).
referral(report_uses_compliance_assessments_unclear, review_report_uses_compliance_assessments, cite(eu_reg_2024_1774_art_27_2_l_ii)).
referral(report_uses_resilience_testing_results_unclear, review_report_uses_resilience_testing_results, cite(eu_reg_2024_1774_art_27_2_l_iii)).
referral(report_uses_external_sources_unclear, review_report_uses_external_sources, cite(eu_reg_2024_1774_art_27_2_l_iv)).

key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, Value) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

relied_pairs(Profile, Pairs) :-
    key_order(Keys),
    findall(Key - Value, (member(Key, Keys), key_state(Profile, Key, Value), dif(Value, absent)), Pairs).

gate_phase(Profile, decided(simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)])) :-
    implements(eu_reg_2022_2554_art_16_1),
    implements(eu_reg_2024_1774_art_28_1),
    key_state(Profile, financial_entity_is_article_16_1_entity, true).
gate_phase(Profile, decided(indeterminate([financial_entity_is_article_16_1_entity]), [])) :-
    implements(eu_reg_2022_2554_art_16_1),
    key_state(Profile, financial_entity_is_article_16_1_entity, absent).
gate_phase(Profile, Phase) :-
    implements(eu_reg_2022_2554_art_16_1),
    key_state(Profile, financial_entity_is_article_16_1_entity, false),
    request_phase(Profile, Phase).

request_phase(Profile, decided(indeterminate([authority_requested_framework_review_report]), [])) :-
    implements(eu_reg_2022_2554_art_6_5),
    key_state(Profile, authority_requested_framework_review_report, absent).
request_phase(Profile, decided(framework_review_report_not_requested, [])) :-
    implements(eu_reg_2022_2554_art_6_5),
    key_state(Profile, authority_requested_framework_review_report, false).
request_phase(Profile, proceed) :-
    implements(eu_reg_2022_2554_art_6_5),
    key_state(Profile, authority_requested_framework_review_report, true).

condition_status(Profile, condition(Trigger, Wanted), Status) :-
    implements(eu_reg_2024_1774_art_27_2),
    key_state(Profile, Trigger, State),
    condition_state(State, Wanted, Status).

condition_state(absent, _, open).
condition_state(Wanted, Wanted, holds).
condition_state(State, Wanted, fails) :-
    dif(State, absent),
    dif(State, Wanted).

duty_applicability(_, [], applies).
duty_applicability(Profile, [Condition|Conditions], Applicability) :-
    implements(eu_reg_2024_1774_art_27_2),
    condition_status(Profile, Condition, Status),
    duty_applicability(Profile, Conditions, RestApplicability),
    combine_applicability(Status, RestApplicability, Applicability).

combine_applicability(fails, _, excluded).
combine_applicability(holds, Applicability, Applicability).
combine_applicability(open, applies, open).
combine_applicability(open, open, open).
combine_applicability(open, excluded, excluded).

duty_states(Profile, States) :-
    duty_order(Duties),
    maplist(duty_state(Profile), Duties, States).

duty_state(Profile, Duty, duty_state(Duty, Key, Applicability, KeyState)) :-
    duty(Duty, Key, Conditions, _),
    duty_applicability(Profile, Conditions, Applicability),
    key_state(Profile, Key, KeyState).

applying_duties(States, Duties) :-
    implements(eu_reg_2024_1774_art_27_2),
    findall(Duty, member(duty_state(Duty, _, applies, _), States), Duties).

failing_duties(States, Duties) :-
    implements(eu_reg_2024_1774_art_27_2),
    findall(Duty, member(duty_state(Duty, _, applies, false), States), Duties).

open_unsure_keys(States, Keys) :-
    findall(Key, (member(duty_state(_, Key, Applicability, unsure), States), dif(Applicability, excluded)), Keys).

duty_citations(Duties, Citations) :-
    findall(Citation, (member(Duty, Duties), duty(Duty, _, _, DutyCitations), member(Citation, DutyCitations)), AllCitations),
    sort(AllCitations, Citations).

related_keys(Duty, [Key|ConditionKeys]) :-
    duty(Duty, Key, Conditions, _),
    findall(Trigger, member(condition(Trigger, _), Conditions), ConditionKeys).

referral_answer(Key, Profile, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)])) :-
    implements(eu_reg_2024_1774_art_27_2),
    referral(_, Key, Citation),
    relied_pairs(Profile, Pairs).

candidates(Mode, Profile, States, Candidates) :-
    trigger_order(Triggers),
    trigger_candidates(Triggers, Mode, Profile, States, TriggerCandidates),
    duty_key_candidates(States, KeyCandidates),
    append(TriggerCandidates, KeyCandidates, Candidates).

trigger_candidates([], _, _, _, []).
trigger_candidates([Trigger|Triggers], Mode, Profile, States, Candidates) :-
    key_state(Profile, Trigger, State),
    trigger_through(States, Trigger, Through),
    trigger_alone(Mode, Profile, States, Trigger, Alone),
    trigger_candidates(Triggers, Mode, Profile, States, LaterCandidates),
    add_trigger_candidate(State, Through, Trigger, Alone, LaterCandidates, Candidates).

add_trigger_candidate(absent, [Duty|Duties], Trigger, Alone, Later, [candidate(Trigger, Alone, [Duty|Duties])|Later]).
add_trigger_candidate(absent, [], _, _, Later, Later).
add_trigger_candidate(State, _, _, _, Later, Later) :-
    dif(State, absent).

trigger_through(States, Trigger, Through) :-
    findall(Duty, (member(duty_state(Duty, _, Applicability, KeyState), States), dif(Applicability, excluded), dif(KeyState, true), duty(Duty, _, Conditions, _), member(condition(Trigger, _), Conditions)), Through).

trigger_alone(completeness, Profile, States, Trigger, Alone) :-
    findall(Duty, (member(duty_state(Duty, _, _, false), States), duty(Duty, _, Conditions, _), select(condition(Trigger, _), Conditions, OtherConditions), duty_applicability(Profile, OtherConditions, applies)), Witnesses),
    alone_flag(Witnesses, Alone).
trigger_alone(outstanding, Profile, States, Trigger, Alone) :-
    findall(Duty, (member(duty_state(Duty, _, Applicability, KeyState), States), dif(Applicability, excluded), dif(KeyState, true), duty(Duty, _, Conditions, _), select(condition(Trigger, _), Conditions, OtherConditions), duty_applicability(Profile, OtherConditions, applies)), Witnesses),
    alone_flag(Witnesses, Alone).

alone_flag([], false).
alone_flag([_|_], true).

duty_key_candidates(States, Candidates) :-
    findall(candidate(Key, Alone, [Duty]), (member(duty_state(Duty, Key, Applicability, absent), States), key_candidate_alone(Applicability, Alone)), Candidates).

key_candidate_alone(applies, true).
key_candidate_alone(open, false).

unbehind_keys(Mode, Candidates, Keys) :-
    findall(Key, (member(candidate(Key, Alone, Through), Candidates), behind_any_t(Mode, candidate(Key, Alone, Through), Candidates, false)), Keys).

behind_any_t(_, _, [], false).
behind_any_t(Mode, Candidate, [Rival|Rivals], Truth) :-
    behind_t(Mode, Candidate, Rival, RivalTruth),
    behind_any_t(Mode, Candidate, Rivals, LaterTruth),
    truth_or(RivalTruth, LaterTruth, Truth).

behind_t(outstanding, candidate(_, CandidateAlone, CandidateThrough), candidate(RivalKey, RivalAlone, _), Truth) :-
    truth_not(CandidateAlone, CandidateNotAlone),
    covers_t(CandidateThrough, RivalKey, Covers),
    truth_and(RivalAlone, CandidateNotAlone, Both),
    truth_and(Both, Covers, Truth).
behind_t(completeness, candidate(CandidateKey, CandidateAlone, CandidateThrough), candidate(RivalKey, RivalAlone, RivalThrough), Truth) :-
    truth_not(CandidateAlone, CandidateNotAlone),
    truth_not(RivalAlone, RivalNotAlone),
    truth_and(RivalAlone, CandidateNotAlone, FirstLimb),
    covers_t(CandidateThrough, RivalKey, Covers),
    escapes_t(RivalThrough, CandidateKey, Escapes),
    truth_and(CandidateNotAlone, RivalNotAlone, NeitherAlone),
    truth_and(NeitherAlone, Covers, Partial),
    truth_and(Partial, Escapes, SecondLimb),
    truth_or(FirstLimb, SecondLimb, Truth).

covers_t([], _, true).
covers_t([Duty|Duties], RivalKey, Truth) :-
    related_keys(Duty, Keys),
    memberd_t(RivalKey, Keys, Inside),
    covers_t(Duties, RivalKey, LaterTruth),
    truth_and(Inside, LaterTruth, Truth).

escapes_t([], _, false).
escapes_t([Duty|Duties], CandidateKey, Truth) :-
    related_keys(Duty, Keys),
    memberd_t(CandidateKey, Keys, Inside),
    truth_not(Inside, Outside),
    escapes_t(Duties, CandidateKey, LaterTruth),
    truth_or(Outside, LaterTruth, Truth).

truth_not(true, false).
truth_not(false, true).

truth_and(true, Truth, Truth).
truth_and(false, _, false).

truth_or(true, _, true).
truth_or(false, Truth, Truth).

ict_risk_framework_review_report_duties_required(Profile, Result, Citations) :-
    dora_rts_review_report_format_input_problems(Profile, Problems),
    required_after_check(Problems, Profile, Result, Citations).

required_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
required_after_check([], Profile, Result, Citations) :-
    gate_phase(Profile, Phase),
    required_after_gate(Phase, Profile, Result, Citations).

required_after_gate(decided(Result, Citations), _, Result, Citations).
required_after_gate(proceed, Profile, Result, Citations) :-
    duty_states(Profile, States),
    trigger_order(Triggers),
    open_absent_triggers(Profile, States, Triggers, Missing),
    required_from_missing(Missing, States, Result, Citations).

open_absent_triggers(_, _, [], []).
open_absent_triggers(Profile, States, [Trigger|Triggers], Keys) :-
    key_state(Profile, Trigger, State),
    findall(Duty, open_duty_on(States, Trigger, Duty), OpenDuties),
    open_absent_triggers(Profile, States, Triggers, LaterKeys),
    add_open_trigger(State, OpenDuties, Trigger, LaterKeys, Keys).

open_duty_on(States, Trigger, Duty) :-
    member(duty_state(Duty, _, Applicability, _), States),
    dif(Applicability, excluded),
    duty(Duty, _, Conditions, _),
    member(condition(Trigger, _), Conditions).

add_open_trigger(absent, [_|_], Trigger, Later, [Trigger|Later]).
add_open_trigger(absent, [], _, Later, Later).
add_open_trigger(State, _, _, Later, Later) :-
    dif(State, absent).

required_from_missing([Key|_], _, indeterminate([Key]), []) :-
    implements(eu_reg_2024_1774_art_27_2).
required_from_missing([], States, required(Duties), Citations) :-
    implements(eu_reg_2024_1774_art_27_2),
    applying_duties(States, Duties),
    duty_citations(Duties, Citations).

ict_risk_framework_review_report_duties_complete(Profile, Result, Citations) :-
    dora_rts_review_report_format_input_problems(Profile, Problems),
    complete_after_check(Problems, Profile, Result, Citations).

complete_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
complete_after_check([], Profile, Result, Citations) :-
    gate_phase(Profile, Phase),
    complete_after_gate(Phase, Profile, Result, Citations).

complete_after_gate(decided(Result, Citations), _, Result, Citations).
complete_after_gate(proceed, Profile, Result, Citations) :-
    duty_states(Profile, States),
    failing_duties(States, Failing),
    complete_from_failing(Failing, Profile, States, Result, Citations).

complete_from_failing([_|_], _, _, incomplete, Citations) :-
    implements(eu_reg_2024_1774_art_27_2),
    fixed_citations(Citations).
complete_from_failing([], Profile, States, Result, Citations) :-
    candidates(completeness, Profile, States, Candidates),
    unbehind_keys(completeness, Candidates, Missing),
    complete_from_missing(Missing, Profile, States, Result, Citations).

complete_from_missing([Key|_], _, _, indeterminate([Key]), []).
complete_from_missing([], Profile, States, Result, Citations) :-
    open_unsure_keys(States, Unsure),
    complete_from_unsure(Unsure, Profile, Result, Citations).

complete_from_unsure([Key|_], Profile, Result, []) :-
    referral_answer(Key, Profile, Result).
complete_from_unsure([], _, complete, Citations) :-
    implements(eu_reg_2024_1774_art_27_2),
    fixed_citations(Citations).

ict_risk_framework_review_report_duties_outstanding(Profile, Result, Citations) :-
    dora_rts_review_report_format_input_problems(Profile, Problems),
    outstanding_after_check(Problems, Profile, Result, Citations).

outstanding_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
outstanding_after_check([], Profile, Result, Citations) :-
    gate_phase(Profile, Phase),
    outstanding_after_gate(Phase, Profile, Result, Citations).

outstanding_after_gate(decided(Result, Citations), _, Result, Citations).
outstanding_after_gate(proceed, Profile, Result, Citations) :-
    duty_states(Profile, States),
    candidates(outstanding, Profile, States, Candidates),
    unbehind_keys(outstanding, Candidates, Missing),
    outstanding_from_missing(Missing, Profile, States, Result, Citations).

outstanding_from_missing([Key|_], _, _, indeterminate([Key]), []).
outstanding_from_missing([], Profile, States, Result, Citations) :-
    open_unsure_keys(States, Unsure),
    outstanding_from_unsure(Unsure, Profile, States, Result, Citations).

outstanding_from_unsure([Key|_], Profile, _, Result, []) :-
    referral_answer(Key, Profile, Result).
outstanding_from_unsure([], _, States, Result, Citations) :-
    failing_duties(States, Failing),
    outstanding_final(Failing, Result, Citations).

outstanding_final([], none_outstanding, Citations) :-
    implements(eu_reg_2024_1774_art_27_2),
    fixed_citations(Citations).
outstanding_final([Duty|Duties], outstanding([Duty|Duties]), Citations) :-
    implements(eu_reg_2024_1774_art_27_2),
    duty_citations([Duty|Duties], Citations).

decide_dora_rts_review_report_format(Profile, dora_rts_review_report_format_verdict(Result, Citations)) :-
    ict_risk_framework_review_report_duties_complete(Profile, Result, Citations).

dora_rts_review_report_format_status(Profile, Status) :-
    decide_dora_rts_review_report_format(Profile, dora_rts_review_report_format_verdict(Status, _Citations)).

dora_rts_review_report_format_checklist(Profile, Items) :-
    dora_rts_review_report_format_input_problems(Profile, Problems),
    checklist_after_check(Problems, Profile, Items).

checklist_after_check([Problem|Problems], _, [item(input, input_problems([Problem|Problems]), [])]).
checklist_after_check([], Profile, Items) :-
    gate_phase(Profile, Phase),
    checklist_after_gate(Phase, Profile, Items).

checklist_after_gate(decided(Result, Citations), _, [item(scope_and_request, Result, Citations)]).
checklist_after_gate(proceed, Profile, Items) :-
    duty_states(Profile, States),
    maplist(checklist_item, States, Items).

checklist_item(duty_state(Duty, Key, Applicability, KeyState), item(Duty, Status, Citations)) :-
    duty(Duty, Key, Conditions, Citations),
    item_status(Applicability, KeyState, Key, Conditions, Status).

item_status(excluded, _, _, _, inapplicable).
item_status(applies, true, _, _, met).
item_status(applies, false, Key, _, unmet(Key)).
item_status(applies, unsure, Key, _, unknown([Key])).
item_status(applies, absent, Key, _, unknown([Key])).
item_status(open, _, _, Conditions, unknown(TriggerKeys)) :-
    findall(Trigger, member(condition(Trigger, _), Conditions), TriggerKeys).

dora_rts_review_report_format_decision_resolvable(Profile) :-
    decide_dora_rts_review_report_format(Profile, _Verdict).

test_profile(Overrides, Profile) :-
    key_order(Keys),
    test_attributes(Keys, Overrides, Profile).

test_attributes([], _, []).
test_attributes([Key|Keys], Overrides, Attributes) :-
    test_value(Key, Overrides, Value),
    test_attributes(Keys, Overrides, LaterAttributes),
    add_test_attribute(Value, Key, LaterAttributes, Attributes).

add_test_attribute(absent, _, Later, Later).
add_test_attribute(Value, Key, Later, [attribute(Key, Value)|Later]) :-
    dif(Value, absent).

test_value(Key, Overrides, Value) :-
    findall(Override, member(Key - Override, Overrides), Found),
    override_or_base(Found, Key, Value).

override_or_base([Value|_], _, Value).
override_or_base([], Key, Value) :-
    base_value(Key, Value).

base_value(financial_entity_is_article_16_1_entity, false).
base_value(authority_requested_framework_review_report, true).
base_value(financial_entity_is_microenterprise, false).
base_value(review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions, false).
base_value(review_initiated_following_ict_related_incidents, false).
base_value(identified_weaknesses_not_subject_to_corrective_measures, false).
base_value(past_corrective_measures_proved_ineffective_or_created_unexpected_challenges, false).
base_value(Key, true) :-
    duty(_, Key, _, _).

test(full_report_is_complete) :-
    test_profile([], Profile),
    ict_risk_framework_review_report_duties_complete(Profile, complete, Citations),
    sort(Citations, [cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)]).
test(full_report_has_exactly_one_answer) :-
    test_profile([], Profile),
    findall(Result - Citations, ict_risk_framework_review_report_duties_complete(Profile, Result, Citations), Answers),
    length(Answers, 1).
test(full_report_none_outstanding) :-
    test_profile([], Profile),
    findall(Result, ict_risk_framework_review_report_duties_outstanding(Profile, Result, _), Results),
    Results == [none_outstanding].
test(required_lists_twenty_five_duties) :-
    test_profile([], Profile),
    findall(Result, ict_risk_framework_review_report_duties_required(Profile, Result, _), [required(Duties)]),
    length(Duties, 25),
    Duties = [report_in_searchable_electronic_format|_],
    last(Duties, report_uses_external_sources),
    member(report_uses_internal_audit_results, Duties).
test(microenterprise_drops_internal_audit) :-
    test_profile([financial_entity_is_microenterprise - true], Profile),
    ict_risk_framework_review_report_duties_required(Profile, required(Duties), Citations),
    length(Duties, 24),
    not_member(report_uses_internal_audit_results, Duties),
    not_member(cite(eu_reg_2024_1774_art_27_2_l_i), Citations).
test(gate_true_is_simplified_framework_entity) :-
    test_profile([financial_entity_is_article_16_1_entity - true], Profile),
    ict_risk_framework_review_report_duties_complete(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_absent_is_asked_first) :-
    test_profile([financial_entity_is_article_16_1_entity - absent, authority_requested_framework_review_report - absent], Profile),
    ict_risk_framework_review_report_duties_required(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(request_absent_is_asked_next) :-
    test_profile([authority_requested_framework_review_report - absent], Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, indeterminate([authority_requested_framework_review_report]), []).
test(request_false_is_not_requested) :-
    test_profile([authority_requested_framework_review_report - false], Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, framework_review_report_not_requested, []).
test(false_duty_is_incomplete) :-
    test_profile([review_report_describes_context - false], Profile),
    ict_risk_framework_review_report_duties_complete(Profile, incomplete, Citations),
    sort(Citations, [cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)]).
test(false_duty_is_outstanding) :-
    test_profile([review_report_describes_context - false], Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, outstanding([report_describes_context]), [cite(eu_reg_2024_1774_art_27_2_a_ii)]).
test(false_duty_decides_before_absent_key) :-
    test_profile([review_report_describes_context - false, review_report_states_conclusions - absent], Profile),
    ict_risk_framework_review_report_duties_complete(Profile, incomplete, _),
    ict_risk_framework_review_report_duties_outstanding(Profile, indeterminate([review_report_states_conclusions]), []).
test(unsure_judgement_is_referred) :-
    test_profile([review_report_states_conclusions - unsure], Profile),
    ict_risk_framework_review_report_duties_complete(Profile, needs_legal_review(open_textured(review_report_states_conclusions, cite(eu_reg_2024_1774_art_27_2_j)), [inputs_relied_on(Pairs)]), []),
    length(Pairs, 36),
    member(review_report_states_conclusions - unsure, Pairs).
test(absent_key_before_unsure_judgement) :-
    test_profile([review_report_states_conclusions - unsure, review_report_uses_external_sources - absent], Profile),
    ict_risk_framework_review_report_duties_complete(Profile, indeterminate([review_report_uses_external_sources]), []).
test(trigger_waits_for_applying_key_in_completeness) :-
    test_profile([financial_entity_is_microenterprise - absent, review_report_uses_internal_audit_results - absent, review_report_states_conclusions - absent], Profile),
    ict_risk_framework_review_report_duties_complete(Profile, indeterminate([review_report_states_conclusions]), []).
test(trigger_is_asked_first_in_outstanding) :-
    test_profile([financial_entity_is_microenterprise - absent, review_report_uses_internal_audit_results - absent, review_report_states_conclusions - absent], Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, indeterminate([financial_entity_is_microenterprise]), []).
test(trigger_with_false_key_decides_alone) :-
    test_profile([past_corrective_measures_proved_ineffective_or_created_unexpected_challenges - absent, review_report_describes_corrective_measure_improvements - false, review_report_states_conclusions - absent], Profile),
    ict_risk_framework_review_report_duties_complete(Profile, indeterminate([past_corrective_measures_proved_ineffective_or_created_unexpected_challenges]), []).
test(absent_trigger_with_true_key_is_complete) :-
    test_profile([financial_entity_is_microenterprise - absent], Profile),
    ict_risk_framework_review_report_duties_complete(Profile, complete, _),
    ict_risk_framework_review_report_duties_required(Profile, indeterminate([financial_entity_is_microenterprise]), []).
test(incident_initiation_adds_its_duty) :-
    test_profile([review_initiated_following_ict_related_incidents - true, review_report_lists_incidents_with_root_cause_analysis - false], Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, outstanding([report_lists_incidents_with_root_cause_analysis]), Citations),
    sort(Citations, [cite(eu_reg_2024_1774_art_27_2), cite(eu_reg_2024_1774_art_27_2_c)]).
test(failed_condition_ignores_duty_key) :-
    test_profile([review_report_lists_incidents_with_root_cause_analysis - false], Profile),
    ict_risk_framework_review_report_duties_complete(Profile, complete, _).
test(unknown_key_is_an_input_problem) :-
    ict_risk_framework_review_report_duties_complete([attribute(bogus, 1)], input_problems([unknown_key(bogus)]), []).
test(checklist_carries_citations) :-
    test_profile([review_report_describes_context - false], Profile),
    dora_rts_review_report_format_checklist(Profile, Items),
    member(item(report_describes_context, unmet(review_report_describes_context), [cite(eu_reg_2024_1774_art_27_2_a_ii)]), Items),
    member(item(report_references_initiating_instructions_or_conclusions, inapplicable, _), Items).
test(facade_verdict_matches_completeness) :-
    test_profile([], Profile),
    dora_rts_review_report_format_status(Profile, complete).

test(full_report_is_not_incomplete, fail) :-
    test_profile([], Profile),
    ict_risk_framework_review_report_duties_complete(Profile, incomplete, _).
test(gate_true_is_not_complete, fail) :-
    test_profile([financial_entity_is_article_16_1_entity - true], Profile),
    ict_risk_framework_review_report_duties_complete(Profile, complete, _).
test(unknown_key_is_not_complete, fail) :-
    ict_risk_framework_review_report_duties_complete([attribute(bogus, 1)], complete, _).
