% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_policy_components_dora_rts_continuity_policy_components, [decide_dora_rts_continuity_policy_components/2, dora_rts_continuity_policy_components_status/2, dora_rts_continuity_policy_components_checklist/2, dora_rts_continuity_policy_components_decision_resolvable/1, dora_rts_continuity_policy_components_status_values/1, rts_continuity_policy_components_duties_required/3, rts_continuity_policy_components_duties_complete/3, rts_continuity_policy_components_duties_outstanding/3, complete/0, incomplete/0, none_outstanding/0, simplified_framework_entity/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2, not_member/2]).
:- use_module(m__eu_dora_rts_continuity_policy_components_kernel, [dora_rts_continuity_policy_components_input_problems/2, dora_rts_continuity_policy_components_key_order/1]).
:- use_module(m__eu_dora_rts_continuity_policy_components_citations, [implements/1]).

complete.

incomplete.

none_outstanding.

simplified_framework_entity.

dora_rts_continuity_policy_components_status_values([complete, incomplete, simplified_framework_entity]).

fixed_citations([cite(eu_reg_2024_1774_art_24_1), cite(eu_reg_2024_1774_art_24_2), cite(eu_reg_2024_1774_art_24_3), cite(eu_reg_2024_1774_art_24_4), cite(eu_reg_2022_2554_art_14_1), cite(eu_reg_2022_2554_art_14_2), cite(eu_reg_2022_2554_art_14_3)]).

continuity_duty(description_of_continuity_policy_objectives, continuity_policy_describes_objectives, always, [cite(eu_reg_2024_1774_art_24_1_a_i), cite(eu_reg_2024_1774_art_24_1)]).
continuity_duty(description_of_continuity_scope, continuity_policy_describes_scope_including_limitations_and_exclusions, always, [cite(eu_reg_2024_1774_art_24_1_a_ii), cite(eu_reg_2024_1774_art_24_1)]).
continuity_duty(description_of_continuity_timeframe, continuity_policy_describes_timeframe, always, [cite(eu_reg_2024_1774_art_24_1_a_iii), cite(eu_reg_2024_1774_art_24_1)]).
continuity_duty(description_of_activation_and_deactivation_criteria, continuity_policy_describes_activation_and_deactivation_criteria, always, [cite(eu_reg_2024_1774_art_24_1_a_iv), cite(eu_reg_2024_1774_art_24_1)]).
continuity_duty(provisions_on_governance_and_organisation, continuity_policy_provides_for_governance_and_organisation, always, [cite(eu_reg_2024_1774_art_24_1_b_i), cite(eu_reg_2024_1774_art_24_1)]).
continuity_duty(provisions_on_alignment_on_failure_scenarios, continuity_policy_provides_for_alignment_on_failure_scenarios, always, [cite(eu_reg_2024_1774_art_24_1_b_ii_1), cite(eu_reg_2024_1774_art_24_1)]).
continuity_duty(provisions_on_alignment_on_recovery_objectives, continuity_policy_provides_for_alignment_on_recovery_objectives, always, [cite(eu_reg_2024_1774_art_24_1_b_ii_2), cite(eu_reg_2024_1774_art_24_1)]).
continuity_duty(provisions_on_severe_disruption_plans_and_prioritisation, continuity_policy_provides_for_severe_disruption_plans_and_risk_based_prioritisation, always, [cite(eu_reg_2024_1774_art_24_1_b_iii), cite(eu_reg_2024_1774_art_24_1)]).
continuity_duty(provisions_on_response_and_recovery_plans, continuity_policy_provides_for_development_testing_and_review_of_response_and_recovery_plans, always, [cite(eu_reg_2024_1774_art_24_1_b_iv), cite(eu_reg_2024_1774_art_24_1)]).
continuity_duty(provisions_on_review_of_effectiveness, continuity_policy_provides_for_review_of_effectiveness, always, [cite(eu_reg_2024_1774_art_24_1_b_v), cite(eu_reg_2024_1774_art_24_1)]).
continuity_duty(alignment_to_communication_policy, continuity_policy_aligned_to_communication_policy, always, [cite(eu_reg_2024_1774_art_24_1_b_vi_1), cite(eu_reg_2024_1774_art_24_1)]).
continuity_duty(alignment_to_communication_and_crisis_communication_actions, continuity_policy_aligned_to_communication_and_crisis_communication_actions, always, [cite(eu_reg_2024_1774_art_24_1_b_vi_2), cite(eu_reg_2024_1774_art_24_1)]).
continuity_duty(central_counterparty_maximum_recovery_time, central_counterparty_maximum_recovery_time_not_longer_than_two_hours, central_counterparty, [cite(eu_reg_2024_1774_art_24_2_a), cite(eu_reg_2024_1774_art_24_2)]).
continuity_duty(central_counterparty_external_links_and_interdependencies, central_counterparty_policy_takes_into_account_external_links_and_interdependencies, central_counterparty, [cite(eu_reg_2024_1774_art_24_2_b), cite(eu_reg_2024_1774_art_24_2)]).
continuity_duty(central_counterparty_disaster_scenario_arrangements, central_counterparty_continuity_arrangements_based_on_disaster_scenarios, central_counterparty, [cite(eu_reg_2024_1774_art_24_2_c_i), cite(eu_reg_2024_1774_art_24_2)]).
continuity_duty(central_counterparty_secondary_processing_site, central_counterparty_identical_secondary_processing_site, central_counterparty, [cite(eu_reg_2024_1774_art_24_2_c_ii), cite(eu_reg_2024_1774_art_24_2)]).
continuity_duty(central_counterparty_access_to_secondary_business_site, central_counterparty_secondary_business_site, central_counterparty, [cite(eu_reg_2024_1774_art_24_2_c_iii), cite(eu_reg_2024_1774_art_24_2)]).
continuity_duty(central_counterparty_additional_processing_sites, central_counterparty_need_for_additional_processing_sites_considered, central_counterparty, [cite(eu_reg_2024_1774_art_24_2_c_iv), cite(eu_reg_2024_1774_art_24_2)]).
continuity_duty(central_counterparty_end_of_day_procedures_and_payments, central_counterparty_end_of_day_procedures_and_payments_completed, central_counterparty, [cite(eu_reg_2024_1774_art_24_2)]).
continuity_duty(central_securities_depository_links_and_interdependencies, central_securities_depository_policy_takes_into_account_links_and_interdependencies, central_securities_depository, [cite(eu_reg_2024_1774_art_24_3_a), cite(eu_reg_2024_1774_art_24_3)]).
continuity_duty(central_securities_depository_recovery_time_objective, central_securities_depository_recovery_time_objective_not_longer_than_two_hours, central_securities_depository, [cite(eu_reg_2024_1774_art_24_3_b), cite(eu_reg_2024_1774_art_24_3)]).
continuity_duty(trading_venue_resumption_of_trading, trading_venue_trading_resumable_within_or_close_to_two_hours, trading_venue, [cite(eu_reg_2024_1774_art_24_4_a), cite(eu_reg_2024_1774_art_24_4)]).
continuity_duty(trading_venue_data_loss, trading_venue_data_loss_close_to_zero, trading_venue, [cite(eu_reg_2024_1774_art_24_4_b), cite(eu_reg_2024_1774_art_24_4)]).
continuity_duty(crisis_communication_plans, crisis_communication_plans_in_place, always, [cite(eu_reg_2022_2554_art_14_1)]).
continuity_duty(communication_policies, communication_policies_for_internal_staff_and_external_stakeholders, always, [cite(eu_reg_2022_2554_art_14_2)]).
continuity_duty(differentiation_of_staff_in_communication_policies, staff_communication_policies_differentiate_between_staff, always, [cite(eu_reg_2022_2554_art_14_2)]).
continuity_duty(communication_strategy_and_public_and_media_function, person_tasked_with_communication_strategy_and_public_and_media_function, always, [cite(eu_reg_2022_2554_art_14_3)]).

key_state(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).
key_state(Profile, ProfileKey, given(Value)) :-
    profile_get(Profile, ProfileKey, Value).

open_condition(holds).
open_condition(open).

not_true(given(false)).
not_true(given(unsure)).
not_true(absent).

decides_alone(holds, true).
decides_alone(open, false).

first_element([Element|_], Element).

first_pair([ProfileKey - Citation|_], ProfileKey, Citation).

candidate_key(candidate(ProfileKey, _), ProfileKey).

first_in_key_order(CandidateKeys, ProfileKey) :-
    dora_rts_continuity_policy_components_key_order(Order),
    findall(OrderedKey, (member(OrderedKey, Order), member(OrderedKey, CandidateKeys)), OrderedKeys),
    first_element(OrderedKeys, ProfileKey).

relied_pairs(Profile, Pairs) :-
    dora_rts_continuity_policy_components_key_order(Order),
    findall(ProfileKey - Value, (member(ProfileKey, Order), profile_get(Profile, ProfileKey, Value)), Pairs).

policy_stage(Profile, problems([Problem|Problems])) :-
    dora_rts_continuity_policy_components_input_problems(Profile, [Problem|Problems]).
policy_stage(Profile, Stage) :-
    dora_rts_continuity_policy_components_input_problems(Profile, []),
    key_state(Profile, financial_entity_is_article_16_1_entity, GateState),
    gate_stage(GateState, Profile, Stage).

gate_stage(given(true), _, simplified_framework) :-
    implements(eu_reg_2022_2554_art_16_1),
    implements(eu_reg_2022_2554_art_15_d),
    implements(eu_reg_2024_1774_art_28_1).
gate_stage(absent, _, gate_missing) :-
    implements(eu_reg_2022_2554_art_16_1).
gate_stage(given(false), Profile, duties(TypeState, DutyRows)) :-
    implements(eu_reg_2022_2554_art_16_1),
    key_state(Profile, dora_entity_type, TypeState),
    duty_rows(Profile, TypeState, DutyRows).

duty_rows(Profile, TypeState, DutyRows) :-
    findall(duty(DutyName, ProfileKey, Condition, Citations), continuity_duty(DutyName, ProfileKey, Condition, Citations), Duties),
    maplist(duty_row(Profile, TypeState), Duties, DutyRows).

duty_row(Profile, TypeState, duty(DutyName, ProfileKey, Condition, Citations), duty_row(DutyName, ProfileKey, Condition, ConditionStatus, KeyState, Citations)) :-
    condition_status(Condition, TypeState, ConditionStatus),
    key_state(Profile, ProfileKey, KeyState).

condition_status(always, _, holds) :-
    implements(eu_reg_2024_1774_art_24_1).
condition_status(central_counterparty, absent, open) :-
    implements(eu_reg_2024_1774_art_24_2).
condition_status(central_counterparty, given(central_counterparty), holds) :-
    implements(eu_reg_2024_1774_art_24_2).
condition_status(central_counterparty, given(EntityType), fails) :-
    implements(eu_reg_2024_1774_art_24_2),
    dif(EntityType, central_counterparty).
condition_status(central_securities_depository, absent, open) :-
    implements(eu_reg_2024_1774_art_24_3).
condition_status(central_securities_depository, given(central_securities_depository), holds) :-
    implements(eu_reg_2024_1774_art_24_3).
condition_status(central_securities_depository, given(EntityType), fails) :-
    implements(eu_reg_2024_1774_art_24_3),
    dif(EntityType, central_securities_depository).
condition_status(trading_venue, absent, open) :-
    implements(eu_reg_2024_1774_art_24_4).
condition_status(trading_venue, given(trading_venue), holds) :-
    implements(eu_reg_2024_1774_art_24_4).
condition_status(trading_venue, given(EntityType), fails) :-
    implements(eu_reg_2024_1774_art_24_4),
    dif(EntityType, trading_venue).

failing_duties(DutyRows, Failing) :-
    implements(eu_reg_2024_1774_art_24_1),
    findall(DutyName, member(duty_row(DutyName, _, _, holds, given(false), _), DutyRows), Failing).

applying_duties(DutyRows, Duties) :-
    implements(eu_reg_2024_1774_art_24_1),
    findall(DutyName, member(duty_row(DutyName, _, _, holds, _, _), DutyRows), Duties).

applying_paragraphs(DutyRows, Citations) :-
    implements(eu_reg_2024_1774_art_24_1),
    findall(Paragraph, (member(duty_row(_, _, _, holds, _, DutyCitations), DutyRows), last(DutyCitations, Paragraph)), Paragraphs),
    sort(Paragraphs, Citations).

open_keys_not_true(DutyRows, NotTrueKeys) :-
    findall(ProfileKey, (member(duty_row(_, ProfileKey, _, ConditionStatus, KeyState, _), DutyRows), open_condition(ConditionStatus), not_true(KeyState)), NotTrueKeys).

false_conditions(DutyRows, FalseConditions) :-
    findall(Condition, member(duty_row(_, _, Condition, _, given(false), _), DutyRows), Conditions),
    sort(Conditions, FalseConditions).

condition_unblocked(always, _) :-
    implements(eu_reg_2024_1774_art_24_1).
condition_unblocked(Condition, FalseConditions) :-
    implements(eu_reg_2024_1774_art_24_2),
    dif(Condition, always),
    not_member(Condition, FalseConditions).

type_candidates(given(_), _, []).
type_candidates(absent, DutyRows, Candidates) :-
    implements(eu_reg_2024_1774_art_24_2),
    findall(ProfileKey, (member(duty_row(_, ProfileKey, Condition, _, KeyState, _), DutyRows), dif(Condition, always), not_true(KeyState)), NotTrueTypeKeys),
    findall(FalseKey, (member(duty_row(_, FalseKey, FalseCondition, _, given(false), _), DutyRows), dif(FalseCondition, always)), FalseTypeKeys),
    type_candidate(NotTrueTypeKeys, FalseTypeKeys, Candidates).

type_candidate([], _, []).
type_candidate([_|_], [], [candidate(dora_entity_type, false)]).
type_candidate([_|_], [_|_], [candidate(dora_entity_type, true)]).

absent_duty_candidates(DutyRows, FalseConditions, Candidates) :-
    findall(candidate(ProfileKey, DecidesAlone), (member(duty_row(_, ProfileKey, Condition, ConditionStatus, absent, _), DutyRows), open_condition(ConditionStatus), condition_unblocked(Condition, FalseConditions), decides_alone(ConditionStatus, DecidesAlone)), Candidates).

unsure_candidates(DutyRows, FalseConditions, Unsure) :-
    findall(ProfileKey - Citation, (member(duty_row(_, ProfileKey, Condition, ConditionStatus, given(unsure), [Citation|_]), DutyRows), open_condition(ConditionStatus), condition_unblocked(Condition, FalseConditions)), Unsure).

named_candidate(Candidates, ProfileKey) :-
    findall(AloneKey, member(candidate(AloneKey, true), Candidates), AloneKeys),
    named_among(AloneKeys, Candidates, ProfileKey).

named_among([], Candidates, ProfileKey) :-
    maplist(candidate_key, Candidates, CandidateKeys),
    first_in_key_order(CandidateKeys, ProfileKey).
named_among([AloneKey|AloneKeys], _, ProfileKey) :-
    first_in_key_order([AloneKey|AloneKeys], ProfileKey).

rts_continuity_policy_components_duties_required(Profile, Result, Citations) :-
    policy_stage(Profile, Stage),
    required_answer(Stage, Result, Citations).

required_answer(problems(Problems), input_problems(Problems), []).
required_answer(simplified_framework, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    implements(eu_reg_2022_2554_art_16_1).
required_answer(gate_missing, indeterminate([financial_entity_is_article_16_1_entity]), []) :-
    implements(eu_reg_2022_2554_art_16_1).
required_answer(duties(absent, _), indeterminate([dora_entity_type]), []) :-
    implements(eu_reg_2024_1774_art_24_2).
required_answer(duties(given(_), DutyRows), required(Duties), Citations) :-
    implements(eu_reg_2024_1774_art_24_1),
    applying_duties(DutyRows, Duties),
    applying_paragraphs(DutyRows, Citations).

rts_continuity_policy_components_duties_complete(Profile, Result, Citations) :-
    policy_stage(Profile, Stage),
    complete_answer(Stage, Profile, Result, Citations).

complete_answer(problems(Problems), _, input_problems(Problems), []).
complete_answer(simplified_framework, _, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    implements(eu_reg_2022_2554_art_16_1).
complete_answer(gate_missing, _, indeterminate([financial_entity_is_article_16_1_entity]), []) :-
    implements(eu_reg_2022_2554_art_16_1).
complete_answer(duties(TypeState, DutyRows), Profile, Result, Citations) :-
    failing_duties(DutyRows, Failing),
    complete_after_failing(Failing, TypeState, DutyRows, Profile, Result, Citations).

complete_after_failing([_|_], _, _, _, incomplete, Citations) :-
    implements(eu_reg_2024_1774_art_24_1),
    fixed_citations(Citations).
complete_after_failing([], TypeState, DutyRows, Profile, Result, Citations) :-
    open_keys_not_true(DutyRows, NotTrueKeys),
    complete_after_open(NotTrueKeys, TypeState, DutyRows, Profile, Result, Citations).

complete_after_open([], _, _, _, complete, Citations) :-
    implements(eu_reg_2024_1774_art_24_1),
    fixed_citations(Citations).
complete_after_open([_|_], TypeState, DutyRows, Profile, Result, Citations) :-
    false_conditions(DutyRows, FalseConditions),
    type_candidates(TypeState, DutyRows, TypeCandidates),
    absent_duty_candidates(DutyRows, FalseConditions, DutyCandidates),
    append(TypeCandidates, DutyCandidates, Candidates),
    complete_after_absent(Candidates, DutyRows, FalseConditions, Profile, Result, Citations).

complete_after_absent([Candidate|Candidates], _, _, _, indeterminate([ProfileKey]), []) :-
    implements(eu_reg_2024_1774_art_24_1),
    named_candidate([Candidate|Candidates], ProfileKey).
complete_after_absent([], DutyRows, FalseConditions, Profile, needs_legal_review(open_textured(ProfileKey, Citation), [inputs_relied_on(Pairs)]), []) :-
    implements(eu_reg_2024_1774_art_24_1),
    unsure_candidates(DutyRows, FalseConditions, Unsure),
    first_pair(Unsure, ProfileKey, Citation),
    relied_pairs(Profile, Pairs).

rts_continuity_policy_components_duties_outstanding(Profile, Result, Citations) :-
    policy_stage(Profile, Stage),
    outstanding_answer(Stage, Profile, Result, Citations).

outstanding_answer(problems(Problems), _, input_problems(Problems), []).
outstanding_answer(simplified_framework, _, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    implements(eu_reg_2022_2554_art_16_1).
outstanding_answer(gate_missing, _, indeterminate([financial_entity_is_article_16_1_entity]), []) :-
    implements(eu_reg_2022_2554_art_16_1).
outstanding_answer(duties(TypeState, DutyRows), Profile, Result, Citations) :-
    type_candidates(TypeState, DutyRows, TypeCandidates),
    maplist(candidate_key, TypeCandidates, TypeKeys),
    findall(ProfileKey, (member(duty_row(_, ProfileKey, _, ConditionStatus, absent, _), DutyRows), open_condition(ConditionStatus)), DutyKeys),
    append(TypeKeys, DutyKeys, AbsentKeys),
    outstanding_after_absent(AbsentKeys, DutyRows, Profile, Result, Citations).

outstanding_after_absent([ProfileKey|_], _, _, indeterminate([ProfileKey]), []) :-
    implements(eu_reg_2024_1774_art_24_1).
outstanding_after_absent([], DutyRows, Profile, Result, Citations) :-
    findall(ProfileKey - Citation, (member(duty_row(_, ProfileKey, _, ConditionStatus, given(unsure), [Citation|_]), DutyRows), open_condition(ConditionStatus)), Unsure),
    outstanding_after_unsure(Unsure, DutyRows, Profile, Result, Citations).

outstanding_after_unsure([ProfileKey - Citation|_], _, Profile, needs_legal_review(open_textured(ProfileKey, Citation), [inputs_relied_on(Pairs)]), []) :-
    implements(eu_reg_2024_1774_art_24_1),
    relied_pairs(Profile, Pairs).
outstanding_after_unsure([], DutyRows, _, Result, Citations) :-
    failing_duties(DutyRows, Failing),
    outstanding_final(Failing, DutyRows, Result, Citations).

outstanding_final([], _, none_outstanding, Citations) :-
    implements(eu_reg_2024_1774_art_24_1),
    fixed_citations(Citations).
outstanding_final([DutyName|Duties], DutyRows, outstanding([DutyName|Duties]), Citations) :-
    implements(eu_reg_2024_1774_art_24_1),
    findall(Citation, (member(duty_row(_, _, _, holds, given(false), DutyCitations), DutyRows), member(Citation, DutyCitations)), AllCitations),
    sort(AllCitations, Citations).

decide_dora_rts_continuity_policy_components(Profile, dora_rts_continuity_policy_components_verdict(Status, Citations)) :-
    rts_continuity_policy_components_duties_complete(Profile, Status, Citations).

dora_rts_continuity_policy_components_status(Profile, Status) :-
    decide_dora_rts_continuity_policy_components(Profile, dora_rts_continuity_policy_components_verdict(Status, _Citations)).

dora_rts_continuity_policy_components_checklist(Profile, Items) :-
    policy_stage(Profile, Stage),
    checklist_items(Stage, Items).

checklist_items(problems(Problems), [item(input_check, unmet(input_problems(Problems)), [])]).
checklist_items(simplified_framework, [item(article_16_1_entity, met, [cite(eu_reg_2022_2554_art_16_1)])]) :-
    implements(eu_reg_2022_2554_art_16_1).
checklist_items(gate_missing, [item(article_16_1_entity, unknown([financial_entity_is_article_16_1_entity]), [cite(eu_reg_2022_2554_art_16_1)])]) :-
    implements(eu_reg_2022_2554_art_16_1).
checklist_items(duties(_, DutyRows), Items) :-
    maplist(duty_item, DutyRows, Items).

duty_item(duty_row(DutyName, ProfileKey, _, ConditionStatus, KeyState, Citations), item(DutyName, Status, Citations)) :-
    item_status(ConditionStatus, KeyState, ProfileKey, Status).

item_status(fails, _, _, inapplicable) :-
    implements(eu_reg_2024_1774_art_24_2).
item_status(holds, given(true), _, met) :-
    implements(eu_reg_2024_1774_art_24_1).
item_status(open, given(true), _, met) :-
    implements(eu_reg_2024_1774_art_24_1).
item_status(holds, given(false), _, unmet(duty_not_performed)) :-
    implements(eu_reg_2024_1774_art_24_1).
item_status(open, given(false), _, unknown([dora_entity_type])) :-
    implements(eu_reg_2024_1774_art_24_2).
item_status(holds, given(unsure), ProfileKey, unknown([ProfileKey])) :-
    implements(eu_reg_2024_1774_art_24_1).
item_status(open, given(unsure), ProfileKey, unknown([ProfileKey])) :-
    implements(eu_reg_2024_1774_art_24_1).
item_status(holds, absent, ProfileKey, unknown([ProfileKey])) :-
    implements(eu_reg_2024_1774_art_24_1).
item_status(open, absent, ProfileKey, unknown([ProfileKey])) :-
    implements(eu_reg_2024_1774_art_24_1).

dora_rts_continuity_policy_components_decision_resolvable(Profile) :-
    decide_dora_rts_continuity_policy_components(Profile, _Verdict).

fixture_profile(GateValue, EntityType, Profile) :-
    findall(attribute(ProfileKey, true), continuity_duty(_, ProfileKey, always, _), AlwaysAttributes),
    Profile = [attribute(financial_entity_is_article_16_1_entity, GateValue), attribute(dora_entity_type, EntityType)|AlwaysAttributes].

fixture_untyped_profile(Profile) :-
    findall(attribute(ProfileKey, true), continuity_duty(_, ProfileKey, always, _), AlwaysAttributes),
    Profile = [attribute(financial_entity_is_article_16_1_entity, false)|AlwaysAttributes].

fixture_counterparty_attributes(EndOfDayValue, [attribute(central_counterparty_maximum_recovery_time_not_longer_than_two_hours, true), attribute(central_counterparty_policy_takes_into_account_external_links_and_interdependencies, true), attribute(central_counterparty_continuity_arrangements_based_on_disaster_scenarios, true), attribute(central_counterparty_identical_secondary_processing_site, true), attribute(central_counterparty_secondary_business_site, true), attribute(central_counterparty_need_for_additional_processing_sites_considered, true), attribute(central_counterparty_end_of_day_procedures_and_payments_completed, EndOfDayValue)]).

with_value(ProfileKey, Value, ProfileIn, ProfileOut) :-
    maplist(replaced_value(ProfileKey, Value), ProfileIn, ProfileOut).

replaced_value(ProfileKey, Value, attribute(ProfileKey, _), attribute(ProfileKey, Value)).
replaced_value(ProfileKey, _, attribute(OtherKey, OtherValue), attribute(OtherKey, OtherValue)) :-
    dif(ProfileKey, OtherKey).

without_key(_, [], []).
without_key(ProfileKey, [attribute(ProfileKey, _)|Remaining], ProfileOut) :-
    without_key(ProfileKey, Remaining, ProfileOut).
without_key(ProfileKey, [attribute(OtherKey, OtherValue)|Remaining], [attribute(OtherKey, OtherValue)|ProfileOut]) :-
    dif(ProfileKey, OtherKey),
    without_key(ProfileKey, Remaining, ProfileOut).

test(gate_true_is_simplified_framework_entity) :-
    rts_continuity_policy_components_duties_complete([attribute(financial_entity_is_article_16_1_entity, true)], simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_absent_is_asked_first) :-
    rts_continuity_policy_components_duties_required([attribute(dora_entity_type, trading_venue)], indeterminate([financial_entity_is_article_16_1_entity]), []).
test(unsure_gate_is_an_input_problem) :-
    rts_continuity_policy_components_duties_outstanding([attribute(financial_entity_is_article_16_1_entity, unsure)], input_problems([wrong_type(financial_entity_is_article_16_1_entity)]), []).
test(type_absent_required_asks_the_type) :-
    rts_continuity_policy_components_duties_required([attribute(financial_entity_is_article_16_1_entity, false)], indeterminate([dora_entity_type]), []).
test(credit_institution_has_sixteen_duties) :-
    fixture_profile(false, credit_institution, Profile),
    findall(Result - Citations, rts_continuity_policy_components_duties_required(Profile, Result, Citations), [required(Duties) - Citations]),
    length(Duties, 16),
    sort(Citations, SortedCitations),
    sort([cite(eu_reg_2024_1774_art_24_1), cite(eu_reg_2022_2554_art_14_1), cite(eu_reg_2022_2554_art_14_2), cite(eu_reg_2022_2554_art_14_3)], SortedCitations).
test(central_counterparty_has_twenty_three_duties) :-
    fixture_profile(false, central_counterparty, Profile),
    rts_continuity_policy_components_duties_required(Profile, required(Duties), _),
    length(Duties, 23),
    last(Duties, communication_strategy_and_public_and_media_function).
test(credit_institution_all_true_is_complete_once) :-
    fixture_profile(false, credit_institution, Profile),
    findall(Result, rts_continuity_policy_components_duties_complete(Profile, Result, _), [complete]).
test(credit_institution_all_true_has_none_outstanding) :-
    fixture_profile(false, credit_institution, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, none_outstanding, Citations),
    length(Citations, 7).
test(false_end_of_day_is_incomplete_before_absent_keys) :-
    fixture_profile(false, central_counterparty, BaseProfile),
    append(BaseProfile, [attribute(central_counterparty_end_of_day_procedures_and_payments_completed, false)], Profile),
    rts_continuity_policy_components_duties_complete(Profile, incomplete, _).
test(outstanding_asks_absent_key_despite_false_key) :-
    fixture_profile(false, central_counterparty, BaseProfile),
    append(BaseProfile, [attribute(central_counterparty_end_of_day_procedures_and_payments_completed, false)], Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, indeterminate([central_counterparty_maximum_recovery_time_not_longer_than_two_hours]), []).
test(outstanding_end_of_day_cites_its_paragraph) :-
    fixture_profile(false, central_counterparty, BaseProfile),
    fixture_counterparty_attributes(false, CounterpartyAttributes),
    append(BaseProfile, CounterpartyAttributes, Profile),
    findall(Result - Citations, rts_continuity_policy_components_duties_outstanding(Profile, Result, Citations), [outstanding([central_counterparty_end_of_day_procedures_and_payments]) - [cite(eu_reg_2024_1774_art_24_2)]]).
test(type_absent_all_always_true_asks_the_type) :-
    fixture_untyped_profile(Profile),
    rts_continuity_policy_components_duties_complete(Profile, indeterminate([dora_entity_type]), []).
test(absent_always_key_is_named_before_the_type) :-
    fixture_untyped_profile(BaseProfile),
    without_key(continuity_policy_describes_objectives, BaseProfile, Profile),
    rts_continuity_policy_components_duties_complete(Profile, indeterminate([continuity_policy_describes_objectives]), []).
test(type_deciding_alone_is_named_first) :-
    fixture_untyped_profile(BaseProfile),
    without_key(continuity_policy_describes_objectives, BaseProfile, ShortProfile),
    append(ShortProfile, [attribute(central_counterparty_secondary_business_site, false)], Profile),
    rts_continuity_policy_components_duties_complete(Profile, indeterminate([dora_entity_type]), []).
test(unsure_key_is_referred_with_all_pairs) :-
    fixture_profile(false, credit_institution, BaseProfile),
    with_value(crisis_communication_plans_in_place, unsure, BaseProfile, Profile),
    rts_continuity_policy_components_duties_complete(Profile, needs_legal_review(open_textured(crisis_communication_plans_in_place, cite(eu_reg_2022_2554_art_14_1)), [inputs_relied_on(Pairs)]), []),
    length(Pairs, 18),
    first_element(Pairs, financial_entity_is_article_16_1_entity - false).
test(unsure_key_is_referred_in_outstanding) :-
    fixture_profile(false, credit_institution, BaseProfile),
    with_value(continuity_policy_describes_timeframe, unsure, BaseProfile, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, needs_legal_review(open_textured(continuity_policy_describes_timeframe, cite(eu_reg_2024_1774_art_24_1_a_iii)), _), []).
test(facade_status_is_the_completeness_result) :-
    fixture_profile(false, trading_venue, BaseProfile),
    append(BaseProfile, [attribute(trading_venue_trading_resumable_within_or_close_to_two_hours, true), attribute(trading_venue_data_loss_close_to_zero, true)], Profile),
    dora_rts_continuity_policy_components_status(Profile, complete).
test(checklist_marks_a_failing_duty_unmet) :-
    fixture_profile(false, credit_institution, BaseProfile),
    with_value(communication_policies_for_internal_staff_and_external_stakeholders, false, BaseProfile, Profile),
    dora_rts_continuity_policy_components_checklist(Profile, Items),
    member(item(communication_policies, unmet(duty_not_performed), [cite(eu_reg_2022_2554_art_14_2)]), Items),
    member(item(trading_venue_data_loss, inapplicable, _), Items).

test(gate_true_is_not_complete, fail) :-
    rts_continuity_policy_components_duties_complete([attribute(financial_entity_is_article_16_1_entity, true)], complete, _).
test(credit_institution_all_true_is_not_incomplete, fail) :-
    fixture_profile(false, credit_institution, Profile),
    rts_continuity_policy_components_duties_complete(Profile, incomplete, _).
