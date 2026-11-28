% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_deadlines_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_nis2_incident_report_deadlines_nis2_incident_report_deadlines, [decide_nis2_incident_report_deadlines/2, nis2_incident_report_deadlines_status/2, nis2_incident_report_deadlines_checklist/2, nis2_incident_report_deadlines_decision_resolvable/1, nis2_incident_report_deadlines_status_values/1, report_period_end/6, report_deadline_met/8]).
:- use_module(m__eu_nis2_incident_report_deadlines_fixtures, [nis2_incident_report_deadlines_subject/1, nis2_incident_report_deadlines_profile_for/2, nis2_incident_report_deadlines_assess/2]).
:- use_module(m__eu_nis2_incident_report_deadlines_kernel, [nis2_incident_report_deadlines_input_problems/2]).
:- use_module(m__eu_nis2_incident_report_deadlines_queries, [nis2_incident_report_deadlines_what_if/4, nis2_incident_report_deadlines_profile_keys/1]).

expected_status(early_warning_end, ends(period_end(date(2025, 3, 15), 10))).
expected_status(early_warning_end_from_the_last_hour, ends(period_end(date(2025, 3, 15), 23))).
expected_status(notification_end_ordinary, ends(period_end(date(2025, 3, 17), 10))).
expected_status(notification_end_trust_service, ends(period_end(date(2025, 3, 15), 10))).
expected_status(notification_end_missing_key, indeterminate([trust_service_provider_incident_affects_trust_services])).
expected_status(notification_end_past_year_9999, ends(period_end(date(10000, 1, 3), 23))).
expected_status(final_report_end_plain, ends(period_end(date(2025, 4, 14), 24))).
expected_status(final_report_end_short_month, ends(period_end(date(2025, 2, 28), 24))).
expected_status(final_report_end_leap_month, ends(period_end(date(2024, 2, 29), 24))).
expected_status(progress_report_end_saturday_move, ends(period_end(date(2025, 4, 14), 24))).
expected_status(final_report_after_handling_end_holiday_move, ends(period_end(date(2025, 4, 15), 24))).
expected_status(final_report_after_handling_end_other_holiday, ends(period_end(date(2025, 4, 14), 24))).
expected_status(final_report_end_two_working_days, ends(period_end(date(2025, 4, 16), 24))).
expected_status(final_report_end_two_working_days_control, ends(period_end(date(2025, 4, 15), 24))).
expected_status(final_report_end_past_year_9999, ends(period_end(date(10000, 1, 17), 24))).
expected_status(final_report_end_missing_holidays, indeterminate([public_holidays])).
expected_status(period_end_unknown_step, input_problems([wrong_type(step)])).
expected_status(early_warning_at_the_last_hour, met).
expected_status(early_warning_one_hour_late, not_met).
expected_status(notification_within_24_hours, met).
expected_status(notification_between_limits_missing_key, indeterminate([trust_service_provider_incident_affects_trust_services])).
expected_status(notification_between_limits_ordinary, met).
expected_status(notification_between_limits_trust_service, not_met).
expected_status(notification_at_the_72_hour_limit, met).
expected_status(notification_after_72_hours, not_met).
expected_status(final_report_on_the_earliest_last_day, met).
expected_status(final_report_after_the_earliest_missing_holidays, indeterminate([public_holidays])).
expected_status(final_report_after_the_earliest_no_holidays, not_met).
expected_status(final_report_on_the_moved_last_day, met).
expected_status(final_report_after_the_moved_last_day, not_met).
expected_status(deadline_bad_action_hour, input_problems([wrong_type(action_hour)])).
expected_status(deadline_profile_not_a_list, input_problems([wrong_type(profile)])).

subject_has_expected_status(Subject) :-
    expected_status(Subject, Expected),
    findall(Status, nis2_incident_report_deadlines_assess(Subject, nis2_incident_report_deadlines_verdict(Status, _)), Statuses),
    Statuses == [Expected].

subject_citations_fit(Subject) :-
    nis2_incident_report_deadlines_assess(Subject, nis2_incident_report_deadlines_verdict(Status, Citations)),
    citations_fit(Status, Citations).

citations_fit(ends(_), [_|_]).
citations_fit(met, [_|_]).
citations_fit(not_met, [_|_]).
citations_fit(indeterminate(_), []).
citations_fit(input_problems(_), []).

subject_status_is_a_status_value(Subject) :-
    nis2_incident_report_deadlines_status_values(StatusValues),
    nis2_incident_report_deadlines_assess(Subject, nis2_incident_report_deadlines_verdict(Status, _)),
    functor(Status, Name, _),
    member(Name, StatusValues).

subject_profile_resolves(Subject) :-
    findall(Profile, nis2_incident_report_deadlines_profile_for(Subject, Profile), Profiles),
    length(Profiles, 1).

test(every_fixture_subject_has_its_expected_status) :-
    findall(Subject, nis2_incident_report_deadlines_subject(Subject), Subjects),
    length(Subjects, Count),
    Count >= 30,
    maplist(subject_has_expected_status, Subjects).
test(every_fixture_subject_has_fitting_citations) :-
    findall(Subject, nis2_incident_report_deadlines_subject(Subject), Subjects),
    maplist(subject_citations_fit, Subjects).
test(every_fixture_status_is_a_status_value) :-
    findall(Subject, nis2_incident_report_deadlines_subject(Subject), Subjects),
    maplist(subject_status_is_a_status_value, Subjects).
test(every_fixture_subject_has_one_profile) :-
    findall(Subject, nis2_incident_report_deadlines_subject(Subject), Subjects),
    maplist(subject_profile_resolves, Subjects).
test(every_subject_is_registered_once) :-
    findall(Subject, nis2_incident_report_deadlines_subject(Subject), Subjects),
    sort(Subjects, Distinct),
    length(Subjects, Count),
    length(Distinct, Count).
test(the_last_hour_early_warning_is_met) :-
    nis2_incident_report_deadlines_assess(early_warning_at_the_last_hour, nis2_incident_report_deadlines_verdict(met, _)).
test(an_early_warning_one_hour_late_is_not_met) :-
    nis2_incident_report_deadlines_assess(early_warning_one_hour_late, nis2_incident_report_deadlines_verdict(not_met, _)).
test(a_notification_at_the_72_hour_limit_is_met) :-
    nis2_incident_report_deadlines_assess(notification_at_the_72_hour_limit, nis2_incident_report_deadlines_verdict(met, _)).
test(a_notification_after_72_hours_is_not_met) :-
    nis2_incident_report_deadlines_assess(notification_after_72_hours, nis2_incident_report_deadlines_verdict(not_met, _)).
test(an_ordinary_notification_between_the_limits_is_met) :-
    nis2_incident_report_deadlines_assess(notification_between_limits_ordinary, nis2_incident_report_deadlines_verdict(met, _)).
test(a_trust_service_notification_between_the_limits_is_not_met) :-
    nis2_incident_report_deadlines_assess(notification_between_limits_trust_service, nis2_incident_report_deadlines_verdict(not_met, _)).
test(a_final_report_on_the_moved_last_day_is_met) :-
    nis2_incident_report_deadlines_assess(final_report_on_the_moved_last_day, nis2_incident_report_deadlines_verdict(met, _)).
test(a_final_report_after_the_moved_last_day_is_not_met) :-
    nis2_incident_report_deadlines_assess(final_report_after_the_moved_last_day, nis2_incident_report_deadlines_verdict(not_met, _)).
test(the_stretch_and_its_control_differ_by_one_day) :-
    nis2_incident_report_deadlines_assess(final_report_end_two_working_days, nis2_incident_report_deadlines_verdict(ends(period_end(date(2025, 4, 16), 24)), _)),
    nis2_incident_report_deadlines_assess(final_report_end_two_working_days_control, nis2_incident_report_deadlines_verdict(ends(period_end(date(2025, 4, 15), 24)), _)).
test(the_early_warning_end_and_its_citation) :-
    findall(Result - Citations, report_period_end([], early_warning, date(2025, 3, 14), 10, Result, Citations), Answers),
    Answers == [ends(period_end(date(2025, 3, 15), 10)) - [cite(eu_dir_2022_2555_art_23_4_a)]].
test(the_progress_report_cites_points_d_and_e) :-
    report_period_end([attribute(public_holidays, [])], progress_report, date(2025, 3, 12), 0, ends(period_end(date(2025, 4, 14), 24)), Citations),
    clausal_msort(Citations, Sorted),
    clausal_msort([cite(eu_dir_2022_2555_art_23_4_d), cite(eu_dir_2022_2555_art_23_4_e), cite(eu_reg_1971_1182_art_2_1), cite(eu_reg_1971_1182_art_2_2), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_1971_1182_art_3_3), cite(eu_reg_1971_1182_art_3_4), cite(eu_reg_1971_1182_art_3_5)], Sorted).
test(a_notification_answer_cites_the_two_limits) :-
    findall(Result - Citations, report_deadline_met([], incident_notification, date(2025, 3, 14), 10, date(2025, 3, 15), 9, Result, Citations), Answers),
    Answers == [met - [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_b)]].
test(a_missing_holiday_list_is_named_with_no_citation) :-
    findall(Result - Citations, report_deadline_met([], final_report, date(2025, 3, 12), 0, date(2025, 4, 15), 0, Result, Citations), Answers),
    Answers == [indeterminate([public_holidays]) - []].
test(bad_arguments_follow_the_profile_problems) :-
    report_deadline_met([attribute(colour, red)], annual_report, date(2025, 2, 30), 10, date(2025, 3, 15), 24, input_problems([unknown_key(colour), wrong_type(step), wrong_type(anchor_date), wrong_type(action_hour)]), []).
test(a_good_profile_has_no_input_problem) :-
    nis2_incident_report_deadlines_input_problems([attribute(trust_service_provider_incident_affects_trust_services, true), attribute(public_holidays, [date(2025, 12, 25)])], []).
test(a_repeated_key_is_a_duplicate_and_an_unknown_key_follows) :-
    nis2_incident_report_deadlines_input_problems([attribute(colour, _), attribute(public_holidays, []), attribute(public_holidays, [])], [duplicate_key(public_holidays), unknown_key(colour)]).
test(a_wrong_crisp_value_is_wrong_type) :-
    nis2_incident_report_deadlines_input_problems([attribute(trust_service_provider_incident_affects_trust_services, yes)], [wrong_type(trust_service_provider_incident_affects_trust_services)]).
test(a_list_with_a_non_attribute_is_not_a_profile) :-
    nis2_incident_report_deadlines_input_problems([attribute(public_holidays, []), colour], [wrong_type(profile)]).
test(the_status_projection_gives_the_result) :-
    nis2_incident_report_deadlines_status(period_end_case([attribute(public_holidays, [])], final_report, date(2025, 1, 31), 0), ends(period_end(date(2025, 2, 28), 24))).
test(the_checklist_has_one_cited_row) :-
    nis2_incident_report_deadlines_checklist(deadline_case([], early_warning, date(2025, 3, 14), 10, date(2025, 3, 15), 10), [item(report_step, not_met, [cite(eu_dir_2022_2555_art_23_4_a)])]).
test(the_checklist_is_not_empty_for_a_missing_key) :-
    nis2_incident_report_deadlines_checklist(period_end_case([], incident_notification, date(2025, 3, 14), 10), [_FirstItem|_OtherItems]).
test(a_decision_is_resolvable) :-
    nis2_incident_report_deadlines_decision_resolvable(period_end_case([], early_warning, date(2025, 3, 14), 10)).
test(the_decision_gives_one_verdict) :-
    findall(Verdict, decide_nis2_incident_report_deadlines(deadline_case([], final_report, date(2025, 3, 12), 0, date(2025, 4, 14), 23), Verdict), Verdicts),
    length(Verdicts, 1).
test(what_if_the_key_flips_the_notification) :-
    nis2_incident_report_deadlines_what_if(deadline_case([], incident_notification, date(2025, 3, 14), 10, date(2025, 3, 16), 10), trust_service_provider_incident_affects_trust_services, true, not_met),
    nis2_incident_report_deadlines_what_if(deadline_case([], incident_notification, date(2025, 3, 14), 10, date(2025, 3, 16), 10), trust_service_provider_incident_affects_trust_services, false, met).
test(the_profile_keys_are_the_contract_keys) :-
    nis2_incident_report_deadlines_profile_keys([trust_service_provider_incident_affects_trust_services, public_holidays]).

test(the_last_hour_early_warning_is_not_late, fail) :-
    nis2_incident_report_deadlines_assess(early_warning_at_the_last_hour, nis2_incident_report_deadlines_verdict(not_met, _)).
test(an_early_warning_one_hour_late_is_not_met_control, fail) :-
    nis2_incident_report_deadlines_assess(early_warning_one_hour_late, nis2_incident_report_deadlines_verdict(met, _)).
test(a_notification_after_72_hours_is_never_met, fail) :-
    nis2_incident_report_deadlines_assess(notification_after_72_hours, nis2_incident_report_deadlines_verdict(met, _)).
test(a_trust_service_notification_between_the_limits_is_never_met, fail) :-
    nis2_incident_report_deadlines_assess(notification_between_limits_trust_service, nis2_incident_report_deadlines_verdict(met, _)).
test(a_final_report_after_the_moved_last_day_is_never_met, fail) :-
    nis2_incident_report_deadlines_assess(final_report_after_the_moved_last_day, nis2_incident_report_deadlines_verdict(met, _)).

cp_test_names([every_fixture_subject_has_its_expected_status, every_fixture_subject_has_fitting_citations, every_fixture_status_is_a_status_value, every_fixture_subject_has_one_profile, every_subject_is_registered_once, the_last_hour_early_warning_is_met, an_early_warning_one_hour_late_is_not_met, a_notification_at_the_72_hour_limit_is_met, a_notification_after_72_hours_is_not_met, an_ordinary_notification_between_the_limits_is_met, a_trust_service_notification_between_the_limits_is_not_met, a_final_report_on_the_moved_last_day_is_met, a_final_report_after_the_moved_last_day_is_not_met, the_stretch_and_its_control_differ_by_one_day, the_early_warning_end_and_its_citation, the_progress_report_cites_points_d_and_e, a_notification_answer_cites_the_two_limits, a_missing_holiday_list_is_named_with_no_citation, bad_arguments_follow_the_profile_problems, a_good_profile_has_no_input_problem, a_repeated_key_is_a_duplicate_and_an_unknown_key_follows, a_wrong_crisp_value_is_wrong_type, a_list_with_a_non_attribute_is_not_a_profile, the_status_projection_gives_the_result, the_checklist_has_one_cited_row, the_checklist_is_not_empty_for_a_missing_key, a_decision_is_resolvable, the_decision_gives_one_verdict, what_if_the_key_flips_the_notification, the_profile_keys_are_the_contract_keys]).
cp_test_fail_names([the_last_hour_early_warning_is_not_late, an_early_warning_one_hour_late_is_not_met_control, a_notification_after_72_hours_is_never_met, a_trust_service_notification_between_the_limits_is_never_met, a_final_report_after_the_moved_last_day_is_never_met]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
