% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_eprivacy_scope_confidentiality_restrictions_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_eprivacy_scope_confidentiality_restrictions_eprivacy_scope_confidentiality_restrictions, [services_concerned_status/3, communication_confidentiality_status/3, article_15_1_restriction_status/3, eprivacy_scope_confidentiality_restrictions_status/2, eprivacy_scope_confidentiality_restrictions_status_values/1]).
:- use_module(m__eu_eprivacy_scope_confidentiality_restrictions_kernel, [eprivacy_scope_confidentiality_restrictions_input_problems/2]).
:- use_module(m__eu_eprivacy_scope_confidentiality_restrictions_fixtures, [eprivacy_scope_confidentiality_restrictions_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_listening_prohibited, Profile),
    findall(Status, eprivacy_scope_confidentiality_restrictions_status(Profile, Status), [BaselineStatus]),
    eprivacy_scope_confidentiality_restrictions_status(Profile, BaselineStatus).
test(bound_in_scope_with_citations) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(services_in_scope, Profile),
    services_concerned_status(Profile, in_scope, [cite(eu_dir_2002_58_art_3)]).
test(bound_out_of_scope) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(services_network_outside_community, Profile),
    services_concerned_status(Profile, out_of_scope, [cite(eu_dir_2002_58_art_3)]).
test(bound_not_applicable) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_not_public_network, Profile),
    communication_confidentiality_status(Profile, not_applicable, [cite(eu_dir_2002_58_art_5_1)]).
test(bound_prohibited) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_storage_not_technical, Profile),
    communication_confidentiality_status(Profile, prohibited, [cite(eu_dir_2002_58_art_5_1), cite(eu_dir_2002_58_art_5_2), cite(eu_dir_2002_58_art_15_1)]).
test(bound_not_prohibited) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_technical_storage, Profile),
    communication_confidentiality_status(Profile, not_prohibited, [cite(eu_dir_2002_58_art_5_1), cite(eu_dir_2002_58_art_5_2), cite(eu_dir_2002_58_art_15_1)]).
test(bound_restriction_within) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(restriction_within, Profile),
    article_15_1_restriction_status(Profile, restriction_within_article_15_1, [cite(eu_dir_2002_58_art_15_1)]).
test(bound_restriction_outside) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(restriction_retention_not_limited, Profile),
    article_15_1_restriction_status(Profile, restriction_outside_article_15_1, [cite(eu_dir_2002_58_art_15_1)]).
test(empty_profile_has_no_problem) :-
    eprivacy_scope_confidentiality_restrictions_input_problems([], []).
test(ordered_problems) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(input_problems_ordered, Profile),
    eprivacy_scope_confidentiality_restrictions_input_problems(Profile, [duplicate_key(scope_processing_of_personal_data), wrong_type(scope_network_in_the_community), unknown_key(colour)]).
test(unbound_profile_is_wrong_type_profile) :-
    eprivacy_scope_confidentiality_restrictions_input_problems(_Unbound, [wrong_type(profile)]).
test(partial_list_is_wrong_type_profile) :-
    eprivacy_scope_confidentiality_restrictions_input_problems([attribute(scope_network_in_the_community, true)|_Tail], [wrong_type(profile)]).
test(non_attribute_element_is_wrong_type_profile_alone) :-
    eprivacy_scope_confidentiality_restrictions_input_problems([attribute(colour, red), stray], [wrong_type(profile)]).
test(unbound_element_is_wrong_type_profile) :-
    eprivacy_scope_confidentiality_restrictions_input_problems([_Element], [wrong_type(profile)]).
test(atom_profile_is_wrong_type_profile) :-
    eprivacy_scope_confidentiality_restrictions_input_problems(profile, [wrong_type(profile)]).
test(unbound_value_is_wrong_type) :-
    eprivacy_scope_confidentiality_restrictions_input_problems([attribute(scope_network_in_the_community, _Value)], [wrong_type(scope_network_in_the_community)]).
test(unsure_boolean_is_wrong_type) :-
    eprivacy_scope_confidentiality_restrictions_input_problems([attribute(confidentiality_consent_of_all_users_concerned, unsure)], [wrong_type(confidentiality_consent_of_all_users_concerned)]).
test(attested_value_is_wrong_type) :-
    eprivacy_scope_confidentiality_restrictions_input_problems([attribute(restriction_by_legislative_measure, attested(true))], [wrong_type(restriction_by_legislative_measure)]).
test(foreign_enum_atom_is_wrong_type) :-
    eprivacy_scope_confidentiality_restrictions_input_problems([attribute(restriction_objective, economic_well_being)], [wrong_type(restriction_objective)]).
test(equal_duplicates_are_duplicate_key_only) :-
    eprivacy_scope_confidentiality_restrictions_input_problems([attribute(confidentiality_act_kind, listening), attribute(confidentiality_act_kind, listening)], [duplicate_key(confidentiality_act_kind)]).
test(bad_duplicates_are_never_also_wrong_type) :-
    eprivacy_scope_confidentiality_restrictions_input_problems([attribute(confidentiality_act_kind, banana), attribute(confidentiality_act_kind, unsure)], [duplicate_key(confidentiality_act_kind)]).
test(repeated_unknown_key_named_once) :-
    eprivacy_scope_confidentiality_restrictions_input_problems([attribute(colour, red), attribute(colour, blue)], [unknown_key(colour)]).
test(number_key_is_unknown_key_as_given) :-
    eprivacy_scope_confidentiality_restrictions_input_problems([attribute(42, true)], [unknown_key(42)]).
test(compound_key_is_unknown_key_as_given) :-
    eprivacy_scope_confidentiality_restrictions_input_problems([attribute(key(one), true)], [unknown_key(key(one))]).
test(unbound_key_is_reported_as_that_variable) :-
    eprivacy_scope_confidentiality_restrictions_input_problems([attribute(GivenKey, true)], [unknown_key(Reported)]),
    Reported == GivenKey.
test(two_distinct_unbound_keys_are_two_keys) :-
    eprivacy_scope_confidentiality_restrictions_input_problems([attribute(FirstKey, true), attribute(SecondKey, false)], [unknown_key(FirstReported), unknown_key(SecondReported)]),
    FirstReported == FirstKey,
    SecondReported == SecondKey.
test(same_unbound_key_twice_is_one_key) :-
    eprivacy_scope_confidentiality_restrictions_input_problems([attribute(GivenKey, true), attribute(GivenKey, false)], [unknown_key(Reported)]),
    Reported == GivenKey.
test(input_check_has_exactly_one_solution) :-
    findall(Problems, eprivacy_scope_confidentiality_restrictions_input_problems([attribute(colour, red), attribute(scope_network_in_the_community, unsure)], Problems), [[wrong_type(scope_network_in_the_community), unknown_key(colour)]]).
test(a_key_of_another_query_is_checked) :-
    services_concerned_status([attribute(restricted_provision, banana)], input_problems([wrong_type(restricted_provision)]), []).
test(query_refuses_a_non_list) :-
    communication_confidentiality_status(profile, input_problems([wrong_type(profile)]), []).
test(query_refuses_an_unbound_profile) :-
    article_15_1_restriction_status(_Unbound, input_problems([wrong_type(profile)]), []).

test(every_other_bound_status_is_rejected, fail) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_listening_prohibited, Profile),
    findall(Status, eprivacy_scope_confidentiality_restrictions_status(Profile, Status), [BaselineStatus]),
    eprivacy_scope_confidentiality_restrictions_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    eprivacy_scope_confidentiality_restrictions_status(Profile, Other).
test(bound_out_of_scope_rejected_for_in_scope_profile, fail) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(services_in_scope, Profile),
    services_concerned_status(Profile, out_of_scope, _).
test(bound_wrong_citations_rejected, fail) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(restriction_within, Profile),
    article_15_1_restriction_status(Profile, restriction_within_article_15_1, [cite(eu_dir_2002_58_art_3)]).
test(query_with_problems_gives_no_final_answer, fail) :-
    services_concerned_status([attribute(scope_network_in_the_community, unsure)], out_of_scope, _).

cp_test_names([status_holds_with_the_verdict_bound, bound_in_scope_with_citations, bound_out_of_scope, bound_not_applicable, bound_prohibited, bound_not_prohibited, bound_restriction_within, bound_restriction_outside, empty_profile_has_no_problem, ordered_problems, unbound_profile_is_wrong_type_profile, partial_list_is_wrong_type_profile, non_attribute_element_is_wrong_type_profile_alone, unbound_element_is_wrong_type_profile, atom_profile_is_wrong_type_profile, unbound_value_is_wrong_type, unsure_boolean_is_wrong_type, attested_value_is_wrong_type, foreign_enum_atom_is_wrong_type, equal_duplicates_are_duplicate_key_only, bad_duplicates_are_never_also_wrong_type, repeated_unknown_key_named_once, number_key_is_unknown_key_as_given, compound_key_is_unknown_key_as_given, unbound_key_is_reported_as_that_variable, two_distinct_unbound_keys_are_two_keys, same_unbound_key_twice_is_one_key, input_check_has_exactly_one_solution, a_key_of_another_query_is_checked, query_refuses_a_non_list, query_refuses_an_unbound_profile]).
cp_test_fail_names([every_other_bound_status_is_rejected, bound_out_of_scope_rejected_for_in_scope_profile, bound_wrong_citations_rejected, query_with_problems_gives_no_final_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
