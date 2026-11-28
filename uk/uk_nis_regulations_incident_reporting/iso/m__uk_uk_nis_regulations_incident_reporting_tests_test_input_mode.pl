% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_nis_regulations_incident_reporting_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_uk_nis_regulations_incident_reporting, [incident_significance/3, incident_reporting_steps/2, reporting_step_timeliness/4, uk_nis_regulations_incident_reporting_status/2, uk_nis_regulations_incident_reporting_status_values/1]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_fixtures, [uk_nis_regulations_incident_reporting_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    uk_nis_regulations_incident_reporting_status(Profile, significant).
test(provider_status_bound_with_its_citations) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_substantial_with_information, Profile),
    incident_significance(Profile, significant, [cite(uk_si_2018_506_reg_12_3), cite(uk_si_2018_506_reg_12_7)]).
test(missing_class_bound_partially) :-
    uk_nis_regulations_incident_reporting_profile_for(class_absent_no_duty, Profile),
    incident_significance(Profile, indeterminate(MissingKeys), []),
    MissingKeys == [entity_class].
test(no_step_bound_as_the_empty_list) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_substantial_without_information, Profile),
    incident_reporting_steps(Profile, []).
test(due_step_bound_with_its_recipient) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    incident_reporting_steps(Profile, [step_due(incident_notification, Recipient, hours_after_awareness(72), _)]),
    Recipient == designated_competent_authority.
test(on_time_bound_at_the_limit) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    reporting_step_timeliness(Profile, incident_notification, 72, on_time).
test(late_requirement_read_out_partially_bound) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_substantial_without_information, Profile),
    reporting_step_timeliness(Profile, incident_notification, 10, late(Requirement)),
    Requirement == without_undue_delay.
test(key_order_does_not_change_the_answer) :-
    findall(Status - Citations, incident_significance([attribute(significant_impact_on_continuity_of_essential_service, true), attribute(entity_class, operator_of_essential_services)], Status, Citations), Answers),
    Answers == [significant - [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_2)]].
test(a_key_of_the_other_class_is_not_read) :-
    findall(Status, incident_significance([attribute(entity_class, operator_of_essential_services), attribute(significant_impact_on_continuity_of_essential_service, false), attribute(substantial_impact_on_provision_of_digital_service, unsure)], Status, _), Answers),
    Answers == [not_significant].
test(a_key_outside_the_query_is_still_checked) :-
    findall(Result, reporting_step_timeliness([attribute(entity_class, operator_of_essential_services), attribute(operator_notification_without_undue_delay, true), attribute(substantial_impact_on_provision_of_digital_service, maybe)], incident_notification, 10, Result), Answers),
    Answers == [input_problems([wrong_type(substantial_impact_on_provision_of_digital_service)])].
test(an_unbound_profile_is_an_input_problem) :-
    findall(Status - Citations, incident_significance(_, Status, Citations), Answers),
    Answers == [input_problems([wrong_type(profile)]) - []].
test(an_atom_profile_is_an_input_problem) :-
    findall(Steps, incident_reporting_steps(not_a_profile, Steps), Answers),
    Answers == [input_problems([wrong_type(profile)])].
test(an_unbound_step_is_an_input_problem) :-
    findall(Result, reporting_step_timeliness([], _, 10, Result), Answers),
    Answers == [input_problems([wrong_type(step)])].
test(a_negative_hour_count_is_an_input_problem) :-
    findall(Result, reporting_step_timeliness([], incident_notification, -1, Result), Answers),
    Answers == [input_problems([wrong_type(hours_elapsed)])].
test(a_large_hour_count_has_no_upper_bound) :-
    findall(Result, reporting_step_timeliness([], incident_notification, 1000000, Result), Answers),
    Answers == [late(hour_limit)].
test(an_unbound_key_is_named_unknown) :-
    findall(Steps, incident_reporting_steps([attribute(_, true)], Steps), [input_problems([unknown_key(Named)])]),
    var(Named).

test(the_bound_opposite_status_is_rejected, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    uk_nis_regulations_incident_reporting_status(Profile, not_significant).
test(every_other_bound_status_is_rejected, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_not_substantial, Profile),
    findall(Status, uk_nis_regulations_incident_reporting_status(Profile, Status), [BaselineStatus]),
    uk_nis_regulations_incident_reporting_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    uk_nis_regulations_incident_reporting_status(Profile, Other).
test(operator_citations_are_not_the_provider_citations, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    incident_significance(Profile, significant, [cite(uk_si_2018_506_reg_12_3), cite(uk_si_2018_506_reg_12_7)]).
test(no_step_is_not_a_due_step, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_substantial_without_information, Profile),
    incident_reporting_steps(Profile, [_]).
test(on_time_bound_one_hour_past_the_limit_is_rejected, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    reporting_step_timeliness(Profile, incident_notification, 73, on_time).

cp_test_names([status_holds_with_the_verdict_bound, provider_status_bound_with_its_citations, missing_class_bound_partially, no_step_bound_as_the_empty_list, due_step_bound_with_its_recipient, on_time_bound_at_the_limit, late_requirement_read_out_partially_bound, key_order_does_not_change_the_answer, a_key_of_the_other_class_is_not_read, a_key_outside_the_query_is_still_checked, an_unbound_profile_is_an_input_problem, an_atom_profile_is_an_input_problem, an_unbound_step_is_an_input_problem, a_negative_hour_count_is_an_input_problem, a_large_hour_count_has_no_upper_bound, an_unbound_key_is_named_unknown]).
cp_test_fail_names([the_bound_opposite_status_is_rejected, every_other_bound_status_is_rejected, operator_citations_are_not_the_provider_citations, no_step_is_not_a_due_step, on_time_bound_one_hour_past_the_limit_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
