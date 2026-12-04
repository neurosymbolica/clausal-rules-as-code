% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_reporting_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1, min_list/2, max_list/2]).
:- use_module(m__eu_nis2_incident_reporting_nis2_incident_reporting, [decide_nis2_incident_reporting/2, incident_significance/3, incident_reporting_steps/2, incident_reporting_steps_settled/3, reporting_step_timeliness/4]).
:- use_module(m__eu_nis2_incident_reporting_fixtures, [nis2_incident_reporting_subject/1, nis2_incident_reporting_profile_for/2]).

subject_classifies(Subject) :-
    nis2_incident_reporting_subject(Subject),
    nis2_incident_reporting_profile_for(Subject, Profile),
    decide_nis2_incident_reporting(Profile, _Verdict).

subject_profile(Subject, Profile) :-
    nis2_incident_reporting_subject(Subject),
    nis2_incident_reporting_profile_for(Subject, Profile).

all_subjects(Subjects) :-
    findall(Subject, nis2_incident_reporting_subject(Subject), Subjects).

one_verdict(Subject) :-
    subject_profile(Subject, Profile),
    findall(Verdict, decide_nis2_incident_reporting(Profile, Verdict), [_]).

one_steps_answer(Subject) :-
    subject_profile(Subject, Profile),
    findall(Steps, incident_reporting_steps(Profile, Steps), [_]).

one_settled_answer(Subject) :-
    subject_profile(Subject, Profile),
    findall(Steps - WaitingKeys, incident_reporting_steps_settled(Profile, Steps, WaitingKeys), [_]).

timeliness_case(Subject - ReportingStep - HoursElapsed) :-
    nis2_incident_reporting_subject(Subject),
    member(ReportingStep, [early_warning, incident_notification]),
    member(HoursElapsed, [0, 24, 25, 72, 73]).

one_timeliness_answer(Subject - ReportingStep - HoursElapsed) :-
    timeliness_case(Subject - ReportingStep - HoursElapsed),
    nis2_incident_reporting_profile_for(Subject, Profile),
    findall(Result, reporting_step_timeliness(Profile, ReportingStep, HoursElapsed, Result), [_]).

test(totality_every_subject_classifies) :-
    findall(Subject, nis2_incident_reporting_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_one_verdict) :-
    all_subjects(Subjects),
    findall(Subject, one_verdict(Subject), Singles),
    Singles == Subjects.
test(determinism_every_subject_has_one_steps_answer) :-
    all_subjects(Subjects),
    findall(Subject, one_steps_answer(Subject), Singles),
    Singles == Subjects.
test(determinism_every_subject_has_one_settled_answer) :-
    all_subjects(Subjects),
    findall(Subject, one_settled_answer(Subject), Singles),
    Singles == Subjects.
test(determinism_every_subject_has_one_timeliness_answer) :-
    findall(Case, timeliness_case(Case), Cases),
    findall(Case, one_timeliness_answer(Case), Singles),
    Singles == Cases.
test(every_generated_profile_has_one_answer_per_query) :-
    findall(Profile, classified_profile(Profile), Profiles),
    length(Profiles, 432),
    findall(Profile, (classified_profile(Profile), one_answer_each(Profile)), Singles),
    Singles == Profiles.
test(a_recorded_classification_false_changes_nothing) :-
    findall(Profile, significance_profile(Profile), Profiles),
    length(Profiles, 144),
    findall(Profile, (significance_profile(Profile), recorded_false_agrees(Profile)), Agreeing),
    Agreeing == Profiles.
test(a_recorded_classification_true_always_gives_significant) :-
    findall(Profile, significance_profile(Profile), Profiles),
    findall(Profile, (significance_profile(Profile), recorded_true_settles(Profile)), Settled),
    Settled == Profiles.
test(settled_steps_agree_with_the_steps) :-
    findall(Profile, classified_profile(Profile), Profiles),
    findall(Profile, (classified_profile(Profile), settled_consistent(Profile)), Consistent),
    Consistent == Profiles.
test(every_non_final_status_has_no_citation) :-
    findall(Profile, classified_profile(Profile), Profiles),
    findall(Profile, (classified_profile(Profile), status_has_its_citation_shape(Profile)), Shaped),
    Shaped == Profiles.
test(significance_cites_only_article_23_paragraph_3) :-
    findall(CitationKey, (classified_profile(Profile), incident_significance(Profile, _, Citations), member(cite(CitationKey), Citations)), CitationKeys),
    sort(CitationKeys, CitationKeySet),
    CitationKeySet == [eu_dir_2022_2555_art_23_3, eu_dir_2022_2555_art_23_3_a, eu_dir_2022_2555_art_23_3_b].
test(steps_cite_only_article_23_paragraph_4) :-
    findall(CitationKey, (classified_profile(Profile), incident_reporting_steps(Profile, Steps), member(step_due(_, _, cite(CitationKey)), Steps)), CitationKeys),
    sort(CitationKeys, CitationKeySet),
    CitationKeySet == [eu_dir_2022_2555_art_23_4, eu_dir_2022_2555_art_23_4_a, eu_dir_2022_2555_art_23_4_b, eu_dir_2022_2555_art_23_4_c, eu_dir_2022_2555_art_23_4_d, eu_dir_2022_2555_art_23_4_e].
test(the_early_warning_turns_late_after_twenty_four_hours) :-
    hours_with_result([attribute(early_warning_without_undue_delay, true)], early_warning, late(hour_limit), LateHours),
    min_list(LateHours, 25),
    length(LateHours, 76).
test(the_early_warning_is_on_time_up_to_twenty_four_hours) :-
    hours_with_result([attribute(early_warning_without_undue_delay, true)], early_warning, on_time, OnTimeHours),
    max_list(OnTimeHours, 24),
    length(OnTimeHours, 25).
test(the_ordinary_notification_turns_late_after_seventy_two_hours) :-
    hours_with_result([attribute(trust_service_provider_incident_affects_trust_services, false), attribute(incident_notification_without_undue_delay, true)], incident_notification, late(hour_limit), LateHours),
    min_list(LateHours, 73),
    length(LateHours, 28).
test(the_trust_service_notification_turns_late_after_twenty_four_hours) :-
    hours_with_result([attribute(trust_service_provider_incident_affects_trust_services, true), attribute(incident_notification_without_undue_delay, true)], incident_notification, late(hour_limit), LateHours),
    min_list(LateHours, 25),
    length(LateHours, 76).

judgement_state(absent).
judgement_state(true).
judgement_state(false).
judgement_state(unsure).

crisp_state(absent).
crisp_state(true).
crisp_state(false).

present_attributes([], []).
present_attributes([_ - absent|KeyStates], Attributes) :-
    present_attributes(KeyStates, Attributes).
present_attributes([ProfileKey - Value|KeyStates], [attribute(ProfileKey, Value)|Attributes]) :-
    dif(Value, absent),
    present_attributes(KeyStates, Attributes).

significance_profile(Profile) :-
    judgement_state(SevereState),
    judgement_state(DamageState),
    crisp_state(TrustState),
    crisp_state(OngoingState),
    present_attributes([severe_operational_disruption_or_financial_loss - SevereState, considerable_damage_to_other_persons - DamageState, trust_service_provider_incident_affects_trust_services - TrustState, incident_ongoing_at_final_report_due - OngoingState], Profile).

classified_profile(Profile) :-
    significance_profile(BaseProfile),
    crisp_state(ClassificationState),
    present_attributes([incident_classified_as_significant - ClassificationState], Classification),
    append(BaseProfile, Classification, Profile).

one_answer_each(Profile) :-
    findall(Status - Citations, incident_significance(Profile, Status, Citations), [_]),
    findall(Steps, incident_reporting_steps(Profile, Steps), [_]),
    findall(SettledSteps - WaitingKeys, incident_reporting_steps_settled(Profile, SettledSteps, WaitingKeys), [_]).

recorded_false_agrees(Profile) :-
    append(Profile, [attribute(incident_classified_as_significant, false)], Recorded),
    incident_significance(Profile, Status, Citations),
    incident_significance(Recorded, Status, Citations),
    incident_reporting_steps(Profile, Steps),
    incident_reporting_steps(Recorded, Steps),
    incident_reporting_steps_settled(Profile, SettledSteps, WaitingKeys),
    incident_reporting_steps_settled(Recorded, SettledSteps, WaitingKeys).

recorded_true_settles(Profile) :-
    append(Profile, [attribute(incident_classified_as_significant, true)], Recorded),
    incident_significance(Recorded, significant, _).

settled_consistent(Profile) :-
    incident_reporting_steps_settled(Profile, SettledSteps, WaitingKeys),
    settled_matches_steps(WaitingKeys, Profile, SettledSteps).

settled_matches_steps([], Profile, SettledSteps) :-
    incident_reporting_steps(Profile, SettledSteps).
settled_matches_steps([WaitingKey], Profile, SettledSteps) :-
    incident_reporting_steps(Profile, indeterminate([WaitingKey])),
    clausal_is_list(SettledSteps).

citation_shape(significant, [_|_]).
citation_shape(not_significant, [_, _]).
citation_shape(indeterminate(_), []).
citation_shape(needs_legal_review(_, _), []).

status_has_its_citation_shape(Profile) :-
    incident_significance(Profile, Status, Citations),
    citation_shape(Status, Citations).

hours_with_result(Profile, ReportingStep, Result, HoursList) :-
    findall(HoursElapsed, (between(0, 100, HoursElapsed), reporting_step_timeliness(Profile, ReportingStep, HoursElapsed, Result)), HoursList).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_one_verdict, determinism_every_subject_has_one_steps_answer, determinism_every_subject_has_one_settled_answer, determinism_every_subject_has_one_timeliness_answer, every_generated_profile_has_one_answer_per_query, a_recorded_classification_false_changes_nothing, a_recorded_classification_true_always_gives_significant, settled_steps_agree_with_the_steps, every_non_final_status_has_no_citation, significance_cites_only_article_23_paragraph_3, steps_cite_only_article_23_paragraph_4, the_early_warning_turns_late_after_twenty_four_hours, the_early_warning_is_on_time_up_to_twenty_four_hours, the_ordinary_notification_turns_late_after_seventy_two_hours, the_trust_service_notification_turns_late_after_twenty_four_hours]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
