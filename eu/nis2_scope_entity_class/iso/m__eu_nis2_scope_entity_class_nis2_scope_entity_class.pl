% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_scope_entity_class_nis2_scope_entity_class, [size_class/3, scope_decision/3, entity_class/3, decide_nis2_scope_entity_class/2, nis2_scope_entity_class_status/2, nis2_scope_entity_class_checklist/2, nis2_scope_entity_class_decision_resolvable/1, nis2_scope_entity_class_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [subtract/3, intersection/3, clausal_msort/2]).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__eu_nis2_scope_entity_class_kernel, [nis2_scope_entity_class_input_problems/2]).
:- use_module(m__eu_nis2_scope_entity_class_citations, [implements/1]).

nis2_scope_entity_class_status_values([essential_entity, important_entity, out_of_scope]).

root_keys([annex_i_type, annex_ii_type, services_or_activities_in_union, staff_headcount, annual_turnover_eur, annual_balance_sheet_total_eur, public_electronic_communications_provider, trust_service_provider_status, tld_name_registry, dns_service_provider, sole_provider_of_an_essential_service_in_a_member_state, disruption_could_significantly_impact_public_safety_security_or_health, disruption_could_induce_a_significant_systemic_risk, critical_by_specific_national_or_regional_importance, public_administration_kind, public_administration_in_national_security_defence_or_law_enforcement, critical_entity_under_directive_2022_2557, domain_name_registration_service_entity, exempted_from_dora_scope_by_member_state, identified_by_member_state_as_essential_entity, former_operator_of_essential_services_kept_essential_by_member_state]).

judgement_keys([annex_i_type, annex_ii_type, sole_provider_of_an_essential_service_in_a_member_state, disruption_could_significantly_impact_public_safety_security_or_health, disruption_could_induce_a_significant_systemic_risk, critical_by_specific_national_or_regional_importance]).

gate_priority([exempted_from_dora_scope_by_member_state, critical_entity_under_directive_2022_2557, public_administration_in_national_security_defence_or_law_enforcement, trust_service_provider_status, domain_name_registration_service_entity, annex_i_type, annex_ii_type, public_administration_kind, services_or_activities_in_union, staff_headcount, annual_turnover_eur, annual_balance_sheet_total_eur, public_electronic_communications_provider, tld_name_registry, dns_service_provider, sole_provider_of_an_essential_service_in_a_member_state, disruption_could_significantly_impact_public_safety_security_or_health, disruption_could_induce_a_significant_systemic_risk, critical_by_specific_national_or_regional_importance, identified_by_member_state_as_essential_entity, former_operator_of_essential_services_kept_essential_by_member_state]).

key_kind(annex_i_type, judgement).
key_kind(annex_ii_type, judgement).
key_kind(services_or_activities_in_union, crisp).
key_kind(staff_headcount, figure).
key_kind(annual_turnover_eur, figure).
key_kind(annual_balance_sheet_total_eur, figure).
key_kind(public_electronic_communications_provider, crisp).
key_kind(trust_service_provider_status, enumeration).
key_kind(tld_name_registry, crisp).
key_kind(dns_service_provider, crisp).
key_kind(sole_provider_of_an_essential_service_in_a_member_state, judgement).
key_kind(disruption_could_significantly_impact_public_safety_security_or_health, judgement).
key_kind(disruption_could_induce_a_significant_systemic_risk, judgement).
key_kind(critical_by_specific_national_or_regional_importance, judgement).
key_kind(public_administration_kind, enumeration).
key_kind(public_administration_in_national_security_defence_or_law_enforcement, crisp).
key_kind(critical_entity_under_directive_2022_2557, crisp).
key_kind(domain_name_registration_service_entity, crisp).
key_kind(exempted_from_dora_scope_by_member_state, crisp).
key_kind(identified_by_member_state_as_essential_entity, crisp).
key_kind(former_operator_of_essential_services_kept_essential_by_member_state, crisp).

key_domain(annex_i_type, [true, false]).
key_domain(annex_ii_type, [true, false]).
key_domain(services_or_activities_in_union, [true, false]).
key_domain(staff_headcount, [1, 2, 3, 4]).
key_domain(annual_turnover_eur, [1, 2, 3, 4]).
key_domain(annual_balance_sheet_total_eur, [1, 2, 3, 4]).
key_domain(public_electronic_communications_provider, [true, false]).
key_domain(trust_service_provider_status, [not_a_trust_service_provider, non_qualified_trust_service_provider, qualified_trust_service_provider]).
key_domain(tld_name_registry, [true, false]).
key_domain(dns_service_provider, [true, false]).
key_domain(sole_provider_of_an_essential_service_in_a_member_state, [true, false]).
key_domain(disruption_could_significantly_impact_public_safety_security_or_health, [true, false]).
key_domain(disruption_could_induce_a_significant_systemic_risk, [true, false]).
key_domain(critical_by_specific_national_or_regional_importance, [true, false]).
key_domain(public_administration_kind, [not_public_administration, central_government, regional_with_risk_assessed_services, other_public_administration]).
key_domain(public_administration_in_national_security_defence_or_law_enforcement, [true, false]).
key_domain(critical_entity_under_directive_2022_2557, [true, false]).
key_domain(domain_name_registration_service_entity, [true, false]).
key_domain(exempted_from_dora_scope_by_member_state, [true, false]).
key_domain(identified_by_member_state_as_essential_entity, [true, false]).
key_domain(former_operator_of_essential_services_kept_essential_by_member_state, [true, false]).

key_role(annex_i_type, annex_first).
key_role(annex_ii_type, annex_second).
key_role(services_or_activities_in_union, plain).
key_role(staff_headcount, figure(staff)).
key_role(annual_turnover_eur, figure(turnover)).
key_role(annual_balance_sheet_total_eur, figure(balance)).
key_role(public_electronic_communications_provider, plain).
key_role(trust_service_provider_status, plain).
key_role(tld_name_registry, plain).
key_role(dns_service_provider, plain).
key_role(sole_provider_of_an_essential_service_in_a_member_state, plain).
key_role(disruption_could_significantly_impact_public_safety_security_or_health, plain).
key_role(disruption_could_induce_a_significant_systemic_risk, plain).
key_role(critical_by_specific_national_or_regional_importance, plain).
key_role(public_administration_kind, plain).
key_role(public_administration_in_national_security_defence_or_law_enforcement, plain).
key_role(critical_entity_under_directive_2022_2557, plain).
key_role(domain_name_registration_service_entity, plain).
key_role(exempted_from_dora_scope_by_member_state, plain).
key_role(identified_by_member_state_as_essential_entity, plain).
key_role(former_operator_of_essential_services_kept_essential_by_member_state, plain).

variable_keys(annex_type_pair, [annex_i_type, annex_ii_type]).
variable_keys(size_category, [staff_headcount, annual_turnover_eur, annual_balance_sheet_total_eur]).
variable_keys(Variable, [Variable]) :-
    key_role(Variable, plain).

figure_band(staff_headcount, Persons, 1) :-
    implements(eu_recommendation_2003_361_annex_art_2_3),
    Persons #< 10.
figure_band(staff_headcount, Persons, 2) :-
    implements(eu_recommendation_2003_361_annex_art_2_2),
    Persons #>= 10,
    Persons #< 50.
figure_band(staff_headcount, Persons, 3) :-
    implements(eu_recommendation_2003_361_annex_art_2_1),
    Persons #>= 50,
    Persons #< 250.
figure_band(staff_headcount, Persons, 4) :-
    implements(eu_recommendation_2003_361_annex_art_2_1),
    Persons #>= 250.
figure_band(annual_turnover_eur, Euros, 1) :-
    implements(eu_recommendation_2003_361_annex_art_2_3),
    Euros #< 2000001.
figure_band(annual_turnover_eur, Euros, 2) :-
    implements(eu_recommendation_2003_361_annex_art_2_2),
    Euros #> 2000000,
    Euros #< 10000001.
figure_band(annual_turnover_eur, Euros, 3) :-
    implements(eu_recommendation_2003_361_annex_art_2_1),
    Euros #> 10000000,
    Euros #< 50000001.
figure_band(annual_turnover_eur, Euros, 4) :-
    implements(eu_recommendation_2003_361_annex_art_2_1),
    Euros #> 50000000.
figure_band(annual_balance_sheet_total_eur, Euros, 1) :-
    implements(eu_recommendation_2003_361_annex_art_2_3),
    Euros #< 2000001.
figure_band(annual_balance_sheet_total_eur, Euros, 2) :-
    implements(eu_recommendation_2003_361_annex_art_2_2),
    Euros #> 2000000,
    Euros #< 10000001.
figure_band(annual_balance_sheet_total_eur, Euros, 3) :-
    implements(eu_recommendation_2003_361_annex_art_2_1),
    Euros #> 10000000,
    Euros #< 43000001.
figure_band(annual_balance_sheet_total_eur, Euros, 4) :-
    implements(eu_recommendation_2003_361_annex_art_2_1),
    Euros #> 43000000.

band_size_category(StaffBand, TurnoverBand, BalanceBand, Category) :-
    implements(eu_dir_2022_2555_art_2_1),
    lower_band(TurnoverBand, BalanceBand, LowerBand),
    category_from_bands(StaffBand, LowerBand, Category).

lower_band(TurnoverBand, BalanceBand, TurnoverBand) :-
    TurnoverBand #=< BalanceBand.
lower_band(TurnoverBand, BalanceBand, BalanceBand) :-
    TurnoverBand #> BalanceBand.

category_from_bands(4, _, large_enterprise) :-
    implements(eu_recommendation_2003_361_annex_art_2_1).
category_from_bands(1, 1, microenterprise) :-
    implements(eu_recommendation_2003_361_annex_art_2_3).
category_from_bands(1, 2, small_enterprise) :-
    implements(eu_recommendation_2003_361_annex_art_2_2).
category_from_bands(2, LowerBand, small_enterprise) :-
    implements(eu_recommendation_2003_361_annex_art_2_2),
    LowerBand #< 3.
category_from_bands(StaffBand, 3, medium_sized_enterprise) :-
    implements(eu_recommendation_2003_361_annex_art_2_1),
    StaffBand #< 4.
category_from_bands(3, LowerBand, medium_sized_enterprise) :-
    implements(eu_recommendation_2003_361_annex_art_2_1),
    LowerBand #< 3.
category_from_bands(StaffBand, 4, large_enterprise) :-
    implements(eu_recommendation_2003_361_annex_art_2_1),
    StaffBand #< 4.

size_ground(microenterprise, [literal(size_category, [microenterprise])], [cite(eu_dir_2022_2555_art_2_1)]).
size_ground(small_enterprise, [literal(size_category, [small_enterprise])], [cite(eu_dir_2022_2555_art_2_1)]).
size_ground(medium_sized_enterprise, [literal(size_category, [medium_sized_enterprise])], [cite(eu_dir_2022_2555_art_2_1)]).
size_ground(large_enterprise, [literal(size_category, [large_enterprise])], [cite(eu_dir_2022_2555_art_2_1)]).

exclusion_ground(exclusion_public_administration_in_security_areas, gated_by_public_administration_kind, [literal(public_administration_in_national_security_defence_or_law_enforcement, [true]), literal(trust_service_provider_status, [not_a_trust_service_provider])], [cite(eu_dir_2022_2555_art_2_7), cite(eu_dir_2022_2555_art_2_9)]).
exclusion_ground(exclusion_exempted_from_digital_operational_resilience, ungated, [literal(exempted_from_dora_scope_by_member_state, [true])], [cite(eu_dir_2022_2555_art_2_10)]).

scope_ground(scope_critical_entity, [literal(critical_entity_under_directive_2022_2557, [true])], [cite(eu_dir_2022_2555_art_2_3)]).
scope_ground(scope_domain_name_registration, [literal(domain_name_registration_service_entity, [true])], [cite(eu_dir_2022_2555_art_2_4)]).
scope_ground(scope_public_electronic_communications, [literal(annex_type_pair, [pair(true, true), pair(true, false), pair(false, true)]), literal(public_electronic_communications_provider, [true])], [cite(eu_dir_2022_2555_art_2_2_a_i)]).
scope_ground(scope_trust_service, [literal(annex_type_pair, [pair(true, true), pair(true, false), pair(false, true)]), literal(trust_service_provider_status, [non_qualified_trust_service_provider, qualified_trust_service_provider])], [cite(eu_dir_2022_2555_art_2_2_a_ii)]).
scope_ground(scope_top_level_domain_registry, [literal(annex_type_pair, [pair(true, true), pair(true, false), pair(false, true)]), literal(tld_name_registry, [true])], [cite(eu_dir_2022_2555_art_2_2_a_iii)]).
scope_ground(scope_domain_name_system_service, [literal(annex_type_pair, [pair(true, true), pair(true, false), pair(false, true)]), literal(dns_service_provider, [true])], [cite(eu_dir_2022_2555_art_2_2_a_iii)]).
scope_ground(scope_sole_provider, [literal(annex_type_pair, [pair(true, true), pair(true, false), pair(false, true)]), literal(sole_provider_of_an_essential_service_in_a_member_state, [true])], [cite(eu_dir_2022_2555_art_2_2_b)]).
scope_ground(scope_public_safety_security_or_health, [literal(annex_type_pair, [pair(true, true), pair(true, false), pair(false, true)]), literal(disruption_could_significantly_impact_public_safety_security_or_health, [true])], [cite(eu_dir_2022_2555_art_2_2_c)]).
scope_ground(scope_systemic_risk, [literal(annex_type_pair, [pair(true, true), pair(true, false), pair(false, true)]), literal(disruption_could_induce_a_significant_systemic_risk, [true])], [cite(eu_dir_2022_2555_art_2_2_d)]).
scope_ground(scope_specific_importance, [literal(annex_type_pair, [pair(true, true), pair(true, false), pair(false, true)]), literal(critical_by_specific_national_or_regional_importance, [true])], [cite(eu_dir_2022_2555_art_2_2_e)]).
scope_ground(scope_central_government, [literal(annex_type_pair, [pair(true, true), pair(true, false), pair(false, true)]), literal(public_administration_kind, [central_government])], [cite(eu_dir_2022_2555_art_2_2_f_i)]).
scope_ground(scope_regional_administration, [literal(annex_type_pair, [pair(true, true), pair(true, false), pair(false, true)]), literal(public_administration_kind, [regional_with_risk_assessed_services])], [cite(eu_dir_2022_2555_art_2_2_f_ii)]).
scope_ground(scope_medium_sized_or_larger, [literal(annex_type_pair, [pair(true, true), pair(true, false), pair(false, true)]), literal(services_or_activities_in_union, [true]), literal(size_category, [medium_sized_enterprise, large_enterprise])], [cite(eu_dir_2022_2555_art_2_1)]).

class_ground(class_large_annex_i_entity, [literal(annex_type_pair, [pair(true, true), pair(true, false)]), literal(size_category, [large_enterprise])], [cite(eu_dir_2022_2555_art_3_1_a)]).
class_ground(class_qualified_trust_service, [literal(trust_service_provider_status, [qualified_trust_service_provider])], [cite(eu_dir_2022_2555_art_3_1_b)]).
class_ground(class_top_level_domain_registry, [literal(tld_name_registry, [true])], [cite(eu_dir_2022_2555_art_3_1_b)]).
class_ground(class_domain_name_system_service, [literal(dns_service_provider, [true])], [cite(eu_dir_2022_2555_art_3_1_b)]).
class_ground(class_medium_sized_electronic_communications, [literal(public_electronic_communications_provider, [true]), literal(size_category, [medium_sized_enterprise])], [cite(eu_dir_2022_2555_art_3_1_c)]).
class_ground(class_central_government, [literal(public_administration_kind, [central_government])], [cite(eu_dir_2022_2555_art_3_1_d)]).
class_ground(class_identified_as_essential, [literal(annex_type_pair, [pair(true, true), pair(true, false), pair(false, true)]), literal(identified_by_member_state_as_essential_entity, [true])], [cite(eu_dir_2022_2555_art_3_1_e)]).
class_ground(class_critical_entity, [literal(critical_entity_under_directive_2022_2557, [true])], [cite(eu_dir_2022_2555_art_3_1_f)]).
class_ground(class_former_operator_of_essential_services, [literal(former_operator_of_essential_services_kept_essential_by_member_state, [true])], [cite(eu_dir_2022_2555_art_3_1_g)]).

stage_grounds(size, _, Grounds) :-
    implements(eu_dir_2022_2555_art_2_1),
    findall(ground(Answer, Literals, Citations), size_ground(Answer, Literals, Citations), Grounds).
stage_grounds(exclusion, GateState, Grounds) :-
    implements(eu_dir_2022_2555_art_2_7),
    findall(ground(out_of_scope, Literals, Citations), exclusion_row(GateState, Literals, Citations), Grounds).
stage_grounds(scope, _, Grounds) :-
    implements(eu_dir_2022_2555_art_2_2),
    findall(ground(in_scope, Literals, Citations), scope_ground(_, Literals, Citations), Grounds).
stage_grounds(class, _, Grounds) :-
    implements(eu_dir_2022_2555_art_3_1),
    findall(ground(essential_entity, Literals, Citations), class_ground(_, Literals, Citations), Grounds).

exclusion_row(GateState, Literals, Citations) :-
    exclusion_ground(_, Gating, Literals, Citations),
    gate_admits(GateState, Gating).

exclusion_gate(Profile, open) :-
    profile_lacks(Profile, public_administration_kind).
exclusion_gate(Profile, GateState) :-
    implements(eu_dir_2022_2555_art_2_7),
    profile_has(Profile, public_administration_kind),
    profile_get(Profile, public_administration_kind, Kind),
    kind_gate(Kind, GateState).

kind_gate(not_public_administration, closed).
kind_gate(central_government, open).
kind_gate(regional_with_risk_assessed_services, open).
kind_gate(other_public_administration, open).

gate_admits(open, gated_by_public_administration_kind).
gate_admits(open, ungated).
gate_admits(closed, ungated).

profile_sets(Profile, KeySets) :-
    root_keys(RootKeys),
    findall(Key - Values, profile_key_set(Profile, RootKeys, Key, Values), KeySets).

profile_key_set(Profile, RootKeys, Key, Values) :-
    member(Key, RootKeys),
    key_set(Profile, Key, Values).

key_set(Profile, Key, Values) :-
    profile_lacks(Profile, Key),
    key_domain(Key, Values).
key_set(Profile, Key, Values) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value),
    key_kind(Key, Kind),
    value_set(Kind, Key, Value, Values).

value_set(judgement, _, unsure, [true, false]).
value_set(judgement, _, true, [true]).
value_set(judgement, _, false, [false]).
value_set(crisp, _, Value, [Value]).
value_set(enumeration, _, Value, [Value]).
value_set(figure, Key, Value, [Band]) :-
    figure_band(Key, Value, Band).

space_from_sets(KeySets, [annex_type_pair - Pairs, size_category - Categories|PlainEntries]) :-
    cell_value(KeySets, annex_i_type, FirstValues),
    cell_value(KeySets, annex_ii_type, SecondValues),
    findall(pair(First, Second), annex_combination(FirstValues, SecondValues, First, Second), Pairs),
    cell_value(KeySets, staff_headcount, StaffBands),
    cell_value(KeySets, annual_turnover_eur, TurnoverBands),
    cell_value(KeySets, annual_balance_sheet_total_eur, BalanceBands),
    findall(Category, band_combination(StaffBands, TurnoverBands, BalanceBands, Category), RawCategories),
    sort(RawCategories, Categories),
    findall(Key - Values, plain_entry(KeySets, Key, Values), PlainEntries).

annex_combination(FirstValues, SecondValues, First, Second) :-
    member(First, FirstValues),
    member(Second, SecondValues).

band_combination(StaffBands, TurnoverBands, BalanceBands, Category) :-
    member(StaffBand, StaffBands),
    member(TurnoverBand, TurnoverBands),
    member(BalanceBand, BalanceBands),
    band_size_category(StaffBand, TurnoverBand, BalanceBand, Category).

plain_entry(KeySets, Key, Values) :-
    member(Key - Values, KeySets),
    key_role(Key, plain).

cell_value([Name - Values|_], Name, Values).
cell_value([Name - _|Entries], Variable, Values) :-
    dif(Name, Variable),
    cell_value(Entries, Variable, Values).

cell_put([Name - _|Entries], Name, Values, [Name - Values|Entries]).
cell_put([Name - Old|Entries], Variable, Values, [Name - Old|Updated]) :-
    dif(Name, Variable),
    cell_put(Entries, Variable, Values, Updated).

query_tree(Query, GateState, KeySets, DecisionTree) :-
    space_from_sets(KeySets, Space),
    query_program(Query, Program),
    initial_phase(Query, GateState, Phase),
    tree_for(Phase, Program, Space, DecisionTree).

query_program(Query, program(Query, ScopeGrounds, ClassGrounds)) :-
    stage_grounds(scope, open, ScopeGrounds),
    stage_grounds(class, open, ClassGrounds).

initial_phase(size, _, stage(size, Grounds)) :-
    stage_grounds(size, open, Grounds).
initial_phase(scope, GateState, stage(exclusion, Grounds)) :-
    stage_grounds(exclusion, GateState, Grounds).
initial_phase(class, GateState, stage(exclusion, Grounds)) :-
    stage_grounds(exclusion, GateState, Grounds).

tree_for(stage(Stage, []), Program, Space, DecisionTree) :-
    stage_negative(Stage, Program, Space, DecisionTree).
tree_for(stage(Stage, [ground(Answer, Literals, Citations)|Grounds]), Program, Space, DecisionTree) :-
    conjunction_tree(Literals, Space, Program, positive(Stage, Answer, Citations), stage(Stage, Grounds), DecisionTree).

conjunction_tree([], Space, Program, OnTrue, _, DecisionTree) :-
    continuation_tree(OnTrue, Program, Space, DecisionTree).
conjunction_tree([literal(Variable, TrueValues)|Literals], Space, Program, OnTrue, OnFalse, DecisionTree) :-
    cell_value(Space, Variable, Domain),
    intersection(Domain, TrueValues, Inside),
    subtract(Domain, TrueValues, Outside),
    literal_tree(Inside, Outside, Variable, Literals, Space, Program, OnTrue, OnFalse, DecisionTree).

literal_tree([], _, _, _, Space, Program, _, OnFalse, DecisionTree) :-
    continuation_tree(OnFalse, Program, Space, DecisionTree).
literal_tree([_|_], [], _, Literals, Space, Program, OnTrue, OnFalse, DecisionTree) :-
    conjunction_tree(Literals, Space, Program, OnTrue, OnFalse, DecisionTree).
literal_tree([FirstInside|OtherInside], [FirstOutside|OtherOutside], Variable, Literals, Space, Program, OnTrue, OnFalse, DecisionTree) :-
    cell_put(Space, Variable, [FirstInside|OtherInside], InsideSpace),
    cell_put(Space, Variable, [FirstOutside|OtherOutside], OutsideSpace),
    conjunction_tree(Literals, InsideSpace, Program, OnTrue, OnFalse, InsideTree),
    continuation_tree(OnFalse, Program, OutsideSpace, OutsideTree),
    joined_tree(Variable, [FirstInside|OtherInside], [FirstOutside|OtherOutside], InsideTree, OutsideTree, DecisionTree).

continuation_tree(positive(exclusion, _, _), _, _, leaf(out_of_scope, [])) :-
    implements(eu_dir_2022_2555_art_2_7).
continuation_tree(positive(scope, _, Citations), program(scope, _, _), _, leaf(in_scope, Citations)) :-
    implements(eu_dir_2022_2555_art_2_2).
continuation_tree(positive(scope, _, _), program(class, ScopeGrounds, ClassGrounds), Space, DecisionTree) :-
    implements(eu_dir_2022_2555_art_3_1),
    tree_for(stage(class, ClassGrounds), program(class, ScopeGrounds, ClassGrounds), Space, DecisionTree).
continuation_tree(positive(class, _, Citations), _, _, leaf(essential_entity, Citations)) :-
    implements(eu_dir_2022_2555_art_3_1).
continuation_tree(positive(size, Answer, _), _, _, leaf(Answer, [])) :-
    implements(eu_dir_2022_2555_art_2_1).
continuation_tree(stage(Stage, Grounds), Program, Space, DecisionTree) :-
    tree_for(stage(Stage, Grounds), Program, Space, DecisionTree).

stage_negative(exclusion, program(Query, ScopeGrounds, ClassGrounds), Space, DecisionTree) :-
    tree_for(stage(scope, ScopeGrounds), program(Query, ScopeGrounds, ClassGrounds), Space, DecisionTree).
stage_negative(scope, _, _, leaf(out_of_scope, [])) :-
    implements(eu_dir_2022_2555_art_2_1).
stage_negative(class, _, _, leaf(important_entity, [])) :-
    implements(eu_dir_2022_2555_art_3_2).
stage_negative(size, _, _, leaf(large_enterprise, [])) :-
    implements(eu_recommendation_2003_361_annex_art_2_1).

joined_tree(Variable, Inside, Outside, leaf(InsideResult, InsideCitations), leaf(OutsideResult, OutsideCitations), DecisionTree) :-
    memberd_t(InsideResult, [OutsideResult], IsSame),
    joined_leaves(IsSame, Variable, Inside, Outside, leaf(InsideResult, InsideCitations), leaf(OutsideResult, OutsideCitations), DecisionTree).
joined_tree(Variable, Inside, Outside, node(NodeVariable, NodeInside, NodeOutside, NodeTrue, NodeFalse), OutsideTree, node(Variable, Inside, Outside, node(NodeVariable, NodeInside, NodeOutside, NodeTrue, NodeFalse), OutsideTree)).
joined_tree(Variable, Inside, Outside, leaf(Result, Citations), node(NodeVariable, NodeInside, NodeOutside, NodeTrue, NodeFalse), node(Variable, Inside, Outside, leaf(Result, Citations), node(NodeVariable, NodeInside, NodeOutside, NodeTrue, NodeFalse))).

joined_leaves(true, _, _, _, leaf(Result, InsideCitations), leaf(_, OutsideCitations), leaf(Result, Citations)) :-
    append(InsideCitations, OutsideCitations, AllCitations),
    sort(AllCitations, Citations).
joined_leaves(false, Variable, Inside, Outside, InsideTree, OutsideTree, node(Variable, Inside, Outside, InsideTree, OutsideTree)).

can_change_t(Key, DecisionTree, KeySets, Truth) :-
    space_from_sets(KeySets, Space),
    key_role(Key, Role),
    role_flips(Role, Key, KeySets, Flips),
    some_flip_t(Flips, DecisionTree, Space, Truth).

role_flips(plain, Key, KeySets, Flips) :-
    cell_value(KeySets, Key, Values),
    findall(flip(Key, FirstValue, SecondValue), distinct_pair(Values, FirstValue, SecondValue), Flips).
role_flips(annex_first, _, KeySets, Flips) :-
    cell_value(KeySets, annex_i_type, FirstValues),
    cell_value(KeySets, annex_ii_type, SecondValues),
    findall(flip(annex_type_pair, pair(FirstA, Second), pair(FirstB, Second)), annex_first_flip(FirstValues, SecondValues, FirstA, FirstB, Second), Flips).
role_flips(annex_second, _, KeySets, Flips) :-
    cell_value(KeySets, annex_i_type, FirstValues),
    cell_value(KeySets, annex_ii_type, SecondValues),
    findall(flip(annex_type_pair, pair(First, SecondA), pair(First, SecondB)), annex_second_flip(FirstValues, SecondValues, First, SecondA, SecondB), Flips).
role_flips(figure(Measure), _, KeySets, Flips) :-
    cell_value(KeySets, staff_headcount, StaffBands),
    cell_value(KeySets, annual_turnover_eur, TurnoverBands),
    cell_value(KeySets, annual_balance_sheet_total_eur, BalanceBands),
    findall(LowerCategory - HigherCategory, figure_category_pair(Measure, StaffBands, TurnoverBands, BalanceBands, LowerCategory, HigherCategory), RawPairs),
    sort(RawPairs, CategoryPairs),
    findall(flip(size_category, LowerCategory, HigherCategory), member(LowerCategory - HigherCategory, CategoryPairs), Flips).

distinct_pair(Values, FirstValue, SecondValue) :-
    append(_, [FirstValue|Later], Values),
    member(SecondValue, Later).

annex_first_flip(FirstValues, SecondValues, FirstA, FirstB, Second) :-
    distinct_pair(FirstValues, FirstA, FirstB),
    member(Second, SecondValues).

annex_second_flip(FirstValues, SecondValues, First, SecondA, SecondB) :-
    member(First, FirstValues),
    distinct_pair(SecondValues, SecondA, SecondB).

figure_category_pair(staff, StaffBands, TurnoverBands, BalanceBands, LowerCategory, HigherCategory) :-
    distinct_pair(StaffBands, StaffA, StaffB),
    member(TurnoverBand, TurnoverBands),
    member(BalanceBand, BalanceBands),
    band_size_category(StaffA, TurnoverBand, BalanceBand, CategoryA),
    band_size_category(StaffB, TurnoverBand, BalanceBand, CategoryB),
    ordered_categories(CategoryA, CategoryB, LowerCategory, HigherCategory).
figure_category_pair(turnover, StaffBands, TurnoverBands, BalanceBands, LowerCategory, HigherCategory) :-
    member(StaffBand, StaffBands),
    distinct_pair(TurnoverBands, TurnoverA, TurnoverB),
    member(BalanceBand, BalanceBands),
    band_size_category(StaffBand, TurnoverA, BalanceBand, CategoryA),
    band_size_category(StaffBand, TurnoverB, BalanceBand, CategoryB),
    ordered_categories(CategoryA, CategoryB, LowerCategory, HigherCategory).
figure_category_pair(balance, StaffBands, TurnoverBands, BalanceBands, LowerCategory, HigherCategory) :-
    member(StaffBand, StaffBands),
    member(TurnoverBand, TurnoverBands),
    distinct_pair(BalanceBands, BalanceA, BalanceB),
    band_size_category(StaffBand, TurnoverBand, BalanceA, CategoryA),
    band_size_category(StaffBand, TurnoverBand, BalanceB, CategoryB),
    ordered_categories(CategoryA, CategoryB, LowerCategory, HigherCategory).

ordered_categories(CategoryA, CategoryB, LowerCategory, HigherCategory) :-
    dif(CategoryA, CategoryB),
    clausal_msort([CategoryA, CategoryB], [LowerCategory, HigherCategory]).

some_flip_t([], _, _, false).
some_flip_t([Flip|Flips], DecisionTree, Space, Truth) :-
    walk_t(first_side, DecisionTree, DecisionTree, Flip, Space, Found),
    some_flip_next(Found, Flips, DecisionTree, Space, Truth).

some_flip_next(true, _, _, _, true).
some_flip_next(false, Flips, DecisionTree, Space, Truth) :-
    some_flip_t(Flips, DecisionTree, Space, Truth).

walk_t(first_side, node(Variable, Inside, Outside, InsideTree, OutsideTree), SecondTree, Flip, Space, Truth) :-
    flip_value(first_side, Flip, FixedValue),
    step_options(node(Variable, Inside, Outside, InsideTree, OutsideTree), FixedValue, Flip, Space, Options),
    first_options_t(Options, SecondTree, second_side, Flip, Truth).
walk_t(first_side, leaf(Result, Citations), node(Variable, Inside, Outside, InsideTree, OutsideTree), Flip, Space, Truth) :-
    flip_value(second_side, Flip, FixedValue),
    step_options(node(Variable, Inside, Outside, InsideTree, OutsideTree), FixedValue, Flip, Space, Options),
    second_options_t(Options, leaf(Result, Citations), first_side, Flip, Truth).
walk_t(first_side, leaf(FirstResult, _), leaf(SecondResult, _), _, _, Truth) :-
    results_differ_t(FirstResult, SecondResult, Truth).
walk_t(second_side, FirstTree, node(Variable, Inside, Outside, InsideTree, OutsideTree), Flip, Space, Truth) :-
    flip_value(second_side, Flip, FixedValue),
    step_options(node(Variable, Inside, Outside, InsideTree, OutsideTree), FixedValue, Flip, Space, Options),
    second_options_t(Options, FirstTree, first_side, Flip, Truth).
walk_t(second_side, node(Variable, Inside, Outside, InsideTree, OutsideTree), leaf(Result, Citations), Flip, Space, Truth) :-
    flip_value(first_side, Flip, FixedValue),
    step_options(node(Variable, Inside, Outside, InsideTree, OutsideTree), FixedValue, Flip, Space, Options),
    first_options_t(Options, leaf(Result, Citations), second_side, Flip, Truth).
walk_t(second_side, leaf(FirstResult, _), leaf(SecondResult, _), _, _, Truth) :-
    results_differ_t(FirstResult, SecondResult, Truth).

flip_value(first_side, flip(_, FirstValue, _), FirstValue).
flip_value(second_side, flip(_, _, SecondValue), SecondValue).

first_options_t([], _, _, _, false).
first_options_t([option(Child, ChildSpace)|Options], SecondTree, Turn, Flip, Truth) :-
    walk_t(Turn, Child, SecondTree, Flip, ChildSpace, Found),
    first_options_next(Found, Options, SecondTree, Turn, Flip, Truth).

first_options_next(true, _, _, _, _, true).
first_options_next(false, Options, SecondTree, Turn, Flip, Truth) :-
    first_options_t(Options, SecondTree, Turn, Flip, Truth).

second_options_t([], _, _, _, false).
second_options_t([option(Child, ChildSpace)|Options], FirstTree, Turn, Flip, Truth) :-
    walk_t(Turn, FirstTree, Child, Flip, ChildSpace, Found),
    second_options_next(Found, Options, FirstTree, Turn, Flip, Truth).

second_options_next(true, _, _, _, _, true).
second_options_next(false, Options, FirstTree, Turn, Flip, Truth) :-
    second_options_t(Options, FirstTree, Turn, Flip, Truth).

step_options(node(Variable, Inside, Outside, InsideTree, OutsideTree), FixedValue, flip(FlipVariable, _, _), Space, Options) :-
    memberd_t(Variable, [FlipVariable], IsFlipped),
    flipped_options(IsFlipped, Variable, Inside, Outside, InsideTree, OutsideTree, FixedValue, Space, Options).

flipped_options(true, _, Inside, _, InsideTree, OutsideTree, FixedValue, Space, [option(Child, Space)]) :-
    memberd_t(FixedValue, Inside, IsInside),
    fixed_child(IsInside, InsideTree, OutsideTree, Child).
flipped_options(false, Variable, Inside, Outside, InsideTree, OutsideTree, _, Space, Options) :-
    cell_value(Space, Variable, Domain),
    intersection(Inside, Domain, InsideNow),
    intersection(Outside, Domain, OutsideNow),
    branch_options(InsideNow, Variable, InsideTree, Space, InsideOptions),
    branch_options(OutsideNow, Variable, OutsideTree, Space, OutsideOptions),
    append(InsideOptions, OutsideOptions, Options).

fixed_child(true, InsideTree, _, InsideTree).
fixed_child(false, _, OutsideTree, OutsideTree).

branch_options([], _, _, _, []).
branch_options([FirstValue|OtherValues], Variable, Child, Space, [option(Child, Narrowed)]) :-
    cell_put(Space, Variable, [FirstValue|OtherValues], Narrowed).

results_differ_t(FirstResult, SecondResult, Truth) :-
    memberd_t(FirstResult, [SecondResult], IsSame),
    truth_negation(IsSame, Truth).

truth_negation(true, false).
truth_negation(false, true).

behind_t(Key, Other, DecisionTree, KeySets, Truth) :-
    cell_value(KeySets, Other, OtherValues),
    behind_values_t(OtherValues, Key, Other, DecisionTree, KeySets, Truth).

behind_values_t([], _, _, _, _, false).
behind_values_t([Value|Values], Key, Other, DecisionTree, KeySets, Truth) :-
    cell_put(KeySets, Other, [Value], Restricted),
    can_change_t(Key, DecisionTree, Restricted, Changes),
    behind_value_next(Changes, Values, Key, Other, DecisionTree, KeySets, Truth).

behind_value_next(false, _, _, _, _, _, true).
behind_value_next(true, Values, Key, Other, DecisionTree, KeySets, Truth) :-
    behind_values_t(Values, Key, Other, DecisionTree, KeySets, Truth).

gated_t(_, [], _, _, false).
gated_t(Key, [Other|Others], DecisionTree, KeySets, Truth) :-
    memberd_t(Other, [Key], IsSame),
    gated_against(IsSame, Key, Other, Others, DecisionTree, KeySets, Truth).

gated_against(true, Key, _, Others, DecisionTree, KeySets, Truth) :-
    gated_t(Key, Others, DecisionTree, KeySets, Truth).
gated_against(false, Key, Other, Others, DecisionTree, KeySets, Truth) :-
    behind_t(Key, Other, DecisionTree, KeySets, Behind),
    gated_after_behind(Behind, Key, Other, Others, DecisionTree, KeySets, Truth).

gated_after_behind(false, Key, _, Others, DecisionTree, KeySets, Truth) :-
    gated_t(Key, Others, DecisionTree, KeySets, Truth).
gated_after_behind(true, Key, Other, Others, DecisionTree, KeySets, Truth) :-
    behind_t(Other, Key, DecisionTree, KeySets, BehindBack),
    gated_after_back(BehindBack, Key, Others, DecisionTree, KeySets, Truth).

gated_after_back(false, _, _, _, _, true).
gated_after_back(true, Key, Others, DecisionTree, KeySets, Truth) :-
    gated_t(Key, Others, DecisionTree, KeySets, Truth).

named_key(Candidates, DecisionTree, KeySets, Named) :-
    gate_priority(Priority),
    findall(Key, priority_candidate(Priority, Candidates, Key), ScanOrder),
    first_ungated(Candidates, ScanOrder, DecisionTree, KeySets, Found),
    named_from(Found, Candidates, Named).

priority_candidate(Priority, Candidates, Key) :-
    member(Key, Priority),
    member(Key, Candidates).

first_ungated([], _, _, _, none).
first_ungated([Key|Keys], ScanOrder, DecisionTree, KeySets, Found) :-
    gated_t(Key, ScanOrder, DecisionTree, KeySets, Gated),
    first_ungated_next(Gated, Key, Keys, ScanOrder, DecisionTree, KeySets, Found).

first_ungated_next(false, Key, _, _, _, _, found(Key)).
first_ungated_next(true, _, Keys, ScanOrder, DecisionTree, KeySets, Found) :-
    first_ungated(Keys, ScanOrder, DecisionTree, KeySets, Found).

named_from(found(Key), _, Key).
named_from(none, [First|_], First).

size_class(Profile, Size, Citations) :-
    nis2_scope_entity_class_input_problems(Profile, Problems),
    query_answer(Problems, size, Profile, Size, Citations).

scope_decision(Profile, Result, Citations) :-
    nis2_scope_entity_class_input_problems(Profile, Problems),
    query_answer(Problems, scope, Profile, Result, Citations).

entity_class(Profile, Class, Citations) :-
    nis2_scope_entity_class_input_problems(Profile, Problems),
    query_answer(Problems, class, Profile, Class, Citations).

query_answer([], Query, Profile, Answer, Citations) :-
    well_formed_answer(Query, Profile, Answer, Citations).
query_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).

well_formed_answer(Query, Profile, Answer, Citations) :-
    profile_sets(Profile, KeySets),
    exclusion_gate(Profile, GateState),
    query_tree(Query, GateState, KeySets, DecisionTree),
    tree_answer(DecisionTree, Query, GateState, Profile, KeySets, Answer, Citations).

tree_answer(leaf(Result, LeafCitations), Query, GateState, _, KeySets, Result, Citations) :-
    settled_citations(Result, Query, GateState, KeySets, LeafCitations, Citations).
tree_answer(node(Variable, Inside, Outside, InsideTree, OutsideTree), Query, GateState, Profile, KeySets, Answer, []) :-
    unsettled_answer(node(Variable, Inside, Outside, InsideTree, OutsideTree), Query, GateState, Profile, KeySets, Answer).

settled_citations(_, size, _, _, _, [cite(eu_dir_2022_2555_art_2_1)]) :-
    implements(eu_dir_2022_2555_art_2_1).
settled_citations(in_scope, scope, _, KeySets, LeafCitations, Citations) :-
    implements(eu_dir_2022_2555_art_2_2),
    space_from_sets(KeySets, Space),
    stage_grounds(scope, open, Grounds),
    first_given_true(Grounds, Space, Found),
    positive_citations(Found, LeafCitations, Citations).
settled_citations(out_of_scope, scope, GateState, KeySets, _, Citations) :-
    out_citations(GateState, KeySets, Citations).
settled_citations(out_of_scope, class, GateState, KeySets, _, Citations) :-
    out_citations(GateState, KeySets, Citations).
settled_citations(essential_entity, class, _, KeySets, LeafCitations, Citations) :-
    implements(eu_dir_2022_2555_art_3_1),
    space_from_sets(KeySets, Space),
    stage_grounds(class, open, Grounds),
    first_given_true(Grounds, Space, Found),
    positive_citations(Found, LeafCitations, Citations).
settled_citations(important_entity, class, _, _, _, [cite(eu_dir_2022_2555_art_3_2)]) :-
    implements(eu_dir_2022_2555_art_3_2).

out_citations(GateState, KeySets, Citations) :-
    implements(eu_dir_2022_2555_art_2_10),
    space_from_sets(KeySets, Space),
    stage_grounds(exclusion, GateState, Grounds),
    first_given_true(Grounds, Space, Found),
    negative_citations(Found, Citations).

positive_citations(found(Citations), _, Citations).
positive_citations(none, LeafCitations, LeafCitations).

negative_citations(found(Citations), Citations).
negative_citations(none, [cite(eu_dir_2022_2555_art_2_1), cite(eu_dir_2022_2555_art_2_2), cite(eu_dir_2022_2555_art_2_3), cite(eu_dir_2022_2555_art_2_4)]) :-
    implements(eu_dir_2022_2555_art_2_1).

first_given_true([], _, none).
first_given_true([ground(_, Literals, Citations)|Grounds], Space, Found) :-
    literals_given_true_t(Literals, Space, Truth),
    first_given_next(Truth, Citations, Grounds, Space, Found).

first_given_next(true, Citations, _, _, found(Citations)).
first_given_next(false, _, Grounds, Space, Found) :-
    first_given_true(Grounds, Space, Found).

literals_given_true_t([], _, true).
literals_given_true_t([literal(Variable, TrueValues)|Literals], Space, Truth) :-
    cell_value(Space, Variable, Domain),
    subtract(Domain, TrueValues, Remaining),
    literal_given_next(Remaining, Literals, Space, Truth).

literal_given_next([], Literals, Space, Truth) :-
    literals_given_true_t(Literals, Space, Truth).
literal_given_next([_|_], _, _, false).

unsettled_answer(DecisionTree, Query, GateState, Profile, KeySets, Answer) :-
    root_keys(RootKeys),
    findall(Key, absent_key(Profile, RootKeys, Key), AbsentKeys),
    findall(Key, changing_key(AbsentKeys, DecisionTree, KeySets, Key), Candidates),
    candidate_answer(Candidates, DecisionTree, Query, GateState, Profile, KeySets, Answer).

absent_key(Profile, RootKeys, Key) :-
    member(Key, RootKeys),
    profile_lacks(Profile, Key).

changing_key(Keys, DecisionTree, KeySets, Key) :-
    member(Key, Keys),
    can_change_t(Key, DecisionTree, KeySets, true).

candidate_answer([First|Others], DecisionTree, _, _, _, KeySets, indeterminate([Named])) :-
    named_key([First|Others], DecisionTree, KeySets, Named).
candidate_answer([], DecisionTree, Query, GateState, Profile, KeySets, needs_legal_review(open_textured(Judgement, Citation), [inputs_relied_on(Pairs)])) :-
    judgement_keys(JudgementKeys),
    findall(Key, unsure_changing_key(Profile, JudgementKeys, DecisionTree, KeySets, Key), Referable),
    first_element(Referable, Judgement),
    referral_situation(Query, Judgement, GateState, KeySets, Situation),
    referral_row(Situation, Judgement, Citation, PairKeys),
    findall(Key - Value, present_pair(Profile, PairKeys, Key, Value), Pairs).

unsure_changing_key(Profile, JudgementKeys, DecisionTree, KeySets, Key) :-
    member(Key, JudgementKeys),
    profile_has(Profile, Key),
    profile_get(Profile, Key, unsure),
    can_change_t(Key, DecisionTree, KeySets, true).

first_element([First|_], First).

present_pair(Profile, PairKeys, Key, Value) :-
    member(Key, PairKeys),
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

referral_situation(scope, Judgement, _, _, Situation) :-
    scope_situation(Judgement, Situation).
referral_situation(class, Judgement, GateState, KeySets, Situation) :-
    implements(eu_dir_2022_2555_art_3_1),
    query_tree(scope, GateState, KeySets, ScopeTree),
    can_change_t(Judgement, ScopeTree, KeySets, ScopeChanges),
    class_situation(Judgement, ScopeChanges, Situation).

scope_situation(annex_i_type, scope_annex_i_type).
scope_situation(annex_ii_type, scope_annex_ii_type).
scope_situation(sole_provider_of_an_essential_service_in_a_member_state, scope_sole_provider_of_an_essential_service).
scope_situation(disruption_could_significantly_impact_public_safety_security_or_health, scope_disruption_public_safety_security_or_health).
scope_situation(disruption_could_induce_a_significant_systemic_risk, scope_disruption_systemic_risk).
scope_situation(critical_by_specific_national_or_regional_importance, scope_critical_by_specific_importance).

class_situation(annex_i_type, true, scope_annex_i_type).
class_situation(annex_i_type, false, class_annex_i_type).
class_situation(annex_ii_type, true, scope_annex_ii_type).
class_situation(annex_ii_type, false, class_annex_ii_type).
class_situation(sole_provider_of_an_essential_service_in_a_member_state, _, scope_sole_provider_of_an_essential_service).
class_situation(disruption_could_significantly_impact_public_safety_security_or_health, _, scope_disruption_public_safety_security_or_health).
class_situation(disruption_could_induce_a_significant_systemic_risk, _, scope_disruption_systemic_risk).
class_situation(critical_by_specific_national_or_regional_importance, _, scope_critical_by_specific_importance).

referral_row(scope_annex_i_type, annex_i_type, cite(eu_dir_2022_2555_art_2_1), [annex_i_type, annex_ii_type, sole_provider_of_an_essential_service_in_a_member_state, disruption_could_significantly_impact_public_safety_security_or_health, disruption_could_induce_a_significant_systemic_risk, critical_by_specific_national_or_regional_importance]).
referral_row(scope_annex_ii_type, annex_ii_type, cite(eu_dir_2022_2555_art_2_1), [annex_i_type, annex_ii_type, sole_provider_of_an_essential_service_in_a_member_state, disruption_could_significantly_impact_public_safety_security_or_health, disruption_could_induce_a_significant_systemic_risk, critical_by_specific_national_or_regional_importance]).
referral_row(scope_sole_provider_of_an_essential_service, sole_provider_of_an_essential_service_in_a_member_state, cite(eu_dir_2022_2555_art_2_2_b), [annex_i_type, annex_ii_type, sole_provider_of_an_essential_service_in_a_member_state, disruption_could_significantly_impact_public_safety_security_or_health, disruption_could_induce_a_significant_systemic_risk, critical_by_specific_national_or_regional_importance]).
referral_row(scope_disruption_public_safety_security_or_health, disruption_could_significantly_impact_public_safety_security_or_health, cite(eu_dir_2022_2555_art_2_2_c), [annex_i_type, annex_ii_type, sole_provider_of_an_essential_service_in_a_member_state, disruption_could_significantly_impact_public_safety_security_or_health, disruption_could_induce_a_significant_systemic_risk, critical_by_specific_national_or_regional_importance]).
referral_row(scope_disruption_systemic_risk, disruption_could_induce_a_significant_systemic_risk, cite(eu_dir_2022_2555_art_2_2_d), [annex_i_type, annex_ii_type, sole_provider_of_an_essential_service_in_a_member_state, disruption_could_significantly_impact_public_safety_security_or_health, disruption_could_induce_a_significant_systemic_risk, critical_by_specific_national_or_regional_importance]).
referral_row(scope_critical_by_specific_importance, critical_by_specific_national_or_regional_importance, cite(eu_dir_2022_2555_art_2_2_e), [annex_i_type, annex_ii_type, sole_provider_of_an_essential_service_in_a_member_state, disruption_could_significantly_impact_public_safety_security_or_health, disruption_could_induce_a_significant_systemic_risk, critical_by_specific_national_or_regional_importance]).
referral_row(class_annex_i_type, annex_i_type, cite(eu_dir_2022_2555_art_3_1_a), [annex_i_type, annex_ii_type]).
referral_row(class_annex_ii_type, annex_ii_type, cite(eu_dir_2022_2555_art_3_1_e), [annex_i_type, annex_ii_type]).

decide_nis2_scope_entity_class(Profile, nis2_scope_entity_class_verdict(Class, Citations)) :-
    entity_class(Profile, Class, Citations).

nis2_scope_entity_class_status(Profile, Status) :-
    decide_nis2_scope_entity_class(Profile, nis2_scope_entity_class_verdict(Status, _Citations)).

nis2_scope_entity_class_decision_resolvable(Profile) :-
    decide_nis2_scope_entity_class(Profile, _Verdict).

nis2_scope_entity_class_checklist(Profile, Items) :-
    nis2_scope_entity_class_input_problems(Profile, Problems),
    checklist_for(Problems, Profile, Items).

checklist_for([Problem|Problems], _, [item(input_check, unmet(input_problems([Problem|Problems])), cite(eu_dir_2022_2555_art_2_1))]).
checklist_for([], Profile, Items) :-
    profile_sets(Profile, KeySets),
    exclusion_gate(Profile, GateState),
    space_from_sets(KeySets, Space),
    findall(item(Identifier, Status, Citation), checklist_row(GateState, Space, Identifier, Status, Citation), Items).

checklist_row(GateState, Space, Identifier, Status, Citation) :-
    implements(eu_dir_2022_2555_art_2_7),
    exclusion_ground(Identifier, Gating, Literals, [Citation|_]),
    gate_admits(GateState, Gating),
    ground_status(Literals, Space, Status).
checklist_row(_, Space, Identifier, Status, Citation) :-
    implements(eu_dir_2022_2555_art_2_2),
    scope_ground(Identifier, Literals, [Citation|_]),
    ground_status(Literals, Space, Status).
checklist_row(_, Space, Identifier, Status, Citation) :-
    implements(eu_dir_2022_2555_art_3_1),
    class_ground(Identifier, Literals, [Citation|_]),
    ground_status(Literals, Space, Status).

ground_status(Literals, Space, Status) :-
    findall(State, literal_state_of(Literals, Space, State), States),
    memberd_t(false, States, HasFalse),
    status_from_states(HasFalse, States, Status).

literal_state_of(Literals, Space, State) :-
    member(Literal, Literals),
    literal_state(Literal, Space, State).

literal_state(literal(Variable, TrueValues), Space, State) :-
    cell_value(Space, Variable, Domain),
    intersection(Domain, TrueValues, Inside),
    subtract(Domain, TrueValues, Outside),
    state_from(Inside, Outside, Variable, State).

state_from([], _, _, false).
state_from([_|_], [], _, true).
state_from([_|_], [_|_], Variable, open(Variable)).

status_from_states(true, _, unmet(some_conjunct_unmet)).
status_from_states(false, States, Status) :-
    findall(Key, open_key(States, Key), RawKeys),
    sort(RawKeys, OpenKeys),
    open_status(OpenKeys, Status).

open_key(States, Key) :-
    member(open(Variable), States),
    variable_keys(Variable, VariableKeys),
    member(Key, VariableKeys).

open_status([], met).
open_status([First|Others], unknown([First|Others])).

example_profile(AnnexValue, StaffHeadcount, [attribute(annex_i_type, AnnexValue), attribute(annex_ii_type, false), attribute(services_or_activities_in_union, true), attribute(staff_headcount, StaffHeadcount), attribute(annual_turnover_eur, 20000000), attribute(annual_balance_sheet_total_eur, 20000000), attribute(public_electronic_communications_provider, false), attribute(trust_service_provider_status, not_a_trust_service_provider), attribute(tld_name_registry, false), attribute(dns_service_provider, false), attribute(sole_provider_of_an_essential_service_in_a_member_state, false), attribute(disruption_could_significantly_impact_public_safety_security_or_health, false), attribute(disruption_could_induce_a_significant_systemic_risk, false), attribute(critical_by_specific_national_or_regional_importance, false), attribute(public_administration_kind, not_public_administration), attribute(public_administration_in_national_security_defence_or_law_enforcement, false), attribute(critical_entity_under_directive_2022_2557, false), attribute(domain_name_registration_service_entity, false), attribute(exempted_from_dora_scope_by_member_state, false), attribute(identified_by_member_state_as_essential_entity, false), attribute(former_operator_of_essential_services_kept_essential_by_member_state, false)]).

test(a_small_headcount_and_turnover_settle_a_microenterprise) :-
    findall(Size - Citations, size_class([attribute(staff_headcount, 5), attribute(annual_turnover_eur, 1000000)], Size, Citations), Answers),
    Answers == [microenterprise - [cite(eu_dir_2022_2555_art_2_1)]].
test(two_hundred_fifty_persons_is_large_whatever_the_figures) :-
    size_class([attribute(staff_headcount, 250)], large_enterprise, [cite(eu_dir_2022_2555_art_2_1)]).
test(both_figures_above_the_medium_ceilings_is_large) :-
    size_class([attribute(annual_turnover_eur, 50000001), attribute(annual_balance_sheet_total_eur, 43000001)], large_enterprise, [cite(eu_dir_2022_2555_art_2_1)]).
test(a_turnover_at_the_medium_ceiling_is_medium_sized) :-
    size_class([attribute(staff_headcount, 100), attribute(annual_turnover_eur, 50000000)], medium_sized_enterprise, [cite(eu_dir_2022_2555_art_2_1)]).
test(an_empty_profile_asks_for_the_headcount) :-
    findall(Size - Citations, size_class([], Size, Citations), Answers),
    Answers == [indeterminate([staff_headcount]) - []].
test(a_negative_headcount_is_an_input_problem) :-
    size_class([attribute(staff_headcount, -1)], input_problems([wrong_type(staff_headcount)]), []).
test(a_dora_exemption_is_out_of_scope) :-
    findall(Result - Citations, scope_decision([attribute(exempted_from_dora_scope_by_member_state, true)], Result, Citations), Answers),
    Answers == [out_of_scope - [cite(eu_dir_2022_2555_art_2_10)]].
test(a_critical_entity_outside_public_administration_is_in_scope) :-
    scope_decision([attribute(critical_entity_under_directive_2022_2557, true), attribute(exempted_from_dora_scope_by_member_state, false), attribute(public_administration_kind, not_public_administration)], in_scope, [cite(eu_dir_2022_2555_art_2_3)]).
test(a_domain_name_registrar_is_in_scope_under_paragraph_four) :-
    scope_decision([attribute(domain_name_registration_service_entity, true), attribute(exempted_from_dora_scope_by_member_state, false), attribute(public_administration_kind, not_public_administration)], in_scope, [cite(eu_dir_2022_2555_art_2_4)]).
test(a_possible_security_exclusion_asks_for_the_trust_service_status) :-
    scope_decision([attribute(critical_entity_under_directive_2022_2557, true), attribute(exempted_from_dora_scope_by_member_state, false)], indeterminate([trust_service_provider_status]), []).
test(public_administration_in_security_areas_is_excluded) :-
    scope_decision([attribute(public_administration_in_national_security_defence_or_law_enforcement, true), attribute(trust_service_provider_status, not_a_trust_service_provider)], out_of_scope, Citations),
    clausal_msort(Citations, [cite(eu_dir_2022_2555_art_2_7), cite(eu_dir_2022_2555_art_2_9)]).
test(the_gate_closes_the_security_exclusion) :-
    scope_decision([attribute(public_administration_in_national_security_defence_or_law_enforcement, true), attribute(trust_service_provider_status, not_a_trust_service_provider), attribute(public_administration_kind, not_public_administration)], indeterminate([exempted_from_dora_scope_by_member_state]), []).
test(a_medium_annex_i_entity_is_in_scope_by_its_size) :-
    example_profile(true, 100, Profile),
    scope_decision(Profile, in_scope, [cite(eu_dir_2022_2555_art_2_1)]).
test(a_medium_annex_i_entity_is_important) :-
    example_profile(true, 100, Profile),
    findall(Class - Citations, entity_class(Profile, Class, Citations), Answers),
    Answers == [important_entity - [cite(eu_dir_2022_2555_art_3_2)]].
test(a_large_annex_i_entity_is_essential) :-
    example_profile(true, 300, Profile),
    entity_class(Profile, essential_entity, [cite(eu_dir_2022_2555_art_3_1_a)]).
test(a_critical_entity_is_essential_under_point_f) :-
    entity_class([attribute(critical_entity_under_directive_2022_2557, true), attribute(exempted_from_dora_scope_by_member_state, false), attribute(public_administration_kind, not_public_administration)], essential_entity, [cite(eu_dir_2022_2555_art_3_1_f)]).
test(an_unsure_annex_type_goes_to_a_lawyer) :-
    example_profile(unsure, 100, Profile),
    entity_class(Profile, needs_legal_review(open_textured(annex_i_type, cite(eu_dir_2022_2555_art_2_1)), [inputs_relied_on([annex_i_type - unsure, annex_ii_type - false, sole_provider_of_an_essential_service_in_a_member_state - false, disruption_could_significantly_impact_public_safety_security_or_health - false, disruption_could_induce_a_significant_systemic_risk - false, critical_by_specific_national_or_regional_importance - false])]), []).
test(an_unknown_key_is_an_input_problem_for_every_query) :-
    entity_class([attribute(colour, red)], input_problems([unknown_key(colour)]), []).
test(the_checklist_cites_the_critical_entity_row) :-
    nis2_scope_entity_class_checklist([attribute(critical_entity_under_directive_2022_2557, true)], Items),
    member(item(scope_critical_entity, met, cite(eu_dir_2022_2555_art_2_3)), Items).
test(the_facade_projects_the_class) :-
    example_profile(true, 100, Profile),
    nis2_scope_entity_class_status(Profile, important_entity).

test(a_microenterprise_is_not_small, fail) :-
    size_class([attribute(staff_headcount, 5), attribute(annual_turnover_eur, 1000000)], small_enterprise, _).
test(the_gate_gives_no_settled_exclusion, fail) :-
    scope_decision([attribute(public_administration_in_national_security_defence_or_law_enforcement, true), attribute(trust_service_provider_status, not_a_trust_service_provider), attribute(public_administration_kind, not_public_administration)], out_of_scope, _).
test(a_medium_annex_i_entity_is_not_essential, fail) :-
    example_profile(true, 100, Profile),
    entity_class(Profile, essential_entity, _).
