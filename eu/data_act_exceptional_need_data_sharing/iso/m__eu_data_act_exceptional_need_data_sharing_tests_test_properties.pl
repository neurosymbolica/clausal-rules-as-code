% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_act_exceptional_need_data_sharing_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [subtract/3]).
:- use_module(m__eu_data_act_exceptional_need_data_sharing_data_act_exceptional_need_data_sharing, [decide_data_act_exceptional_need_data_sharing/2, data_act_exceptional_need_data_sharing_status_values/1, exceptional_need_status/3, data_request_requirements_status/3, data_holder_duty_status/3, decline_period_status/3, personal_data_treatment_status/3, compensation_status/3, received_data_act_status/3, received_data_erasure_status/3, cross_border_notification_status/3]).
:- use_module(m__eu_data_act_exceptional_need_data_sharing_fixtures, [data_act_exceptional_need_data_sharing_subject/1, data_act_exceptional_need_data_sharing_profile_for/2]).

duty_subject(Subject) :-
    data_act_exceptional_need_data_sharing_subject(Subject),
    sub_atom(Subject, 0, _, _, duty_).

decline_subject(Subject) :-
    data_act_exceptional_need_data_sharing_subject(Subject),
    sub_atom(Subject, 0, _, _, decline_).

subject_profile(Subject, Profile) :-
    duty_subject(Subject),
    data_act_exceptional_need_data_sharing_profile_for(Subject, Profile).

subject_verdicts(SubjectVerdicts) :-
    findall(Subject - Verdicts, (subject_profile(Subject, Profile), findall(Verdict, decide_data_act_exceptional_need_data_sharing(Profile, Verdict), Verdicts)), SubjectVerdicts).

query_name(exceptional_need_status).
query_name(data_request_requirements_status).
query_name(data_holder_duty_status).
query_name(decline_period_status).
query_name(personal_data_treatment_status).
query_name(compensation_status).
query_name(received_data_act_status).
query_name(received_data_erasure_status).
query_name(cross_border_notification_status).

small_query_name(decline_period_status).
small_query_name(personal_data_treatment_status).
small_query_name(compensation_status).
small_query_name(received_data_erasure_status).
small_query_name(cross_border_notification_status).

query_answers(exceptional_need_status, Profile, Answers) :-
    findall(Result - Citations, exceptional_need_status(Profile, Result, Citations), Answers).
query_answers(data_request_requirements_status, Profile, Answers) :-
    findall(Result - Citations, data_request_requirements_status(Profile, Result, Citations), Answers).
query_answers(data_holder_duty_status, Profile, Answers) :-
    findall(Result - Citations, data_holder_duty_status(Profile, Result, Citations), Answers).
query_answers(decline_period_status, Profile, Answers) :-
    findall(Result - Citations, decline_period_status(Profile, Result, Citations), Answers).
query_answers(personal_data_treatment_status, Profile, Answers) :-
    findall(Result - Citations, personal_data_treatment_status(Profile, Result, Citations), Answers).
query_answers(compensation_status, Profile, Answers) :-
    findall(Result - Citations, compensation_status(Profile, Result, Citations), Answers).
query_answers(received_data_act_status, Profile, Answers) :-
    findall(Result - Citations, received_data_act_status(Profile, Result, Citations), Answers).
query_answers(received_data_erasure_status, Profile, Answers) :-
    findall(Result - Citations, received_data_erasure_status(Profile, Result, Citations), Answers).
query_answers(cross_border_notification_status, Profile, Answers) :-
    findall(Result - Citations, cross_border_notification_status(Profile, Result, Citations), Answers).

citation_shape(Status, Citations, ok) :-
    atom(Status),
    Citations = [_|_],
    maplist(cite_term, Citations).
citation_shape(Status, [], ok) :-
    compound(Status).

cite_term(cite(Key)) :-
    atom(Key).

verdict_count(_ - Verdicts, Count) :-
    length(Verdicts, Count).

verdict_shape(_ - [data_act_exceptional_need_data_sharing_verdict(Status, Citations)], Shape) :-
    citation_shape(Status, Citations, Shape).

test(totality_every_duty_subject_classifies) :-
    findall(Subject, duty_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    subject_verdicts(SubjectVerdicts),
    findall(Subject, member(Subject - [_|_], SubjectVerdicts), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_duty_subject_yields_exactly_one_verdict) :-
    subject_verdicts(SubjectVerdicts),
    maplist(verdict_count, SubjectVerdicts, Counts),
    sort(Counts, [1]).
test(every_query_answers_exactly_once_on_every_duty_subject) :-
    findall(Count, (subject_profile(_Subject, Profile), query_name(Query), query_answers(Query, Profile, Answers), length(Answers, Count)), Counts),
    sort(Counts, [1]).
test(the_small_queries_answer_exactly_once_on_every_decline_subject) :-
    findall(Count, (decline_subject(Subject), data_act_exceptional_need_data_sharing_profile_for(Subject, Profile), small_query_name(Query), query_answers(Query, Profile, Answers), length(Answers, Count)), Counts),
    sort(Counts, [1]).
test(every_verdict_has_the_citation_shape_of_its_status) :-
    subject_verdicts(SubjectVerdicts),
    length(SubjectVerdicts, SubjectCount),
    findall(Shape, (member(SubjectVerdict, SubjectVerdicts), verdict_shape(SubjectVerdict, Shape)), Shapes),
    length(Shapes, SubjectCount).
test(every_final_facade_status_is_in_the_vocabulary) :-
    data_act_exceptional_need_data_sharing_status_values(StatusValues),
    subject_verdicts(SubjectVerdicts),
    findall(Status, (member(_ - Verdicts, SubjectVerdicts), member(data_act_exceptional_need_data_sharing_verdict(Status, _Citations), Verdicts), atom(Status)), Statuses),
    sort(Statuses, StatusSet),
    subtract(StatusSet, StatusValues, Outside),
    Outside == [].
test(some_subject_has_no_exceptional_need) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_other_need_small_enterprise_no_duty, Profile),
    exceptional_need_status(Profile, no_exceptional_need, _Citations),
    data_holder_duty_status(Profile, no_duty, _DutyCitations).

test(no_exceptional_need_never_gives_a_duty, fail) :-
    subject_profile(_Subject, Profile),
    exceptional_need_status(Profile, no_exceptional_need, _Citations),
    data_holder_duty_status(Profile, Status, _DutyCitations),
    member(Status, [data_must_be_made_available, request_may_be_declined]).

cp_test_names([totality_every_duty_subject_classifies, determinism_every_duty_subject_yields_exactly_one_verdict, every_query_answers_exactly_once_on_every_duty_subject, the_small_queries_answer_exactly_once_on_every_decline_subject, every_verdict_has_the_citation_shape_of_its_status, every_final_facade_status_is_in_the_vocabulary, some_subject_has_no_exceptional_need]).
cp_test_fail_names([no_exceptional_need_never_gives_a_duty]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
