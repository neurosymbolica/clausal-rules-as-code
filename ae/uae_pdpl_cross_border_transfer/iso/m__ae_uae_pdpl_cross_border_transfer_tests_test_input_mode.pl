% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_cross_border_transfer_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_uae_pdpl_cross_border_transfer, [pdpl_transfer_route_available/3, uae_pdpl_cross_border_transfer_status/2, uae_pdpl_cross_border_transfer_status_values/1]).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_kernel, [uae_pdpl_cross_border_transfer_input_problems/2]).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_fixtures, [uae_pdpl_cross_border_transfer_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    uae_pdpl_cross_border_transfer_profile_for(every_route_closed, Profile),
    uae_pdpl_cross_border_transfer_status(Profile, none_open).
test(a_bound_open_route_answer_holds) :-
    uae_pdpl_cross_border_transfer_profile_for(explicit_consent_route_open, Profile),
    pdpl_transfer_route_available(Profile, routes_open([explicit_consent]), [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_b)]).
test(a_bound_not_in_force_answer_holds) :-
    uae_pdpl_cross_border_transfer_profile_for(day_before_commencement, Profile),
    pdpl_transfer_route_available(Profile, not_in_force, [cite(uae_pdpl_art_31)]).
test(a_bound_missing_key_answer_holds) :-
    uae_pdpl_cross_border_transfer_profile_for(transfer_date_not_stated, Profile),
    pdpl_transfer_route_available(Profile, indeterminate([transfer_date]), []).
test(an_empty_profile_has_no_problem) :-
    uae_pdpl_cross_border_transfer_input_problems([], Problems),
    Problems == [].
test(the_baseline_has_no_problem) :-
    uae_pdpl_cross_border_transfer_profile_for(every_route_closed, Profile),
    uae_pdpl_cross_border_transfer_input_problems(Profile, Problems),
    Problems == [].
test(an_unbound_profile_is_not_an_attribute_list) :-
    uae_pdpl_cross_border_transfer_input_problems(_Profile, Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_not_an_attribute_list) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(transfer_date, date(2024, 5, 1))|_Rest], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_element_is_not_an_attribute) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(transfer_date, date(2024, 5, 1)), _Element], Problems),
    Problems == [wrong_type(profile)].
test(a_pair_element_is_not_an_attribute) :-
    uae_pdpl_cross_border_transfer_input_problems([transfer_date - date(2024, 5, 1)], Problems),
    Problems == [wrong_type(profile)].
test(an_atom_is_not_an_attribute_list) :-
    uae_pdpl_cross_border_transfer_input_problems(profile, Problems),
    Problems == [wrong_type(profile)].
test(a_number_key_is_an_unknown_key) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(42, true)], Problems),
    Problems == [unknown_key(42)].
test(a_compound_key_is_an_unknown_key) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(key(transfer_date), true)], Problems),
    Problems == [unknown_key(key(transfer_date))].
test(an_unbound_key_is_reported_as_given) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(Key, true)], Problems),
    Problems = [unknown_key(Found)],
    Found == Key.
test(two_distinct_unbound_keys_are_two_unknown_keys) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(FirstKey, true), attribute(SecondKey, false)], Problems),
    Problems = [unknown_key(FirstFound), unknown_key(SecondFound)],
    FirstFound == FirstKey,
    SecondFound == SecondKey.
test(the_same_unbound_key_twice_is_one_unknown_key) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(Key, true), attribute(Key, false)], Problems),
    Problems = [unknown_key(Found)],
    Found == Key.
test(an_unknown_key_value_is_never_checked) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(colour, _Value)], Problems),
    Problems == [unknown_key(colour)].
test(a_repeated_unknown_key_is_named_once) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(colour, blue), attribute(colour, red)], Problems),
    Problems == [unknown_key(colour)].
test(an_unbound_contract_value_is_wrong_type) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(free_zone_company_or_establishment_with_own_data_protection_legislation, _Value)], Problems),
    Problems == [wrong_type(free_zone_company_or_establishment_with_own_data_protection_legislation)].
test(a_judgement_outside_its_type_is_wrong_type) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(transfer_necessary_to_protect_public_interest, yes)], Problems),
    Problems == [wrong_type(transfer_necessary_to_protect_public_interest)].
test(a_crisp_key_given_unsure_is_wrong_type) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(bureau_approved_agreement_case, unsure)], Problems),
    Problems == [wrong_type(bureau_approved_agreement_case)].
test(an_atom_date_is_wrong_type) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(transfer_date, yesterday)], Problems),
    Problems == [wrong_type(transfer_date)].
test(month_thirteen_is_wrong_type) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(transfer_date, date(2024, 13, 1))], Problems),
    Problems == [wrong_type(transfer_date)].
test(a_float_year_is_wrong_type) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(transfer_date, date(2024.0, 5, 1))], Problems),
    Problems == [wrong_type(transfer_date)].
test(year_ten_thousand_is_wrong_type) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(transfer_date, date(10000, 1, 1))], Problems),
    Problems == [wrong_type(transfer_date)].
test(a_duplicate_key_is_never_also_wrong_type) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(transfer_date, date(2024, 5, 1)), attribute(transfer_date, yesterday)], Problems),
    Problems == [duplicate_key(transfer_date)].
test(problems_come_in_contract_order_then_unknown_keys) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(zebra, 1), attribute(transfer_date, yesterday), attribute(bureau_approved_agreement_case, unsure)], Problems),
    Problems == [wrong_type(transfer_date), wrong_type(bureau_approved_agreement_case), unknown_key(zebra)].
test(duplicates_and_unknown_keys_together) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(colour, blue), attribute(transfer_date, date(2024, 5, 1)), attribute(colour, red), attribute(transfer_date, date(2024, 5, 1))], Problems),
    Problems == [duplicate_key(transfer_date), unknown_key(colour)].
test(the_check_gives_exactly_one_answer_for_an_unbound_profile) :-
    findall(Problems, uae_pdpl_cross_border_transfer_input_problems(_Profile, Problems), Answers),
    length(Answers, 1).
test(the_query_answers_input_problems_first) :-
    pdpl_transfer_route_available([attribute(transfer_date, date(2021, 1, 1)), attribute(colour, blue)], Result, Citations),
    Result == input_problems([unknown_key(colour)]),
    Citations == [].
test(the_query_answers_an_unbound_profile) :-
    findall(Result - Citations, pdpl_transfer_route_available(_Profile, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(profile)]) - []].

test(every_other_bound_status_is_rejected, fail) :-
    uae_pdpl_cross_border_transfer_profile_for(every_route_closed, Profile),
    findall(Status, uae_pdpl_cross_border_transfer_status(Profile, Status), [BaselineStatus]),
    uae_pdpl_cross_border_transfer_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    uae_pdpl_cross_border_transfer_status(Profile, Other).
test(a_bound_wrong_route_is_rejected, fail) :-
    uae_pdpl_cross_border_transfer_profile_for(explicit_consent_route_open, Profile),
    pdpl_transfer_route_available(Profile, routes_open([public_interest]), _).
test(not_in_force_with_no_citation_is_rejected, fail) :-
    uae_pdpl_cross_border_transfer_profile_for(day_before_commencement, Profile),
    pdpl_transfer_route_available(Profile, not_in_force, []).
test(an_input_problem_gets_no_route_answer, fail) :-
    pdpl_transfer_route_available([attribute(transfer_date, yesterday)], routes_open(_), _).

cp_test_names([status_holds_with_the_verdict_bound, a_bound_open_route_answer_holds, a_bound_not_in_force_answer_holds, a_bound_missing_key_answer_holds, an_empty_profile_has_no_problem, the_baseline_has_no_problem, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, an_unbound_element_is_not_an_attribute, a_pair_element_is_not_an_attribute, an_atom_is_not_an_attribute_list, a_number_key_is_an_unknown_key, a_compound_key_is_an_unknown_key, an_unbound_key_is_reported_as_given, two_distinct_unbound_keys_are_two_unknown_keys, the_same_unbound_key_twice_is_one_unknown_key, an_unknown_key_value_is_never_checked, a_repeated_unknown_key_is_named_once, an_unbound_contract_value_is_wrong_type, a_judgement_outside_its_type_is_wrong_type, a_crisp_key_given_unsure_is_wrong_type, an_atom_date_is_wrong_type, month_thirteen_is_wrong_type, a_float_year_is_wrong_type, year_ten_thousand_is_wrong_type, a_duplicate_key_is_never_also_wrong_type, problems_come_in_contract_order_then_unknown_keys, duplicates_and_unknown_keys_together, the_check_gives_exactly_one_answer_for_an_unbound_profile, the_query_answers_input_problems_first, the_query_answers_an_unbound_profile]).
cp_test_fail_names([every_other_bound_status_is_rejected, a_bound_wrong_route_is_rejected, not_in_force_with_no_citation_is_rejected, an_input_problem_gets_no_route_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
