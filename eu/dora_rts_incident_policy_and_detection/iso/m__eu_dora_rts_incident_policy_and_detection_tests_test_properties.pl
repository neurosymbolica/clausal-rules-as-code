% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_incident_policy_and_detection_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_dora_rts_incident_policy_and_detection, [rts_incident_policy_and_detection_duties_required/3, rts_incident_policy_and_detection_duties_complete/3, rts_incident_policy_and_detection_duties_outstanding/3, decide_dora_rts_incident_policy_and_detection/2]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_fixtures, [dora_rts_incident_policy_and_detection_subject/1, dora_rts_incident_policy_and_detection_profile_for/2]).

query_name(rts_incident_policy_and_detection_duties_required).
query_name(rts_incident_policy_and_detection_duties_complete).
query_name(rts_incident_policy_and_detection_duties_outstanding).

fixed_citation_set([cite(eu_reg_2024_1774_art_22), cite(eu_reg_2024_1774_art_23_1), cite(eu_reg_2024_1774_art_23_2), cite(eu_reg_2024_1774_art_23_3), cite(eu_reg_2024_1774_art_23_4), cite(eu_reg_2024_1774_art_23_5), cite(eu_reg_2024_1774_art_23_6)]).

same_set(First, Second) :-
    sort(First, FirstSorted),
    sort(Second, SecondSorted),
    FirstSorted == SecondSorted.

subject_classifies(Subject) :-
    dora_rts_incident_policy_and_detection_subject(Subject),
    dora_rts_incident_policy_and_detection_profile_for(Subject, Profile),
    decide_dora_rts_incident_policy_and_detection(Profile, _Verdict).

answer_count(Subject, QueryName, Count) :-
    dora_rts_incident_policy_and_detection_profile_for(Subject, Profile),
    findall(Result - Citations, call(QueryName, Profile, Result, Citations), Answers),
    length(Answers, Count).

subject_answer(Subject, QueryName, Result - Citations) :-
    dora_rts_incident_policy_and_detection_subject(Subject),
    query_name(QueryName),
    dora_rts_incident_policy_and_detection_profile_for(Subject, Profile),
    call(QueryName, Profile, Result, Citations).

well_formed(indeterminate([MissingKey]), Citations) :-
    atom(MissingKey),
    Citations == [].
well_formed(needs_legal_review(open_textured(JudgementKey, cite(CitationKey)), [inputs_relied_on(Pairs)|_]), Citations) :-
    atom(JudgementKey),
    atom(CitationKey),
    clausal_is_list(Pairs),
    Citations == [].
well_formed(input_problems([_|_]), Citations) :-
    Citations == [].
well_formed(complete, Citations) :-
    fixed_citation_set(Fixed),
    same_set(Citations, Fixed).
well_formed(incomplete, Citations) :-
    fixed_citation_set(Fixed),
    same_set(Citations, Fixed).
well_formed(none_outstanding, Citations) :-
    fixed_citation_set(Fixed),
    same_set(Citations, Fixed).
well_formed(required(Duties), Citations) :-
    length(Duties, 17),
    fixed_citation_set(Fixed),
    same_set(Citations, Fixed).
well_formed(outstanding([_|_]), [FirstCitation|LaterCitations]) :-
    sort([FirstCitation|LaterCitations], Sorted),
    length([FirstCitation|LaterCitations], Count),
    length(Sorted, Count).
well_formed(simplified_framework_entity, Citations) :-
    Citations == [cite(eu_reg_2022_2554_art_16_1)].

answer_well_formed(Result - Citations) :-
    well_formed(Result, Citations).

subsequence([], _).
subsequence([Element|Elements], [Element|Rest]) :-
    subsequence(Elements, Rest).
subsequence([Element|Elements], [Other|Rest]) :-
    dif(Element, Other),
    subsequence([Element|Elements], Rest).

duty_order_kept(AllDuties, Duties) :-
    subsequence(Duties, AllDuties).

agreement(complete, none_outstanding).
agreement(incomplete, outstanding(_)).
agreement(simplified_framework_entity, simplified_framework_entity).

queries_agree(Subject) :-
    dora_rts_incident_policy_and_detection_profile_for(Subject, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, CompleteResult, _CompleteCitations),
    rts_incident_policy_and_detection_duties_outstanding(Profile, OutstandingResult, _OutstandingCitations),
    agreement(CompleteResult, OutstandingResult).

test(totality_every_subject_classifies) :-
    findall(Subject, dora_rts_incident_policy_and_detection_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_answers_each_subject_once) :-
    findall(Subject - QueryName, (dora_rts_incident_policy_and_detection_subject(Subject), query_name(QueryName)), Combinations),
    length(Combinations, Expected),
    findall(Count, (dora_rts_incident_policy_and_detection_subject(Subject), query_name(QueryName), answer_count(Subject, QueryName, Count)), Counts),
    length(Counts, Expected),
    maplist(=(1), Counts).
test(every_answer_has_its_interface_shape) :-
    findall(Answer, subject_answer(_Subject, _QueryName, Answer), Answers),
    Answers = [_|_],
    maplist(answer_well_formed, Answers).
test(outstanding_lists_keep_duty_order) :-
    dora_rts_incident_policy_and_detection_profile_for(all_duties_performed, Profile),
    rts_incident_policy_and_detection_duties_required(Profile, required(AllDuties), _Citations),
    findall(Duties, subject_answer(_Subject, rts_incident_policy_and_detection_duties_outstanding, outstanding(Duties) - _OutstandingCitations), DutyLists),
    DutyLists = [_|_],
    maplist(duty_order_kept(AllDuties), DutyLists).
test(complete_and_outstanding_agree_on_fully_given_profiles) :-
    maplist(queries_agree, [all_duties_performed, one_duty_not_performed, article_16_1_entity, lead_and_secure_retention_not_performed]).

cp_test_names([totality_every_subject_classifies, determinism_every_query_answers_each_subject_once, every_answer_has_its_interface_shape, outstanding_lists_keep_duty_order, complete_and_outstanding_agree_on_fully_given_profiles]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
