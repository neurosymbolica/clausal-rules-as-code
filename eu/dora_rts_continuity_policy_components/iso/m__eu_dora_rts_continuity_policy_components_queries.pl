% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_policy_components_queries, [dora_rts_continuity_policy_components_profile_keys/1, dora_rts_continuity_policy_components_what_if/4, dora_rts_continuity_policy_components_compliance_check/3, dora_rts_continuity_policy_components_eligibility/2, dora_rts_continuity_policy_components_justification/3, complete/0, incomplete/0, none_outstanding/0, simplified_framework_entity/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(clausal_hof, [exclude/3]).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__eu_dora_rts_continuity_policy_components_kernel, [dora_rts_continuity_policy_components_input_problems/2]).
:- use_module(m__eu_dora_rts_continuity_policy_components_citations, [implements/1]).
:- use_module(m__eu_dora_rts_continuity_policy_components_dora_rts_continuity_policy_components, [rts_continuity_policy_components_duties_required/3, rts_continuity_policy_components_duties_complete/3, dora_rts_continuity_policy_components_status/2, dora_rts_continuity_policy_components_checklist/2]).

complete.

incomplete.

none_outstanding.

simplified_framework_entity.

dora_rts_continuity_policy_components_profile_keys([financial_entity_is_article_16_1_entity, dora_entity_type, continuity_policy_describes_objectives, continuity_policy_describes_scope_including_limitations_and_exclusions, continuity_policy_describes_timeframe, continuity_policy_describes_activation_and_deactivation_criteria, continuity_policy_provides_for_governance_and_organisation, continuity_policy_provides_for_alignment_on_failure_scenarios, continuity_policy_provides_for_alignment_on_recovery_objectives, continuity_policy_provides_for_severe_disruption_plans_and_risk_based_prioritisation, continuity_policy_provides_for_development_testing_and_review_of_response_and_recovery_plans, continuity_policy_provides_for_review_of_effectiveness, continuity_policy_aligned_to_communication_policy, continuity_policy_aligned_to_communication_and_crisis_communication_actions, central_counterparty_maximum_recovery_time_not_longer_than_two_hours, central_counterparty_policy_takes_into_account_external_links_and_interdependencies, central_counterparty_continuity_arrangements_based_on_disaster_scenarios, central_counterparty_identical_secondary_processing_site, central_counterparty_secondary_business_site, central_counterparty_need_for_additional_processing_sites_considered, central_counterparty_end_of_day_procedures_and_payments_completed, central_securities_depository_policy_takes_into_account_links_and_interdependencies, central_securities_depository_recovery_time_objective_not_longer_than_two_hours, trading_venue_trading_resumable_within_or_close_to_two_hours, trading_venue_data_loss_close_to_zero, crisis_communication_plans_in_place, communication_policies_for_internal_staff_and_external_stakeholders, staff_communication_policies_differentiate_between_staff, person_tasked_with_communication_strategy_and_public_and_media_function]).

dora_rts_continuity_policy_components_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    clausal_is_list(Profile),
    exclude(attribute_has_key(OverriddenKey), Profile, OtherAttributes),
    append(OtherAttributes, [attribute(OverriddenKey, NewValue)], Hypothesis),
    dora_rts_continuity_policy_components_status(Hypothesis, NewStatus).

attribute_has_key(Key, attribute(ElementKey, _)) :-
    ElementKey == Key.

dora_rts_continuity_policy_components_compliance_check(Profile, Action, compliance(Status, Citations)) :-
    rts_continuity_policy_components_duties_required(Profile, Result, RequiredCitations),
    action_verdict(Result, Action, RequiredCitations, Status, Citations).

action_verdict(required(DutyAtoms), adopt_policy_omitting(DutyAtom), RequiredCitations, Status, RequiredCitations) :-
    implements(eu_reg_2024_1774_art_24_1),
    memberd_t(DutyAtom, DutyAtoms, Applies),
    omission_status(Applies, Status).
action_verdict(required(_), adopt_policy_including_all_applying_duties, RequiredCitations, permitted, RequiredCitations) :-
    implements(eu_reg_2024_1774_art_24_1).
action_verdict(simplified_framework_entity, _, GateCitations, simplified_framework_entity, GateCitations) :-
    implements(eu_reg_2022_2554_art_16_1).
action_verdict(indeterminate(MissingKeys), _, _, indeterminate(MissingKeys), []).
action_verdict(input_problems(Problems), _, _, input_problems(Problems), []).

omission_status(true, forbidden).
omission_status(false, permitted).

dora_rts_continuity_policy_components_eligibility(Profile, eligibility(Result, Checklist)) :-
    rts_continuity_policy_components_duties_complete(Profile, Result, _Citations),
    result_checklist(Result, Profile, Checklist).

result_checklist(input_problems(_), _, []).
result_checklist(complete, Profile, Checklist) :-
    dora_rts_continuity_policy_components_checklist(Profile, Checklist).
result_checklist(incomplete, Profile, Checklist) :-
    dora_rts_continuity_policy_components_checklist(Profile, Checklist).
result_checklist(simplified_framework_entity, Profile, Checklist) :-
    dora_rts_continuity_policy_components_checklist(Profile, Checklist).
result_checklist(indeterminate(_), Profile, Checklist) :-
    dora_rts_continuity_policy_components_checklist(Profile, Checklist).
result_checklist(needs_legal_review(_, _), Profile, Checklist) :-
    dora_rts_continuity_policy_components_checklist(Profile, Checklist).

dora_rts_continuity_policy_components_justification(Profile, ItemId, Citations) :-
    dora_rts_continuity_policy_components_checklist(Profile, Items),
    member(item(ItemId, _, Citations), Items).

test(omitting_an_applying_duty_is_forbidden) :-
    dora_rts_continuity_policy_components_compliance_check([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, credit_institution)], adopt_policy_omitting(crisis_communication_plans), compliance(forbidden, [_|_])).
test(omitting_a_trading_venue_duty_is_permitted_for_a_credit_institution) :-
    dora_rts_continuity_policy_components_compliance_check([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, credit_institution)], adopt_policy_omitting(trading_venue_data_loss), compliance(permitted, _)).
test(omitting_a_trading_venue_duty_is_forbidden_for_a_trading_venue) :-
    dora_rts_continuity_policy_components_compliance_check([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, trading_venue)], adopt_policy_omitting(trading_venue_data_loss), compliance(forbidden, _)).
test(including_every_duty_is_permitted) :-
    dora_rts_continuity_policy_components_compliance_check([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, central_counterparty)], adopt_policy_including_all_applying_duties, compliance(permitted, _)).
test(gate_true_compliance_is_simplified_framework_entity) :-
    dora_rts_continuity_policy_components_compliance_check([attribute(financial_entity_is_article_16_1_entity, true)], adopt_policy_omitting(crisis_communication_plans), compliance(simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)])).
test(type_absent_compliance_asks_for_the_type) :-
    dora_rts_continuity_policy_components_compliance_check([attribute(financial_entity_is_article_16_1_entity, false)], adopt_policy_omitting(crisis_communication_plans), compliance(indeterminate([dora_entity_type]), [])).
test(compliance_check_answers_once) :-
    findall(Verdict, dora_rts_continuity_policy_components_compliance_check([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, credit_institution)], adopt_policy_omitting(crisis_communication_plans), Verdict), Verdicts),
    length(Verdicts, 1).
test(eligibility_of_an_empty_profile_is_indeterminate_with_a_checklist) :-
    dora_rts_continuity_policy_components_eligibility([], eligibility(indeterminate([financial_entity_is_article_16_1_entity]), [_|_])).
test(eligibility_of_a_gate_entity_is_simplified_framework_entity) :-
    dora_rts_continuity_policy_components_eligibility([attribute(financial_entity_is_article_16_1_entity, true)], eligibility(simplified_framework_entity, [_|_])).
test(eligibility_with_an_input_problem_has_no_checklist) :-
    dora_rts_continuity_policy_components_eligibility([attribute(financial_entity_is_microenterprise, true)], eligibility(input_problems([unknown_key(financial_entity_is_microenterprise)]), [])).
test(justification_of_the_gate_cites_article_16_1) :-
    dora_rts_continuity_policy_components_justification([attribute(financial_entity_is_article_16_1_entity, true)], article_16_1_gate, [cite(eu_reg_2022_2554_art_16_1)]).
test(what_if_the_gate_is_true) :-
    dora_rts_continuity_policy_components_what_if([], financial_entity_is_article_16_1_entity, true, simplified_framework_entity).
test(what_if_the_gate_is_false_asks_for_the_first_always_duty) :-
    dora_rts_continuity_policy_components_what_if([attribute(financial_entity_is_article_16_1_entity, true)], financial_entity_is_article_16_1_entity, false, indeterminate([continuity_policy_describes_objectives])).
test(result_atoms_are_defined) :-
    complete,
    incomplete,
    none_outstanding,
    simplified_framework_entity.
test(result_constructors_build_and_destructure) :-
    Result = outstanding([crisis_communication_plans]),
    Result = outstanding(Duties),
    Duties == [crisis_communication_plans].

test(omitting_an_applying_duty_is_not_permitted, fail) :-
    dora_rts_continuity_policy_components_compliance_check([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, credit_institution)], adopt_policy_omitting(crisis_communication_plans), compliance(permitted, _)).
