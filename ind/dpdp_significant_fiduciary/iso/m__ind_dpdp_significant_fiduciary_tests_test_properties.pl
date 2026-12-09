% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_significant_fiduciary_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ind_dpdp_significant_fiduciary_dpdp_significant_fiduciary, [decide_dpdp_significant_fiduciary/2, duty_status/4, assessment_period/3, duty_contents/2]).
:- use_module(m__ind_dpdp_significant_fiduciary_kernel, [calendar_day_on_or_after/2]).
:- use_module(m__ind_dpdp_significant_fiduciary_fixtures, [dpdp_significant_fiduciary_subject/1, dpdp_significant_fiduciary_profile_for/2]).

duty_atom(data_protection_officer).
duty_atom(independent_data_auditor).
duty_atom(periodic_impact_assessment).
duty_atom(periodic_audit).
duty_atom(report_to_board).
duty_atom(algorithmic_due_diligence).
duty_atom(specified_data_kept_in_india).

rule_13_duty(report_to_board).
rule_13_duty(algorithmic_due_diligence).
rule_13_duty(specified_data_kept_in_india).

topic_atom(data_protection_officer).
topic_atom(periodic_impact_assessment).
topic_atom(report_to_board).

all_duties(Duties) :-
    findall(Duty, duty_atom(Duty), Duties).

build_profile([], []).
build_profile([_ - absent|Pairs], Profile) :-
    build_profile(Pairs, Profile).
build_profile([Key - Value|Pairs], [attribute(Key, Value)|Profile]) :-
    dif(Value, absent),
    build_profile(Pairs, Profile).

profile_with(InForce, Designation, ReferenceDay, Specified, Profile) :-
    member(InForce, [absent, true, false]),
    member(Designation, [absent, true, false, unsure]),
    member(ReferenceDay, [absent, date(2027, 5, 12), date(2027, 5, 13)]),
    member(Specified, [absent, true, false]),
    build_profile([section_10_in_force_on_reference_date - InForce, is_significant_data_fiduciary - Designation, reference_date - ReferenceDay, processes_specified_personal_data - Specified], Profile).

one_duty_answer(Profile, Duty) :-
    findall(Result - Citations, duty_status(Duty, Profile, Result, Citations), Answers),
    length(Answers, 1).

all_duties_one_answer(Profile) :-
    all_duties(Duties),
    maplist(one_duty_answer(Profile), Duties).

citation_shape(indeterminate(_), []).
citation_shape(needs_legal_review(_, _), []).
citation_shape(input_problems(_), []).
citation_shape(Result, [_|_]) :-
    atom(Result).

duty_citations_well_shaped(Profile, Duty) :-
    duty_status(Duty, Profile, Result, Citations),
    citation_shape(Result, Citations).

all_duties_well_cited(Profile) :-
    all_duties(Duties),
    maplist(duty_citations_well_shaped(Profile), Duties).

duty_gives(Expected, Profile, Duty) :-
    findall(Result, duty_status(Duty, Profile, Result, _), Results),
    Results == [Expected].

exactly_one_verdict(Subject) :-
    dpdp_significant_fiduciary_profile_for(Subject, Profile),
    findall(Verdict, decide_dpdp_significant_fiduciary(Profile, Verdict), Verdicts),
    length(Verdicts, 1).

subject_profile(Subject, Profile) :-
    dpdp_significant_fiduciary_profile_for(Subject, Profile).

subject_classifies(Subject) :-
    dpdp_significant_fiduciary_subject(Subject),
    dpdp_significant_fiduciary_profile_for(Subject, Profile),
    decide_dpdp_significant_fiduciary(Profile, _Verdict).

test(totality_every_subject_classifies) :-
    findall(Subject, dpdp_significant_fiduciary_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_one_verdict) :-
    findall(Subject, dpdp_significant_fiduciary_subject(Subject), Subjects),
    maplist(exactly_one_verdict, Subjects).
test(determinism_every_subject_every_duty) :-
    findall(Profile, (dpdp_significant_fiduciary_subject(Subject), subject_profile(Subject, Profile)), Profiles),
    maplist(all_duties_one_answer, Profiles).
test(determinism_every_key_combination_every_duty) :-
    findall(Profile, profile_with(_, _, _, _, Profile), Profiles),
    length(Profiles, 108),
    maplist(all_duties_one_answer, Profiles).
test(non_final_results_carry_no_citations) :-
    findall(Profile, profile_with(_, _, _, _, Profile), Profiles),
    maplist(all_duties_well_cited, Profiles).
test(section_10_off_gives_not_in_force_for_every_duty) :-
    findall(Profile, profile_with(false, _, _, _, Profile), Profiles),
    all_duties(Duties),
    findall(Profile - Duty, (member(Profile, Profiles), member(Duty, Duties)), Pairs),
    maplist(pair_gives(not_in_force), Pairs).
test(rule_13_duties_before_commencement_are_not_in_force) :-
    findall(Profile, profile_with(_, _, date(2027, 5, 12), _, Profile), Profiles),
    findall(Profile - Duty, (member(Profile, Profiles), rule_13_duty(Duty)), Pairs),
    maplist(pair_gives(not_in_force), Pairs).
test(not_designated_owes_no_duty_once_in_force) :-
    findall(Profile, profile_with(true, false, date(2027, 5, 13), _, Profile), Profiles),
    all_duties(Duties),
    findall(Profile - Duty, (member(Profile, Profiles), member(Duty, Duties)), Pairs),
    maplist(pair_gives(not_required), Pairs).
test(act_duties_ignore_the_day_and_the_specification) :-
    findall(Profile, profile_with(true, true, _, _, Profile), Profiles),
    findall(Profile - Duty, (member(Profile, Profiles), member(Duty, [data_protection_officer, independent_data_auditor])), Pairs),
    maplist(pair_gives(required), Pairs).
test(every_period_holds_its_day) :-
    maplist(period_holds(date(2028, 2, 29)), [date(2028, 2, 29), date(2028, 12, 31), date(2029, 2, 27), date(2029, 2, 28), date(2029, 3, 1), date(2031, 2, 28), date(2032, 2, 28), date(2032, 2, 29), date(2032, 3, 1), date(2100, 2, 28), date(2100, 3, 1)]).
test(a_far_future_year_has_a_period) :-
    period_holds(date(9999, 12, 31), date(10001, 1, 1)).
test(duty_contents_single_solution_per_topic) :-
    findall(Topic, topic_atom(Topic), Topics),
    maplist(one_contents_answer, Topics).
test(content_item_atoms_are_distinct) :-
    findall(Name, (topic_atom(Topic), duty_contents(Topic, Items), member(content_item(Name, _), Items)), Names),
    length(Names, 7),
    sort(Names, NameSet),
    length(NameSet, 7).

pair_gives(Expected, Profile - Duty) :-
    duty_gives(Expected, Profile, Duty).

period_holds(Notified, OnDay) :-
    findall(Period, assessment_period(Notified, OnDay, Period), Periods),
    Periods = [twelve_month_period(PeriodStart, PeriodEnd)],
    calendar_day_on_or_after(OnDay, PeriodStart),
    calendar_day_on_or_after(PeriodEnd, OnDay).

one_contents_answer(Topic) :-
    findall(Items, duty_contents(Topic, Items), Answers),
    length(Answers, 1).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_one_verdict, determinism_every_subject_every_duty, determinism_every_key_combination_every_duty, non_final_results_carry_no_citations, section_10_off_gives_not_in_force_for_every_duty, rule_13_duties_before_commencement_are_not_in_force, not_designated_owes_no_duty_once_in_force, act_duties_ignore_the_day_and_the_specification, every_period_holds_its_day, a_far_future_year_has_a_period, duty_contents_single_solution_per_topic, content_item_atoms_are_distinct]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
