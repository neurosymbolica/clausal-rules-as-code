% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_oversight_information_and_investigations_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_oversight_information_and_investigations_kernel, [dora_oversight_information_and_investigations_input_problems/2]).
:- use_module(m__eu_dora_oversight_information_and_investigations_dora_oversight_information_and_investigations, [ctpp_oversight_powers/3, ctpp_oversight_act_content_status/3, ctpp_oversight_duties_required/3, ctpp_information_decision_time_limit_status/3, ctpp_lead_overseer_duties_to_provider/3, ctpp_recommendation_period_status/3, dora_oversight_information_and_investigations_status_values/1]).
:- use_module(m__eu_dora_oversight_information_and_investigations_fixtures, [dora_oversight_information_and_investigations_profile_for/2]).

test(the_status_table_has_a_near_miss_atom) :-
    dora_oversight_information_and_investigations_status_values(StatusValues),
    StatusValues = [_, _|_].
test(a_designated_provider_has_the_union_information_powers) :-
    dora_oversight_information_and_investigations_profile_for(union_information_request, Profile),
    ctpp_oversight_powers(Profile, powers([request_information_by_simple_request, require_information_by_decision]), _).
test(a_provider_not_designated_is_answered_not_designated) :-
    ctpp_oversight_powers([attribute(provider_designated_as_critical, false), attribute(oversight_activity, information_request), attribute(exercise_location, union)], not_designated_as_critical, _).
test(all_six_conditions_give_the_third_country_inspection_powers) :-
    dora_oversight_information_and_investigations_profile_for(third_country_inspection_all_conditions_met, Profile),
    ctpp_oversight_powers(Profile, powers([conduct_on_site_inspections, conduct_off_site_inspections, enter_business_premises]), _).
test(consent_withheld_makes_the_third_country_powers_unavailable) :-
    dora_oversight_information_and_investigations_profile_for(third_country_inspection_consent_withheld, Profile),
    ctpp_oversight_powers(Profile, third_country_powers_not_available, [cite(eu_reg_2022_2554_art_36_1)]).
test(sealing_is_a_union_power) :-
    dora_oversight_information_and_investigations_profile_for(union_inspection, Profile),
    ctpp_oversight_powers(Profile, powers(Powers), _),
    member(seal_premises_books_or_records, Powers).
test(a_false_condition_without_a_location_names_the_location) :-
    dora_oversight_information_and_investigations_profile_for(condition_false_location_unstated, Profile),
    ctpp_oversight_powers(Profile, indeterminate([exercise_location]), []).
test(the_same_profile_in_the_union_has_the_union_powers) :-
    ctpp_oversight_powers([attribute(provider_designated_as_critical, true), attribute(oversight_activity, inspection), attribute(provider_consents_to_third_country_inspection, false), attribute(exercise_location, union)], powers([conduct_on_site_inspections, conduct_off_site_inspections, enter_business_premises, seal_premises_books_or_records]), _).
test(the_unstated_last_condition_is_named) :-
    dora_oversight_information_and_investigations_profile_for(third_country_last_condition_unstated, Profile),
    ctpp_oversight_powers(Profile, indeterminate([third_country_authority_notified_and_not_objecting]), []).
test(a_complete_simple_request) :-
    dora_oversight_information_and_investigations_profile_for(simple_request_complete, Profile),
    ctpp_oversight_act_content_status(Profile, content_complete, [cite(eu_reg_2022_2554_art_37_2)]).
test(a_simple_request_without_a_time_limit_lacks_it) :-
    dora_oversight_information_and_investigations_profile_for(simple_request_without_time_limit, Profile),
    ctpp_oversight_act_content_status(Profile, content_lacking([set_time_limit]), _).
test(a_complete_inspection_decision) :-
    dora_oversight_information_and_investigations_profile_for(inspection_decision_complete, Profile),
    ctpp_oversight_act_content_status(Profile, content_complete, [cite(eu_reg_2022_2554_art_39_6)]).
test(a_voluntary_reply_brings_the_duty_of_correct_information) :-
    dora_oversight_information_and_investigations_profile_for(voluntary_reply_to_simple_request, Profile),
    ctpp_oversight_duties_required(Profile, required([provide_no_incorrect_or_misleading_information]), [cite(eu_reg_2022_2554_art_37_2_e)]).
test(no_reply_is_no_duty_under_articles_37_to_39) :-
    dora_oversight_information_and_investigations_profile_for(simple_request_without_reply, Profile),
    ctpp_oversight_duties_required(Profile, no_duty_under_articles_37_to_39, _).
test(a_decision_to_supply_brings_the_duty_to_supply) :-
    ctpp_oversight_duties_required([attribute(provider_designated_as_critical, true), attribute(simple_request_for_information_received, false), attribute(decision_to_supply_information_received, true), attribute(investigation_decision_received, false), attribute(on_site_inspection_decision_received, false)], required([supply_requested_information]), [cite(eu_reg_2022_2554_art_37_4)]).
test(supplied_on_the_last_day_is_within_the_time_limit) :-
    dora_oversight_information_and_investigations_profile_for(information_supplied_on_last_day, Profile),
    ctpp_information_decision_time_limit_status(Profile, information_supplied_within_time_limit, _).
test(supplied_the_day_after_is_not_supplied_within_the_time_limit) :-
    dora_oversight_information_and_investigations_profile_for(information_supplied_day_after_last_day, Profile),
    ctpp_information_decision_time_limit_status(Profile, information_not_supplied_within_time_limit, _).
test(incomplete_on_the_last_day_is_still_running) :-
    dora_oversight_information_and_investigations_profile_for(information_incomplete_on_last_day, Profile),
    ctpp_information_decision_time_limit_status(Profile, time_limit_running(date(2026, 12, 31)), _).
test(incomplete_the_day_after_is_information_incomplete) :-
    dora_oversight_information_and_investigations_profile_for(information_incomplete_day_after_last_day, Profile),
    ctpp_information_decision_time_limit_status(Profile, information_incomplete, _).
test(a_planned_inspection_needs_reasonable_notice) :-
    dora_oversight_information_and_investigations_profile_for(planned_inspection_with_notice, Profile),
    ctpp_lead_overseer_duties_to_provider(Profile, lead_overseer_duties([give_reasonable_notice_of_on_site_inspection]), _).
test(an_emergency_leaves_no_lead_overseer_duty) :-
    dora_oversight_information_and_investigations_profile_for(planned_inspection_in_emergency, Profile),
    ctpp_lead_overseer_duties_to_provider(Profile, no_lead_overseer_duty_to_provider, _).
test(an_ineffective_notice_leaves_no_lead_overseer_duty) :-
    ctpp_lead_overseer_duties_to_provider([attribute(provider_designated_as_critical, true), attribute(on_site_inspection_planned, true), attribute(notice_would_make_inspection_ineffective, true), attribute(provider_opposes_ordered_inspection, false), attribute(recommendations_adopted, false)], no_lead_overseer_duty_to_provider, _).
test(the_last_day_of_february_is_inside_the_period) :-
    dora_oversight_information_and_investigations_profile_for(recommendation_period_last_day_february, Profile),
    ctpp_recommendation_period_status(Profile, recommendation_period_running(date(2026, 2, 28)), _).
test(the_day_after_the_last_day_has_ended_the_period) :-
    dora_oversight_information_and_investigations_profile_for(recommendation_period_day_after_last_day, Profile),
    ctpp_recommendation_period_status(Profile, recommendation_period_ended(date(2026, 2, 28)), _).
test(the_completion_day_is_inside_the_period) :-
    dora_oversight_information_and_investigations_profile_for(assessment_on_completion_day, Profile),
    ctpp_recommendation_period_status(Profile, recommendation_period_running(date(2027, 1, 31)), _).
test(the_day_before_completion_has_not_started_the_period) :-
    dora_oversight_information_and_investigations_profile_for(assessment_day_before_completion, Profile),
    ctpp_recommendation_period_status(Profile, recommendation_period_not_started(date(2027, 1, 31)), _).
test(a_well_formed_fixture_has_no_problem) :-
    dora_oversight_information_and_investigations_profile_for(union_information_request, Profile),
    dora_oversight_information_and_investigations_input_problems(Profile, []).
test(an_unknown_key_is_refused_as_an_input_problem) :-
    dora_oversight_information_and_investigations_profile_for(unknown_key_given, Profile),
    ctpp_oversight_powers(Profile, input_problems([unknown_key(colour)]), []).

test(a_provider_not_designated_has_no_powers, fail) :-
    ctpp_oversight_powers([attribute(provider_designated_as_critical, false), attribute(oversight_activity, information_request), attribute(exercise_location, union)], powers(_), _).
test(consent_withheld_gives_no_third_country_powers, fail) :-
    dora_oversight_information_and_investigations_profile_for(third_country_inspection_consent_withheld, Profile),
    ctpp_oversight_powers(Profile, powers(_), _).
test(sealing_is_not_a_third_country_power, fail) :-
    dora_oversight_information_and_investigations_profile_for(third_country_inspection_all_conditions_met, Profile),
    ctpp_oversight_powers(Profile, powers(Powers), _),
    member(seal_premises_books_or_records, Powers).
test(the_same_profile_in_the_union_names_no_missing_key, fail) :-
    ctpp_oversight_powers([attribute(provider_designated_as_critical, true), attribute(oversight_activity, inspection), attribute(provider_consents_to_third_country_inspection, false), attribute(exercise_location, union)], indeterminate(_), _).
test(every_condition_stated_names_no_missing_key, fail) :-
    dora_oversight_information_and_investigations_profile_for(third_country_inspection_all_conditions_met, Profile),
    ctpp_oversight_powers(Profile, indeterminate(_), _).
test(a_simple_request_without_a_time_limit_is_not_complete, fail) :-
    dora_oversight_information_and_investigations_profile_for(simple_request_without_time_limit, Profile),
    ctpp_oversight_act_content_status(Profile, content_complete, _).
test(an_inspection_decision_without_a_start_date_is_not_complete, fail) :-
    dora_oversight_information_and_investigations_profile_for(inspection_decision_without_start_date, Profile),
    ctpp_oversight_act_content_status(Profile, content_complete, _).
test(no_reply_brings_no_duty, fail) :-
    dora_oversight_information_and_investigations_profile_for(simple_request_without_reply, Profile),
    ctpp_oversight_duties_required(Profile, required(_), _).
test(a_simple_request_alone_brings_no_duty_to_supply, fail) :-
    ctpp_oversight_duties_required([attribute(provider_designated_as_critical, true), attribute(simple_request_for_information_received, true), attribute(voluntary_reply_given, true), attribute(decision_to_supply_information_received, false), attribute(investigation_decision_received, false), attribute(on_site_inspection_decision_received, false)], required([supply_requested_information]), _).
test(supplied_the_day_after_is_not_within_the_time_limit, fail) :-
    dora_oversight_information_and_investigations_profile_for(information_supplied_day_after_last_day, Profile),
    ctpp_information_decision_time_limit_status(Profile, information_supplied_within_time_limit, _).
test(incomplete_the_day_after_is_not_running, fail) :-
    dora_oversight_information_and_investigations_profile_for(information_incomplete_day_after_last_day, Profile),
    ctpp_information_decision_time_limit_status(Profile, time_limit_running(_), _).
test(an_emergency_removes_the_notice_duty, fail) :-
    dora_oversight_information_and_investigations_profile_for(planned_inspection_in_emergency, Profile),
    ctpp_lead_overseer_duties_to_provider(Profile, lead_overseer_duties(_), _).
test(an_ineffective_notice_removes_the_notice_duty, fail) :-
    ctpp_lead_overseer_duties_to_provider([attribute(provider_designated_as_critical, true), attribute(on_site_inspection_planned, true), attribute(notice_would_make_inspection_ineffective, true), attribute(provider_opposes_ordered_inspection, false), attribute(recommendations_adopted, false)], lead_overseer_duties(_), _).
test(the_day_after_the_last_day_is_not_inside_the_period, fail) :-
    dora_oversight_information_and_investigations_profile_for(recommendation_period_day_after_last_day, Profile),
    ctpp_recommendation_period_status(Profile, recommendation_period_running(_), _).
test(the_day_before_completion_is_not_inside_the_period, fail) :-
    dora_oversight_information_and_investigations_profile_for(assessment_day_before_completion, Profile),
    ctpp_recommendation_period_status(Profile, recommendation_period_running(_), _).
test(an_unknown_key_gets_no_powers, fail) :-
    dora_oversight_information_and_investigations_profile_for(unknown_key_given, Profile),
    ctpp_oversight_powers(Profile, powers(_), _).

cp_test_names([the_status_table_has_a_near_miss_atom, a_designated_provider_has_the_union_information_powers, a_provider_not_designated_is_answered_not_designated, all_six_conditions_give_the_third_country_inspection_powers, consent_withheld_makes_the_third_country_powers_unavailable, sealing_is_a_union_power, a_false_condition_without_a_location_names_the_location, the_same_profile_in_the_union_has_the_union_powers, the_unstated_last_condition_is_named, a_complete_simple_request, a_simple_request_without_a_time_limit_lacks_it, a_complete_inspection_decision, a_voluntary_reply_brings_the_duty_of_correct_information, no_reply_is_no_duty_under_articles_37_to_39, a_decision_to_supply_brings_the_duty_to_supply, supplied_on_the_last_day_is_within_the_time_limit, supplied_the_day_after_is_not_supplied_within_the_time_limit, incomplete_on_the_last_day_is_still_running, incomplete_the_day_after_is_information_incomplete, a_planned_inspection_needs_reasonable_notice, an_emergency_leaves_no_lead_overseer_duty, an_ineffective_notice_leaves_no_lead_overseer_duty, the_last_day_of_february_is_inside_the_period, the_day_after_the_last_day_has_ended_the_period, the_completion_day_is_inside_the_period, the_day_before_completion_has_not_started_the_period, a_well_formed_fixture_has_no_problem, an_unknown_key_is_refused_as_an_input_problem]).
cp_test_fail_names([a_provider_not_designated_has_no_powers, consent_withheld_gives_no_third_country_powers, sealing_is_not_a_third_country_power, the_same_profile_in_the_union_names_no_missing_key, every_condition_stated_names_no_missing_key, a_simple_request_without_a_time_limit_is_not_complete, an_inspection_decision_without_a_start_date_is_not_complete, no_reply_brings_no_duty, a_simple_request_alone_brings_no_duty_to_supply, supplied_the_day_after_is_not_within_the_time_limit, incomplete_the_day_after_is_not_running, an_emergency_removes_the_notice_duty, an_ineffective_notice_removes_the_notice_duty, the_day_after_the_last_day_is_not_inside_the_period, the_day_before_completion_is_not_inside_the_period, an_unknown_key_gets_no_powers]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
