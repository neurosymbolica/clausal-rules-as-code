% SPDX-License-Identifier: EUPL-1.2
:- module(m__it_cybersecurity_nis2_decree_incident_notification_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__it_cybersecurity_nis2_decree_incident_notification_nis2_decree_incident_notification, [decide_nis2_decree_incident_notification/2, incident_significance/3, incident_notification_duty/4, incident_notification_steps/3, recipient_information_duty/4, missed_notification_consequence/4, notification_content/4, notification_step_timeliness/5, report_period_end/5, report_deadline_met/6, voluntary_notification_possible/4]).
:- use_module(m__it_cybersecurity_nis2_decree_incident_notification_fixtures, [nis2_decree_incident_notification_subject/1, nis2_decree_incident_notification_profile_for/2]).

subject_classifies(Subject) :-
    nis2_decree_incident_notification_subject(Subject),
    nis2_decree_incident_notification_profile_for(Subject, Profile),
    decide_nis2_decree_incident_notification(Profile, _Verdict).

query_name(significance).
query_name(duty).
query_name(steps).
query_name(recipients).
query_name(consequence).

query_row(Subject, significance, Result, Citations) :-
    nis2_decree_incident_notification_profile_for(Subject, Profile),
    incident_significance(Profile, Result, Citations).
query_row(Subject, duty, Result, Citations) :-
    nis2_decree_incident_notification_profile_for(Subject, Profile),
    incident_notification_duty(Profile, Result, _, Citations).
query_row(Subject, steps, Result, Citations) :-
    nis2_decree_incident_notification_profile_for(Subject, Profile),
    incident_notification_steps(Profile, Result, Citations).
query_row(Subject, recipients, Result, Citations) :-
    nis2_decree_incident_notification_profile_for(Subject, Profile),
    recipient_information_duty(Profile, Result, _, Citations).
query_row(Subject, consequence, Result, Citations) :-
    nis2_decree_incident_notification_profile_for(Subject, Profile),
    missed_notification_consequence(Profile, Result, _, Citations).

basis_row(Subject, duty, Result, Basis) :-
    nis2_decree_incident_notification_profile_for(Subject, Profile),
    incident_notification_duty(Profile, Result, Basis, _).
basis_row(Subject, recipients, Result, Basis) :-
    nis2_decree_incident_notification_profile_for(Subject, Profile),
    recipient_information_duty(Profile, Result, Basis, _).
basis_row(Subject, consequence, Result, Basis) :-
    nis2_decree_incident_notification_profile_for(Subject, Profile),
    missed_notification_consequence(Profile, Result, Basis, _).

subject_query_pairs(Pairs) :-
    findall(Subject - Query, (nis2_decree_incident_notification_subject(Subject), query_name(Query)), Pairs).

answer_shape(indeterminate(_), [], status).
answer_shape(needs_legal_review(_, _), [], status).
answer_shape(input_problems(_), [], status).
answer_shape(significant, [_|_], final).
answer_shape(not_significant, [_|_], final).
answer_shape(notifiable, [_|_], final).
answer_shape(not_notifiable(_), [_|_], final).
answer_shape(no_notification_duty, [_|_], final).
answer_shape(steps(_), [_|_], final).
answer_shape(must_inform_recipients(_), [_|_], final).
answer_shape(no_duty, [_|_], final).
answer_shape(sanctionable(_, _), [_|_], final).
answer_shape(sanctionable_only_on_specific_repetition, [_|_], final).

status_result(indeterminate(_)).
status_result(needs_legal_review(_, _)).
status_result(input_problems(_)).

empty_basis([]).

written_once(Citations) :-
    sort(Citations, CitationSet),
    length(Citations, Count),
    length(CitationSet, Count).

counted_once(_ - 1).

between_three_and_six(StepCount) :-
    between(3, 6, StepCount).

is_met(met).

content_step_name(pre_notification).
content_step_name(incident_notification).
content_step_name(interim_report).
content_step_name(final_report).
content_step_name(monthly_progress_report).
content_step_name(final_report_after_handling).

notification_step_name(pre_notification).
notification_step_name(incident_notification).

timeliness_hours(0).
timeliness_hours(24).
timeliness_hours(25).
timeliness_hours(72).
timeliness_hours(73).

timeliness_profile([]).
timeliness_profile([attribute(step_without_undue_delay, true)]).
timeliness_profile([attribute(step_without_undue_delay, false)]).
timeliness_profile([attribute(step_without_undue_delay, unsure)]).
timeliness_profile([attribute(trust_service_provider, true)]).
timeliness_profile([attribute(trust_service_provider, true), attribute(incident_affects_trust_services, true), attribute(step_without_undue_delay, true)]).
timeliness_profile([attribute(trust_service_provider, true), attribute(incident_affects_trust_services, unsure), attribute(step_without_undue_delay, true)]).
timeliness_profile([attribute(trust_service_provider, false), attribute(step_without_undue_delay, true)]).

voluntary_profile([]).
voluntary_profile([attribute(entity_class, essential_entity)]).
voluntary_profile([attribute(entity_class, important_entity)]).
voluntary_profile([attribute(entity_class, neither)]).

voluntary_subject(incident_not_significant).
voluntary_subject(cyber_threat).
voluntary_subject(near_miss).
voluntary_subject(significant_incident).

report_step_name(final_report).
report_step_name(final_report_after_handling).

report_start(date(2027, 1, 31)).
report_start(date(2028, 1, 31)).
report_start(date(2027, 3, 15)).
report_start(date(2027, 12, 31)).
report_start(date(2100, 1, 29)).
report_start(date(1, 1, 1)).
report_start(date(9999, 11, 30)).
report_start(date(9999, 12, 1)).

test(totality_every_subject_classifies) :-
    findall(Subject, nis2_decree_incident_notification_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_the_verdict_is_single_for_every_subject) :-
    findall(Subject, nis2_decree_incident_notification_subject(Subject), Subjects),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    ClassifiedSubjects == Subjects.
test(totality_every_query_answers_every_subject) :-
    subject_query_pairs(Pairs),
    sort(Pairs, PairSet),
    findall(Subject - Query, query_row(Subject, Query, _, _), Answered),
    sort(Answered, PairSet).
test(determinism_every_query_answers_each_subject_once) :-
    subject_query_pairs(Pairs),
    length(Pairs, PairCount),
    findall(Subject - Query, query_row(Subject, Query, _, _), Answered),
    length(Answered, PairCount).
test(determinism_content_for_every_step) :-
    findall(StepName - Count, (content_step_name(StepName), findall(answered, notification_content([], StepName, _, _), Answers), length(Answers, Count)), Counts),
    length(Counts, 6),
    maplist(counted_once, Counts).
test(determinism_timeliness_over_its_domain) :-
    findall(Profile - Count, (timeliness_profile(Profile), notification_step_name(StepName), timeliness_hours(Hours), findall(answered, notification_step_timeliness(Profile, StepName, Hours, _, _), Answers), length(Answers, Count)), Counts),
    length(Counts, 80),
    maplist(counted_once, Counts).
test(determinism_voluntary_over_its_domain) :-
    findall(Profile - Count, (voluntary_profile(Profile), voluntary_subject(Subject), findall(answered, voluntary_notification_possible(Profile, Subject, _, _), Answers), length(Answers, Count)), Counts),
    length(Counts, 16),
    maplist(counted_once, Counts).
test(determinism_report_queries_over_their_domain) :-
    findall(Start - Count, (report_start(Start), report_step_name(ReportStep), findall(answered, report_period_end([], ReportStep, Start, _, _), Answers), length(Answers, Count)), Counts),
    length(Counts, 16),
    maplist(counted_once, Counts),
    findall(Start - Count, (report_start(Start), report_step_name(ReportStep), findall(answered, report_deadline_met([], ReportStep, Start, Start, _, _), Answers), length(Answers, Count)), MetCounts),
    length(MetCounts, 16),
    maplist(counted_once, MetCounts).
test(every_answer_has_a_known_shape) :-
    subject_query_pairs(Pairs),
    length(Pairs, PairCount),
    findall(Subject - Query, (query_row(Subject, Query, Result, Citations), answer_shape(Result, Citations, _)), Shaped),
    length(Shaped, PairCount).
test(a_status_answer_has_an_empty_basis) :-
    findall(Basis, (basis_row(_, _, Result, Basis), status_result(Result)), Bases),
    Bases = [_|_],
    maplist(empty_basis, Bases).
test(citations_are_written_once) :-
    findall(Citations, query_row(_, _, _, Citations), CitationLists),
    maplist(written_once, CitationLists).
test(every_step_list_has_three_to_six_steps) :-
    findall(StepCount, (query_row(_, steps, steps(StepList), _), length(StepList, StepCount)), Counts),
    Counts = [_|_],
    maplist(between_three_and_six, Counts).
test(a_notifiable_subject_has_steps) :-
    findall(Subject, query_row(Subject, duty, notifiable, _), Notifiable),
    Notifiable = [_|_],
    findall(Subject, (query_row(Subject, duty, notifiable, _), query_row(Subject, steps, steps(_), _)), WithSteps),
    Notifiable == WithSteps.
test(a_scope_ground_gives_no_steps) :-
    findall(Subject, query_row(Subject, duty, not_notifiable(_), _), Grounded),
    Grounded = [_|_],
    findall(Subject, (query_row(Subject, duty, not_notifiable(_), _), query_row(Subject, steps, no_notification_duty, _)), WithoutSteps),
    Grounded == WithoutSteps.
test(the_start_and_end_days_are_met) :-
    findall(Outcome, (report_start(Start), report_step_name(ReportStep), report_period_end([], ReportStep, Start, ends(End), _), report_deadline_met([], ReportStep, Start, End, Outcome, _)), EndOutcomes),
    EndOutcomes = [_|_],
    maplist(is_met, EndOutcomes),
    findall(Outcome, (report_start(Start), report_step_name(ReportStep), report_period_end([], ReportStep, Start, ends(_), _), report_deadline_met([], ReportStep, Start, Start, Outcome, _)), StartOutcomes),
    StartOutcomes = [_|_],
    maplist(is_met, StartOutcomes).

cp_test_names([totality_every_subject_classifies, determinism_the_verdict_is_single_for_every_subject, totality_every_query_answers_every_subject, determinism_every_query_answers_each_subject_once, determinism_content_for_every_step, determinism_timeliness_over_its_domain, determinism_voluntary_over_its_domain, determinism_report_queries_over_their_domain, every_answer_has_a_known_shape, a_status_answer_has_an_empty_basis, citations_are_written_once, every_step_list_has_three_to_six_steps, a_notifiable_subject_has_steps, a_scope_ground_gives_no_steps, the_start_and_end_days_are_met]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
