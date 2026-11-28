% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_testing_and_recovery_dora_rts_continuity_testing_and_recovery, [rts_continuity_testing_and_recovery_duties_required/3, rts_continuity_testing_and_recovery_duties_complete/3, rts_continuity_testing_and_recovery_duties_outstanding/3, decide_dora_rts_continuity_testing_and_recovery/2, dora_rts_continuity_testing_and_recovery_status/2, dora_rts_continuity_testing_and_recovery_checklist/2, dora_rts_continuity_testing_and_recovery_decision_resolvable/1, dora_rts_continuity_testing_and_recovery_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_keys_values/3, pairs_keys/2]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2, not_member/2]).
:- use_module(m__eu_dora_rts_continuity_testing_and_recovery_kernel, [dora_rts_continuity_testing_and_recovery_input_problems/2]).
:- use_module(m__eu_dora_rts_continuity_testing_and_recovery_citations, [implements/1]).

dora_rts_continuity_testing_and_recovery_status_values([complete, incomplete, simplified_framework_entity]).

fixed_citations([cite(eu_reg_2024_1774_art_25_1), cite(eu_reg_2024_1774_art_25_2), cite(eu_reg_2024_1774_art_25_3), cite(eu_reg_2024_1774_art_25_4), cite(eu_reg_2024_1774_art_25_5), cite(eu_reg_2024_1774_art_26_1), cite(eu_reg_2024_1774_art_26_2), cite(eu_reg_2024_1774_art_26_3), cite(eu_reg_2024_1774_art_26_4)]).

condition_keys([financial_entity_is_microenterprise, dora_entity_type, financial_entity_uses_ict_services_of_ict_third_party_service_providers]).

condition_values(financial_entity_is_microenterprise, [true, false]).
condition_values(financial_entity_uses_ict_services_of_ict_third_party_service_providers, [true, false]).
condition_values(dora_entity_type, [credit_institution, institution_exempted_pursuant_to_directive_2013_36, payment_institution, exempted_payment_institution, account_information_service_provider, electronic_money_institution, exempted_electronic_money_institution, investment_firm, crypto_asset_service_provider, issuer_of_asset_referenced_tokens, central_securities_depository, central_counterparty, trading_venue, trade_repository, manager_of_alternative_investment_funds, management_company, data_reporting_service_provider, insurance_undertaking, reinsurance_undertaking, insurance_intermediary, reinsurance_intermediary, ancillary_insurance_intermediary, institution_for_occupational_retirement_provision, credit_rating_agency, administrator_of_critical_benchmarks, crowdfunding_service_provider, securitisation_repository, ict_third_party_service_provider, none_of_the_listed_types]).

duty(1, testing_informed_by_business_impact_analysis_and_ict_risk_assessment, continuity_testing_takes_into_account_business_impact_analysis_and_ict_risk_assessment, [cite(eu_reg_2024_1774_art_25_1)], cite(eu_reg_2024_1774_art_25_1), always).
duty(2, assessment_of_continuity_of_critical_or_important_functions, continuity_testing_assesses_continuity_of_critical_or_important_functions, [cite(eu_reg_2024_1774_art_25_2)], cite(eu_reg_2024_1774_art_25_2), always).
duty(3, testing_on_disruption_scenarios, continuity_testing_based_on_scenarios_including_severe_but_plausible_scenarios, [cite(eu_reg_2024_1774_art_25_2_a), cite(eu_reg_2024_1774_art_25_2)], cite(eu_reg_2024_1774_art_25_2), always).
duty(4, testing_of_ict_third_party_services, continuity_testing_contains_testing_of_ict_services_of_ict_third_party_service_providers, [cite(eu_reg_2024_1774_art_25_2_b), cite(eu_reg_2024_1774_art_25_2)], cite(eu_reg_2024_1774_art_25_2), condition(financial_entity_uses_ict_services_of_ict_third_party_service_providers, true)).
duty(5, testing_of_switchover_scenarios, continuity_testing_contains_switchover_scenarios, [cite(eu_reg_2024_1774_art_25_2_c), cite(eu_reg_2024_1774_art_25_2)], cite(eu_reg_2024_1774_art_25_2), condition(financial_entity_is_microenterprise, false)).
duty(6, testing_challenges_plan_assumptions, continuity_testing_challenges_assumptions_of_business_continuity_plans, [cite(eu_reg_2024_1774_art_25_2_d)], cite(eu_reg_2024_1774_art_25_2), always).
duty(7, testing_verifies_ability_to_respond, continuity_testing_contains_procedures_to_verify_ability_to_respond, [cite(eu_reg_2024_1774_art_25_2_e)], cite(eu_reg_2024_1774_art_25_2), always).
duty(8, involvement_of_central_counterparty_parties_in_testing, continuity_testing_involves_clearing_members_external_providers_and_interdependent_institutions, [cite(eu_reg_2024_1774_art_25_3), cite(eu_reg_2024_1774_art_25_3_a), cite(eu_reg_2024_1774_art_25_3_b), cite(eu_reg_2024_1774_art_25_3_c)], cite(eu_reg_2024_1774_art_25_3), condition(dora_entity_type, central_counterparty)).
duty(9, involvement_of_central_securities_depository_parties_in_testing, continuity_testing_involves_users_utilities_market_infrastructures_and_interdependent_institutions, [cite(eu_reg_2024_1774_art_25_4), cite(eu_reg_2024_1774_art_25_4_a), cite(eu_reg_2024_1774_art_25_4_b), cite(eu_reg_2024_1774_art_25_4_c), cite(eu_reg_2024_1774_art_25_4_d), cite(eu_reg_2024_1774_art_25_4_e)], cite(eu_reg_2024_1774_art_25_4), condition(dora_entity_type, central_securities_depository)).
duty(10, documentation_of_test_results, continuity_test_results_documented, [cite(eu_reg_2024_1774_art_25_5)], cite(eu_reg_2024_1774_art_25_5), always).
duty(11, handling_of_test_deficiencies, continuity_test_deficiencies_analysed_addressed_and_reported_to_management_body, [cite(eu_reg_2024_1774_art_25_5)], cite(eu_reg_2024_1774_art_25_5), always).
duty(12, response_and_recovery_plans_informed_by_business_impact_analysis, response_and_recovery_plans_take_into_account_business_impact_analysis, [cite(eu_reg_2024_1774_art_26_1)], cite(eu_reg_2024_1774_art_26_1), always).
duty(13, activation_and_deactivation_conditions, response_and_recovery_plans_specify_activation_and_deactivation_conditions_and_exceptions, [cite(eu_reg_2024_1774_art_26_1_a)], cite(eu_reg_2024_1774_art_26_1), always).
duty(14, actions_for_critical_or_important_ict_systems_and_services, response_and_recovery_plans_describe_actions_for_ict_systems_and_services_supporting_critical_or_important_functions, [cite(eu_reg_2024_1774_art_26_1_b)], cite(eu_reg_2024_1774_art_26_1), always).
duty(15, design_to_meet_recovery_objectives, response_and_recovery_plans_designed_to_meet_recovery_objectives, [cite(eu_reg_2024_1774_art_26_1_c)], cite(eu_reg_2024_1774_art_26_1), always).
duty(16, documentation_and_availability_of_plans, response_and_recovery_plans_documented_available_and_accessible_with_roles_and_responsibilities, [cite(eu_reg_2024_1774_art_26_1_d), cite(eu_reg_2024_1774_art_26_1)], cite(eu_reg_2024_1774_art_26_1), always).
duty(17, short_and_long_term_recovery_options, response_and_recovery_plans_provide_short_term_and_long_term_recovery_options, [cite(eu_reg_2024_1774_art_26_1_e)], cite(eu_reg_2024_1774_art_26_1), always).
duty(18, plan_objectives_and_success_conditions, response_and_recovery_plans_lay_down_objectives_and_conditions_of_successful_execution, [cite(eu_reg_2024_1774_art_26_1_f)], cite(eu_reg_2024_1774_art_26_1), always).
duty(19, identification_of_relevant_scenarios, response_and_recovery_plans_identify_relevant_scenarios, [cite(eu_reg_2024_1774_art_26_2)], cite(eu_reg_2024_1774_art_26_2), always).
duty(20, scenarios_based_on_threats_and_lessons_learned, response_and_recovery_plans_develop_scenarios_on_current_threat_information_and_lessons_learned, [cite(eu_reg_2024_1774_art_26_2)], cite(eu_reg_2024_1774_art_26_2), always).
duty(21, listed_disruption_scenarios, listed_disruption_scenarios_duly_taken_into_account, [cite(eu_reg_2024_1774_art_26_2), cite(eu_reg_2024_1774_art_26_2_a), cite(eu_reg_2024_1774_art_26_2_b), cite(eu_reg_2024_1774_art_26_2_c), cite(eu_reg_2024_1774_art_26_2_d), cite(eu_reg_2024_1774_art_26_2_e), cite(eu_reg_2024_1774_art_26_2_f), cite(eu_reg_2024_1774_art_26_2_g), cite(eu_reg_2024_1774_art_26_2_h), cite(eu_reg_2024_1774_art_26_2_i)], cite(eu_reg_2024_1774_art_26_2), always).
duty(22, alternative_recovery_options, response_and_recovery_plans_consider_alternative_options_where_primary_recovery_measures_may_not_be_feasible, [cite(eu_reg_2024_1774_art_26_3)], cite(eu_reg_2024_1774_art_26_3), always).
duty(23, continuity_measures_for_ict_third_party_service_provider_failures, continuity_measures_for_ict_third_party_service_provider_failures_considered_and_implemented, [cite(eu_reg_2024_1774_art_26_4)], cite(eu_reg_2024_1774_art_26_4), condition(financial_entity_uses_ict_services_of_ict_third_party_service_providers, true)).

key_reading(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).
key_reading(Profile, ProfileKey, given(KeyValue)) :-
    profile_get(Profile, ProfileKey, KeyValue).

root_keys(ProfileKeys) :-
    condition_keys(ConditionKeys),
    findall(DutyKey, duty(_, _, DutyKey, _, _, _), DutyKeys),
    append([financial_entity_is_article_16_1_entity|ConditionKeys], DutyKeys, ProfileKeys).

inputs_relied_on_pairs(Profile, Pairs) :-
    root_keys(ProfileKeys),
    findall(ProfileKey - KeyValue, (member(ProfileKey, ProfileKeys), profile_get(Profile, ProfileKey, KeyValue)), Pairs).

inhabited_truth([], false).
inhabited_truth([_|_], true).

reading_not_true(absent).
reading_not_true(given(false)).
reading_not_true(given(unsure)).

open_state(holds).
open_state(open).

profile_screen(Profile, Screen) :-
    dora_rts_continuity_testing_and_recovery_input_problems(Profile, Problems),
    screen_after_check(Problems, Profile, Screen).

screen_after_check([Problem|Problems], _, problems([Problem|Problems])).
screen_after_check([], Profile, Screen) :-
    key_reading(Profile, financial_entity_is_article_16_1_entity, Reading),
    gate_screen(Reading, Screen).

gate_screen(given(true), simplified_framework) :-
    implements(eu_reg_2022_2554_art_16_1).
gate_screen(given(false), proceed) :-
    implements(eu_reg_2022_2554_art_16_1).
gate_screen(absent, gate_absent) :-
    implements(eu_reg_2022_2554_art_16_1).

condition_state(_, always, holds) :-
    implements(eu_reg_2024_1774_art_25_1).
condition_state(Profile, condition(financial_entity_is_microenterprise, Wanted), ConditionState) :-
    implements(eu_reg_2024_1774_art_25_2_c),
    key_reading(Profile, financial_entity_is_microenterprise, Reading),
    reading_condition_state(Reading, Wanted, ConditionState).
condition_state(Profile, condition(dora_entity_type, central_counterparty), ConditionState) :-
    implements(eu_reg_2024_1774_art_25_3),
    key_reading(Profile, dora_entity_type, Reading),
    reading_condition_state(Reading, central_counterparty, ConditionState).
condition_state(Profile, condition(dora_entity_type, central_securities_depository), ConditionState) :-
    implements(eu_reg_2024_1774_art_25_4),
    key_reading(Profile, dora_entity_type, Reading),
    reading_condition_state(Reading, central_securities_depository, ConditionState).
condition_state(Profile, condition(financial_entity_uses_ict_services_of_ict_third_party_service_providers, Wanted), ConditionState) :-
    implements(eu_reg_2024_1774_art_25_2_b),
    key_reading(Profile, financial_entity_uses_ict_services_of_ict_third_party_service_providers, Reading),
    reading_condition_state(Reading, Wanted, ConditionState).

reading_condition_state(absent, _, open).
reading_condition_state(given(Given), Wanted, holds) :-
    Given == Wanted.
reading_condition_state(given(Given), Wanted, fails) :-
    Given \== Wanted.

duty_records(Profile, Records) :-
    findall(Standing, duty_record(Profile, Standing), Records).

duty_record(Profile, duty_standing(Index, DutyName, DutyKey, Citations, Paragraph, Condition, ConditionState, Reading)) :-
    duty(Index, DutyName, DutyKey, Citations, Paragraph, Condition),
    condition_state(Profile, Condition, ConditionState),
    key_reading(Profile, DutyKey, Reading).

failing_duties(Records, Failing) :-
    implements(eu_reg_2024_1774_art_25_1),
    findall(DutyName, member(duty_standing(_, DutyName, _, _, _, _, holds, given(false)), Records), Failing).

failing_citations(Records, Citations) :-
    findall(CitationList, member(duty_standing(_, _, _, CitationList, _, _, holds, given(false)), Records), CitationLists),
    append(CitationLists, FlatCitations),
    sort(FlatCitations, Citations).

rts_continuity_testing_and_recovery_duties_required(Profile, Result, Citations) :-
    profile_screen(Profile, Screen),
    required_answer(Screen, Profile, Result, Citations).

required_answer(problems(Problems), _, input_problems(Problems), []).
required_answer(simplified_framework, _, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
required_answer(gate_absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []).
required_answer(proceed, Profile, Result, Citations) :-
    condition_keys(ConditionKeys),
    first_absent_key(Profile, ConditionKeys, Found),
    required_after_conditions(Found, Profile, Result, Citations).

first_absent_key(_, [], none).
first_absent_key(Profile, [ProfileKey|ProfileKeys], Found) :-
    key_reading(Profile, ProfileKey, Reading),
    first_absent_step(Reading, ProfileKey, Profile, ProfileKeys, Found).

first_absent_step(absent, ProfileKey, _, _, found(ProfileKey)).
first_absent_step(given(_), _, Profile, ProfileKeys, Found) :-
    first_absent_key(Profile, ProfileKeys, Found).

required_after_conditions(found(ProfileKey), _, indeterminate([ProfileKey]), []).
required_after_conditions(none, Profile, required(Duties), Citations) :-
    implements(eu_reg_2024_1774_art_25_1),
    findall(DutyName - Paragraph, applying_duty(Profile, DutyName, Paragraph), Applying),
    pairs_keys_values(Applying, Duties, Paragraphs),
    sort(Paragraphs, Citations).

applying_duty(Profile, DutyName, Paragraph) :-
    duty(_, DutyName, _, _, Paragraph, Condition),
    condition_state(Profile, Condition, holds).

rts_continuity_testing_and_recovery_duties_complete(Profile, Result, Citations) :-
    profile_screen(Profile, Screen),
    complete_answer(Screen, Profile, Result, Citations).

complete_answer(problems(Problems), _, input_problems(Problems), []).
complete_answer(simplified_framework, _, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
complete_answer(gate_absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []).
complete_answer(proceed, Profile, Result, Citations) :-
    duty_records(Profile, Records),
    failing_duties(Records, Failing),
    complete_after_failing(Failing, Profile, Records, Result, Citations).

complete_after_failing([_|_], _, _, incomplete, Citations) :-
    fixed_citations(Citations).
complete_after_failing([], Profile, Records, Result, Citations) :-
    unsettled_keys(Records, Unsettled),
    complete_after_unsettled(Unsettled, Profile, Records, Result, Citations).

unsettled_keys(Records, Unsettled) :-
    findall(DutyKey, (member(duty_standing(_, _, DutyKey, _, _, _, ConditionState, Reading), Records), open_state(ConditionState), reading_not_true(Reading)), Unsettled).

complete_after_unsettled([], _, _, complete, Citations) :-
    fixed_citations(Citations).
complete_after_unsettled([_|_], Profile, Records, Result, Citations) :-
    complete_absent_candidates(Profile, Records, Candidates),
    complete_after_absent(Candidates, Profile, Records, Result, Citations).

complete_after_absent([Candidate|Candidates], _, _, indeterminate([ProfileKey]), []) :-
    named_candidate([Candidate|Candidates], ProfileKey).
complete_after_absent([], Profile, Records, Result, Citations) :-
    complete_unsure_keys(Records, Unsure),
    complete_referral(Unsure, Profile, Result, Citations).

complete_referral([ProfileKey - Citation|_], Profile, needs_legal_review(open_textured(ProfileKey, Citation), [inputs_relied_on(Pairs)]), []) :-
    inputs_relied_on_pairs(Profile, Pairs).

complete_absent_candidates(Profile, Records, Candidates) :-
    condition_keys(ConditionKeys),
    findall(ProfileKey - DecidesAlone, condition_key_candidate(Profile, Records, ConditionKeys, ProfileKey, DecidesAlone), ConditionCandidates),
    findall(DutyKey - DecidesAlone, duty_key_candidate(Records, DutyKey, DecidesAlone), DutyCandidates),
    append(ConditionCandidates, DutyCandidates, Candidates).

condition_key_candidate(Profile, Records, ConditionKeys, ProfileKey, DecidesAlone) :-
    member(ProfileKey, ConditionKeys),
    key_reading(Profile, ProfileKey, absent),
    condition_key_can_change_answer(ProfileKey, Records, true),
    condition_key_decides_alone(ProfileKey, Records, DecidesAlone).

duty_key_candidate(Records, DutyKey, DecidesAlone) :-
    member(duty_standing(Index, _, DutyKey, _, _, Condition, ConditionState, absent), Records),
    open_state(ConditionState),
    duty_key_unblocked(Index, Condition, Records),
    state_decides_alone(ConditionState, DecidesAlone).

duty_key_unblocked(Index, Condition, Records) :-
    implements(eu_reg_2024_1774_art_25_1),
    findall(OtherCondition, other_false_condition(Index, Records, OtherCondition), FalseConditions),
    not_member(Condition, FalseConditions).

other_false_condition(Index, Records, OtherCondition) :-
    member(duty_standing(OtherIndex, _, _, _, _, OtherCondition, _, given(false)), Records),
    OtherIndex \== Index.

condition_key_can_change_answer(ProfileKey, Records, TruthValue) :-
    implements(eu_reg_2024_1774_art_25_2),
    condition_values(ProfileKey, KeyValues),
    findall(Index, condition_change_witness(ProfileKey, KeyValues, Records, Index), Witnesses),
    inhabited_truth(Witnesses, TruthValue).

condition_change_witness(ProfileKey, KeyValues, Records, Index) :-
    member(duty_standing(Index, _, _, _, _, condition(ProfileKey, Wanted), _, Reading), Records),
    reading_not_true(Reading),
    findall(Blocked, blocking_value(ProfileKey, Index, Records, Blocked), BlockedValues),
    member(OtherValue, KeyValues),
    OtherValue \== Wanted,
    not_member(OtherValue, BlockedValues).

blocking_value(ProfileKey, Index, Records, Blocked) :-
    member(duty_standing(OtherIndex, _, _, _, _, condition(ProfileKey, Blocked), _, given(false)), Records),
    OtherIndex \== Index.

condition_key_decides_alone(ProfileKey, Records, TruthValue) :-
    findall(Index, member(duty_standing(Index, _, _, _, _, condition(ProfileKey, _), _, given(false)), Records), Witnesses),
    inhabited_truth(Witnesses, TruthValue).

state_decides_alone(holds, true).
state_decides_alone(open, false).

named_candidate(Candidates, ProfileKey) :-
    findall(AloneKey, member(AloneKey - true, Candidates), AloneKeys),
    named_from(AloneKeys, Candidates, ProfileKey).

named_from([ProfileKey|_], _, ProfileKey).
named_from([], [ProfileKey - _|_], ProfileKey).

complete_unsure_keys(Records, Unsure) :-
    findall(DutyKey - Citation, complete_unsure_key(Records, DutyKey, Citation), Unsure).

complete_unsure_key(Records, DutyKey, Citation) :-
    member(duty_standing(Index, _, DutyKey, [Citation|_], _, Condition, ConditionState, given(unsure)), Records),
    open_state(ConditionState),
    duty_key_unblocked(Index, Condition, Records).

rts_continuity_testing_and_recovery_duties_outstanding(Profile, Result, Citations) :-
    profile_screen(Profile, Screen),
    outstanding_answer(Screen, Profile, Result, Citations).

outstanding_answer(problems(Problems), _, input_problems(Problems), []).
outstanding_answer(simplified_framework, _, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
outstanding_answer(gate_absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []).
outstanding_answer(proceed, Profile, Result, Citations) :-
    duty_records(Profile, Records),
    outstanding_absent_candidates(Profile, Records, Candidates),
    outstanding_after_absent(Candidates, Profile, Records, Result, Citations).

outstanding_absent_candidates(Profile, Records, Candidates) :-
    condition_keys(ConditionKeys),
    findall(ProfileKey, outstanding_condition_candidate(Profile, Records, ConditionKeys, ProfileKey), ConditionCandidates),
    findall(DutyKey, (member(duty_standing(_, _, DutyKey, _, _, _, ConditionState, absent), Records), open_state(ConditionState)), DutyCandidates),
    append(ConditionCandidates, DutyCandidates, Candidates).

outstanding_condition_candidate(Profile, Records, ConditionKeys, ProfileKey) :-
    member(ProfileKey, ConditionKeys),
    key_reading(Profile, ProfileKey, absent),
    condition_key_governs_unsettled(ProfileKey, Records, true).

condition_key_governs_unsettled(ProfileKey, Records, TruthValue) :-
    implements(eu_reg_2024_1774_art_25_2),
    findall(Index, governed_unsettled(ProfileKey, Records, Index), Witnesses),
    inhabited_truth(Witnesses, TruthValue).

governed_unsettled(ProfileKey, Records, Index) :-
    member(duty_standing(Index, _, _, _, _, condition(ProfileKey, _), ConditionState, Reading), Records),
    open_state(ConditionState),
    reading_not_true(Reading).

outstanding_after_absent([ProfileKey|_], _, _, indeterminate([ProfileKey]), []).
outstanding_after_absent([], Profile, Records, Result, Citations) :-
    findall(DutyKey - Citation, (member(duty_standing(_, _, DutyKey, [Citation|_], _, _, ConditionState, given(unsure)), Records), open_state(ConditionState)), Unsure),
    outstanding_after_unsure(Unsure, Profile, Records, Result, Citations).

outstanding_after_unsure([DutyKey - Citation|_], Profile, _, needs_legal_review(open_textured(DutyKey, Citation), [inputs_relied_on(Pairs)]), []) :-
    inputs_relied_on_pairs(Profile, Pairs).
outstanding_after_unsure([], _, Records, Result, Citations) :-
    failing_duties(Records, Failing),
    failing_citations(Records, FailingCitations),
    outstanding_final(Failing, FailingCitations, Result, Citations).

outstanding_final([], _, none_outstanding, Citations) :-
    fixed_citations(Citations).
outstanding_final([DutyName|Duties], FailingCitations, outstanding([DutyName|Duties]), FailingCitations).

decide_dora_rts_continuity_testing_and_recovery(Profile, dora_rts_continuity_testing_and_recovery_verdict(Status, Citations)) :-
    rts_continuity_testing_and_recovery_duties_complete(Profile, Status, Citations).

dora_rts_continuity_testing_and_recovery_status(Profile, Status) :-
    decide_dora_rts_continuity_testing_and_recovery(Profile, dora_rts_continuity_testing_and_recovery_verdict(Status, _Citations)).

dora_rts_continuity_testing_and_recovery_checklist(Profile, Items) :-
    profile_screen(Profile, Screen),
    checklist_for(Screen, Profile, Items).

checklist_for(problems(Problems), _, [item(input_check, unmet(input_problems(Problems)), [])]).
checklist_for(simplified_framework, _, [item(article_16_1_gate, unmet(simplified_framework_entity), [cite(eu_reg_2022_2554_art_16_1)])]).
checklist_for(gate_absent, _, [item(article_16_1_gate, unknown([financial_entity_is_article_16_1_entity]), [cite(eu_reg_2022_2554_art_16_1)])]).
checklist_for(proceed, Profile, [item(article_16_1_gate, met, [cite(eu_reg_2022_2554_art_16_1)])|DutyItems]) :-
    duty_records(Profile, Records),
    findall(item(DutyName, ItemStatus, Citations), duty_item(Records, DutyName, ItemStatus, Citations), DutyItems).

duty_item(Records, DutyName, ItemStatus, Citations) :-
    member(duty_standing(_, DutyName, DutyKey, Citations, _, Condition, ConditionState, Reading), Records),
    item_status(ConditionState, Reading, DutyKey, Condition, ItemStatus).

item_status(holds, given(true), _, _, met).
item_status(holds, given(false), _, _, unmet(not_performed)).
item_status(holds, given(unsure), DutyKey, _, unknown([DutyKey])).
item_status(holds, absent, DutyKey, _, unknown([DutyKey])).
item_status(open, _, _, condition(ConditionKey, _), unknown([ConditionKey])).
item_status(fails, _, _, _, inapplicable).

dora_rts_continuity_testing_and_recovery_decision_resolvable(Profile) :-
    decide_dora_rts_continuity_testing_and_recovery(Profile, _Verdict).

judged_attributes(Overrides, Attributes) :-
    pairs_keys(Overrides, OverrideKeys),
    findall(attribute(DutyKey, Judgement), (duty(_, _, DutyKey, _, _, _), override_judgement(DutyKey, Overrides, OverrideKeys, Judgement)), Attributes).

override_judgement(DutyKey, Overrides, _, Judgement) :-
    member(DutyKey - Judgement, Overrides).
override_judgement(DutyKey, _, OverrideKeys, true) :-
    not_member(DutyKey, OverrideKeys).

test_profile(Microenterprise, EntityType, UsesProviders, Overrides, Profile) :-
    judged_attributes(Overrides, Attributes),
    append([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, Microenterprise), attribute(dora_entity_type, EntityType), attribute(financial_entity_uses_ict_services_of_ict_third_party_service_providers, UsesProviders)], Attributes, Profile).

test(an_empty_profile_asks_for_the_gate) :-
    findall(Result - Citations, rts_continuity_testing_and_recovery_duties_required([], Result, Citations), Answers),
    Answers == [indeterminate([financial_entity_is_article_16_1_entity]) - []].
test(the_gate_true_is_a_simplified_framework_entity) :-
    findall(Result - Citations, rts_continuity_testing_and_recovery_duties_complete([attribute(financial_entity_is_article_16_1_entity, true)], Result, Citations), Answers),
    Answers == [simplified_framework_entity - [cite(eu_reg_2022_2554_art_16_1)]].
test(an_unknown_key_is_an_input_problem) :-
    findall(Result - Citations, rts_continuity_testing_and_recovery_duties_outstanding([attribute(colour, blue)], Result, Citations), Answers),
    Answers == [input_problems([unknown_key(colour)]) - []].
test(the_gate_false_alone_asks_for_the_size) :-
    rts_continuity_testing_and_recovery_duties_required([attribute(financial_entity_is_article_16_1_entity, false)], Result, []),
    Result == indeterminate([financial_entity_is_microenterprise]).
test(a_credit_institution_using_providers_has_twenty_one_duties) :-
    test_profile(false, credit_institution, true, [], Profile),
    findall(Result - Citations, rts_continuity_testing_and_recovery_duties_required(Profile, Result, Citations), [required(Duties) - Citations]),
    length(Duties, 21),
    length(Citations, 7).
test(a_micro_central_counterparty_without_providers_has_nineteen_duties) :-
    test_profile(true, central_counterparty, false, [], Profile),
    rts_continuity_testing_and_recovery_duties_required(Profile, required(Duties), Citations),
    length(Duties, 19),
    member(involvement_of_central_counterparty_parties_in_testing, Duties),
    length(Citations, 7).
test(every_duty_performed_is_complete) :-
    test_profile(false, credit_institution, true, [], Profile),
    findall(Result - Citations, rts_continuity_testing_and_recovery_duties_complete(Profile, Result, Citations), [complete - Citations]),
    length(Citations, 9).
test(a_false_duty_is_incomplete) :-
    test_profile(false, credit_institution, true, [continuity_test_results_documented - false], Profile),
    rts_continuity_testing_and_recovery_duties_complete(Profile, incomplete, _).
test(a_false_duty_is_outstanding) :-
    test_profile(false, credit_institution, true, [continuity_test_results_documented - false], Profile),
    findall(Result - Citations, rts_continuity_testing_and_recovery_duties_outstanding(Profile, Result, Citations), Answers),
    Answers == [outstanding([documentation_of_test_results]) - [cite(eu_reg_2024_1774_art_25_5)]].
test(nothing_but_the_gate_asks_for_the_first_duty_key) :-
    rts_continuity_testing_and_recovery_duties_complete([attribute(financial_entity_is_article_16_1_entity, false)], Result, []),
    Result == indeterminate([continuity_testing_takes_into_account_business_impact_analysis_and_ict_risk_assessment]).
test(the_always_duties_performed_ask_for_the_size) :-
    findall(attribute(DutyKey, true), duty(_, _, DutyKey, _, _, always), Attributes),
    rts_continuity_testing_and_recovery_duties_complete([attribute(financial_entity_is_article_16_1_entity, false)|Attributes], Result, []),
    Result == indeterminate([financial_entity_is_microenterprise]).
test(a_false_provider_duty_asks_for_the_trigger_first) :-
    judged_attributes([continuity_testing_contains_testing_of_ict_services_of_ict_third_party_service_providers - false], Attributes),
    rts_continuity_testing_and_recovery_duties_complete([attribute(financial_entity_is_article_16_1_entity, false)|Attributes], Result, []),
    Result == indeterminate([financial_entity_uses_ict_services_of_ict_third_party_service_providers]).
test(an_unsure_duty_goes_to_a_lawyer) :-
    test_profile(false, credit_institution, true, [continuity_testing_takes_into_account_business_impact_analysis_and_ict_risk_assessment - unsure], Profile),
    findall(Result, rts_continuity_testing_and_recovery_duties_complete(Profile, Result, []), [needs_legal_review(open_textured(DutyKey, Citation), [inputs_relied_on(Pairs)])]),
    DutyKey == continuity_testing_takes_into_account_business_impact_analysis_and_ict_risk_assessment,
    Citation == cite(eu_reg_2024_1774_art_25_1),
    length(Pairs, 27).
test(the_checklist_has_a_row_per_duty_and_the_gate) :-
    test_profile(false, credit_institution, true, [], Profile),
    dora_rts_continuity_testing_and_recovery_checklist(Profile, Items),
    length(Items, 24).

test(every_duty_performed_is_not_incomplete, fail) :-
    test_profile(false, credit_institution, true, [], Profile),
    rts_continuity_testing_and_recovery_duties_complete(Profile, incomplete, _).
