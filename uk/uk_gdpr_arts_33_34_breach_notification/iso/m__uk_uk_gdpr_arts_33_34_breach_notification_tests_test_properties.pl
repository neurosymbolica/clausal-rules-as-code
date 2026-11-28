% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_arts_33_34_breach_notification_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_gdpr_arts_33_34_breach_notification_breach_notification_verdict, [decide_breach_notification_verdict/2, breach_notification_verdict/4, notification_obligation/2, authority_notification_content_check/2, data_subject_communication_check/2]).
:- use_module(m__uk_uk_gdpr_arts_33_34_breach_notification_fixtures, [uk_gdpr_arts_33_34_breach_notification_subject/1, uk_gdpr_arts_33_34_breach_notification_profile_for/2]).

subject_classifies(Subject) :-
    uk_gdpr_arts_33_34_breach_notification_subject(Subject),
    uk_gdpr_arts_33_34_breach_notification_profile_for(Subject, Profile),
    decide_breach_notification_verdict(Profile, _Verdict).

all_subjects(Subjects) :-
    findall(Subject, uk_gdpr_arts_33_34_breach_notification_subject(Subject), Found),
    sort(Found, Subjects).

test(totality_every_subject_classifies) :-
    all_subjects(SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_one_verdict_per_subject) :-
    every_subject_has_one_answer(verdict).
test(determinism_one_obligation_per_subject) :-
    every_subject_has_one_answer(obligation).
test(determinism_one_notification_result_per_subject) :-
    every_subject_has_one_answer(notification_content).
test(determinism_one_communication_result_per_subject) :-
    every_subject_has_one_answer(communication_content).
test(final_verdicts_cite_article_33_1_and_statuses_cite_nothing) :-
    all_subjects(Subjects),
    findall(Subject, subject_with_matching_citations(Subject), Found),
    sort(Found, Sorted),
    Sorted == Subjects.
test(every_obligation_is_well_formed) :-
    all_subjects(Subjects),
    findall(Subject, subject_with_well_formed_obligation(Subject), Found),
    sort(Found, Sorted),
    Sorted == Subjects.
test(every_content_result_is_well_formed) :-
    all_subjects(Subjects),
    findall(Subject, subject_with_well_formed_results(Subject), Found),
    sort(Found, Sorted),
    Sorted == Subjects.
test(the_verdict_flips_once_at_the_seventy_third_hour) :-
    Profile = [attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true), attribute(notification_accompanied_by_reasons_for_delay, false)],
    findall(HoursElapsed, (between(0, 100, HoursElapsed), breach_notification_verdict(Profile, HoursElapsed, eligible, _Citations)), InTimeHours),
    numlist(0, 72, InTimeHours),
    findall(HoursElapsed, (between(0, 100, HoursElapsed), breach_notification_verdict(Profile, HoursElapsed, notification_requirement_not_met(reasons_for_delay), _Citations)), LateHours),
    numlist(73, 100, LateHours).
test(an_unlikely_risk_is_ineligible_at_every_hour) :-
    Profile = [attribute(breach_unlikely_to_result_in_risk, true)],
    findall(HoursElapsed, (between(0, 200, HoursElapsed), breach_notification_verdict(Profile, HoursElapsed, ineligible, _Citations)), IneligibleHours),
    numlist(0, 200, IneligibleHours).
test(lateness_with_unjustifying_reasons_refers_at_every_late_hour) :-
    late_unjustified_profile(Profile),
    findall(HoursElapsed, (between(73, 200, HoursElapsed), breach_notification_verdict(Profile, HoursElapsed, needs_legal_review(open_textured(delay_justified_by_reasons, cite(uk_gdpr_art_33_1)), _Context), _Citations)), ReferredHours),
    numlist(73, 200, ReferredHours).
test(a_present_no_decision_answers_as_the_default_without_the_pair) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(high_risk_communication_defaulted, DefaultedProfile - _DefaultedHours),
    uk_gdpr_arts_33_34_breach_notification_profile_for(high_risk_communication_no_decision_stated, StatedProfile - _StatedHours),
    notification_obligation(DefaultedProfile, DefaultedList),
    notification_obligation(StatedProfile, StatedList),
    append(StatedList, [inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])], ExpectedList),
    DefaultedList == ExpectedList.

query_answers(verdict, Subject, Answers) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(Subject, Profile - HoursElapsed),
    findall(Verdict - Citations, breach_notification_verdict(Profile, HoursElapsed, Verdict, Citations), Answers).
query_answers(obligation, Subject, Answers) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(Subject, Profile - _HoursElapsed),
    findall(Obligation, notification_obligation(Profile, Obligation), Answers).
query_answers(notification_content, Subject, Answers) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(Subject, Profile - _HoursElapsed),
    findall(Result, authority_notification_content_check(Profile, Result), Answers).
query_answers(communication_content, Subject, Answers) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(Subject, Profile - _HoursElapsed),
    findall(Result, data_subject_communication_check(Profile, Result), Answers).

single_answer([_Answer]).

subject_with_one_answer(Query, Subject) :-
    uk_gdpr_arts_33_34_breach_notification_subject(Subject),
    query_answers(Query, Subject, Answers),
    single_answer(Answers).

every_subject_has_one_answer(Query) :-
    all_subjects(Subjects),
    findall(Subject, subject_with_one_answer(Query, Subject), Found),
    sort(Found, Sorted),
    Sorted == Subjects.

citations_match(eligible, [cite(uk_gdpr_art_33_1)]).
citations_match(ineligible, [cite(uk_gdpr_art_33_1)]).
citations_match(notification_requirement_not_met(_Requirement), [cite(uk_gdpr_art_33_1)]).
citations_match(indeterminate([_Key]), []).
citations_match(needs_legal_review(open_textured(_Key, cite(_CitationKey)), [_Context|_Contexts]), []).
citations_match(input_problems([_Problem|_Problems]), []).

subject_with_matching_citations(Subject) :-
    uk_gdpr_arts_33_34_breach_notification_subject(Subject),
    uk_gdpr_arts_33_34_breach_notification_profile_for(Subject, Profile - HoursElapsed),
    breach_notification_verdict(Profile, HoursElapsed, Verdict, Citations),
    citations_match(Verdict, Citations).

notification_duty(no_notification_required(cite(uk_gdpr_art_33_1))).
notification_duty(notify_supervisory_authority(cite(uk_gdpr_art_33_1))).

communication_duty(communicate_to_data_subject(cite(_CitationKey))).
communication_duty(no_communication_required(cite(_CitationKey))).
communication_duty(public_communication_or_similar_measure(cite(_CitationKey))).

default_tail([]).
default_tail([inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])]).

well_formed_obligation(indeterminate([_Key])).
well_formed_obligation(needs_legal_review(open_textured(_Key, cite(_CitationKey)), [inputs_relied_on(_Pairs)])).
well_formed_obligation(input_problems([_Problem|_Problems])).
well_formed_obligation([notify_controller(cite(uk_gdpr_art_33_2))]).
well_formed_obligation([NotificationTerm, document_breach(cite(uk_gdpr_art_33_5)), CommunicationTerm|Tail]) :-
    notification_duty(NotificationTerm),
    communication_duty(CommunicationTerm),
    default_tail(Tail).

subject_with_well_formed_obligation(Subject) :-
    uk_gdpr_arts_33_34_breach_notification_subject(Subject),
    uk_gdpr_arts_33_34_breach_notification_profile_for(Subject, Profile - _HoursElapsed),
    notification_obligation(Profile, Obligation),
    well_formed_obligation(Obligation).

well_formed_result(all_requirements_met).
well_formed_result(requirements_not_met([_Item|_Items])).
well_formed_result(information_to_follow_in_phases([_Item|_Items])).
well_formed_result(indeterminate([_Key])).
well_formed_result(needs_legal_review(open_textured(_Key, cite(_CitationKey)), [inputs_relied_on(_Pairs)])).
well_formed_result(input_problems([_Problem|_Problems])).

subject_with_well_formed_results(Subject) :-
    uk_gdpr_arts_33_34_breach_notification_subject(Subject),
    uk_gdpr_arts_33_34_breach_notification_profile_for(Subject, Profile - _HoursElapsed),
    authority_notification_content_check(Profile, NotificationResult),
    well_formed_result(NotificationResult),
    data_subject_communication_check(Profile, CommunicationResult),
    well_formed_result(CommunicationResult).

late_unjustified_profile([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_accompanied_by_reasons_for_delay, true), attribute(delay_justified_by_reasons, false)]).

test(lateness_alone_is_never_ineligible, fail) :-
    late_unjustified_profile(Profile),
    between(73, 200, HoursElapsed),
    breach_notification_verdict(Profile, HoursElapsed, ineligible, _Citations).

cp_test_names([totality_every_subject_classifies, determinism_one_verdict_per_subject, determinism_one_obligation_per_subject, determinism_one_notification_result_per_subject, determinism_one_communication_result_per_subject, final_verdicts_cite_article_33_1_and_statuses_cite_nothing, every_obligation_is_well_formed, every_content_result_is_well_formed, the_verdict_flips_once_at_the_seventy_third_hour, an_unlikely_risk_is_ineligible_at_every_hour, lateness_with_unjustifying_reasons_refers_at_every_late_hour, a_present_no_decision_answers_as_the_default_without_the_pair]).
cp_test_fail_names([lateness_alone_is_never_ineligible]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
