% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_oversight_information_and_investigations_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_oversight_information_and_investigations_kernel, [dora_oversight_information_and_investigations_input_problems/2]).
:- use_module(m__eu_dora_oversight_information_and_investigations_dora_oversight_information_and_investigations, [ctpp_oversight_powers/3, ctpp_oversight_act_content_status/3, ctpp_oversight_duties_required/3, ctpp_information_decision_time_limit_status/3, ctpp_lead_overseer_duties_to_provider/3, ctpp_recommendation_period_status/3, dora_oversight_information_and_investigations_status/2, dora_oversight_information_and_investigations_status_values/1]).
:- use_module(m__eu_dora_oversight_information_and_investigations_fixtures, [dora_oversight_information_and_investigations_profile_for/2]).

route_status(union_information_request, oversight_powers_available).
route_status(third_country_inspection_consent_withheld, oversight_powers_unavailable).
route_status(provider_not_designated, provider_not_designated).
route_status(designation_unstated, oversight_undetermined).
route_status(unknown_key_given, oversight_input_rejected).

bound_status_holds(Subject - Status) :-
    dora_oversight_information_and_investigations_profile_for(Subject, Profile),
    dora_oversight_information_and_investigations_status(Profile, Status).

test(each_route_status_holds_with_the_verdict_bound) :-
    findall(Subject - Status, route_status(Subject, Status), StatusPairs),
    length(StatusPairs, 5),
    maplist(bound_status_holds, StatusPairs).
test(investigation_powers_hold_with_the_result_bound) :-
    dora_oversight_information_and_investigations_profile_for(union_general_investigation, Profile),
    ctpp_oversight_powers(Profile, powers([examine_records, take_certified_copies_or_extracts, summon_representatives_for_explanations, interview_consenting_persons, request_telephone_and_data_traffic_records]), _).
test(lacking_start_date_holds_with_the_result_bound) :-
    dora_oversight_information_and_investigations_profile_for(inspection_decision_without_start_date, Profile),
    ctpp_oversight_act_content_status(Profile, content_lacking([fix_inspection_start_date]), [cite(eu_reg_2022_2554_art_39_6)]).
test(provider_duties_hold_with_the_result_bound) :-
    dora_oversight_information_and_investigations_profile_for(every_decision_received, Profile),
    ctpp_oversight_duties_required(Profile, required([supply_requested_information, submit_to_investigation, submit_to_on_site_inspection]), _).
test(a_running_time_limit_holds_with_the_result_bound) :-
    dora_oversight_information_and_investigations_profile_for(information_not_supplied_on_last_day, Profile),
    ctpp_information_decision_time_limit_status(Profile, time_limit_running(date(2026, 3, 31)), [cite(eu_reg_2022_2554_art_37_3_d)]).
test(lead_overseer_duties_hold_with_the_result_bound) :-
    dora_oversight_information_and_investigations_profile_for(opposition_and_recommendations, Profile),
    ctpp_lead_overseer_duties_to_provider(Profile, lead_overseer_duties([inform_of_consequences_of_opposition, communicate_recommendations_immediately]), _).
test(the_leap_year_last_day_holds_with_the_result_bound) :-
    dora_oversight_information_and_investigations_profile_for(recommendation_period_leap_year_last_day, Profile),
    ctpp_recommendation_period_status(Profile, recommendation_period_running(date(2024, 2, 29)), [cite(eu_reg_2022_2554_art_40_3)]).
test(an_atom_profile_is_not_an_attribute_list) :-
    ctpp_oversight_powers(profile, input_problems([wrong_type(profile)]), []).
test(an_unbound_profile_is_not_an_attribute_list) :-
    ctpp_recommendation_period_status(_, input_problems([wrong_type(profile)]), []).
test(a_partial_list_is_not_an_attribute_list) :-
    dora_oversight_information_and_investigations_input_problems([attribute(provider_designated_as_critical, true)|_], [wrong_type(profile)]).
test(a_stray_element_gives_wrong_type_of_profile_alone) :-
    dora_oversight_information_and_investigations_input_problems([attribute(colour, red), colour], [wrong_type(profile)]).
test(an_unbound_element_gives_wrong_type_of_profile) :-
    dora_oversight_information_and_investigations_input_problems([attribute(provider_designated_as_critical, true), _], [wrong_type(profile)]).
test(a_float_date_is_wrong_type) :-
    dora_oversight_information_and_investigations_input_problems([attribute(assessment_date, 2026.5)], [wrong_type(assessment_date)]).
test(an_atom_date_is_wrong_type) :-
    dora_oversight_information_and_investigations_input_problems([attribute(information_supplied_on, today)], [wrong_type(information_supplied_on)]).
test(february_30_is_wrong_type) :-
    dora_oversight_information_and_investigations_input_problems([attribute(investigation_or_inspection_completed_on, date(2026, 2, 30))], [wrong_type(investigation_or_inspection_completed_on)]).
test(february_29_in_a_leap_year_is_a_valid_date) :-
    dora_oversight_information_and_investigations_input_problems([attribute(investigation_or_inspection_completed_on, date(2024, 2, 29))], []).
test(an_unbound_contract_value_is_wrong_type) :-
    dora_oversight_information_and_investigations_input_problems([attribute(oversight_activity, _)], [wrong_type(oversight_activity)]).
test(an_unknown_enumeration_value_is_wrong_type) :-
    dora_oversight_information_and_investigations_input_problems([attribute(exercise_location, moon)], [wrong_type(exercise_location)]).
test(a_crisp_key_given_unsure_is_wrong_type) :-
    dora_oversight_information_and_investigations_input_problems([attribute(recommendations_adopted, unsure)], [wrong_type(recommendations_adopted)]).
test(an_unknown_key_with_an_unbound_value_is_unknown_only) :-
    dora_oversight_information_and_investigations_input_problems([attribute(colour, _)], [unknown_key(colour)]).
test(a_numeric_key_is_unknown_as_given) :-
    dora_oversight_information_and_investigations_input_problems([attribute(7, true)], [unknown_key(7)]).
test(an_unbound_key_is_reported_as_given) :-
    dora_oversight_information_and_investigations_input_problems([attribute(UnboundKey, true)], Problems),
    Problems = [unknown_key(Reported)],
    Reported == UnboundKey.
test(two_distinct_unbound_keys_are_two_keys) :-
    dora_oversight_information_and_investigations_input_problems([attribute(FirstKey, true), attribute(SecondKey, false)], Problems),
    Problems = [unknown_key(FirstReported), unknown_key(SecondReported)],
    FirstReported == FirstKey,
    SecondReported == SecondKey.
test(the_same_unbound_key_twice_is_one_key) :-
    dora_oversight_information_and_investigations_input_problems([attribute(RepeatedKey, true), attribute(RepeatedKey, false)], Problems),
    Problems = [unknown_key(Reported)],
    Reported == RepeatedKey.
test(an_unknown_key_repeated_is_named_once) :-
    dora_oversight_information_and_investigations_input_problems([attribute(colour, red), attribute(colour, blue)], [unknown_key(colour)]).
test(the_problems_come_in_contract_order_then_unknown_keys) :-
    dora_oversight_information_and_investigations_input_problems([attribute(colour, 1), attribute(assessment_date, tomorrow), attribute(provider_designated_as_critical, true), attribute(provider_designated_as_critical, true)], [duplicate_key(provider_designated_as_critical), wrong_type(assessment_date), unknown_key(colour)]).
test(an_element_key_of_another_act_is_not_a_problem) :-
    ctpp_oversight_act_content_status([attribute(provider_designated_as_critical, true), attribute(oversight_act, investigation_authorisation), attribute(act_specifies_subject_matter_and_purpose, true), attribute(act_indicates_periodic_penalty_payments, true), attribute(act_fixes_inspection_start_date, false)], content_complete, [cite(eu_reg_2022_2554_art_38_3)]).
test(an_assessment_before_completion_is_not_a_problem) :-
    dora_oversight_information_and_investigations_input_problems([attribute(investigation_or_inspection_completed_on, date(2026, 5, 1)), attribute(assessment_date, date(2026, 4, 1))], []).
test(the_input_check_comes_before_the_designation) :-
    ctpp_oversight_duties_required([attribute(provider_designated_as_critical, false), attribute(voluntary_reply_given, maybe)], input_problems([wrong_type(voluntary_reply_given)]), []).

test(every_other_bound_status_is_rejected, fail) :-
    route_status(Subject, Status),
    dora_oversight_information_and_investigations_profile_for(Subject, Profile),
    dora_oversight_information_and_investigations_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, Status),
    dora_oversight_information_and_investigations_status(Profile, Other).
test(a_reordered_powers_list_is_rejected, fail) :-
    dora_oversight_information_and_investigations_profile_for(union_general_investigation, Profile),
    ctpp_oversight_powers(Profile, powers([take_certified_copies_or_extracts, examine_records, summon_representatives_for_explanations, interview_consenting_persons, request_telephone_and_data_traffic_records]), _).
test(a_wrong_last_day_is_rejected, fail) :-
    dora_oversight_information_and_investigations_profile_for(recommendation_period_leap_year_last_day, Profile),
    ctpp_recommendation_period_status(Profile, recommendation_period_running(date(2024, 2, 28)), _).

cp_test_names([each_route_status_holds_with_the_verdict_bound, investigation_powers_hold_with_the_result_bound, lacking_start_date_holds_with_the_result_bound, provider_duties_hold_with_the_result_bound, a_running_time_limit_holds_with_the_result_bound, lead_overseer_duties_hold_with_the_result_bound, the_leap_year_last_day_holds_with_the_result_bound, an_atom_profile_is_not_an_attribute_list, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, a_stray_element_gives_wrong_type_of_profile_alone, an_unbound_element_gives_wrong_type_of_profile, a_float_date_is_wrong_type, an_atom_date_is_wrong_type, february_30_is_wrong_type, february_29_in_a_leap_year_is_a_valid_date, an_unbound_contract_value_is_wrong_type, an_unknown_enumeration_value_is_wrong_type, a_crisp_key_given_unsure_is_wrong_type, an_unknown_key_with_an_unbound_value_is_unknown_only, a_numeric_key_is_unknown_as_given, an_unbound_key_is_reported_as_given, two_distinct_unbound_keys_are_two_keys, the_same_unbound_key_twice_is_one_key, an_unknown_key_repeated_is_named_once, the_problems_come_in_contract_order_then_unknown_keys, an_element_key_of_another_act_is_not_a_problem, an_assessment_before_completion_is_not_a_problem, the_input_check_comes_before_the_designation]).
cp_test_fail_names([every_other_bound_status_is_rejected, a_reordered_powers_list_is_rejected, a_wrong_last_day_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
