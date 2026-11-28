% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [breach_notification_verdict/4, notification_obligation/2, authority_notification_content_check/2, data_subject_communication_check/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_fixtures, [je_data_protection_law_2018_art_20_breach_notification_subject/1, je_data_protection_law_2018_art_20_breach_notification_profile_for/2, je_data_protection_law_2018_art_20_breach_notification_assess/2]).

subject_classifies(Subject) :-
    je_data_protection_law_2018_art_20_breach_notification_subject(Subject),
    je_data_protection_law_2018_art_20_breach_notification_assess(Subject, _Verdict).

verdict_count(Subject, Count) :-
    findall(Verdict, je_data_protection_law_2018_art_20_breach_notification_assess(Subject, Verdict), Verdicts),
    length(Verdicts, Count).

obligation_count(Subject, Count) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(Subject, Profile),
    findall(Obligation, notification_obligation(Profile, Obligation), Obligations),
    length(Obligations, Count).

notification_content_count(Subject, Count) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(Subject, Profile),
    findall(Result, authority_notification_content_check(Profile, Result), Results),
    length(Results, Count).

communication_content_count(Subject, Count) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(Subject, Profile),
    findall(Result, data_subject_communication_check(Profile, Result), Results),
    length(Results, Count).

all_counts(CountGoal, Pairs) :-
    findall(Subject - Count, (je_data_protection_law_2018_art_20_breach_notification_subject(Subject), call(CountGoal, Subject, Count)), Pairs).

exactly_one_answer(_Subject - 1).

controller_list(Subject, Obligation) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(Subject, Profile),
    notification_obligation(Profile, Obligation),
    Obligation = [_, _|_].

three_duty_terms([NotificationTerm, document_breach(cite(je_dp_law_2018_art_20_p_5)), CommunicationTerm]) :-
    notification_duty(NotificationTerm),
    communication_duty(CommunicationTerm).

notification_duty(no_notification_required(cite(je_dp_law_2018_art_20_p_1))).
notification_duty(notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1))).

communication_duty(communicate_to_data_subject(cite(_))).
communication_duty(no_communication_required(cite(_))).
communication_duty(public_communication_or_similar_measure(cite(_))).

verdict_shape(breach_notification_verdict_verdict(eligible, [_|_])).
verdict_shape(breach_notification_verdict_verdict(ineligible, [cite(je_dp_law_2018_art_20_p_1)])).
verdict_shape(breach_notification_verdict_verdict(notification_requirement_not_met(_), [_|_])).
verdict_shape(breach_notification_verdict_verdict(indeterminate([_]), [])).
verdict_shape(breach_notification_verdict_verdict(needs_legal_review(open_textured(_, cite(_)), [inputs_relied_on(_)|_]), [])).
verdict_shape(breach_notification_verdict_verdict(input_problems([_|_]), [])).

test(totality_every_subject_classifies) :-
    findall(Subject, je_data_protection_law_2018_art_20_breach_notification_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_one_verdict) :-
    all_counts(verdict_count, Pairs),
    Pairs = [_|_],
    maplist(exactly_one_answer, Pairs).
test(determinism_every_subject_has_one_obligation) :-
    all_counts(obligation_count, Pairs),
    Pairs = [_|_],
    maplist(exactly_one_answer, Pairs).
test(determinism_every_subject_has_one_notification_content_result) :-
    all_counts(notification_content_count, Pairs),
    Pairs = [_|_],
    maplist(exactly_one_answer, Pairs).
test(determinism_every_subject_has_one_communication_content_result) :-
    all_counts(communication_content_count, Pairs),
    Pairs = [_|_],
    maplist(exactly_one_answer, Pairs).
test(every_final_controller_list_has_three_terms_in_article_order) :-
    findall(Obligation, (je_data_protection_law_2018_art_20_breach_notification_subject(Subject), controller_list(Subject, Obligation)), Lists),
    Lists = [_|_],
    maplist(three_duty_terms, Lists).
test(citations_are_given_exactly_for_final_verdicts) :-
    findall(Verdict, (je_data_protection_law_2018_art_20_breach_notification_subject(Subject), je_data_protection_law_2018_art_20_breach_notification_assess(Subject, Verdict)), Verdicts),
    Verdicts = [_|_],
    maplist(verdict_shape, Verdicts).
test(a_late_notification_is_referred_at_every_hour_after_72) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_late_with_unjustified_reasons, Profile),
    findall(HoursElapsed, (between(73, 120, HoursElapsed), breach_notification_verdict(Profile, HoursElapsed, needs_legal_review(_, _), [])), Referred),
    length(Referred, 48).
test(every_hour_up_to_72_is_in_time) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_in_time_at_72_hours, Profile),
    findall(HoursElapsed, (between(0, 72, HoursElapsed), breach_notification_verdict(Profile, HoursElapsed, eligible, [cite(je_dp_law_2018_art_20_p_1)])), InTime),
    length(InTime, 73).
test(an_unlikely_risk_is_ineligible_at_every_hour) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_unlikely_risk_however_late, Profile),
    findall(HoursElapsed, (between(0, 200, HoursElapsed), breach_notification_verdict(Profile, HoursElapsed, ineligible, _)), Ineligible),
    length(Ineligible, 201).

test(a_late_notification_is_never_ineligible, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_late_with_unjustified_reasons, Profile),
    between(73, 200, HoursElapsed),
    breach_notification_verdict(Profile, HoursElapsed, ineligible, _).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_one_verdict, determinism_every_subject_has_one_obligation, determinism_every_subject_has_one_notification_content_result, determinism_every_subject_has_one_communication_content_result, every_final_controller_list_has_three_terms_in_article_order, citations_are_given_exactly_for_final_verdicts, a_late_notification_is_referred_at_every_hour_after_72, every_hour_up_to_72_is_in_time, an_unlikely_risk_is_ineligible_at_every_hour]).
cp_test_fail_names([a_late_notification_is_never_ineligible]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
