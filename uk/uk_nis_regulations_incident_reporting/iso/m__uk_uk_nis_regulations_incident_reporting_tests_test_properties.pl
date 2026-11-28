% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_nis_regulations_incident_reporting_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_uk_nis_regulations_incident_reporting, [decide_uk_nis_regulations_incident_reporting/2, incident_significance/3, incident_reporting_steps/2, reporting_step_timeliness/4]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_kernel, [uk_nis_regulations_incident_reporting_input_problems/2]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_fixtures, [uk_nis_regulations_incident_reporting_subject/1, uk_nis_regulations_incident_reporting_profile_for/2]).

subject_profile(Subject, Profile) :-
    uk_nis_regulations_incident_reporting_subject(Subject),
    uk_nis_regulations_incident_reporting_profile_for(Subject, Profile).

query_answers(verdict, Profile, Answers) :-
    findall(Verdict, decide_uk_nis_regulations_incident_reporting(Profile, Verdict), Answers).
query_answers(significance, Profile, Answers) :-
    findall(Status - Citations, incident_significance(Profile, Status, Citations), Answers).
query_answers(steps, Profile, Answers) :-
    findall(Steps, incident_reporting_steps(Profile, Steps), Answers).
query_answers(timeliness_at_zero, Profile, Answers) :-
    findall(Result, reporting_step_timeliness(Profile, incident_notification, 0, Result), Answers).
query_answers(timeliness_at_limit, Profile, Answers) :-
    findall(Result, reporting_step_timeliness(Profile, incident_notification, 72, Result), Answers).
query_answers(timeliness_past_limit, Profile, Answers) :-
    findall(Result, reporting_step_timeliness(Profile, incident_notification, 73, Result), Answers).

single_answer_subject(Query, Subject) :-
    subject_profile(Subject, Profile),
    query_answers(Query, Profile, [_]).

exactly_one_answer_everywhere(Query) :-
    findall(Subject, uk_nis_regulations_incident_reporting_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, single_answer_subject(Query, Subject), SingleSubjects),
    sort(SingleSubjects, SubjectSet).

several_answers_somewhere(Query) :-
    subject_profile(_, Profile),
    query_answers(Query, Profile, Answers),
    length(Answers, Count),
    dif(Count, 1).

test(totality_every_subject_classifies) :-
    exactly_one_answer_everywhere(verdict).
test(determinism_incident_significance) :-
    exactly_one_answer_everywhere(significance).
test(determinism_incident_reporting_steps) :-
    exactly_one_answer_everywhere(steps).
test(determinism_timeliness_at_zero_hours) :-
    exactly_one_answer_everywhere(timeliness_at_zero).
test(determinism_timeliness_at_the_limit) :-
    exactly_one_answer_everywhere(timeliness_at_limit).
test(determinism_timeliness_past_the_limit) :-
    exactly_one_answer_everywhere(timeliness_past_limit).
test(final_status_carries_citations) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    incident_significance(Profile, significant, [_|_]).
test(a_steps_list_can_hold_one_term) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_substantial_with_information, Profile),
    incident_reporting_steps(Profile, [_]).
test(an_operator_step_goes_to_the_competent_authority) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    incident_reporting_steps(Profile, [step_due(_, designated_competent_authority, _, _)]).
test(a_well_formed_subject_is_late_past_the_limit) :-
    uk_nis_regulations_incident_reporting_profile_for(class_absent_no_duty, Profile),
    reporting_step_timeliness(Profile, incident_notification, 73, late(hour_limit)).

test(no_subject_gives_several_significance_answers, fail) :-
    several_answers_somewhere(significance).
test(no_subject_gives_several_steps_answers, fail) :-
    several_answers_somewhere(steps).
test(no_subject_gives_several_timeliness_answers, fail) :-
    several_answers_somewhere(timeliness_at_limit).
test(non_final_status_has_no_citation, fail) :-
    subject_profile(_, Profile),
    incident_significance(Profile, Status, Citations),
    dif(Status, significant),
    dif(Status, not_significant),
    dif(Citations, []).
test(no_steps_list_holds_two_terms, fail) :-
    subject_profile(_, Profile),
    incident_reporting_steps(Profile, [_, _|_]).
test(no_due_step_has_another_limit, fail) :-
    subject_profile(_, Profile),
    incident_reporting_steps(Profile, [step_due(_, _, Limit, _)]),
    dif(Limit, hours_after_awareness(72)).
test(no_operator_step_goes_to_the_information_commission, fail) :-
    subject_profile(_, Profile),
    member(attribute(entity_class, operator_of_essential_services), Profile),
    incident_reporting_steps(Profile, [step_due(_, information_commission, _, _)]).
test(no_provider_step_goes_to_the_competent_authority, fail) :-
    subject_profile(_, Profile),
    member(attribute(entity_class, relevant_digital_service_provider), Profile),
    incident_reporting_steps(Profile, [step_due(_, designated_competent_authority, _, _)]).
test(no_well_formed_subject_escapes_the_hour_limit, fail) :-
    subject_profile(_, Profile),
    uk_nis_regulations_incident_reporting_input_problems(Profile, []),
    reporting_step_timeliness(Profile, incident_notification, 73, Result),
    dif(Result, late(hour_limit)).

cp_test_names([totality_every_subject_classifies, determinism_incident_significance, determinism_incident_reporting_steps, determinism_timeliness_at_zero_hours, determinism_timeliness_at_the_limit, determinism_timeliness_past_the_limit, final_status_carries_citations, a_steps_list_can_hold_one_term, an_operator_step_goes_to_the_competent_authority, a_well_formed_subject_is_late_past_the_limit]).
cp_test_fail_names([no_subject_gives_several_significance_answers, no_subject_gives_several_steps_answers, no_subject_gives_several_timeliness_answers, non_final_status_has_no_citation, no_steps_list_holds_two_terms, no_due_step_has_another_limit, no_operator_step_goes_to_the_information_commission, no_provider_step_goes_to_the_competent_authority, no_well_formed_subject_escapes_the_hour_limit]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
