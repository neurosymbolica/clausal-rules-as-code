% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_breach_intimation_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ind_dpdp_breach_intimation_dpdp_breach_intimation, [dpdp_breach_intimation_status/2, dpdp_breach_intimation_status_values/1, data_principal_intimation/3, board_intimation/3, board_report_period_end/2]).
:- use_module(m__ind_dpdp_breach_intimation_fixtures, [dpdp_breach_intimation_profile_for/2]).

test(the_near_miss_verdicts_are_real_verdict_atoms) :-
    dpdp_breach_intimation_status_values(StatusValues),
    member(intimation_required, StatusValues),
    member(intimation_required_manner_not_prescribed, StatusValues),
    member(intimation_not_required, StatusValues),
    member(intimation_not_in_force, StatusValues).
test(first_day_is_required) :-
    dpdp_breach_intimation_profile_for(rule_seven_first_day_seventy_two_hours, Profile),
    data_principal_intimation(Profile, required, _).
test(day_before_is_manner_not_prescribed) :-
    dpdp_breach_intimation_profile_for(rule_seven_day_before_manner_not_prescribed, Profile),
    data_principal_intimation(Profile, required_manner_not_prescribed, _).
test(section_not_in_force_is_not_in_force) :-
    dpdp_breach_intimation_profile_for(section_8_6_not_in_force, Profile),
    board_intimation(Profile, not_in_force, _).
test(not_in_force_wins_over_a_false_fiduciary) :-
    Profile = [attribute(section_8_6_in_force_when_aware, false), attribute(acts_as_data_fiduciary, false)],
    data_principal_intimation(Profile, not_in_force, [cite(in_dpdp_act_2023_s_8_6)]).
test(not_data_fiduciary_is_not_required) :-
    dpdp_breach_intimation_profile_for(not_data_fiduciary, Profile),
    data_principal_intimation(Profile, not_required, Citations),
    member(cite(in_dpdp_act_2023_s_2_i), Citations).
test(not_breach_is_not_required) :-
    dpdp_breach_intimation_profile_for(not_personal_data_breach, Profile),
    board_intimation(Profile, not_required, Citations),
    member(cite(in_dpdp_act_2023_s_2_u), Citations).
test(longer_period_allowed_is_the_longer_period) :-
    dpdp_breach_intimation_profile_for(longer_period_allowed, Profile),
    board_intimation(Profile, required_report_within_longer_period_allowed, _).
test(longer_period_refused_is_seventy_two_hours) :-
    dpdp_breach_intimation_profile_for(longer_period_refused, Profile),
    board_intimation(Profile, required_report_within_seventy_two_hours, _).
test(longer_key_missing_in_force_is_asked) :-
    dpdp_breach_intimation_profile_for(longer_period_key_missing_rule_seven_in_force, Profile),
    board_intimation(Profile, indeterminate([board_allowed_longer_period]), []).
test(longer_key_missing_before_rule_seven_is_manner_not_prescribed) :-
    dpdp_breach_intimation_profile_for(longer_period_key_missing_before_rule_seven, Profile),
    board_intimation(Profile, required_manner_not_prescribed, _).
test(section_key_missing_is_asked) :-
    dpdp_breach_intimation_profile_for(section_8_6_key_missing, Profile),
    data_principal_intimation(Profile, indeterminate([section_8_6_in_force_when_aware]), []).
test(fiduciary_key_missing_is_asked) :-
    dpdp_breach_intimation_profile_for(fiduciary_key_missing, Profile),
    data_principal_intimation(Profile, indeterminate([acts_as_data_fiduciary]), []).
test(breach_key_missing_is_asked) :-
    dpdp_breach_intimation_profile_for(breach_key_missing, Profile),
    board_intimation(Profile, indeterminate([is_personal_data_breach]), []).
test(aware_date_missing_is_asked) :-
    dpdp_breach_intimation_profile_for(aware_date_key_missing, Profile),
    board_intimation(Profile, indeterminate([became_aware_date]), []).
test(aware_date_missing_is_asked_before_a_referral) :-
    Profile = [attribute(section_8_6_in_force_when_aware, true), attribute(acts_as_data_fiduciary, unsure), attribute(is_personal_data_breach, true)],
    data_principal_intimation(Profile, indeterminate([became_aware_date]), []).
test(a_false_breach_settles_before_a_missing_aware_date) :-
    Profile = [attribute(section_8_6_in_force_when_aware, true), attribute(acts_as_data_fiduciary, unsure), attribute(is_personal_data_breach, false)],
    data_principal_intimation(Profile, not_required, _).
test(unsure_fiduciary_is_referred) :-
    dpdp_breach_intimation_profile_for(fiduciary_unsure, Profile),
    data_principal_intimation(Profile, needs_legal_review(open_textured(acts_as_data_fiduciary, cite(in_dpdp_act_2023_s_2_i)), [inputs_relied_on([acts_as_data_fiduciary - unsure, is_personal_data_breach - true])]), []).
test(unsure_breach_is_referred) :-
    dpdp_breach_intimation_profile_for(breach_unsure, Profile),
    board_intimation(Profile, needs_legal_review(open_textured(is_personal_data_breach, cite(in_dpdp_act_2023_s_2_u)), [inputs_relied_on([acts_as_data_fiduciary - true, is_personal_data_breach - unsure])]), []).
test(both_unsure_refers_the_fiduciary_first) :-
    Profile = [attribute(section_8_6_in_force_when_aware, true), attribute(became_aware_date, date(2027, 6, 1)), attribute(acts_as_data_fiduciary, unsure), attribute(is_personal_data_breach, unsure), attribute(board_allowed_longer_period, false)],
    board_intimation(Profile, needs_legal_review(open_textured(acts_as_data_fiduciary, _), [inputs_relied_on([acts_as_data_fiduciary - unsure, is_personal_data_breach - unsure])]), []).
test(unknown_key_profile_has_input_problems) :-
    dpdp_breach_intimation_profile_for(unknown_key_profile, Profile),
    data_principal_intimation(Profile, input_problems([unknown_key(severity)]), []).
test(duplicate_key_is_a_duplicate) :-
    dpdp_breach_intimation_profile_for(duplicate_section_key, Profile),
    board_intimation(Profile, input_problems([duplicate_key(section_8_6_in_force_when_aware)]), []).
test(a_real_day_gives_a_date) :-
    board_report_period_end(date(2027, 6, 30), date(2027, 7, 3)).
test(a_false_day_gives_an_input_problem) :-
    board_report_period_end(date(2027, 6, 31), input_problems([wrong_type(aware_date)])).
test(the_baseline_profile_is_intimation_required) :-
    dpdp_breach_intimation_profile_for(rule_seven_first_day_seventy_two_hours, Profile),
    dpdp_breach_intimation_status(Profile, intimation_required).

test(day_before_is_not_required, fail) :-
    dpdp_breach_intimation_profile_for(rule_seven_day_before_manner_not_prescribed, Profile),
    data_principal_intimation(Profile, required, _).
test(first_day_is_not_manner_not_prescribed, fail) :-
    dpdp_breach_intimation_profile_for(rule_seven_first_day_seventy_two_hours, Profile),
    board_intimation(Profile, required_manner_not_prescribed, _).
test(section_in_force_is_not_not_in_force, fail) :-
    dpdp_breach_intimation_profile_for(rule_seven_first_day_seventy_two_hours, Profile),
    board_intimation(Profile, not_in_force, _).
test(not_in_force_with_a_false_fiduciary_is_not_not_required, fail) :-
    Profile = [attribute(section_8_6_in_force_when_aware, false), attribute(acts_as_data_fiduciary, false)],
    data_principal_intimation(Profile, not_required, _).
test(data_fiduciary_is_not_not_required, fail) :-
    dpdp_breach_intimation_profile_for(rule_seven_first_day_seventy_two_hours, Profile),
    data_principal_intimation(Profile, not_required, _).
test(not_breach_does_not_cite_the_fiduciary_definition, fail) :-
    dpdp_breach_intimation_profile_for(not_personal_data_breach, Profile),
    board_intimation(Profile, not_required, Citations),
    member(cite(in_dpdp_act_2023_s_2_i), Citations).
test(longer_period_refused_is_not_the_longer_period, fail) :-
    dpdp_breach_intimation_profile_for(longer_period_refused, Profile),
    board_intimation(Profile, required_report_within_longer_period_allowed, _).
test(longer_period_allowed_is_not_seventy_two_hours, fail) :-
    dpdp_breach_intimation_profile_for(longer_period_allowed, Profile),
    board_intimation(Profile, required_report_within_seventy_two_hours, _).
test(longer_key_missing_before_rule_seven_is_not_asked, fail) :-
    dpdp_breach_intimation_profile_for(longer_period_key_missing_before_rule_seven, Profile),
    board_intimation(Profile, indeterminate([board_allowed_longer_period]), _).
test(section_key_present_is_not_asked, fail) :-
    dpdp_breach_intimation_profile_for(fiduciary_key_missing, Profile),
    data_principal_intimation(Profile, indeterminate([section_8_6_in_force_when_aware]), _).
test(fiduciary_key_present_is_not_asked, fail) :-
    dpdp_breach_intimation_profile_for(breach_key_missing, Profile),
    data_principal_intimation(Profile, indeterminate([acts_as_data_fiduciary]), _).
test(breach_key_present_is_not_asked, fail) :-
    dpdp_breach_intimation_profile_for(aware_date_key_missing, Profile),
    board_intimation(Profile, indeterminate([is_personal_data_breach]), _).
test(aware_date_missing_is_not_referred, fail) :-
    Profile = [attribute(section_8_6_in_force_when_aware, true), attribute(acts_as_data_fiduciary, unsure), attribute(is_personal_data_breach, true)],
    data_principal_intimation(Profile, needs_legal_review(_, _), _).
test(true_fiduciary_is_not_referred, fail) :-
    dpdp_breach_intimation_profile_for(longer_period_refused, Profile),
    data_principal_intimation(Profile, needs_legal_review(_, _), _).
test(both_unsure_does_not_refer_the_breach, fail) :-
    Profile = [attribute(section_8_6_in_force_when_aware, true), attribute(became_aware_date, date(2027, 6, 1)), attribute(acts_as_data_fiduciary, unsure), attribute(is_personal_data_breach, unsure), attribute(board_allowed_longer_period, false)],
    board_intimation(Profile, needs_legal_review(open_textured(is_personal_data_breach, _), _), _).
test(clean_profile_has_no_input_problems, fail) :-
    dpdp_breach_intimation_profile_for(rule_seven_first_day_seventy_two_hours, Profile),
    data_principal_intimation(Profile, input_problems(_), _).
test(duplicate_key_is_not_also_wrong_type, fail) :-
    dpdp_breach_intimation_profile_for(duplicate_section_key, Profile),
    board_intimation(Profile, input_problems(Problems), _),
    member(wrong_type(_), Problems).
test(a_real_day_gives_no_input_problem, fail) :-
    board_report_period_end(date(2027, 6, 30), input_problems(_)).
test(a_false_day_gives_no_date, fail) :-
    board_report_period_end(date(2027, 6, 31), date(_, _, _)).
test(the_day_before_profile_is_not_intimation_required, fail) :-
    dpdp_breach_intimation_profile_for(rule_seven_day_before_manner_not_prescribed, Profile),
    dpdp_breach_intimation_status(Profile, intimation_required).

cp_test_names([the_near_miss_verdicts_are_real_verdict_atoms, first_day_is_required, day_before_is_manner_not_prescribed, section_not_in_force_is_not_in_force, not_in_force_wins_over_a_false_fiduciary, not_data_fiduciary_is_not_required, not_breach_is_not_required, longer_period_allowed_is_the_longer_period, longer_period_refused_is_seventy_two_hours, longer_key_missing_in_force_is_asked, longer_key_missing_before_rule_seven_is_manner_not_prescribed, section_key_missing_is_asked, fiduciary_key_missing_is_asked, breach_key_missing_is_asked, aware_date_missing_is_asked, aware_date_missing_is_asked_before_a_referral, a_false_breach_settles_before_a_missing_aware_date, unsure_fiduciary_is_referred, unsure_breach_is_referred, both_unsure_refers_the_fiduciary_first, unknown_key_profile_has_input_problems, duplicate_key_is_a_duplicate, a_real_day_gives_a_date, a_false_day_gives_an_input_problem, the_baseline_profile_is_intimation_required]).
cp_test_fail_names([day_before_is_not_required, first_day_is_not_manner_not_prescribed, section_in_force_is_not_not_in_force, not_in_force_with_a_false_fiduciary_is_not_not_required, data_fiduciary_is_not_not_required, not_breach_does_not_cite_the_fiduciary_definition, longer_period_refused_is_not_the_longer_period, longer_period_allowed_is_not_seventy_two_hours, longer_key_missing_before_rule_seven_is_not_asked, section_key_present_is_not_asked, fiduciary_key_present_is_not_asked, breach_key_present_is_not_asked, aware_date_missing_is_not_referred, true_fiduciary_is_not_referred, both_unsure_does_not_refer_the_breach, clean_profile_has_no_input_problems, duplicate_key_is_not_also_wrong_type, a_real_day_gives_no_input_problem, a_false_day_gives_no_date, the_day_before_profile_is_not_intimation_required]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
