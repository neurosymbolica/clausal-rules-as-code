% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_third_party_contract_policy_dora_ict_third_party_contract_policy, [ict_third_party_contract_policy_duties_required/3, ict_third_party_contract_policy_duties_complete/3, ict_third_party_contract_policy_duties_outstanding/3, decide_dora_ict_third_party_contract_policy/2, dora_ict_third_party_contract_policy_status/2, dora_ict_third_party_contract_policy_checklist/2, dora_ict_third_party_contract_policy_decision_resolvable/1, dora_ict_third_party_contract_policy_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2, clausal_msort/2]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_kernel, [dora_ict_third_party_contract_policy_input_problems/2]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_citations, [implements/1]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(library(reif), [memberd_t/3]).

dora_ict_third_party_contract_policy_status_values([complete, incomplete, policy_not_required, indeterminate, needs_legal_review, input_problems]).

duty_order([strategy_on_ict_third_party_risk, policy_included_in_strategy, basis_of_application_of_strategy, management_body_review_of_contractual_arrangement_risks, size_risk_profile_and_complexity_taken_into_account, group_application_of_policy, management_body_review_of_policy, timely_implementation_of_policy_changes, documented_implementation_timeline, methodology_for_critical_or_important_functions, timing_of_critical_or_important_function_assessment, internal_responsibilities_for_contractual_arrangements, skills_experience_and_knowledge_for_oversight, assessment_of_provider_resources, senior_management_monitoring_role, cooperation_with_control_functions, reporting_lines_to_management_body, reporting_frequency, consistency_with_ict_risk_management_framework, consistency_with_information_security_policy, consistency_with_ict_business_continuity_policy, consistency_with_incident_reporting_requirements, independent_review_and_audit_plan, no_relief_from_obligations_and_responsibilities, no_obstruction_of_supervision, provider_cooperation_with_competent_authorities, effective_access_to_data_and_premises, lifecycle_management_body_responsibilities, lifecycle_planning_of_contractual_arrangements, lifecycle_involvement_of_business_units_and_internal_controls, lifecycle_implementation_monitoring_and_management, lifecycle_documentation_and_record_keeping, lifecycle_exit_strategies_and_termination_processes]).

duty(strategy_on_ict_third_party_risk, strategy_on_ict_third_party_risk_adopted_and_regularly_reviewed, [cite(eu_reg_2022_2554_art_28_2)], always).
duty(policy_included_in_strategy, strategy_includes_policy_on_ict_services_supporting_critical_or_important_functions, [cite(eu_reg_2022_2554_art_28_2)], always).
duty(basis_of_application_of_strategy, strategy_applies_on_individual_and_where_relevant_consolidated_basis, [cite(eu_reg_2022_2554_art_28_2)], always).
duty(management_body_review_of_contractual_arrangement_risks, management_body_regularly_reviews_risks_of_contractual_arrangements, [cite(eu_reg_2022_2554_art_28_2)], always).
duty(size_risk_profile_and_complexity_taken_into_account, policy_takes_into_account_size_risk_profile_and_complexity, [cite(eu_reg_2024_1773_art_1)], always).
duty(group_application_of_policy, policy_implemented_consistently_and_adequate_across_group, [cite(eu_reg_2024_1773_art_2)], responsible_parent_undertaking).
duty(management_body_review_of_policy, management_body_reviews_policy_at_least_yearly_and_updates_it, [cite(eu_reg_2024_1773_art_3_1)], always).
duty(timely_implementation_of_policy_changes, policy_changes_implemented_in_timely_manner, [cite(eu_reg_2024_1773_art_3_1)], always).
duty(documented_implementation_timeline, planned_implementation_timeline_documented, [cite(eu_reg_2024_1773_art_3_1)], always).
duty(methodology_for_critical_or_important_functions, policy_establishes_or_refers_to_methodology_for_services_supporting_critical_or_important_functions, [cite(eu_reg_2024_1773_art_3_2)], always).
duty(timing_of_critical_or_important_function_assessment, policy_specifies_when_assessment_is_conducted_and_reviewed, [cite(eu_reg_2024_1773_art_3_2)], always).
duty(internal_responsibilities_for_contractual_arrangements, policy_assigns_internal_responsibilities_for_contractual_arrangements, [cite(eu_reg_2024_1773_art_3_3)], always).
duty(skills_experience_and_knowledge_for_oversight, policy_ensures_skills_experience_and_knowledge_to_oversee_arrangements, [cite(eu_reg_2024_1773_art_3_3)], always).
duty(assessment_of_provider_resources, policy_requires_assessment_of_provider_sufficient_resources, [cite(eu_reg_2024_1773_art_3_4)], always).
duty(senior_management_monitoring_role, policy_identifies_senior_management_role_responsible_for_monitoring, [cite(eu_reg_2024_1773_art_3_5)], always).
duty(cooperation_with_control_functions, policy_specifies_cooperation_with_control_functions, [cite(eu_reg_2024_1773_art_3_5)], always).
duty(reporting_lines_to_management_body, policy_sets_out_reporting_lines_to_management_body, [cite(eu_reg_2024_1773_art_3_5)], always).
duty(reporting_frequency, policy_sets_out_reporting_frequency, [cite(eu_reg_2024_1773_art_3_5)], always).
duty(consistency_with_ict_risk_management_framework, policy_ensures_arrangements_consistent_with_ict_risk_management_framework, [cite(eu_reg_2024_1773_art_3_6_a), cite(eu_reg_2024_1773_art_3_6)], always).
duty(consistency_with_information_security_policy, policy_ensures_arrangements_consistent_with_information_security_policy, [cite(eu_reg_2024_1773_art_3_6_b), cite(eu_reg_2024_1773_art_3_6)], always).
duty(consistency_with_ict_business_continuity_policy, policy_ensures_arrangements_consistent_with_ict_business_continuity_policy, [cite(eu_reg_2024_1773_art_3_6_c), cite(eu_reg_2024_1773_art_3_6)], always).
duty(consistency_with_incident_reporting_requirements, policy_ensures_arrangements_consistent_with_incident_reporting_requirements, [cite(eu_reg_2024_1773_art_3_6_d), cite(eu_reg_2024_1773_art_3_6)], always).
duty(independent_review_and_audit_plan, policy_requires_independent_review_and_inclusion_in_audit_plan, [cite(eu_reg_2024_1773_art_3_7)], always).
duty(no_relief_from_obligations_and_responsibilities, policy_specifies_arrangements_do_not_relieve_obligations_and_responsibilities, [cite(eu_reg_2024_1773_art_3_8_a), cite(eu_reg_2024_1773_art_3_8)], always).
duty(no_obstruction_of_supervision, policy_specifies_arrangements_do_not_prevent_supervision_or_contravene_restrictions, [cite(eu_reg_2024_1773_art_3_8_b), cite(eu_reg_2024_1773_art_3_8)], always).
duty(provider_cooperation_with_competent_authorities, policy_specifies_arrangements_require_provider_cooperation_with_competent_authorities, [cite(eu_reg_2024_1773_art_3_8_c), cite(eu_reg_2024_1773_art_3_8)], always).
duty(effective_access_to_data_and_premises, policy_specifies_arrangements_require_effective_access_to_data_and_premises, [cite(eu_reg_2024_1773_art_3_8_d), cite(eu_reg_2024_1773_art_3_8)], always).
duty(lifecycle_management_body_responsibilities, policy_specifies_lifecycle_requirements_on_management_body_responsibilities, [cite(eu_reg_2024_1773_art_4_a), cite(eu_reg_2024_1773_art_4)], always).
duty(lifecycle_planning_of_contractual_arrangements, policy_specifies_lifecycle_requirements_on_planning_of_contractual_arrangements, [cite(eu_reg_2024_1773_art_4_b), cite(eu_reg_2024_1773_art_4)], always).
duty(lifecycle_involvement_of_business_units_and_internal_controls, policy_specifies_lifecycle_requirements_on_involvement_of_business_units_and_internal_controls, [cite(eu_reg_2024_1773_art_4_c), cite(eu_reg_2024_1773_art_4)], always).
duty(lifecycle_implementation_monitoring_and_management, policy_specifies_lifecycle_requirements_on_implementation_monitoring_and_management, [cite(eu_reg_2024_1773_art_4_d), cite(eu_reg_2024_1773_art_4)], always).
duty(lifecycle_documentation_and_record_keeping, policy_specifies_lifecycle_requirements_on_documentation_and_record_keeping, [cite(eu_reg_2024_1773_art_4_e), cite(eu_reg_2024_1773_art_4)], always).
duty(lifecycle_exit_strategies_and_termination_processes, policy_specifies_lifecycle_requirements_on_exit_strategies_and_termination_processes, [cite(eu_reg_2024_1773_art_4_f), cite(eu_reg_2024_1773_art_4)], always).

fixed_citations([cite(eu_reg_2022_2554_art_28_2), cite(eu_reg_2024_1773_art_1), cite(eu_reg_2024_1773_art_2), cite(eu_reg_2024_1773_art_3_1), cite(eu_reg_2024_1773_art_3_2), cite(eu_reg_2024_1773_art_3_3), cite(eu_reg_2024_1773_art_3_4), cite(eu_reg_2024_1773_art_3_5), cite(eu_reg_2024_1773_art_3_6), cite(eu_reg_2024_1773_art_3_7), cite(eu_reg_2024_1773_art_3_8), cite(eu_reg_2024_1773_art_4)]).

key_state(Profile, ProfileKey, Value) :-
    profile_has(Profile, ProfileKey),
    profile_get(Profile, ProfileKey, Value).
key_state(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).

root_keys(RootKeys) :-
    duty_order(Duties),
    findall(ProfileKey, (member(Duty, Duties), duty(Duty, ProfileKey, _, _)), DutyKeys),
    RootKeys = [financial_entity_is_article_16_1_entity, financial_entity_is_microenterprise, financial_entity_is_responsible_parent_undertaking|DutyKeys].

relied_pairs(Profile, Pairs) :-
    root_keys(RootKeys),
    findall(ProfileKey - Value, (member(ProfileKey, RootKeys), profile_get(Profile, ProfileKey, Value)), Pairs).

gate_of_profile(Profile, Gate) :-
    key_state(Profile, financial_entity_is_article_16_1_entity, ArticleSixteenValue),
    key_state(Profile, financial_entity_is_microenterprise, MicroenterpriseValue),
    gate_result(ArticleSixteenValue, MicroenterpriseValue, Gate).

gate_result(true, _, exempt) :-
    implements(eu_reg_2022_2554_art_28_2),
    implements(eu_reg_2022_2554_art_16_1).
gate_result(false, true, exempt) :-
    implements(eu_reg_2022_2554_art_28_2).
gate_result(absent, true, exempt) :-
    implements(eu_reg_2022_2554_art_28_2).
gate_result(absent, false, missing(financial_entity_is_article_16_1_entity)) :-
    implements(eu_reg_2022_2554_art_28_2).
gate_result(absent, absent, missing(financial_entity_is_article_16_1_entity)) :-
    implements(eu_reg_2022_2554_art_28_2).
gate_result(false, absent, missing(financial_entity_is_microenterprise)) :-
    implements(eu_reg_2022_2554_art_28_2).
gate_result(false, false, proceed) :-
    implements(eu_reg_2022_2554_art_28_2),
    implements(eu_reg_2022_2554_art_28_10).

condition_state(always, _, holds) :-
    implements(eu_reg_2022_2554_art_28_2).
condition_state(responsible_parent_undertaking, true, holds) :-
    implements(eu_reg_2024_1773_art_2).
condition_state(responsible_parent_undertaking, false, fails) :-
    implements(eu_reg_2024_1773_art_2).
condition_state(responsible_parent_undertaking, absent, open) :-
    implements(eu_reg_2024_1773_art_2).

trigger_mode(true, _, no_trigger) :-
    implements(eu_reg_2024_1773_art_2).
trigger_mode(false, _, no_trigger) :-
    implements(eu_reg_2024_1773_art_2).
trigger_mode(absent, true, no_trigger) :-
    implements(eu_reg_2024_1773_art_2).
trigger_mode(absent, false, name_trigger) :-
    implements(eu_reg_2024_1773_art_2).
trigger_mode(absent, unsure, trigger_fallback) :-
    implements(eu_reg_2024_1773_art_2).
trigger_mode(absent, absent, trigger_fallback) :-
    implements(eu_reg_2024_1773_art_2).

entry_class(holds, true, performed) :-
    implements(eu_reg_2022_2554_art_28_2).
entry_class(holds, false, failing) :-
    implements(eu_reg_2022_2554_art_28_2).
entry_class(holds, unsure, unsure) :-
    implements(eu_reg_2022_2554_art_28_2).
entry_class(holds, absent, missing) :-
    implements(eu_reg_2022_2554_art_28_2).
entry_class(open, true, performed) :-
    implements(eu_reg_2024_1773_art_2).
entry_class(open, false, open_false) :-
    implements(eu_reg_2024_1773_art_2).
entry_class(open, unsure, open_unsure) :-
    implements(eu_reg_2024_1773_art_2).
entry_class(open, absent, open_missing) :-
    implements(eu_reg_2024_1773_art_2).
entry_class(fails, _, inapplicable) :-
    implements(eu_reg_2024_1773_art_2).

duty_entry(Profile, TriggerValue, Duty, entry(Duty, ProfileKey, Value, Class)) :-
    duty(Duty, ProfileKey, _, Condition),
    condition_state(Condition, TriggerValue, ConditionState),
    key_state(Profile, ProfileKey, Value),
    entry_class(ConditionState, Value, Class).

entry_class_of(entry(_, _, _, Class), Class).

profile_entries(Profile, TriggerValue, GroupValue, Entries, Classes) :-
    key_state(Profile, financial_entity_is_responsible_parent_undertaking, TriggerValue),
    key_state(Profile, policy_implemented_consistently_and_adequate_across_group, GroupValue),
    duty_order(Duties),
    maplist(duty_entry(Profile, TriggerValue), Duties, Entries),
    maplist(entry_class_of, Entries, Classes).

any_class_t([], _, false).
any_class_t([Class|Rest], Classes, Truth) :-
    memberd_t(Class, Classes, Found),
    any_class_rest(Found, Rest, Classes, Truth).

any_class_rest(true, _, _, true).
any_class_rest(false, Rest, Classes, Truth) :-
    any_class_t(Rest, Classes, Truth).

first_entry_in([entry(Duty, ProfileKey, Value, Class)|_], Wanted, entry(Duty, ProfileKey, Value, Class)) :-
    memberd_t(Class, Wanted, true).
first_entry_in([entry(_, _, _, Class)|Entries], Wanted, Entry) :-
    memberd_t(Class, Wanted, false),
    first_entry_in(Entries, Wanted, Entry).

referral(Profile, Entries, needs_legal_review(open_textured(ProfileKey, Citation), [inputs_relied_on(Pairs)])) :-
    first_entry_in(Entries, [unsure, open_unsure], entry(Duty, ProfileKey, _, _)),
    duty(Duty, ProfileKey, [Citation|_], _),
    relied_pairs(Profile, Pairs).

ict_third_party_contract_policy_duties_required(Profile, Result, Citations) :-
    dora_ict_third_party_contract_policy_input_problems(Profile, Problems),
    required_after_check(Problems, Profile, Result, Citations).

required_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
required_after_check([], Profile, Result, Citations) :-
    gate_of_profile(Profile, Gate),
    required_after_gate(Gate, Profile, Result, Citations).

required_after_gate(exempt, _, policy_not_required, [cite(eu_reg_2022_2554_art_28_2)]).
required_after_gate(missing(MissingKey), _, indeterminate([MissingKey]), []).
required_after_gate(proceed, Profile, Result, Citations) :-
    key_state(Profile, financial_entity_is_responsible_parent_undertaking, TriggerValue),
    required_with_trigger(TriggerValue, Result, Citations).

required_with_trigger(absent, indeterminate([financial_entity_is_responsible_parent_undertaking]), []).
required_with_trigger(true, required(Duties), Citations) :-
    applying_duties(true, Duties, Citations).
required_with_trigger(false, required(Duties), Citations) :-
    applying_duties(false, Duties, Citations).

applying_duties(TriggerValue, Duties, Citations) :-
    implements(eu_reg_2022_2554_art_28_2),
    duty_order(Order),
    findall(Duty, (member(Duty, Order), duty(Duty, _, _, Condition), condition_state(Condition, TriggerValue, holds)), Duties),
    findall(Paragraph, (member(Duty, Duties), duty(Duty, _, DutyCitations, _), last(DutyCitations, Paragraph)), Paragraphs),
    sort(Paragraphs, Citations).

ict_third_party_contract_policy_duties_complete(Profile, Result, Citations) :-
    dora_ict_third_party_contract_policy_input_problems(Profile, Problems),
    complete_after_check(Problems, Profile, Result, Citations).

complete_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
complete_after_check([], Profile, Result, Citations) :-
    gate_of_profile(Profile, Gate),
    complete_after_gate(Gate, Profile, Result, Citations).

complete_after_gate(exempt, _, policy_not_required, [cite(eu_reg_2022_2554_art_28_2)]).
complete_after_gate(missing(MissingKey), _, indeterminate([MissingKey]), []).
complete_after_gate(proceed, Profile, Result, Citations) :-
    profile_entries(Profile, TriggerValue, GroupValue, Entries, Classes),
    memberd_t(failing, Classes, HasFailing),
    complete_after_failing(HasFailing, Profile, TriggerValue, GroupValue, Entries, Classes, Result, Citations).

complete_after_failing(true, _, _, _, _, _, incomplete, Citations) :-
    implements(eu_reg_2022_2554_art_28_2),
    fixed_citations(Citations).
complete_after_failing(false, Profile, TriggerValue, GroupValue, Entries, Classes, Result, Citations) :-
    any_class_t([missing, unsure, open_missing, open_unsure, open_false], Classes, Unsettled),
    complete_after_unsettled(Unsettled, Profile, TriggerValue, GroupValue, Entries, Classes, Result, Citations).

complete_after_unsettled(false, _, _, _, _, _, complete, Citations) :-
    implements(eu_reg_2022_2554_art_28_2),
    fixed_citations(Citations).
complete_after_unsettled(true, Profile, TriggerValue, GroupValue, Entries, Classes, Result, Citations) :-
    trigger_mode(TriggerValue, GroupValue, Mode),
    memberd_t(missing, Classes, HasMissing),
    complete_missing_step(Mode, HasMissing, Profile, Entries, Result, Citations).

complete_missing_step(name_trigger, _, _, _, indeterminate([financial_entity_is_responsible_parent_undertaking]), []).
complete_missing_step(trigger_fallback, true, _, Entries, indeterminate([ProfileKey]), []) :-
    first_entry_in(Entries, [missing], entry(_, ProfileKey, _, _)).
complete_missing_step(trigger_fallback, false, _, _, indeterminate([financial_entity_is_responsible_parent_undertaking]), []).
complete_missing_step(no_trigger, true, _, Entries, indeterminate([ProfileKey]), []) :-
    first_entry_in(Entries, [missing], entry(_, ProfileKey, _, _)).
complete_missing_step(no_trigger, false, Profile, Entries, Result, []) :-
    referral(Profile, Entries, Result).

ict_third_party_contract_policy_duties_outstanding(Profile, Result, Citations) :-
    dora_ict_third_party_contract_policy_input_problems(Profile, Problems),
    outstanding_after_check(Problems, Profile, Result, Citations).

outstanding_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
outstanding_after_check([], Profile, Result, Citations) :-
    gate_of_profile(Profile, Gate),
    outstanding_after_gate(Gate, Profile, Result, Citations).

outstanding_after_gate(exempt, _, policy_not_required, [cite(eu_reg_2022_2554_art_28_2)]).
outstanding_after_gate(missing(MissingKey), _, indeterminate([MissingKey]), []).
outstanding_after_gate(proceed, Profile, Result, Citations) :-
    profile_entries(Profile, TriggerValue, GroupValue, Entries, Classes),
    trigger_mode(TriggerValue, GroupValue, Mode),
    any_class_t([missing, open_missing], Classes, HasAbsent),
    outstanding_missing_step(Mode, HasAbsent, Profile, Entries, Classes, Result, Citations).

outstanding_missing_step(name_trigger, _, _, _, _, indeterminate([financial_entity_is_responsible_parent_undertaking]), []).
outstanding_missing_step(trigger_fallback, _, _, _, _, indeterminate([financial_entity_is_responsible_parent_undertaking]), []).
outstanding_missing_step(no_trigger, true, _, Entries, _, indeterminate([ProfileKey]), []) :-
    first_entry_in(Entries, [missing, open_missing], entry(_, ProfileKey, _, _)).
outstanding_missing_step(no_trigger, false, Profile, Entries, Classes, Result, Citations) :-
    any_class_t([unsure, open_unsure], Classes, HasUnsure),
    outstanding_unsure_step(HasUnsure, Profile, Entries, Result, Citations).

outstanding_unsure_step(true, Profile, Entries, Result, []) :-
    referral(Profile, Entries, Result).
outstanding_unsure_step(false, _, Entries, Result, Citations) :-
    findall(Duty, member(entry(Duty, _, _, failing), Entries), Outstanding),
    outstanding_final(Outstanding, Result, Citations).

outstanding_final([], none_outstanding, Citations) :-
    implements(eu_reg_2022_2554_art_28_2),
    fixed_citations(Citations).
outstanding_final([Duty|Duties], outstanding([Duty|Duties]), Citations) :-
    implements(eu_reg_2022_2554_art_28_2),
    findall(Citation, (member(OutstandingDuty, [Duty|Duties]), duty(OutstandingDuty, _, DutyCitations, _), member(Citation, DutyCitations)), AllCitations),
    sort(AllCitations, Citations).

decide_dora_ict_third_party_contract_policy(Profile, dora_ict_third_party_contract_policy_verdict(Status, Citations)) :-
    ict_third_party_contract_policy_duties_complete(Profile, Result, Citations),
    functor(Result, Status, _).

dora_ict_third_party_contract_policy_status(Profile, Status) :-
    decide_dora_ict_third_party_contract_policy(Profile, dora_ict_third_party_contract_policy_verdict(Status, _Citations)).

dora_ict_third_party_contract_policy_checklist(Profile, Items) :-
    dora_ict_third_party_contract_policy_input_problems(Profile, Problems),
    checklist_after_check(Problems, Profile, Items).

checklist_after_check([Problem|Problems], _, [item(input_check, unmet(input_problems([Problem|Problems])), cite(eu_reg_2022_2554_art_28_2))]).
checklist_after_check([], Profile, Items) :-
    gate_of_profile(Profile, Gate),
    checklist_after_gate(Gate, Profile, Items).

checklist_after_gate(exempt, _, [item(exemption_of_article_28_2, met, cite(eu_reg_2022_2554_art_28_2))]).
checklist_after_gate(missing(MissingKey), _, [item(exemption_of_article_28_2, unknown([MissingKey]), cite(eu_reg_2022_2554_art_28_2))]).
checklist_after_gate(proceed, Profile, Items) :-
    profile_entries(Profile, _, _, Entries, _),
    maplist(entry_item, Entries, Items).

entry_item(entry(Duty, ProfileKey, _, Class), item(Duty, Status, Citation)) :-
    duty(Duty, ProfileKey, [Citation|_], _),
    class_item_status(Class, ProfileKey, Status).

class_item_status(performed, _, met).
class_item_status(failing, _, unmet(not_performed)).
class_item_status(missing, ProfileKey, unknown([ProfileKey])).
class_item_status(unsure, ProfileKey, unknown([ProfileKey])).
class_item_status(open_missing, ProfileKey, unknown([ProfileKey])).
class_item_status(open_unsure, ProfileKey, unknown([ProfileKey])).
class_item_status(open_false, _, unknown([financial_entity_is_responsible_parent_undertaking])).
class_item_status(inapplicable, _, inapplicable).

dora_ict_third_party_contract_policy_decision_resolvable(Profile) :-
    decide_dora_ict_third_party_contract_policy(Profile, _Verdict).

base_profile(TriggerValue, Profile) :-
    duty_order(Duties),
    findall(attribute(ProfileKey, true), (member(Duty, Duties), duty(Duty, ProfileKey, _, _)), DutyAttributes),
    Profile = [attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false), attribute(financial_entity_is_responsible_parent_undertaking, TriggerValue)|DutyAttributes].

set_key(Profile, ProfileKey, Value, NewProfile) :-
    maplist(replace_attribute(ProfileKey, Value), Profile, NewProfile).

replace_attribute(ProfileKey, Value, attribute(ProfileKey, _), attribute(ProfileKey, Value)).
replace_attribute(ProfileKey, _, attribute(OtherKey, OldValue), attribute(OtherKey, OldValue)) :-
    dif(ProfileKey, OtherKey).

drop_key(Profile, ProfileKey, NewProfile) :-
    findall(attribute(OtherKey, Value), (member(attribute(OtherKey, Value), Profile), dif(OtherKey, ProfileKey)), NewProfile).

test(microenterprise_needs_no_policy) :-
    ict_third_party_contract_policy_duties_required([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, true)], policy_not_required, [cite(eu_reg_2022_2554_art_28_2)]).
test(article_16_entity_settles_before_microenterprise_is_asked) :-
    ict_third_party_contract_policy_duties_complete([attribute(financial_entity_is_article_16_1_entity, true)], policy_not_required, [cite(eu_reg_2022_2554_art_28_2)]).
test(empty_profile_asks_article_16_first) :-
    ict_third_party_contract_policy_duties_outstanding([], indeterminate([financial_entity_is_article_16_1_entity]), []).
test(microenterprise_is_asked_second) :-
    ict_third_party_contract_policy_duties_required([attribute(financial_entity_is_article_16_1_entity, false)], indeterminate([financial_entity_is_microenterprise]), []).
test(required_asks_the_trigger) :-
    ict_third_party_contract_policy_duties_required([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false)], indeterminate([financial_entity_is_responsible_parent_undertaking]), []).
test(required_without_group_duty) :-
    ict_third_party_contract_policy_duties_required([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false), attribute(financial_entity_is_responsible_parent_undertaking, false)], required(Duties), Citations),
    length(Duties, 32),
    length(Citations, 11).
test(required_with_group_duty) :-
    ict_third_party_contract_policy_duties_required([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false), attribute(financial_entity_is_responsible_parent_undertaking, true)], required(Duties), Citations),
    length(Duties, 33),
    member(group_application_of_policy, Duties),
    length(Citations, 12).
test(all_performed_is_complete) :-
    base_profile(false, Profile),
    ict_third_party_contract_policy_duties_complete(Profile, complete, Citations),
    length(Citations, 12).
test(one_failing_duty_is_incomplete) :-
    base_profile(false, BaseProfile),
    set_key(BaseProfile, policy_sets_out_reporting_frequency, false, Profile),
    ict_third_party_contract_policy_duties_complete(Profile, incomplete, _).
test(failing_duty_decides_before_absent_key) :-
    base_profile(false, BaseProfile),
    set_key(BaseProfile, policy_sets_out_reporting_frequency, false, FailingProfile),
    drop_key(FailingProfile, policy_requires_assessment_of_provider_sufficient_resources, Profile),
    ict_third_party_contract_policy_duties_complete(Profile, incomplete, _).
test(outstanding_lists_the_failing_duty) :-
    base_profile(false, BaseProfile),
    set_key(BaseProfile, policy_sets_out_reporting_frequency, false, Profile),
    ict_third_party_contract_policy_duties_outstanding(Profile, outstanding([reporting_frequency]), Citations),
    Citations == [cite(eu_reg_2024_1773_art_3_5)].
test(outstanding_point_cites_point_and_lead_words) :-
    base_profile(false, BaseProfile),
    set_key(BaseProfile, policy_ensures_arrangements_consistent_with_information_security_policy, false, Profile),
    ict_third_party_contract_policy_duties_outstanding(Profile, outstanding([consistency_with_information_security_policy]), Citations),
    clausal_msort(Citations, [cite(eu_reg_2024_1773_art_3_6), cite(eu_reg_2024_1773_art_3_6_b)]).
test(outstanding_waits_for_an_absent_key) :-
    base_profile(false, BaseProfile),
    set_key(BaseProfile, policy_sets_out_reporting_frequency, false, FailingProfile),
    drop_key(FailingProfile, policy_requires_assessment_of_provider_sufficient_resources, Profile),
    ict_third_party_contract_policy_duties_outstanding(Profile, indeterminate([policy_requires_assessment_of_provider_sufficient_resources]), []).
test(all_performed_none_outstanding) :-
    base_profile(true, Profile),
    ict_third_party_contract_policy_duties_outstanding(Profile, none_outstanding, Citations),
    length(Citations, 12).
test(unsure_judgement_is_referred) :-
    base_profile(false, BaseProfile),
    set_key(BaseProfile, policy_requires_assessment_of_provider_sufficient_resources, unsure, Profile),
    ict_third_party_contract_policy_duties_complete(Profile, needs_legal_review(open_textured(policy_requires_assessment_of_provider_sufficient_resources, cite(eu_reg_2024_1773_art_3_4)), [inputs_relied_on(Pairs)]), []),
    length(Pairs, 36).
test(group_false_with_trigger_absent_asks_trigger) :-
    base_profile(false, BaseProfile),
    drop_key(BaseProfile, financial_entity_is_responsible_parent_undertaking, NoTriggerProfile),
    set_key(NoTriggerProfile, policy_implemented_consistently_and_adequate_across_group, false, Profile),
    ict_third_party_contract_policy_duties_complete(Profile, indeterminate([financial_entity_is_responsible_parent_undertaking]), []).
test(absent_applying_duty_named_before_trigger_in_complete) :-
    base_profile(false, BaseProfile),
    drop_key(BaseProfile, financial_entity_is_responsible_parent_undertaking, NoTriggerProfile),
    drop_key(NoTriggerProfile, policy_implemented_consistently_and_adequate_across_group, NoGroupProfile),
    drop_key(NoGroupProfile, policy_sets_out_reporting_frequency, Profile),
    ict_third_party_contract_policy_duties_complete(Profile, indeterminate([policy_sets_out_reporting_frequency]), []),
    ict_third_party_contract_policy_duties_outstanding(Profile, indeterminate([financial_entity_is_responsible_parent_undertaking]), []).
test(group_true_with_trigger_absent_is_complete) :-
    base_profile(false, BaseProfile),
    drop_key(BaseProfile, financial_entity_is_responsible_parent_undertaking, Profile),
    ict_third_party_contract_policy_duties_complete(Profile, complete, _).
test(group_false_with_trigger_false_is_not_outstanding) :-
    base_profile(false, BaseProfile),
    set_key(BaseProfile, policy_implemented_consistently_and_adequate_across_group, false, Profile),
    ict_third_party_contract_policy_duties_outstanding(Profile, none_outstanding, _).
test(group_false_with_trigger_true_is_outstanding) :-
    base_profile(true, BaseProfile),
    set_key(BaseProfile, policy_implemented_consistently_and_adequate_across_group, false, Profile),
    ict_third_party_contract_policy_duties_outstanding(Profile, outstanding([group_application_of_policy]), [cite(eu_reg_2024_1773_art_2)]).
test(unknown_key_is_an_input_problem) :-
    ict_third_party_contract_policy_duties_required([attribute(dora_entity_type, bank)], input_problems([unknown_key(dora_entity_type)]), []).
test(each_query_answers_once) :-
    base_profile(false, Profile),
    findall(Result - Citations, ict_third_party_contract_policy_duties_complete(Profile, Result, Citations), CompleteAnswers),
    length(CompleteAnswers, 1),
    findall(Result - Citations, ict_third_party_contract_policy_duties_outstanding(Profile, Result, Citations), OutstandingAnswers),
    length(OutstandingAnswers, 1),
    findall(Result - Citations, ict_third_party_contract_policy_duties_required(Profile, Result, Citations), RequiredAnswers),
    length(RequiredAnswers, 1).
test(facade_verdict_is_complete) :-
    base_profile(false, Profile),
    decide_dora_ict_third_party_contract_policy(Profile, dora_ict_third_party_contract_policy_verdict(complete, _)).
test(checklist_has_a_row_per_duty) :-
    base_profile(false, Profile),
    dora_ict_third_party_contract_policy_checklist(Profile, Items),
    length(Items, 33),
    member(item(group_application_of_policy, inapplicable, cite(eu_reg_2024_1773_art_2)), Items).

test(required_without_group_duty_omits_it, fail) :-
    ict_third_party_contract_policy_duties_required([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false), attribute(financial_entity_is_responsible_parent_undertaking, false)], required(Duties), _),
    member(group_application_of_policy, Duties).
test(all_performed_is_not_incomplete, fail) :-
    base_profile(false, Profile),
    ict_third_party_contract_policy_duties_complete(Profile, incomplete, _).
