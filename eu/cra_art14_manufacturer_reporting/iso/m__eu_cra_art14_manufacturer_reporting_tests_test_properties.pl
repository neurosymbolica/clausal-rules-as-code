% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_cra_art14_manufacturer_reporting_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [subtract/3]).
:- use_module(m__eu_cra_art14_manufacturer_reporting_cra_art14_manufacturer_reporting, [decide_cra_art14_manufacturer_reporting/2, severe_incident_status/3, manufacturer_reporting_steps/4, manufacturer_reporting_step_timeliness/5]).
:- use_module(m__eu_cra_art14_manufacturer_reporting_fixtures, [cra_art14_manufacturer_reporting_subject/1, cra_art14_manufacturer_reporting_profile_for/2]).

subject_classifies(Subject) :-
    cra_art14_manufacturer_reporting_subject(Subject),
    cra_art14_manufacturer_reporting_profile_for(Subject, Profile),
    decide_cra_art14_manufacturer_reporting(Profile, _Verdict).

subject_has_one_verdict(Subject) :-
    cra_art14_manufacturer_reporting_subject(Subject),
    cra_art14_manufacturer_reporting_profile_for(Subject, Profile),
    findall(Verdict, decide_cra_art14_manufacturer_reporting(Profile, Verdict), [_]).

well_formed_subject(Subject) :-
    cra_art14_manufacturer_reporting_subject(Subject),
    dif(Subject, malformed_profile).

steps_probe(Subject, Event, AwarenessDate) :-
    cra_art14_manufacturer_reporting_subject(Subject),
    member(Event, [actively_exploited_vulnerability, incident_impacting_product_security]),
    member(AwarenessDate, [date(2026, 9, 10), date(2026, 9, 11), date(2027, 1, 5)]).

steps_probe_has_one_answer(Subject, Event, AwarenessDate) :-
    cra_art14_manufacturer_reporting_profile_for(Subject, Profile),
    findall(Steps, manufacturer_reporting_steps(Profile, Event, AwarenessDate, Steps), [_]).

timeliness_probe(Subject, Event, StepName, HoursElapsed) :-
    cra_art14_manufacturer_reporting_subject(Subject),
    member(Event, [actively_exploited_vulnerability, incident_impacting_product_security]),
    member(StepName, [early_warning, notification]),
    member(HoursElapsed, [0, 24, 25, 72, 73]).

timeliness_probe_has_one_answer(Subject, Event, StepName, HoursElapsed) :-
    cra_art14_manufacturer_reporting_profile_for(Subject, Profile),
    findall(Result, manufacturer_reporting_step_timeliness(Profile, Event, StepName, HoursElapsed, Result), [_]).

subject_early_warning_late_at_twenty_five(Subject) :-
    well_formed_subject(Subject),
    cra_art14_manufacturer_reporting_profile_for(Subject, Profile),
    manufacturer_reporting_step_timeliness(Profile, actively_exploited_vulnerability, early_warning, 25, late(hour_limit)).

subject_has_no_step_before_application(Subject) :-
    well_formed_subject(Subject),
    cra_art14_manufacturer_reporting_profile_for(Subject, Profile),
    manufacturer_reporting_steps(Profile, incident_impacting_product_security, date(2026, 9, 10), []).

severity_citation(Citation) :-
    cra_art14_manufacturer_reporting_subject(Subject),
    cra_art14_manufacturer_reporting_profile_for(Subject, Profile),
    severe_incident_status(Profile, _Status, Citations),
    member(Citation, Citations).

test(totality_every_subject_classifies) :-
    findall(Subject, cra_art14_manufacturer_reporting_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_exactly_one_verdict) :-
    findall(Subject, cra_art14_manufacturer_reporting_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_has_one_verdict(Subject), SingleSubjects),
    sort(SingleSubjects, SubjectSet).
test(determinism_every_steps_probe_has_exactly_one_answer) :-
    findall(Subject - Event - AwarenessDate, steps_probe(Subject, Event, AwarenessDate), Probes),
    findall(Subject - Event - AwarenessDate, (steps_probe(Subject, Event, AwarenessDate), steps_probe_has_one_answer(Subject, Event, AwarenessDate)), SingleProbes),
    Probes == SingleProbes.
test(determinism_every_timeliness_probe_has_exactly_one_answer) :-
    findall(Subject - Event - StepName - HoursElapsed, timeliness_probe(Subject, Event, StepName, HoursElapsed), Probes),
    findall(Subject - Event - StepName - HoursElapsed, (timeliness_probe(Subject, Event, StepName, HoursElapsed), timeliness_probe_has_one_answer(Subject, Event, StepName, HoursElapsed)), SingleProbes),
    Probes == SingleProbes.
test(invariant_past_twenty_four_hours_the_early_warning_is_late_for_every_profile) :-
    findall(Subject, well_formed_subject(Subject), Subjects),
    findall(Subject, subject_early_warning_late_at_twenty_five(Subject), LateSubjects),
    Subjects == LateSubjects.
test(invariant_before_application_no_step_is_due_whoever_asks) :-
    findall(Subject, well_formed_subject(Subject), Subjects),
    findall(Subject, subject_has_no_step_before_application(Subject), EmptySubjects),
    Subjects == EmptySubjects.
test(invariant_severity_citations_come_from_article_14_5_only) :-
    findall(Citation, severity_citation(Citation), Citations),
    sort(Citations, CitationSet),
    subtract(CitationSet, [cite(eu_reg_2024_2847_art_14_5), cite(eu_reg_2024_2847_art_14_5_a), cite(eu_reg_2024_2847_art_14_5_b)], Remainder),
    Remainder == [].

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_exactly_one_verdict, determinism_every_steps_probe_has_exactly_one_answer, determinism_every_timeliness_probe_has_exactly_one_answer, invariant_past_twenty_four_hours_the_early_warning_is_late_for_every_profile, invariant_before_application_no_step_is_due_whoever_asks, invariant_severity_citations_come_from_article_14_5_only]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
