% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [decide_uk_pecr_breach_notification/2, uk_pecr_breach_notification_status/2, personal_data_breach_notification_status/3, breach_notification_verdict/4, authority_notification_content_check/3, subscriber_or_user_notification_check/3, authority_notification_period_end/3, notification_period_end_other_reading/4, notification_position/3]).
:- use_module(m__uk_uk_pecr_breach_notification_fixtures, [uk_pecr_breach_notification_profile_for/2]).

test(status_both_due_is_the_one_answer) :-
    uk_pecr_breach_notification_profile_for(fixture_due_both, Profile),
    findall(Result - Citations, personal_data_breach_notification_status(Profile, Result, Citations), Answers),
    Answers == [authority_and_individual_notification_due - [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3)]].
test(status_commission_only_is_the_one_answer) :-
    uk_pecr_breach_notification_profile_for(fixture_provider_no_effect, Profile),
    findall(Result - Citations, personal_data_breach_notification_status(Profile, Result, Citations), Answers),
    Answers == [authority_notification_due - [cite(uk_si_2003_2426_reg_5a_2)]].
test(status_not_applicable_is_the_one_answer) :-
    uk_pecr_breach_notification_profile_for(fixture_not_provider, Profile),
    findall(Result - Citations, personal_data_breach_notification_status(Profile, Result, Citations), Answers),
    Answers == [not_applicable - [cite(uk_si_2003_2426_reg_5a_2)]].
test(status_first_missing_key_is_named) :-
    uk_pecr_breach_notification_profile_for(fixture_missing_likely_effect, Profile),
    findall(Result - Citations, personal_data_breach_notification_status(Profile, Result, Citations), Answers),
    Answers == [indeterminate([breach_likely_to_adversely_affect_subscriber_or_user]) - []].
test(status_referral_carries_the_relied_pairs) :-
    uk_pecr_breach_notification_profile_for(fixture_unsure_provider, Profile),
    findall(Result - Citations, personal_data_breach_notification_status(Profile, Result, Citations), Answers),
    Answers = [needs_legal_review(Reason, [inputs_relied_on(Pairs)|_Provenance]) - []],
    Reason == open_textured(breach_provider_of_public_electronic_communications_service, cite(uk_si_2003_2426_reg_5a_1)),
    Pairs == [breach_provider_of_public_electronic_communications_service - unsure, personal_data_breach_occurred - true, authority_required_individual_notification - false, breach_likely_to_adversely_affect_subscriber_or_user - false, protection_measures_demonstrated_to_authority - false].
test(verdict_reads_the_seventy_two_hour_boundary) :-
    uk_pecr_breach_notification_profile_for(fixture_notified_without_undue_delay, Profile),
    findall(Hours - Verdict, verdict_at_hours(Profile, [71, 72, 73], Hours, Verdict), Pairs),
    Pairs == [71 - eligible, 72 - eligible, 73 - notification_requirement_not_met(reasons_for_delay)].
test(late_verdict_cites_regulation_5a_3a) :-
    uk_pecr_breach_notification_profile_for(fixture_notified_without_undue_delay, Profile),
    findall(Verdict - Cites, breach_notification_verdict(Profile, 73, Verdict, Cites), Answers),
    Answers == [notification_requirement_not_met(reasons_for_delay) - [cite(uk_si_2003_2426_reg_5a_3a)]].
test(justified_reasons_still_need_undue_delay_within_seventy_two_hours) :-
    uk_pecr_breach_notification_profile_for(fixture_late_with_justified_reasons, Profile),
    findall(Verdict - Cites, breach_notification_verdict(Profile, 72, Verdict, Cites), Answers),
    Answers == [indeterminate([notification_made_without_undue_delay]) - []].
test(justified_reasons_are_eligible_after_seventy_two_hours) :-
    uk_pecr_breach_notification_profile_for(fixture_late_with_justified_reasons, Profile),
    findall(Verdict - Cites, breach_notification_verdict(Profile, 100, Verdict, Cites), Answers),
    Answers == [eligible - [cite(uk_si_2003_2426_reg_5a_2)]].
test(content_complete_is_the_one_answer) :-
    uk_pecr_breach_notification_profile_for(fixture_content_complete, Profile),
    findall(Result - Citations, authority_notification_content_check(Profile, Result, Citations), Answers),
    Answers == [all_requirements_met - [cite(uk_si_2003_2426_reg_5a_4)]].
test(subscriber_items_come_in_order) :-
    uk_pecr_breach_notification_profile_for(fixture_subscriber_late_missing_contact, Profile),
    findall(Result - Citations, subscriber_or_user_notification_check(Profile, Result, Citations), Answers),
    Answers == [requirements_not_met([without_undue_delay, contact_point]) - [cite(uk_si_2003_2426_reg_5a_3), cite(uk_si_2003_2426_reg_5a_5)]].
test(own_end_crosses_a_month_end_at_three_hours) :-
    findall(PeriodEnd, own_end_at_hours(date(2026, 1, 30), [0, 12, 23], PeriodEnd), PeriodEnds),
    PeriodEnds == [period_end(date(2026, 2, 2), 1), period_end(date(2026, 2, 2), 13), period_end(date(2026, 2, 2), 24)].
test(own_end_crosses_a_year_end) :-
    findall(PeriodEnd, authority_notification_period_end(date(2026, 12, 30), 5, PeriodEnd), PeriodEnds),
    PeriodEnds == [period_end(date(2027, 1, 2), 6)].
test(own_end_ignores_a_weekend) :-
    findall(PeriodEnd, authority_notification_period_end(date(2026, 10, 2), 20, PeriodEnd), PeriodEnds),
    PeriodEnds == [period_end(date(2026, 10, 5), 21)].
test(other_reading_hour_zero_in_a_common_year) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(2027, 2, 27), 0, Reading, PeriodEnd), Answers),
    Answers == [drafters_reading(start_of_hour) - period_end(date(2027, 3, 1), 24)].
test(other_reading_at_hour_twenty_three) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(2028, 2, 27), 23, Reading, PeriodEnd), Answers),
    Answers == [drafters_reading(start_of_hour) - period_end(date(2028, 3, 1), 23)].
test(position_reads_its_boundary) :-
    findall(Hours - Position, position_at_hours([0, 72, 73, 100001], Hours, Position), Pairs),
    Pairs == [0 - within_72_hours, 72 - within_72_hours, 73 - after_72_hours, 100001 - after_72_hours].
test(position_after_cites_both_paragraphs) :-
    findall(Position - Citations, notification_position(73, Position, Citations), Answers),
    Answers == [after_72_hours - [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3a)]].
test(the_facade_verdict_carries_a_citation) :-
    uk_pecr_breach_notification_profile_for(fixture_due_both, Profile),
    decide_uk_pecr_breach_notification(Profile, uk_pecr_breach_notification_verdict(authority_and_individual_notification_due, [_FirstCitation|_OtherCitations])).
test(the_projected_status_is_one_answer) :-
    uk_pecr_breach_notification_profile_for(fixture_protection_demonstrated, Profile),
    findall(Status, uk_pecr_breach_notification_status(Profile, Status), Statuses),
    Statuses == [authority_notification_due].

verdict_at_hours(Profile, HourCounts, Hours, Verdict) :-
    member(Hours, HourCounts),
    breach_notification_verdict(Profile, Hours, Verdict, _Cites).

own_end_at_hours(Aware, AwarenessHours, PeriodEnd) :-
    member(AwarenessHour, AwarenessHours),
    authority_notification_period_end(Aware, AwarenessHour, PeriodEnd).

position_at_hours(HourCounts, Hours, Position) :-
    member(Hours, HourCounts),
    notification_position(Hours, Position, _Citations).

cp_test_names([status_both_due_is_the_one_answer, status_commission_only_is_the_one_answer, status_not_applicable_is_the_one_answer, status_first_missing_key_is_named, status_referral_carries_the_relied_pairs, verdict_reads_the_seventy_two_hour_boundary, late_verdict_cites_regulation_5a_3a, justified_reasons_still_need_undue_delay_within_seventy_two_hours, justified_reasons_are_eligible_after_seventy_two_hours, content_complete_is_the_one_answer, subscriber_items_come_in_order, own_end_crosses_a_month_end_at_three_hours, own_end_crosses_a_year_end, own_end_ignores_a_weekend, other_reading_hour_zero_in_a_common_year, other_reading_at_hour_twenty_three, position_reads_its_boundary, position_after_cites_both_paragraphs, the_facade_verdict_carries_a_citation, the_projected_status_is_one_answer]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
