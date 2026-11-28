% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [uk_pecr_breach_notification_status_values/1, personal_data_breach_notification_status/3, breach_notification_verdict/4, authority_notification_content_check/3, subscriber_or_user_notification_check/3]).
:- use_module(m__uk_uk_pecr_breach_notification_fixtures, [uk_pecr_breach_notification_profile_for/2]).

verdict_of(Subject, Verdict) :-
    uk_pecr_breach_notification_profile_for(Subject, case(Profile, HoursElapsed)),
    breach_notification_verdict(Profile, HoursElapsed, Verdict, _).

status_of(Subject, Result) :-
    uk_pecr_breach_notification_profile_for(Subject, case(Profile, _)),
    personal_data_breach_notification_status(Profile, Result, _).

test(the_status_table_holds_every_near_miss_verdict) :-
    uk_pecr_breach_notification_status_values(StatusValues),
    member(eligible, StatusValues),
    member(ineligible, StatusValues),
    member(notification_requirement_not_met(without_undue_delay), StatusValues),
    member(notification_requirement_not_met(reasons_for_delay), StatusValues),
    member(notification_requirement_not_met(within_72_hours_where_feasible), StatusValues).
test(a_provider_with_a_breach_is_eligible) :-
    verdict_of(breach_confirmed_at_10_hours, Verdict),
    Verdict == eligible.
test(not_a_provider_is_ineligible) :-
    verdict_of(not_a_provider, Verdict),
    Verdict == ineligible.
test(no_breach_is_ineligible) :-
    verdict_of(provider_with_no_breach, Verdict),
    Verdict == ineligible.
test(undue_delay_inside_72_hours_is_not_met) :-
    verdict_of(in_time_unduly_delayed, Verdict),
    Verdict == notification_requirement_not_met(without_undue_delay).
test(exactly_72_hours_is_eligible) :-
    verdict_of(in_time_at_72_hours, Verdict),
    Verdict == eligible.
test(seventy_three_hours_without_reasons_is_not_met) :-
    verdict_of(late_at_73_hours_without_reasons, Verdict),
    Verdict == notification_requirement_not_met(reasons_for_delay).
test(justified_reasons_are_eligible) :-
    verdict_of(late_with_justified_reasons, Verdict),
    Verdict == eligible.
test(unjustified_reasons_are_not_met) :-
    verdict_of(late_with_unjustified_reasons, Verdict),
    Verdict == notification_requirement_not_met(within_72_hours_where_feasible).
test(the_contradictory_pair_is_refused) :-
    verdict_of(contradictory_reasons_pair, Verdict),
    Verdict == input_problems([contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])]).
test(not_a_provider_is_not_applicable) :-
    status_of(not_a_provider, Result),
    Result == not_applicable.
test(the_commission_requirement_makes_both_due) :-
    status_of(commission_required_individual_notification, Result),
    Result == authority_and_individual_notification_due.
test(no_adverse_effect_is_the_commission_only) :-
    status_of(no_adverse_effect_commission_only, Result),
    Result == authority_notification_due.
test(adverse_effect_without_protection_makes_both_due) :-
    status_of(adverse_effect_without_protection, Result),
    Result == authority_and_individual_notification_due.
test(demonstrated_protection_is_the_commission_only) :-
    status_of(adverse_effect_with_demonstrated_protection, Result),
    Result == authority_notification_due.
test(a_full_commission_notification_meets_reg_5a_4) :-
    uk_pecr_breach_notification_profile_for(in_time_at_72_hours, case(Profile, _)),
    authority_notification_content_check(Profile, Result, _),
    Result == all_requirements_met.
test(missing_consequences_are_listed) :-
    uk_pecr_breach_notification_profile_for(authority_notification_missing_consequences, case(Profile, _)),
    authority_notification_content_check(Profile, Result, _),
    Result == requirements_not_met([consequences_of_breach]).
test(a_full_subscriber_notification_meets_reg_5a_5) :-
    uk_pecr_breach_notification_profile_for(in_time_at_72_hours, case(Profile, _)),
    subscriber_or_user_notification_check(Profile, Result, _),
    Result == all_requirements_met.
test(a_missing_contact_point_is_listed) :-
    uk_pecr_breach_notification_profile_for(subscriber_notification_missing_contact_point, case(Profile, _)),
    subscriber_or_user_notification_check(Profile, Result, _),
    Result == requirements_not_met([contact_point]).
test(an_empty_profile_asks_for_the_provider) :-
    verdict_of(missing_provider, Verdict),
    Verdict == indeterminate([breach_provider_of_public_electronic_communications_service]).
test(an_unsure_breach_is_referred) :-
    verdict_of(unsure_breach, Verdict),
    Verdict = needs_legal_review(open_textured(personal_data_breach_occurred, cite(uk_si_2003_2426_reg_2_1)), _).

test(not_a_provider_is_not_eligible, fail) :-
    verdict_of(not_a_provider, eligible).
test(no_breach_is_not_eligible, fail) :-
    verdict_of(provider_with_no_breach, eligible).
test(undue_delay_inside_72_hours_is_not_eligible, fail) :-
    verdict_of(in_time_unduly_delayed, eligible).
test(no_undue_delay_is_not_refused_for_delay, fail) :-
    verdict_of(breach_confirmed_at_10_hours, notification_requirement_not_met(without_undue_delay)).
test(exactly_72_hours_needs_no_reasons, fail) :-
    verdict_of(in_time_at_72_hours, notification_requirement_not_met(reasons_for_delay)).
test(seventy_three_hours_without_reasons_is_not_eligible, fail) :-
    verdict_of(late_at_73_hours_without_reasons, eligible).
test(unjustified_reasons_are_not_eligible, fail) :-
    verdict_of(late_with_unjustified_reasons, eligible).
test(justified_reasons_are_not_refused_as_infeasible, fail) :-
    verdict_of(late_with_justified_reasons, notification_requirement_not_met(within_72_hours_where_feasible)).
test(the_contradictory_pair_is_not_eligible, fail) :-
    verdict_of(contradictory_reasons_pair, eligible).
test(reasons_given_and_justified_are_not_refused, fail) :-
    verdict_of(late_with_justified_reasons, input_problems(_)).
test(not_a_provider_owes_no_notification, fail) :-
    status_of(not_a_provider, authority_notification_due).
test(no_adverse_effect_does_not_make_both_due, fail) :-
    status_of(no_adverse_effect_commission_only, authority_and_individual_notification_due).
test(demonstrated_protection_does_not_make_both_due, fail) :-
    status_of(adverse_effect_with_demonstrated_protection, authority_and_individual_notification_due).
test(missing_consequences_do_not_meet_reg_5a_4, fail) :-
    uk_pecr_breach_notification_profile_for(authority_notification_missing_consequences, case(Profile, _)),
    authority_notification_content_check(Profile, all_requirements_met, _).
test(a_missing_contact_point_does_not_meet_reg_5a_5, fail) :-
    uk_pecr_breach_notification_profile_for(subscriber_notification_missing_contact_point, case(Profile, _)),
    subscriber_or_user_notification_check(Profile, all_requirements_met, _).
test(an_empty_profile_gets_no_final_verdict, fail) :-
    verdict_of(missing_provider, ineligible).
test(an_unsure_breach_is_not_eligible, fail) :-
    verdict_of(unsure_breach, eligible).

cp_test_names([the_status_table_holds_every_near_miss_verdict, a_provider_with_a_breach_is_eligible, not_a_provider_is_ineligible, no_breach_is_ineligible, undue_delay_inside_72_hours_is_not_met, exactly_72_hours_is_eligible, seventy_three_hours_without_reasons_is_not_met, justified_reasons_are_eligible, unjustified_reasons_are_not_met, the_contradictory_pair_is_refused, not_a_provider_is_not_applicable, the_commission_requirement_makes_both_due, no_adverse_effect_is_the_commission_only, adverse_effect_without_protection_makes_both_due, demonstrated_protection_is_the_commission_only, a_full_commission_notification_meets_reg_5a_4, missing_consequences_are_listed, a_full_subscriber_notification_meets_reg_5a_5, a_missing_contact_point_is_listed, an_empty_profile_asks_for_the_provider, an_unsure_breach_is_referred]).
cp_test_fail_names([not_a_provider_is_not_eligible, no_breach_is_not_eligible, undue_delay_inside_72_hours_is_not_eligible, no_undue_delay_is_not_refused_for_delay, exactly_72_hours_needs_no_reasons, seventy_three_hours_without_reasons_is_not_eligible, unjustified_reasons_are_not_eligible, justified_reasons_are_not_refused_as_infeasible, the_contradictory_pair_is_not_eligible, reasons_given_and_justified_are_not_refused, not_a_provider_owes_no_notification, no_adverse_effect_does_not_make_both_due, demonstrated_protection_does_not_make_both_due, missing_consequences_do_not_meet_reg_5a_4, a_missing_contact_point_does_not_meet_reg_5a_5, an_empty_profile_gets_no_final_verdict, an_unsure_breach_is_not_eligible]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
