% SPDX-License-Identifier: EUPL-1.2
:- module(m__nl_cybersecurity_cbw_incident_reporting_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_cbw_incident_reporting, [decide_cbw_incident_reporting/2, incident_reporting_duty/4, incident_significance/4, incident_reporting_steps/3, recipient_incident_information_duty/4, recipient_threat_information_duty/4, report_content/4, report_period_end/5, reporting_step_timeliness/5, voluntary_report_possible/4]).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_fixtures, [cbw_incident_reporting_subject/1, cbw_incident_reporting_profile_for/2]).

subject_classifies(Subject) :-
    cbw_incident_reporting_subject(Subject),
    cbw_incident_reporting_profile_for(Subject, Profile),
    decide_cbw_incident_reporting(Profile, _Verdict).

test(totality_every_subject_classifies) :-
    findall(Subject, cbw_incident_reporting_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_one_verdict) :-
    findall(Subject, cbw_incident_reporting_subject(Subject), Subjects),
    findall(Subject, (cbw_incident_reporting_subject(Subject), verdict_count(Subject, 1)), SingleSubjects),
    SingleSubjects == Subjects.
test(determinism_every_query_gives_one_answer_per_subject) :-
    findall(Subject, cbw_incident_reporting_subject(Subject), Subjects),
    findall(Subject, (cbw_incident_reporting_subject(Subject), one_answer_each(Subject)), DeterministicSubjects),
    DeterministicSubjects == Subjects.
test(every_duty_answer_is_well_shaped) :-
    findall(Subject, cbw_incident_reporting_subject(Subject), Subjects),
    findall(Subject, (cbw_incident_reporting_subject(Subject), cbw_incident_reporting_profile_for(Subject, Profile), incident_reporting_duty(Profile, Result, Basis, Citations), well_shaped(Result, Basis, Citations)), ShapedSubjects),
    sort(Subjects, SubjectSet),
    sort(ShapedSubjects, SubjectSet).
test(every_basis_copies_present_outside_facts) :-
    findall(Subject, cbw_incident_reporting_subject(Subject), Subjects),
    findall(Subject, (cbw_incident_reporting_subject(Subject), cbw_incident_reporting_profile_for(Subject, Profile), incident_reporting_duty(Profile, _, Basis, _), basis_drawn_from_profile(Profile, Basis)), DrawnSubjects),
    sort(Subjects, SubjectSet),
    sort(DrawnSubjects, SubjectSet).
test(every_report_step_has_one_non_empty_content) :-
    Steps = [early_warning, incident_notification, interim_report, final_report, progress_report, final_report_after_handling],
    findall(Step, (member(Step, Steps), findall(Items, report_content([], Step, items(Items), _), [[_|_]])), ContentSteps),
    ContentSteps == Steps.
test(the_end_of_one_month_is_after_its_start) :-
    Starts = [date(2027, 1, 31), date(2028, 1, 31), date(1900, 1, 31), date(2027, 3, 15), date(2027, 12, 31), date(1, 1, 1), date(9999, 11, 30)],
    findall(Start, (member(Start, Starts), end_after_start(Start)), LaterStarts),
    LaterStarts == Starts.
test(the_end_is_the_same_for_the_three_month_steps) :-
    findall(End, (member(Step, [final_report, progress_report, final_report_after_handling]), report_period_end([], Step, date(2027, 5, 31), End, _)), Ends),
    Ends == [ends(date(2027, 6, 30)), ends(date(2027, 6, 30)), ends(date(2027, 6, 30))].
test(every_hour_past_twenty_four_makes_an_early_warning_late) :-
    numlist(25, 40, Hours),
    findall(Hour, (member(Hour, Hours), reporting_step_timeliness([], early_warning, Hour, late(hour_limit), _)), LateHours),
    LateHours == Hours.
test(every_hour_up_to_twenty_four_needs_the_judgement) :-
    numlist(0, 24, Hours),
    findall(Hour, (member(Hour, Hours), reporting_step_timeliness([], early_warning, Hour, indeterminate([early_warning_without_delay_or_not_possible_earlier]), _)), OpenHours),
    OpenHours == Hours.
test(every_hour_past_seventy_two_makes_a_notification_late) :-
    numlist(73, 80, Hours),
    findall(Hour, (member(Hour, Hours), reporting_step_timeliness([], incident_notification, Hour, late(hour_limit), _)), LateHours),
    LateHours == Hours.
test(voluntary_notification_has_one_answer_for_every_class_and_subject) :-
    Profiles = [[], [attribute(entity_class, essential_entity)], [attribute(entity_class, important_entity)], [attribute(entity_class, neither)]],
    Subjects = [significant_incident, incident, near_incident, cyber_threat],
    findall(Profile - Subject, (member(Profile, Profiles), member(Subject, Subjects)), Cases),
    findall(Profile - Subject, (member(Profile, Profiles), member(Subject, Subjects), voluntary_answer_count(Profile, Subject, 1)), SingleCases),
    SingleCases == Cases.

verdict_count(Subject, Count) :-
    cbw_incident_reporting_profile_for(Subject, Profile),
    findall(Verdict, decide_cbw_incident_reporting(Profile, Verdict), Verdicts),
    length(Verdicts, Count).

answer_count(duty, Profile, Count) :-
    findall(Result, incident_reporting_duty(Profile, Result, _, _), Results),
    length(Results, Count).
answer_count(significance, Profile, Count) :-
    findall(Result, incident_significance(Profile, Result, _, _), Results),
    length(Results, Count).
answer_count(steps, Profile, Count) :-
    findall(Result, incident_reporting_steps(Profile, Result, _), Results),
    length(Results, Count).
answer_count(recipient_incident, Profile, Count) :-
    findall(Result, recipient_incident_information_duty(Profile, Result, _, _), Results),
    length(Results, Count).
answer_count(recipient_threat, Profile, Count) :-
    findall(Result, recipient_threat_information_duty(Profile, Result, _, _), Results),
    length(Results, Count).

one_answer_each(Subject) :-
    cbw_incident_reporting_profile_for(Subject, Profile),
    findall(Query - Count, (member(Query, [duty, significance, steps, recipient_incident, recipient_threat]), answer_count(Query, Profile, Count)), Counts),
    Counts == [duty - 1, significance - 1, steps - 1, recipient_incident - 1, recipient_threat - 1].

well_shaped(reportable, _, [_|_]).
well_shaped(not_reportable(_), _, [_|_]).
well_shaped(indeterminate([_]), [], []).
well_shaped(needs_legal_review(_, _), [], []).
well_shaped(input_problems([_|_]), [], []).

basis_drawn_from_profile(_, []).
basis_drawn_from_profile(Profile, [outside_fact(Key, Value)|Facts]) :-
    member(attribute(Key, Value), Profile),
    basis_drawn_from_profile(Profile, Facts).

end_after_start(Start) :-
    report_period_end([], final_report, Start, ends(End), _),
    Start = date(StartYear, StartMonth, StartDay),
    End = date(EndYear, EndMonth, EndDay),
    EndYear * 10000 + EndMonth * 100 + EndDay #> StartYear * 10000 + StartMonth * 100 + StartDay,
    EndDay #=< StartDay.

voluntary_answer_count(Profile, Subject, Count) :-
    findall(Result, voluntary_report_possible(Profile, Subject, Result, _), Results),
    length(Results, Count).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_one_verdict, determinism_every_query_gives_one_answer_per_subject, every_duty_answer_is_well_shaped, every_basis_copies_present_outside_facts, every_report_step_has_one_non_empty_content, the_end_of_one_month_is_after_its_start, the_end_is_the_same_for_the_three_month_steps, every_hour_past_twenty_four_makes_an_early_warning_late, every_hour_up_to_twenty_four_needs_the_judgement, every_hour_past_seventy_two_makes_a_notification_late, voluntary_notification_has_one_answer_for_every_class_and_subject]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
