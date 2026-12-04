% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(clausal_datetime, [timedelta/3, date_add/3]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [decide_breach_notification_verdict/2, notification_obligation/2, authority_notification_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_fixtures, [je_data_protection_law_2018_art_20_breach_notification_subject/1, je_data_protection_law_2018_art_20_breach_notification_profile_for/2]).

subject_classifies(Subject) :-
    je_data_protection_law_2018_art_20_breach_notification_subject(Subject),
    je_data_protection_law_2018_art_20_breach_notification_profile_for(Subject, Request),
    decide_breach_notification_verdict(Request, _Verdict).

subject_has_one_verdict(Subject) :-
    je_data_protection_law_2018_art_20_breach_notification_subject(Subject),
    je_data_protection_law_2018_art_20_breach_notification_profile_for(Subject, Request),
    findall(Verdict, decide_breach_notification_verdict(Request, Verdict), [_]).

subject_cites_have_their_shape(Subject) :-
    je_data_protection_law_2018_art_20_breach_notification_subject(Subject),
    je_data_protection_law_2018_art_20_breach_notification_profile_for(Subject, Request),
    decide_breach_notification_verdict(Request, breach_notification_verdict_verdict(Status, Citations)),
    status_cites_shape(Status, Citations).

status_cites_shape(eligible, [_|_]).
status_cites_shape(ineligible, [_|_]).
status_cites_shape(not_a_personal_data_breach, [_|_]).
status_cites_shape(notification_requirement_not_met(_), [_|_]).
status_cites_shape(indeterminate([_]), []).
status_cites_shape(needs_legal_review(_, _), []).
status_cites_shape(input_problems([_|_]), []).

test(totality_every_subject_classifies) :-
    findall(Subject, je_data_protection_law_2018_art_20_breach_notification_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_one_verdict) :-
    findall(Subject, je_data_protection_law_2018_art_20_breach_notification_subject(Subject), Subjects),
    findall(Subject, subject_has_one_verdict(Subject), DeterministicSubjects),
    DeterministicSubjects == Subjects.
test(every_verdict_has_the_cites_of_its_kind) :-
    findall(Subject, je_data_protection_law_2018_art_20_breach_notification_subject(Subject), Subjects),
    findall(Subject, subject_cites_have_their_shape(Subject), ShapedSubjects),
    ShapedSubjects == Subjects.
test(every_grid_profile_has_exactly_one_answer) :-
    findall(Obligation, grid_obligation(Obligation), Obligations),
    length(Obligations, 160).
test(every_final_controller_list_has_three_terms_with_documentation_second) :-
    findall(Obligation, grid_obligation(Obligation), Obligations),
    findall(Obligation, (member(Obligation, Obligations), obligation_shape_holds(Obligation)), Shaped),
    length(Shaped, 160).
test(the_two_ends_are_one_hour_apart_for_every_hour) :-
    findall(AwarenessDate - AwarenessHour, (member(AwarenessDate, [date(2025, 10, 31), date(2032, 2, 27), date(2025, 12, 30)]), between(0, 23, AwarenessHour), ends_one_hour_apart(AwarenessDate, AwarenessHour)), Matching),
    length(Matching, 72).

grid_obligation(Obligation) :-
    member(Risk, [true, false]),
    member(Authority, [no_decision, required_communication, decided_point_a_condition_met, decided_point_b_condition_met, decided_point_c_condition_met]),
    member(HighRisk, [true, false]),
    member(Protection, [true, false]),
    member(Subsequent, [true, false]),
    member(Effort, [true, false]),
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, Risk), attribute(supervisory_authority_decision_on_communication, Authority), attribute(breach_likely_to_result_in_high_risk, HighRisk), attribute(proportionate_protection_measures_applied_to_affected_data, Protection), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, Subsequent), attribute(communication_would_involve_disproportionate_effort, Effort)], Obligation).

obligation_shape_holds([_, document_breach(cite(je_dp_law_2018_art_20_p_5)), _]).
obligation_shape_holds(input_problems([_|_])).

ends_one_hour_apart(AwarenessDate, 0) :-
    authority_notification_period_end(AwarenessDate, 0, period_end(OwnDay, 1)),
    notification_period_end_other_reading(AwarenessDate, 0, drafters_reading(start_of_hour), period_end(OtherDay, 24)),
    timedelta(1, 0, OneDay),
    date_add(OtherDay, OneDay, NextDay),
    NextDay = OwnDay.
ends_one_hour_apart(AwarenessDate, AwarenessHour) :-
    AwarenessHour #>= 1,
    authority_notification_period_end(AwarenessDate, AwarenessHour, period_end(EndDay, OwnHour)),
    notification_period_end_other_reading(AwarenessDate, AwarenessHour, drafters_reading(start_of_hour), period_end(EndDay, OtherHour)),
    OwnHour #= OtherHour + 1.

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_one_verdict, every_verdict_has_the_cites_of_its_kind, every_grid_profile_has_exactly_one_answer, every_final_controller_list_has_three_terms_with_documentation_second, the_two_ends_are_one_hour_apart_for_every_hour]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
