% SPDX-License-Identifier: EUPL-1.2
:- module(m__de_cybersecurity_bsig_entities_and_registration_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_queries, [bsig_entities_and_registration_profile_keys/1, bsig_entities_and_registration_what_if/4]).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_kernel, [bsig_entities_and_registration_input_problems/2]).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_fixtures, [bsig_entities_and_registration_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    bsig_entities_and_registration_profile_keys(ProfileKeys),
    ProfileKeys == [excluded_under_section_28_absatz_8, operator_of_critical_facility, entity_of_the_federal_administration, einrichtungsart, qualified_trust_service_provider, offers_goods_or_services_for_payment, activities_of_the_einrichtungsart_negligible, employee_count, annual_turnover_euro, annual_balance_sheet_total_euro, federal_body_named_in_section_29_absatz_3, einrichtungsart_named_in_section_60_absatz_1_satz_1].
test(the_re_exported_input_check_accepts_a_fixture) :-
    bsig_entities_and_registration_profile_for(critical_facility_operator, Profile),
    bsig_entities_and_registration_input_problems(Profile, []).
test(the_re_exported_input_check_names_an_unknown_key) :-
    bsig_entities_and_registration_input_problems([attribute(colour, red)], Problems),
    Problems == [unknown_key(colour)].
test(what_if_the_operator_were_not_an_operator) :-
    bsig_entities_and_registration_profile_for(critical_facility_operator, Profile),
    findall(NewStatus, bsig_entities_and_registration_what_if(Profile, operator_of_critical_facility, false, NewStatus), Statuses),
    Statuses == [not_covered].
test(what_if_the_operator_were_excluded) :-
    bsig_entities_and_registration_profile_for(critical_facility_operator, Profile),
    bsig_entities_and_registration_what_if(Profile, excluded_under_section_28_absatz_8, true, outside_the_act).
test(what_if_the_telecommunications_provider_had_forty_nine_employees) :-
    bsig_entities_and_registration_profile_for(telecommunications_at_fifty_employees, Profile),
    bsig_entities_and_registration_what_if(Profile, employee_count, 49, wichtige_einrichtung).

test(what_if_does_not_keep_the_old_status, fail) :-
    bsig_entities_and_registration_profile_for(critical_facility_operator, Profile),
    bsig_entities_and_registration_what_if(Profile, operator_of_critical_facility, false, besonders_wichtige_einrichtung).

cp_test_names([profile_keys_are_the_contract_keys, the_re_exported_input_check_accepts_a_fixture, the_re_exported_input_check_names_an_unknown_key, what_if_the_operator_were_not_an_operator, what_if_the_operator_were_excluded, what_if_the_telecommunications_provider_had_forty_nine_employees]).
cp_test_fail_names([what_if_does_not_keep_the_old_status]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
