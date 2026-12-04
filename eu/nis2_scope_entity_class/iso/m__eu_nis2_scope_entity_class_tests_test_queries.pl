% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_scope_entity_class_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_scope_entity_class_queries, [nis2_scope_entity_class_profile_keys/1, nis2_scope_entity_class_what_if/4, unsure/0, in_scope/0, out_of_scope/0, essential_entity/0, important_entity/0, indeterminate/1, input_problems/1]).
:- use_module(m__eu_nis2_scope_entity_class_nis2_scope_entity_class, [decide_nis2_scope_entity_class/2, nis2_scope_entity_class_checklist/2]).
:- use_module(m__eu_nis2_scope_entity_class_fixtures, [nis2_scope_entity_class_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    nis2_scope_entity_class_profile_keys(ProfileKeys),
    ProfileKeys == [annex_i_type, annex_ii_type, services_or_activities_in_union, staff_headcount, annual_turnover_eur, annual_balance_sheet_total_eur, public_electronic_communications_provider, trust_service_provider_status, tld_name_registry, dns_service_provider, sole_provider_of_an_essential_service_in_a_member_state, disruption_could_significantly_impact_public_safety_security_or_health, disruption_could_induce_a_significant_systemic_risk, critical_by_specific_national_or_regional_importance, public_administration_kind, public_administration_in_national_security_defence_or_law_enforcement, critical_entity_under_directive_2022_2557, domain_name_registration_service_entity, exempted_from_dora_scope_by_member_state, identified_by_member_state_as_essential_entity, former_operator_of_essential_services_kept_essential_by_member_state].
test(the_interface_vocabulary_is_served) :-
    unsure,
    in_scope,
    out_of_scope,
    essential_entity,
    important_entity,
    indeterminate([critical_entity_under_directive_2022_2557]),
    input_problems([wrong_type(profile)]).
test(the_verdict_of_a_central_government_entity) :-
    nis2_scope_entity_class_profile_for(central_government_entity, Profile),
    findall(Verdict, decide_nis2_scope_entity_class(Profile, Verdict), [nis2_scope_entity_class_verdict(essential_entity, [cite(eu_dir_2022_2555_art_3_1_d)])]).
test(what_if_the_headcount_reaches_two_hundred_fifty) :-
    nis2_scope_entity_class_profile_for(annex_i_entity_at_two_hundred_forty_nine_persons, Profile),
    findall(Status, nis2_scope_entity_class_what_if(Profile, staff_headcount, 250, Status), [essential_entity]).
test(what_if_the_headcount_falls_to_two_hundred_forty_nine) :-
    nis2_scope_entity_class_profile_for(annex_i_entity_at_two_hundred_fifty_persons, Profile),
    nis2_scope_entity_class_what_if(Profile, staff_headcount, 249, important_entity).
test(what_if_a_member_state_exempts_a_critical_entity_from_dora) :-
    nis2_scope_entity_class_profile_for(critical_entity, Profile),
    nis2_scope_entity_class_what_if(Profile, exempted_from_dora_scope_by_member_state, true, out_of_scope).
test(what_if_an_absent_key_is_given) :-
    nis2_scope_entity_class_profile_for(missing_critical_entity_key, Profile),
    nis2_scope_entity_class_what_if(Profile, critical_entity_under_directive_2022_2557, true, essential_entity).
test(what_if_the_annex_type_becomes_unsure_refers_to_a_lawyer) :-
    nis2_scope_entity_class_profile_for(annex_i_entity_at_two_hundred_forty_nine_persons, Profile),
    nis2_scope_entity_class_what_if(Profile, annex_i_type, unsure, needs_legal_review(open_textured(annex_i_type, cite(eu_dir_2022_2555_art_2_1)), _Context)).
test(what_if_a_value_outside_its_type_is_an_input_problem) :-
    nis2_scope_entity_class_profile_for(baseline_micro_entity_outside_the_annexes, Profile),
    nis2_scope_entity_class_what_if(Profile, tld_name_registry, unsure, input_problems([wrong_type(tld_name_registry)])).
test(the_checklist_of_a_critical_entity_shows_its_met_grounds) :-
    nis2_scope_entity_class_profile_for(critical_entity, Profile),
    findall(Items, nis2_scope_entity_class_checklist(Profile, Items), [Items]),
    member(item(scope_critical_entity, met, cite(eu_dir_2022_2555_art_2_3)), Items),
    member(item(class_critical_entity, met, cite(eu_dir_2022_2555_art_3_1_f)), Items),
    member(item(exclusion_exempted_from_digital_operational_resilience, unmet(some_conjunct_unmet), cite(eu_dir_2022_2555_art_2_10)), Items).
test(the_closed_gate_drops_the_security_exclusion_row) :-
    nis2_scope_entity_class_profile_for(critical_entity, Profile),
    nis2_scope_entity_class_checklist(Profile, Items),
    length(Items, 23).
test(the_open_gate_keeps_the_security_exclusion_row) :-
    nis2_scope_entity_class_profile_for(central_government_in_security_areas, Profile),
    nis2_scope_entity_class_checklist(Profile, Items),
    length(Items, 24),
    member(item(exclusion_public_administration_in_security_areas, met, cite(eu_dir_2022_2555_art_2_7)), Items).
test(the_checklist_names_an_absent_key_as_unknown) :-
    nis2_scope_entity_class_profile_for(missing_critical_entity_key, Profile),
    nis2_scope_entity_class_checklist(Profile, Items),
    member(item(scope_critical_entity, unknown([critical_entity_under_directive_2022_2557]), cite(eu_dir_2022_2555_art_2_3)), Items).
test(the_checklist_of_a_profile_with_problems_is_one_item) :-
    nis2_scope_entity_class_profile_for(unknown_key_in_profile, Profile),
    nis2_scope_entity_class_checklist(Profile, [item(input_check, unmet(input_problems([unknown_key(colour)])), cite(eu_dir_2022_2555_art_2_1))]).

test(what_if_the_headcount_falls_is_not_essential, fail) :-
    nis2_scope_entity_class_profile_for(annex_i_entity_at_two_hundred_fifty_persons, Profile),
    nis2_scope_entity_class_what_if(Profile, staff_headcount, 249, essential_entity).

cp_test_names([profile_keys_are_the_contract_keys, the_interface_vocabulary_is_served, the_verdict_of_a_central_government_entity, what_if_the_headcount_reaches_two_hundred_fifty, what_if_the_headcount_falls_to_two_hundred_forty_nine, what_if_a_member_state_exempts_a_critical_entity_from_dora, what_if_an_absent_key_is_given, what_if_the_annex_type_becomes_unsure_refers_to_a_lawyer, what_if_a_value_outside_its_type_is_an_input_problem, the_checklist_of_a_critical_entity_shows_its_met_grounds, the_closed_gate_drops_the_security_exclusion_row, the_open_gate_keeps_the_security_exclusion_row, the_checklist_names_an_absent_key_as_unknown, the_checklist_of_a_profile_with_problems_is_one_item]).
cp_test_fail_names([what_if_the_headcount_falls_is_not_essential]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
