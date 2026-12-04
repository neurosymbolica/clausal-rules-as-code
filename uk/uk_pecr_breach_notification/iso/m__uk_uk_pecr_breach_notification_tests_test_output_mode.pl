% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [decide_uk_pecr_breach_notification/2, uk_pecr_breach_notification_status/2, personal_data_breach_notification_status/3, breach_notification_verdict/4, authority_notification_content_check/3, subscriber_or_user_notification_check/3, authority_notification_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__uk_uk_pecr_breach_notification_fixtures, [uk_pecr_breach_notification_profile_for/2]).

status_answers(Subject, Answers) :-
    uk_pecr_breach_notification_profile_for(Subject, Profile),
    findall(Result - Citations, personal_data_breach_notification_status(Profile, Result, Citations), Answers).

verdict_answers(Subject, HoursElapsed, Answers) :-
    uk_pecr_breach_notification_profile_for(Subject, Profile),
    findall(Verdict - Cites, breach_notification_verdict(Profile, HoursElapsed, Verdict, Cites), Answers).

content_answers(Subject, Answers) :-
    uk_pecr_breach_notification_profile_for(Subject, Profile),
    findall(Result - Citations, authority_notification_content_check(Profile, Result, Citations), Answers).

subscriber_answers(Subject, Answers) :-
    uk_pecr_breach_notification_profile_for(Subject, Profile),
    findall(Result - Citations, subscriber_or_user_notification_check(Profile, Result, Citations), Answers).

own_ends(Aware, AwarenessHour, PeriodEnds) :-
    findall(PeriodEnd, authority_notification_period_end(Aware, AwarenessHour, PeriodEnd), PeriodEnds).

other_ends(Aware, AwarenessHour, Answers) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(Aware, AwarenessHour, Reading, PeriodEnd), Answers).

test(the_baseline_profile_yields_exactly_one_status) :-
    uk_pecr_breach_notification_profile_for(likely_harm_unprotected, Profile),
    findall(Status, uk_pecr_breach_notification_status(Profile, Status), Statuses),
    Statuses = [_].
test(the_verdict_carries_a_citation) :-
    uk_pecr_breach_notification_profile_for(likely_harm_unprotected, Profile),
    decide_uk_pecr_breach_notification(Profile, uk_pecr_breach_notification_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(status_likely_harm_unprotected) :-
    status_answers(likely_harm_unprotected, Answers),
    Answers == [authority_and_individual_notification_due - [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3)]].
test(status_likely_harm_protected) :-
    status_answers(likely_harm_protected, Answers),
    Answers == [authority_notification_due - [cite(uk_si_2003_2426_reg_5a_2)]].
test(status_commission_required) :-
    status_answers(commission_required, Answers),
    Answers == [authority_and_individual_notification_due - [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3)]].
test(status_no_commission_requirement) :-
    status_answers(no_commission_requirement, Answers),
    Answers == [authority_notification_due - [cite(uk_si_2003_2426_reg_5a_2)]].
test(status_not_a_service_provider) :-
    status_answers(not_a_service_provider, Answers),
    Answers == [not_applicable - [cite(uk_si_2003_2426_reg_5a_2)]].
test(status_no_personal_data_breach) :-
    status_answers(no_personal_data_breach, Answers),
    Answers == [not_applicable - [cite(uk_si_2003_2426_reg_5a_2)]].
test(status_incomplete_asks_for_the_requirement) :-
    status_answers(status_incomplete, Answers),
    Answers == [indeterminate([authority_required_individual_notification]) - []].
test(status_provider_unsure_refers) :-
    status_answers(provider_unsure, Answers),
    Answers == [needs_legal_review(open_textured(breach_provider_of_public_electronic_communications_service, cite(uk_si_2003_2426_reg_5a_1)), [inputs_relied_on([breach_provider_of_public_electronic_communications_service - unsure, personal_data_breach_occurred - true, authority_required_individual_notification - true])]) - []].
test(verdict_in_time_at_72) :-
    verdict_answers(late_without_reasons, 72, Answers),
    Answers == [eligible - [cite(uk_si_2003_2426_reg_5a_2)]].
test(verdict_no_reasons_at_73) :-
    verdict_answers(late_without_reasons, 73, Answers),
    Answers == [notification_requirement_not_met(reasons_for_delay) - [cite(uk_si_2003_2426_reg_5a_3a)]].
test(verdict_reasons_not_justified_at_73) :-
    verdict_answers(late_reasons_not_justified, 73, Answers),
    Answers == [notification_requirement_not_met(within_72_hours_where_feasible) - [cite(uk_si_2003_2426_reg_5a_2)]].
test(verdict_reasons_justified_at_73) :-
    verdict_answers(likely_harm_unprotected, 73, Answers),
    Answers == [eligible - [cite(uk_si_2003_2426_reg_5a_2)]].
test(verdict_undue_delay_at_zero_hours) :-
    verdict_answers(unduly_delayed_in_time, 0, Answers),
    Answers == [notification_requirement_not_met(without_undue_delay) - [cite(uk_si_2003_2426_reg_5a_2)]].
test(verdict_undue_delay_not_read_after_72) :-
    verdict_answers(unduly_delayed_in_time, 100, Answers),
    Answers == [notification_requirement_not_met(reasons_for_delay) - [cite(uk_si_2003_2426_reg_5a_3a)]].
test(verdict_ineligible_without_breach) :-
    verdict_answers(no_personal_data_breach, 200, Answers),
    Answers == [ineligible - [cite(uk_si_2003_2426_reg_5a_2)]].
test(verdict_incomplete_after_72_asks_for_reasons) :-
    verdict_answers(status_incomplete, 80, Answers),
    Answers == [indeterminate([notification_accompanied_by_reasons_for_delay]) - []].
test(verdict_incomplete_within_72_asks_for_undue_delay) :-
    verdict_answers(status_incomplete, 10, Answers),
    Answers == [indeterminate([notification_made_without_undue_delay]) - []].
test(content_all_met) :-
    content_answers(likely_harm_unprotected, Answers),
    Answers == [all_requirements_met - [cite(uk_si_2003_2426_reg_5a_4)]].
test(content_missing_consequences) :-
    content_answers(content_missing_consequences, Answers),
    Answers == [requirements_not_met([consequences_of_breach]) - [cite(uk_si_2003_2426_reg_5a_4)]].
test(content_absent_asks_for_nature) :-
    content_answers(commission_required, Answers),
    Answers == [indeterminate([notification_describes_nature_of_breach]) - []].
test(all_three_content_items_in_order) :-
    findall(Result, authority_notification_content_check([attribute(notification_describes_measures_taken_or_proposed, false), attribute(notification_describes_nature_of_breach, false), attribute(notification_describes_consequences_of_breach, false)], Result, _), Results),
    Results == [requirements_not_met([nature_of_breach, consequences_of_breach, measures_taken_or_proposed])].
test(subscriber_all_met) :-
    subscriber_answers(likely_harm_protected, Answers),
    Answers == [all_requirements_met - [cite(uk_si_2003_2426_reg_5a_3), cite(uk_si_2003_2426_reg_5a_5)]].
test(subscriber_two_items) :-
    subscriber_answers(communication_late_without_contact, Answers),
    Answers == [requirements_not_met([without_undue_delay, contact_point]) - [cite(uk_si_2003_2426_reg_5a_3), cite(uk_si_2003_2426_reg_5a_5)]].
test(subscriber_unsure_timing_refers) :-
    findall(Result, subscriber_or_user_notification_check([attribute(communication_made_without_undue_delay, unsure), attribute(communication_describes_nature_of_breach, true), attribute(communication_gives_contact_point, true), attribute(communication_recommends_mitigation_measures, true)], Result, _), Results),
    Results == [needs_legal_review(open_textured(communication_made_without_undue_delay, cite(uk_si_2003_2426_reg_5a_3)), [inputs_relied_on([communication_made_without_undue_delay - unsure, communication_describes_nature_of_breach - true, communication_gives_contact_point - true, communication_recommends_mitigation_measures - true])])].
test(own_end_ordinary_day) :-
    own_ends(date(2026, 12, 1), 10, PeriodEnds),
    PeriodEnds == [period_end(date(2026, 12, 4), 11)].
test(own_end_hour_zero) :-
    own_ends(date(2026, 12, 1), 0, PeriodEnds),
    PeriodEnds == [period_end(date(2026, 12, 4), 1)].
test(own_end_hour_23_is_end_of_day) :-
    own_ends(date(2026, 12, 30), 23, PeriodEnds),
    PeriodEnds == [period_end(date(2027, 1, 2), 24)].
test(own_end_across_a_leap_day) :-
    own_ends(date(2028, 2, 27), 5, PeriodEnds),
    PeriodEnds == [period_end(date(2028, 3, 1), 6)].
test(own_end_century_not_leap) :-
    own_ends(date(1900, 2, 28), 5, PeriodEnds),
    PeriodEnds == [period_end(date(1900, 3, 3), 6)].
test(own_end_first_day_of_the_range) :-
    own_ends(date(1, 1, 1), 0, PeriodEnds),
    PeriodEnds == [period_end(date(1, 1, 4), 1)].
test(own_end_refuses_31_december_9999) :-
    own_ends(date(9999, 12, 31), 0, PeriodEnds),
    PeriodEnds == [input_problems([wrong_type(awareness_date)])].
test(other_end_ordinary_day) :-
    other_ends(date(2026, 12, 1), 10, Answers),
    Answers == [drafters_reading(start_of_hour) - period_end(date(2026, 12, 4), 10)].
test(other_end_hour_zero_is_end_of_second_day) :-
    other_ends(date(2026, 12, 1), 0, Answers),
    Answers == [drafters_reading(start_of_hour) - period_end(date(2026, 12, 3), 24)].
test(other_end_hour_zero_across_the_year_end) :-
    other_ends(date(2026, 12, 30), 0, Answers),
    Answers == [drafters_reading(start_of_hour) - period_end(date(2027, 1, 1), 24)].
test(other_end_refuses_29_december_9999_at_hour_zero) :-
    other_ends(date(9999, 12, 29), 0, Answers),
    Answers == [drafters_reading(start_of_hour) - input_problems([wrong_type(awareness_date)])].

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, status_likely_harm_unprotected, status_likely_harm_protected, status_commission_required, status_no_commission_requirement, status_not_a_service_provider, status_no_personal_data_breach, status_incomplete_asks_for_the_requirement, status_provider_unsure_refers, verdict_in_time_at_72, verdict_no_reasons_at_73, verdict_reasons_not_justified_at_73, verdict_reasons_justified_at_73, verdict_undue_delay_at_zero_hours, verdict_undue_delay_not_read_after_72, verdict_ineligible_without_breach, verdict_incomplete_after_72_asks_for_reasons, verdict_incomplete_within_72_asks_for_undue_delay, content_all_met, content_missing_consequences, content_absent_asks_for_nature, all_three_content_items_in_order, subscriber_all_met, subscriber_two_items, subscriber_unsure_timing_refers, own_end_ordinary_day, own_end_hour_zero, own_end_hour_23_is_end_of_day, own_end_across_a_leap_day, own_end_century_not_leap, own_end_first_day_of_the_range, own_end_refuses_31_december_9999, other_end_ordinary_day, other_end_hour_zero_is_end_of_second_day, other_end_hour_zero_across_the_year_end, other_end_refuses_29_december_9999_at_hour_zero]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
