% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_scope_entity_class_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_scope_entity_class_nis2_scope_entity_class, [size_class/3, scope_decision/3, entity_class/3, nis2_scope_entity_class_status/2, nis2_scope_entity_class_status_values/1]).
:- use_module(m__eu_nis2_scope_entity_class_kernel, [nis2_scope_entity_class_input_problems/2]).
:- use_module(m__eu_nis2_scope_entity_class_fixtures, [nis2_scope_entity_class_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    nis2_scope_entity_class_profile_for(baseline_micro_entity_outside_the_annexes, Profile),
    findall(Status, nis2_scope_entity_class_status(Profile, Status), [BaselineStatus]),
    nis2_scope_entity_class_status(Profile, BaselineStatus).
test(the_baseline_status_is_out_of_scope) :-
    nis2_scope_entity_class_profile_for(baseline_micro_entity_outside_the_annexes, Profile),
    nis2_scope_entity_class_status(Profile, out_of_scope).
test(a_bound_essential_class_holds_for_a_critical_entity) :-
    nis2_scope_entity_class_profile_for(critical_entity, Profile),
    entity_class(Profile, essential_entity, [cite(eu_dir_2022_2555_art_3_1_f)]).
test(a_bound_important_class_holds_for_a_regional_administration) :-
    nis2_scope_entity_class_profile_for(regional_administration_entity, Profile),
    entity_class(Profile, important_entity, [cite(eu_dir_2022_2555_art_3_2)]).
test(a_bound_in_scope_holds_for_a_domain_name_registration_entity) :-
    nis2_scope_entity_class_profile_for(domain_name_registration_entity, Profile),
    scope_decision(Profile, in_scope, [cite(eu_dir_2022_2555_art_2_4)]).
test(a_bound_out_of_scope_holds_for_a_dora_exempted_critical_entity) :-
    nis2_scope_entity_class_profile_for(critical_entity_exempted_from_digital_operational_resilience_scope, Profile),
    scope_decision(Profile, out_of_scope, [cite(eu_dir_2022_2555_art_2_10)]).
test(a_bound_size_holds_at_the_headcount_ceiling) :-
    nis2_scope_entity_class_profile_for(annex_i_entity_at_two_hundred_fifty_persons, Profile),
    size_class(Profile, large_enterprise, [cite(eu_dir_2022_2555_art_2_1)]).
test(a_bound_missing_key_holds) :-
    nis2_scope_entity_class_profile_for(missing_critical_entity_key, Profile),
    scope_decision(Profile, indeterminate([critical_entity_under_directive_2022_2557]), []).
test(the_order_of_the_attributes_does_not_change_the_class) :-
    nis2_scope_entity_class_profile_for(central_government_entity, Profile),
    reverse(Profile, Reversed),
    entity_class(Reversed, essential_entity, [cite(eu_dir_2022_2555_art_3_1_d)]).
test(the_order_of_the_attributes_does_not_change_the_scope) :-
    nis2_scope_entity_class_profile_for(sole_provider_of_an_essential_service, Profile),
    reverse(Profile, Reversed),
    scope_decision(Reversed, in_scope, [cite(eu_dir_2022_2555_art_2_2_b)]).
test(an_absent_key_is_not_a_problem) :-
    nis2_scope_entity_class_input_problems([], []).
test(a_profile_that_is_not_a_list_is_wrong_type_profile_for_every_query) :-
    size_class(no_profile, input_problems([wrong_type(profile)]), []),
    scope_decision(no_profile, input_problems([wrong_type(profile)]), []),
    entity_class(no_profile, input_problems([wrong_type(profile)]), []).
test(a_pair_element_makes_the_list_not_an_attribute_list) :-
    nis2_scope_entity_class_input_problems([attribute(staff_headcount, 5), staff_headcount - 5], [wrong_type(profile)]).
test(an_unbound_profile_is_wrong_type_profile) :-
    nis2_scope_entity_class_input_problems(_UnboundProfile, [wrong_type(profile)]).
test(a_key_given_three_times_is_one_duplicate_key) :-
    size_class([attribute(staff_headcount, 5), attribute(staff_headcount, 6), attribute(staff_headcount, 7)], input_problems([duplicate_key(staff_headcount)]), []).
test(a_float_headcount_is_wrong_type) :-
    size_class([attribute(staff_headcount, 5.0)], input_problems([wrong_type(staff_headcount)]), []).
test(an_unknown_enumeration_atom_is_wrong_type) :-
    scope_decision([attribute(public_administration_kind, local_government)], input_problems([wrong_type(public_administration_kind)]), []).
test(a_judgement_given_another_atom_is_wrong_type) :-
    entity_class([attribute(annex_ii_type, perhaps)], input_problems([wrong_type(annex_ii_type)]), []).
test(an_unknown_key_is_named_once_in_first_occurrence_order) :-
    nis2_scope_entity_class_input_problems([attribute(colour, red), attribute(shape, round), attribute(colour, blue)], [unknown_key(colour), unknown_key(shape)]).
test(a_key_size_class_does_not_read_is_still_checked) :-
    size_class([attribute(staff_headcount, 5), attribute(annual_turnover_eur, 1000000), attribute(tld_name_registry, unsure)], input_problems([wrong_type(tld_name_registry)]), []).
test(a_crisp_key_given_unsure_is_refused_by_every_query) :-
    nis2_scope_entity_class_profile_for(crisp_key_given_unsure, Profile),
    size_class(Profile, input_problems([wrong_type(tld_name_registry)]), []),
    scope_decision(Profile, input_problems([wrong_type(tld_name_registry)]), []),
    entity_class(Profile, input_problems([wrong_type(tld_name_registry)]), []).
test(a_profile_with_a_problem_gets_its_problems) :-
    nis2_scope_entity_class_profile_for(unknown_key_in_profile, Profile),
    entity_class(Profile, input_problems([unknown_key(colour)]), []).

test(every_other_bound_status_is_rejected, fail) :-
    nis2_scope_entity_class_profile_for(baseline_micro_entity_outside_the_annexes, Profile),
    findall(Status, nis2_scope_entity_class_status(Profile, Status), [BaselineStatus]),
    nis2_scope_entity_class_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    nis2_scope_entity_class_status(Profile, Other).
test(a_bound_important_class_is_refused_for_a_critical_entity, fail) :-
    nis2_scope_entity_class_profile_for(critical_entity, Profile),
    entity_class(Profile, important_entity, _).
test(a_bound_wrong_citation_is_refused, fail) :-
    nis2_scope_entity_class_profile_for(critical_entity, Profile),
    entity_class(Profile, essential_entity, [cite(eu_dir_2022_2555_art_3_1_a)]).
test(a_bound_in_scope_is_refused_for_a_dora_exempted_critical_entity, fail) :-
    nis2_scope_entity_class_profile_for(critical_entity_exempted_from_digital_operational_resilience_scope, Profile),
    scope_decision(Profile, in_scope, _).
test(a_bound_medium_size_is_refused_at_the_headcount_ceiling, fail) :-
    nis2_scope_entity_class_profile_for(annex_i_entity_at_two_hundred_fifty_persons, Profile),
    size_class(Profile, medium_sized_enterprise, _).
test(a_profile_with_a_problem_gets_no_class, fail) :-
    nis2_scope_entity_class_profile_for(unknown_key_in_profile, Profile),
    entity_class(Profile, out_of_scope, _).

cp_test_names([status_holds_with_the_verdict_bound, the_baseline_status_is_out_of_scope, a_bound_essential_class_holds_for_a_critical_entity, a_bound_important_class_holds_for_a_regional_administration, a_bound_in_scope_holds_for_a_domain_name_registration_entity, a_bound_out_of_scope_holds_for_a_dora_exempted_critical_entity, a_bound_size_holds_at_the_headcount_ceiling, a_bound_missing_key_holds, the_order_of_the_attributes_does_not_change_the_class, the_order_of_the_attributes_does_not_change_the_scope, an_absent_key_is_not_a_problem, a_profile_that_is_not_a_list_is_wrong_type_profile_for_every_query, a_pair_element_makes_the_list_not_an_attribute_list, an_unbound_profile_is_wrong_type_profile, a_key_given_three_times_is_one_duplicate_key, a_float_headcount_is_wrong_type, an_unknown_enumeration_atom_is_wrong_type, a_judgement_given_another_atom_is_wrong_type, an_unknown_key_is_named_once_in_first_occurrence_order, a_key_size_class_does_not_read_is_still_checked, a_crisp_key_given_unsure_is_refused_by_every_query, a_profile_with_a_problem_gets_its_problems]).
cp_test_fail_names([every_other_bound_status_is_rejected, a_bound_important_class_is_refused_for_a_critical_entity, a_bound_wrong_citation_is_refused, a_bound_in_scope_is_refused_for_a_dora_exempted_critical_entity, a_bound_medium_size_is_refused_at_the_headcount_ceiling, a_profile_with_a_problem_gets_no_class]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
