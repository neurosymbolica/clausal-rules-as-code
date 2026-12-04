% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_scope_entity_class_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_nis2_scope_entity_class_nis2_scope_entity_class, [size_class/3, scope_decision/3, entity_class/3, nis2_scope_entity_class_status/2, nis2_scope_entity_class_status_values/1]).
:- use_module(m__eu_nis2_scope_entity_class_fixtures, [nis2_scope_entity_class_profile_for/2]).

class_of(Subject, Class) :-
    nis2_scope_entity_class_profile_for(Subject, Profile),
    entity_class(Profile, Class, _Citations).

scope_of(Subject, Result) :-
    nis2_scope_entity_class_profile_for(Subject, Profile),
    scope_decision(Profile, Result, _Citations).

size_of(Subject, Size) :-
    nis2_scope_entity_class_profile_for(Subject, Profile),
    size_class(Profile, Size, _Citations).

security_profile(Kind, [attribute(public_administration_in_national_security_defence_or_law_enforcement, true), attribute(trust_service_provider_status, not_a_trust_service_provider), attribute(critical_entity_under_directive_2022_2557, true), attribute(exempted_from_dora_scope_by_member_state, false), attribute(public_administration_kind, Kind)]).

test(the_near_miss_atoms_are_table_atoms) :-
    nis2_scope_entity_class_status_values(StatusValues),
    member(essential_entity, StatusValues),
    member(important_entity, StatusValues),
    member(out_of_scope, StatusValues).
test(the_baseline_profile_yields_exactly_one_status) :-
    nis2_scope_entity_class_profile_for(baseline_micro_entity_outside_the_annexes, Profile),
    findall(Status, nis2_scope_entity_class_status(Profile, Status), [_]).
test(two_hundred_fifty_persons_of_annex_i_type_is_essential) :-
    class_of(annex_i_entity_at_two_hundred_fifty_persons, essential_entity).
test(two_hundred_forty_nine_persons_is_important) :-
    class_of(annex_i_entity_at_two_hundred_forty_nine_persons, important_entity).
test(one_euro_above_the_turnover_ceiling_is_essential) :-
    class_of(annex_i_entity_one_euro_above_the_turnover_ceiling, essential_entity).
test(the_turnover_ceiling_itself_is_important) :-
    class_of(annex_i_entity_at_the_turnover_ceiling, important_entity).
test(one_euro_above_the_balance_sheet_ceiling_is_essential) :-
    class_of(annex_i_entity_one_euro_above_the_balance_sheet_ceiling, essential_entity).
test(the_balance_sheet_ceiling_itself_is_important) :-
    class_of(annex_i_entity_at_the_balance_sheet_ceiling, important_entity).
test(fifty_persons_of_annex_i_type_is_in_scope) :-
    scope_of(annex_i_entity_at_fifty_persons, in_scope).
test(forty_nine_persons_is_out_of_scope) :-
    scope_of(annex_i_entity_at_forty_nine_persons, out_of_scope).
test(a_medium_annex_ii_entity_in_the_union_is_in_scope) :-
    scope_of(medium_annex_ii_entity_in_the_union, in_scope).
test(a_medium_annex_ii_entity_outside_the_union_is_out_of_scope) :-
    scope_of(medium_annex_ii_entity_outside_the_union, out_of_scope).
test(nine_persons_at_the_micro_ceilings_is_micro) :-
    size_of(nine_persons_at_the_micro_ceilings, microenterprise).
test(ten_persons_at_the_micro_ceilings_is_small) :-
    size_of(ten_persons_at_the_micro_ceilings, small_enterprise).
test(one_euro_above_the_micro_ceilings_is_small) :-
    size_of(nine_persons_one_euro_above_the_micro_ceilings, small_enterprise).
test(nine_persons_at_the_small_ceilings_is_small) :-
    size_of(nine_persons_at_the_small_ceilings, small_enterprise).
test(one_euro_above_the_small_ceilings_is_medium_sized) :-
    size_of(nine_persons_one_euro_above_the_small_ceilings, medium_sized_enterprise).
test(a_critical_entity_is_essential) :-
    class_of(critical_entity, essential_entity).
test(a_dora_exempted_critical_entity_is_out_of_scope) :-
    class_of(critical_entity_exempted_from_digital_operational_resilience_scope, out_of_scope).
test(central_government_in_security_areas_is_out_of_scope) :-
    scope_of(central_government_in_security_areas, out_of_scope).
test(acting_as_trust_service_provider_disapplies_the_exclusion) :-
    scope_of(central_government_in_security_areas_acting_as_trust_service_provider, in_scope).
test(the_exclusion_applies_to_central_government) :-
    security_profile(central_government, Profile),
    scope_decision(Profile, out_of_scope, Citations),
    clausal_msort(Citations, [cite(eu_dir_2022_2555_art_2_7), cite(eu_dir_2022_2555_art_2_9)]).
test(the_gate_admits_a_critical_entity_that_is_not_public_administration) :-
    security_profile(not_public_administration, Profile),
    scope_decision(Profile, in_scope, [cite(eu_dir_2022_2555_art_2_3)]).
test(the_fixture_without_public_administration_is_essential) :-
    class_of(security_areas_without_public_administration, essential_entity).
test(a_qualified_trust_service_provider_of_annex_ii_type_is_essential) :-
    class_of(qualified_trust_service_provider, essential_entity).
test(a_qualified_trust_service_provider_outside_the_annexes_is_out_of_scope) :-
    scope_of(qualified_trust_service_provider_outside_the_annexes, out_of_scope).
test(a_non_qualified_trust_service_provider_is_important) :-
    class_of(non_qualified_trust_service_provider, important_entity).
test(a_top_level_domain_registry_is_essential) :-
    class_of(top_level_domain_registry, essential_entity).
test(a_domain_name_system_provider_is_essential) :-
    class_of(domain_name_system_provider, essential_entity).
test(a_medium_sized_electronic_communications_provider_is_essential) :-
    class_of(medium_sized_electronic_communications_provider, essential_entity).
test(a_small_electronic_communications_provider_is_important) :-
    class_of(small_electronic_communications_provider, important_entity).
test(a_large_electronic_communications_provider_of_annex_ii_type_is_important) :-
    class_of(large_electronic_communications_provider, important_entity).
test(a_central_government_entity_is_essential) :-
    class_of(central_government_entity, essential_entity).
test(a_regional_administration_entity_is_important) :-
    class_of(regional_administration_entity, important_entity).
test(a_local_administration_entity_is_out_of_scope) :-
    scope_of(local_administration_entity, out_of_scope).
test(the_baseline_is_out_of_scope) :-
    scope_of(baseline_micro_entity_outside_the_annexes, out_of_scope).
test(a_sole_provider_is_in_scope) :-
    scope_of(sole_provider_of_an_essential_service, in_scope).
test(a_disruption_to_public_safety_is_in_scope) :-
    scope_of(disruption_to_public_safety_security_or_health, in_scope).
test(a_systemic_risk_is_in_scope) :-
    scope_of(disruption_inducing_systemic_risk, in_scope).
test(a_specific_importance_is_in_scope) :-
    scope_of(critical_by_specific_importance, in_scope).
test(a_sole_provider_is_important) :-
    class_of(sole_provider_of_an_essential_service, important_entity).
test(a_sole_provider_identified_as_essential_is_essential) :-
    class_of(identified_as_essential_by_member_state, essential_entity).
test(a_former_operator_kept_essential_is_essential) :-
    class_of(former_operator_kept_essential, essential_entity).
test(a_domain_name_registration_entity_is_important) :-
    class_of(domain_name_registration_entity, important_entity).

test(the_baseline_profile_yields_no_other_table_status, fail) :-
    nis2_scope_entity_class_profile_for(baseline_micro_entity_outside_the_annexes, Profile),
    findall(Status, nis2_scope_entity_class_status(Profile, Status), [BaselineStatus]),
    nis2_scope_entity_class_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    nis2_scope_entity_class_status(Profile, Other).
test(two_hundred_forty_nine_persons_is_not_essential, fail) :-
    class_of(annex_i_entity_at_two_hundred_forty_nine_persons, essential_entity).
test(the_turnover_ceiling_itself_is_not_essential, fail) :-
    class_of(annex_i_entity_at_the_turnover_ceiling, essential_entity).
test(the_balance_sheet_ceiling_itself_is_not_essential, fail) :-
    class_of(annex_i_entity_at_the_balance_sheet_ceiling, essential_entity).
test(forty_nine_persons_is_not_in_scope, fail) :-
    scope_of(annex_i_entity_at_forty_nine_persons, in_scope).
test(a_medium_annex_ii_entity_outside_the_union_is_not_in_scope, fail) :-
    scope_of(medium_annex_ii_entity_outside_the_union, in_scope).
test(ten_persons_is_not_micro, fail) :-
    size_of(ten_persons_at_the_micro_ceilings, microenterprise).
test(one_euro_above_the_micro_ceilings_is_not_micro, fail) :-
    size_of(nine_persons_one_euro_above_the_micro_ceilings, microenterprise).
test(one_euro_above_the_small_ceilings_is_not_small, fail) :-
    size_of(nine_persons_one_euro_above_the_small_ceilings, small_enterprise).
test(a_dora_exempted_critical_entity_is_not_essential, fail) :-
    class_of(critical_entity_exempted_from_digital_operational_resilience_scope, essential_entity).
test(acting_as_trust_service_provider_is_not_out_of_scope, fail) :-
    scope_of(central_government_in_security_areas_acting_as_trust_service_provider, out_of_scope).
test(the_gate_gives_no_exclusion_outside_public_administration, fail) :-
    security_profile(not_public_administration, Profile),
    scope_decision(Profile, out_of_scope, _).
test(a_qualified_trust_service_provider_outside_the_annexes_is_not_in_scope, fail) :-
    scope_of(qualified_trust_service_provider_outside_the_annexes, in_scope).
test(a_non_qualified_trust_service_provider_is_not_essential, fail) :-
    class_of(non_qualified_trust_service_provider, essential_entity).
test(a_small_electronic_communications_provider_is_not_essential, fail) :-
    class_of(small_electronic_communications_provider, essential_entity).
test(a_large_electronic_communications_provider_of_annex_ii_type_is_not_essential, fail) :-
    class_of(large_electronic_communications_provider, essential_entity).
test(a_regional_administration_entity_is_not_essential, fail) :-
    class_of(regional_administration_entity, essential_entity).
test(a_local_administration_entity_is_not_in_scope, fail) :-
    scope_of(local_administration_entity, in_scope).
test(the_baseline_is_not_in_scope, fail) :-
    scope_of(baseline_micro_entity_outside_the_annexes, in_scope).
test(a_sole_provider_is_not_essential, fail) :-
    class_of(sole_provider_of_an_essential_service, essential_entity).
test(a_domain_name_registration_entity_is_not_out_of_scope, fail) :-
    class_of(domain_name_registration_entity, out_of_scope).

cp_test_names([the_near_miss_atoms_are_table_atoms, the_baseline_profile_yields_exactly_one_status, two_hundred_fifty_persons_of_annex_i_type_is_essential, two_hundred_forty_nine_persons_is_important, one_euro_above_the_turnover_ceiling_is_essential, the_turnover_ceiling_itself_is_important, one_euro_above_the_balance_sheet_ceiling_is_essential, the_balance_sheet_ceiling_itself_is_important, fifty_persons_of_annex_i_type_is_in_scope, forty_nine_persons_is_out_of_scope, a_medium_annex_ii_entity_in_the_union_is_in_scope, a_medium_annex_ii_entity_outside_the_union_is_out_of_scope, nine_persons_at_the_micro_ceilings_is_micro, ten_persons_at_the_micro_ceilings_is_small, one_euro_above_the_micro_ceilings_is_small, nine_persons_at_the_small_ceilings_is_small, one_euro_above_the_small_ceilings_is_medium_sized, a_critical_entity_is_essential, a_dora_exempted_critical_entity_is_out_of_scope, central_government_in_security_areas_is_out_of_scope, acting_as_trust_service_provider_disapplies_the_exclusion, the_exclusion_applies_to_central_government, the_gate_admits_a_critical_entity_that_is_not_public_administration, the_fixture_without_public_administration_is_essential, a_qualified_trust_service_provider_of_annex_ii_type_is_essential, a_qualified_trust_service_provider_outside_the_annexes_is_out_of_scope, a_non_qualified_trust_service_provider_is_important, a_top_level_domain_registry_is_essential, a_domain_name_system_provider_is_essential, a_medium_sized_electronic_communications_provider_is_essential, a_small_electronic_communications_provider_is_important, a_large_electronic_communications_provider_of_annex_ii_type_is_important, a_central_government_entity_is_essential, a_regional_administration_entity_is_important, a_local_administration_entity_is_out_of_scope, the_baseline_is_out_of_scope, a_sole_provider_is_in_scope, a_disruption_to_public_safety_is_in_scope, a_systemic_risk_is_in_scope, a_specific_importance_is_in_scope, a_sole_provider_is_important, a_sole_provider_identified_as_essential_is_essential, a_former_operator_kept_essential_is_essential, a_domain_name_registration_entity_is_important]).
cp_test_fail_names([the_baseline_profile_yields_no_other_table_status, two_hundred_forty_nine_persons_is_not_essential, the_turnover_ceiling_itself_is_not_essential, the_balance_sheet_ceiling_itself_is_not_essential, forty_nine_persons_is_not_in_scope, a_medium_annex_ii_entity_outside_the_union_is_not_in_scope, ten_persons_is_not_micro, one_euro_above_the_micro_ceilings_is_not_micro, one_euro_above_the_small_ceilings_is_not_small, a_dora_exempted_critical_entity_is_not_essential, acting_as_trust_service_provider_is_not_out_of_scope, the_gate_gives_no_exclusion_outside_public_administration, a_qualified_trust_service_provider_outside_the_annexes_is_not_in_scope, a_non_qualified_trust_service_provider_is_not_essential, a_small_electronic_communications_provider_is_not_essential, a_large_electronic_communications_provider_of_annex_ii_type_is_not_essential, a_regional_administration_entity_is_not_essential, a_local_administration_entity_is_not_in_scope, the_baseline_is_not_in_scope, a_sole_provider_is_not_essential, a_domain_name_registration_entity_is_not_out_of_scope]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
