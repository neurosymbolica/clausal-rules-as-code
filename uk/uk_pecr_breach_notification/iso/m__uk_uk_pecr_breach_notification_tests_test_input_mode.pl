% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [personal_data_breach_notification_status/3, breach_notification_verdict/4, authority_notification_content_check/3, subscriber_or_user_notification_check/3, authority_notification_period_end/3, notification_period_end_other_reading/4, uk_pecr_breach_notification_status/2, uk_pecr_breach_notification_status_values/1]).
:- use_module(m__uk_uk_pecr_breach_notification_fixtures, [uk_pecr_breach_notification_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    uk_pecr_breach_notification_profile_for(likely_harm_unprotected, Profile),
    findall(Status, uk_pecr_breach_notification_status(Profile, Status), [BaselineStatus]),
    uk_pecr_breach_notification_status(Profile, BaselineStatus).
test(bound_both_notifications_due) :-
    uk_pecr_breach_notification_profile_for(likely_harm_unprotected, Profile),
    personal_data_breach_notification_status(Profile, authority_and_individual_notification_due, [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3)]).
test(bound_commission_requirement_both_due) :-
    uk_pecr_breach_notification_profile_for(commission_required, Profile),
    personal_data_breach_notification_status(Profile, authority_and_individual_notification_due, [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3)]).
test(bound_authority_only) :-
    uk_pecr_breach_notification_profile_for(likely_harm_protected, Profile),
    personal_data_breach_notification_status(Profile, authority_notification_due, [cite(uk_si_2003_2426_reg_5a_2)]).
test(bound_not_applicable) :-
    uk_pecr_breach_notification_profile_for(no_personal_data_breach, Profile),
    personal_data_breach_notification_status(Profile, not_applicable, [cite(uk_si_2003_2426_reg_5a_2)]).
test(bound_indeterminate) :-
    uk_pecr_breach_notification_profile_for(status_incomplete, Profile),
    personal_data_breach_notification_status(Profile, indeterminate([authority_required_individual_notification]), []).
test(bound_eligible_at_72_hours) :-
    uk_pecr_breach_notification_profile_for(late_without_reasons, Profile),
    breach_notification_verdict(Profile, 72, eligible, [cite(uk_si_2003_2426_reg_5a_2)]).
test(bound_reasons_for_delay_at_73_hours) :-
    uk_pecr_breach_notification_profile_for(late_without_reasons, Profile),
    breach_notification_verdict(Profile, 73, notification_requirement_not_met(reasons_for_delay), [cite(uk_si_2003_2426_reg_5a_3a)]).
test(bound_where_feasible_at_73_hours) :-
    uk_pecr_breach_notification_profile_for(late_reasons_not_justified, Profile),
    breach_notification_verdict(Profile, 73, notification_requirement_not_met(within_72_hours_where_feasible), [cite(uk_si_2003_2426_reg_5a_2)]).
test(bound_undue_delay_at_72_hours) :-
    uk_pecr_breach_notification_profile_for(unduly_delayed_in_time, Profile),
    breach_notification_verdict(Profile, 72, notification_requirement_not_met(without_undue_delay), [cite(uk_si_2003_2426_reg_5a_2)]).
test(bound_ineligible) :-
    uk_pecr_breach_notification_profile_for(not_a_service_provider, Profile),
    breach_notification_verdict(Profile, 5, ineligible, [cite(uk_si_2003_2426_reg_5a_2)]).
test(bound_content_all_met) :-
    uk_pecr_breach_notification_profile_for(likely_harm_unprotected, Profile),
    authority_notification_content_check(Profile, all_requirements_met, [cite(uk_si_2003_2426_reg_5a_4)]).
test(bound_content_missing_consequences) :-
    uk_pecr_breach_notification_profile_for(content_missing_consequences, Profile),
    authority_notification_content_check(Profile, requirements_not_met([consequences_of_breach]), [cite(uk_si_2003_2426_reg_5a_4)]).
test(bound_subscriber_two_items) :-
    uk_pecr_breach_notification_profile_for(communication_late_without_contact, Profile),
    subscriber_or_user_notification_check(Profile, requirements_not_met([without_undue_delay, contact_point]), [cite(uk_si_2003_2426_reg_5a_3), cite(uk_si_2003_2426_reg_5a_5)]).
test(bound_own_end) :-
    authority_notification_period_end(date(2026, 12, 1), 10, period_end(date(2026, 12, 4), 11)).
test(bound_other_reading_end) :-
    notification_period_end_other_reading(date(2026, 12, 1), 10, drafters_reading(start_of_hour), period_end(date(2026, 12, 4), 10)).
test(unbound_profile_is_refused) :-
    findall(Result - Citations, personal_data_breach_notification_status(_, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(profile)]) - []].
test(partial_list_profile_is_refused) :-
    findall(Result, authority_notification_content_check([attribute(notification_describes_nature_of_breach, true)|_], Result, _), Answers),
    Answers == [input_problems([wrong_type(profile)])].
test(unbound_hours_are_refused) :-
    findall(Verdict - Cites, breach_notification_verdict([], _, Verdict, Cites), Answers),
    Answers == [input_problems([wrong_type(hours_elapsed)]) - []].
test(non_integer_hours_are_refused) :-
    breach_notification_verdict([], 72.0, input_problems([wrong_type(hours_elapsed)]), []).
test(profile_problems_come_before_the_hours) :-
    breach_notification_verdict([attribute(authority_required_individual_notification, unsure)], -3, input_problems([wrong_type(authority_required_individual_notification), wrong_type(hours_elapsed)]), []).
test(unbound_awareness_date_is_refused) :-
    findall(PeriodEnd, authority_notification_period_end(_, 10, PeriodEnd), PeriodEnds),
    PeriodEnds == [input_problems([wrong_type(awareness_date)])].
test(float_awareness_hour_is_refused) :-
    authority_notification_period_end(date(2026, 12, 1), 10.0, input_problems([wrong_type(awareness_hour)])).
test(other_reading_refuses_with_its_label) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(not_a_date, -1, Reading, PeriodEnd), Answers),
    Answers == [drafters_reading(start_of_hour) - input_problems([wrong_type(awareness_date), wrong_type(awareness_hour)])].

test(every_other_bound_status_is_rejected, fail) :-
    uk_pecr_breach_notification_profile_for(likely_harm_unprotected, Profile),
    findall(Status, uk_pecr_breach_notification_status(Profile, Status), [BaselineStatus]),
    uk_pecr_breach_notification_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    uk_pecr_breach_notification_status(Profile, Other).

cp_test_names([status_holds_with_the_verdict_bound, bound_both_notifications_due, bound_commission_requirement_both_due, bound_authority_only, bound_not_applicable, bound_indeterminate, bound_eligible_at_72_hours, bound_reasons_for_delay_at_73_hours, bound_where_feasible_at_73_hours, bound_undue_delay_at_72_hours, bound_ineligible, bound_content_all_met, bound_content_missing_consequences, bound_subscriber_two_items, bound_own_end, bound_other_reading_end, unbound_profile_is_refused, partial_list_profile_is_refused, unbound_hours_are_refused, non_integer_hours_are_refused, profile_problems_come_before_the_hours, unbound_awareness_date_is_refused, float_awareness_hour_is_refused, other_reading_refuses_with_its_label]).
cp_test_fail_names([every_other_bound_status_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
