% SPDX-License-Identifier: EUPL-1.2
:- module(m__de_cybersecurity_bsig_entities_and_registration_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_bsig_entities_and_registration, [bsig_entity_class/3, bsig_registration_duty/3, bsig_registration_deadline/5, bsig_registration_change_deadline/5, bsig_registration_content/4, bsig_entities_and_registration_status/2]).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_kernel, [bsig_entities_and_registration_input_problems/2]).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_fixtures, [bsig_entities_and_registration_profile_for/2]).

test(a_dns_service_provider_is_bound_besonders_wichtig) :-
    bsig_entities_and_registration_profile_for(dns_service_provider_small, Profile),
    bsig_entity_class(Profile, besonders_wichtige_einrichtung, [cite(de_bsig_28_1_1)]).
test(the_status_projection_holds_with_the_status_bound) :-
    bsig_entities_and_registration_profile_for(federal_administration_entity, Profile),
    bsig_entities_and_registration_status(Profile, einrichtung_der_bundesverwaltung).
test(a_registry_service_has_the_bound_section_33_duty) :-
    bsig_entities_and_registration_profile_for(domain_name_registry_service, Profile),
    bsig_registration_duty(Profile, registration_duty_section_33, [cite(de_bsig_33_1_1)]).
test(a_bound_deadline_is_accepted) :-
    bsig_entities_and_registration_profile_for(federal_administration_entity, Profile),
    bsig_registration_deadline(Profile, section_33, date(2026, 1, 31), register_by(date(2026, 4, 30)), [cite(de_bsig_33_1_1)]).
test(a_bound_change_deadline_is_accepted) :-
    bsig_entities_and_registration_profile_for(domain_name_registry_service, Profile),
    bsig_registration_change_deadline(Profile, section_33, date(2026, 2, 20), notify_without_undue_delay_and_at_the_latest_by(date(2026, 3, 6)), [cite(de_bsig_33_5_1)]).
test(the_bound_section_33_content_is_accepted) :-
    bsig_entities_and_registration_profile_for(critical_facility_operator, Profile),
    bsig_registration_content(Profile, section_33, content([name_legal_form_and_commercial_register_number, address_and_current_contact_details_with_public_ip_address_ranges, relevant_sector_or_branche, member_states_in_which_services_of_the_einrichtungsarten_are_provided, competent_federal_and_land_supervisory_authorities]), [cite(de_bsig_33_1_1)]).
test(a_complete_fixture_has_no_problem) :-
    bsig_entities_and_registration_profile_for(operator_named_in_section_60, Profile),
    bsig_entities_and_registration_input_problems(Profile, []).
test(the_empty_profile_has_no_problem) :-
    bsig_entities_and_registration_input_problems([], []).
test(a_repeated_key_is_a_duplicate_only) :-
    bsig_entities_and_registration_input_problems([attribute(employee_count, 1), attribute(employee_count, foo)], Problems),
    Problems == [duplicate_key(employee_count)].
test(a_float_figure_is_a_wrong_type) :-
    bsig_entities_and_registration_input_problems([attribute(employee_count, 50.0)], Problems),
    Problems == [wrong_type(employee_count)].
test(a_negative_figure_is_a_wrong_type) :-
    bsig_entities_and_registration_input_problems([attribute(annual_turnover_euro, -5)], Problems),
    Problems == [wrong_type(annual_turnover_euro)].
test(unsure_is_a_wrong_type_for_a_crisp_key) :-
    bsig_entities_and_registration_input_problems([attribute(operator_of_critical_facility, unsure)], Problems),
    Problems == [wrong_type(operator_of_critical_facility)].
test(unsure_is_accepted_for_the_judgement_key) :-
    bsig_entities_and_registration_input_problems([attribute(activities_of_the_einrichtungsart_negligible, unsure)], []).
test(an_unknown_einrichtungsart_is_a_wrong_type) :-
    bsig_entities_and_registration_input_problems([attribute(einrichtungsart, anlage_3_nummer_1_1_1)], Problems),
    Problems == [wrong_type(einrichtungsart)].
test(an_unbound_value_is_a_wrong_type) :-
    bsig_entities_and_registration_input_problems([attribute(einrichtungsart, _)], Problems),
    Problems == [wrong_type(einrichtungsart)].
test(an_unknown_key_is_named_once_whatever_its_values) :-
    bsig_entities_and_registration_input_problems([attribute(colour, red), attribute(colour, 1.5)], Problems),
    Problems == [unknown_key(colour)].
test(an_unbound_key_is_named_as_given) :-
    bsig_entities_and_registration_input_problems([attribute(UnboundKey, 1)], Problems),
    Problems == [unknown_key(UnboundKey)].
test(problems_come_in_contract_order_then_unknown_keys) :-
    bsig_entities_and_registration_input_problems([attribute(colour, red), attribute(employee_count, many), attribute(operator_of_critical_facility, 1)], Problems),
    Problems == [wrong_type(operator_of_critical_facility), wrong_type(employee_count), unknown_key(colour)].
test(a_term_that_is_not_a_list_is_not_a_profile) :-
    bsig_entities_and_registration_input_problems(profile, Problems),
    Problems == [wrong_type(profile)].
test(a_list_with_a_stray_element_is_not_a_profile) :-
    bsig_entities_and_registration_input_problems([attribute(employee_count, 1), stray], Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_not_a_profile) :-
    bsig_entities_and_registration_input_problems([attribute(employee_count, 1)|_], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_not_a_profile) :-
    bsig_entities_and_registration_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(argument_problems_follow_the_profile_problem_in_argument_order) :-
    bsig_registration_deadline(profile, section_99, tomorrow, Result, Citations),
    Result == input_problems([wrong_type(profile), wrong_type(registration), wrong_type(start_date)]),
    Citations == [].
test(a_twenty_ninth_of_february_in_a_common_year_is_no_date) :-
    bsig_registration_change_deadline([], section_33, date(2025, 2, 29), Result, []),
    Result == input_problems([wrong_type(event_date)]).
test(the_year_ten_thousand_is_no_input_date) :-
    bsig_registration_deadline([], section_34, date(10000, 1, 1), Result, []),
    Result == input_problems([wrong_type(start_date)]).
test(a_float_year_is_no_input_date) :-
    bsig_registration_deadline([], section_34, date(2024.0, 1, 1), Result, []),
    Result == input_problems([wrong_type(start_date)]).
test(an_unbound_registration_is_a_wrong_type) :-
    bsig_registration_content([], Registration, Result, Citations),
    var(Registration),
    Result == input_problems([wrong_type(registration)]),
    Citations == [].

test(a_dns_service_provider_is_not_bound_wichtig, fail) :-
    bsig_entities_and_registration_profile_for(dns_service_provider_small, Profile),
    bsig_entity_class(Profile, wichtige_einrichtung, _).
test(the_status_projection_rejects_another_bound_status, fail) :-
    bsig_entities_and_registration_profile_for(federal_administration_entity, Profile),
    bsig_entities_and_registration_status(Profile, besonders_wichtige_einrichtung).
test(a_wrong_bound_deadline_is_rejected, fail) :-
    bsig_entities_and_registration_profile_for(federal_administration_entity, Profile),
    bsig_registration_deadline(Profile, section_33, date(2026, 1, 31), register_by(date(2026, 5, 1)), _).

cp_test_names([a_dns_service_provider_is_bound_besonders_wichtig, the_status_projection_holds_with_the_status_bound, a_registry_service_has_the_bound_section_33_duty, a_bound_deadline_is_accepted, a_bound_change_deadline_is_accepted, the_bound_section_33_content_is_accepted, a_complete_fixture_has_no_problem, the_empty_profile_has_no_problem, a_repeated_key_is_a_duplicate_only, a_float_figure_is_a_wrong_type, a_negative_figure_is_a_wrong_type, unsure_is_a_wrong_type_for_a_crisp_key, unsure_is_accepted_for_the_judgement_key, an_unknown_einrichtungsart_is_a_wrong_type, an_unbound_value_is_a_wrong_type, an_unknown_key_is_named_once_whatever_its_values, an_unbound_key_is_named_as_given, problems_come_in_contract_order_then_unknown_keys, a_term_that_is_not_a_list_is_not_a_profile, a_list_with_a_stray_element_is_not_a_profile, a_partial_list_is_not_a_profile, an_unbound_profile_is_not_a_profile, argument_problems_follow_the_profile_problem_in_argument_order, a_twenty_ninth_of_february_in_a_common_year_is_no_date, the_year_ten_thousand_is_no_input_date, a_float_year_is_no_input_date, an_unbound_registration_is_a_wrong_type]).
cp_test_fail_names([a_dns_service_provider_is_not_bound_wichtig, the_status_projection_rejects_another_bound_status, a_wrong_bound_deadline_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
