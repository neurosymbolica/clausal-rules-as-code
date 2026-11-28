% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_policy_components_dora_rts_continuity_policy_components, [rts_continuity_policy_components_duties_required/3, rts_continuity_policy_components_duties_complete/3, rts_continuity_policy_components_duties_outstanding/3, decide_dora_rts_continuity_policy_components/2, dora_rts_continuity_policy_components_status/2, dora_rts_continuity_policy_components_checklist/2, dora_rts_continuity_policy_components_decision_resolvable/1, dora_rts_continuity_policy_components_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_keys/2]).
:- use_module(library(reif), [tfilter/3]).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2, not_member/2]).
:- use_module(m__eu_dora_rts_continuity_policy_components_kernel, [dora_rts_continuity_policy_components_input_problems/2]).
:- use_module(m__eu_dora_rts_continuity_policy_components_citations, [implements/1]).

dora_rts_continuity_policy_components_status_values([complete, incomplete, simplified_framework_entity]).

fixed_citations([cite(eu_reg_2024_1774_art_24_1), cite(eu_reg_2024_1774_art_24_2), cite(eu_reg_2024_1774_art_24_3), cite(eu_reg_2024_1774_art_24_4), cite(eu_reg_2022_2554_art_14_1), cite(eu_reg_2022_2554_art_14_2), cite(eu_reg_2022_2554_art_14_3)]).

duty(description_of_continuity_policy_objectives, continuity_policy_describes_objectives, always, [cite(eu_reg_2024_1774_art_24_1_a_i), cite(eu_reg_2024_1774_art_24_1)]).
duty(description_of_continuity_scope, continuity_policy_describes_scope_including_limitations_and_exclusions, always, [cite(eu_reg_2024_1774_art_24_1_a_ii), cite(eu_reg_2024_1774_art_24_1)]).
duty(description_of_continuity_timeframe, continuity_policy_describes_timeframe, always, [cite(eu_reg_2024_1774_art_24_1_a_iii), cite(eu_reg_2024_1774_art_24_1)]).
duty(description_of_activation_and_deactivation_criteria, continuity_policy_describes_activation_and_deactivation_criteria, always, [cite(eu_reg_2024_1774_art_24_1_a_iv), cite(eu_reg_2024_1774_art_24_1)]).
duty(provisions_on_governance_and_organisation, continuity_policy_provides_for_governance_and_organisation, always, [cite(eu_reg_2024_1774_art_24_1_b_i), cite(eu_reg_2024_1774_art_24_1)]).
duty(provisions_on_alignment_on_failure_scenarios, continuity_policy_provides_for_alignment_on_failure_scenarios, always, [cite(eu_reg_2024_1774_art_24_1_b_ii_1), cite(eu_reg_2024_1774_art_24_1)]).
duty(provisions_on_alignment_on_recovery_objectives, continuity_policy_provides_for_alignment_on_recovery_objectives, always, [cite(eu_reg_2024_1774_art_24_1_b_ii_2), cite(eu_reg_2024_1774_art_24_1)]).
duty(provisions_on_severe_disruption_plans_and_prioritisation, continuity_policy_provides_for_severe_disruption_plans_and_risk_based_prioritisation, always, [cite(eu_reg_2024_1774_art_24_1_b_iii), cite(eu_reg_2024_1774_art_24_1)]).
duty(provisions_on_response_and_recovery_plans, continuity_policy_provides_for_development_testing_and_review_of_response_and_recovery_plans, always, [cite(eu_reg_2024_1774_art_24_1_b_iv), cite(eu_reg_2024_1774_art_24_1)]).
duty(provisions_on_review_of_effectiveness, continuity_policy_provides_for_review_of_effectiveness, always, [cite(eu_reg_2024_1774_art_24_1_b_v), cite(eu_reg_2024_1774_art_24_1)]).
duty(alignment_to_communication_policy, continuity_policy_aligned_to_communication_policy, always, [cite(eu_reg_2024_1774_art_24_1_b_vi_1), cite(eu_reg_2024_1774_art_24_1)]).
duty(alignment_to_communication_and_crisis_communication_actions, continuity_policy_aligned_to_communication_and_crisis_communication_actions, always, [cite(eu_reg_2024_1774_art_24_1_b_vi_2), cite(eu_reg_2024_1774_art_24_1)]).
duty(central_counterparty_maximum_recovery_time, central_counterparty_maximum_recovery_time_not_longer_than_two_hours, type(central_counterparty), [cite(eu_reg_2024_1774_art_24_2_a), cite(eu_reg_2024_1774_art_24_2)]).
duty(central_counterparty_external_links_and_interdependencies, central_counterparty_policy_takes_into_account_external_links_and_interdependencies, type(central_counterparty), [cite(eu_reg_2024_1774_art_24_2_b), cite(eu_reg_2024_1774_art_24_2)]).
duty(central_counterparty_disaster_scenario_arrangements, central_counterparty_continuity_arrangements_based_on_disaster_scenarios, type(central_counterparty), [cite(eu_reg_2024_1774_art_24_2_c_i), cite(eu_reg_2024_1774_art_24_2)]).
duty(central_counterparty_secondary_processing_site, central_counterparty_identical_secondary_processing_site, type(central_counterparty), [cite(eu_reg_2024_1774_art_24_2_c_ii), cite(eu_reg_2024_1774_art_24_2)]).
duty(central_counterparty_access_to_secondary_business_site, central_counterparty_secondary_business_site, type(central_counterparty), [cite(eu_reg_2024_1774_art_24_2_c_iii), cite(eu_reg_2024_1774_art_24_2)]).
duty(central_counterparty_additional_processing_sites, central_counterparty_need_for_additional_processing_sites_considered, type(central_counterparty), [cite(eu_reg_2024_1774_art_24_2_c_iv), cite(eu_reg_2024_1774_art_24_2)]).
duty(central_counterparty_end_of_day_procedures_and_payments, central_counterparty_end_of_day_procedures_and_payments_completed, type(central_counterparty), [cite(eu_reg_2024_1774_art_24_2)]).
duty(central_securities_depository_links_and_interdependencies, central_securities_depository_policy_takes_into_account_links_and_interdependencies, type(central_securities_depository), [cite(eu_reg_2024_1774_art_24_3_a), cite(eu_reg_2024_1774_art_24_3)]).
duty(central_securities_depository_recovery_time_objective, central_securities_depository_recovery_time_objective_not_longer_than_two_hours, type(central_securities_depository), [cite(eu_reg_2024_1774_art_24_3_b), cite(eu_reg_2024_1774_art_24_3)]).
duty(trading_venue_resumption_of_trading, trading_venue_trading_resumable_within_or_close_to_two_hours, type(trading_venue), [cite(eu_reg_2024_1774_art_24_4_a), cite(eu_reg_2024_1774_art_24_4)]).
duty(trading_venue_data_loss, trading_venue_data_loss_close_to_zero, type(trading_venue), [cite(eu_reg_2024_1774_art_24_4_b), cite(eu_reg_2024_1774_art_24_4)]).
duty(crisis_communication_plans, crisis_communication_plans_in_place, always, [cite(eu_reg_2022_2554_art_14_1)]).
duty(communication_policies, communication_policies_for_internal_staff_and_external_stakeholders, always, [cite(eu_reg_2022_2554_art_14_2)]).
duty(differentiation_of_staff_in_communication_policies, staff_communication_policies_differentiate_between_staff, always, [cite(eu_reg_2022_2554_art_14_2)]).
duty(communication_strategy_and_public_and_media_function, person_tasked_with_communication_strategy_and_public_and_media_function, always, [cite(eu_reg_2022_2554_art_14_3)]).

rts_continuity_policy_components_duties_required(Profile, input_problems([Problem|Problems]), []) :-
    dora_rts_continuity_policy_components_input_problems(Profile, [Problem|Problems]).
rts_continuity_policy_components_duties_required(Profile, Result, Citations) :-
    dora_rts_continuity_policy_components_input_problems(Profile, []),
    gate_state(Profile, GateState),
    gate_route(GateState, required, Profile, Result, Citations).

rts_continuity_policy_components_duties_complete(Profile, input_problems([Problem|Problems]), []) :-
    dora_rts_continuity_policy_components_input_problems(Profile, [Problem|Problems]).
rts_continuity_policy_components_duties_complete(Profile, Result, Citations) :-
    dora_rts_continuity_policy_components_input_problems(Profile, []),
    gate_state(Profile, GateState),
    gate_route(GateState, complete, Profile, Result, Citations).

rts_continuity_policy_components_duties_outstanding(Profile, input_problems([Problem|Problems]), []) :-
    dora_rts_continuity_policy_components_input_problems(Profile, [Problem|Problems]).
rts_continuity_policy_components_duties_outstanding(Profile, Result, Citations) :-
    dora_rts_continuity_policy_components_input_problems(Profile, []),
    gate_state(Profile, GateState),
    gate_route(GateState, outstanding, Profile, Result, Citations).

key_state(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).
key_state(Profile, ProfileKey, KeyValue) :-
    profile_get(Profile, ProfileKey, KeyValue).

gate_state(Profile, GateState) :-
    key_state(Profile, financial_entity_is_article_16_1_entity, GateState).

type_state(Profile, absent) :-
    profile_lacks(Profile, dora_entity_type).
type_state(Profile, present(EntityType)) :-
    profile_get(Profile, dora_entity_type, EntityType).

gate_route(true, _, _, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    implements(eu_reg_2022_2554_art_16_1).
gate_route(absent, _, _, indeterminate([financial_entity_is_article_16_1_entity]), []) :-
    implements(eu_reg_2022_2554_art_16_1).
gate_route(false, Query, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    query_route(Query, Profile, Result, Citations).

duty_standing(always, _, applies) :-
    implements(eu_reg_2024_1774_art_24_1).
duty_standing(type(central_counterparty), absent, open_only) :-
    implements(eu_reg_2024_1774_art_24_2).
duty_standing(type(central_counterparty), present(central_counterparty), applies) :-
    implements(eu_reg_2024_1774_art_24_2).
duty_standing(type(central_counterparty), present(OtherType), excluded) :-
    implements(eu_reg_2024_1774_art_24_2),
    dif(OtherType, central_counterparty).
duty_standing(type(central_securities_depository), absent, open_only) :-
    implements(eu_reg_2024_1774_art_24_3).
duty_standing(type(central_securities_depository), present(central_securities_depository), applies) :-
    implements(eu_reg_2024_1774_art_24_3).
duty_standing(type(central_securities_depository), present(OtherType), excluded) :-
    implements(eu_reg_2024_1774_art_24_3),
    dif(OtherType, central_securities_depository).
duty_standing(type(trading_venue), absent, open_only) :-
    implements(eu_reg_2024_1774_art_24_4).
duty_standing(type(trading_venue), present(trading_venue), applies) :-
    implements(eu_reg_2024_1774_art_24_4).
duty_standing(type(trading_venue), present(OtherType), excluded) :-
    implements(eu_reg_2024_1774_art_24_4),
    dif(OtherType, trading_venue).

duty_records(Profile, TypeState, Records) :-
    findall(record(DutyAtom, DutyKey, Condition, Citations, Standing, KeyValue), duty_record(Profile, TypeState, DutyAtom, DutyKey, Condition, Citations, Standing, KeyValue), Records).

duty_record(Profile, TypeState, DutyAtom, DutyKey, Condition, Citations, Standing, KeyValue) :-
    duty(DutyAtom, DutyKey, Condition, Citations),
    duty_standing(Condition, TypeState, Standing),
    key_state(Profile, DutyKey, KeyValue).

truth_and(true, Truth, Truth).
truth_and(false, _, false).

truth_not(true, false).
truth_not(false, true).

non_empty_t([], false).
non_empty_t([_|_], true).

standing_applies(applies, true).
standing_applies(open_only, false).
standing_applies(excluded, false).

standing_open(applies, true).
standing_open(open_only, true).
standing_open(excluded, false).

value_not_true(true, false).
value_not_true(false, true).
value_not_true(unsure, true).
value_not_true(absent, true).

value_is_false(true, false).
value_is_false(false, true).
value_is_false(unsure, false).
value_is_false(absent, false).

value_is_unsure(true, false).
value_is_unsure(false, false).
value_is_unsure(unsure, true).
value_is_unsure(absent, false).

value_is_absent(true, false).
value_is_absent(false, false).
value_is_absent(unsure, false).
value_is_absent(absent, true).

record_applies_t(record(_, _, _, _, Standing, _), Truth) :-
    standing_applies(Standing, Truth).

record_fails_t(record(_, _, _, _, Standing, KeyValue), Truth) :-
    implements(eu_reg_2024_1774_art_24_1),
    standing_applies(Standing, Applies),
    value_is_false(KeyValue, IsFalse),
    truth_and(Applies, IsFalse, Truth).

record_open_not_true_t(record(_, _, _, _, Standing, KeyValue), Truth) :-
    standing_open(Standing, IsOpen),
    value_not_true(KeyValue, NotTrue),
    truth_and(IsOpen, NotTrue, Truth).

open_absent_t(record(_, _, _, _, Standing, KeyValue), Truth) :-
    standing_open(Standing, IsOpen),
    value_is_absent(KeyValue, IsAbsent),
    truth_and(IsOpen, IsAbsent, Truth).

open_unsure_t(record(_, _, _, _, Standing, KeyValue), Truth) :-
    standing_open(Standing, IsOpen),
    value_is_unsure(KeyValue, IsUnsure),
    truth_and(IsOpen, IsUnsure, Truth).

type_duty_not_true_t(record(_, _, always, _, _, _), false).
type_duty_not_true_t(record(_, _, type(_), _, _, KeyValue), Truth) :-
    value_not_true(KeyValue, Truth).

type_duty_false_t(record(_, _, always, _, _, _), false).
type_duty_false_t(record(_, _, type(_), _, _, KeyValue), Truth) :-
    value_is_false(KeyValue, Truth).

same_condition_t(Condition, OtherCondition, true) :-
    Condition == OtherCondition.
same_condition_t(Condition, OtherCondition, false) :-
    Condition \== OtherCondition.

same_condition_false_t(Condition, record(_, _, OtherCondition, _, _, KeyValue), Truth) :-
    same_condition_t(Condition, OtherCondition, SameCondition),
    value_is_false(KeyValue, IsFalse),
    truth_and(SameCondition, IsFalse, Truth).

condition_blocked_t(Condition, Records, Truth) :-
    tfilter(same_condition_false_t(Condition), Records, Matches),
    non_empty_t(Matches, Truth).

record_duty(record(DutyAtom, _, _, _, _, _), DutyAtom).

record_key(record(_, DutyKey, _, _, _, _), DutyKey).

record_citations(record(_, _, _, Citations, _, _), Citations).

record_paragraph(record(_, _, _, Citations, _, _), Paragraph) :-
    last(Citations, Paragraph).

candidate_key(candidate(MissingKey, _), MissingKey).

candidate_decides_alone_t(candidate(_, Truth), Truth).

query_route(required, Profile, Result, Citations) :-
    type_state(Profile, TypeState),
    required_route(TypeState, Profile, Result, Citations).
query_route(complete, Profile, Result, Citations) :-
    type_state(Profile, TypeState),
    duty_records(Profile, TypeState, Records),
    tfilter(record_fails_t, Records, Failing),
    complete_route(Failing, TypeState, Records, Profile, Result, Citations).
query_route(outstanding, Profile, Result, Citations) :-
    type_state(Profile, TypeState),
    duty_records(Profile, TypeState, Records),
    type_candidates(TypeState, Records, TypeCandidates),
    maplist(candidate_key, TypeCandidates, TypeKeys),
    tfilter(open_absent_t, Records, OpenAbsent),
    maplist(record_key, OpenAbsent, DutyKeys),
    append(TypeKeys, DutyKeys, MissingKeys),
    outstanding_missing(MissingKeys, Records, Profile, Result, Citations).

required_route(absent, _, indeterminate([dora_entity_type]), []) :-
    implements(eu_reg_2024_1774_art_24_2).
required_route(present(EntityType), Profile, required(DutyAtoms), Citations) :-
    implements(eu_reg_2024_1774_art_24_1),
    duty_records(Profile, present(EntityType), Records),
    tfilter(record_applies_t, Records, Applying),
    maplist(record_duty, Applying, DutyAtoms),
    maplist(record_paragraph, Applying, Paragraphs),
    sort(Paragraphs, Citations).

complete_route([_|_], _, _, _, incomplete, Citations) :-
    implements(eu_reg_2024_1774_art_24_1),
    fixed_citations(Citations).
complete_route([], TypeState, Records, Profile, Result, Citations) :-
    implements(eu_reg_2024_1774_art_24_1),
    tfilter(record_open_not_true_t, Records, Pending),
    complete_pending(Pending, TypeState, Records, Profile, Result, Citations).

complete_pending([], _, _, _, complete, Citations) :-
    implements(eu_reg_2024_1774_art_24_1),
    fixed_citations(Citations).
complete_pending([_|_], TypeState, Records, Profile, Result, Citations) :-
    type_candidates(TypeState, Records, TypeCandidates),
    duty_candidates(Records, Records, DutyCandidates),
    append(TypeCandidates, DutyCandidates, Candidates),
    tfilter(candidate_decides_alone_t, Candidates, Deciders),
    complete_choice(Deciders, Candidates, Records, Profile, Result, Citations).

complete_choice([candidate(MissingKey, _)|_], _, _, _, indeterminate([MissingKey]), []).
complete_choice([], [candidate(MissingKey, _)|_], _, _, indeterminate([MissingKey]), []).
complete_choice([], [], Records, Profile, Result, []) :-
    tfilter(referable_t(Records), Records, Referable),
    first_referral(Referable, Profile, Result).

first_referral([record(_, JudgementKey, _, [Citation|_], _, _)|_], Profile, Result) :-
    referral(Profile, JudgementKey, Citation, Result).

type_candidates(present(_), _, []).
type_candidates(absent, Records, Candidates) :-
    tfilter(type_duty_not_true_t, Records, NotTrue),
    tfilter(type_duty_false_t, Records, Falsified),
    type_candidate_list(NotTrue, Falsified, Candidates).

type_candidate_list([], _, []).
type_candidate_list([_|_], [], [candidate(dora_entity_type, false)]).
type_candidate_list([_|_], [_|_], [candidate(dora_entity_type, true)]).

duty_candidates([], _, []).
duty_candidates([Record|RestRecords], Records, Candidates) :-
    record_candidate(Record, Records, Found),
    duty_candidates(RestRecords, Records, LaterCandidates),
    add_found(Found, LaterCandidates, Candidates).

add_found(none, Candidates, Candidates).
add_found(found(Candidate), Candidates, [Candidate|Candidates]).

known_value(true).
known_value(false).
known_value(unsure).

record_candidate(record(_, _, _, _, excluded, _), _, none).
record_candidate(record(_, DutyKey, _, _, applies, absent), _, found(candidate(DutyKey, true))).
record_candidate(record(_, _, _, _, applies, KeyValue), _, none) :-
    known_value(KeyValue).
record_candidate(record(_, DutyKey, Condition, _, open_only, absent), Records, Found) :-
    condition_blocked_t(Condition, Records, Blocked),
    open_candidate(Blocked, DutyKey, Found).
record_candidate(record(_, _, _, _, open_only, KeyValue), _, none) :-
    known_value(KeyValue).

open_candidate(true, _, none).
open_candidate(false, DutyKey, found(candidate(DutyKey, false))).

referable_t(_, record(_, _, _, _, applies, KeyValue), Truth) :-
    value_is_unsure(KeyValue, Truth).
referable_t(_, record(_, _, _, _, excluded, _), false).
referable_t(Records, record(_, _, Condition, _, open_only, KeyValue), Truth) :-
    value_is_unsure(KeyValue, IsUnsure),
    condition_blocked_t(Condition, Records, Blocked),
    truth_not(Blocked, Unblocked),
    truth_and(IsUnsure, Unblocked, Truth).

outstanding_missing([MissingKey|_], _, _, indeterminate([MissingKey]), []).
outstanding_missing([], Records, Profile, Result, Citations) :-
    tfilter(open_unsure_t, Records, Unsure),
    outstanding_unsure(Unsure, Records, Profile, Result, Citations).

outstanding_unsure([record(_, JudgementKey, _, [Citation|_], _, _)|_], _, Profile, Result, []) :-
    referral(Profile, JudgementKey, Citation, Result).
outstanding_unsure([], Records, _, Result, Citations) :-
    tfilter(record_fails_t, Records, Failing),
    outstanding_final(Failing, Result, Citations).

outstanding_final([], none_outstanding, Citations) :-
    implements(eu_reg_2024_1774_art_24_1),
    fixed_citations(Citations).
outstanding_final([Failed|MoreFailed], outstanding(DutyAtoms), Citations) :-
    implements(eu_reg_2024_1774_art_24_1),
    maplist(record_duty, [Failed|MoreFailed], DutyAtoms),
    maplist(record_citations, [Failed|MoreFailed], CitationLists),
    append(CitationLists, AllCitations),
    sort(AllCitations, Citations).

referral(Profile, JudgementKey, Citation, needs_legal_review(open_textured(JudgementKey, Citation), [inputs_relied_on(Pairs)])) :-
    relied_pairs(Profile, Pairs).

relied_pairs(Profile, Pairs) :-
    root_keys(RootKeys),
    findall(ProfileKey - KeyValue, relied_pair(Profile, RootKeys, ProfileKey, KeyValue), Pairs).

relied_pair(Profile, RootKeys, ProfileKey, KeyValue) :-
    member(ProfileKey, RootKeys),
    profile_get(Profile, ProfileKey, KeyValue).

root_keys([financial_entity_is_article_16_1_entity, dora_entity_type|DutyKeys]) :-
    findall(DutyKey, duty(_, DutyKey, _, _), DutyKeys).

decide_dora_rts_continuity_policy_components(Profile, dora_rts_continuity_policy_components_verdict(Result, Citations)) :-
    rts_continuity_policy_components_duties_complete(Profile, Result, Citations).

dora_rts_continuity_policy_components_status(Profile, Status) :-
    decide_dora_rts_continuity_policy_components(Profile, dora_rts_continuity_policy_components_verdict(Status, _Citations)).

dora_rts_continuity_policy_components_decision_resolvable(Profile) :-
    decide_dora_rts_continuity_policy_components(Profile, _Verdict).

dora_rts_continuity_policy_components_checklist(Profile, [item(article_16_1_gate, GateStatus, [cite(eu_reg_2022_2554_art_16_1)])|Items]) :-
    dora_rts_continuity_policy_components_input_problems(Profile, []),
    gate_state(Profile, GateState),
    gate_item_status(GateState, GateStatus),
    type_state(Profile, TypeState),
    duty_records(Profile, TypeState, Records),
    maplist(record_item(GateState), Records, Items).

gate_item_status(false, applicable).
gate_item_status(true, inapplicable).
gate_item_status(absent, unknown([financial_entity_is_article_16_1_entity])).

record_item(true, record(DutyAtom, _, _, Citations, _, _), item(DutyAtom, inapplicable, Citations)).
record_item(false, Record, Item) :-
    duty_item(Record, Item).
record_item(absent, Record, Item) :-
    duty_item(Record, Item).

duty_item(record(DutyAtom, DutyKey, _, Citations, applies, KeyValue), item(DutyAtom, Status, Citations)) :-
    applied_status(KeyValue, DutyKey, Status).
duty_item(record(DutyAtom, _, _, Citations, open_only, _), item(DutyAtom, unknown([dora_entity_type]), Citations)).
duty_item(record(DutyAtom, _, _, Citations, excluded, _), item(DutyAtom, inapplicable, Citations)).

applied_status(true, _, met).
applied_status(false, DutyKey, unmet(DutyKey)).
applied_status(unsure, DutyKey, unknown([DutyKey])).
applied_status(absent, DutyKey, unknown([DutyKey])).

test_profile(GateValue, TypeEntries, AlwaysDefault, TypeDefault, Overrides, Profile) :-
    findall(attribute(DutyKey, KeyValue), test_duty_value(AlwaysDefault, TypeDefault, Overrides, DutyKey, KeyValue), Attributes),
    append([attribute(financial_entity_is_article_16_1_entity, GateValue)|TypeEntries], Attributes, Profile).

test_duty_value(AlwaysDefault, TypeDefault, Overrides, DutyKey, KeyValue) :-
    duty(_, DutyKey, Condition, _),
    test_override(DutyKey, Condition, AlwaysDefault, TypeDefault, Overrides, KeyValue),
    dif(KeyValue, absent).

test_override(DutyKey, _, _, _, Overrides, KeyValue) :-
    member(DutyKey - KeyValue, Overrides).
test_override(DutyKey, Condition, AlwaysDefault, TypeDefault, Overrides, KeyValue) :-
    pairs_keys(Overrides, OverrideKeys),
    not_member(DutyKey, OverrideKeys),
    test_default(Condition, AlwaysDefault, TypeDefault, KeyValue).

test_default(always, AlwaysDefault, _, AlwaysDefault).
test_default(type(_), _, TypeDefault, TypeDefault).

test(gate_true_is_simplified_framework_entity_for_required) :-
    rts_continuity_policy_components_duties_required([attribute(financial_entity_is_article_16_1_entity, true)], simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_true_is_simplified_framework_entity_for_complete) :-
    rts_continuity_policy_components_duties_complete([attribute(financial_entity_is_article_16_1_entity, true), attribute(crisis_communication_plans_in_place, false)], simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_true_is_simplified_framework_entity_for_outstanding) :-
    rts_continuity_policy_components_duties_outstanding([attribute(financial_entity_is_article_16_1_entity, true)], simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(empty_profile_asks_for_the_gate) :-
    rts_continuity_policy_components_duties_complete([], indeterminate([financial_entity_is_article_16_1_entity]), []).
test(gate_false_alone_asks_for_the_type) :-
    rts_continuity_policy_components_duties_required([attribute(financial_entity_is_article_16_1_entity, false)], indeterminate([dora_entity_type]), []).
test(credit_institution_has_sixteen_duties) :-
    test_profile(false, [attribute(dora_entity_type, credit_institution)], absent, absent, [], Profile),
    rts_continuity_policy_components_duties_required(Profile, required(DutyAtoms), Citations),
    length(DutyAtoms, 16),
    DutyAtoms = [description_of_continuity_policy_objectives|_],
    last(DutyAtoms, communication_strategy_and_public_and_media_function),
    sort(Citations, [cite(eu_reg_2022_2554_art_14_1), cite(eu_reg_2022_2554_art_14_2), cite(eu_reg_2022_2554_art_14_3), cite(eu_reg_2024_1774_art_24_1)]).
test(central_counterparty_has_twenty_three_duties) :-
    test_profile(false, [attribute(dora_entity_type, central_counterparty)], absent, absent, [], Profile),
    rts_continuity_policy_components_duties_required(Profile, required(DutyAtoms), Citations),
    length(DutyAtoms, 23),
    member(cite(eu_reg_2024_1774_art_24_2), Citations).
test(all_true_central_counterparty_is_complete_once) :-
    test_profile(false, [attribute(dora_entity_type, central_counterparty)], true, true, [], Profile),
    findall(Result - Citations, rts_continuity_policy_components_duties_complete(Profile, Result, Citations), Answers),
    Answers = [complete - FixedCitations],
    length(FixedCitations, 7).
test(failing_secondary_site_is_incomplete) :-
    test_profile(false, [attribute(dora_entity_type, central_counterparty)], true, true, [central_counterparty_identical_secondary_processing_site - false], Profile),
    rts_continuity_policy_components_duties_complete(Profile, incomplete, _).
test(failing_secondary_site_is_outstanding) :-
    test_profile(false, [attribute(dora_entity_type, central_counterparty)], true, true, [central_counterparty_identical_secondary_processing_site - false], Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, outstanding([central_counterparty_secondary_processing_site]), Citations),
    sort(Citations, [cite(eu_reg_2024_1774_art_24_2), cite(eu_reg_2024_1774_art_24_2_c_ii)]).
test(false_central_counterparty_key_does_not_bind_a_trading_venue) :-
    test_profile(false, [attribute(dora_entity_type, trading_venue)], true, true, [central_counterparty_identical_secondary_processing_site - false], Profile),
    rts_continuity_policy_components_duties_complete(Profile, complete, _),
    rts_continuity_policy_components_duties_outstanding(Profile, none_outstanding, _).
test(type_absent_with_type_keys_absent_asks_for_the_type) :-
    test_profile(false, [], true, absent, [], Profile),
    rts_continuity_policy_components_duties_complete(Profile, indeterminate([dora_entity_type]), []).
test(absent_always_duty_comes_before_the_type) :-
    test_profile(false, [], true, absent, [continuity_policy_describes_objectives - absent], Profile),
    rts_continuity_policy_components_duties_complete(Profile, indeterminate([continuity_policy_describes_objectives]), []).
test(false_type_duty_puts_the_type_first) :-
    test_profile(false, [], true, absent, [continuity_policy_describes_objectives - absent, central_counterparty_identical_secondary_processing_site - false], Profile),
    rts_continuity_policy_components_duties_complete(Profile, indeterminate([dora_entity_type]), []).
test(unsure_judgement_is_referred) :-
    test_profile(false, [attribute(dora_entity_type, credit_institution)], true, absent, [continuity_policy_describes_objectives - unsure], Profile),
    rts_continuity_policy_components_duties_complete(Profile, needs_legal_review(open_textured(continuity_policy_describes_objectives, cite(eu_reg_2024_1774_art_24_1_a_i)), [inputs_relied_on(Pairs)]), []),
    length(Pairs, 18),
    Pairs = [financial_entity_is_article_16_1_entity - false|_].
test(false_beats_unsure_in_complete) :-
    test_profile(false, [attribute(dora_entity_type, credit_institution)], true, absent, [continuity_policy_describes_objectives - unsure, crisis_communication_plans_in_place - false], Profile),
    rts_continuity_policy_components_duties_complete(Profile, incomplete, _).
test(unsure_beats_false_in_outstanding) :-
    test_profile(false, [attribute(dora_entity_type, credit_institution)], true, absent, [continuity_policy_describes_objectives - unsure, crisis_communication_plans_in_place - false], Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, needs_legal_review(open_textured(continuity_policy_describes_objectives, cite(eu_reg_2024_1774_art_24_1_a_i)), _), []).
test(outstanding_asks_for_an_absent_key_after_a_false_one) :-
    test_profile(false, [attribute(dora_entity_type, credit_institution)], true, absent, [continuity_policy_describes_objectives - false, continuity_policy_describes_timeframe - absent], Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, indeterminate([continuity_policy_describes_timeframe]), []),
    rts_continuity_policy_components_duties_complete(Profile, incomplete, _).
test(crisis_plans_outstanding_cite_article_14_1) :-
    test_profile(false, [attribute(dora_entity_type, investment_firm)], true, absent, [crisis_communication_plans_in_place - false], Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, outstanding([crisis_communication_plans]), [cite(eu_reg_2022_2554_art_14_1)]).
test(unknown_key_is_an_input_problem) :-
    rts_continuity_policy_components_duties_required([attribute(financial_entity_is_microenterprise, true)], input_problems([unknown_key(financial_entity_is_microenterprise)]), []).
test(unsure_gate_is_wrong_type) :-
    rts_continuity_policy_components_duties_complete([attribute(financial_entity_is_article_16_1_entity, unsure)], input_problems([wrong_type(financial_entity_is_article_16_1_entity)]), []).
test(checklist_carries_cited_items) :-
    test_profile(false, [attribute(dora_entity_type, credit_institution)], true, absent, [], Profile),
    dora_rts_continuity_policy_components_checklist(Profile, Items),
    member(item(description_of_continuity_policy_objectives, met, [cite(eu_reg_2024_1774_art_24_1_a_i), cite(eu_reg_2024_1774_art_24_1)]), Items),
    member(item(trading_venue_data_loss, inapplicable, _), Items).
test(verdict_projects_the_complete_query) :-
    test_profile(false, [attribute(dora_entity_type, credit_institution)], true, absent, [], Profile),
    dora_rts_continuity_policy_components_status(Profile, complete).

test(all_true_central_counterparty_is_not_incomplete, fail) :-
    test_profile(false, [attribute(dora_entity_type, central_counterparty)], true, true, [], Profile),
    rts_continuity_policy_components_duties_complete(Profile, incomplete, _).
