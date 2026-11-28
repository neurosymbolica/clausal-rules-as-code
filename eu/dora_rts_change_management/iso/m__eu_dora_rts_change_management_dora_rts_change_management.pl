% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_change_management_dora_rts_change_management, [ict_change_management_duties_required/3, ict_change_management_duties_complete/3, ict_change_management_duties_outstanding/3, decide_dora_rts_change_management/2, dora_rts_change_management_status/2, dora_rts_change_management_checklist/2, dora_rts_change_management_decision_resolvable/1, dora_rts_change_management_status_values/1, complete/0, incomplete/0, none_outstanding/0, simplified_framework_entity/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__eu_dora_rts_change_management_kernel, [dora_rts_change_management_input_problems/2]).
:- use_module(m__eu_dora_rts_change_management_citations, [implements/1]).

complete.

incomplete.

none_outstanding.

simplified_framework_entity.

dora_rts_change_management_status_values([complete, incomplete, simplified_framework_entity]).

profile_key_order([financial_entity_is_article_16_1_entity, dora_entity_type, significant_changes_made_to_ict_systems, change_procedures_verify_whether_ict_security_requirements_met, change_procedures_ensure_independence_of_approving_functions, change_roles_described_for_specifying_and_planning, change_roles_described_for_designing_adequate_transition, change_roles_described_for_controlled_testing_and_finalisation, change_roles_described_for_effective_quality_assurance, change_purpose_and_scope_documented_and_communicated, change_implementation_timeline_documented_and_communicated, change_expected_outcomes_documented_and_communicated, change_fall_back_procedures_and_responsibilities_identified, emergency_change_procedures_protocols_and_tools_provide_adequate_safeguards, emergency_changes_documented_reevaluated_assessed_and_approved_after_implementation, change_impact_on_ict_security_measures_identified_and_assessed, ict_systems_submitted_to_stringent_testing_simulating_stressed_conditions, clearing_members_clients_and_other_parties_involved_in_testing, users_service_providers_and_other_parties_involved_in_testing]).

condition_key_order([dora_entity_type, significant_changes_made_to_ict_systems]).

condition_key_values(dora_entity_type, [credit_institution, institution_exempted_pursuant_to_directive_2013_36, payment_institution, exempted_payment_institution, account_information_service_provider, electronic_money_institution, exempted_electronic_money_institution, investment_firm, crypto_asset_service_provider, issuer_of_asset_referenced_tokens, central_securities_depository, central_counterparty, trading_venue, trade_repository, manager_of_alternative_investment_funds, management_company, data_reporting_service_provider, insurance_undertaking, reinsurance_undertaking, insurance_intermediary, reinsurance_intermediary, ancillary_insurance_intermediary, institution_for_occupational_retirement_provision, credit_rating_agency, administrator_of_critical_benchmarks, crowdfunding_service_provider, securitisation_repository, ict_third_party_service_provider, none_of_the_listed_types]).
condition_key_values(significant_changes_made_to_ict_systems, [true, false]).

duty_order([verification_of_ict_security_requirements, independence_of_change_approval_functions, roles_for_specifying_and_planning_changes, roles_for_designing_the_transition, roles_for_controlled_testing_and_finalisation, roles_for_quality_assurance, documentation_of_purpose_and_scope_of_change, documentation_of_implementation_timeline, documentation_of_expected_outcomes, fall_back_procedures_and_responsibilities, management_of_emergency_changes, review_of_emergency_changes_after_implementation, impact_of_change_on_ict_security_measures, stringent_testing_after_significant_changes, central_counterparty_involvement_of_parties_in_testing, central_securities_depository_involvement_of_parties_in_testing]).

duty_row(verification_of_ict_security_requirements, change_procedures_verify_whether_ict_security_requirements_met, cite(eu_reg_2024_1774_art_17_1), []).
duty_row(independence_of_change_approval_functions, change_procedures_ensure_independence_of_approving_functions, cite(eu_reg_2024_1774_art_17_1), []).
duty_row(roles_for_specifying_and_planning_changes, change_roles_described_for_specifying_and_planning, cite(eu_reg_2024_1774_art_17_1), []).
duty_row(roles_for_designing_the_transition, change_roles_described_for_designing_adequate_transition, cite(eu_reg_2024_1774_art_17_1), []).
duty_row(roles_for_controlled_testing_and_finalisation, change_roles_described_for_controlled_testing_and_finalisation, cite(eu_reg_2024_1774_art_17_1), []).
duty_row(roles_for_quality_assurance, change_roles_described_for_effective_quality_assurance, cite(eu_reg_2024_1774_art_17_1), []).
duty_row(documentation_of_purpose_and_scope_of_change, change_purpose_and_scope_documented_and_communicated, cite(eu_reg_2024_1774_art_17_1), []).
duty_row(documentation_of_implementation_timeline, change_implementation_timeline_documented_and_communicated, cite(eu_reg_2024_1774_art_17_1), []).
duty_row(documentation_of_expected_outcomes, change_expected_outcomes_documented_and_communicated, cite(eu_reg_2024_1774_art_17_1), []).
duty_row(fall_back_procedures_and_responsibilities, change_fall_back_procedures_and_responsibilities_identified, cite(eu_reg_2024_1774_art_17_1), []).
duty_row(management_of_emergency_changes, emergency_change_procedures_protocols_and_tools_provide_adequate_safeguards, cite(eu_reg_2024_1774_art_17_1), []).
duty_row(review_of_emergency_changes_after_implementation, emergency_changes_documented_reevaluated_assessed_and_approved_after_implementation, cite(eu_reg_2024_1774_art_17_1), []).
duty_row(impact_of_change_on_ict_security_measures, change_impact_on_ict_security_measures_identified_and_assessed, cite(eu_reg_2024_1774_art_17_1), []).
duty_row(stringent_testing_after_significant_changes, ict_systems_submitted_to_stringent_testing_simulating_stressed_conditions, cite(eu_reg_2024_1774_art_17_2), [condition(dora_entity_type, [central_counterparty, central_securities_depository]), condition(significant_changes_made_to_ict_systems, [true])]).
duty_row(central_counterparty_involvement_of_parties_in_testing, clearing_members_clients_and_other_parties_involved_in_testing, cite(eu_reg_2024_1774_art_17_2), [condition(dora_entity_type, [central_counterparty]), condition(significant_changes_made_to_ict_systems, [true])]).
duty_row(central_securities_depository_involvement_of_parties_in_testing, users_service_providers_and_other_parties_involved_in_testing, cite(eu_reg_2024_1774_art_17_2), [condition(dora_entity_type, [central_securities_depository]), condition(significant_changes_made_to_ict_systems, [true])]).

fixed_citations([cite(eu_reg_2024_1774_art_17_1), cite(eu_reg_2024_1774_art_17_2)]).

key_value(Profile, Key, Value) :-
    profile_get(Profile, Key, Value).
key_value(Profile, Key, absent) :-
    profile_lacks(Profile, Key).

condition_key_pair(Profile, Key, Key - Value) :-
    key_value(Profile, Key, Value).

present_pairs(Profile, Pairs) :-
    profile_key_order(Keys),
    findall(Key - Value, (member(Key, Keys), profile_get(Profile, Key, Value)), Pairs).

truth_of_list([], false).
truth_of_list([_|_], true).

truth_not(true, false).
truth_not(false, true).

open_reach(applies).
open_reach(pending).

profile_state(Profile, state(ConditionValues, Views)) :-
    condition_key_order(ConditionKeys),
    maplist(condition_key_pair(Profile), ConditionKeys, ConditionValues),
    duty_order(Duties),
    maplist(duty_view(Profile, ConditionValues), Duties, Views).

duty_view(Profile, ConditionValues, Duty, duty(Duty, Key, Citation, Conditions, Reach, KeyValue)) :-
    implements(eu_reg_2024_1774_art_17_1),
    duty_row(Duty, Key, Citation, Conditions),
    conditions_reach(Conditions, ConditionValues, Reach),
    key_value(Profile, Key, KeyValue).

conditions_reach([], _, applies).
conditions_reach([Condition|Conditions], ConditionValues, Reach) :-
    implements(eu_reg_2024_1774_art_17_2),
    condition_status(Condition, ConditionValues, Status),
    conditions_reach(Conditions, ConditionValues, LaterReach),
    combine_reach(Status, LaterReach, Reach).

combine_reach(holds, Reach, Reach).
combine_reach(open, applies, pending).
combine_reach(open, pending, pending).
combine_reach(open, excluded, excluded).
combine_reach(fails, _, excluded).

condition_status(condition(Key, Atoms), ConditionValues, Status) :-
    implements(eu_reg_2024_1774_art_17_2),
    member(Key - Value, ConditionValues),
    value_condition_status(Value, Atoms, Status).

value_condition_status(absent, _, open).
value_condition_status(Value, Atoms, Status) :-
    dif(Value, absent),
    memberd_t(Value, Atoms, Holds),
    holds_status(Holds, Status).

holds_status(true, holds).
holds_status(false, fails).

failing_duties(state(_, Views), Duties) :-
    implements(eu_reg_2024_1774_art_17_1),
    findall(Duty, member(duty(Duty, _, _, _, applies, false), Views), Duties).

failing_citations(state(_, Views), Citations) :-
    implements(eu_reg_2024_1774_art_17_1),
    findall(Citation, member(duty(_, _, Citation, _, applies, false), Views), Found),
    sort(Found, Citations).

applying_duties(state(_, Views), Duties) :-
    implements(eu_reg_2024_1774_art_17_1),
    findall(Duty, member(duty(Duty, _, _, _, applies, _), Views), Duties).

applying_citations(state(_, Views), Citations) :-
    implements(eu_reg_2024_1774_art_17_1),
    findall(Citation, member(duty(_, _, Citation, _, applies, _), Views), Found),
    sort(Found, Citations).

open_duties_not_true(state(_, Views), Duties) :-
    implements(eu_reg_2024_1774_art_17_1),
    findall(Duty, (member(duty(Duty, _, _, _, Reach, KeyValue), Views), open_reach(Reach), dif(KeyValue, true)), Duties).

referral([Key|_], Profile, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)])) :-
    implements(eu_reg_2024_1774_art_17_1),
    duty_row(_, Key, Citation, _),
    present_pairs(Profile, Pairs).

ict_change_management_duties_required(Profile, Result, Citations) :-
    dora_rts_change_management_input_problems(Profile, Problems),
    required_after_check(Problems, Profile, Result, Citations).

required_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
required_after_check([], Profile, Result, Citations) :-
    key_value(Profile, financial_entity_is_article_16_1_entity, GateValue),
    required_after_gate(GateValue, Profile, Result, Citations).

required_after_gate(true, _, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    implements(eu_reg_2022_2554_art_16_1),
    implements(eu_reg_2024_1774_art_28_1).
required_after_gate(absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []).
required_after_gate(false, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    profile_state(Profile, State),
    required_missing_keys(State, MissingKeys),
    required_after_missing(MissingKeys, State, Result, Citations).

required_after_missing([Key|_], _, indeterminate([Key]), []).
required_after_missing([], State, required(Duties), Citations) :-
    implements(eu_reg_2024_1774_art_17_1),
    applying_duties(State, Duties),
    applying_citations(State, Citations).

required_missing_keys(state(ConditionValues, Views), MissingKeys) :-
    implements(eu_reg_2024_1774_art_17_2),
    condition_key_order(ConditionKeys),
    findall(Key, (member(Key, ConditionKeys), member(Key - absent, ConditionValues), carries_condition_of_open_duty_t(Views, Key, true)), MissingKeys).

carries_condition_of_open_duty_t(Views, Key, Truth) :-
    findall(Duty, (member(duty(Duty, _, _, Conditions, Reach, _), Views), open_reach(Reach), member(condition(Key, _), Conditions)), Duties),
    truth_of_list(Duties, Truth).

ict_change_management_duties_complete(Profile, Result, Citations) :-
    dora_rts_change_management_input_problems(Profile, Problems),
    complete_after_check(Problems, Profile, Result, Citations).

complete_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
complete_after_check([], Profile, Result, Citations) :-
    key_value(Profile, financial_entity_is_article_16_1_entity, GateValue),
    complete_after_gate(GateValue, Profile, Result, Citations).

complete_after_gate(true, _, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    implements(eu_reg_2022_2554_art_16_1),
    implements(eu_reg_2024_1774_art_28_1).
complete_after_gate(absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []).
complete_after_gate(false, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    profile_state(Profile, State),
    failing_duties(State, Failing),
    complete_after_failing(Failing, Profile, State, Result, Citations).

complete_after_failing([_|_], _, _, incomplete, Citations) :-
    implements(eu_reg_2024_1774_art_17_1),
    fixed_citations(Citations).
complete_after_failing([], Profile, State, Result, Citations) :-
    open_duties_not_true(State, OpenDuties),
    complete_after_open(OpenDuties, Profile, State, Result, Citations).

complete_after_open([], _, _, complete, Citations) :-
    implements(eu_reg_2024_1774_art_17_1),
    fixed_citations(Citations).
complete_after_open([_|_], Profile, State, Result, Citations) :-
    complete_named_keys(State, NamedKeys),
    complete_after_missing(NamedKeys, Profile, State, Result, Citations).

complete_after_missing([Key|_], _, _, indeterminate([Key]), []).
complete_after_missing([], Profile, State, Result, []) :-
    complete_unsure_keys(State, UnsureKeys),
    referral(UnsureKeys, Profile, Result).

complete_named_keys(State, NamedKeys) :-
    complete_candidates(State, Candidates),
    findall(Key, member(Key - true, Candidates), Deciders),
    findall(Key, member(Key - _, Candidates), Changeable),
    name_from(Deciders, Changeable, NamedKeys).

name_from([Key|_], _, [Key]).
name_from([], Changeable, Changeable).

complete_candidates(State, Candidates) :-
    condition_candidates(State, ConditionCandidates),
    duty_candidates(State, DutyCandidates),
    append(ConditionCandidates, DutyCandidates, Candidates).

condition_candidates(state(ConditionValues, Views), Candidates) :-
    implements(eu_reg_2024_1774_art_17_2),
    condition_key_order(Keys),
    findall(Key - Decides, (member(Key, Keys), member(Key - absent, ConditionValues), condition_key_changeable_t(ConditionValues, Views, Key, true), condition_key_decides_alone_t(ConditionValues, Views, Key, Decides)), Candidates).

duty_candidates(state(ConditionValues, Views), Candidates) :-
    implements(eu_reg_2024_1774_art_17_1),
    findall(Key - Decides, (member(duty(Duty, Key, _, Conditions, Reach, absent), Views), open_reach(Reach), duty_key_changeable_t(Views, ConditionValues, Duty, Conditions, true), reach_decides_alone(Reach, Decides)), Candidates).

reach_decides_alone(applies, true).
reach_decides_alone(pending, false).

duty_key_changeable_t(Views, ConditionValues, Duty, Conditions, Truth) :-
    implements(eu_reg_2024_1774_art_17_1),
    findall(Other, (member(duty(Other, _, _, OtherConditions, _, false), Views), dif(Other, Duty), maplist(condition_covered(ConditionValues, Conditions), OtherConditions)), Blockers),
    truth_of_list(Blockers, Blocked),
    truth_not(Blocked, Truth).

condition_covered(ConditionValues, DutyConditions, Condition) :-
    condition_status(Condition, ConditionValues, Status),
    memberd_t(Condition, DutyConditions, Among),
    covered(Status, Among).

covered(holds, _).
covered(open, true).
covered(fails, true).

condition_key_changeable_t(ConditionValues, Views, Key, Truth) :-
    implements(eu_reg_2024_1774_art_17_2),
    condition_key_values(Key, Values),
    findall(Duty - HoldingValue - FailingValue, (member(HoldingValue, Values), member(FailingValue, Values), member(duty(Duty, _, _, Conditions, Reach, KeyValue), Views), open_reach(Reach), dif(KeyValue, true), member(condition(Key, Atoms), Conditions), memberd_t(HoldingValue, Atoms, true), memberd_t(FailingValue, Atoms, false), unblocked_t(Views, ConditionValues, Duty, Conditions, Key, FailingValue, true)), Witnesses),
    truth_of_list(Witnesses, Truth).

unblocked_t(Views, ConditionValues, Duty, DutyConditions, Key, FailingValue, Truth) :-
    findall(Other, (member(duty(Other, _, _, OtherConditions, _, false), Views), dif(Other, Duty), key_condition_allows(OtherConditions, Key, FailingValue), maplist(other_condition_covered(Key, ConditionValues, DutyConditions), OtherConditions)), Blockers),
    truth_of_list(Blockers, Blocked),
    truth_not(Blocked, Truth).

key_condition_allows(Conditions, Key, Value) :-
    findall(Atoms, member(condition(Key, Atoms), Conditions), Found),
    found_condition_allows(Found, Value).

found_condition_allows([], _).
found_condition_allows([Atoms], Value) :-
    memberd_t(Value, Atoms, true).

other_condition_covered(Key, _, _, condition(Key, _)).
other_condition_covered(Key, ConditionValues, DutyConditions, condition(OtherKey, Atoms)) :-
    dif(OtherKey, Key),
    condition_covered(ConditionValues, DutyConditions, condition(OtherKey, Atoms)).

condition_key_decides_alone_t(ConditionValues, Views, Key, Truth) :-
    implements(eu_reg_2024_1774_art_17_2),
    findall(Duty, (member(duty(Duty, _, _, Conditions, _, false), Views), member(condition(Key, _), Conditions), maplist(other_condition_holds(Key, ConditionValues), Conditions)), Duties),
    truth_of_list(Duties, Truth).

other_condition_holds(Key, _, condition(Key, _)).
other_condition_holds(Key, ConditionValues, condition(OtherKey, Atoms)) :-
    dif(OtherKey, Key),
    condition_status(condition(OtherKey, Atoms), ConditionValues, holds).

complete_unsure_keys(state(ConditionValues, Views), Keys) :-
    implements(eu_reg_2024_1774_art_17_1),
    findall(Key, (member(duty(Duty, Key, _, Conditions, Reach, unsure), Views), open_reach(Reach), duty_key_changeable_t(Views, ConditionValues, Duty, Conditions, true)), Keys).

ict_change_management_duties_outstanding(Profile, Result, Citations) :-
    dora_rts_change_management_input_problems(Profile, Problems),
    outstanding_after_check(Problems, Profile, Result, Citations).

outstanding_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
outstanding_after_check([], Profile, Result, Citations) :-
    key_value(Profile, financial_entity_is_article_16_1_entity, GateValue),
    outstanding_after_gate(GateValue, Profile, Result, Citations).

outstanding_after_gate(true, _, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    implements(eu_reg_2022_2554_art_16_1),
    implements(eu_reg_2024_1774_art_28_1).
outstanding_after_gate(absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []).
outstanding_after_gate(false, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    profile_state(Profile, State),
    outstanding_missing_keys(State, MissingKeys),
    outstanding_after_missing(MissingKeys, Profile, State, Result, Citations).

outstanding_after_missing([Key|_], _, _, indeterminate([Key]), []).
outstanding_after_missing([], Profile, State, Result, Citations) :-
    outstanding_unsure_keys(State, UnsureKeys),
    outstanding_after_unsure(UnsureKeys, Profile, State, Result, Citations).

outstanding_after_unsure([Key|Keys], Profile, _, Result, []) :-
    referral([Key|Keys], Profile, Result).
outstanding_after_unsure([], _, State, Result, Citations) :-
    failing_duties(State, Failing),
    outstanding_final(Failing, State, Result, Citations).

outstanding_final([], _, none_outstanding, Citations) :-
    implements(eu_reg_2024_1774_art_17_1),
    fixed_citations(Citations).
outstanding_final([Duty|Duties], State, outstanding([Duty|Duties]), Citations) :-
    implements(eu_reg_2024_1774_art_17_1),
    failing_citations(State, Citations).

outstanding_missing_keys(state(ConditionValues, Views), MissingKeys) :-
    implements(eu_reg_2024_1774_art_17_2),
    condition_key_order(ConditionKeys),
    findall(Key, (member(Key, ConditionKeys), member(Key - absent, ConditionValues), carries_condition_of_open_untrue_duty_t(Views, Key, true)), ConditionMissing),
    findall(Key, (member(duty(_, Key, _, _, Reach, absent), Views), open_reach(Reach)), DutyMissing),
    append(ConditionMissing, DutyMissing, MissingKeys).

carries_condition_of_open_untrue_duty_t(Views, Key, Truth) :-
    findall(Duty, (member(duty(Duty, _, _, Conditions, Reach, KeyValue), Views), open_reach(Reach), dif(KeyValue, true), member(condition(Key, _), Conditions)), Duties),
    truth_of_list(Duties, Truth).

outstanding_unsure_keys(state(_, Views), Keys) :-
    implements(eu_reg_2024_1774_art_17_1),
    findall(Key, (member(duty(_, Key, _, _, Reach, unsure), Views), open_reach(Reach)), Keys).

decide_dora_rts_change_management(Profile, dora_rts_change_management_verdict(Status, Citations)) :-
    ict_change_management_duties_complete(Profile, Status, Citations).

dora_rts_change_management_status(Profile, Status) :-
    decide_dora_rts_change_management(Profile, dora_rts_change_management_verdict(Status, _Citations)).

dora_rts_change_management_checklist(Profile, Items) :-
    dora_rts_change_management_input_problems(Profile, Problems),
    checklist_after_check(Problems, Profile, Items).

checklist_after_check([Problem|Problems], _, [item(profile, unmet(input_problems([Problem|Problems])), cite(eu_reg_2024_1774_art_17_1))]).
checklist_after_check([], Profile, [GateItem|DutyItems]) :-
    key_value(Profile, financial_entity_is_article_16_1_entity, GateValue),
    gate_item(GateValue, GateItem),
    profile_state(Profile, state(ConditionValues, Views)),
    maplist(duty_item(ConditionValues), Views, DutyItems).

gate_item(false, item(not_simplified_framework_entity, met, cite(eu_reg_2022_2554_art_16_1))) :-
    implements(eu_reg_2022_2554_art_16_1).
gate_item(true, item(not_simplified_framework_entity, unmet(simplified_framework_entity), cite(eu_reg_2022_2554_art_16_1))) :-
    implements(eu_reg_2022_2554_art_16_1).
gate_item(absent, item(not_simplified_framework_entity, unknown([financial_entity_is_article_16_1_entity]), cite(eu_reg_2022_2554_art_16_1))).

duty_item(ConditionValues, duty(Duty, Key, Citation, Conditions, Reach, KeyValue), item(Duty, Status, Citation)) :-
    duty_item_status(Reach, KeyValue, Key, Conditions, ConditionValues, Status).

duty_item_status(excluded, _, _, _, _, inapplicable).
duty_item_status(applies, true, _, _, _, met).
duty_item_status(applies, false, Key, _, _, unmet(Key)).
duty_item_status(applies, unsure, Key, _, _, unknown([Key])).
duty_item_status(applies, absent, Key, _, _, unknown([Key])).
duty_item_status(pending, _, _, Conditions, ConditionValues, unknown(OpenKeys)) :-
    findall(ConditionKey, (member(condition(ConditionKey, _), Conditions), member(ConditionKey - absent, ConditionValues)), OpenKeys).

dora_rts_change_management_decision_resolvable(Profile) :-
    decide_dora_rts_change_management(Profile, _Verdict).

always_true_attributes(Attributes) :-
    duty_order(Duties),
    findall(attribute(Key, true), (member(Duty, Duties), duty_row(Duty, Key, _, [])), Attributes).

test(the_gate_true_answers_simplified_framework_entity) :-
    ict_change_management_duties_required([attribute(financial_entity_is_article_16_1_entity, true)], simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(the_gate_absent_is_named_first) :-
    ict_change_management_duties_complete([attribute(dora_entity_type, credit_institution)], indeterminate([financial_entity_is_article_16_1_entity]), []).
test(the_type_is_asked_first_in_required) :-
    ict_change_management_duties_required([attribute(financial_entity_is_article_16_1_entity, false)], indeterminate([dora_entity_type]), []).
test(a_credit_institution_has_thirteen_duties) :-
    ict_change_management_duties_required([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, credit_institution)], required(Duties), Citations),
    length(Duties, 13),
    Citations == [cite(eu_reg_2024_1774_art_17_1)].
test(no_significant_change_means_the_type_is_not_asked) :-
    ict_change_management_duties_required([attribute(financial_entity_is_article_16_1_entity, false), attribute(significant_changes_made_to_ict_systems, false)], required(Duties), _),
    length(Duties, 13).
test(a_central_counterparty_is_asked_the_trigger) :-
    ict_change_management_duties_required([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, central_counterparty)], indeterminate([significant_changes_made_to_ict_systems]), []).
test(a_central_counterparty_after_significant_changes_has_fifteen_duties) :-
    ict_change_management_duties_required([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, central_counterparty), attribute(significant_changes_made_to_ict_systems, true)], required(Duties), Citations),
    length(Duties, 15),
    append(_, [stringent_testing_after_significant_changes, central_counterparty_involvement_of_parties_in_testing], Duties),
    clausal_msort(Citations, [cite(eu_reg_2024_1774_art_17_1), cite(eu_reg_2024_1774_art_17_2)]).
test(all_thirteen_performed_by_a_credit_institution_is_complete) :-
    always_true_attributes(Duties),
    ict_change_management_duties_complete([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, credit_institution)|Duties], complete, Citations),
    clausal_msort(Citations, [cite(eu_reg_2024_1774_art_17_1), cite(eu_reg_2024_1774_art_17_2)]).
test(a_false_duty_decides_before_absent_keys) :-
    ict_change_management_duties_complete([attribute(financial_entity_is_article_16_1_entity, false), attribute(change_roles_described_for_specifying_and_planning, false)], incomplete, _).
test(the_first_applying_duty_key_is_named_before_the_type) :-
    ict_change_management_duties_complete([attribute(financial_entity_is_article_16_1_entity, false)], indeterminate([change_procedures_verify_whether_ict_security_requirements_met]), []).
test(an_unsure_judgement_is_referred_with_every_present_pair) :-
    ict_change_management_duties_complete([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, credit_institution), attribute(change_procedures_verify_whether_ict_security_requirements_met, unsure)], indeterminate([change_procedures_ensure_independence_of_approving_functions]), []).
test(the_unsure_involvement_duty_goes_to_a_lawyer) :-
    always_true_attributes(Duties),
    Profile = [attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, central_counterparty), attribute(significant_changes_made_to_ict_systems, true), attribute(ict_systems_submitted_to_stringent_testing_simulating_stressed_conditions, true), attribute(clearing_members_clients_and_other_parties_involved_in_testing, unsure)|Duties],
    ict_change_management_duties_complete(Profile, needs_legal_review(open_textured(clearing_members_clients_and_other_parties_involved_in_testing, cite(eu_reg_2024_1774_art_17_2)), [inputs_relied_on(Pairs)]), []),
    length(Pairs, 18).
test(a_false_testing_duty_with_the_type_absent_names_the_type) :-
    always_true_attributes(Duties),
    ict_change_management_duties_complete([attribute(financial_entity_is_article_16_1_entity, false), attribute(significant_changes_made_to_ict_systems, true), attribute(ict_systems_submitted_to_stringent_testing_simulating_stressed_conditions, false)|Duties], indeterminate([dora_entity_type]), []).
test(outstanding_lists_failing_duties_in_duty_order) :-
    always_true_attributes(Duties),
    ict_change_management_duties_outstanding([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, central_securities_depository), attribute(significant_changes_made_to_ict_systems, true), attribute(ict_systems_submitted_to_stringent_testing_simulating_stressed_conditions, false), attribute(users_service_providers_and_other_parties_involved_in_testing, true)|Duties], outstanding([stringent_testing_after_significant_changes]), [cite(eu_reg_2024_1774_art_17_2)]).
test(outstanding_with_everything_performed_is_none_outstanding) :-
    always_true_attributes(Duties),
    ict_change_management_duties_outstanding([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, trading_venue)|Duties], none_outstanding, _).
test(a_false_key_does_not_end_the_outstanding_query) :-
    ict_change_management_duties_outstanding([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, credit_institution), attribute(change_procedures_verify_whether_ict_security_requirements_met, false)], indeterminate([change_procedures_ensure_independence_of_approving_functions]), []).
test(input_problems_come_first) :-
    ict_change_management_duties_outstanding([attribute(dora_entity_type, not_a_type)], input_problems([wrong_type(dora_entity_type)]), []).
test(each_query_yields_exactly_one_solution) :-
    findall(Result - Citations, ict_change_management_duties_complete([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, central_counterparty)], Result, Citations), Complete),
    length(Complete, 1),
    findall(Result - Citations, ict_change_management_duties_outstanding([attribute(financial_entity_is_article_16_1_entity, false)], Result, Citations), Outstanding),
    length(Outstanding, 1),
    findall(Result - Citations, ict_change_management_duties_required([], Result, Citations), Required),
    length(Required, 1).
test(the_checklist_carries_a_cite_per_row) :-
    dora_rts_change_management_checklist([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, credit_institution)], Items),
    length(Items, 17),
    member(item(stringent_testing_after_significant_changes, inapplicable, cite(eu_reg_2024_1774_art_17_2)), Items).
test(the_verdict_mirrors_the_complete_query) :-
    decide_dora_rts_change_management([attribute(financial_entity_is_article_16_1_entity, true)], dora_rts_change_management_verdict(simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)])).

test(the_gate_true_gives_no_duty_list, fail) :-
    ict_change_management_duties_required([attribute(financial_entity_is_article_16_1_entity, true)], required(_), _).
test(a_credit_institution_is_not_asked_the_trigger, fail) :-
    ict_change_management_duties_required([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, credit_institution)], indeterminate(_), _).
test(all_thirteen_performed_is_not_incomplete, fail) :-
    always_true_attributes(Duties),
    ict_change_management_duties_complete([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, credit_institution)|Duties], incomplete, _).
