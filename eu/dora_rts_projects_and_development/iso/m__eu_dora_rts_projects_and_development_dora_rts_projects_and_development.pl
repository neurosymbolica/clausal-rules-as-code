% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_projects_and_development_dora_rts_projects_and_development, [ict_project_and_systems_development_duties_required/3, ict_project_and_systems_development_duties_complete/3, ict_project_and_systems_development_duties_outstanding/3, decide_dora_rts_projects_and_development/2, dora_rts_projects_and_development_status/2, dora_rts_projects_and_development_checklist/2, dora_rts_projects_and_development_decision_resolvable/1, dora_rts_projects_and_development_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__eu_dora_rts_projects_and_development_kernel, [dora_rts_projects_and_development_input_problems/2]).
:- use_module(m__eu_dora_rts_projects_and_development_citations, [implements/1]).

dora_rts_projects_and_development_status_values([complete, incomplete, simplified_framework_entity, indeterminate, needs_legal_review, input_problems]).

duty(ict_project_management_policy, ict_project_management_policy_developed_documented_and_implemented, always, [cite(eu_reg_2024_1774_art_15_1)], [cite(eu_reg_2024_1774_art_15_1)], cite(eu_reg_2024_1774_art_15_1)).
duty(elements_for_effective_project_management, project_policy_specifies_elements_for_effective_management_of_ict_projects, always, [cite(eu_reg_2024_1774_art_15_2)], [cite(eu_reg_2024_1774_art_15_2)], cite(eu_reg_2024_1774_art_15_2)).
duty(ict_project_objectives, project_policy_contains_ict_project_objectives, always, [cite(eu_reg_2024_1774_art_15_3_a)], [cite(eu_reg_2024_1774_art_15_3)], cite(eu_reg_2024_1774_art_15_3_a)).
duty(ict_project_governance, project_policy_contains_ict_project_governance_with_roles_and_responsibilities, always, [cite(eu_reg_2024_1774_art_15_3_b)], [cite(eu_reg_2024_1774_art_15_3)], cite(eu_reg_2024_1774_art_15_3_b)).
duty(ict_project_planning, project_policy_contains_ict_project_planning_timeframe_and_steps, always, [cite(eu_reg_2024_1774_art_15_3_c)], [cite(eu_reg_2024_1774_art_15_3)], cite(eu_reg_2024_1774_art_15_3_c)).
duty(ict_project_risk_assessment, project_policy_contains_ict_project_risk_assessment, always, [cite(eu_reg_2024_1774_art_15_3_d)], [cite(eu_reg_2024_1774_art_15_3)], cite(eu_reg_2024_1774_art_15_3_d)).
duty(relevant_milestones, project_policy_contains_relevant_milestones, always, [cite(eu_reg_2024_1774_art_15_3_e)], [cite(eu_reg_2024_1774_art_15_3)], cite(eu_reg_2024_1774_art_15_3_e)).
duty(change_management_requirements, project_policy_contains_change_management_requirements, always, [cite(eu_reg_2024_1774_art_15_3_f)], [cite(eu_reg_2024_1774_art_15_3)], cite(eu_reg_2024_1774_art_15_3_f)).
duty(testing_and_approval_of_requirements, project_policy_contains_testing_of_all_requirements_and_approval_process, always, [cite(eu_reg_2024_1774_art_15_3_g)], [cite(eu_reg_2024_1774_art_15_3)], cite(eu_reg_2024_1774_art_15_3_g)).
duty(business_information_and_expertise, project_policy_ensures_information_and_expertise_from_impacted_business_areas, always, [cite(eu_reg_2024_1774_art_15_4)], [cite(eu_reg_2024_1774_art_15_4)], cite(eu_reg_2024_1774_art_15_4)).
duty(reporting_of_projects_to_management_body, project_policy_provides_reporting_of_projects_to_management_body, always, [cite(eu_reg_2024_1774_art_15_5)], [cite(eu_reg_2024_1774_art_15_5)], cite(eu_reg_2024_1774_art_15_5)).
duty(individual_or_aggregated_reporting, project_reporting_individual_or_aggregated_by_importance_and_size, always, [cite(eu_reg_2024_1774_art_15_5_a)], [cite(eu_reg_2024_1774_art_15_5)], cite(eu_reg_2024_1774_art_15_5_a)).
duty(periodic_and_event_driven_reporting, project_reporting_periodic_and_event_driven_where_necessary, always, [cite(eu_reg_2024_1774_art_15_5_b)], [cite(eu_reg_2024_1774_art_15_5)], cite(eu_reg_2024_1774_art_15_5_b)).
duty(acquisition_development_and_maintenance_policy, ict_systems_acquisition_development_and_maintenance_policy_developed_documented_and_implemented, always, [cite(eu_reg_2024_1774_art_16_1)], [cite(eu_reg_2024_1774_art_16_1)], cite(eu_reg_2024_1774_art_16_1)).
duty(security_practices_and_methodologies, acquisition_policy_identifies_security_practices_and_methodologies, always, [cite(eu_reg_2024_1774_art_16_1_a)], [cite(eu_reg_2024_1774_art_16_1)], cite(eu_reg_2024_1774_art_16_1_a)).
duty(identification_of_technical_specifications, acquisition_policy_requires_identification_of_technical_specifications, always, [cite(eu_reg_2024_1774_art_16_1_b_i)], [cite(eu_reg_2024_1774_art_16_1)], cite(eu_reg_2024_1774_art_16_1_b_i)).
duty(identification_and_approval_of_security_requirements, acquisition_policy_requires_identification_and_approval_of_ict_security_requirements, always, [cite(eu_reg_2024_1774_art_16_1_b_ii)], [cite(eu_reg_2024_1774_art_16_1)], cite(eu_reg_2024_1774_art_16_1_b_ii)).
duty(measures_against_alteration_and_manipulation, acquisition_policy_specifies_measures_against_alteration_and_manipulation, always, [cite(eu_reg_2024_1774_art_16_1_c)], [cite(eu_reg_2024_1774_art_16_1)], cite(eu_reg_2024_1774_art_16_1_c)).
duty(testing_and_approval_procedure, ict_systems_testing_and_approval_procedure_developed_documented_and_implemented, always, [cite(eu_reg_2024_1774_art_16_2)], [cite(eu_reg_2024_1774_art_16_2)], cite(eu_reg_2024_1774_art_16_2)).
duty(commensurate_testing_verifying_adequacy, testing_commensurate_to_criticality_and_designed_to_verify_adequacy, always, [cite(eu_reg_2024_1774_art_16_2)], [cite(eu_reg_2024_1774_art_16_2)], cite(eu_reg_2024_1774_art_16_2)).
duty(central_counterparty_parties_in_testing, central_counterparty_involves_listed_parties_in_testing, condition(dora_entity_type, central_counterparty), [cite(eu_reg_2024_1774_art_16_2)], [cite(eu_reg_2024_1774_art_16_2)], cite(eu_reg_2024_1774_art_16_2)).
duty(central_securities_depository_parties_in_testing, central_securities_depository_involves_listed_parties_in_testing, condition(dora_entity_type, central_securities_depository), [cite(eu_reg_2024_1774_art_16_2)], [cite(eu_reg_2024_1774_art_16_2)], cite(eu_reg_2024_1774_art_16_2)).
duty(static_and_dynamic_source_code_reviews, procedure_contains_static_and_dynamic_source_code_reviews, always, [cite(eu_reg_2024_1774_art_16_3)], [cite(eu_reg_2024_1774_art_16_3)], cite(eu_reg_2024_1774_art_16_3)).
duty(security_testing_of_internet_exposed_systems, procedure_contains_security_testing_of_internet_exposed_systems, always, [cite(eu_reg_2024_1774_art_16_3)], [cite(eu_reg_2024_1774_art_16_3)], cite(eu_reg_2024_1774_art_16_3)).
duty(analysis_of_source_code_vulnerabilities, source_code_vulnerabilities_and_anomalies_identified_and_analysed, always, [cite(eu_reg_2024_1774_art_16_3_a)], [cite(eu_reg_2024_1774_art_16_3)], cite(eu_reg_2024_1774_art_16_3_a)).
duty(action_plan_for_vulnerabilities, action_plan_adopted_for_source_code_vulnerabilities_and_anomalies, always, [cite(eu_reg_2024_1774_art_16_3_b)], [cite(eu_reg_2024_1774_art_16_3)], cite(eu_reg_2024_1774_art_16_3_b)).
duty(monitoring_of_action_plan, implementation_of_action_plan_monitored, always, [cite(eu_reg_2024_1774_art_16_3_c)], [cite(eu_reg_2024_1774_art_16_3)], cite(eu_reg_2024_1774_art_16_3_c)).
duty(security_testing_of_software_packages, procedure_contains_security_testing_of_software_packages_by_integration_phase, always, [cite(eu_reg_2024_1774_art_16_4)], [cite(eu_reg_2024_1774_art_16_4)], cite(eu_reg_2024_1774_art_16_4)).
duty(only_masked_data_in_non_production, non_production_environments_store_only_anonymised_pseudonymised_or_randomised_data, always, [cite(eu_reg_2024_1774_art_16_5_a), cite(eu_reg_2024_1774_art_16_6)], [cite(eu_reg_2024_1774_art_16_5), cite(eu_reg_2024_1774_art_16_6)], cite(eu_reg_2024_1774_art_16_5_a)).
duty(protection_of_data_in_non_production, integrity_and_confidentiality_of_non_production_data_protected, always, [cite(eu_reg_2024_1774_art_16_5_b)], [cite(eu_reg_2024_1774_art_16_5)], cite(eu_reg_2024_1774_art_16_5_b)).
duty(source_code_integrity_controls, procedure_contains_controls_protecting_source_code_integrity, always, [cite(eu_reg_2024_1774_art_16_7)], [cite(eu_reg_2024_1774_art_16_7)], cite(eu_reg_2024_1774_art_16_7)).
duty(analysis_of_third_party_and_open_source_code, proprietary_and_third_party_source_code_analysed_and_tested_before_deployment, always, [cite(eu_reg_2024_1774_art_16_8)], [cite(eu_reg_2024_1774_art_16_8)], cite(eu_reg_2024_1774_art_16_8)).
duty(user_developed_systems_covered, paragraphs_1_to_8_applied_to_systems_outside_ict_function, condition(has_ict_systems_developed_or_managed_outside_ict_function, true), [cite(eu_reg_2024_1774_art_16_9)], [cite(eu_reg_2024_1774_art_16_9)], cite(eu_reg_2024_1774_art_16_9)).

fixed_citations([cite(eu_reg_2024_1774_art_15_1), cite(eu_reg_2024_1774_art_15_2), cite(eu_reg_2024_1774_art_15_3), cite(eu_reg_2024_1774_art_15_4), cite(eu_reg_2024_1774_art_15_5), cite(eu_reg_2024_1774_art_16_1), cite(eu_reg_2024_1774_art_16_2), cite(eu_reg_2024_1774_art_16_3), cite(eu_reg_2024_1774_art_16_4), cite(eu_reg_2024_1774_art_16_5), cite(eu_reg_2024_1774_art_16_6), cite(eu_reg_2024_1774_art_16_7), cite(eu_reg_2024_1774_art_16_8), cite(eu_reg_2024_1774_art_16_9)]).

condition_key(dora_entity_type).
condition_key(has_ict_systems_developed_or_managed_outside_ict_function).

key_state(Profile, Key, present(Value)) :-
    profile_get(Profile, Key, Value).
key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).

root_keys(Keys) :-
    findall(DutyKey, duty(_, DutyKey, _, _, _, _), DutyKeys),
    append([financial_entity_is_article_16_1_entity, dora_entity_type, has_ict_systems_developed_or_managed_outside_ict_function], DutyKeys, Keys).

present_pairs(Profile, Pairs) :-
    root_keys(Keys),
    findall(Key - Value, (member(Key, Keys), profile_get(Profile, Key, Value)), Pairs).

condition_status(_, always, holds) :-
    implements(eu_reg_2024_1774_art_15_1),
    implements(eu_reg_2022_2554_art_4_1),
    implements(eu_reg_2024_1774_art_1).
condition_status(Profile, condition(dora_entity_type, Value), Status) :-
    implements(eu_reg_2024_1774_art_16_2),
    key_state(Profile, dora_entity_type, State),
    state_condition_status(State, Value, Status).
condition_status(Profile, condition(has_ict_systems_developed_or_managed_outside_ict_function, Value), Status) :-
    implements(eu_reg_2024_1774_art_16_9),
    key_state(Profile, has_ict_systems_developed_or_managed_outside_ict_function, State),
    state_condition_status(State, Value, Status).

state_condition_status(absent, _, open).
state_condition_status(present(Given), Value, holds) :-
    Given == Value.
state_condition_status(present(Given), Value, fails) :-
    Given \== Value.

duty_assessment(Profile, duty_assessment(Duty, Key, Condition, ConditionStatus, KeyState)) :-
    implements(eu_reg_2024_1774_art_15_1),
    duty(Duty, Key, Condition, _, _, _),
    condition_status(Profile, Condition, ConditionStatus),
    key_state(Profile, Key, KeyState).

duty_assessments(Profile, Assessments) :-
    findall(Assessment, duty_assessment(Profile, Assessment), Assessments).

open_condition(holds).
open_condition(open).

not_true_state(present(false)).
not_true_state(present(unsure)).
not_true_state(absent).

failing_duties(Assessments, Duties) :-
    implements(eu_reg_2024_1774_art_15_1),
    findall(Duty, member(duty_assessment(Duty, _, _, holds, present(false)), Assessments), Duties).

applying_duties(Assessments, Duties) :-
    findall(Duty, member(duty_assessment(Duty, _, _, holds, _), Assessments), Duties).

open_not_true_duties(Assessments, Duties) :-
    findall(Duty, (member(duty_assessment(Duty, _, _, ConditionStatus, State), Assessments), open_condition(ConditionStatus), not_true_state(State)), Duties).

candidate_entries(Profile, Assessments, Entries) :-
    findall(Entry, condition_key_entry(Profile, Assessments, Entry), ConditionEntries),
    findall(Key - Alone, duty_key_entry(Assessments, Key, Alone), DutyEntries),
    append(ConditionEntries, DutyEntries, Entries).

condition_key_entry(Profile, Assessments, Key - Alone) :-
    condition_key(Key),
    key_state(Profile, Key, absent),
    findall(State, (member(duty_assessment(_, _, condition(Key, _), _, State), Assessments), not_true_state(State)), NotTrueStates),
    findall(false, member(duty_assessment(_, _, condition(Key, _), _, present(false)), Assessments), FalseStates),
    condition_key_alone(NotTrueStates, FalseStates, Alone).

condition_key_alone([_|_], [], false).
condition_key_alone([_|_], [_|_], true).

duty_key_entry(Assessments, Key, Alone) :-
    member(duty_assessment(_, Key, _, ConditionStatus, absent), Assessments),
    condition_alone(ConditionStatus, Alone).

condition_alone(holds, true).
condition_alone(open, false).

named_key(Entries, Key) :-
    findall(AloneKey, member(AloneKey - true, Entries), AloneKeys),
    pick_named(AloneKeys, Entries, Key).

pick_named([Key|_], _, Key).
pick_named([], [Key - _|_], Key).

unsure_entries(Assessments, Entries) :-
    findall(Key - Referral, (member(duty_assessment(Duty, Key, _, ConditionStatus, present(unsure)), Assessments), open_condition(ConditionStatus), duty(Duty, _, _, _, _, Referral)), Entries).

ict_project_and_systems_development_duties_required(Profile, Result, Citations) :-
    query_answer(required, Profile, Result, Citations).

ict_project_and_systems_development_duties_complete(Profile, Result, Citations) :-
    query_answer(complete, Profile, Result, Citations).

ict_project_and_systems_development_duties_outstanding(Profile, Result, Citations) :-
    query_answer(outstanding, Profile, Result, Citations).

query_answer(Query, Profile, Result, Citations) :-
    dora_rts_projects_and_development_input_problems(Profile, Problems),
    answer_after_check(Problems, Query, Profile, Result, Citations).

answer_after_check([Problem|Rest], _, _, input_problems([Problem|Rest]), []).
answer_after_check([], Query, Profile, Result, Citations) :-
    key_state(Profile, financial_entity_is_article_16_1_entity, GateState),
    answer_after_gate(GateState, Query, Profile, Result, Citations).

answer_after_gate(present(true), _, _, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    implements(eu_reg_2022_2554_art_16_1),
    implements(eu_reg_2022_2554_art_15),
    implements(eu_reg_2024_1774_art_1),
    implements(eu_reg_2024_1774_art_28_1).
answer_after_gate(absent, _, _, indeterminate([financial_entity_is_article_16_1_entity]), []) :-
    implements(eu_reg_2022_2554_art_16_1).
answer_after_gate(present(false), Query, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    duty_assessments(Profile, Assessments),
    query_route(Query, Profile, Assessments, Result, Citations).

query_route(required, Profile, Assessments, Result, Citations) :-
    key_state(Profile, dora_entity_type, TypeState),
    key_state(Profile, has_ict_systems_developed_or_managed_outside_ict_function, TriggerState),
    required_route(TypeState, TriggerState, Assessments, Result, Citations).
query_route(complete, Profile, Assessments, Result, Citations) :-
    failing_duties(Assessments, Failing),
    complete_after_failing(Failing, Profile, Assessments, Result, Citations).
query_route(outstanding, Profile, Assessments, Result, Citations) :-
    candidate_entries(Profile, Assessments, Entries),
    outstanding_after_candidates(Entries, Profile, Assessments, Result, Citations).

required_route(absent, _, _, indeterminate([dora_entity_type]), []) :-
    implements(eu_reg_2024_1774_art_16_2).
required_route(present(_), absent, _, indeterminate([has_ict_systems_developed_or_managed_outside_ict_function]), []) :-
    implements(eu_reg_2024_1774_art_16_9).
required_route(present(_), present(_), Assessments, required(Duties), Citations) :-
    implements(eu_reg_2024_1774_art_15_1),
    applying_duties(Assessments, Duties),
    findall(Paragraph, (member(Duty, Duties), duty(Duty, _, _, _, Paragraphs, _), member(Paragraph, Paragraphs)), AllParagraphs),
    sort(AllParagraphs, Citations).

complete_after_failing([_|_], _, _, incomplete, Citations) :-
    implements(eu_reg_2024_1774_art_15_1),
    fixed_citations(Citations).
complete_after_failing([], Profile, Assessments, Result, Citations) :-
    open_not_true_duties(Assessments, NotTrue),
    complete_after_not_true(NotTrue, Profile, Assessments, Result, Citations).

complete_after_not_true([], _, _, complete, Citations) :-
    implements(eu_reg_2024_1774_art_15_1),
    fixed_citations(Citations).
complete_after_not_true([_|_], Profile, Assessments, Result, Citations) :-
    candidate_entries(Profile, Assessments, Entries),
    complete_after_candidates(Entries, Profile, Assessments, Result, Citations).

complete_after_candidates([Entry|Entries], _, _, indeterminate([Key]), []) :-
    named_key([Entry|Entries], Key).
complete_after_candidates([], Profile, Assessments, needs_legal_review(open_textured(Key, Referral), [inputs_relied_on(Pairs)]), []) :-
    unsure_entries(Assessments, [Key - Referral|_]),
    present_pairs(Profile, Pairs).

outstanding_after_candidates([Key - _|_], _, _, indeterminate([Key]), []).
outstanding_after_candidates([], Profile, Assessments, Result, Citations) :-
    unsure_entries(Assessments, UnsureEntries),
    outstanding_after_unsure(UnsureEntries, Profile, Assessments, Result, Citations).

outstanding_after_unsure([Key - Referral|_], Profile, _, needs_legal_review(open_textured(Key, Referral), [inputs_relied_on(Pairs)]), []) :-
    present_pairs(Profile, Pairs).
outstanding_after_unsure([], _, Assessments, Result, Citations) :-
    failing_duties(Assessments, Failing),
    outstanding_final(Failing, Result, Citations).

outstanding_final([], none_outstanding, Citations) :-
    implements(eu_reg_2024_1774_art_15_1),
    fixed_citations(Citations).
outstanding_final([Duty|Duties], outstanding([Duty|Duties]), Citations) :-
    implements(eu_reg_2024_1774_art_15_1),
    findall(Citation, (member(Failing, [Duty|Duties]), duty(Failing, _, _, DutyCitations, _, _), member(Citation, DutyCitations)), AllCitations),
    sort(AllCitations, Citations).

decide_dora_rts_projects_and_development(Profile, dora_rts_projects_and_development_verdict(Result, Citations)) :-
    ict_project_and_systems_development_duties_complete(Profile, Result, Citations).

dora_rts_projects_and_development_status(Profile, Status) :-
    decide_dora_rts_projects_and_development(Profile, dora_rts_projects_and_development_verdict(Result, _Citations)),
    functor(Result, Status, _Arity).

dora_rts_projects_and_development_checklist(Profile, Items) :-
    dora_rts_projects_and_development_input_problems(Profile, Problems),
    checklist_items(Problems, Profile, Items).

checklist_items([Problem|Rest], _, [item(profile, unmet(input_problems([Problem|Rest])), [])]).
checklist_items([], Profile, [item(not_simplified_framework_entity, GateStatus, [cite(eu_reg_2022_2554_art_16_1)])|DutyItems]) :-
    key_state(Profile, financial_entity_is_article_16_1_entity, GateState),
    gate_item_status(GateState, GateStatus),
    duty_assessments(Profile, Assessments),
    maplist(duty_item, Assessments, DutyItems).

gate_item_status(present(false), met) :-
    implements(eu_reg_2022_2554_art_16_1).
gate_item_status(present(true), unmet(simplified_framework_entity)) :-
    implements(eu_reg_2022_2554_art_16_1).
gate_item_status(absent, unknown([financial_entity_is_article_16_1_entity])) :-
    implements(eu_reg_2022_2554_art_16_1).

duty_item(duty_assessment(Duty, Key, _, ConditionStatus, KeyState), item(Duty, Status, Citations)) :-
    duty(Duty, _, _, Citations, _, _),
    item_status(ConditionStatus, KeyState, Key, Status).

item_status(fails, _, _, inapplicable).
item_status(ConditionStatus, present(true), _, met) :-
    open_condition(ConditionStatus).
item_status(ConditionStatus, present(false), _, unmet(not_performed)) :-
    open_condition(ConditionStatus).
item_status(ConditionStatus, present(unsure), Key, unknown([Key])) :-
    open_condition(ConditionStatus).
item_status(ConditionStatus, absent, Key, unknown([Key])) :-
    open_condition(ConditionStatus).

dora_rts_projects_and_development_decision_resolvable(Profile) :-
    decide_dora_rts_projects_and_development(Profile, _Verdict).

all_true_profile([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, credit_institution), attribute(has_ict_systems_developed_or_managed_outside_ict_function, false)|DutyAttributes]) :-
    findall(attribute(Key, true), duty(_, Key, _, _, _, _), DutyAttributes).

profile_with(Key, Value, Profile) :-
    all_true_profile(Base),
    maplist(override_attribute(Key, Value), Base, Profile).

override_attribute(Key, Value, attribute(Current, _), attribute(Current, Value)) :-
    Current == Key.
override_attribute(Key, _, attribute(Current, Old), attribute(Current, Old)) :-
    Current \== Key.

test(gate_true_is_simplified_framework_entity) :-
    findall(Result - Citations, ict_project_and_systems_development_duties_complete([attribute(financial_entity_is_article_16_1_entity, true)], Result, Citations), Answers),
    Answers == [simplified_framework_entity - [cite(eu_reg_2022_2554_art_16_1)]].
test(gate_absent_is_named_first) :-
    ict_project_and_systems_development_duties_outstanding([], indeterminate([financial_entity_is_article_16_1_entity]), []).
test(required_names_the_type_first) :-
    ict_project_and_systems_development_duties_required([attribute(financial_entity_is_article_16_1_entity, false)], indeterminate([dora_entity_type]), []).
test(required_names_the_trigger_second) :-
    ict_project_and_systems_development_duties_required([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, central_counterparty)], indeterminate([has_ict_systems_developed_or_managed_outside_ict_function]), []).
test(required_lists_thirty_duties_for_a_credit_institution) :-
    all_true_profile(Profile),
    findall(Result, ict_project_and_systems_development_duties_required(Profile, Result, _), [required(Duties)]),
    length(Duties, 30).
test(required_adds_the_central_counterparty_duty) :-
    profile_with(dora_entity_type, central_counterparty, Profile),
    ict_project_and_systems_development_duties_required(Profile, required(Duties), _),
    member(central_counterparty_parties_in_testing, Duties),
    length(Duties, 31).
test(all_true_is_complete_once) :-
    all_true_profile(Profile),
    fixed_citations(Fixed),
    findall(Result - Citations, ict_project_and_systems_development_duties_complete(Profile, Result, Citations), Answers),
    Answers == [complete - Fixed].
test(all_true_is_none_outstanding) :-
    all_true_profile(Profile),
    ict_project_and_systems_development_duties_outstanding(Profile, none_outstanding, _).
test(one_false_duty_is_incomplete) :-
    profile_with(ict_project_management_policy_developed_documented_and_implemented, false, Profile),
    ict_project_and_systems_development_duties_complete(Profile, incomplete, _).
test(one_false_duty_is_outstanding) :-
    profile_with(only_masked_data_in_non_production, false, _),
    profile_with(non_production_environments_store_only_anonymised_pseudonymised_or_randomised_data, false, Profile),
    ict_project_and_systems_development_duties_outstanding(Profile, outstanding([only_masked_data_in_non_production]), Citations),
    clausal_msort(Citations, [cite(eu_reg_2024_1774_art_16_5_a), cite(eu_reg_2024_1774_art_16_6)]).
test(complete_names_an_applying_duty_before_the_type) :-
    ict_project_and_systems_development_duties_complete([attribute(financial_entity_is_article_16_1_entity, false)], indeterminate([ict_project_management_policy_developed_documented_and_implemented]), []).
test(outstanding_names_the_type_first) :-
    ict_project_and_systems_development_duties_outstanding([attribute(financial_entity_is_article_16_1_entity, false)], indeterminate([dora_entity_type]), []).
test(complete_names_the_type_when_its_duty_is_false) :-
    ict_project_and_systems_development_duties_complete([attribute(financial_entity_is_article_16_1_entity, false), attribute(central_counterparty_involves_listed_parties_in_testing, false)], indeterminate([dora_entity_type]), []).
test(unsure_duty_is_referred) :-
    profile_with(project_policy_contains_relevant_milestones, unsure, Profile),
    ict_project_and_systems_development_duties_complete(Profile, needs_legal_review(open_textured(project_policy_contains_relevant_milestones, cite(eu_reg_2024_1774_art_15_3_e)), [inputs_relied_on(Pairs)]), []),
    length(Pairs, 36).
test(unknown_key_is_an_input_problem) :-
    ict_project_and_systems_development_duties_required([attribute(colour, blue)], input_problems([unknown_key(colour)]), []).
test(checklist_carries_a_citation_per_duty) :-
    all_true_profile(Profile),
    dora_rts_projects_and_development_checklist(Profile, Items),
    length(Items, 34),
    member(item(ict_project_objectives, met, [cite(eu_reg_2024_1774_art_15_3_a)]), Items).

test(one_false_duty_is_not_complete, fail) :-
    profile_with(ict_project_management_policy_developed_documented_and_implemented, false, Profile),
    ict_project_and_systems_development_duties_complete(Profile, complete, _).
