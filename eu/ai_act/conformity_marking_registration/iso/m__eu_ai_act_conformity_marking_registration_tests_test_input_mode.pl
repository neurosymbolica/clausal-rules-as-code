% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_conformity_marking_registration_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_conformity_marking_registration_conformity_marking_registration, [conformity_marking_registration_status/2, conformity_marking_registration_status_values/1, conformity_assessment_procedure/4, ce_marking_status/5, registration_status/5, declaration_keeping_status/4, listed_items/3]).
:- use_module(m__eu_ai_act_conformity_marking_registration_fixtures, [conformity_marking_registration_profile_for/2]).
:- use_module(m__eu_ai_act_conformity_marking_registration_kernel, [conformity_marking_registration_input_problems/2]).

subject_status(Subject, Status) :-
    conformity_marking_registration_profile_for(Subject, Request),
    conformity_marking_registration_status(Request, Status).

test(bound_internal_control) :-
    subject_status(annex_iii_day_itself, internal_control_under_annex_vi).
test(bound_annex_vii_procedure) :-
    subject_status(point_one_standards_not_in_full, notified_body_procedure_under_annex_vii).
test(bound_option_without_a_third_party) :-
    subject_status(section_a_option_standards_in_full, procedure_of_the_union_harmonisation_legislation_with_the_option_without_a_third_party).
test(bound_market_surveillance_authority) :-
    subject_status(law_enforcement_market_surveillance_authority, market_surveillance_authority_acts_as_notified_body).
test(bound_new_assessment_required) :-
    subject_status(substantial_modification_made, new_conformity_assessment_required).
test(bound_single_declaration) :-
    subject_status(single_declaration, single_declaration_for_all_applicable_union_law).
test(bound_keeping_period_ended) :-
    subject_status(keeping_leap_day_day_after, keeping_period_ended).
test(bound_marking_element_required) :-
    subject_status(digital_marking_required, marking_element_required).
test(bound_national_registration) :-
    subject_status(registration_point_two_provider, registration_at_national_level).
test(bound_deployer_secure_section) :-
    subject_status(deployer_public_point_six, registration_in_the_secure_non_public_section_of_the_eu_database).
test(bound_missing_key) :-
    subject_status(missing_annex_iii_point, indeterminate([annex_iii_point])).
test(bound_contract_answer_with_citations) :-
    conformity_marking_registration_profile_for(registration_point_two_provider, registration_status(Profile, provider, AssessmentDate)),
    registration_status(Profile, provider, AssessmentDate, registration_at_national_level, [cite(eu_reg_2024_1689_art_49_1), cite(eu_reg_2024_1689_art_49_5)]).
test(an_unbound_profile_is_not_an_attribute_list) :-
    conformity_marking_registration_input_problems(_, [wrong_type(profile)]).
test(a_partial_list_is_not_an_attribute_list) :-
    conformity_marking_registration_input_problems([attribute(provided_digitally, true)|_], [wrong_type(profile)]).
test(a_list_with_a_pair_is_not_an_attribute_list) :-
    conformity_marking_registration_input_problems([attribute(provided_digitally, true), provided_digitally - true], [wrong_type(profile)]).
test(a_list_with_an_unbound_element_is_not_an_attribute_list) :-
    conformity_marking_registration_input_problems([_], [wrong_type(profile)]).
test(an_atom_is_not_an_attribute_list) :-
    conformity_marking_registration_input_problems(banana, [wrong_type(profile)]).
test(an_unbound_value_is_a_wrong_type) :-
    conformity_marking_registration_input_problems([attribute(provided_digitally, _)], [wrong_type(provided_digitally)]).
test(a_number_key_is_an_unknown_key) :-
    conformity_marking_registration_input_problems([attribute(42, true)], [unknown_key(42)]).
test(an_unbound_key_is_named_as_given) :-
    conformity_marking_registration_input_problems([attribute(UnboundKey, true)], Problems),
    Problems = [unknown_key(NamedKey)],
    NamedKey == UnboundKey.
test(a_repeated_key_with_equal_values_is_a_duplicate) :-
    conformity_marking_registration_input_problems([attribute(provided_digitally, true), attribute(provided_digitally, true)], [duplicate_key(provided_digitally)]).
test(a_duplicate_is_never_also_a_wrong_type) :-
    conformity_marking_registration_input_problems([attribute(provided_digitally, maybe), attribute(provided_digitally, perhaps)], [duplicate_key(provided_digitally)]).
test(a_repeated_unknown_key_is_named_once) :-
    conformity_marking_registration_input_problems([attribute(colour, red), attribute(colour, blue)], [unknown_key(colour)]).
test(problems_come_in_contract_order_then_unknown_keys) :-
    conformity_marking_registration_input_problems([attribute(colour, red), attribute(provided_digitally, maybe), attribute(annex_iii_point, annex_iii_point_9)], [wrong_type(annex_iii_point), wrong_type(provided_digitally), unknown_key(colour)]).
test(a_judgement_may_be_unsure) :-
    conformity_marking_registration_input_problems([attribute(substantial_modification, unsure)], []).
test(a_crisp_key_may_not_be_unsure) :-
    conformity_marking_registration_input_problems([attribute(provided_digitally, unsure)], [wrong_type(provided_digitally)]).
test(an_absent_key_is_not_a_problem) :-
    conformity_marking_registration_input_problems([], []).
test(profile_problems_come_before_the_date_problem) :-
    conformity_assessment_procedure(banana, tomorrow, input_problems([wrong_type(profile), wrong_type(assessment_date)]), []).
test(a_year_outside_the_calendar_is_a_wrong_date) :-
    conformity_assessment_procedure([], date(10000, 1, 1), input_problems([wrong_type(assessment_date)]), []).
test(a_thirteenth_month_is_a_wrong_date) :-
    conformity_assessment_procedure([], date(2029, 13, 1), input_problems([wrong_type(assessment_date)]), []).
test(a_leap_day_in_a_common_year_is_a_wrong_date) :-
    conformity_assessment_procedure([], date(2029, 2, 29), input_problems([wrong_type(assessment_date)]), []).
test(an_unbound_date_is_a_wrong_date) :-
    conformity_assessment_procedure([], _, input_problems([wrong_type(assessment_date)]), []).
test(the_element_problem_follows_the_profile_problems) :-
    ce_marking_status([attribute(colour, red)], banner, date(2029, 1, 1), input_problems([unknown_key(colour), wrong_type(element)]), []).
test(the_element_problem_precedes_the_date_problem) :-
    ce_marking_status([], banner, nonsense, input_problems([wrong_type(element), wrong_type(assessment_date)]), []).
test(the_registrant_problem_precedes_the_date_problem) :-
    registration_status([], importer, date(2029, 13, 1), input_problems([wrong_type(registrant), wrong_type(assessment_date)]), []).
test(an_unbound_registrant_is_a_wrong_registrant) :-
    registration_status([], _, date(2029, 1, 1), input_problems([wrong_type(registrant)]), []).
test(an_unbound_item_list_is_a_wrong_item_list) :-
    listed_items(_, input_problems([wrong_type(item_list)]), []).
test(both_keeping_dates_wrong) :-
    declaration_keeping_status(yesterday, date(2029, 2, 30), input_problems([wrong_type(placing_date), wrong_type(assessment_date)]), []).
test(a_wrong_placing_date_alone) :-
    declaration_keeping_status(date(2028, 2, 30), date(2029, 1, 1), input_problems([wrong_type(placing_date)]), []).
test(an_assessment_on_the_placing_day_is_no_problem) :-
    declaration_keeping_status(date(2028, 2, 29), date(2028, 2, 29), declaration_to_be_kept, [cite(eu_reg_2024_1689_art_47_1)]).
test(an_assessment_the_day_before_placing_is_a_problem) :-
    declaration_keeping_status(date(2028, 2, 29), date(2028, 2, 28), input_problems([wrong_type(assessment_date)]), []).

test(every_other_bound_status_is_rejected, fail) :-
    conformity_marking_registration_profile_for(registration_point_two_provider, Request),
    conformity_marking_registration_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, registration_at_national_level),
    conformity_marking_registration_status(Request, Other).

cp_test_names([bound_internal_control, bound_annex_vii_procedure, bound_option_without_a_third_party, bound_market_surveillance_authority, bound_new_assessment_required, bound_single_declaration, bound_keeping_period_ended, bound_marking_element_required, bound_national_registration, bound_deployer_secure_section, bound_missing_key, bound_contract_answer_with_citations, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, a_list_with_a_pair_is_not_an_attribute_list, a_list_with_an_unbound_element_is_not_an_attribute_list, an_atom_is_not_an_attribute_list, an_unbound_value_is_a_wrong_type, a_number_key_is_an_unknown_key, an_unbound_key_is_named_as_given, a_repeated_key_with_equal_values_is_a_duplicate, a_duplicate_is_never_also_a_wrong_type, a_repeated_unknown_key_is_named_once, problems_come_in_contract_order_then_unknown_keys, a_judgement_may_be_unsure, a_crisp_key_may_not_be_unsure, an_absent_key_is_not_a_problem, profile_problems_come_before_the_date_problem, a_year_outside_the_calendar_is_a_wrong_date, a_thirteenth_month_is_a_wrong_date, a_leap_day_in_a_common_year_is_a_wrong_date, an_unbound_date_is_a_wrong_date, the_element_problem_follows_the_profile_problems, the_element_problem_precedes_the_date_problem, the_registrant_problem_precedes_the_date_problem, an_unbound_registrant_is_a_wrong_registrant, an_unbound_item_list_is_a_wrong_item_list, both_keeping_dates_wrong, a_wrong_placing_date_alone, an_assessment_on_the_placing_day_is_no_problem, an_assessment_the_day_before_placing_is_a_problem]).
cp_test_fail_names([every_other_bound_status_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
