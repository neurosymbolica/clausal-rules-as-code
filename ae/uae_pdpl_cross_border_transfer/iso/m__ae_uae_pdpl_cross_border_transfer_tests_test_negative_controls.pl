% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_cross_border_transfer_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_uae_pdpl_cross_border_transfer, [pdpl_transfer_route_available/3, uae_pdpl_cross_border_transfer_status/2, uae_pdpl_cross_border_transfer_status_values/1]).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_fixtures, [uae_pdpl_cross_border_transfer_profile_for/2]).

subject_result(Subject, Result) :-
    uae_pdpl_cross_border_transfer_profile_for(Subject, Profile),
    pdpl_transfer_route_available(Profile, Result, _Citations).

test(the_status_table_has_a_near_miss_atom) :-
    uae_pdpl_cross_border_transfer_status_values(StatusValues),
    StatusValues = [_, _|_],
    member(none_open, StatusValues),
    member(routes_open, StatusValues).
test(the_baseline_profile_yields_exactly_one_status) :-
    uae_pdpl_cross_border_transfer_profile_for(every_route_closed, Profile),
    findall(Status, uae_pdpl_cross_border_transfer_status(Profile, Status), [none_open]).
test(commencement_day_positive) :-
    subject_result(in_force_on_commencement_day, none_open).
test(day_before_commencement_near_miss) :-
    subject_result(day_before_commencement, not_in_force).
test(free_zone_party_positive) :-
    subject_result(free_zone_party_with_own_legislation, needs_legal_review(not_governed_here([cite(uae_pdpl_art_2_2), cite(uae_pdpl_art_2_2_g)]), [inputs_relied_on([free_zone_company_or_establishment_with_own_data_protection_legislation - true])])).
test(non_free_zone_party_near_miss) :-
    subject_result(every_route_closed, none_open).
test(destination_legislation_route_positive) :-
    subject_result(destination_legislation_route_open, routes_open([destination_protection_legislation])).
test(destination_legislation_route_near_miss) :-
    subject_result(destination_legislation_route_without_bureau_approval, none_open).
test(agreement_route_positive) :-
    subject_result(agreement_route_open, routes_open([data_protection_agreement])).
test(agreement_route_near_miss) :-
    subject_result(agreement_route_without_bureau_approval, none_open).
test(contract_route_positive) :-
    subject_result(contract_route_open, routes_open([contract_with_decree_law_measures])).
test(contract_route_near_miss) :-
    subject_result(contract_route_destination_with_some_data_protection_law, none_open).
test(explicit_consent_route_positive) :-
    subject_result(explicit_consent_route_open, routes_open([explicit_consent])).
test(explicit_consent_route_near_miss) :-
    subject_result(explicit_consent_route_contradicting_public_interest, none_open).
test(judicial_route_positive) :-
    subject_result(judicial_route_open, routes_open([judicial_obligations_and_rights])).
test(judicial_route_near_miss) :-
    subject_result(judicial_route_necessity_unsure, needs_legal_review(open_textured(transfer_necessary_for_obligations_and_rights_before_judicial_entities, cite(uae_pdpl_art_23_1_c)), [inputs_relied_on([transfer_necessary_for_obligations_and_rights_before_judicial_entities - unsure])])).
test(data_subject_contract_route_positive) :-
    subject_result(data_subject_contract_route_open, routes_open([contract_with_or_for_data_subject])).
test(data_subject_contract_route_near_miss) :-
    subject_result(data_subject_contract_route_necessity_unsure, needs_legal_review(open_textured(transfer_necessary_for_contract_with_or_for_data_subject, cite(uae_pdpl_art_23_1_d)), [inputs_relied_on([transfer_necessary_for_contract_with_or_for_data_subject - unsure])])).
test(judicial_cooperation_route_positive) :-
    subject_result(judicial_cooperation_route_open, routes_open([international_judicial_cooperation])).
test(judicial_cooperation_route_near_miss) :-
    subject_result(judicial_cooperation_route_necessity_unsure, needs_legal_review(open_textured(transfer_necessary_for_international_judicial_cooperation, cite(uae_pdpl_art_23_1_e)), [inputs_relied_on([transfer_necessary_for_international_judicial_cooperation - unsure])])).
test(public_interest_route_positive) :-
    subject_result(public_interest_route_open, routes_open([public_interest])).
test(public_interest_route_near_miss) :-
    subject_result(public_interest_route_necessity_unsure, needs_legal_review(open_textured(transfer_necessary_to_protect_public_interest, cite(uae_pdpl_art_23_1_f)), [inputs_relied_on([transfer_necessary_to_protect_public_interest - unsure])])).
test(pending_route_missing_key_positive) :-
    subject_result(destination_legislation_route_bureau_approval_not_stated, indeterminate([bureau_approved_destination_legislation_case])).
test(closed_route_missing_key_near_miss) :-
    subject_result(closed_route_bureau_approval_not_stated, none_open).

test(the_baseline_profile_yields_no_other_table_status, fail) :-
    uae_pdpl_cross_border_transfer_profile_for(every_route_closed, Profile),
    findall(Status, uae_pdpl_cross_border_transfer_status(Profile, Status), [BaselineStatus]),
    uae_pdpl_cross_border_transfer_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    uae_pdpl_cross_border_transfer_status(Profile, Other).
test(commencement_day_is_not_not_in_force, fail) :-
    subject_result(in_force_on_commencement_day, not_in_force).
test(day_before_commencement_is_not_none_open, fail) :-
    subject_result(day_before_commencement, none_open).
test(free_zone_party_gets_no_route_answer, fail) :-
    subject_result(free_zone_party_with_own_legislation, none_open).
test(non_free_zone_party_is_not_not_governed_here, fail) :-
    subject_result(every_route_closed, needs_legal_review(not_governed_here(_), _)).
test(destination_legislation_route_near_miss_opens_nothing, fail) :-
    subject_result(destination_legislation_route_without_bureau_approval, routes_open(_)).
test(agreement_route_near_miss_opens_nothing, fail) :-
    subject_result(agreement_route_without_bureau_approval, routes_open(_)).
test(contract_route_near_miss_opens_nothing, fail) :-
    subject_result(contract_route_destination_with_some_data_protection_law, routes_open(_)).
test(explicit_consent_route_near_miss_opens_nothing, fail) :-
    subject_result(explicit_consent_route_contradicting_public_interest, routes_open(_)).
test(judicial_route_near_miss_opens_nothing, fail) :-
    subject_result(judicial_route_necessity_unsure, routes_open(_)).
test(data_subject_contract_route_near_miss_opens_nothing, fail) :-
    subject_result(data_subject_contract_route_necessity_unsure, routes_open(_)).
test(judicial_cooperation_route_near_miss_opens_nothing, fail) :-
    subject_result(judicial_cooperation_route_necessity_unsure, routes_open(_)).
test(public_interest_route_near_miss_opens_nothing, fail) :-
    subject_result(public_interest_route_necessity_unsure, routes_open(_)).
test(closed_route_missing_key_is_never_named, fail) :-
    subject_result(closed_route_bureau_approval_not_stated, indeterminate(_)).

cp_test_names([the_status_table_has_a_near_miss_atom, the_baseline_profile_yields_exactly_one_status, commencement_day_positive, day_before_commencement_near_miss, free_zone_party_positive, non_free_zone_party_near_miss, destination_legislation_route_positive, destination_legislation_route_near_miss, agreement_route_positive, agreement_route_near_miss, contract_route_positive, contract_route_near_miss, explicit_consent_route_positive, explicit_consent_route_near_miss, judicial_route_positive, judicial_route_near_miss, data_subject_contract_route_positive, data_subject_contract_route_near_miss, judicial_cooperation_route_positive, judicial_cooperation_route_near_miss, public_interest_route_positive, public_interest_route_near_miss, pending_route_missing_key_positive, closed_route_missing_key_near_miss]).
cp_test_fail_names([the_baseline_profile_yields_no_other_table_status, commencement_day_is_not_not_in_force, day_before_commencement_is_not_none_open, free_zone_party_gets_no_route_answer, non_free_zone_party_is_not_not_governed_here, destination_legislation_route_near_miss_opens_nothing, agreement_route_near_miss_opens_nothing, contract_route_near_miss_opens_nothing, explicit_consent_route_near_miss_opens_nothing, judicial_route_near_miss_opens_nothing, data_subject_contract_route_near_miss_opens_nothing, judicial_cooperation_route_near_miss_opens_nothing, public_interest_route_near_miss_opens_nothing, closed_route_missing_key_is_never_named]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
