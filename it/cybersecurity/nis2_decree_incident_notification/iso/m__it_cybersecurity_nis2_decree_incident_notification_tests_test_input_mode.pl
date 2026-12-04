% SPDX-License-Identifier: EUPL-1.2
:- module(m__it_cybersecurity_nis2_decree_incident_notification_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__it_cybersecurity_nis2_decree_incident_notification_kernel, [nis2_decree_incident_notification_input_problems/2]).
:- use_module(m__it_cybersecurity_nis2_decree_incident_notification_nis2_decree_incident_notification, [nis2_decree_incident_notification_status/2, nis2_decree_incident_notification_status_values/1, incident_significance/3, incident_notification_duty/4, notification_content/4, notification_step_timeliness/5, report_period_end/5, report_deadline_met/6, voluntary_notification_possible/4]).
:- use_module(m__it_cybersecurity_nis2_decree_incident_notification_fixtures, [nis2_decree_incident_notification_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    nis2_decree_incident_notification_profile_for(notifiable_essential_entity, Profile),
    nis2_decree_incident_notification_status(Profile, notifiable).
test(bound_ground_holds) :-
    nis2_decree_incident_notification_profile_for(neither_class_entity, Profile),
    nis2_decree_incident_notification_status(Profile, not_notifiable(not_in_class)).
test(bound_duty_with_basis_and_citations) :-
    nis2_decree_incident_notification_profile_for(neither_class_entity, Profile),
    incident_notification_duty(Profile, not_notifiable(not_in_class), [], [_|_]).
test(a_fixture_profile_is_well_formed) :-
    nis2_decree_incident_notification_profile_for(notifiable_essential_entity, Profile),
    nis2_decree_incident_notification_input_problems(Profile, []).
test(an_empty_profile_is_well_formed) :-
    nis2_decree_incident_notification_input_problems([], []).
test(a_class_outside_the_enumeration_is_wrong_type) :-
    nis2_decree_incident_notification_input_problems([attribute(entity_class, big)], [wrong_type(entity_class)]).
test(unsure_is_not_a_crisp_value) :-
    nis2_decree_incident_notification_input_problems([attribute(trust_service_provider, unsure)], [wrong_type(trust_service_provider)]).
test(unsure_is_a_judgement_value) :-
    nis2_decree_incident_notification_input_problems([attribute(event_is_incident, unsure)], []).
test(a_bare_outside_fact_is_wrong_type) :-
    nis2_decree_incident_notification_input_problems([attribute(acn_terms_under_article_31_differ, false)], [wrong_type(acn_terms_under_article_31_differ)]).
test(an_attestation_of_three_arguments_is_wrong_type) :-
    nis2_decree_incident_notification_input_problems([attribute(article_25_obligations_apply_to_entity, attested(true, attestation(host, moment, stated)))], [wrong_type(article_25_obligations_apply_to_entity)]).
test(an_attested_outside_fact_is_well_formed) :-
    nis2_decree_incident_notification_input_problems([attribute(article_25_obligations_apply_to_entity, attested(false, attestation(host, moment, stated, none)))], []).
test(a_repeated_key_is_a_duplicate_whatever_its_values) :-
    nis2_decree_incident_notification_input_problems([attribute(event_is_incident, true), attribute(event_is_incident, 7)], [duplicate_key(event_is_incident)]).
test(an_unknown_key_is_named_once) :-
    nis2_decree_incident_notification_input_problems([attribute(colour, blue), attribute(colour, red)], [unknown_key(colour)]).
test(contract_problems_come_before_unknown_keys) :-
    nis2_decree_incident_notification_input_problems([attribute(colour, blue), attribute(entity_class, big)], [wrong_type(entity_class), unknown_key(colour)]).
test(a_number_as_key_is_unknown) :-
    nis2_decree_incident_notification_input_problems([attribute(7, true)], [unknown_key(7)]).
test(an_unbound_key_is_reported_as_given) :-
    nis2_decree_incident_notification_input_problems([attribute(UnboundKey, true)], Problems),
    Problems == [unknown_key(UnboundKey)].
test(an_unbound_value_is_wrong_type) :-
    nis2_decree_incident_notification_input_problems([attribute(entity_class, _UnboundValue)], Problems),
    Problems == [wrong_type(entity_class)].
test(an_atom_is_not_a_profile) :-
    nis2_decree_incident_notification_input_problems(profile, [wrong_type(profile)]).
test(an_unbound_profile_is_not_a_profile) :-
    nis2_decree_incident_notification_input_problems(_UnboundProfile, Problems),
    Problems == [wrong_type(profile)].
test(a_list_of_other_terms_is_not_a_profile) :-
    nis2_decree_incident_notification_input_problems([attribute(entity_class, neither), colour], [wrong_type(profile)]).
test(significance_reports_input_problems_first) :-
    incident_significance([attribute(event_is_incident, maybe)], input_problems([wrong_type(event_is_incident)]), []).
test(duty_reports_input_problems_with_empty_basis) :-
    incident_notification_duty([attribute(entity_class, big)], input_problems([wrong_type(entity_class)]), [], []).
test(timeliness_checks_both_arguments) :-
    notification_step_timeliness([], weekly, 5.0, input_problems([wrong_type(notification_step), wrong_type(hours_elapsed)]), []).
test(timeliness_zero_hours_is_allowed) :-
    notification_step_timeliness([attribute(step_without_undue_delay, true)], pre_notification, 0, on_time, _).
test(content_profile_problems_come_before_argument_problems) :-
    notification_content([attribute(colour, blue)], monthly_report, input_problems([unknown_key(colour), wrong_type(content_step)]), []).
test(the_year_ten_thousand_is_not_an_input_date) :-
    report_period_end([], final_report, date(10000, 1, 1), input_problems([wrong_type(start_date)]), []).
test(a_day_that_does_not_exist_is_not_a_date) :-
    report_period_end([], final_report, date(2027, 2, 29), input_problems([wrong_type(start_date)]), []).
test(deadline_arguments_in_order) :-
    report_deadline_met([attribute(colour, blue)], weekly, date(2027, 2, 29), date(2027, 1, 1), input_problems([unknown_key(colour), wrong_type(report_step), wrong_type(start_date)]), []).
test(a_float_year_is_not_a_date) :-
    report_deadline_met([], final_report, date(2027, 1, 1), date(2027.0, 1, 1), input_problems([wrong_type(action_date)]), []).
test(voluntary_profile_that_is_not_a_list) :-
    voluntary_notification_possible(profile, near_miss, input_problems([wrong_type(profile)]), []).
test(voluntary_unknown_subject) :-
    voluntary_notification_possible([], ransom, input_problems([wrong_type(subject)]), []).

test(every_other_bound_status_is_rejected, fail) :-
    nis2_decree_incident_notification_profile_for(notifiable_essential_entity, Profile),
    nis2_decree_incident_notification_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, notifiable),
    nis2_decree_incident_notification_status(Profile, Other).
test(bound_wrong_ground_is_rejected, fail) :-
    nis2_decree_incident_notification_profile_for(neither_class_entity, Profile),
    nis2_decree_incident_notification_status(Profile, not_notifiable(not_under_italian_jurisdiction)).
test(bound_significance_is_rejected_when_wrong, fail) :-
    nis2_decree_incident_notification_profile_for(notifiable_essential_entity, Profile),
    incident_significance(Profile, not_significant, _).

cp_test_names([status_holds_with_the_verdict_bound, bound_ground_holds, bound_duty_with_basis_and_citations, a_fixture_profile_is_well_formed, an_empty_profile_is_well_formed, a_class_outside_the_enumeration_is_wrong_type, unsure_is_not_a_crisp_value, unsure_is_a_judgement_value, a_bare_outside_fact_is_wrong_type, an_attestation_of_three_arguments_is_wrong_type, an_attested_outside_fact_is_well_formed, a_repeated_key_is_a_duplicate_whatever_its_values, an_unknown_key_is_named_once, contract_problems_come_before_unknown_keys, a_number_as_key_is_unknown, an_unbound_key_is_reported_as_given, an_unbound_value_is_wrong_type, an_atom_is_not_a_profile, an_unbound_profile_is_not_a_profile, a_list_of_other_terms_is_not_a_profile, significance_reports_input_problems_first, duty_reports_input_problems_with_empty_basis, timeliness_checks_both_arguments, timeliness_zero_hours_is_allowed, content_profile_problems_come_before_argument_problems, the_year_ten_thousand_is_not_an_input_date, a_day_that_does_not_exist_is_not_a_date, deadline_arguments_in_order, a_float_year_is_not_a_date, voluntary_profile_that_is_not_a_list, voluntary_unknown_subject]).
cp_test_fail_names([every_other_bound_status_is_rejected, bound_wrong_ground_is_rejected, bound_significance_is_rejected_when_wrong]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
