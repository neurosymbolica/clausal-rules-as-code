% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_nis_regulations_incident_reporting_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_uk_nis_regulations_incident_reporting, [decide_uk_nis_regulations_incident_reporting/2, incident_significance/3, incident_reporting_steps/2, reporting_step_timeliness/4, incident_notification_content_check/3, incident_notification_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_kernel, [uk_nis_regulations_incident_reporting_input_problems/2]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_fixtures, [uk_nis_regulations_incident_reporting_subject/1, uk_nis_regulations_incident_reporting_profile_for/2]).

subject_classifies(Subject) :-
    uk_nis_regulations_incident_reporting_subject(Subject),
    uk_nis_regulations_incident_reporting_profile_for(Subject, Profile),
    decide_uk_nis_regulations_incident_reporting(Profile, _Verdict).

test(totality_every_subject_classifies) :-
    findall(Subject, uk_nis_regulations_incident_reporting_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_one_answer_per_query) :-
    findall(Subject, uk_nis_regulations_incident_reporting_subject(Subject), Subjects),
    findall(Subject, subject_is_deterministic(Subject), Deterministic),
    Deterministic == Subjects.
test(citation_completeness_over_the_subjects) :-
    findall(Subject, uk_nis_regulations_incident_reporting_subject(Subject), Subjects),
    findall(Subject, subject_citations_fit(Subject), Fitting),
    Fitting == Subjects.
test(steps_and_significance_grid_one_answer_each) :-
    findall(Profile, steps_grid_profile(Profile), Profiles),
    length(Profiles, 144),
    findall(Profile, (member(Profile, Profiles), steps_count(Profile, 1), significance_count(Profile, 1)), Deterministic),
    length(Deterministic, 144).
test(timeliness_grid_one_answer_each) :-
    findall(Case, timeliness_grid_case(Case), Cases),
    length(Cases, 144),
    findall(Case, (member(Case, Cases), case_is_deterministic(Case)), Deterministic),
    length(Deterministic, 144).
test(past_the_limit_is_always_hour_limit_late) :-
    findall(Profile, (timeliness_grid_case(Profile - 73), reporting_step_timeliness(Profile, incident_notification, 73, late(hour_limit))), Late),
    length(Late, 48).
test(other_reading_is_one_hour_before_the_own_end) :-
    findall(AwarenessHour, (between(1, 23, AwarenessHour), hour_pair_agrees(date(2026, 12, 31), AwarenessHour)), Hours),
    length(Hours, 23).
test(period_queries_one_answer_for_every_hour) :-
    findall(AwarenessHour, (between(-1, 24, AwarenessHour), period_queries_deterministic(date(2028, 2, 27), AwarenessHour)), Hours),
    length(Hours, 26).

facade_count(Profile, Count) :-
    findall(Verdict, decide_uk_nis_regulations_incident_reporting(Profile, Verdict), Verdicts),
    length(Verdicts, Count).

significance_count(Profile, Count) :-
    findall(Status - Citations, incident_significance(Profile, Status, Citations), Answers),
    length(Answers, Count).

steps_count(Profile, Count) :-
    findall(Steps, incident_reporting_steps(Profile, Steps), Answers),
    length(Answers, Count).

timeliness_count(Profile, HoursElapsed, Count) :-
    findall(Result, reporting_step_timeliness(Profile, incident_notification, HoursElapsed, Result), Answers),
    length(Answers, Count).

content_count(Profile, Count) :-
    findall(Result - Citations, incident_notification_content_check(Profile, Result, Citations), Answers),
    length(Answers, Count).

input_check_count(Profile, Count) :-
    findall(Problems, uk_nis_regulations_incident_reporting_input_problems(Profile, Problems), Answers),
    length(Answers, Count).

subject_is_deterministic(Subject) :-
    uk_nis_regulations_incident_reporting_subject(Subject),
    uk_nis_regulations_incident_reporting_profile_for(Subject, Profile),
    facade_count(Profile, 1),
    significance_count(Profile, 1),
    steps_count(Profile, 1),
    timeliness_count(Profile, 0, 1),
    timeliness_count(Profile, 72, 1),
    timeliness_count(Profile, 73, 1),
    content_count(Profile, 1),
    input_check_count(Profile, 1).

significance_citations_fit(significant, [_|_]).
significance_citations_fit(not_significant, [_|_]).
significance_citations_fit(indeterminate(_), []).
significance_citations_fit(needs_legal_review(_, _), []).
significance_citations_fit(input_problems(_), []).

content_citations_fit(all_requirements_met, [_|_]).
content_citations_fit(requirements_not_met(_), [_|_]).
content_citations_fit(indeterminate(_), []).
content_citations_fit(needs_legal_review(_, _), []).
content_citations_fit(input_problems(_), []).

subject_citations_fit(Subject) :-
    uk_nis_regulations_incident_reporting_subject(Subject),
    uk_nis_regulations_incident_reporting_profile_for(Subject, Profile),
    incident_significance(Profile, Status, SignificanceCitations),
    significance_citations_fit(Status, SignificanceCitations),
    incident_notification_content_check(Profile, Result, ContentCitations),
    content_citations_fit(Result, ContentCitations).

grid_attribute(_, absent, []).
grid_attribute(Key, Value, [attribute(Key, Value)]) :-
    dif(Value, absent).

steps_grid_profile(Profile) :-
    member(Class, [absent, operator_of_essential_services, relevant_digital_service_provider]),
    member(OperatorImpact, [absent, true, false, unsure]),
    member(ProviderImpact, [absent, true, false, unsure]),
    member(InformationAccess, [absent, true, false]),
    grid_attribute(entity_class, Class, ClassAttributes),
    grid_attribute(significant_impact_on_continuity_of_essential_service, OperatorImpact, OperatorAttributes),
    grid_attribute(substantial_impact_on_provision_of_digital_service, ProviderImpact, ProviderAttributes),
    grid_attribute(digital_service_provider_has_information_to_assess_impact, InformationAccess, InformationAttributes),
    append([ClassAttributes, OperatorAttributes, ProviderAttributes, InformationAttributes], Profile).

timeliness_grid_case(Profile - HoursElapsed) :-
    member(Class, [absent, operator_of_essential_services, relevant_digital_service_provider]),
    member(OperatorPromptness, [absent, true, false, unsure]),
    member(ProviderPromptness, [absent, true, false, unsure]),
    member(HoursElapsed, [0, 72, 73]),
    grid_attribute(entity_class, Class, ClassAttributes),
    grid_attribute(operator_notification_without_undue_delay, OperatorPromptness, OperatorAttributes),
    grid_attribute(provider_notification_without_undue_delay, ProviderPromptness, ProviderAttributes),
    append([ClassAttributes, OperatorAttributes, ProviderAttributes], Profile).

case_is_deterministic(Profile - HoursElapsed) :-
    timeliness_count(Profile, HoursElapsed, 1).

hour_pair_agrees(Aware, AwarenessHour) :-
    incident_notification_period_end(Aware, AwarenessHour, period_end(EndDay, OwnHour)),
    notification_period_end_other_reading(Aware, AwarenessHour, drafters_reading(start_of_hour), period_end(EndDay, AwarenessHour)),
    OwnHour #= AwarenessHour + 1.

period_queries_deterministic(Aware, AwarenessHour) :-
    findall(PeriodEnd, incident_notification_period_end(Aware, AwarenessHour, PeriodEnd), OwnAnswers),
    length(OwnAnswers, 1),
    findall(Reading - PeriodEnd, notification_period_end_other_reading(Aware, AwarenessHour, Reading, PeriodEnd), OtherAnswers),
    length(OtherAnswers, 1).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_one_answer_per_query, citation_completeness_over_the_subjects, steps_and_significance_grid_one_answer_each, timeliness_grid_one_answer_each, past_the_limit_is_always_hour_limit_late, other_reading_is_one_hour_before_the_own_end, period_queries_one_answer_for_every_hour]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
