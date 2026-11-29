% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_arts33_34_breach_notification_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(library(clpz)).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_breach_notification_verdict, [decide_breach_notification_verdict/2, breach_notification_verdict/4, notification_obligation/2, authority_notification_deadline/3, authority_notification_period_end/3]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_fixtures, [gdpr_arts33_34_breach_notification_subject/1, gdpr_arts33_34_breach_notification_profile_for/2]).

subject_classifies(Subject) :-
    gdpr_arts33_34_breach_notification_subject(Subject),
    gdpr_arts33_34_breach_notification_profile_for(Subject, Profile),
    decide_breach_notification_verdict(Profile, _Verdict).

subject_set(SubjectSet) :-
    findall(Subject, gdpr_arts33_34_breach_notification_subject(Subject), Subjects),
    sort(Subjects, SubjectSet).

expected_cites(eligible, [cite(eu_reg_2016_679_art_33_1)]).
expected_cites(ineligible, [cite(eu_reg_2016_679_art_33_1)]).
expected_cites(notification_requirement_not_met(_), [cite(eu_reg_2016_679_art_33_1)]).
expected_cites(indeterminate(_), []).
expected_cites(needs_legal_review(_, _), []).
expected_cites(input_problems(_), []).

cites_consistent(Subject) :-
    gdpr_arts33_34_breach_notification_subject(Subject),
    gdpr_arts33_34_breach_notification_profile_for(Subject, Case),
    decide_breach_notification_verdict(Case, breach_notification_verdict_verdict(Verdict, Cites)),
    expected_cites(Verdict, Expected),
    Cites == Expected.

exactly_one_verdict(Subject) :-
    gdpr_arts33_34_breach_notification_subject(Subject),
    gdpr_arts33_34_breach_notification_profile_for(Subject, Case),
    findall(Verdict, decide_breach_notification_verdict(Case, Verdict), [_]).

exactly_one_obligation(Subject) :-
    gdpr_arts33_34_breach_notification_subject(Subject),
    gdpr_arts33_34_breach_notification_profile_for(Subject, notification(Profile, _)),
    findall(Obligation, notification_obligation(Profile, Obligation), [_]).

article_thirty_four_term(communicate_to_data_subject(_)).
article_thirty_four_term(no_communication_required(_)).
article_thirty_four_term(public_communication_or_similar_measure(_)).

article_thirty_three_term(no_notification_required(cite(eu_reg_2016_679_art_33_1))).
article_thirty_three_term(notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1))).

final_controller_list(Subject, List) :-
    gdpr_arts33_34_breach_notification_subject(Subject),
    gdpr_arts33_34_breach_notification_profile_for(Subject, notification(Profile, _)),
    member(attribute(party_role, controller), Profile),
    notification_obligation(Profile, List),
    clausal_is_list(List).

well_shaped_list(Subject) :-
    final_controller_list(Subject, List),
    List = [First, Second|_],
    article_thirty_three_term(First),
    Second == document_breach(cite(eu_reg_2016_679_art_33_5)),
    findall(Term, (member(Term, List), article_thirty_four_term(Term)), [_]).

on_time_profile([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true), attribute(notification_accompanied_by_reasons_for_delay, false)]).

test(totality_every_subject_classifies) :-
    subject_set(SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_exactly_one_verdict) :-
    subject_set(SubjectSet),
    findall(Subject, exactly_one_verdict(Subject), OneVerdict),
    sort(OneVerdict, SubjectSet).
test(determinism_every_subject_has_exactly_one_obligation_answer) :-
    subject_set(SubjectSet),
    findall(Subject, exactly_one_obligation(Subject), OneObligation),
    sort(OneObligation, SubjectSet).
test(citation_completeness_cites_follow_the_verdict) :-
    subject_set(SubjectSet),
    findall(Subject, cites_consistent(Subject), Consistent),
    sort(Consistent, SubjectSet).
test(every_final_controller_list_is_in_article_order) :-
    findall(Subject, final_controller_list(Subject, _), Listed),
    Listed = [_, _, _, _, _|_],
    sort(Listed, ListedSet),
    findall(Subject, well_shaped_list(Subject), Shaped),
    sort(Shaped, ListedSet).
test(every_hour_up_to_seventy_two_is_eligible) :-
    on_time_profile(Profile),
    findall(Hours, (between(0, 72, Hours), breach_notification_verdict(Profile, Hours, eligible, _)), InTime),
    length(InTime, 73).
test(every_hour_after_seventy_two_needs_reasons) :-
    on_time_profile(Profile),
    findall(Hours, (between(73, 200, Hours), breach_notification_verdict(Profile, Hours, notification_requirement_not_met(reasons_for_delay), _)), Late),
    length(Late, 128).
test(every_day_of_a_month_has_one_deadline) :-
    findall(Day - Deadline, (between(1, 31, Day), authority_notification_deadline(date(2026, 1, Day), Deadline, 72), Deadline = date(_, _, _)), Deadlines),
    length(Deadlines, 31).
test(every_clock_hour_ends_one_hour_later) :-
    findall(Hour, (between(0, 23, Hour), authority_notification_period_end(date(2026, 1, 1), Hour, period_end(date(2026, 1, 4), EndHour)), EndHour #= Hour + 1), Hours),
    length(Hours, 24).

test(no_hour_after_seventy_two_is_eligible_without_reasons, fail) :-
    on_time_profile(Profile),
    between(73, 200, Hours),
    breach_notification_verdict(Profile, Hours, eligible, _).
test(late_is_never_ineligible, fail) :-
    between(73, 200, Hours),
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_accompanied_by_reasons_for_delay, true), attribute(delay_justified_by_reasons, false)], Hours, ineligible, _).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_exactly_one_verdict, determinism_every_subject_has_exactly_one_obligation_answer, citation_completeness_cites_follow_the_verdict, every_final_controller_list_is_in_article_order, every_hour_up_to_seventy_two_is_eligible, every_hour_after_seventy_two_needs_reasons, every_day_of_a_month_has_one_deadline, every_clock_hour_ends_one_hour_later]).
cp_test_fail_names([no_hour_after_seventy_two_is_eligible_without_reasons, late_is_never_ineligible]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
