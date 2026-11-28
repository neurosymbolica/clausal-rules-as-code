% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_oversight_information_and_investigations_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_oversight_information_and_investigations_kernel, [dora_oversight_information_and_investigations_input_problems/2]).
:- use_module(m__eu_dora_oversight_information_and_investigations_citations, [citation/2, implements/1]).

test(an_empty_profile_is_well_formed) :-
    dora_oversight_information_and_investigations_input_problems([], []).
test(the_input_check_gives_exactly_one_answer) :-
    findall(Problems, dora_oversight_information_and_investigations_input_problems([attribute(provider_designated_as_critical, true)], Problems), Answers),
    Answers == [[]].
test(a_full_powers_profile_is_well_formed) :-
    dora_oversight_information_and_investigations_input_problems([attribute(provider_designated_as_critical, true), attribute(oversight_activity, inspection), attribute(exercise_location, third_country), attribute(oversight_objectives_not_attainable_in_union, true), attribute(third_country_premises_serve_union_financial_entities, true), attribute(lead_overseer_deems_third_country_inspection_necessary, true), attribute(third_country_inspection_directly_related_to_union_services, true), attribute(provider_consents_to_third_country_inspection, true), attribute(third_country_authority_notified_and_not_objecting, true)], []).
test(a_full_dates_profile_is_well_formed) :-
    dora_oversight_information_and_investigations_input_problems([attribute(information_time_limit_last_day, date(2026, 3, 31)), attribute(information_supply, complete), attribute(information_supplied_on, date(2026, 3, 31)), attribute(investigation_or_inspection_completed_on, date(2025, 11, 30)), attribute(assessment_date, date(2026, 2, 28))], []).
test(a_wrong_enumeration_value_is_wrong_type) :-
    dora_oversight_information_and_investigations_input_problems([attribute(exercise_location, mars)], [wrong_type(exercise_location)]).
test(an_unknown_key_is_named) :-
    dora_oversight_information_and_investigations_input_problems([attribute(colour, red)], [unknown_key(colour)]).
test(a_term_that_is_not_a_list_is_not_a_profile) :-
    dora_oversight_information_and_investigations_input_problems(profile, [wrong_type(profile)]).
test(the_powers_term_carries_its_list) :-
    Result = powers([conduct_on_site_inspections, conduct_off_site_inspections, enter_business_premises]),
    Result = powers(Powers),
    Powers == [conduct_on_site_inspections, conduct_off_site_inspections, enter_business_premises].
test(the_content_lacking_term_carries_its_elements) :-
    Result = content_lacking([state_purpose, set_time_limit]),
    Result = content_lacking(Elements),
    Elements == [state_purpose, set_time_limit].
test(the_required_term_carries_its_duties) :-
    Result = required([supply_requested_information]),
    Result = required(Duties),
    Duties == [supply_requested_information].
test(the_lead_overseer_duties_term_carries_its_duties) :-
    Result = lead_overseer_duties([communicate_recommendations_immediately]),
    Result = lead_overseer_duties(Duties),
    Duties == [communicate_recommendations_immediately].
test(the_time_limit_running_term_carries_a_date) :-
    Result = time_limit_running(date(2026, 3, 31)),
    Result = time_limit_running(date(Year, Month, DayNumber)),
    Year == 2026,
    Month == 3,
    DayNumber == 31.
test(the_recommendation_period_terms_carry_a_date) :-
    Running = recommendation_period_running(date(2026, 2, 28)),
    Running = recommendation_period_running(LastDay),
    LastDay == date(2026, 2, 28),
    Ended = recommendation_period_ended(LastDay),
    Ended = recommendation_period_ended(EndedLastDay),
    EndedLastDay == date(2026, 2, 28),
    NotStarted = recommendation_period_not_started(LastDay),
    NotStarted = recommendation_period_not_started(NotStartedLastDay),
    NotStartedLastDay == date(2026, 2, 28).
test(the_status_compounds_carry_their_lists) :-
    Missing = indeterminate([provider_designated_as_critical]),
    Missing = indeterminate([MissingKey]),
    MissingKey == provider_designated_as_critical,
    Rejected = input_problems([duplicate_key(oversight_act), wrong_type(assessment_date), unknown_key(colour)]),
    Rejected = input_problems(Problems),
    Problems == [duplicate_key(oversight_act), wrong_type(assessment_date), unknown_key(colour)].
test(the_final_answer_atoms_are_distinct) :-
    dif(not_designated_as_critical, third_country_powers_not_available),
    dif(content_complete, no_duty_under_articles_37_to_39),
    dif(information_supplied_within_time_limit, information_incomplete),
    dif(information_incomplete, information_not_supplied_within_time_limit),
    dif(information_supplied_within_time_limit, information_not_supplied_within_time_limit),
    dif(no_lead_overseer_duty_to_provider, no_duty_under_articles_37_to_39).
test(the_eight_final_answer_atoms_are_eight) :-
    Atoms = [not_designated_as_critical, third_country_powers_not_available, content_complete, no_duty_under_articles_37_to_39, information_supplied_within_time_limit, information_incomplete, information_not_supplied_within_time_limit, no_lead_overseer_duty_to_provider],
    sort(Atoms, Sorted),
    length(Sorted, Count),
    Count == 8.
test(the_eleven_power_atoms_are_eleven) :-
    Atoms = [request_information_by_simple_request, require_information_by_decision, examine_records, take_certified_copies_or_extracts, summon_representatives_for_explanations, interview_consenting_persons, request_telephone_and_data_traffic_records, conduct_on_site_inspections, conduct_off_site_inspections, enter_business_premises, seal_premises_books_or_records],
    sort(Atoms, Sorted),
    length(Sorted, Count),
    Count == 11.
test(the_recommendation_period_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_40_3, Record),
    member(label - Label, Record),
    atom(Label).
test(the_third_country_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_36_1, _Record).
test(the_time_limit_citations_are_recorded) :-
    citation(eu_reg_2022_2554_art_37_3_d, _DecisionRecord),
    citation(eu_reg_2022_2554_art_37_3_e, _PenaltyRecord).
test(a_recorded_key_implements) :-
    implements(eu_reg_2022_2554_art_39_5).

test(a_problem_profile_is_not_well_formed, fail) :-
    dora_oversight_information_and_investigations_input_problems([attribute(exercise_location, mars)], []).
test(an_indeterminate_compound_is_not_the_bare_atom, fail) :-
    indeterminate([assessment_date]) == indeterminate.
test(an_article_35_key_is_not_recorded, fail) :-
    citation(eu_reg_2022_2554_art_35_1, _Record).

cp_test_names([an_empty_profile_is_well_formed, the_input_check_gives_exactly_one_answer, a_full_powers_profile_is_well_formed, a_full_dates_profile_is_well_formed, a_wrong_enumeration_value_is_wrong_type, an_unknown_key_is_named, a_term_that_is_not_a_list_is_not_a_profile, the_powers_term_carries_its_list, the_content_lacking_term_carries_its_elements, the_required_term_carries_its_duties, the_lead_overseer_duties_term_carries_its_duties, the_time_limit_running_term_carries_a_date, the_recommendation_period_terms_carry_a_date, the_status_compounds_carry_their_lists, the_final_answer_atoms_are_distinct, the_eight_final_answer_atoms_are_eight, the_eleven_power_atoms_are_eleven, the_recommendation_period_citation_is_recorded, the_third_country_citation_is_recorded, the_time_limit_citations_are_recorded, a_recorded_key_implements]).
cp_test_fail_names([a_problem_profile_is_not_well_formed, an_indeterminate_compound_is_not_the_bare_atom, an_article_35_key_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
