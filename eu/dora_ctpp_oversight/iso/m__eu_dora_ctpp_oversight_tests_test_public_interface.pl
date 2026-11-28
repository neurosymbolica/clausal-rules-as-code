% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_oversight_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__eu_dora_ctpp_oversight_dora_ctpp_oversight, [ctpp_oversight_duties_required/3, ctpp_lead_overseer_powers/3, ctpp_response_window_status/3, ctpp_periodic_penalty_payment_status/3, ctpp_periodic_penalty_payment_limits/3, ctpp_competent_authority_measure_condition/3, decide_dora_ctpp_oversight/2, dora_ctpp_oversight_status/2, dora_ctpp_oversight_checklist/2, dora_ctpp_oversight_decision_resolvable/1, dora_ctpp_oversight_status_values/1]).
:- use_module(m__eu_dora_ctpp_oversight_kernel, [dora_ctpp_oversight_input_problems/2]).
:- use_module(m__eu_dora_ctpp_oversight_queries, [dora_ctpp_oversight_what_if/4]).
:- use_module(m__eu_dora_ctpp_oversight_fixtures, [dora_ctpp_oversight_subject/1, dora_ctpp_oversight_profile_for/2, dora_ctpp_oversight_assess/2]).

query_answer(duties, Profile, Result, Citations) :-
    ctpp_oversight_duties_required(Profile, Result, Citations).
query_answer(powers, Profile, Result, Citations) :-
    ctpp_lead_overseer_powers(Profile, Result, Citations).
query_answer(window, Profile, Result, Citations) :-
    ctpp_response_window_status(Profile, Result, Citations).
query_answer(penalty_status, Profile, Result, Citations) :-
    ctpp_periodic_penalty_payment_status(Profile, Result, Citations).
query_answer(penalty_limits, Profile, Result, Citations) :-
    ctpp_periodic_penalty_payment_limits(Profile, Result, Citations).
query_answer(measure_condition, Profile, Result, Citations) :-
    ctpp_competent_authority_measure_condition(Profile, Result, Citations).

query_names([duties, powers, window, penalty_status, penalty_limits, measure_condition]).

citation_vocabulary([eu_reg_2022_2554_art_33_4, eu_reg_2022_2554_art_33_5, eu_reg_2022_2554_art_35_1, eu_reg_2022_2554_art_35_1_a, eu_reg_2022_2554_art_35_1_b, eu_reg_2022_2554_art_35_1_c, eu_reg_2022_2554_art_35_1_d, eu_reg_2022_2554_art_35_1_d_iv, eu_reg_2022_2554_art_35_3, eu_reg_2022_2554_art_35_5, eu_reg_2022_2554_art_35_6, eu_reg_2022_2554_art_35_7, eu_reg_2022_2554_art_35_8]).

expected_status(designated_planning_subcontracting, required).
expected_status(designated_not_planning_subcontracting, required).
expected_status(not_designated, not_applicable).
expected_status(designation_unstated, indeterminate).
expected_status(powers_one_point_four_fact_false, required).
expected_status(oversight_plan_window_last_day, required).
expected_status(oversight_plan_window_day_after, required).
expected_status(oversight_plan_window_day_before_start, required).
expected_status(recommendation_window_last_day, required).
expected_status(recommendation_window_day_after, required).
expected_status(penalty_first_day, required).
expected_status(penalty_day_before_first_day, required).
expected_status(penalty_recommendation_measure, required).
expected_status(penalty_full_compliance, required).
expected_status(limits_august_month_end, required).
expected_status(limits_leap_february, required).
expected_status(limits_zero_turnover, required).
expected_status(limits_days_unstated, required).
expected_status(input_problems_profile, input_problems).
expected_status(input_corrected_profile, required).

expected_answer(designated_planning_subcontracting, duties, required([transmit_subcontracting_information_to_lead_overseer, cooperate_in_good_faith_with_lead_overseer]), [cite(eu_reg_2022_2554_art_35_1_d), cite(eu_reg_2022_2554_art_35_5)]).
expected_answer(designated_planning_subcontracting, powers, powers([request_information_and_documentation, conduct_general_investigations_and_inspections, request_remediation_reports, issue_recommendations, recommend_refraining_from_further_subcontracting]), [cite(eu_reg_2022_2554_art_35_1), cite(eu_reg_2022_2554_art_35_1_a), cite(eu_reg_2022_2554_art_35_1_b), cite(eu_reg_2022_2554_art_35_1_c), cite(eu_reg_2022_2554_art_35_1_d), cite(eu_reg_2022_2554_art_35_1_d_iv)]).
expected_answer(designated_planning_subcontracting, measure_condition, lead_overseer_agreement_required, [cite(eu_reg_2022_2554_art_33_5)]).
expected_answer(designated_planning_subcontracting, window, indeterminate([response_window]), []).
expected_answer(designated_planning_subcontracting, penalty_status, indeterminate([measure_power]), []).
expected_answer(designated_planning_subcontracting, penalty_limits, indeterminate([penalty_decision_notified_on]), []).
expected_answer(designated_not_planning_subcontracting, duties, required([cooperate_in_good_faith_with_lead_overseer]), [cite(eu_reg_2022_2554_art_35_5)]).
expected_answer(designated_not_planning_subcontracting, powers, powers([request_information_and_documentation, conduct_general_investigations_and_inspections, issue_recommendations]), [cite(eu_reg_2022_2554_art_35_1), cite(eu_reg_2022_2554_art_35_1_a), cite(eu_reg_2022_2554_art_35_1_b), cite(eu_reg_2022_2554_art_35_1_d)]).
expected_answer(designated_not_planning_subcontracting, measure_condition, no_article_33_5_condition, [cite(eu_reg_2022_2554_art_33_5)]).
expected_answer(not_designated, duties, not_designated_as_critical, [cite(eu_reg_2022_2554_art_35_5)]).
expected_answer(not_designated, powers, not_designated_as_critical, [cite(eu_reg_2022_2554_art_35_1)]).
expected_answer(not_designated, window, not_designated_as_critical, [cite(eu_reg_2022_2554_art_33_4), cite(eu_reg_2022_2554_art_35_3)]).
expected_answer(not_designated, penalty_status, not_designated_as_critical, [cite(eu_reg_2022_2554_art_35_6)]).
expected_answer(not_designated, penalty_limits, not_designated_as_critical, [cite(eu_reg_2022_2554_art_35_7), cite(eu_reg_2022_2554_art_35_8)]).
expected_answer(not_designated, measure_condition, not_designated_as_critical, [cite(eu_reg_2022_2554_art_33_5)]).
expected_answer(designation_unstated, duties, indeterminate([provider_designated_as_critical]), []).
expected_answer(designation_unstated, powers, indeterminate([provider_designated_as_critical]), []).
expected_answer(designation_unstated, window, indeterminate([provider_designated_as_critical]), []).
expected_answer(designation_unstated, penalty_status, indeterminate([provider_designated_as_critical]), []).
expected_answer(designation_unstated, penalty_limits, indeterminate([provider_designated_as_critical]), []).
expected_answer(designation_unstated, measure_condition, indeterminate([provider_designated_as_critical]), []).
expected_answer(powers_one_point_four_fact_false, powers, powers([request_information_and_documentation, conduct_general_investigations_and_inspections, request_remediation_reports, issue_recommendations]), [cite(eu_reg_2022_2554_art_35_1), cite(eu_reg_2022_2554_art_35_1_a), cite(eu_reg_2022_2554_art_35_1_b), cite(eu_reg_2022_2554_art_35_1_c), cite(eu_reg_2022_2554_art_35_1_d)]).
expected_answer(powers_one_point_four_fact_false, duties, required([transmit_subcontracting_information_to_lead_overseer, cooperate_in_good_faith_with_lead_overseer]), [cite(eu_reg_2022_2554_art_35_1_d), cite(eu_reg_2022_2554_art_35_5)]).
expected_answer(oversight_plan_window_last_day, window, window_open(date(2025, 3, 25)), [cite(eu_reg_2022_2554_art_33_4)]).
expected_answer(oversight_plan_window_day_after, window, window_closed(date(2025, 3, 25)), [cite(eu_reg_2022_2554_art_33_4)]).
expected_answer(oversight_plan_window_day_before_start, window, window_not_yet_open(date(2025, 3, 25)), [cite(eu_reg_2022_2554_art_33_4)]).
expected_answer(recommendation_window_last_day, window, window_open(date(2025, 2, 14)), [cite(eu_reg_2022_2554_art_35_3)]).
expected_answer(recommendation_window_day_after, window, window_closed(date(2025, 2, 14)), [cite(eu_reg_2022_2554_art_35_3)]).
expected_answer(penalty_first_day, penalty_status, penalty_decision_required, [cite(eu_reg_2022_2554_art_35_6)]).
expected_answer(penalty_day_before_first_day, penalty_status, penalty_waiting_period_running(date(2025, 2, 1)), [cite(eu_reg_2022_2554_art_35_6)]).
expected_answer(penalty_recommendation_measure, penalty_status, no_penalty_ground_recommendation, [cite(eu_reg_2022_2554_art_35_6)]).
expected_answer(penalty_full_compliance, penalty_status, no_penalty_ground_full_compliance, [cite(eu_reg_2022_2554_art_35_6)]).
expected_answer(limits_august_month_end, penalty_limits, penalty_limits(amount(5, 183), date(2026, 2, 28)), [cite(eu_reg_2022_2554_art_35_7), cite(eu_reg_2022_2554_art_35_8)]).
expected_answer(limits_leap_february, penalty_limits, penalty_limits(amount(1000, 1), date(2028, 2, 29)), [cite(eu_reg_2022_2554_art_35_7), cite(eu_reg_2022_2554_art_35_8)]).
expected_answer(limits_zero_turnover, penalty_limits, penalty_limits(amount(0, 1), date(2025, 7, 15)), [cite(eu_reg_2022_2554_art_35_7), cite(eu_reg_2022_2554_art_35_8)]).
expected_answer(limits_days_unstated, penalty_limits, indeterminate([preceding_business_year_length_in_days]), []).
expected_answer(input_problems_profile, duties, input_problems([duplicate_key(oversight_activities_completed), wrong_type(penalty_decision_notified_on), wrong_type(preceding_business_year_length_in_days), unknown_key(foreign_key_not_in_contract)]), []).
expected_answer(input_problems_profile, penalty_limits, input_problems([duplicate_key(oversight_activities_completed), wrong_type(penalty_decision_notified_on), wrong_type(preceding_business_year_length_in_days), unknown_key(foreign_key_not_in_contract)]), []).
expected_answer(input_corrected_profile, penalty_limits, indeterminate([preceding_business_year_worldwide_turnover]), []).
expected_answer(input_corrected_profile, duties, required([cooperate_in_good_faith_with_lead_overseer]), [cite(eu_reg_2022_2554_art_35_5)]).

subject_has_expected_status(Subject) :-
    expected_status(Subject, Expected),
    findall(Status, dora_ctpp_oversight_assess(Subject, dora_ctpp_oversight_verdict(Status, _)), Statuses),
    Statuses == [Expected].

expected_answer_holds(Subject - Query - Result - Citations) :-
    dora_ctpp_oversight_profile_for(Subject, Profile),
    findall(Answer - AnswerCitations, query_answer(Query, Profile, Answer, AnswerCitations), Answers),
    Answers == [Result - Citations].

subject_queries_deterministic(Names, Subject) :-
    dora_ctpp_oversight_profile_for(Subject, Profile),
    maplist(query_deterministic(Profile), Names).

query_deterministic(Profile, Name) :-
    findall(Result - Citations, query_answer(Name, Profile, Result, Citations), Answers),
    length(Answers, 1).

subject_citations_in_vocabulary(Names, Subject) :-
    dora_ctpp_oversight_profile_for(Subject, Profile),
    maplist(query_citations_in_vocabulary(Profile), Names).

query_citations_in_vocabulary(Profile, Name) :-
    query_answer(Name, Profile, _, Citations),
    maplist(citation_in_vocabulary, Citations).

citation_in_vocabulary(cite(CitationKey)) :-
    citation_vocabulary(Vocabulary),
    member(CitationKey, Vocabulary).

item_carries_citation(item(_, _, cite(_))).

subject_checklist_cited(Subject) :-
    dora_ctpp_oversight_profile_for(Subject, Profile),
    dora_ctpp_oversight_checklist(Profile, Items),
    Items = [_|_],
    maplist(item_carries_citation, Items).

subject_expected_status_in_vocabulary(Subject) :-
    expected_status(Subject, Status),
    dora_ctpp_oversight_status_values(StatusValues),
    member(Status, StatusValues).

test(every_subject_resolves_to_its_expected_status) :-
    findall(Subject, dora_ctpp_oversight_subject(Subject), Subjects),
    length(Subjects, 20),
    maplist(subject_has_expected_status, Subjects).
test(every_expected_status_is_in_the_status_vocabulary) :-
    findall(Subject, dora_ctpp_oversight_subject(Subject), Subjects),
    maplist(subject_expected_status_in_vocabulary, Subjects).
test(every_expected_answer_holds_exactly_once) :-
    findall(Subject - Query - Result - Citations, expected_answer(Subject, Query, Result, Citations), Rows),
    Rows = [_|_],
    maplist(expected_answer_holds, Rows).
test(every_query_yields_one_answer_for_every_subject) :-
    findall(Subject, dora_ctpp_oversight_subject(Subject), Subjects),
    query_names(Names),
    maplist(subject_queries_deterministic(Names), Subjects).
test(every_citation_returned_is_in_the_vocabulary) :-
    findall(Subject, dora_ctpp_oversight_subject(Subject), Subjects),
    query_names(Names),
    maplist(subject_citations_in_vocabulary(Names), Subjects).
test(every_checklist_is_non_empty_and_cited) :-
    findall(Subject, dora_ctpp_oversight_subject(Subject), Subjects),
    maplist(subject_checklist_cited, Subjects).
test(designated_subject_is_required) :-
    dora_ctpp_oversight_assess(designated_not_planning_subcontracting, dora_ctpp_oversight_verdict(required, [cite(eu_reg_2022_2554_art_35_5)])).
test(not_designated_subject_is_not_applicable) :-
    dora_ctpp_oversight_assess(not_designated, dora_ctpp_oversight_verdict(not_applicable, [cite(eu_reg_2022_2554_art_35_5)])).
test(designation_unstated_is_indeterminate) :-
    dora_ctpp_oversight_profile_for(designation_unstated, Profile),
    dora_ctpp_oversight_status(Profile, indeterminate).
test(planning_lists_the_transmission_duty) :-
    dora_ctpp_oversight_profile_for(designated_planning_subcontracting, Profile),
    ctpp_oversight_duties_required(Profile, required([transmit_subcontracting_information_to_lead_overseer, cooperate_in_good_faith_with_lead_overseer]), _).
test(not_planning_lists_cooperation_only) :-
    dora_ctpp_oversight_profile_for(designated_not_planning_subcontracting, Profile),
    ctpp_oversight_duties_required(Profile, required([cooperate_in_good_faith_with_lead_overseer]), _).
test(all_point_four_facts_list_the_refraining_recommendation) :-
    dora_ctpp_oversight_profile_for(designated_planning_subcontracting, Profile),
    ctpp_lead_overseer_powers(Profile, powers(Powers), _),
    last(Powers, recommend_refraining_from_further_subcontracting).
test(one_false_fact_drops_the_refraining_recommendation) :-
    dora_ctpp_oversight_profile_for(powers_one_point_four_fact_false, Profile),
    ctpp_lead_overseer_powers(Profile, powers(Powers), _),
    last(Powers, issue_recommendations).
test(oversight_plan_window_open_on_last_day) :-
    dora_ctpp_oversight_profile_for(oversight_plan_window_last_day, Profile),
    ctpp_response_window_status(Profile, window_open(date(2025, 3, 25)), [cite(eu_reg_2022_2554_art_33_4)]).
test(oversight_plan_window_closed_day_after) :-
    dora_ctpp_oversight_profile_for(oversight_plan_window_day_after, Profile),
    ctpp_response_window_status(Profile, window_closed(date(2025, 3, 25)), _).
test(recommendation_window_open_on_last_day) :-
    dora_ctpp_oversight_profile_for(recommendation_window_last_day, Profile),
    ctpp_response_window_status(Profile, window_open(date(2025, 2, 14)), [cite(eu_reg_2022_2554_art_35_3)]).
test(penalty_required_on_first_day) :-
    dora_ctpp_oversight_profile_for(penalty_first_day, Profile),
    ctpp_periodic_penalty_payment_status(Profile, penalty_decision_required, [cite(eu_reg_2022_2554_art_35_6)]).
test(penalty_waiting_on_day_before_first_day) :-
    dora_ctpp_oversight_profile_for(penalty_day_before_first_day, Profile),
    ctpp_periodic_penalty_payment_status(Profile, penalty_waiting_period_running(date(2025, 2, 1)), _).
test(zero_turnover_needs_no_days) :-
    dora_ctpp_oversight_profile_for(limits_zero_turnover, Profile),
    ctpp_periodic_penalty_payment_limits(Profile, penalty_limits(amount(0, 1), date(2025, 7, 15)), _).
test(positive_turnover_without_days_is_indeterminate) :-
    dora_ctpp_oversight_profile_for(limits_days_unstated, Profile),
    ctpp_periodic_penalty_payment_limits(Profile, indeterminate([preceding_business_year_length_in_days]), []).
test(adopted_plan_requires_agreement) :-
    dora_ctpp_oversight_profile_for(designated_planning_subcontracting, Profile),
    ctpp_competent_authority_measure_condition(Profile, lead_overseer_agreement_required, [cite(eu_reg_2022_2554_art_33_5)]).
test(malformed_profile_lists_its_problems_in_order) :-
    dora_ctpp_oversight_profile_for(input_problems_profile, Profile),
    findall(Problems, dora_ctpp_oversight_input_problems(Profile, Problems), Answers),
    Answers == [[duplicate_key(oversight_activities_completed), wrong_type(penalty_decision_notified_on), wrong_type(preceding_business_year_length_in_days), unknown_key(foreign_key_not_in_contract)]].
test(corrected_profile_has_no_problem) :-
    dora_ctpp_oversight_profile_for(input_corrected_profile, Profile),
    dora_ctpp_oversight_input_problems(Profile, []).
test(an_unbound_key_is_named_as_given) :-
    dora_ctpp_oversight_input_problems([attribute(UnboundKey, 1)], Problems),
    Problems == [unknown_key(UnboundKey)].
test(two_distinct_unbound_keys_are_two_keys) :-
    dora_ctpp_oversight_input_problems([attribute(FirstKey, 1), attribute(SecondKey, 2)], Problems),
    Problems == [unknown_key(FirstKey), unknown_key(SecondKey)].
test(the_same_unbound_key_twice_is_one_key) :-
    dora_ctpp_oversight_input_problems([attribute(SameKey, 1), attribute(SameKey, 2)], Problems),
    Problems == [unknown_key(SameKey)].
test(an_integer_and_its_float_are_two_unknown_keys) :-
    dora_ctpp_oversight_input_problems([attribute(7, a), attribute(7.0, b)], Problems),
    Problems == [unknown_key(7), unknown_key(7.0)].
test(a_partial_list_is_not_an_attribute_list) :-
    dora_ctpp_oversight_input_problems([attribute(provider_designated_as_critical, true)|_], [wrong_type(profile)]).
test(a_non_attribute_element_is_not_an_attribute_list) :-
    dora_ctpp_oversight_input_problems([attribute(provider_designated_as_critical, true), designated], [wrong_type(profile)]).
test(unsure_is_wrong_type_for_a_crisp_key) :-
    ctpp_competent_authority_measure_condition([attribute(provider_designated_as_critical, unsure)], input_problems([wrong_type(provider_designated_as_critical)]), []).
test(a_float_turnover_is_wrong_type) :-
    ctpp_periodic_penalty_payment_limits([attribute(preceding_business_year_worldwide_turnover, 1.0)], input_problems([wrong_type(preceding_business_year_worldwide_turnover)]), []).
test(facade_verdict_carries_the_duty_citations) :-
    dora_ctpp_oversight_profile_for(designated_planning_subcontracting, Profile),
    findall(Verdict, decide_dora_ctpp_oversight(Profile, Verdict), Verdicts),
    Verdicts == [dora_ctpp_oversight_verdict(required, [cite(eu_reg_2022_2554_art_35_1_d), cite(eu_reg_2022_2554_art_35_5)])].
test(checklist_rows_for_a_planning_provider) :-
    dora_ctpp_oversight_profile_for(designated_planning_subcontracting, Profile),
    dora_ctpp_oversight_checklist(Profile, [item(designation, met, cite(eu_reg_2022_2554_art_35_5)), item(transmit_subcontracting_information_to_lead_overseer, met, cite(eu_reg_2022_2554_art_35_1_d)), item(cooperate_in_good_faith_with_lead_overseer, met, cite(eu_reg_2022_2554_art_35_5))]).
test(decision_resolvable_on_every_subject) :-
    findall(Subject, dora_ctpp_oversight_subject(Subject), Subjects),
    maplist(subject_resolvable, Subjects).
test(what_if_designation_flips_the_near_miss) :-
    dora_ctpp_oversight_profile_for(not_designated, Profile),
    dora_ctpp_oversight_what_if(Profile, provider_designated_as_critical, true, required).

test(not_designated_subject_is_not_required, fail) :-
    dora_ctpp_oversight_assess(not_designated, dora_ctpp_oversight_verdict(required, _)).
test(not_planning_lists_no_transmission_duty, fail) :-
    dora_ctpp_oversight_profile_for(designated_not_planning_subcontracting, Profile),
    ctpp_oversight_duties_required(Profile, required([transmit_subcontracting_information_to_lead_overseer|_]), _).
test(one_false_fact_never_lists_the_refraining_recommendation, fail) :-
    dora_ctpp_oversight_profile_for(powers_one_point_four_fact_false, Profile),
    ctpp_lead_overseer_powers(Profile, powers(Powers), _),
    member(recommend_refraining_from_further_subcontracting, Powers).
test(oversight_plan_window_day_after_is_not_open, fail) :-
    dora_ctpp_oversight_profile_for(oversight_plan_window_day_after, Profile),
    ctpp_response_window_status(Profile, window_open(_), _).
test(recommendation_window_day_after_is_not_open, fail) :-
    dora_ctpp_oversight_profile_for(recommendation_window_day_after, Profile),
    ctpp_response_window_status(Profile, window_open(_), _).
test(penalty_not_required_on_day_before_first_day, fail) :-
    dora_ctpp_oversight_profile_for(penalty_day_before_first_day, Profile),
    ctpp_periodic_penalty_payment_status(Profile, penalty_decision_required, _).
test(full_compliance_is_not_a_ground, fail) :-
    dora_ctpp_oversight_profile_for(penalty_full_compliance, Profile),
    ctpp_periodic_penalty_payment_status(Profile, penalty_decision_required, _).
test(positive_turnover_without_days_gives_no_limits, fail) :-
    dora_ctpp_oversight_profile_for(limits_days_unstated, Profile),
    ctpp_periodic_penalty_payment_limits(Profile, penalty_limits(_, _), _).
test(plan_not_adopted_requires_no_agreement, fail) :-
    dora_ctpp_oversight_profile_for(designated_not_planning_subcontracting, Profile),
    ctpp_competent_authority_measure_condition(Profile, lead_overseer_agreement_required, _).
test(malformed_profile_is_not_problem_free, fail) :-
    dora_ctpp_oversight_profile_for(input_problems_profile, Profile),
    dora_ctpp_oversight_input_problems(Profile, []).
test(what_if_designation_is_no_longer_not_applicable, fail) :-
    dora_ctpp_oversight_profile_for(not_designated, Profile),
    dora_ctpp_oversight_what_if(Profile, provider_designated_as_critical, true, not_applicable).

subject_resolvable(Subject) :-
    dora_ctpp_oversight_profile_for(Subject, Profile),
    dora_ctpp_oversight_decision_resolvable(Profile).

cp_test_names([every_subject_resolves_to_its_expected_status, every_expected_status_is_in_the_status_vocabulary, every_expected_answer_holds_exactly_once, every_query_yields_one_answer_for_every_subject, every_citation_returned_is_in_the_vocabulary, every_checklist_is_non_empty_and_cited, designated_subject_is_required, not_designated_subject_is_not_applicable, designation_unstated_is_indeterminate, planning_lists_the_transmission_duty, not_planning_lists_cooperation_only, all_point_four_facts_list_the_refraining_recommendation, one_false_fact_drops_the_refraining_recommendation, oversight_plan_window_open_on_last_day, oversight_plan_window_closed_day_after, recommendation_window_open_on_last_day, penalty_required_on_first_day, penalty_waiting_on_day_before_first_day, zero_turnover_needs_no_days, positive_turnover_without_days_is_indeterminate, adopted_plan_requires_agreement, malformed_profile_lists_its_problems_in_order, corrected_profile_has_no_problem, an_unbound_key_is_named_as_given, two_distinct_unbound_keys_are_two_keys, the_same_unbound_key_twice_is_one_key, an_integer_and_its_float_are_two_unknown_keys, a_partial_list_is_not_an_attribute_list, a_non_attribute_element_is_not_an_attribute_list, unsure_is_wrong_type_for_a_crisp_key, a_float_turnover_is_wrong_type, facade_verdict_carries_the_duty_citations, checklist_rows_for_a_planning_provider, decision_resolvable_on_every_subject, what_if_designation_flips_the_near_miss]).
cp_test_fail_names([not_designated_subject_is_not_required, not_planning_lists_no_transmission_duty, one_false_fact_never_lists_the_refraining_recommendation, oversight_plan_window_day_after_is_not_open, recommendation_window_day_after_is_not_open, penalty_not_required_on_day_before_first_day, full_compliance_is_not_a_ground, positive_turnover_without_days_gives_no_limits, plan_not_adopted_requires_no_agreement, malformed_profile_is_not_problem_free, what_if_designation_is_no_longer_not_applicable]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
