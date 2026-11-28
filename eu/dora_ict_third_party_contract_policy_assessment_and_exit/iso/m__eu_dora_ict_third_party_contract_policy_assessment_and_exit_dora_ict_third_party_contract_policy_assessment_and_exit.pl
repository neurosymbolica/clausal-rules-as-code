% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_dora_ict_third_party_contract_policy_assessment_and_exit, [ict_third_party_contract_policy_assessment_and_exit_duties_required/3, ict_third_party_contract_policy_assessment_and_exit_duties_complete/3, ict_third_party_contract_policy_assessment_and_exit_duties_outstanding/3, decide_dora_ict_third_party_contract_policy_assessment_and_exit/2, dora_ict_third_party_contract_policy_assessment_and_exit_status/2, dora_ict_third_party_contract_policy_assessment_and_exit_checklist/2, dora_ict_third_party_contract_policy_assessment_and_exit_decision_resolvable/1, dora_ict_third_party_contract_policy_assessment_and_exit_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(clausal_hof, [exclude/3]).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_kernel, [dora_ict_third_party_contract_policy_assessment_and_exit_input_problems/2]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_citations, [implements/1]).

dora_ict_third_party_contract_policy_assessment_and_exit_status_values([complete, incomplete, policy_not_required, indeterminate, needs_legal_review, input_problems]).

duty(business_needs_defined_before_arrangement, policy_requires_business_needs_defined_before_arrangement, [cite(eu_reg_2024_1773_art_5_1)], always).
duty(ex_ante_risk_assessment, policy_requires_risk_assessment_before_arrangement, [cite(eu_reg_2024_1773_art_5_2)], always).
duty(provider_selection_and_assessment_process, policy_sets_out_process_for_selecting_and_assessing_providers, [cite(eu_reg_2024_1773_art_6_1)], always).
duty(assessment_of_provider_reputation_abilities_and_resources, policy_requires_assessment_of_provider_reputation_abilities_and_resources, [cite(eu_reg_2024_1773_art_6_1_a), cite(eu_reg_2024_1773_art_6_1)], always).
duty(assessment_of_provider_ability_to_follow_technological_developments, policy_requires_assessment_of_provider_ability_to_monitor_technological_developments_and_security_practices, [cite(eu_reg_2024_1773_art_6_1_b), cite(eu_reg_2024_1773_art_6_1)], always).
duty(assessment_of_provider_use_of_ict_subcontractors, policy_requires_assessment_of_provider_use_of_ict_subcontractors, [cite(eu_reg_2024_1773_art_6_1_c), cite(eu_reg_2024_1773_art_6_1)], always).
duty(assessment_of_provider_third_country_location, policy_requires_assessment_of_provider_third_country_location_and_its_risks, [cite(eu_reg_2024_1773_art_6_1_d), cite(eu_reg_2024_1773_art_6_1)], always).
duty(assessment_of_provider_consent_to_audits, policy_requires_assessment_of_provider_consent_to_effective_audits, [cite(eu_reg_2024_1773_art_6_1_e), cite(eu_reg_2024_1773_art_6_1)], always).
duty(assessment_of_provider_ethical_conduct, policy_requires_assessment_of_provider_ethical_and_socially_responsible_conduct, [cite(eu_reg_2024_1773_art_6_1_f), cite(eu_reg_2024_1773_art_6_1)], always).
duty(required_level_of_assurance, policy_specifies_required_level_of_assurance_on_provider_risk_management, [cite(eu_reg_2024_1773_art_6_2)], always).
duty(due_diligence_on_risk_mitigation_and_continuity_measures, policy_requires_due_diligence_to_assess_risk_mitigation_and_continuity_measures, [cite(eu_reg_2024_1773_art_6_2)], always).
duty(due_diligence_process_and_assurance_elements, policy_determines_due_diligence_process_and_assurance_elements, [cite(eu_reg_2024_1773_art_6_3)], always).
duty(appropriate_level_of_assurance_ensured, entity_ensures_appropriate_level_of_assurance_on_provider_performance, [cite(eu_reg_2024_1773_art_6_4)], always).
duty(conflict_of_interest_measures, policy_specifies_measures_on_conflicts_of_interest_before_arrangements, [cite(eu_reg_2024_1773_art_7_1)], always).
duty(ongoing_monitoring_of_conflicts_of_interest, policy_provides_for_ongoing_monitoring_of_conflicts_of_interest, [cite(eu_reg_2024_1773_art_7_1)], always).
duty(objective_intra_group_conditions, policy_specifies_objective_decisions_on_intra_group_conditions, [cite(eu_reg_2024_1773_art_7_2)], intra_group_services_provided).
duty(written_form_and_mandatory_contract_elements, policy_specifies_written_form_and_article_30_elements, [cite(eu_reg_2024_1773_art_8_1)], always).
duty(elements_on_other_requirements_and_law, policy_includes_elements_on_article_1_1_a_requirements_and_other_law, [cite(eu_reg_2024_1773_art_8_1)], always).
duty(access_inspection_audit_and_testing_rights, policy_specifies_rights_to_access_inspect_audit_and_test, [cite(eu_reg_2024_1773_art_8_2)], always).
duty(own_or_appointed_third_party_audit, policy_requires_use_of_own_or_appointed_third_party_audit, [cite(eu_reg_2024_1773_art_8_2_a), cite(eu_reg_2024_1773_art_8_2)], always).
duty(pooled_audits_and_testing, policy_requires_use_of_pooled_audits_and_testing, [cite(eu_reg_2024_1773_art_8_2_b), cite(eu_reg_2024_1773_art_8_2)], always).
duty(third_party_certifications, policy_requires_use_of_third_party_certifications, [cite(eu_reg_2024_1773_art_8_2_c), cite(eu_reg_2024_1773_art_8_2)], always).
duty(provider_audit_reports, policy_requires_use_of_provider_audit_reports, [cite(eu_reg_2024_1773_art_8_2_d), cite(eu_reg_2024_1773_art_8_2)], always).
duty(no_sole_reliance_on_certifications_or_reports, entity_does_not_rely_solely_on_certifications_or_audit_reports, [cite(eu_reg_2024_1773_art_8_3)], always).
duty(conditions_for_certifications_and_reports, policy_permits_certifications_and_audit_reports_only_under_conditions, [cite(eu_reg_2024_1773_art_8_3)], always).
duty(material_changes_in_signed_document, policy_ensures_material_changes_in_dated_signed_written_document, [cite(eu_reg_2024_1773_art_8_4)], always).
duty(renewal_process, policy_specifies_renewal_process, [cite(eu_reg_2024_1773_art_8_4)], always).
duty(monitoring_measures_and_indicators, policy_requires_arrangements_to_specify_monitoring_measures_and_indicators, [cite(eu_reg_2024_1773_art_9_1)], always).
duty(measures_when_service_levels_not_met, policy_specifies_measures_when_service_levels_not_met, [cite(eu_reg_2024_1773_art_9_1)], always).
duty(assessment_of_provider_performance_and_quality, policy_specifies_how_provider_performance_and_quality_are_assessed, [cite(eu_reg_2024_1773_art_9_2)], always).
duty(provider_reports, policy_ensures_provider_reports, [cite(eu_reg_2024_1773_art_9_2_a), cite(eu_reg_2024_1773_art_9_2)], always).
duty(performance_indicators_audits_and_reviews, policy_ensures_performance_assessed_with_indicators_audits_and_reviews, [cite(eu_reg_2024_1773_art_9_2_b), cite(eu_reg_2024_1773_art_9_2)], always).
duty(other_relevant_information, policy_ensures_other_relevant_information_received, [cite(eu_reg_2024_1773_art_9_2_c), cite(eu_reg_2024_1773_art_9_2)], always).
duty(notification_of_incidents, policy_ensures_notification_of_incidents, [cite(eu_reg_2024_1773_art_9_2_d), cite(eu_reg_2024_1773_art_9_2)], always).
duty(independent_review_and_compliance_audits, policy_ensures_independent_review_and_compliance_audits, [cite(eu_reg_2024_1773_art_9_2_e), cite(eu_reg_2024_1773_art_9_2)], always).
duty(documented_assessment_updating_risk_assessment, policy_specifies_assessment_documented_and_used_to_update_risk_assessment, [cite(eu_reg_2024_1773_art_9_3)], always).
duty(measures_for_provider_shortcomings, policy_establishes_measures_for_provider_shortcomings, [cite(eu_reg_2024_1773_art_9_4)], always).
duty(monitoring_of_remedial_measures, policy_specifies_monitoring_of_measures_within_defined_timeframe, [cite(eu_reg_2024_1773_art_9_4)], always).
duty(documented_exit_plan, policy_requires_documented_exit_plan_for_each_arrangement, [cite(eu_reg_2024_1773_art_10)], always).
duty(review_and_testing_of_exit_plan, policy_requires_periodic_review_and_testing_of_exit_plan, [cite(eu_reg_2024_1773_art_10)], always).
duty(exit_plan_circumstances, exit_plan_takes_into_account_listed_circumstances, [cite(eu_reg_2024_1773_art_10)], always).
duty(realistic_and_feasible_exit_plan, exit_plan_realistic_feasible_and_schedule_compatible, [cite(eu_reg_2024_1773_art_10)], always).

fixed_citations([cite(eu_reg_2024_1773_art_5_1), cite(eu_reg_2024_1773_art_5_2), cite(eu_reg_2024_1773_art_6_1), cite(eu_reg_2024_1773_art_6_2), cite(eu_reg_2024_1773_art_6_3), cite(eu_reg_2024_1773_art_6_4), cite(eu_reg_2024_1773_art_7_1), cite(eu_reg_2024_1773_art_7_2), cite(eu_reg_2024_1773_art_8_1), cite(eu_reg_2024_1773_art_8_2), cite(eu_reg_2024_1773_art_8_3), cite(eu_reg_2024_1773_art_8_4), cite(eu_reg_2024_1773_art_9_1), cite(eu_reg_2024_1773_art_9_2), cite(eu_reg_2024_1773_art_9_3), cite(eu_reg_2024_1773_art_9_4), cite(eu_reg_2024_1773_art_10)]).

key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, given(Value)) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

profile_key_order([financial_entity_is_article_16_1_entity, financial_entity_is_microenterprise, ict_services_provided_by_intra_group_service_providers|DutyKeys]) :-
    findall(DutyKey, duty(_, DutyKey, _, _), DutyKeys).

present_pairs(Profile, Pairs) :-
    profile_key_order(Keys),
    findall(Key - Value, present_pair(Profile, Keys, Key, Value), Pairs).

present_pair(Profile, Keys, Key, Value) :-
    member(Key, Keys),
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

truth_or(true, _, true).
truth_or(false, Truth, Truth).

gate(Profile, Gate) :-
    implements(eu_reg_2022_2554_art_28_2),
    implements(eu_reg_2022_2554_art_16_1),
    implements(eu_reg_2022_2554_art_28_10),
    key_state(Profile, financial_entity_is_article_16_1_entity, Article16State),
    key_state(Profile, financial_entity_is_microenterprise, MicroenterpriseState),
    gate_outcome(Article16State, MicroenterpriseState, Gate).

gate_outcome(given(true), _, exempt).
gate_outcome(absent, given(true), exempt).
gate_outcome(given(false), given(true), exempt).
gate_outcome(absent, absent, missing(financial_entity_is_article_16_1_entity)).
gate_outcome(absent, given(false), missing(financial_entity_is_article_16_1_entity)).
gate_outcome(given(false), absent, missing(financial_entity_is_microenterprise)).
gate_outcome(given(false), given(false), proceed).

trigger_state(Profile, TriggerState) :-
    implements(eu_reg_2024_1773_art_7_2),
    key_state(Profile, ict_services_provided_by_intra_group_service_providers, TriggerState).

duty_applicability(always, _, applies).
duty_applicability(intra_group_services_provided, given(true), applies).
duty_applicability(intra_group_services_provided, given(false), excluded).
duty_applicability(intra_group_services_provided, absent, open).

duty_rows(Profile, TriggerState, Rows) :-
    findall(Row, duty_row(Profile, TriggerState, Row), Rows).

duty_row(Profile, TriggerState, row(Duty, Key, Citations, Class)) :-
    implements(eu_reg_2024_1773_art_1),
    implements(eu_reg_2024_1773_art_1_a),
    duty(Duty, Key, Citations, Condition),
    duty_applicability(Condition, TriggerState, Applicability),
    key_state(Profile, Key, KeyState),
    duty_class(Applicability, KeyState, Class).

duty_class(excluded, _, irrelevant).
duty_class(applies, given(true), done).
duty_class(applies, given(false), failing).
duty_class(applies, given(unsure), unsure_applies).
duty_class(applies, absent, absent_applies).
duty_class(open, given(true), done).
duty_class(open, given(false), open_false).
duty_class(open, given(unsure), unsure_open).
duty_class(open, absent, absent_open).

row_classes(Rows, Classes) :-
    findall(Class, member(row(_, _, _, Class), Rows), Classes).

class_pending(irrelevant, false).
class_pending(done, false).
class_pending(failing, false).
class_pending(unsure_applies, true).
class_pending(absent_applies, true).
class_pending(open_false, true).
class_pending(unsure_open, true).
class_pending(absent_open, true).

pending_t([], false).
pending_t([Class|Classes], Truth) :-
    class_pending(Class, ClassPending),
    pending_t(Classes, RestPending),
    truth_or(ClassPending, RestPending, Truth).

candidates(Profile, TriggerState, Rows, Candidates) :-
    implements(eu_reg_2024_1773_art_7_2),
    key_state(Profile, policy_specifies_objective_decisions_on_intra_group_conditions, IntraGroupState),
    trigger_candidates(TriggerState, IntraGroupState, TriggerCandidates),
    findall(candidate(Key, Alone), duty_candidate(Rows, Key, Alone), DutyCandidates),
    append(TriggerCandidates, DutyCandidates, Candidates).

trigger_candidates(given(_), _, []).
trigger_candidates(absent, given(true), []).
trigger_candidates(absent, given(false), [candidate(ict_services_provided_by_intra_group_service_providers, true)]).
trigger_candidates(absent, given(unsure), [candidate(ict_services_provided_by_intra_group_service_providers, false)]).
trigger_candidates(absent, absent, [candidate(ict_services_provided_by_intra_group_service_providers, false)]).

duty_candidate(Rows, Key, Alone) :-
    member(row(_, Key, _, Class), Rows),
    class_candidate(Class, Alone).

class_candidate(absent_applies, true).
class_candidate(absent_open, false).

named_candidate(Candidates, Key) :-
    findall(AloneKey, member(candidate(AloneKey, true), Candidates), AloneKeys),
    named_from(AloneKeys, Candidates, Key).

named_from([Key|_], _, Key).
named_from([], [candidate(Key, _)|_], Key).

unsure_entries(Rows, Entries) :-
    findall(unsure(Key, Citations), unsure_row(Rows, Key, Citations), Entries).

unsure_row(Rows, Key, Citations) :-
    member(row(_, Key, Citations, Class), Rows),
    unsure_class(Class).

unsure_class(unsure_applies).
unsure_class(unsure_open).

referral_from([unsure(Key, [Citation|_])|_], Profile, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)])) :-
    implements(eu_reg_2024_1773_art_1),
    present_pairs(Profile, Pairs).

ict_third_party_contract_policy_assessment_and_exit_duties_required(Profile, Result, Citations) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems(Profile, Problems),
    required_after_check(Problems, Profile, Result, Citations).

required_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
required_after_check([], Profile, Result, Citations) :-
    gate(Profile, Gate),
    required_after_gate(Gate, Profile, Result, Citations).

required_after_gate(exempt, _, policy_not_required, [cite(eu_reg_2022_2554_art_28_2)]).
required_after_gate(missing(Key), _, indeterminate([Key]), []).
required_after_gate(proceed, Profile, Result, Citations) :-
    trigger_state(Profile, TriggerState),
    required_after_trigger(TriggerState, Result, Citations).

required_after_trigger(absent, indeterminate([ict_services_provided_by_intra_group_service_providers]), []).
required_after_trigger(given(TriggerValue), required(Duties), Citations) :-
    implements(eu_reg_2024_1773_art_7_2),
    findall(Duty, applying_duty(given(TriggerValue), Duty, _), Duties),
    findall(Paragraph, applying_duty(given(TriggerValue), _, Paragraph), Paragraphs),
    sort(Paragraphs, Citations).

applying_duty(TriggerState, Duty, Paragraph) :-
    duty(Duty, _, DutyCitations, Condition),
    duty_applicability(Condition, TriggerState, applies),
    last(DutyCitations, Paragraph).

ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, Result, Citations) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems(Profile, Problems),
    complete_after_check(Problems, Profile, Result, Citations).

complete_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
complete_after_check([], Profile, Result, Citations) :-
    gate(Profile, Gate),
    complete_after_gate(Gate, Profile, Result, Citations).

complete_after_gate(exempt, _, policy_not_required, [cite(eu_reg_2022_2554_art_28_2)]).
complete_after_gate(missing(Key), _, indeterminate([Key]), []).
complete_after_gate(proceed, Profile, Result, Citations) :-
    trigger_state(Profile, TriggerState),
    duty_rows(Profile, TriggerState, Rows),
    row_classes(Rows, Classes),
    memberd_t(failing, Classes, Failing),
    complete_after_failing(Failing, Profile, TriggerState, Rows, Classes, Result, Citations).

complete_after_failing(true, _, _, _, _, incomplete, Citations) :-
    implements(eu_reg_2024_1773_art_1),
    fixed_citations(Citations).
complete_after_failing(false, Profile, TriggerState, Rows, Classes, Result, Citations) :-
    pending_t(Classes, Pending),
    complete_after_pending(Pending, Profile, TriggerState, Rows, Result, Citations).

complete_after_pending(false, _, _, _, complete, Citations) :-
    implements(eu_reg_2024_1773_art_1),
    fixed_citations(Citations).
complete_after_pending(true, Profile, TriggerState, Rows, Result, Citations) :-
    candidates(Profile, TriggerState, Rows, Candidates),
    complete_after_candidates(Candidates, Profile, Rows, Result, Citations).

complete_after_candidates([Candidate|Candidates], _, _, indeterminate([Key]), []) :-
    named_candidate([Candidate|Candidates], Key).
complete_after_candidates([], Profile, Rows, Result, []) :-
    unsure_entries(Rows, Entries),
    referral_from(Entries, Profile, Result).

ict_third_party_contract_policy_assessment_and_exit_duties_outstanding(Profile, Result, Citations) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems(Profile, Problems),
    outstanding_after_check(Problems, Profile, Result, Citations).

outstanding_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
outstanding_after_check([], Profile, Result, Citations) :-
    gate(Profile, Gate),
    outstanding_after_gate(Gate, Profile, Result, Citations).

outstanding_after_gate(exempt, _, policy_not_required, [cite(eu_reg_2022_2554_art_28_2)]).
outstanding_after_gate(missing(Key), _, indeterminate([Key]), []).
outstanding_after_gate(proceed, Profile, Result, Citations) :-
    trigger_state(Profile, TriggerState),
    duty_rows(Profile, TriggerState, Rows),
    candidates(Profile, TriggerState, Rows, Candidates),
    outstanding_after_candidates(Candidates, Profile, Rows, Result, Citations).

outstanding_after_candidates([candidate(Key, _)|_], _, _, indeterminate([Key]), []).
outstanding_after_candidates([], Profile, Rows, Result, Citations) :-
    unsure_entries(Rows, Entries),
    outstanding_after_unsure(Entries, Profile, Rows, Result, Citations).

outstanding_after_unsure([Entry|Entries], Profile, _, Result, []) :-
    referral_from([Entry|Entries], Profile, Result).
outstanding_after_unsure([], _, Rows, Result, Citations) :-
    findall(Duty, member(row(Duty, _, _, failing), Rows), FailingDuties),
    outstanding_list(FailingDuties, Rows, Result, Citations).

outstanding_list([], _, none_outstanding, Citations) :-
    implements(eu_reg_2024_1773_art_1),
    fixed_citations(Citations).
outstanding_list([Duty|Duties], Rows, outstanding([Duty|Duties]), Citations) :-
    implements(eu_reg_2024_1773_art_1),
    findall(Citation, failing_citation(Rows, Citation), AllCitations),
    sort(AllCitations, Citations).

failing_citation(Rows, Citation) :-
    member(row(_, _, DutyCitations, failing), Rows),
    member(Citation, DutyCitations).

decide_dora_ict_third_party_contract_policy_assessment_and_exit(Profile, dora_ict_third_party_contract_policy_assessment_and_exit_verdict(Result, Citations)) :-
    ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, Result, Citations).

dora_ict_third_party_contract_policy_assessment_and_exit_status(Profile, Status) :-
    decide_dora_ict_third_party_contract_policy_assessment_and_exit(Profile, dora_ict_third_party_contract_policy_assessment_and_exit_verdict(Status, _)).

dora_ict_third_party_contract_policy_assessment_and_exit_checklist(Profile, Items) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems(Profile, []),
    gate(Profile, Gate),
    checklist_after_gate(Gate, Profile, Items).

checklist_after_gate(exempt, _, Items) :-
    findall(item(Duty, inapplicable, Citation), duty_first_citation(Duty, Citation), Items).
checklist_after_gate(missing(Key), _, Items) :-
    findall(item(Duty, unknown([Key]), Citation), duty_first_citation(Duty, Citation), Items).
checklist_after_gate(proceed, Profile, Items) :-
    trigger_state(Profile, TriggerState),
    duty_rows(Profile, TriggerState, Rows),
    findall(Item, checklist_item(Rows, Item), Items).

duty_first_citation(Duty, Citation) :-
    duty(Duty, _, [Citation|_], _).

checklist_item(Rows, item(Duty, ItemStatus, Citation)) :-
    member(row(Duty, Key, [Citation|_], Class), Rows),
    class_item_status(Class, Key, ItemStatus).

class_item_status(irrelevant, _, inapplicable).
class_item_status(done, _, met).
class_item_status(failing, _, unmet(duty_not_performed)).
class_item_status(unsure_applies, Key, unknown([Key])).
class_item_status(absent_applies, Key, unknown([Key])).
class_item_status(open_false, _, unknown([ict_services_provided_by_intra_group_service_providers])).
class_item_status(unsure_open, _, unknown([ict_services_provided_by_intra_group_service_providers])).
class_item_status(absent_open, Key, unknown([Key])).

dora_ict_third_party_contract_policy_assessment_and_exit_decision_resolvable(Profile) :-
    decide_dora_ict_third_party_contract_policy_assessment_and_exit(Profile, _).

base_profile(TriggerValue, Profile) :-
    findall(attribute(Key, true), duty(_, Key, _, _), DutyAttributes),
    Profile = [attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false), attribute(ict_services_provided_by_intra_group_service_providers, TriggerValue)|DutyAttributes].

replace_value(Profile, Key, Value, NewProfile) :-
    maplist(replaced_attribute(Key, Value), Profile, NewProfile).

replaced_attribute(Key, Value, attribute(Key, _), attribute(Key, Value)).
replaced_attribute(Key, _, attribute(OtherKey, OtherValue), attribute(OtherKey, OtherValue)) :-
    dif(Key, OtherKey).

remove_key(Profile, Key, NewProfile) :-
    exclude(has_key(Key), Profile, NewProfile).

has_key(Key, attribute(Key, _)).

test(all_duties_performed_is_complete) :-
    base_profile(true, Profile),
    findall(Result - Citations, ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, Result, Citations), Answers),
    Answers = [complete - FixedCitations],
    length(FixedCitations, 17).
test(nothing_outstanding_answers_once) :-
    base_profile(true, Profile),
    findall(Result, ict_third_party_contract_policy_assessment_and_exit_duties_outstanding(Profile, Result, _), Results),
    Results == [none_outstanding].
test(intra_group_services_bring_in_the_article_7_2_duty) :-
    base_profile(true, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_required(Profile, required(Duties), Citations),
    length(Duties, 42),
    length(Citations, 17).
test(no_intra_group_services_leave_the_article_7_2_duty_out) :-
    base_profile(false, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_required(Profile, required(Duties), Citations),
    length(Duties, 41),
    length(Citations, 16).
test(a_failing_duty_is_incomplete_and_outstanding) :-
    base_profile(false, BaseProfile),
    replace_value(BaseProfile, policy_specifies_renewal_process, false, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, incomplete, _),
    ict_third_party_contract_policy_assessment_and_exit_duties_outstanding(Profile, outstanding([renewal_process]), [cite(eu_reg_2024_1773_art_8_4)]).
test(a_failing_point_duty_cites_point_and_paragraph) :-
    base_profile(false, BaseProfile),
    replace_value(BaseProfile, policy_ensures_provider_reports, false, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_outstanding(Profile, outstanding([provider_reports]), Citations),
    sort(Citations, [cite(eu_reg_2024_1773_art_9_2), cite(eu_reg_2024_1773_art_9_2_a)]).
test(a_microenterprise_needs_no_policy) :-
    base_profile(false, BaseProfile),
    replace_value(BaseProfile, financial_entity_is_microenterprise, true, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, policy_not_required, [cite(eu_reg_2022_2554_art_28_2)]).
test(an_unstated_article_16_status_is_asked_first) :-
    ict_third_party_contract_policy_assessment_and_exit_duties_required([], indeterminate([financial_entity_is_article_16_1_entity]), []).
test(the_trigger_waits_behind_an_absent_applying_duty) :-
    base_profile(true, BaseProfile),
    remove_key(BaseProfile, ict_services_provided_by_intra_group_service_providers, WithoutTrigger),
    remove_key(WithoutTrigger, policy_specifies_objective_decisions_on_intra_group_conditions, WithoutIntraGroup),
    remove_key(WithoutIntraGroup, policy_specifies_renewal_process, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, indeterminate([policy_specifies_renewal_process]), []),
    ict_third_party_contract_policy_assessment_and_exit_duties_outstanding(Profile, indeterminate([ict_services_provided_by_intra_group_service_providers]), []).
test(a_false_intra_group_duty_brings_the_trigger_forward) :-
    base_profile(true, BaseProfile),
    remove_key(BaseProfile, ict_services_provided_by_intra_group_service_providers, WithoutTrigger),
    replace_value(WithoutTrigger, policy_specifies_objective_decisions_on_intra_group_conditions, false, IntraGroupFalse),
    remove_key(IntraGroupFalse, policy_specifies_renewal_process, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, indeterminate([ict_services_provided_by_intra_group_service_providers]), []).
test(an_unsure_judgement_goes_to_review) :-
    base_profile(false, BaseProfile),
    replace_value(BaseProfile, exit_plan_takes_into_account_listed_circumstances, unsure, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, needs_legal_review(open_textured(exit_plan_takes_into_account_listed_circumstances, cite(eu_reg_2024_1773_art_10)), [inputs_relied_on(Pairs)]), []),
    length(Pairs, 45).
test(an_unknown_key_is_refused) :-
    ict_third_party_contract_policy_assessment_and_exit_duties_required([attribute(dora_entity_type, bank)], input_problems([unknown_key(dora_entity_type)]), []).
test(the_checklist_marks_a_failing_duty) :-
    base_profile(false, BaseProfile),
    replace_value(BaseProfile, policy_specifies_renewal_process, false, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_checklist(Profile, Items),
    member(item(renewal_process, unmet(duty_not_performed), cite(eu_reg_2024_1773_art_8_4)), Items),
    member(item(objective_intra_group_conditions, inapplicable, cite(eu_reg_2024_1773_art_7_2)), Items).
test(the_verdict_is_the_complete_answer) :-
    base_profile(true, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_status(Profile, complete).

test(all_duties_performed_is_not_incomplete, fail) :-
    base_profile(true, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, incomplete, _).
test(no_intra_group_services_never_list_the_article_7_2_duty, fail) :-
    base_profile(false, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_required(Profile, required(Duties), _),
    member(objective_intra_group_conditions, Duties).
