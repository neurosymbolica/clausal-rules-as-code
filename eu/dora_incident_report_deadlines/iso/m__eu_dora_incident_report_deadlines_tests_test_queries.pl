% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_queries, [dora_incident_report_deadlines_profile_keys/1, dora_incident_report_deadlines_what_if/4]).
:- use_module(m__eu_dora_incident_report_deadlines_kernel, [dora_incident_report_deadlines_input_problems/2]).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [dora_incident_report_deadlines_status/2, initial_notification_deadline_met/12, initial_notification_period_end/9, delay_notice_duty_content/3]).
:- use_module(m__eu_dora_incident_report_deadlines_fixtures, [dora_incident_report_deadlines_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    dora_incident_report_deadlines_profile_keys(ProfileKeys),
    ProfileKeys == [entity_excluded_from_weekend_relief, competent_authority_decision_notified, bank_holidays].
test(a_fixture_profile_has_no_problem) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_italy_december, Profile),
    findall(Problems, dora_incident_report_deadlines_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(a_duplicate_profile_lists_its_problems_in_order) :-
    dora_incident_report_deadlines_profile_for(profile_with_duplicate_holidays, Profile),
    findall(Problems, dora_incident_report_deadlines_input_problems(Profile, Problems), Answers),
    Answers == [[duplicate_key(bank_holidays), unknown_key(member_state)]].
test(what_if_lifting_the_exclusion_gives_the_relief) :-
    dora_incident_report_deadlines_profile_for(credit_institution, Profile),
    findall(NewStatus, dora_incident_report_deadlines_what_if(Profile, entity_excluded_from_weekend_relief, false, NewStatus), Statuses),
    Statuses == [weekend_relief_applies].
test(what_if_a_decision_is_notified_removes_the_relief) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    dora_incident_report_deadlines_what_if(Profile, competent_authority_decision_notified, true, weekend_relief_excluded).
test(what_if_the_duplicate_holidays_are_replaced) :-
    dora_incident_report_deadlines_profile_for(profile_with_duplicate_holidays, Profile),
    dora_incident_report_deadlines_what_if(Profile, bank_holidays, [], input_problems([unknown_key(member_state)])).
test(what_if_the_unreal_holiday_is_corrected) :-
    dora_incident_report_deadlines_profile_for(holiday_list_with_unreal_day, Profile),
    dora_incident_report_deadlines_what_if(Profile, bank_holidays, [date(2028, 2, 29)], weekend_relief_applies).
test(what_if_the_missing_decision_is_stated) :-
    dora_incident_report_deadlines_profile_for(entity_decision_unstated, Profile),
    dora_incident_report_deadlines_status(Profile, indeterminate([competent_authority_decision_notified])),
    dora_incident_report_deadlines_what_if(Profile, competent_authority_decision_notified, false, weekend_relief_applies).
test(the_compliance_check_answers_met) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    findall(Result, initial_notification_deadline_met(Profile, date(2025, 12, 1), 10, 0, date(2025, 12, 1), 12, 30, date(2025, 12, 1), 16, 30, Result, _Citations), Results),
    Results == [met].
test(the_compliance_check_answers_not_met) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    findall(Result, initial_notification_deadline_met(Profile, date(2025, 12, 1), 10, 0, date(2025, 12, 1), 12, 30, date(2025, 12, 1), 16, 31, Result, _Citations), Results),
    Results == [not_met].
test(the_obligation_is_surfaced) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    delay_notice_duty_content(Profile, duties([inform_competent_authority_of_inability, explain_reasons_for_delay]), [cite(eu_reg_2025_301_art_5_3)]).
test(the_deadline_is_given) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    initial_notification_period_end(Profile, date(2025, 12, 1), 10, 0, date(2025, 12, 1), 12, 30, ends(period_end(date(2025, 12, 1), 16, 30)), [cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4)]).

test(what_if_a_decision_is_notified_keeps_no_relief, fail) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    dora_incident_report_deadlines_what_if(Profile, competent_authority_decision_notified, true, weekend_relief_applies).

cp_test_names([profile_keys_are_the_contract_keys, a_fixture_profile_has_no_problem, a_duplicate_profile_lists_its_problems_in_order, what_if_lifting_the_exclusion_gives_the_relief, what_if_a_decision_is_notified_removes_the_relief, what_if_the_duplicate_holidays_are_replaced, what_if_the_unreal_holiday_is_corrected, what_if_the_missing_decision_is_stated, the_compliance_check_answers_met, the_compliance_check_answers_not_met, the_obligation_is_surfaced, the_deadline_is_given]).
cp_test_fail_names([what_if_a_decision_is_notified_keeps_no_relief]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
