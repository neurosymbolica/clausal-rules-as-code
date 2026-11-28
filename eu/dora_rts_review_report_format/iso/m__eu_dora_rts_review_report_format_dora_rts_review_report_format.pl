% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_review_report_format_dora_rts_review_report_format, [ict_risk_framework_review_report_duties_required/3, ict_risk_framework_review_report_duties_complete/3, ict_risk_framework_review_report_duties_outstanding/3, decide_dora_rts_review_report_format/2, dora_rts_review_report_format_status/2, dora_rts_review_report_format_checklist/2, dora_rts_review_report_format_decision_resolvable/1, dora_rts_review_report_format_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_keys_values/3]).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_rts_review_report_format_kernel, [dora_rts_review_report_format_input_problems/2]).
:- use_module(m__eu_dora_rts_review_report_format_citations, [implements/1]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).

dora_rts_review_report_format_status_values([complete, incomplete, simplified_framework_entity, framework_review_report_not_requested]).

fixed_citations([cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)]).

root_key_order([financial_entity_is_article_16_1_entity, authority_requested_framework_review_report, financial_entity_is_microenterprise, review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions, review_initiated_following_ict_related_incidents, identified_weaknesses_not_subject_to_corrective_measures, past_corrective_measures_proved_ineffective_or_created_unexpected_challenges, review_report_in_searchable_electronic_format, review_report_identifies_entity_and_group_structure, review_report_describes_context, review_report_summarises_changes_since_previous_report, review_report_gives_executive_summary, review_report_states_approval_date, review_report_describes_reason_for_review, review_report_references_initiating_instructions_or_conclusions, review_report_lists_incidents_with_root_cause_analysis, review_report_states_review_period_dates, review_report_indicates_responsible_function, review_report_describes_major_changes_and_improvements, review_report_analyses_impact_of_changes, review_report_summarises_findings_and_severity, review_report_summarises_remediation_measures, review_report_gives_measure_dates_and_progress, review_report_gives_measure_tools_and_functions, review_report_describes_resource_impact, review_report_informs_on_authority_information_process, review_report_explains_residual_risk_acceptance, review_report_informs_on_planned_developments, review_report_states_conclusions, review_report_lists_past_reviews, review_report_states_corrective_measure_implementation, review_report_describes_corrective_measure_improvements, review_report_uses_internal_audit_results, review_report_uses_compliance_assessments, review_report_uses_resilience_testing_results, review_report_uses_external_sources]).

trigger_roster([financial_entity_is_microenterprise, review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions, review_initiated_following_ict_related_incidents, identified_weaknesses_not_subject_to_corrective_measures, past_corrective_measures_proved_ineffective_or_created_unexpected_challenges]).

duty_roster([report_in_searchable_electronic_format, report_identifies_entity_and_group_structure, report_describes_context, report_summarises_changes_since_previous_report, report_gives_executive_summary, report_states_approval_date, report_describes_reason_for_review, report_references_initiating_instructions_or_conclusions, report_lists_incidents_with_root_cause_analysis, report_states_review_period_dates, report_indicates_responsible_function, report_describes_major_changes_and_improvements, report_analyses_impact_of_changes, report_summarises_findings_and_severity, report_summarises_remediation_measures, report_gives_measure_dates_and_progress, report_gives_measure_tools_and_functions, report_describes_resource_impact, report_informs_on_authority_information_process, report_explains_residual_risk_acceptance, report_informs_on_planned_developments, report_states_conclusions, report_lists_past_reviews, report_states_corrective_measure_implementation, report_describes_corrective_measure_improvements, report_uses_internal_audit_results, report_uses_compliance_assessments, report_uses_resilience_testing_results, report_uses_external_sources]).

duty(report_in_searchable_electronic_format, review_report_in_searchable_electronic_format, always, [cite(eu_reg_2024_1774_art_27_1)], cite(eu_reg_2024_1774_art_27_1)).
duty(report_identifies_entity_and_group_structure, review_report_identifies_entity_and_group_structure, always, [cite(eu_reg_2024_1774_art_27_2_a_i)], cite(eu_reg_2024_1774_art_27_2_a_i)).
duty(report_describes_context, review_report_describes_context, always, [cite(eu_reg_2024_1774_art_27_2_a_ii)], cite(eu_reg_2024_1774_art_27_2_a_ii)).
duty(report_summarises_changes_since_previous_report, review_report_summarises_changes_since_previous_report, always, [cite(eu_reg_2024_1774_art_27_2_a_iii)], cite(eu_reg_2024_1774_art_27_2_a_iii)).
duty(report_gives_executive_summary, review_report_gives_executive_summary, always, [cite(eu_reg_2024_1774_art_27_2_a_iv)], cite(eu_reg_2024_1774_art_27_2_a_iv)).
duty(report_states_approval_date, review_report_states_approval_date, always, [cite(eu_reg_2024_1774_art_27_2_b)], cite(eu_reg_2024_1774_art_27_2_b)).
duty(report_describes_reason_for_review, review_report_describes_reason_for_review, always, [cite(eu_reg_2024_1774_art_27_2_c)], cite(eu_reg_2024_1774_art_27_2_c)).
duty(report_references_initiating_instructions_or_conclusions, review_report_references_initiating_instructions_or_conclusions, condition(review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions, true), [cite(eu_reg_2024_1774_art_27_2_c), cite(eu_reg_2024_1774_art_27_2)], cite(eu_reg_2024_1774_art_27_2_c)).
duty(report_lists_incidents_with_root_cause_analysis, review_report_lists_incidents_with_root_cause_analysis, condition(review_initiated_following_ict_related_incidents, true), [cite(eu_reg_2024_1774_art_27_2_c), cite(eu_reg_2024_1774_art_27_2)], cite(eu_reg_2024_1774_art_27_2_c)).
duty(report_states_review_period_dates, review_report_states_review_period_dates, always, [cite(eu_reg_2024_1774_art_27_2_d)], cite(eu_reg_2024_1774_art_27_2_d)).
duty(report_indicates_responsible_function, review_report_indicates_responsible_function, always, [cite(eu_reg_2024_1774_art_27_2_e)], cite(eu_reg_2024_1774_art_27_2_e)).
duty(report_describes_major_changes_and_improvements, review_report_describes_major_changes_and_improvements, always, [cite(eu_reg_2024_1774_art_27_2_f)], cite(eu_reg_2024_1774_art_27_2_f)).
duty(report_analyses_impact_of_changes, review_report_analyses_impact_of_changes, always, [cite(eu_reg_2024_1774_art_27_2_f), cite(eu_reg_2024_1774_art_27_2)], cite(eu_reg_2024_1774_art_27_2_f)).
duty(report_summarises_findings_and_severity, review_report_summarises_findings_and_severity, always, [cite(eu_reg_2024_1774_art_27_2_g)], cite(eu_reg_2024_1774_art_27_2_g)).
duty(report_summarises_remediation_measures, review_report_summarises_remediation_measures, always, [cite(eu_reg_2024_1774_art_27_2_h_i)], cite(eu_reg_2024_1774_art_27_2_h_i)).
duty(report_gives_measure_dates_and_progress, review_report_gives_measure_dates_and_progress, always, [cite(eu_reg_2024_1774_art_27_2_h_ii)], cite(eu_reg_2024_1774_art_27_2_h_ii)).
duty(report_gives_measure_tools_and_functions, review_report_gives_measure_tools_and_functions, always, [cite(eu_reg_2024_1774_art_27_2_h_iii)], cite(eu_reg_2024_1774_art_27_2_h_iii)).
duty(report_describes_resource_impact, review_report_describes_resource_impact, always, [cite(eu_reg_2024_1774_art_27_2_h_iv)], cite(eu_reg_2024_1774_art_27_2_h_iv)).
duty(report_informs_on_authority_information_process, review_report_informs_on_authority_information_process, always, [cite(eu_reg_2024_1774_art_27_2_h_v)], cite(eu_reg_2024_1774_art_27_2_h_v)).
duty(report_explains_residual_risk_acceptance, review_report_explains_residual_risk_acceptance, condition(identified_weaknesses_not_subject_to_corrective_measures, true), [cite(eu_reg_2024_1774_art_27_2_h_vi)], cite(eu_reg_2024_1774_art_27_2_h_vi)).
duty(report_informs_on_planned_developments, review_report_informs_on_planned_developments, always, [cite(eu_reg_2024_1774_art_27_2_i)], cite(eu_reg_2024_1774_art_27_2_i)).
duty(report_states_conclusions, review_report_states_conclusions, always, [cite(eu_reg_2024_1774_art_27_2_j)], cite(eu_reg_2024_1774_art_27_2_j)).
duty(report_lists_past_reviews, review_report_lists_past_reviews, always, [cite(eu_reg_2024_1774_art_27_2_k_i)], cite(eu_reg_2024_1774_art_27_2_k_i)).
duty(report_states_corrective_measure_implementation, review_report_states_corrective_measure_implementation, always, [cite(eu_reg_2024_1774_art_27_2_k_ii)], cite(eu_reg_2024_1774_art_27_2_k_ii)).
duty(report_describes_corrective_measure_improvements, review_report_describes_corrective_measure_improvements, condition(past_corrective_measures_proved_ineffective_or_created_unexpected_challenges, true), [cite(eu_reg_2024_1774_art_27_2_k_iii)], cite(eu_reg_2024_1774_art_27_2_k_iii)).
duty(report_uses_internal_audit_results, review_report_uses_internal_audit_results, condition(financial_entity_is_microenterprise, false), [cite(eu_reg_2024_1774_art_27_2_l_i)], cite(eu_reg_2024_1774_art_27_2_l_i)).
duty(report_uses_compliance_assessments, review_report_uses_compliance_assessments, always, [cite(eu_reg_2024_1774_art_27_2_l_ii)], cite(eu_reg_2024_1774_art_27_2_l_ii)).
duty(report_uses_resilience_testing_results, review_report_uses_resilience_testing_results, always, [cite(eu_reg_2024_1774_art_27_2_l_iii)], cite(eu_reg_2024_1774_art_27_2_l_iii)).
duty(report_uses_external_sources, review_report_uses_external_sources, always, [cite(eu_reg_2024_1774_art_27_2_l_iv)], cite(eu_reg_2024_1774_art_27_2_l_iv)).

key_state(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).
key_state(Profile, ProfileKey, given(KeyValue)) :-
    profile_get(Profile, ProfileKey, KeyValue).

judgement_state(Profile, DutyKey, Judgement) :-
    key_state(Profile, DutyKey, KeyState),
    judgement_from(KeyState, Judgement).

judgement_from(absent, absent).
judgement_from(given(KeyValue), KeyValue).

route_of(Profile, Route) :-
    dora_rts_review_report_format_input_problems(Profile, Problems),
    route_from_problems(Problems, Profile, Route).

route_from_problems([Problem|Problems], _, problems([Problem|Problems])).
route_from_problems([], Profile, Route) :-
    key_state(Profile, financial_entity_is_article_16_1_entity, GateState),
    gate_route(GateState, Profile, Route).

gate_route(given(true), _, simplified) :-
    implements(eu_reg_2022_2554_art_16_1),
    implements(eu_reg_2024_1774_art_28_1).
gate_route(absent, _, gate_missing) :-
    implements(eu_reg_2022_2554_art_16_1).
gate_route(given(false), Profile, Route) :-
    implements(eu_reg_2022_2554_art_16_1),
    key_state(Profile, authority_requested_framework_review_report, RequestState),
    request_route(RequestState, Route).

request_route(absent, request_missing) :-
    implements(eu_reg_2022_2554_art_6_5).
request_route(given(false), not_requested) :-
    implements(eu_reg_2022_2554_art_6_5).
request_route(given(true), engaged) :-
    implements(eu_reg_2022_2554_art_6_5).

route_answer(problems(Problems), input_problems(Problems), []).
route_answer(simplified, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
route_answer(gate_missing, indeterminate([financial_entity_is_article_16_1_entity]), []).
route_answer(request_missing, indeterminate([authority_requested_framework_review_report]), []).
route_answer(not_requested, framework_review_report_not_requested, []).

condition_state(_, always, holds) :-
    implements(eu_reg_2024_1774_art_27_2).
condition_state(Profile, condition(Trigger, WantedValue), ConditionState) :-
    implements(eu_reg_2024_1774_art_27_2),
    trigger_condition_state(Trigger, Profile, WantedValue, ConditionState).

trigger_condition_state(financial_entity_is_microenterprise, Profile, WantedValue, ConditionState) :-
    implements(eu_reg_2024_1774_art_27_2_l_i),
    trigger_reading(Profile, financial_entity_is_microenterprise, WantedValue, ConditionState).
trigger_condition_state(review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions, Profile, WantedValue, ConditionState) :-
    implements(eu_reg_2024_1774_art_27_2),
    trigger_reading(Profile, review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions, WantedValue, ConditionState).
trigger_condition_state(review_initiated_following_ict_related_incidents, Profile, WantedValue, ConditionState) :-
    implements(eu_reg_2024_1774_art_27_2),
    trigger_reading(Profile, review_initiated_following_ict_related_incidents, WantedValue, ConditionState).
trigger_condition_state(identified_weaknesses_not_subject_to_corrective_measures, Profile, WantedValue, ConditionState) :-
    implements(eu_reg_2024_1774_art_27_2_h_vi),
    trigger_reading(Profile, identified_weaknesses_not_subject_to_corrective_measures, WantedValue, ConditionState).
trigger_condition_state(past_corrective_measures_proved_ineffective_or_created_unexpected_challenges, Profile, WantedValue, ConditionState) :-
    implements(eu_reg_2024_1774_art_27_2_k_iii),
    trigger_reading(Profile, past_corrective_measures_proved_ineffective_or_created_unexpected_challenges, WantedValue, ConditionState).

trigger_reading(Profile, Trigger, WantedValue, ConditionState) :-
    key_state(Profile, Trigger, KeyState),
    condition_from(KeyState, WantedValue, ConditionState).

condition_from(absent, _, open).
condition_from(given(KeyValue), KeyValue, holds).
condition_from(given(KeyValue), WantedValue, fails) :-
    dif(KeyValue, WantedValue).

duty_views(Profile, Views) :-
    duty_roster(Roster),
    maplist(duty_view(Profile), Roster, Views).

duty_view(Profile, DutyAtom, view(DutyAtom, DutyKey, Condition, ConditionState, Judgement, DutyCitations, Referral)) :-
    implements(eu_reg_2024_1774_art_27_2),
    duty(DutyAtom, DutyKey, Condition, DutyCitations, Referral),
    condition_state(Profile, Condition, ConditionState),
    judgement_state(Profile, DutyKey, Judgement).

failing_duties(Views, Failing) :-
    findall(DutyAtom - DutyCitations, member(view(DutyAtom, _, _, holds, false, DutyCitations, _), Views), Failing).

unsure_duty_keys(Views, Unsure) :-
    findall(DutyKey - Referral, member(view(_, DutyKey, _, holds, unsure, _, Referral), Views), Unsure).

classified_keys(Views, Classified) :-
    trigger_roster(Triggers),
    maplist(trigger_class(Views), Triggers, TriggerPairs),
    maplist(duty_key_class, Views, DutyPairs),
    append(TriggerPairs, DutyPairs, Classified).

trigger_class(Views, Trigger, Trigger - Class) :-
    implements(eu_reg_2024_1774_art_27_2),
    member(view(_, _, condition(Trigger, _), ConditionState, Judgement, _, _), Views),
    trigger_class_from(ConditionState, Judgement, Class).

trigger_class_from(open, absent, plain).
trigger_class_from(open, unsure, plain).
trigger_class_from(open, false, alone).
trigger_class_from(open, true, none).
trigger_class_from(holds, _, none).
trigger_class_from(fails, _, none).

duty_key_class(view(_, DutyKey, _, ConditionState, Judgement, _, _), DutyKey - Class) :-
    implements(eu_reg_2024_1774_art_27_2),
    duty_key_class_from(Judgement, ConditionState, Class).

duty_key_class_from(absent, holds, alone).
duty_key_class_from(absent, open, plain).
duty_key_class_from(absent, fails, none).
duty_key_class_from(true, _, none).
duty_key_class_from(false, _, none).
duty_key_class_from(unsure, _, none).

keys_of_class(Classified, Class, KeyList) :-
    findall(ProfileKey, member(ProfileKey - Class, Classified), KeyList).

candidate_keys(Classified, KeyList) :-
    findall(ProfileKey, (member(ProfileKey - Class, Classified), candidate_class(Class)), KeyList).

candidate_class(alone).
candidate_class(plain).

relied_pairs(Profile, Pairs) :-
    root_key_order(KeyList),
    findall(ProfileKey - KeyValue, (member(ProfileKey, KeyList), profile_get(Profile, ProfileKey, KeyValue)), Pairs).

citation_union(CitationLists, Citations) :-
    append(CitationLists, Flattened),
    sort(Flattened, Citations).

ict_risk_framework_review_report_duties_required(Profile, Result, Citations) :-
    route_of(Profile, Route),
    required_answer(Route, Profile, Result, Citations).

required_answer(engaged, Profile, Result, Citations) :-
    trigger_roster(Triggers),
    findall(Trigger, (member(Trigger, Triggers), profile_lacks(Profile, Trigger)), AbsentTriggers),
    required_by_triggers(AbsentTriggers, Profile, Result, Citations).
required_answer(Route, _, Result, Citations) :-
    route_answer(Route, Result, Citations).

required_by_triggers([FirstKey|_], _, indeterminate([FirstKey]), []).
required_by_triggers([], Profile, required(Duties), Citations) :-
    implements(eu_reg_2024_1774_art_27_2),
    duty_roster(Roster),
    findall(DutyAtom - DutyCitations, (member(DutyAtom, Roster), duty(DutyAtom, _, Condition, DutyCitations, _), condition_state(Profile, Condition, holds)), Pairs),
    pairs_keys_values(Pairs, Duties, CitationLists),
    citation_union(CitationLists, Citations).

ict_risk_framework_review_report_duties_complete(Profile, Result, Citations) :-
    route_of(Profile, Route),
    complete_answer(Route, Profile, Result, Citations).

complete_answer(engaged, Profile, Result, Citations) :-
    duty_views(Profile, Views),
    failing_duties(Views, Failing),
    complete_by_failures(Failing, Profile, Views, Result, Citations).
complete_answer(Route, _, Result, Citations) :-
    route_answer(Route, Result, Citations).

complete_by_failures([_|_], _, _, incomplete, Fixed) :-
    implements(eu_reg_2024_1774_art_27_2),
    fixed_citations(Fixed).
complete_by_failures([], Profile, Views, Result, Citations) :-
    implements(eu_reg_2024_1774_art_27_2),
    classified_keys(Views, Classified),
    keys_of_class(Classified, alone, Alone),
    keys_of_class(Classified, plain, Plain),
    complete_by_candidates(Alone, Plain, Profile, Views, Result, Citations).

complete_by_candidates([FirstKey|_], _, _, _, indeterminate([FirstKey]), []).
complete_by_candidates([], [FirstKey|_], _, _, indeterminate([FirstKey]), []).
complete_by_candidates([], [], Profile, Views, Result, Citations) :-
    unsure_duty_keys(Views, Unsure),
    refer_or_complete(Unsure, Profile, Result, Citations).

refer_or_complete([DutyKey - Referral|_], Profile, needs_legal_review(open_textured(DutyKey, Referral), [inputs_relied_on(Pairs)]), []) :-
    implements(eu_reg_2024_1774_art_27_2),
    relied_pairs(Profile, Pairs).
refer_or_complete([], _, complete, Fixed) :-
    implements(eu_reg_2024_1774_art_27_2),
    fixed_citations(Fixed).

ict_risk_framework_review_report_duties_outstanding(Profile, Result, Citations) :-
    route_of(Profile, Route),
    outstanding_answer(Route, Profile, Result, Citations).

outstanding_answer(engaged, Profile, Result, Citations) :-
    duty_views(Profile, Views),
    classified_keys(Views, Classified),
    candidate_keys(Classified, Candidates),
    outstanding_by_candidates(Candidates, Profile, Views, Result, Citations).
outstanding_answer(Route, _, Result, Citations) :-
    route_answer(Route, Result, Citations).

outstanding_by_candidates([FirstKey|_], _, _, indeterminate([FirstKey]), []).
outstanding_by_candidates([], Profile, Views, Result, Citations) :-
    unsure_duty_keys(Views, Unsure),
    refer_or_list(Unsure, Profile, Views, Result, Citations).

refer_or_list([DutyKey - Referral|_], Profile, _, needs_legal_review(open_textured(DutyKey, Referral), [inputs_relied_on(Pairs)]), []) :-
    implements(eu_reg_2024_1774_art_27_2),
    relied_pairs(Profile, Pairs).
refer_or_list([], _, Views, Result, Citations) :-
    failing_duties(Views, Failing),
    outstanding_from(Failing, Result, Citations).

outstanding_from([], none_outstanding, Fixed) :-
    implements(eu_reg_2024_1774_art_27_2),
    fixed_citations(Fixed).
outstanding_from([FirstFailing|Failing], outstanding(Duties), Citations) :-
    implements(eu_reg_2024_1774_art_27_2),
    pairs_keys_values([FirstFailing|Failing], Duties, CitationLists),
    citation_union(CitationLists, Citations).

decide_dora_rts_review_report_format(Profile, dora_rts_review_report_format_verdict(Status, Citations)) :-
    ict_risk_framework_review_report_duties_complete(Profile, Status, Citations).

dora_rts_review_report_format_status(Profile, Status) :-
    decide_dora_rts_review_report_format(Profile, dora_rts_review_report_format_verdict(Status, _Citations)).

dora_rts_review_report_format_checklist(Profile, Items) :-
    route_of(Profile, Route),
    checklist_by_route(Route, Profile, Items).

checklist_by_route(engaged, Profile, Items) :-
    duty_views(Profile, Views),
    maplist(duty_item, Views, Items).
checklist_by_route(Route, _, [item(article_27_applicability, Result, Citations)]) :-
    route_answer(Route, Result, Citations).

duty_item(view(DutyAtom, DutyKey, Condition, ConditionState, Judgement, DutyCitations, _), item(DutyAtom, Status, DutyCitations)) :-
    item_status(ConditionState, Judgement, DutyKey, Condition, Status).

item_status(fails, _, _, _, inapplicable).
item_status(holds, true, _, _, met).
item_status(holds, false, DutyKey, _, unmet(DutyKey)).
item_status(holds, unsure, DutyKey, _, unknown([DutyKey])).
item_status(holds, absent, DutyKey, _, unknown([DutyKey])).
item_status(open, true, _, _, met).
item_status(open, false, _, condition(Trigger, _), unknown([Trigger])).
item_status(open, unsure, _, condition(Trigger, _), unknown([Trigger])).
item_status(open, absent, _, condition(Trigger, _), unknown([Trigger])).

dora_rts_review_report_format_decision_resolvable(Profile) :-
    decide_dora_rts_review_report_format(Profile, _Verdict).

fixture_values([financial_entity_is_article_16_1_entity - false, authority_requested_framework_review_report - true, financial_entity_is_microenterprise - false, review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions - true, review_initiated_following_ict_related_incidents - true, identified_weaknesses_not_subject_to_corrective_measures - true, past_corrective_measures_proved_ineffective_or_created_unexpected_challenges - true, review_report_in_searchable_electronic_format - true, review_report_identifies_entity_and_group_structure - true, review_report_describes_context - true, review_report_summarises_changes_since_previous_report - true, review_report_gives_executive_summary - true, review_report_states_approval_date - true, review_report_describes_reason_for_review - true, review_report_references_initiating_instructions_or_conclusions - true, review_report_lists_incidents_with_root_cause_analysis - true, review_report_states_review_period_dates - true, review_report_indicates_responsible_function - true, review_report_describes_major_changes_and_improvements - true, review_report_analyses_impact_of_changes - true, review_report_summarises_findings_and_severity - true, review_report_summarises_remediation_measures - true, review_report_gives_measure_dates_and_progress - true, review_report_gives_measure_tools_and_functions - true, review_report_describes_resource_impact - true, review_report_informs_on_authority_information_process - true, review_report_explains_residual_risk_acceptance - true, review_report_informs_on_planned_developments - true, review_report_states_conclusions - true, review_report_lists_past_reviews - true, review_report_states_corrective_measure_implementation - true, review_report_describes_corrective_measure_improvements - true, review_report_uses_internal_audit_results - true, review_report_uses_compliance_assessments - true, review_report_uses_resilience_testing_results - true, review_report_uses_external_sources - true]).

fixture_profile(Overrides, Profile) :-
    fixture_values(Pairs),
    maplist(fixture_attribute(Overrides), Pairs, Profile).

fixture_attribute(Overrides, ProfileKey - Default, attribute(ProfileKey, KeyValue)) :-
    override_value(Overrides, ProfileKey, Default, KeyValue).

override_value([], _, Default, Default).
override_value([ProfileKey - KeyValue|_], ProfileKey, _, KeyValue).
override_value([Other - _|Remaining], ProfileKey, Default, KeyValue) :-
    dif(Other, ProfileKey),
    override_value(Remaining, ProfileKey, Default, KeyValue).

test(full_report_is_complete_once) :-
    fixture_profile([], Profile),
    findall(Result - Citations, ict_risk_framework_review_report_duties_complete(Profile, Result, Citations), Answers),
    Answers == [complete - [cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)]].
test(full_report_requires_every_duty) :-
    fixture_profile([], Profile),
    findall(Result, ict_risk_framework_review_report_duties_required(Profile, Result, _), Answers),
    Answers = [required(Duties)],
    length(Duties, 29),
    duty_roster(Roster),
    Duties == Roster.
test(full_report_has_none_outstanding) :-
    fixture_profile([], Profile),
    findall(Result, ict_risk_framework_review_report_duties_outstanding(Profile, Result, _), Answers),
    Answers == [none_outstanding].
test(microenterprise_has_twenty_eight_duties) :-
    fixture_profile([financial_entity_is_microenterprise - true], Profile),
    ict_risk_framework_review_report_duties_required(Profile, required(Duties), _),
    length(Duties, 28).
test(gate_true_is_simplified_framework_entity) :-
    fixture_profile([financial_entity_is_article_16_1_entity - true], Profile),
    findall(Result - Citations, ict_risk_framework_review_report_duties_complete(Profile, Result, Citations), Answers),
    Answers == [simplified_framework_entity - [cite(eu_reg_2022_2554_art_16_1)]].
test(gate_absent_is_asked_first) :-
    ict_risk_framework_review_report_duties_outstanding([], Result, Citations),
    Result == indeterminate([financial_entity_is_article_16_1_entity]),
    Citations == [].
test(request_false_is_not_requested) :-
    fixture_profile([authority_requested_framework_review_report - false], Profile),
    ict_risk_framework_review_report_duties_required(Profile, framework_review_report_not_requested, []).
test(bare_engaged_profile_asks_format_key_for_completeness) :-
    Profile = [attribute(financial_entity_is_article_16_1_entity, false), attribute(authority_requested_framework_review_report, true)],
    ict_risk_framework_review_report_duties_complete(Profile, Result, []),
    Result == indeterminate([review_report_in_searchable_electronic_format]).
test(bare_engaged_profile_asks_microenterprise_for_list) :-
    Profile = [attribute(financial_entity_is_article_16_1_entity, false), attribute(authority_requested_framework_review_report, true)],
    ict_risk_framework_review_report_duties_outstanding(Profile, Result, []),
    Result == indeterminate([financial_entity_is_microenterprise]),
    ict_risk_framework_review_report_duties_required(Profile, RequiredResult, []),
    RequiredResult == indeterminate([financial_entity_is_microenterprise]).
test(trigger_with_false_duty_key_decides_alone) :-
    Profile = [attribute(financial_entity_is_article_16_1_entity, false), attribute(authority_requested_framework_review_report, true), attribute(review_report_explains_residual_risk_acceptance, false)],
    ict_risk_framework_review_report_duties_complete(Profile, Result, []),
    Result == indeterminate([identified_weaknesses_not_subject_to_corrective_measures]).
test(false_duty_is_incomplete_whatever_is_absent) :-
    Profile = [attribute(financial_entity_is_article_16_1_entity, false), attribute(authority_requested_framework_review_report, true), attribute(review_report_states_conclusions, false)],
    ict_risk_framework_review_report_duties_complete(Profile, incomplete, Citations),
    Citations == [cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)].
test(failing_condition_makes_duty_key_irrelevant) :-
    fixture_profile([identified_weaknesses_not_subject_to_corrective_measures - false, review_report_explains_residual_risk_acceptance - false], Profile),
    ict_risk_framework_review_report_duties_complete(Profile, complete, _).
test(unsure_judgement_is_referred) :-
    fixture_profile([review_report_describes_context - unsure], Profile),
    ict_risk_framework_review_report_duties_complete(Profile, Result, []),
    Result = needs_legal_review(open_textured(review_report_describes_context, cite(eu_reg_2024_1774_art_27_2_a_ii)), [inputs_relied_on(Pairs)]),
    length(Pairs, 36).
test(outstanding_lists_failing_duties_in_order) :-
    fixture_profile([review_report_uses_external_sources - false, review_report_states_conclusions - false], Profile),
    findall(Result - Citations, ict_risk_framework_review_report_duties_outstanding(Profile, Result, Citations), Answers),
    Answers = [outstanding(Duties) - Cited],
    Duties == [report_states_conclusions, report_uses_external_sources],
    clausal_msort(Cited, Sorted),
    Sorted == [cite(eu_reg_2024_1774_art_27_2_j), cite(eu_reg_2024_1774_art_27_2_l_iv)].
test(unknown_key_is_an_input_problem) :-
    ict_risk_framework_review_report_duties_complete([attribute(colour, blue)], Result, Citations),
    Result == input_problems([unknown_key(colour)]),
    Citations == [].
test(checklist_marks_unmet_duty) :-
    fixture_profile([review_report_states_conclusions - false], Profile),
    dora_rts_review_report_format_checklist(Profile, Items),
    member(item(report_states_conclusions, unmet(review_report_states_conclusions), _), Items).
test(facade_verdict_matches_completeness) :-
    fixture_profile([], Profile),
    decide_dora_rts_review_report_format(Profile, dora_rts_review_report_format_verdict(complete, _)).

test(microenterprise_report_omits_internal_audit, fail) :-
    fixture_profile([financial_entity_is_microenterprise - true], Profile),
    ict_risk_framework_review_report_duties_required(Profile, required(Duties), _),
    member(report_uses_internal_audit_results, Duties).
