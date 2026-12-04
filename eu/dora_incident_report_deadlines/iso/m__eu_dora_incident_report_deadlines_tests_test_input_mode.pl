% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [dora_incident_report_deadlines_status/2, dora_incident_report_deadlines_status_values/1, initial_notification_period_end/9, initial_notification_deadline_met/12, intermediate_report_period_end/6, intermediate_report_deadline_met/9, final_report_period_end/4, final_report_deadline_met/7, notification_period_end_other_reading/10, notification_period_end_other_reading/7, initial_notification_delay_notice_deadline_met/12, final_report_delay_notice_deadline_met/7, delay_notice_duty_content/3]).
:- use_module(m__eu_dora_incident_report_deadlines_fixtures, [dora_incident_report_deadlines_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    findall(Status, dora_incident_report_deadlines_status(Profile, Status), [BaselineStatus]),
    dora_incident_report_deadlines_status(Profile, BaselineStatus).
test(the_relief_status_holds_bound) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_italy_december, Profile),
    dora_incident_report_deadlines_status(Profile, weekend_relief_applies).
test(the_exclusion_status_holds_bound) :-
    dora_incident_report_deadlines_profile_for(credit_institution, Profile),
    dora_incident_report_deadlines_status(Profile, weekend_relief_excluded).
test(the_decision_status_holds_bound) :-
    dora_incident_report_deadlines_profile_for(systemic_entity_with_decision, Profile),
    dora_incident_report_deadlines_status(Profile, weekend_relief_excluded).
test(the_missing_decision_status_holds_bound) :-
    dora_incident_report_deadlines_profile_for(entity_decision_unstated, Profile),
    dora_incident_report_deadlines_status(Profile, indeterminate([competent_authority_decision_notified])).
test(the_input_problem_status_holds_bound) :-
    dora_incident_report_deadlines_profile_for(profile_with_duplicate_holidays, Profile),
    dora_incident_report_deadlines_status(Profile, input_problems([duplicate_key(bank_holidays), unknown_key(member_state)])).
test(a_bound_end_is_accepted) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 9, 15, ends(period_end(date(2025, 12, 8), 12, 0)), [cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4)]).
test(a_bound_initial_end_is_accepted) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_italy_december, Profile),
    initial_notification_period_end(Profile, date(2025, 12, 1), 10, 0, date(2025, 12, 1), 12, 30, ends(period_end(date(2025, 12, 1), 16, 30)), [cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4)]).
test(a_bound_met_is_accepted) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 9, 15, date(2025, 12, 8), 12, 0, met, _Citations).
test(a_bound_not_met_after_noon_is_accepted) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 9, 15, date(2025, 12, 8), 12, 1, not_met, _Citations).
test(a_bound_initial_met_is_accepted) :-
    dora_incident_report_deadlines_profile_for(credit_institution, Profile),
    initial_notification_deadline_met(Profile, date(2025, 12, 1), 10, 0, date(2025, 12, 1), 12, 30, date(2025, 12, 1), 16, 30, met, _Citations).
test(a_bound_final_end_is_accepted) :-
    dora_incident_report_deadlines_profile_for(credit_institution, Profile),
    final_report_period_end(Profile, date(2025, 10, 1), ends(period_end(date(2025, 11, 3), 12, 0)), _Citations).
test(a_bound_final_met_is_accepted) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    final_report_deadline_met(Profile, date(2025, 3, 15), date(2025, 4, 15), 23, 59, met, _Citations).
test(a_bound_reading_is_accepted) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    notification_period_end_other_reading(Profile, date(2025, 12, 1), 10, 30, drafters_reading(start_of_hour), ends(period_end(date(2025, 12, 4), 10, 0)), _Citations).
test(a_bound_reading_holds_on_a_status_compound) :-
    notification_period_end_other_reading(wrong, date(2025, 12, 1), 10, 20, date(2025, 12, 1), 12, 45, drafters_reading(start_of_hour), input_problems([wrong_type(profile)]), []).
test(a_bound_duty_list_is_accepted) :-
    delay_notice_duty_content([], duties([inform_competent_authority_of_inability, explain_reasons_for_delay]), [cite(eu_reg_2025_301_art_5_3)]).
test(an_unbound_profile_is_refused) :-
    intermediate_report_period_end(_UnboundProfile, date(2025, 12, 3), 9, 15, input_problems([wrong_type(profile)]), []).
test(an_unbound_hour_is_refused) :-
    intermediate_report_period_end([], date(2025, 12, 3), _UnboundHour, 15, input_problems([wrong_type(initial_notification_hour)]), []).
test(a_float_minute_is_refused) :-
    intermediate_report_period_end([], date(2025, 12, 3), 9, 15.0, input_problems([wrong_type(initial_notification_minute)]), []).
test(an_atom_date_is_refused) :-
    final_report_period_end([], '2025-12-03', input_problems([wrong_type(latest_intermediate_report_date)]), []).
test(an_atom_hour_is_refused) :-
    final_report_delay_notice_deadline_met([], date(2025, 10, 1), date(2025, 11, 3), true, 0, input_problems([wrong_type(delay_notice_hour)]), []).
test(hour_twenty_four_is_refused) :-
    initial_notification_delay_notice_deadline_met([], date(2025, 12, 1), 24, 0, date(2025, 12, 1), 12, 30, date(2025, 12, 1), 13, 0, input_problems([wrong_type(awareness_hour)]), []).
test(an_unknown_key_value_is_never_checked) :-
    delay_notice_duty_content([attribute(other, _UnboundValue)], input_problems([unknown_key(other)]), []).
test(an_unbound_key_is_named_as_given) :-
    delay_notice_duty_content([attribute(UnboundKey, 1)], input_problems([unknown_key(NamedKey)]), []),
    NamedKey == UnboundKey.
test(an_unbound_contract_value_is_wrong_type) :-
    delay_notice_duty_content([attribute(bank_holidays, [date(2025, 12, 25), _UnboundHoliday])], input_problems([wrong_type(bank_holidays)]), []).

test(every_other_bound_status_is_rejected, fail) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    findall(Status, dora_incident_report_deadlines_status(Profile, Status), [BaselineStatus]),
    dora_incident_report_deadlines_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    dora_incident_report_deadlines_status(Profile, Other).
test(a_bound_end_before_relief_is_rejected, fail) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 9, 15, ends(period_end(date(2025, 12, 6), 9, 15)), _Citations).
test(a_bound_met_after_noon_is_rejected, fail) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 9, 15, date(2025, 12, 8), 12, 1, met, _Citations).

cp_test_names([status_holds_with_the_verdict_bound, the_relief_status_holds_bound, the_exclusion_status_holds_bound, the_decision_status_holds_bound, the_missing_decision_status_holds_bound, the_input_problem_status_holds_bound, a_bound_end_is_accepted, a_bound_initial_end_is_accepted, a_bound_met_is_accepted, a_bound_not_met_after_noon_is_accepted, a_bound_initial_met_is_accepted, a_bound_final_end_is_accepted, a_bound_final_met_is_accepted, a_bound_reading_is_accepted, a_bound_reading_holds_on_a_status_compound, a_bound_duty_list_is_accepted, an_unbound_profile_is_refused, an_unbound_hour_is_refused, a_float_minute_is_refused, an_atom_date_is_refused, an_atom_hour_is_refused, hour_twenty_four_is_refused, an_unknown_key_value_is_never_checked, an_unbound_key_is_named_as_given, an_unbound_contract_value_is_wrong_type]).
cp_test_fail_names([every_other_bound_status_is_rejected, a_bound_end_before_relief_is_rejected, a_bound_met_after_noon_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
