% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_oversight_information_and_investigations_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_oversight_information_and_investigations_dora_oversight_information_and_investigations, [ctpp_oversight_powers/3, ctpp_oversight_act_content_status/3, ctpp_oversight_duties_required/3, ctpp_information_decision_time_limit_status/3, ctpp_lead_overseer_duties_to_provider/3, ctpp_recommendation_period_status/3, decide_dora_oversight_information_and_investigations/2, dora_oversight_information_and_investigations_status/2, dora_oversight_information_and_investigations_checklist/2, dora_oversight_information_and_investigations_decision_resolvable/1, dora_oversight_information_and_investigations_status_values/1]).
:- use_module(m__eu_dora_oversight_information_and_investigations_kernel, [dora_oversight_information_and_investigations_input_problems/2]).
:- use_module(m__eu_dora_oversight_information_and_investigations_queries, [dora_oversight_information_and_investigations_what_if/4]).
:- use_module(m__eu_dora_oversight_information_and_investigations_fixtures, [dora_oversight_information_and_investigations_subject/1, dora_oversight_information_and_investigations_profile_for/2, dora_oversight_information_and_investigations_assess/2]).

query_run(ctpp_oversight_powers, Profile, Result, Citations) :-
    ctpp_oversight_powers(Profile, Result, Citations).
query_run(ctpp_oversight_act_content_status, Profile, Result, Citations) :-
    ctpp_oversight_act_content_status(Profile, Result, Citations).
query_run(ctpp_oversight_duties_required, Profile, Result, Citations) :-
    ctpp_oversight_duties_required(Profile, Result, Citations).
query_run(ctpp_information_decision_time_limit_status, Profile, Result, Citations) :-
    ctpp_information_decision_time_limit_status(Profile, Result, Citations).
query_run(ctpp_lead_overseer_duties_to_provider, Profile, Result, Citations) :-
    ctpp_lead_overseer_duties_to_provider(Profile, Result, Citations).
query_run(ctpp_recommendation_period_status, Profile, Result, Citations) :-
    ctpp_recommendation_period_status(Profile, Result, Citations).

check_answer(Subject, Query, ExpectedResult, ExpectedCitations) :-
    dora_oversight_information_and_investigations_profile_for(Subject, Profile),
    findall(Result - Citations, query_run(Query, Profile, Result, Citations), Answers),
    length(Answers, 1),
    Answers = [OnlyResult - OnlyCitations],
    OnlyResult == ExpectedResult,
    clausal_msort(OnlyCitations, OrderedCitations),
    sort(OnlyCitations, SortedCitations),
    OrderedCitations == SortedCitations,
    sort(ExpectedCitations, SortedExpected),
    SortedCitations == SortedExpected.

test(union_information_request_powers) :-
    check_answer(union_information_request, ctpp_oversight_powers, powers([request_information_by_simple_request, require_information_by_decision]), [cite(eu_reg_2022_2554_art_37_1)]).
test(union_general_investigation_powers) :-
    check_answer(union_general_investigation, ctpp_oversight_powers, powers([examine_records, take_certified_copies_or_extracts, summon_representatives_for_explanations, interview_consenting_persons, request_telephone_and_data_traffic_records]), [cite(eu_reg_2022_2554_art_38_1), cite(eu_reg_2022_2554_art_38_2_a), cite(eu_reg_2022_2554_art_38_2_b), cite(eu_reg_2022_2554_art_38_2_c), cite(eu_reg_2022_2554_art_38_2_d), cite(eu_reg_2022_2554_art_38_2_e)]).
test(union_inspection_powers) :-
    check_answer(union_inspection, ctpp_oversight_powers, powers([conduct_on_site_inspections, conduct_off_site_inspections, enter_business_premises, seal_premises_books_or_records]), [cite(eu_reg_2022_2554_art_39_1), cite(eu_reg_2022_2554_art_39_2_a), cite(eu_reg_2022_2554_art_39_2_b)]).
test(third_country_inspection_powers_with_every_condition) :-
    check_answer(third_country_inspection_all_conditions_met, ctpp_oversight_powers, powers([conduct_on_site_inspections, conduct_off_site_inspections, enter_business_premises]), [cite(eu_reg_2022_2554_art_36_1), cite(eu_reg_2022_2554_art_36_1_b), cite(eu_reg_2022_2554_art_36_1_i), cite(eu_reg_2022_2554_art_36_1_ii), cite(eu_reg_2022_2554_art_36_1_iii), cite(eu_reg_2022_2554_art_36_1_iv), cite(eu_reg_2022_2554_art_39_1), cite(eu_reg_2022_2554_art_39_2_a)]).
test(third_country_consent_withheld_is_unavailable) :-
    check_answer(third_country_inspection_consent_withheld, ctpp_oversight_powers, third_country_powers_not_available, [cite(eu_reg_2022_2554_art_36_1)]).
test(third_country_investigation_powers_with_every_condition) :-
    check_answer(third_country_investigation_all_conditions_met, ctpp_oversight_powers, powers([examine_records, take_certified_copies_or_extracts, interview_consenting_persons]), [cite(eu_reg_2022_2554_art_36_1), cite(eu_reg_2022_2554_art_36_1_b), cite(eu_reg_2022_2554_art_36_1_i), cite(eu_reg_2022_2554_art_36_1_ii), cite(eu_reg_2022_2554_art_36_1_iii), cite(eu_reg_2022_2554_art_36_1_iv), cite(eu_reg_2022_2554_art_38_1), cite(eu_reg_2022_2554_art_38_2_a), cite(eu_reg_2022_2554_art_38_2_b), cite(eu_reg_2022_2554_art_38_2_d)]).
test(third_country_last_condition_unstated_is_named) :-
    check_answer(third_country_last_condition_unstated, ctpp_oversight_powers, indeterminate([third_country_authority_notified_and_not_objecting]), []).
test(a_false_condition_without_location_names_the_location) :-
    check_answer(condition_false_location_unstated, ctpp_oversight_powers, indeterminate([exercise_location]), []).
test(designation_unstated_is_named_first) :-
    check_answer(designation_unstated, ctpp_oversight_powers, indeterminate([provider_designated_as_critical]), []).
test(an_unknown_key_is_an_input_problem) :-
    check_answer(unknown_key_given, ctpp_oversight_powers, input_problems([unknown_key(colour)]), []).
test(a_duplicate_key_is_an_input_problem_in_every_query) :-
    check_answer(duplicate_key_given, ctpp_recommendation_period_status, input_problems([duplicate_key(assessment_date)]), []),
    check_answer(duplicate_key_given, ctpp_oversight_powers, input_problems([duplicate_key(assessment_date)]), []).
test(not_designated_in_every_query) :-
    check_answer(provider_not_designated, ctpp_oversight_powers, not_designated_as_critical, [cite(eu_reg_2022_2554_art_36_1), cite(eu_reg_2022_2554_art_37_1), cite(eu_reg_2022_2554_art_38_1), cite(eu_reg_2022_2554_art_39_1)]),
    check_answer(provider_not_designated, ctpp_oversight_act_content_status, not_designated_as_critical, [cite(eu_reg_2022_2554_art_37_2), cite(eu_reg_2022_2554_art_37_3), cite(eu_reg_2022_2554_art_38_3), cite(eu_reg_2022_2554_art_38_4), cite(eu_reg_2022_2554_art_39_2), cite(eu_reg_2022_2554_art_39_6)]),
    check_answer(provider_not_designated, ctpp_oversight_duties_required, not_designated_as_critical, [cite(eu_reg_2022_2554_art_37_2_e), cite(eu_reg_2022_2554_art_37_4), cite(eu_reg_2022_2554_art_38_4), cite(eu_reg_2022_2554_art_39_6)]),
    check_answer(provider_not_designated, ctpp_information_decision_time_limit_status, not_designated_as_critical, [cite(eu_reg_2022_2554_art_37_3_d), cite(eu_reg_2022_2554_art_37_3_e)]),
    check_answer(provider_not_designated, ctpp_lead_overseer_duties_to_provider, not_designated_as_critical, [cite(eu_reg_2022_2554_art_39_5), cite(eu_reg_2022_2554_art_39_7), cite(eu_reg_2022_2554_art_40_4)]),
    check_answer(provider_not_designated, ctpp_recommendation_period_status, not_designated_as_critical, [cite(eu_reg_2022_2554_art_40_3)]).
test(a_complete_simple_request) :-
    check_answer(simple_request_complete, ctpp_oversight_act_content_status, content_complete, [cite(eu_reg_2022_2554_art_37_2)]).
test(a_simple_request_without_a_time_limit) :-
    check_answer(simple_request_without_time_limit, ctpp_oversight_act_content_status, content_lacking([set_time_limit]), [cite(eu_reg_2022_2554_art_37_2), cite(eu_reg_2022_2554_art_37_2_d)]).
test(a_complete_inspection_decision) :-
    check_answer(inspection_decision_complete, ctpp_oversight_act_content_status, content_complete, [cite(eu_reg_2022_2554_art_39_6)]).
test(an_inspection_decision_without_a_start_date) :-
    check_answer(inspection_decision_without_start_date, ctpp_oversight_act_content_status, content_lacking([fix_inspection_start_date]), [cite(eu_reg_2022_2554_art_39_6)]).
test(a_voluntary_reply_must_not_mislead) :-
    check_answer(voluntary_reply_to_simple_request, ctpp_oversight_duties_required, required([provide_no_incorrect_or_misleading_information]), [cite(eu_reg_2022_2554_art_37_2_e)]).
test(no_reply_no_duty) :-
    check_answer(simple_request_without_reply, ctpp_oversight_duties_required, no_duty_under_articles_37_to_39, [cite(eu_reg_2022_2554_art_37_2_e), cite(eu_reg_2022_2554_art_37_4), cite(eu_reg_2022_2554_art_38_4), cite(eu_reg_2022_2554_art_39_6)]).
test(every_decision_gives_its_duty) :-
    check_answer(every_decision_received, ctpp_oversight_duties_required, required([supply_requested_information, submit_to_investigation, submit_to_on_site_inspection]), [cite(eu_reg_2022_2554_art_37_4), cite(eu_reg_2022_2554_art_38_4), cite(eu_reg_2022_2554_art_39_6)]).
test(supplied_on_the_last_day_is_within_the_time_limit) :-
    check_answer(information_supplied_on_last_day, ctpp_information_decision_time_limit_status, information_supplied_within_time_limit, [cite(eu_reg_2022_2554_art_37_3_d)]).
test(supplied_the_day_after_is_not_within_the_time_limit) :-
    check_answer(information_supplied_day_after_last_day, ctpp_information_decision_time_limit_status, information_not_supplied_within_time_limit, [cite(eu_reg_2022_2554_art_37_3_d), cite(eu_reg_2022_2554_art_37_3_e)]).
test(not_supplied_on_the_last_day_is_still_running) :-
    check_answer(information_not_supplied_on_last_day, ctpp_information_decision_time_limit_status, time_limit_running(date(2026, 3, 31)), [cite(eu_reg_2022_2554_art_37_3_d)]).
test(not_supplied_the_day_after_the_last_day) :-
    check_answer(information_not_supplied_day_after_last_day, ctpp_information_decision_time_limit_status, information_not_supplied_within_time_limit, [cite(eu_reg_2022_2554_art_37_3_d), cite(eu_reg_2022_2554_art_37_3_e)]).
test(incomplete_on_the_last_day_is_still_running) :-
    check_answer(information_incomplete_on_last_day, ctpp_information_decision_time_limit_status, time_limit_running(date(2026, 12, 31)), [cite(eu_reg_2022_2554_art_37_3_d)]).
test(incomplete_the_day_after_the_last_day) :-
    check_answer(information_incomplete_day_after_last_day, ctpp_information_decision_time_limit_status, information_incomplete, [cite(eu_reg_2022_2554_art_37_3_d), cite(eu_reg_2022_2554_art_37_3_e)]).
test(a_planned_inspection_needs_notice) :-
    check_answer(planned_inspection_with_notice, ctpp_lead_overseer_duties_to_provider, lead_overseer_duties([give_reasonable_notice_of_on_site_inspection]), [cite(eu_reg_2022_2554_art_39_5)]).
test(an_emergency_removes_the_notice) :-
    check_answer(planned_inspection_in_emergency, ctpp_lead_overseer_duties_to_provider, no_lead_overseer_duty_to_provider, [cite(eu_reg_2022_2554_art_39_5), cite(eu_reg_2022_2554_art_39_7), cite(eu_reg_2022_2554_art_40_4)]).
test(opposition_and_adopted_recommendations) :-
    check_answer(opposition_and_recommendations, ctpp_lead_overseer_duties_to_provider, lead_overseer_duties([inform_of_consequences_of_opposition, communicate_recommendations_immediately]), [cite(eu_reg_2022_2554_art_39_7), cite(eu_reg_2022_2554_art_40_4)]).
test(the_period_runs_on_the_last_day_of_february) :-
    check_answer(recommendation_period_last_day_february, ctpp_recommendation_period_status, recommendation_period_running(date(2026, 2, 28)), [cite(eu_reg_2022_2554_art_40_3)]).
test(the_period_has_ended_the_day_after) :-
    check_answer(recommendation_period_day_after_last_day, ctpp_recommendation_period_status, recommendation_period_ended(date(2026, 2, 28)), [cite(eu_reg_2022_2554_art_40_3)]).
test(the_period_ends_on_29_february_in_a_leap_year) :-
    check_answer(recommendation_period_leap_year_last_day, ctpp_recommendation_period_status, recommendation_period_running(date(2024, 2, 29)), [cite(eu_reg_2022_2554_art_40_3)]).
test(the_period_has_not_started_the_day_before_completion) :-
    check_answer(assessment_day_before_completion, ctpp_recommendation_period_status, recommendation_period_not_started(date(2027, 1, 31)), [cite(eu_reg_2022_2554_art_40_3)]).
test(the_period_runs_on_the_completion_day) :-
    check_answer(assessment_on_completion_day, ctpp_recommendation_period_status, recommendation_period_running(date(2027, 1, 31)), [cite(eu_reg_2022_2554_art_40_3)]).
test(the_last_day_may_fall_after_2199) :-
    check_answer(recommendation_period_after_2199, ctpp_recommendation_period_status, recommendation_period_running(date(2200, 3, 15)), [cite(eu_reg_2022_2554_art_40_3)]).
test(every_subject_resolves_to_one_known_status) :-
    dora_oversight_information_and_investigations_status_values(StatusValues),
    findall(Subject, dora_oversight_information_and_investigations_subject(Subject), Subjects),
    findall(Subject, (dora_oversight_information_and_investigations_subject(Subject), dora_oversight_information_and_investigations_assess(Subject, dora_oversight_information_and_investigations_verdict(Status, _)), member(Status, StatusValues)), Resolved),
    Subjects == Resolved.
test(union_information_request_is_available) :-
    dora_oversight_information_and_investigations_assess(union_information_request, dora_oversight_information_and_investigations_verdict(oversight_powers_available, [cite(eu_reg_2022_2554_art_37_1)])).
test(consent_withheld_is_unavailable) :-
    dora_oversight_information_and_investigations_assess(third_country_inspection_consent_withheld, dora_oversight_information_and_investigations_verdict(oversight_powers_unavailable, [cite(eu_reg_2022_2554_art_36_1)])).
test(not_designated_status) :-
    dora_oversight_information_and_investigations_profile_for(provider_not_designated, Profile),
    dora_oversight_information_and_investigations_status(Profile, provider_not_designated).
test(designation_unstated_status) :-
    dora_oversight_information_and_investigations_profile_for(designation_unstated, Profile),
    dora_oversight_information_and_investigations_status(Profile, oversight_undetermined).
test(unknown_key_status) :-
    dora_oversight_information_and_investigations_profile_for(unknown_key_given, Profile),
    decide_dora_oversight_information_and_investigations(Profile, dora_oversight_information_and_investigations_verdict(oversight_input_rejected, [])).
test(the_checklist_carries_a_cited_row_per_query) :-
    dora_oversight_information_and_investigations_profile_for(union_information_request, Profile),
    dora_oversight_information_and_investigations_decision_resolvable(Profile),
    dora_oversight_information_and_investigations_checklist(Profile, Items),
    length(Items, 6),
    Items = [item(ctpp_oversight_powers, powers([request_information_by_simple_request, require_information_by_decision]), [cite(eu_reg_2022_2554_art_37_1)])|_].
test(the_not_designated_checklist_cites_every_row) :-
    dora_oversight_information_and_investigations_profile_for(provider_not_designated, Profile),
    dora_oversight_information_and_investigations_checklist(Profile, Items),
    findall(Query, member(item(Query, not_designated_as_critical, [cite(_)|_]), Items), CitedQueries),
    length(CitedQueries, 6).
test(what_if_consent_is_given) :-
    dora_oversight_information_and_investigations_profile_for(third_country_inspection_consent_withheld, Profile),
    dora_oversight_information_and_investigations_what_if(Profile, provider_consents_to_third_country_inspection, true, oversight_powers_available).
test(the_input_check_through_the_facade) :-
    dora_oversight_information_and_investigations_profile_for(union_information_request, GoodProfile),
    dora_oversight_information_and_investigations_input_problems(GoodProfile, []),
    dora_oversight_information_and_investigations_profile_for(unknown_key_given, BadProfile),
    dora_oversight_information_and_investigations_input_problems(BadProfile, [unknown_key(colour)]).

test(third_country_consent_withheld_has_no_powers, fail) :-
    dora_oversight_information_and_investigations_profile_for(third_country_inspection_consent_withheld, Profile),
    ctpp_oversight_powers(Profile, powers(_), _).
test(third_country_last_condition_unstated_has_no_powers, fail) :-
    dora_oversight_information_and_investigations_profile_for(third_country_last_condition_unstated, Profile),
    ctpp_oversight_powers(Profile, powers(_), _).
test(a_simple_request_without_a_time_limit_is_not_complete, fail) :-
    dora_oversight_information_and_investigations_profile_for(simple_request_without_time_limit, Profile),
    ctpp_oversight_act_content_status(Profile, content_complete, _).
test(an_inspection_decision_without_a_start_date_is_not_complete, fail) :-
    dora_oversight_information_and_investigations_profile_for(inspection_decision_without_start_date, Profile),
    ctpp_oversight_act_content_status(Profile, content_complete, _).
test(no_reply_gives_no_required_duty, fail) :-
    dora_oversight_information_and_investigations_profile_for(simple_request_without_reply, Profile),
    ctpp_oversight_duties_required(Profile, required(_), _).
test(supplied_the_day_after_is_not_in_time, fail) :-
    dora_oversight_information_and_investigations_profile_for(information_supplied_day_after_last_day, Profile),
    ctpp_information_decision_time_limit_status(Profile, information_supplied_within_time_limit, _).
test(not_supplied_the_day_after_is_not_running, fail) :-
    dora_oversight_information_and_investigations_profile_for(information_not_supplied_day_after_last_day, Profile),
    ctpp_information_decision_time_limit_status(Profile, time_limit_running(_), _).
test(incomplete_on_the_last_day_is_not_yet_incomplete, fail) :-
    dora_oversight_information_and_investigations_profile_for(information_incomplete_on_last_day, Profile),
    ctpp_information_decision_time_limit_status(Profile, information_incomplete, _).
test(an_emergency_gives_no_notice_duty, fail) :-
    dora_oversight_information_and_investigations_profile_for(planned_inspection_in_emergency, Profile),
    ctpp_lead_overseer_duties_to_provider(Profile, lead_overseer_duties(_), _).
test(the_period_is_not_running_the_day_after, fail) :-
    dora_oversight_information_and_investigations_profile_for(recommendation_period_day_after_last_day, Profile),
    ctpp_recommendation_period_status(Profile, recommendation_period_running(_), _).
test(the_completion_day_is_not_before_the_period, fail) :-
    dora_oversight_information_and_investigations_profile_for(assessment_on_completion_day, Profile),
    ctpp_recommendation_period_status(Profile, recommendation_period_not_started(_), _).
test(consent_withheld_is_not_available, fail) :-
    dora_oversight_information_and_investigations_assess(third_country_inspection_consent_withheld, dora_oversight_information_and_investigations_verdict(oversight_powers_available, _)).
test(what_if_consent_is_given_is_not_unavailable, fail) :-
    dora_oversight_information_and_investigations_profile_for(third_country_inspection_consent_withheld, Profile),
    dora_oversight_information_and_investigations_what_if(Profile, provider_consents_to_third_country_inspection, true, oversight_powers_unavailable).

cp_test_names([union_information_request_powers, union_general_investigation_powers, union_inspection_powers, third_country_inspection_powers_with_every_condition, third_country_consent_withheld_is_unavailable, third_country_investigation_powers_with_every_condition, third_country_last_condition_unstated_is_named, a_false_condition_without_location_names_the_location, designation_unstated_is_named_first, an_unknown_key_is_an_input_problem, a_duplicate_key_is_an_input_problem_in_every_query, not_designated_in_every_query, a_complete_simple_request, a_simple_request_without_a_time_limit, a_complete_inspection_decision, an_inspection_decision_without_a_start_date, a_voluntary_reply_must_not_mislead, no_reply_no_duty, every_decision_gives_its_duty, supplied_on_the_last_day_is_within_the_time_limit, supplied_the_day_after_is_not_within_the_time_limit, not_supplied_on_the_last_day_is_still_running, not_supplied_the_day_after_the_last_day, incomplete_on_the_last_day_is_still_running, incomplete_the_day_after_the_last_day, a_planned_inspection_needs_notice, an_emergency_removes_the_notice, opposition_and_adopted_recommendations, the_period_runs_on_the_last_day_of_february, the_period_has_ended_the_day_after, the_period_ends_on_29_february_in_a_leap_year, the_period_has_not_started_the_day_before_completion, the_period_runs_on_the_completion_day, the_last_day_may_fall_after_2199, every_subject_resolves_to_one_known_status, union_information_request_is_available, consent_withheld_is_unavailable, not_designated_status, designation_unstated_status, unknown_key_status, the_checklist_carries_a_cited_row_per_query, the_not_designated_checklist_cites_every_row, what_if_consent_is_given, the_input_check_through_the_facade]).
cp_test_fail_names([third_country_consent_withheld_has_no_powers, third_country_last_condition_unstated_has_no_powers, a_simple_request_without_a_time_limit_is_not_complete, an_inspection_decision_without_a_start_date_is_not_complete, no_reply_gives_no_required_duty, supplied_the_day_after_is_not_in_time, not_supplied_the_day_after_is_not_running, incomplete_on_the_last_day_is_not_yet_incomplete, an_emergency_gives_no_notice_duty, the_period_is_not_running_the_day_after, the_completion_day_is_not_before_the_period, consent_withheld_is_not_available, what_if_consent_is_given_is_not_unavailable]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
