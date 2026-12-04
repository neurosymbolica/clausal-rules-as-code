% SPDX-License-Identifier: EUPL-1.2
:- module(m__nl_cybersecurity_cbw_incident_reporting_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_cbw_incident_reporting, [cbw_incident_reporting_status/2, cbw_incident_reporting_status_values/1, incident_reporting_duty/4, incident_significance/4, reporting_step_timeliness/5, report_period_end/5, report_deadline_met/6, report_content/4, voluntary_report_possible/4]).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_kernel, [cbw_incident_reporting_input_problems/2]).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_fixtures, [cbw_incident_reporting_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    cbw_incident_reporting_profile_for(reportable_essential_entity, Profile),
    cbw_incident_reporting_status(Profile, report_required).
test(a_bound_ground_holds_with_its_citations) :-
    cbw_incident_reporting_profile_for(neither_class_entity, Profile),
    incident_reporting_duty(Profile, not_reportable(not_in_class), [], [cite(nl_cbw_25_1)|_]).
test(a_bound_significance_holds_with_its_basis) :-
    incident_significance([attribute(event_is_incident, true), attribute(severe_operational_disruption_or_financial_loss, false), attribute(considerable_damage_to_other_entities, true), attribute(significance_criteria_not_pinned_apply, attested(false, attestation(host, moment, statement, none)))], significant, [outside_fact(significance_criteria_not_pinned_apply, attested(false, attestation(host, moment, statement, none)))], _).
test(a_bound_period_end_holds) :-
    report_period_end([], final_report, date(2027, 1, 31), ends(date(2027, 2, 28)), [cite(nl_cbw_29_1)]).
test(a_well_formed_profile_has_no_problem) :-
    cbw_incident_reporting_profile_for(reportable_essential_entity, Profile),
    cbw_incident_reporting_input_problems(Profile, []).
test(the_empty_profile_has_no_problem) :-
    cbw_incident_reporting_input_problems([], []).
test(an_unknown_key_is_named) :-
    cbw_incident_reporting_input_problems([attribute(colour, red)], [unknown_key(colour)]).
test(the_value_of_an_unknown_key_is_never_checked) :-
    cbw_incident_reporting_input_problems([attribute(colour, 7.5)], [unknown_key(colour)]).
test(a_repeated_unknown_key_is_named_once) :-
    cbw_incident_reporting_input_problems([attribute(colour, red), attribute(colour, blue)], [unknown_key(colour)]).
test(a_number_key_is_unknown) :-
    cbw_incident_reporting_input_problems([attribute(7, true)], [unknown_key(7)]).
test(a_repeated_contract_key_is_a_duplicate_only) :-
    cbw_incident_reporting_input_problems([attribute(root_name_server, true), attribute(root_name_server, maybe)], [duplicate_key(root_name_server)]).
test(unsure_is_not_a_crisp_value) :-
    cbw_incident_reporting_input_problems([attribute(event_is_incident, unsure)], [wrong_type(event_is_incident)]).
test(unsure_is_a_judgement_value) :-
    cbw_incident_reporting_input_problems([attribute(threat_notice_needed, unsure)], []).
test(a_bare_boolean_is_not_an_outside_fact) :-
    cbw_incident_reporting_input_problems([attribute(equivalent_sector_specific_union_reporting_act, true)], [wrong_type(equivalent_sector_specific_union_reporting_act)]).
test(an_attestation_needs_four_arguments) :-
    cbw_incident_reporting_input_problems([attribute(significance_criteria_not_pinned_apply, attested(true, attestation(host, moment, statement)))], [wrong_type(significance_criteria_not_pinned_apply)]).
test(an_unbound_value_is_a_wrong_type) :-
    cbw_incident_reporting_input_problems([attribute(root_name_server, _)], [wrong_type(root_name_server)]).
test(problems_follow_the_contract_order_then_unknown_keys) :-
    cbw_incident_reporting_input_problems([attribute(zeta, red), attribute(root_name_server, true), attribute(entity_class, essential), attribute(root_name_server, false)], [wrong_type(entity_class), duplicate_key(root_name_server), unknown_key(zeta)]).
test(a_term_that_is_not_a_list_is_not_a_profile) :-
    cbw_incident_reporting_input_problems(nonsense, [wrong_type(profile)]).
test(an_unbound_profile_gives_one_answer) :-
    findall(Problems, cbw_incident_reporting_input_problems(_, Problems), AllProblems),
    AllProblems == [[wrong_type(profile)]].
test(a_list_with_a_stray_element_is_not_a_profile) :-
    cbw_incident_reporting_input_problems([attribute(root_name_server, true), stray], [wrong_type(profile)]).
test(a_partial_list_is_not_a_profile) :-
    cbw_incident_reporting_input_problems([attribute(root_name_server, true)|_], [wrong_type(profile)]).
test(a_profile_problem_blocks_the_duty_answer) :-
    incident_reporting_duty([attribute(entity_class, essential)], input_problems([wrong_type(entity_class)]), [], []).
test(a_negative_hour_count_is_a_wrong_type) :-
    reporting_step_timeliness([], early_warning, -1, input_problems([wrong_type(hours_elapsed)]), []).
test(a_float_hour_count_is_a_wrong_type) :-
    reporting_step_timeliness([], early_warning, 5.0, input_problems([wrong_type(hours_elapsed)]), []).
test(zero_hours_is_allowed) :-
    reporting_step_timeliness([attribute(early_warning_without_delay_or_not_possible_earlier, true)], early_warning, 0, on_time, [cite(nl_cbw_26_1)]).
test(argument_problems_follow_the_profile_problem) :-
    reporting_step_timeliness(nonsense, monthly, -1, input_problems([wrong_type(profile), wrong_type(timed_step), wrong_type(hours_elapsed)]), []).
test(an_unbound_report_step_is_a_wrong_type) :-
    report_content([], _, input_problems([wrong_type(report_step)]), []).
test(a_false_leap_day_is_not_a_start_date) :-
    report_period_end([], final_report, date(2027, 2, 29), input_problems([wrong_type(start_date)]), []).
test(the_year_10000_is_not_an_input_date) :-
    report_period_end([], final_report, date(10000, 1, 1), input_problems([wrong_type(start_date)]), []).
test(a_float_year_is_not_a_date) :-
    report_deadline_met([], final_report, date(2027, 1, 1), date(2027.0, 1, 1), input_problems([wrong_type(action_date)]), []).
test(the_date_argument_problems_come_in_argument_order) :-
    report_deadline_met([], weekly, nonsense, date(2027, 13, 1), input_problems([wrong_type(month_step), wrong_type(start_date), wrong_type(action_date)]), []).
test(an_unknown_subject_is_a_wrong_type) :-
    voluntary_report_possible([], rumour, input_problems([wrong_type(subject)]), []).

test(every_other_bound_status_is_rejected, fail) :-
    cbw_incident_reporting_profile_for(reportable_essential_entity, Profile),
    cbw_incident_reporting_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, report_required),
    cbw_incident_reporting_status(Profile, Other).
test(a_bound_wrong_ground_is_rejected, fail) :-
    cbw_incident_reporting_profile_for(neither_class_entity, Profile),
    incident_reporting_duty(Profile, not_reportable(out_of_scope_article_4), _, _).
test(a_bound_wrong_period_end_is_rejected, fail) :-
    report_period_end([], final_report, date(2027, 1, 31), ends(date(2027, 2, 31)), _).

cp_test_names([status_holds_with_the_verdict_bound, a_bound_ground_holds_with_its_citations, a_bound_significance_holds_with_its_basis, a_bound_period_end_holds, a_well_formed_profile_has_no_problem, the_empty_profile_has_no_problem, an_unknown_key_is_named, the_value_of_an_unknown_key_is_never_checked, a_repeated_unknown_key_is_named_once, a_number_key_is_unknown, a_repeated_contract_key_is_a_duplicate_only, unsure_is_not_a_crisp_value, unsure_is_a_judgement_value, a_bare_boolean_is_not_an_outside_fact, an_attestation_needs_four_arguments, an_unbound_value_is_a_wrong_type, problems_follow_the_contract_order_then_unknown_keys, a_term_that_is_not_a_list_is_not_a_profile, an_unbound_profile_gives_one_answer, a_list_with_a_stray_element_is_not_a_profile, a_partial_list_is_not_a_profile, a_profile_problem_blocks_the_duty_answer, a_negative_hour_count_is_a_wrong_type, a_float_hour_count_is_a_wrong_type, zero_hours_is_allowed, argument_problems_follow_the_profile_problem, an_unbound_report_step_is_a_wrong_type, a_false_leap_day_is_not_a_start_date, the_year_10000_is_not_an_input_date, a_float_year_is_not_a_date, the_date_argument_problems_come_in_argument_order, an_unknown_subject_is_a_wrong_type]).
cp_test_fail_names([every_other_bound_status_is_rejected, a_bound_wrong_ground_is_rejected, a_bound_wrong_period_end_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
