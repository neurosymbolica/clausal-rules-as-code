% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_change_management_queries, [dora_rts_change_management_profile_keys/1, dora_rts_change_management_what_if/4, dora_rts_change_management_compliance_check/3, financial_entity_is_article_16_1_entity/0, dora_entity_type/0, significant_changes_made_to_ict_systems/0, change_procedures_verify_whether_ict_security_requirements_met/0, change_procedures_ensure_independence_of_approving_functions/0, change_roles_described_for_specifying_and_planning/0, change_roles_described_for_designing_adequate_transition/0, change_roles_described_for_controlled_testing_and_finalisation/0, change_roles_described_for_effective_quality_assurance/0, change_purpose_and_scope_documented_and_communicated/0, change_implementation_timeline_documented_and_communicated/0, change_expected_outcomes_documented_and_communicated/0, change_fall_back_procedures_and_responsibilities_identified/0, emergency_change_procedures_protocols_and_tools_provide_adequate_safeguards/0, emergency_changes_documented_reevaluated_assessed_and_approved_after_implementation/0, change_impact_on_ict_security_measures_identified_and_assessed/0, ict_systems_submitted_to_stringent_testing_simulating_stressed_conditions/0, clearing_members_clients_and_other_parties_involved_in_testing/0, users_service_providers_and_other_parties_involved_in_testing/0, verification_of_ict_security_requirements/0, independence_of_change_approval_functions/0, roles_for_specifying_and_planning_changes/0, roles_for_designing_the_transition/0, roles_for_controlled_testing_and_finalisation/0, roles_for_quality_assurance/0, documentation_of_purpose_and_scope_of_change/0, documentation_of_implementation_timeline/0, documentation_of_expected_outcomes/0, fall_back_procedures_and_responsibilities/0, management_of_emergency_changes/0, review_of_emergency_changes_after_implementation/0, impact_of_change_on_ict_security_measures/0, stringent_testing_after_significant_changes/0, central_counterparty_involvement_of_parties_in_testing/0, central_securities_depository_involvement_of_parties_in_testing/0, central_counterparty/0, central_securities_depository/0, unsure/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1, clausal_msort/2]).
:- use_module(m__eu_dora_rts_change_management_kernel, [dora_rts_change_management_input_problems/2]).
:- use_module(m__eu_dora_rts_change_management_citations, [implements/1]).
:- use_module(m__eu_dora_rts_change_management_dora_rts_change_management, [dora_rts_change_management_status/2, ict_change_management_duties_complete/3]).

financial_entity_is_article_16_1_entity.

dora_entity_type.

significant_changes_made_to_ict_systems.

change_procedures_verify_whether_ict_security_requirements_met.

change_procedures_ensure_independence_of_approving_functions.

change_roles_described_for_specifying_and_planning.

change_roles_described_for_designing_adequate_transition.

change_roles_described_for_controlled_testing_and_finalisation.

change_roles_described_for_effective_quality_assurance.

change_purpose_and_scope_documented_and_communicated.

change_implementation_timeline_documented_and_communicated.

change_expected_outcomes_documented_and_communicated.

change_fall_back_procedures_and_responsibilities_identified.

emergency_change_procedures_protocols_and_tools_provide_adequate_safeguards.

emergency_changes_documented_reevaluated_assessed_and_approved_after_implementation.

change_impact_on_ict_security_measures_identified_and_assessed.

ict_systems_submitted_to_stringent_testing_simulating_stressed_conditions.

clearing_members_clients_and_other_parties_involved_in_testing.

users_service_providers_and_other_parties_involved_in_testing.

verification_of_ict_security_requirements.

independence_of_change_approval_functions.

roles_for_specifying_and_planning_changes.

roles_for_designing_the_transition.

roles_for_controlled_testing_and_finalisation.

roles_for_quality_assurance.

documentation_of_purpose_and_scope_of_change.

documentation_of_implementation_timeline.

documentation_of_expected_outcomes.

fall_back_procedures_and_responsibilities.

management_of_emergency_changes.

review_of_emergency_changes_after_implementation.

impact_of_change_on_ict_security_measures.

stringent_testing_after_significant_changes.

central_counterparty_involvement_of_parties_in_testing.

central_securities_depository_involvement_of_parties_in_testing.

central_counterparty.

central_securities_depository.

unsure.

dora_rts_change_management_profile_keys([financial_entity_is_article_16_1_entity, dora_entity_type, significant_changes_made_to_ict_systems, change_procedures_verify_whether_ict_security_requirements_met, change_procedures_ensure_independence_of_approving_functions, change_roles_described_for_specifying_and_planning, change_roles_described_for_designing_adequate_transition, change_roles_described_for_controlled_testing_and_finalisation, change_roles_described_for_effective_quality_assurance, change_purpose_and_scope_documented_and_communicated, change_implementation_timeline_documented_and_communicated, change_expected_outcomes_documented_and_communicated, change_fall_back_procedures_and_responsibilities_identified, emergency_change_procedures_protocols_and_tools_provide_adequate_safeguards, emergency_changes_documented_reevaluated_assessed_and_approved_after_implementation, change_impact_on_ict_security_measures_identified_and_assessed, ict_systems_submitted_to_stringent_testing_simulating_stressed_conditions, clearing_members_clients_and_other_parties_involved_in_testing, users_service_providers_and_other_parties_involved_in_testing]).

dora_rts_change_management_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    clausal_is_list(Profile),
    attribute_list_override(Profile, OverriddenKey, NewValue, Hypothesis),
    dora_rts_change_management_status(Hypothesis, NewStatus).

attribute_list_override([], Key, Value, [attribute(Key, Value)]).
attribute_list_override([Element|Elements], Key, Value, Result) :-
    element_key_match_t(Element, Key, Match),
    keep_or_drop(Match, Element, Elements, Key, Value, Result).

element_key_match_t(Element, _, false) :-
    var(Element).
element_key_match_t(Element, Key, true) :-
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey == Key.
element_key_match_t(Element, Key, false) :-
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey \== Key.
element_key_match_t(Element, _, false) :-
    nonvar(Element),
    Element \= attribute(_, _).

keep_or_drop(true, _, Elements, Key, Value, Result) :-
    attribute_list_override(Elements, Key, Value, Result).
keep_or_drop(false, Element, Elements, Key, Value, [Element|Result]) :-
    attribute_list_override(Elements, Key, Value, Result).

proposed_action(rely_on_ict_change_management_procedures).
proposed_action(put_changed_ict_systems_into_operation).

dora_rts_change_management_compliance_check(Profile, Action, compliance_verdict(Action, Modality, Citations)) :-
    proposed_action(Action),
    ict_change_management_duties_complete(Profile, Result, ResultCitations),
    result_modality(Result, ResultCitations, Modality, Citations).

result_modality(complete, Citations, permitted, Citations) :-
    implements(eu_reg_2024_1774_art_17_1).
result_modality(incomplete, Citations, forbidden, Citations) :-
    implements(eu_reg_2024_1774_art_17_1).
result_modality(simplified_framework_entity, Citations, permitted, Citations) :-
    implements(eu_reg_2022_2554_art_16_1).
result_modality(indeterminate(MissingKeys), _, undetermined(indeterminate(MissingKeys)), []).
result_modality(needs_legal_review(Reason, Context), _, undetermined(needs_legal_review(Reason, Context)), []).
result_modality(input_problems(Problems), _, undetermined(input_problems(Problems)), []).

test(an_article_16_1_entity_is_permitted_to_rely_on_its_procedures) :-
    dora_rts_change_management_compliance_check([attribute(financial_entity_is_article_16_1_entity, true)], rely_on_ict_change_management_procedures, compliance_verdict(rely_on_ict_change_management_procedures, permitted, [cite(eu_reg_2022_2554_art_16_1)])).
test(a_failing_duty_forbids_relying_on_the_procedures) :-
    dora_rts_change_management_compliance_check([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, credit_institution), attribute(change_procedures_ensure_independence_of_approving_functions, false)], rely_on_ict_change_management_procedures, compliance_verdict(rely_on_ict_change_management_procedures, forbidden, Citations)),
    clausal_msort(Citations, [cite(eu_reg_2024_1774_art_17_1), cite(eu_reg_2024_1774_art_17_2)]).
test(an_absent_gate_leaves_the_action_undetermined) :-
    dora_rts_change_management_compliance_check([], put_changed_ict_systems_into_operation, compliance_verdict(put_changed_ict_systems_into_operation, undetermined(indeterminate([financial_entity_is_article_16_1_entity])), [])).
test(the_compliance_check_answers_once) :-
    findall(Verdict, dora_rts_change_management_compliance_check([attribute(financial_entity_is_article_16_1_entity, true)], rely_on_ict_change_management_procedures, Verdict), Verdicts),
    length(Verdicts, 1).
test(what_if_overrides_a_present_key) :-
    dora_rts_change_management_what_if([attribute(financial_entity_is_article_16_1_entity, false)], financial_entity_is_article_16_1_entity, true, simplified_framework_entity).
test(what_if_overrides_a_present_key_once) :-
    findall(Status, dora_rts_change_management_what_if([attribute(financial_entity_is_article_16_1_entity, false)], financial_entity_is_article_16_1_entity, true, Status), Statuses),
    Statuses == [simplified_framework_entity].
test(the_root_atoms_are_served) :-
    unsure,
    central_counterparty,
    central_securities_depository,
    dora_entity_type,
    stringent_testing_after_significant_changes.

test(a_failing_duty_is_not_permitted, fail) :-
    dora_rts_change_management_compliance_check([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, credit_institution), attribute(change_procedures_ensure_independence_of_approving_functions, false)], rely_on_ict_change_management_procedures, compliance_verdict(_, permitted, _)).
test(an_unknown_action_gets_no_verdict, fail) :-
    dora_rts_change_management_compliance_check([attribute(financial_entity_is_article_16_1_entity, true)], outsource_the_change_function, _).
