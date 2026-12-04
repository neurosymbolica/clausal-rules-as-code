% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_scope_entity_class_fixtures, [nis2_scope_entity_class_subject/1, nis2_scope_entity_class_profile_for/2, nis2_scope_entity_class_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_scope_entity_class_nis2_scope_entity_class, [decide_nis2_scope_entity_class/2]).

baseline_profile([attribute(annex_i_type, false), attribute(annex_ii_type, false), attribute(services_or_activities_in_union, true), attribute(staff_headcount, 5), attribute(annual_turnover_eur, 1000000), attribute(annual_balance_sheet_total_eur, 1000000), attribute(public_electronic_communications_provider, false), attribute(trust_service_provider_status, not_a_trust_service_provider), attribute(tld_name_registry, false), attribute(dns_service_provider, false), attribute(sole_provider_of_an_essential_service_in_a_member_state, false), attribute(disruption_could_significantly_impact_public_safety_security_or_health, false), attribute(disruption_could_induce_a_significant_systemic_risk, false), attribute(critical_by_specific_national_or_regional_importance, false), attribute(public_administration_kind, not_public_administration), attribute(public_administration_in_national_security_defence_or_law_enforcement, false), attribute(critical_entity_under_directive_2022_2557, false), attribute(domain_name_registration_service_entity, false), attribute(exempted_from_dora_scope_by_member_state, false), attribute(identified_by_member_state_as_essential_entity, false), attribute(former_operator_of_essential_services_kept_essential_by_member_state, false)]).

subject_changes(baseline_micro_entity_outside_the_annexes, []).
subject_changes(annex_i_entity_at_two_hundred_fifty_persons, [replace(annex_i_type, true), replace(staff_headcount, 250), replace(annual_turnover_eur, 20000000), replace(annual_balance_sheet_total_eur, 20000000)]).
subject_changes(annex_i_entity_at_two_hundred_forty_nine_persons, [replace(annex_i_type, true), replace(staff_headcount, 249), replace(annual_turnover_eur, 20000000), replace(annual_balance_sheet_total_eur, 20000000)]).
subject_changes(annex_i_entity_at_fifty_persons, [replace(annex_i_type, true), replace(staff_headcount, 50), replace(annual_turnover_eur, 10000000), replace(annual_balance_sheet_total_eur, 10000000)]).
subject_changes(annex_i_entity_at_forty_nine_persons, [replace(annex_i_type, true), replace(staff_headcount, 49), replace(annual_turnover_eur, 10000000), replace(annual_balance_sheet_total_eur, 10000000)]).
subject_changes(annex_i_entity_at_the_turnover_ceiling, [replace(annex_i_type, true), replace(staff_headcount, 100), replace(annual_turnover_eur, 50000000), replace(annual_balance_sheet_total_eur, 50000000)]).
subject_changes(annex_i_entity_one_euro_above_the_turnover_ceiling, [replace(annex_i_type, true), replace(staff_headcount, 100), replace(annual_turnover_eur, 50000001), replace(annual_balance_sheet_total_eur, 50000000)]).
subject_changes(annex_i_entity_at_the_balance_sheet_ceiling, [replace(annex_i_type, true), replace(staff_headcount, 100), replace(annual_turnover_eur, 60000000), replace(annual_balance_sheet_total_eur, 43000000)]).
subject_changes(annex_i_entity_one_euro_above_the_balance_sheet_ceiling, [replace(annex_i_type, true), replace(staff_headcount, 100), replace(annual_turnover_eur, 60000000), replace(annual_balance_sheet_total_eur, 43000001)]).
subject_changes(nine_persons_at_the_micro_ceilings, [replace(staff_headcount, 9), replace(annual_turnover_eur, 2000000), replace(annual_balance_sheet_total_eur, 2000000)]).
subject_changes(ten_persons_at_the_micro_ceilings, [replace(staff_headcount, 10), replace(annual_turnover_eur, 2000000), replace(annual_balance_sheet_total_eur, 2000000)]).
subject_changes(nine_persons_one_euro_above_the_micro_ceilings, [replace(staff_headcount, 9), replace(annual_turnover_eur, 2000001), replace(annual_balance_sheet_total_eur, 2000001)]).
subject_changes(nine_persons_at_the_small_ceilings, [replace(staff_headcount, 9), replace(annual_turnover_eur, 10000000), replace(annual_balance_sheet_total_eur, 10000000)]).
subject_changes(nine_persons_one_euro_above_the_small_ceilings, [replace(staff_headcount, 9), replace(annual_turnover_eur, 10000001), replace(annual_balance_sheet_total_eur, 10000001)]).
subject_changes(critical_entity, [replace(critical_entity_under_directive_2022_2557, true)]).
subject_changes(critical_entity_exempted_from_digital_operational_resilience_scope, [replace(critical_entity_under_directive_2022_2557, true), replace(exempted_from_dora_scope_by_member_state, true)]).
subject_changes(domain_name_registration_entity, [replace(domain_name_registration_service_entity, true)]).
subject_changes(central_government_in_security_areas, [replace(annex_i_type, true), replace(public_administration_kind, central_government), replace(public_administration_in_national_security_defence_or_law_enforcement, true)]).
subject_changes(central_government_in_security_areas_acting_as_trust_service_provider, [replace(annex_i_type, true), replace(public_administration_kind, central_government), replace(public_administration_in_national_security_defence_or_law_enforcement, true), replace(trust_service_provider_status, non_qualified_trust_service_provider)]).
subject_changes(security_areas_without_public_administration, [replace(public_administration_in_national_security_defence_or_law_enforcement, true), replace(critical_entity_under_directive_2022_2557, true)]).
subject_changes(central_government_entity, [replace(annex_i_type, true), replace(public_administration_kind, central_government)]).
subject_changes(regional_administration_entity, [replace(annex_i_type, true), replace(public_administration_kind, regional_with_risk_assessed_services)]).
subject_changes(local_administration_entity, [replace(annex_i_type, true), replace(public_administration_kind, other_public_administration)]).
subject_changes(qualified_trust_service_provider, [replace(annex_ii_type, true), replace(trust_service_provider_status, qualified_trust_service_provider)]).
subject_changes(non_qualified_trust_service_provider, [replace(annex_ii_type, true), replace(trust_service_provider_status, non_qualified_trust_service_provider)]).
subject_changes(qualified_trust_service_provider_outside_the_annexes, [replace(trust_service_provider_status, qualified_trust_service_provider)]).
subject_changes(top_level_domain_registry, [replace(annex_i_type, true), replace(tld_name_registry, true)]).
subject_changes(domain_name_system_provider, [replace(annex_i_type, true), replace(dns_service_provider, true)]).
subject_changes(medium_sized_electronic_communications_provider, [replace(annex_ii_type, true), replace(public_electronic_communications_provider, true), replace(staff_headcount, 100), replace(annual_turnover_eur, 20000000), replace(annual_balance_sheet_total_eur, 20000000)]).
subject_changes(small_electronic_communications_provider, [replace(annex_ii_type, true), replace(public_electronic_communications_provider, true), replace(staff_headcount, 49), replace(annual_turnover_eur, 10000000), replace(annual_balance_sheet_total_eur, 10000000)]).
subject_changes(large_electronic_communications_provider, [replace(annex_ii_type, true), replace(public_electronic_communications_provider, true), replace(staff_headcount, 250), replace(annual_turnover_eur, 20000000), replace(annual_balance_sheet_total_eur, 20000000)]).
subject_changes(sole_provider_of_an_essential_service, [replace(annex_ii_type, true), replace(sole_provider_of_an_essential_service_in_a_member_state, true)]).
subject_changes(disruption_to_public_safety_security_or_health, [replace(annex_ii_type, true), replace(disruption_could_significantly_impact_public_safety_security_or_health, true)]).
subject_changes(disruption_inducing_systemic_risk, [replace(annex_ii_type, true), replace(disruption_could_induce_a_significant_systemic_risk, true)]).
subject_changes(critical_by_specific_importance, [replace(annex_ii_type, true), replace(critical_by_specific_national_or_regional_importance, true)]).
subject_changes(identified_as_essential_by_member_state, [replace(annex_ii_type, true), replace(sole_provider_of_an_essential_service_in_a_member_state, true), replace(identified_by_member_state_as_essential_entity, true)]).
subject_changes(former_operator_kept_essential, [replace(annex_ii_type, true), replace(sole_provider_of_an_essential_service_in_a_member_state, true), replace(former_operator_of_essential_services_kept_essential_by_member_state, true)]).
subject_changes(medium_annex_ii_entity_in_the_union, [replace(annex_ii_type, true), replace(staff_headcount, 100), replace(annual_turnover_eur, 20000000), replace(annual_balance_sheet_total_eur, 20000000)]).
subject_changes(medium_annex_ii_entity_outside_the_union, [replace(annex_ii_type, true), replace(services_or_activities_in_union, false), replace(staff_headcount, 100), replace(annual_turnover_eur, 20000000), replace(annual_balance_sheet_total_eur, 20000000)]).
subject_changes(missing_critical_entity_key, [remove(critical_entity_under_directive_2022_2557)]).
subject_changes(unsure_annex_i_type_for_a_medium_entity, [replace(annex_i_type, unsure), replace(staff_headcount, 100), replace(annual_turnover_eur, 20000000), replace(annual_balance_sheet_total_eur, 20000000)]).
subject_changes(unsure_annex_i_type_for_a_large_annex_ii_entity, [replace(annex_i_type, unsure), replace(annex_ii_type, true), replace(staff_headcount, 300), replace(annual_turnover_eur, 20000000), replace(annual_balance_sheet_total_eur, 20000000)]).
subject_changes(unknown_key_in_profile, [append_attribute(colour, red)]).
subject_changes(crisp_key_given_unsure, [replace(tld_name_registry, unsure)]).

nis2_scope_entity_class_subject(Subject) :-
    subject_changes(Subject, _Changes).

nis2_scope_entity_class_profile_for(Subject, Profile) :-
    subject_changes(Subject, Changes),
    baseline_profile(Baseline),
    apply_changes(Changes, Baseline, Profile).

apply_changes([], Profile, Profile).
apply_changes([Change|Changes], ProfileIn, ProfileOut) :-
    apply_change(Change, ProfileIn, ProfileNext),
    apply_changes(Changes, ProfileNext, ProfileOut).

apply_change(replace(ProfileKey, NewValue), ProfileIn, ProfileOut) :-
    replace_value(ProfileIn, ProfileKey, NewValue, ProfileOut).
apply_change(remove(ProfileKey), ProfileIn, ProfileOut) :-
    remove_key(ProfileIn, ProfileKey, ProfileOut).
apply_change(append_attribute(ProfileKey, NewValue), ProfileIn, ProfileOut) :-
    append(ProfileIn, [attribute(ProfileKey, NewValue)], ProfileOut).

replace_value([attribute(ProfileKey, _)|LaterElements], ProfileKey, NewValue, [attribute(ProfileKey, NewValue)|LaterElements]).
replace_value([attribute(ElementKey, ElementValue)|LaterElements], ProfileKey, NewValue, [attribute(ElementKey, ElementValue)|ProfileOut]) :-
    dif(ElementKey, ProfileKey),
    replace_value(LaterElements, ProfileKey, NewValue, ProfileOut).

remove_key([attribute(ProfileKey, _)|LaterElements], ProfileKey, LaterElements).
remove_key([attribute(ElementKey, ElementValue)|LaterElements], ProfileKey, [attribute(ElementKey, ElementValue)|ProfileOut]) :-
    dif(ElementKey, ProfileKey),
    remove_key(LaterElements, ProfileKey, ProfileOut).

nis2_scope_entity_class_assess(Subject, Result) :-
    nis2_scope_entity_class_profile_for(Subject, Profile),
    decide_nis2_scope_entity_class(Profile, Result).

test(every_subject_has_exactly_one_profile) :-
    findall(Subject, nis2_scope_entity_class_subject(Subject), Subjects),
    findall(Subject - Profile, nis2_scope_entity_class_profile_for(Subject, Profile), Profiles),
    length(Subjects, Count),
    length(Profiles, Count).
test(the_baseline_holds_the_twenty_one_keys) :-
    nis2_scope_entity_class_profile_for(baseline_micro_entity_outside_the_annexes, Profile),
    length(Profile, 21).
test(a_removed_key_leaves_twenty_keys) :-
    nis2_scope_entity_class_profile_for(missing_critical_entity_key, Profile),
    length(Profile, 20).
test(a_replaced_key_keeps_twenty_one_keys) :-
    nis2_scope_entity_class_profile_for(critical_entity, Profile),
    length(Profile, 21),
    member(attribute(critical_entity_under_directive_2022_2557, true), Profile).
