% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_queries, [dora_incident_report_deadlines_profile_keys/1, dora_incident_report_deadlines_what_if/4, dora_incident_report_deadlines_deadline/3, dora_incident_report_deadlines_compliance_check/3, dora_incident_report_deadlines_obligations/3, dora_incident_report_deadlines_reading_comparison/3]).
:- use_module(m__eu_dora_incident_report_deadlines_kernel, [dora_incident_report_deadlines_input_problems/2]).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [dora_incident_report_deadlines_status/2]).

relief_open_profile([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])]).

relief_open_without_holidays_profile([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false)]).

test(profile_keys_are_the_contract_keys) :-
    dora_incident_report_deadlines_profile_keys(ProfileKeys),
    ProfileKeys == [entity_excluded_from_weekend_relief, competent_authority_decision_notified, bank_holidays].
test(the_re_exported_input_check_accepts_a_good_profile) :-
    relief_open_profile(Profile),
    dora_incident_report_deadlines_input_problems(Profile, []).
test(the_re_exported_input_check_refuses_a_bad_profile) :-
    dora_incident_report_deadlines_input_problems(not_a_list, [wrong_type(profile)]).
test(deadline_gives_the_intermediate_report_end_once) :-
    relief_open_profile(Profile),
    findall(Result, dora_incident_report_deadlines_deadline(intermediate_report_period_end(Profile, date(2025, 12, 3), 10, 0), Result, _Citations), Results),
    Results == [ends(period_end(date(2025, 12, 8), 12, 0))].
test(deadline_gives_the_delay_notice_end) :-
    dora_incident_report_deadlines_deadline(final_report_delay_notice_period_end([attribute(bank_holidays, [])], date(2025, 11, 6)), ends(period_end(date(2025, 12, 8), 12, 0)), _Citations).
test(compliance_check_gives_not_met_after_noon) :-
    relief_open_profile(Profile),
    dora_incident_report_deadlines_compliance_check(intermediate_report_deadline_met(Profile, date(2025, 12, 3), 10, 0, date(2025, 12, 8), 12, 1), not_met, _Citations).
test(compliance_check_gives_met_for_a_notice_at_noon) :-
    relief_open_profile(Profile),
    dora_incident_report_deadlines_compliance_check(intermediate_report_delay_notice_deadline_met(Profile, date(2025, 12, 3), 10, 0, date(2025, 12, 8), 12, 0), met, _Citations).
test(obligations_give_the_duty_once) :-
    findall(Result - Citations, dora_incident_report_deadlines_obligations([], Result, Citations), Answers),
    Answers == [duties([inform_competent_authority_of_inability, explain_reasons_for_delay]) - [cite(eu_reg_2025_301_art_5_3)]].
test(obligations_refuse_a_bad_profile) :-
    dora_incident_report_deadlines_obligations(not_a_list, input_problems([wrong_type(profile)]), []).
test(comparison_of_the_initial_notification_readings) :-
    relief_open_profile(Profile),
    dora_incident_report_deadlines_reading_comparison(notification_period_end_other_reading(Profile, date(2025, 12, 1), 8, 0, date(2025, 12, 1), 10, 20), ends(period_end(date(2025, 12, 1), 14, 20)), ends(period_end(date(2025, 12, 1), 14, 0))).
test(comparison_of_a_status_compound_is_the_same) :-
    dora_incident_report_deadlines_reading_comparison(notification_period_end_other_reading([], date(2025, 12, 3), 10, 30), indeterminate([entity_excluded_from_weekend_relief]), indeterminate([entity_excluded_from_weekend_relief])).
test(what_if_a_listed_holiday_moves_the_end) :-
    relief_open_without_holidays_profile(Profile),
    dora_incident_report_deadlines_status(intermediate_report_period_end(Profile, date(2025, 12, 1), 10, 30), indeterminate([bank_holidays])),
    dora_incident_report_deadlines_what_if(intermediate_report_period_end(Profile, date(2025, 12, 1), 10, 30), bank_holidays, [date(2025, 12, 4)], ends(period_end(date(2025, 12, 5), 12, 0))).
test(what_if_a_notified_decision_keeps_the_saturday_end) :-
    dora_incident_report_deadlines_what_if(intermediate_report_period_end([attribute(entity_excluded_from_weekend_relief, false)], date(2025, 12, 3), 10, 0), competent_authority_decision_notified, true, ends(period_end(date(2025, 12, 6), 10, 0))).
test(what_if_drops_both_duplicates) :-
    dora_incident_report_deadlines_what_if(delay_notice_duty_content([attribute(bank_holidays, []), attribute(bank_holidays, [])]), bank_holidays, [], duties(_DutyList)).

test(deadline_refuses_the_duty_request, fail) :-
    dora_incident_report_deadlines_deadline(delay_notice_duty_content([]), _Result, _Citations).
test(compliance_check_refuses_a_period_end_request, fail) :-
    dora_incident_report_deadlines_compliance_check(final_report_period_end([], date(2025, 1, 31)), _Result, _Citations).
test(what_if_never_creates_a_duplicate_key, fail) :-
    dora_incident_report_deadlines_what_if(delay_notice_duty_content([attribute(bank_holidays, []), attribute(bank_holidays, [])]), bank_holidays, [], input_problems(_Problems)).

cp_test_names([profile_keys_are_the_contract_keys, the_re_exported_input_check_accepts_a_good_profile, the_re_exported_input_check_refuses_a_bad_profile, deadline_gives_the_intermediate_report_end_once, deadline_gives_the_delay_notice_end, compliance_check_gives_not_met_after_noon, compliance_check_gives_met_for_a_notice_at_noon, obligations_give_the_duty_once, obligations_refuse_a_bad_profile, comparison_of_the_initial_notification_readings, comparison_of_a_status_compound_is_the_same, what_if_a_listed_holiday_moves_the_end, what_if_a_notified_decision_keeps_the_saturday_end, what_if_drops_both_duplicates]).
cp_test_fail_names([deadline_refuses_the_duty_request, compliance_check_refuses_a_period_end_request, what_if_never_creates_a_duplicate_key]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
