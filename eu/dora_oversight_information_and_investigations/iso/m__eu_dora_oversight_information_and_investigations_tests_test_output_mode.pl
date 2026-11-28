% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_oversight_information_and_investigations_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_oversight_information_and_investigations_dora_oversight_information_and_investigations, [ctpp_oversight_powers/3, ctpp_oversight_act_content_status/3, ctpp_oversight_duties_required/3, ctpp_information_decision_time_limit_status/3, ctpp_lead_overseer_duties_to_provider/3, ctpp_recommendation_period_status/3, decide_dora_oversight_information_and_investigations/2, dora_oversight_information_and_investigations_status/2, dora_oversight_information_and_investigations_checklist/2]).
:- use_module(m__eu_dora_oversight_information_and_investigations_fixtures, [dora_oversight_information_and_investigations_profile_for/2]).

expected_answer(ctpp_oversight_powers, union_information_request, powers([request_information_by_simple_request, require_information_by_decision]), [cite(eu_reg_2022_2554_art_37_1)]).
expected_answer(ctpp_oversight_powers, union_general_investigation, powers([examine_records, take_certified_copies_or_extracts, summon_representatives_for_explanations, interview_consenting_persons, request_telephone_and_data_traffic_records]), [cite(eu_reg_2022_2554_art_38_1), cite(eu_reg_2022_2554_art_38_2_a), cite(eu_reg_2022_2554_art_38_2_b), cite(eu_reg_2022_2554_art_38_2_c), cite(eu_reg_2022_2554_art_38_2_d), cite(eu_reg_2022_2554_art_38_2_e)]).
expected_answer(ctpp_oversight_powers, union_inspection, powers([conduct_on_site_inspections, conduct_off_site_inspections, enter_business_premises, seal_premises_books_or_records]), [cite(eu_reg_2022_2554_art_39_1), cite(eu_reg_2022_2554_art_39_2_a), cite(eu_reg_2022_2554_art_39_2_b)]).
expected_answer(ctpp_oversight_powers, third_country_inspection_all_conditions_met, powers([conduct_on_site_inspections, conduct_off_site_inspections, enter_business_premises]), [cite(eu_reg_2022_2554_art_36_1), cite(eu_reg_2022_2554_art_36_1_b), cite(eu_reg_2022_2554_art_36_1_i), cite(eu_reg_2022_2554_art_36_1_ii), cite(eu_reg_2022_2554_art_36_1_iii), cite(eu_reg_2022_2554_art_36_1_iv), cite(eu_reg_2022_2554_art_39_1), cite(eu_reg_2022_2554_art_39_2_a)]).
expected_answer(ctpp_oversight_powers, third_country_inspection_consent_withheld, third_country_powers_not_available, [cite(eu_reg_2022_2554_art_36_1)]).
expected_answer(ctpp_oversight_powers, third_country_investigation_all_conditions_met, powers([examine_records, take_certified_copies_or_extracts, interview_consenting_persons]), [cite(eu_reg_2022_2554_art_36_1), cite(eu_reg_2022_2554_art_36_1_b), cite(eu_reg_2022_2554_art_36_1_i), cite(eu_reg_2022_2554_art_36_1_ii), cite(eu_reg_2022_2554_art_36_1_iii), cite(eu_reg_2022_2554_art_36_1_iv), cite(eu_reg_2022_2554_art_38_1), cite(eu_reg_2022_2554_art_38_2_a), cite(eu_reg_2022_2554_art_38_2_b), cite(eu_reg_2022_2554_art_38_2_d)]).
expected_answer(ctpp_oversight_powers, third_country_last_condition_unstated, indeterminate([third_country_authority_notified_and_not_objecting]), []).
expected_answer(ctpp_oversight_powers, condition_false_location_unstated, indeterminate([exercise_location]), []).
expected_answer(ctpp_oversight_powers, provider_not_designated, not_designated_as_critical, [cite(eu_reg_2022_2554_art_36_1), cite(eu_reg_2022_2554_art_37_1), cite(eu_reg_2022_2554_art_38_1), cite(eu_reg_2022_2554_art_39_1)]).
expected_answer(ctpp_oversight_powers, designation_unstated, indeterminate([provider_designated_as_critical]), []).
expected_answer(ctpp_oversight_powers, unknown_key_given, input_problems([unknown_key(colour)]), []).
expected_answer(ctpp_oversight_powers, duplicate_key_given, input_problems([duplicate_key(assessment_date)]), []).
expected_answer(ctpp_oversight_act_content_status, simple_request_complete, content_complete, [cite(eu_reg_2022_2554_art_37_2)]).
expected_answer(ctpp_oversight_act_content_status, simple_request_without_time_limit, content_lacking([set_time_limit]), [cite(eu_reg_2022_2554_art_37_2), cite(eu_reg_2022_2554_art_37_2_d)]).
expected_answer(ctpp_oversight_act_content_status, inspection_decision_complete, content_complete, [cite(eu_reg_2022_2554_art_39_6)]).
expected_answer(ctpp_oversight_act_content_status, inspection_decision_without_start_date, content_lacking([fix_inspection_start_date]), [cite(eu_reg_2022_2554_art_39_6)]).
expected_answer(ctpp_oversight_act_content_status, provider_not_designated, not_designated_as_critical, [cite(eu_reg_2022_2554_art_37_2), cite(eu_reg_2022_2554_art_37_3), cite(eu_reg_2022_2554_art_38_3), cite(eu_reg_2022_2554_art_38_4), cite(eu_reg_2022_2554_art_39_2), cite(eu_reg_2022_2554_art_39_6)]).
expected_answer(ctpp_oversight_act_content_status, union_information_request, indeterminate([oversight_act]), []).
expected_answer(ctpp_oversight_duties_required, voluntary_reply_to_simple_request, required([provide_no_incorrect_or_misleading_information]), [cite(eu_reg_2022_2554_art_37_2_e)]).
expected_answer(ctpp_oversight_duties_required, simple_request_without_reply, no_duty_under_articles_37_to_39, [cite(eu_reg_2022_2554_art_37_2_e), cite(eu_reg_2022_2554_art_37_4), cite(eu_reg_2022_2554_art_38_4), cite(eu_reg_2022_2554_art_39_6)]).
expected_answer(ctpp_oversight_duties_required, every_decision_received, required([supply_requested_information, submit_to_investigation, submit_to_on_site_inspection]), [cite(eu_reg_2022_2554_art_37_4), cite(eu_reg_2022_2554_art_38_4), cite(eu_reg_2022_2554_art_39_6)]).
expected_answer(ctpp_oversight_duties_required, provider_not_designated, not_designated_as_critical, [cite(eu_reg_2022_2554_art_37_2_e), cite(eu_reg_2022_2554_art_37_4), cite(eu_reg_2022_2554_art_38_4), cite(eu_reg_2022_2554_art_39_6)]).
expected_answer(ctpp_oversight_duties_required, union_information_request, indeterminate([simple_request_for_information_received]), []).
expected_answer(ctpp_information_decision_time_limit_status, information_supplied_on_last_day, information_supplied_within_time_limit, [cite(eu_reg_2022_2554_art_37_3_d)]).
expected_answer(ctpp_information_decision_time_limit_status, information_supplied_day_after_last_day, information_not_supplied_within_time_limit, [cite(eu_reg_2022_2554_art_37_3_d), cite(eu_reg_2022_2554_art_37_3_e)]).
expected_answer(ctpp_information_decision_time_limit_status, information_not_supplied_on_last_day, time_limit_running(date(2026, 3, 31)), [cite(eu_reg_2022_2554_art_37_3_d)]).
expected_answer(ctpp_information_decision_time_limit_status, information_not_supplied_day_after_last_day, information_not_supplied_within_time_limit, [cite(eu_reg_2022_2554_art_37_3_d), cite(eu_reg_2022_2554_art_37_3_e)]).
expected_answer(ctpp_information_decision_time_limit_status, information_incomplete_on_last_day, time_limit_running(date(2026, 12, 31)), [cite(eu_reg_2022_2554_art_37_3_d)]).
expected_answer(ctpp_information_decision_time_limit_status, information_incomplete_day_after_last_day, information_incomplete, [cite(eu_reg_2022_2554_art_37_3_d), cite(eu_reg_2022_2554_art_37_3_e)]).
expected_answer(ctpp_information_decision_time_limit_status, provider_not_designated, not_designated_as_critical, [cite(eu_reg_2022_2554_art_37_3_d), cite(eu_reg_2022_2554_art_37_3_e)]).
expected_answer(ctpp_information_decision_time_limit_status, union_information_request, indeterminate([information_time_limit_last_day]), []).
expected_answer(ctpp_lead_overseer_duties_to_provider, planned_inspection_with_notice, lead_overseer_duties([give_reasonable_notice_of_on_site_inspection]), [cite(eu_reg_2022_2554_art_39_5)]).
expected_answer(ctpp_lead_overseer_duties_to_provider, planned_inspection_in_emergency, no_lead_overseer_duty_to_provider, [cite(eu_reg_2022_2554_art_39_5), cite(eu_reg_2022_2554_art_39_7), cite(eu_reg_2022_2554_art_40_4)]).
expected_answer(ctpp_lead_overseer_duties_to_provider, opposition_and_recommendations, lead_overseer_duties([inform_of_consequences_of_opposition, communicate_recommendations_immediately]), [cite(eu_reg_2022_2554_art_39_7), cite(eu_reg_2022_2554_art_40_4)]).
expected_answer(ctpp_lead_overseer_duties_to_provider, provider_not_designated, not_designated_as_critical, [cite(eu_reg_2022_2554_art_39_5), cite(eu_reg_2022_2554_art_39_7), cite(eu_reg_2022_2554_art_40_4)]).
expected_answer(ctpp_lead_overseer_duties_to_provider, union_information_request, indeterminate([on_site_inspection_planned]), []).
expected_answer(ctpp_recommendation_period_status, recommendation_period_last_day_february, recommendation_period_running(date(2026, 2, 28)), [cite(eu_reg_2022_2554_art_40_3)]).
expected_answer(ctpp_recommendation_period_status, recommendation_period_day_after_last_day, recommendation_period_ended(date(2026, 2, 28)), [cite(eu_reg_2022_2554_art_40_3)]).
expected_answer(ctpp_recommendation_period_status, recommendation_period_leap_year_last_day, recommendation_period_running(date(2024, 2, 29)), [cite(eu_reg_2022_2554_art_40_3)]).
expected_answer(ctpp_recommendation_period_status, assessment_day_before_completion, recommendation_period_not_started(date(2027, 1, 31)), [cite(eu_reg_2022_2554_art_40_3)]).
expected_answer(ctpp_recommendation_period_status, assessment_on_completion_day, recommendation_period_running(date(2027, 1, 31)), [cite(eu_reg_2022_2554_art_40_3)]).
expected_answer(ctpp_recommendation_period_status, recommendation_period_after_2199, recommendation_period_running(date(2200, 3, 15)), [cite(eu_reg_2022_2554_art_40_3)]).
expected_answer(ctpp_recommendation_period_status, provider_not_designated, not_designated_as_critical, [cite(eu_reg_2022_2554_art_40_3)]).
expected_answer(ctpp_recommendation_period_status, union_information_request, indeterminate([investigation_or_inspection_completed_on]), []).

row_holds(row(Query, Subject, Expected, ExpectedCitations)) :-
    dora_oversight_information_and_investigations_profile_for(Subject, Profile),
    findall(Result - Citations, call(Query, Profile, Result, Citations), Answers),
    Answers = [Found - FoundCitations],
    Found == Expected,
    clausal_msort(FoundCitations, OrderedCitations),
    sort(FoundCitations, OrderedCitations),
    sort(ExpectedCitations, OrderedCitations).

query_rows_hold(Query) :-
    findall(row(Query, Subject, Expected, ExpectedCitations), expected_answer(Query, Subject, Expected, ExpectedCitations), ExpectedRows),
    ExpectedRows = [_|_],
    maplist(row_holds, ExpectedRows).

test(the_powers_query_reads_out_its_one_answer) :-
    query_rows_hold(ctpp_oversight_powers).
test(the_content_query_reads_out_its_one_answer) :-
    query_rows_hold(ctpp_oversight_act_content_status).
test(the_provider_duties_query_reads_out_its_one_answer) :-
    query_rows_hold(ctpp_oversight_duties_required).
test(the_time_limit_query_reads_out_its_one_answer) :-
    query_rows_hold(ctpp_information_decision_time_limit_status).
test(the_lead_overseer_query_reads_out_its_one_answer) :-
    query_rows_hold(ctpp_lead_overseer_duties_to_provider).
test(the_recommendation_period_query_reads_out_its_one_answer) :-
    query_rows_hold(ctpp_recommendation_period_status).
test(the_union_verdict_carries_a_citation) :-
    dora_oversight_information_and_investigations_profile_for(union_information_request, Profile),
    decide_dora_oversight_information_and_investigations(Profile, dora_oversight_information_and_investigations_verdict(oversight_powers_available, [cite(eu_reg_2022_2554_art_37_1)])).
test(the_undetermined_verdict_carries_no_citation) :-
    dora_oversight_information_and_investigations_profile_for(designation_unstated, Profile),
    decide_dora_oversight_information_and_investigations(Profile, dora_oversight_information_and_investigations_verdict(oversight_undetermined, [])).
test(the_status_is_read_out_once) :-
    dora_oversight_information_and_investigations_profile_for(third_country_inspection_consent_withheld, Profile),
    findall(Status, dora_oversight_information_and_investigations_status(Profile, Status), Statuses),
    Statuses == [oversight_powers_unavailable].
test(the_checklist_reads_out_one_cited_row_per_query) :-
    dora_oversight_information_and_investigations_profile_for(provider_not_designated, Profile),
    dora_oversight_information_and_investigations_checklist(Profile, Items),
    findall(Query, member(item(Query, not_designated_as_critical, [cite(_)|_]), Items), Queries),
    Queries == [ctpp_oversight_powers, ctpp_oversight_act_content_status, ctpp_oversight_duties_required, ctpp_information_decision_time_limit_status, ctpp_lead_overseer_duties_to_provider, ctpp_recommendation_period_status].

cp_test_names([the_powers_query_reads_out_its_one_answer, the_content_query_reads_out_its_one_answer, the_provider_duties_query_reads_out_its_one_answer, the_time_limit_query_reads_out_its_one_answer, the_lead_overseer_query_reads_out_its_one_answer, the_recommendation_period_query_reads_out_its_one_answer, the_union_verdict_carries_a_citation, the_undetermined_verdict_carries_no_citation, the_status_is_read_out_once, the_checklist_reads_out_one_cited_row_per_query]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
