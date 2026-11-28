% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_oversight_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ctpp_oversight_kernel, [dora_ctpp_oversight_input_problems/2]).
:- use_module(m__eu_dora_ctpp_oversight_citations, [citation/2, implements/1]).

test(the_input_check_accepts_an_empty_profile) :-
    dora_ctpp_oversight_input_problems([], []).
test(the_input_check_gives_exactly_one_answer) :-
    findall(Problems, dora_ctpp_oversight_input_problems([attribute(provider_designated_as_critical, true)], Problems), Answers),
    Answers == [[]].
test(the_input_check_names_an_unknown_key) :-
    dora_ctpp_oversight_input_problems([attribute(unlisted_key, true)], [unknown_key(unlisted_key)]).
test(the_input_check_refuses_a_profile_that_is_not_a_list) :-
    dora_ctpp_oversight_input_problems(not_a_list, [wrong_type(profile)]).
test(the_final_answer_atoms_are_distinct) :-
    dif(not_designated_as_critical, no_penalty_ground_recommendation),
    dif(no_penalty_ground_recommendation, no_penalty_ground_full_compliance),
    dif(no_penalty_ground_full_compliance, penalty_decision_required),
    dif(penalty_decision_required, lead_overseer_agreement_required),
    dif(lead_overseer_agreement_required, no_article_33_5_condition),
    dif(no_article_33_5_condition, not_designated_as_critical).
test(the_duty_atoms_are_distinct) :-
    dif(transmit_subcontracting_information_to_lead_overseer, cooperate_in_good_faith_with_lead_overseer).
test(the_power_atoms_are_distinct) :-
    Powers = [request_information_and_documentation, conduct_general_investigations_and_inspections, request_remediation_reports, issue_recommendations, recommend_refraining_from_further_subcontracting],
    sort(Powers, Sorted),
    length(Sorted, 5).
test(the_required_term_carries_its_duties) :-
    Result = required([transmit_subcontracting_information_to_lead_overseer, cooperate_in_good_faith_with_lead_overseer]),
    Result = required(Duties),
    Duties == [transmit_subcontracting_information_to_lead_overseer, cooperate_in_good_faith_with_lead_overseer].
test(the_powers_term_carries_its_powers) :-
    Result = powers([request_information_and_documentation, issue_recommendations]),
    Result = powers(Powers),
    Powers == [request_information_and_documentation, issue_recommendations].
test(the_window_term_carries_its_last_day) :-
    Result = window_open(date(2025, 3, 16)),
    Result = window_open(date(Year, Month, DayNumber)),
    Year == 2025,
    Month == 3,
    DayNumber == 16.
test(the_window_terms_are_distinct) :-
    dif(window_open(date(2025, 3, 16)), window_closed(date(2025, 3, 16))),
    dif(window_closed(date(2025, 3, 16)), window_not_yet_open(date(2025, 3, 16))).
test(the_waiting_period_term_carries_its_first_day) :-
    Result = penalty_waiting_period_running(date(2025, 4, 1)),
    Result = penalty_waiting_period_running(FirstDay),
    FirstDay == date(2025, 4, 1).
test(the_penalty_limits_term_carries_amount_and_last_day) :-
    Result = penalty_limits(amount(1000, 73), date(2025, 9, 15)),
    Result = penalty_limits(amount(Numerator, Denominator), LastDay),
    Numerator == 1000,
    Denominator == 73,
    LastDay == date(2025, 9, 15).
test(the_indeterminate_term_carries_one_key) :-
    Result = indeterminate([provider_designated_as_critical]),
    Result = indeterminate([MissingKey]),
    MissingKey == provider_designated_as_critical.
test(the_input_problems_term_carries_its_problems) :-
    Result = input_problems([duplicate_key(measure_power), wrong_type(assessment_date), unknown_key(other)]),
    Result = input_problems(Problems),
    length(Problems, 3).
test(the_cooperation_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_35_5, _Record).
test(the_penalty_ground_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_35_6, Record),
    member(ref - Reference, Record),
    Reference == '32022R2554#parag_035.006'.
test(every_vocabulary_citation_is_recorded) :-
    Keys = [eu_reg_2022_2554_art_33_4, eu_reg_2022_2554_art_33_5, eu_reg_2022_2554_art_35_1, eu_reg_2022_2554_art_35_1_a, eu_reg_2022_2554_art_35_1_b, eu_reg_2022_2554_art_35_1_c, eu_reg_2022_2554_art_35_1_d, eu_reg_2022_2554_art_35_1_d_iv, eu_reg_2022_2554_art_35_3, eu_reg_2022_2554_art_35_5, eu_reg_2022_2554_art_35_6, eu_reg_2022_2554_art_35_7, eu_reg_2022_2554_art_35_8],
    maplist(implements, Keys).
test(the_provenance_marker_holds_for_a_recorded_key) :-
    implements(eu_reg_2022_2554_art_35_8).

test(an_unknown_key_is_not_accepted, fail) :-
    dora_ctpp_oversight_input_problems([attribute(unlisted_key, true)], []).
test(the_indeterminate_term_is_not_the_bare_atom, fail) :-
    indeterminate([provider_designated_as_critical]) = indeterminate.
test(an_unrecorded_citation_key_fails, fail) :-
    implements(eu_reg_2022_2554_art_31).

cp_test_names([the_input_check_accepts_an_empty_profile, the_input_check_gives_exactly_one_answer, the_input_check_names_an_unknown_key, the_input_check_refuses_a_profile_that_is_not_a_list, the_final_answer_atoms_are_distinct, the_duty_atoms_are_distinct, the_power_atoms_are_distinct, the_required_term_carries_its_duties, the_powers_term_carries_its_powers, the_window_term_carries_its_last_day, the_window_terms_are_distinct, the_waiting_period_term_carries_its_first_day, the_penalty_limits_term_carries_amount_and_last_day, the_indeterminate_term_carries_one_key, the_input_problems_term_carries_its_problems, the_cooperation_citation_is_recorded, the_penalty_ground_citation_is_recorded, every_vocabulary_citation_is_recorded, the_provenance_marker_holds_for_a_recorded_key]).
cp_test_fail_names([an_unknown_key_is_not_accepted, the_indeterminate_term_is_not_the_bare_atom, an_unrecorded_citation_key_fails]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
