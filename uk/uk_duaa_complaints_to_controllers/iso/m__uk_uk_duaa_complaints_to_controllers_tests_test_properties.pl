% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_duaa_complaints_to_controllers_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_uk_duaa_complaints_to_controllers, [decide_uk_duaa_complaints_to_controllers/2, uk_duaa_complaints_to_controllers_status/2, uk_duaa_complaints_to_controllers_status_values/1]).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_kernel, [uk_duaa_complaints_to_controllers_input_problems/2]).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_fixtures, [uk_duaa_complaints_to_controllers_subject/1, uk_duaa_complaints_to_controllers_profile_for/2]).

all_subjects(Subjects) :-
    findall(Subject, uk_duaa_complaints_to_controllers_subject(Subject), Subjects).

subject_classifies(Subject) :-
    uk_duaa_complaints_to_controllers_subject(Subject),
    uk_duaa_complaints_to_controllers_profile_for(Subject, Profile),
    decide_uk_duaa_complaints_to_controllers(Profile, _Verdict).

test(totality_every_subject_classifies) :-
    all_subjects(Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(every_subject_has_exactly_one_question) :-
    all_subjects(Subjects),
    maplist(subject_has_one_question, Subjects).
test(determinism_every_subject_has_exactly_one_verdict) :-
    all_subjects(Subjects),
    Subjects = [_|_],
    maplist(subject_has_one_verdict, Subjects).
test(final_answers_cite_and_open_answers_do_not) :-
    all_subjects(Subjects),
    maplist(verdict_citations_fit, Subjects).
test(every_final_atom_is_reached_by_a_subject) :-
    uk_duaa_complaints_to_controllers_status_values(StatusValues),
    length(StatusValues, 9),
    findall(Status, subject_status(Status), Statuses),
    sort(Statuses, ReachedStatuses),
    maplist(status_in_reached(ReachedStatuses), StatusValues).
test(an_unread_key_changes_no_answer) :-
    all_subjects(Subjects),
    maplist(unread_key_changes_nothing, Subjects).
test(the_input_check_is_total_and_deterministic) :-
    maplist(input_check_has_one_solution, [[], profile, [attribute(is_a_controller, true)|_], [attribute(_, 1)], [attribute(is_a_controller, true), attribute(is_a_controller, false)], [attribute(other, 1), attribute(other, 2)], [element]]).

subject_has_one_question(Subject) :-
    findall(Question, uk_duaa_complaints_to_controllers_profile_for(Subject, Question), [_OnlyQuestion]).

subject_has_one_verdict(Subject) :-
    uk_duaa_complaints_to_controllers_profile_for(Subject, Question),
    findall(Verdict, decide_uk_duaa_complaints_to_controllers(Question, Verdict), [_OnlyVerdict]).

citation_term(cite(Key)) :-
    atom(Key).

citations_fit(true, [Citation|Citations]) :-
    maplist(citation_term, [Citation|Citations]).
citations_fit(false, []).

verdict_citations_fit(Subject) :-
    uk_duaa_complaints_to_controllers_profile_for(Subject, Question),
    decide_uk_duaa_complaints_to_controllers(Question, uk_duaa_complaints_to_controllers_verdict(Status, Citations)),
    uk_duaa_complaints_to_controllers_status_values(FinalValues),
    memberd_t(Status, FinalValues, IsFinal),
    citations_fit(IsFinal, Citations).

subject_status(Status) :-
    uk_duaa_complaints_to_controllers_subject(Subject),
    uk_duaa_complaints_to_controllers_profile_for(Subject, Question),
    uk_duaa_complaints_to_controllers_status(Question, Status).

status_in_reached(ReachedStatuses, Status) :-
    member(Status, ReachedStatuses).

with_unread_key(facilitation(Profile), facilitation([attribute(complaint_received_under_section_164a, true)|Profile])).
with_unread_key(acknowledgement(Profile, Receipt, Acknowledgement, Assessed), acknowledgement([attribute(is_a_controller, false)|Profile], Receipt, Acknowledgement, Assessed)).
with_unread_key(response_steps(Profile, Receipt), response_steps([attribute(is_a_controller, false)|Profile], Receipt)).
with_unread_key(outcome_information(Profile, Receipt), outcome_information([attribute(is_a_controller, false)|Profile], Receipt)).

unread_key_changes_nothing(Subject) :-
    uk_duaa_complaints_to_controllers_profile_for(Subject, Question),
    with_unread_key(Question, Hypothesis),
    decide_uk_duaa_complaints_to_controllers(Question, Verdict),
    findall(HypotheticalVerdict, decide_uk_duaa_complaints_to_controllers(Hypothesis, HypotheticalVerdict), [Verdict]).

input_check_has_one_solution(Profile) :-
    findall(Problems, uk_duaa_complaints_to_controllers_input_problems(Profile, Problems), [_OnlyProblems]).

cp_test_names([totality_every_subject_classifies, every_subject_has_exactly_one_question, determinism_every_subject_has_exactly_one_verdict, final_answers_cite_and_open_answers_do_not, every_final_atom_is_reached_by_a_subject, an_unread_key_changes_no_answer, the_input_check_is_total_and_deterministic]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
