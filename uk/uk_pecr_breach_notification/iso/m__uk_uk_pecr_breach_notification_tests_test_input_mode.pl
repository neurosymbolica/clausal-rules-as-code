% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [uk_pecr_breach_notification_status/2, uk_pecr_breach_notification_status_values/1, personal_data_breach_notification_status/3, breach_notification_verdict/4, authority_notification_content_check/3, subscriber_or_user_notification_check/3]).
:- use_module(m__uk_uk_pecr_breach_notification_fixtures, [uk_pecr_breach_notification_profile_for/2]).

test(the_72_hour_status_holds_bound) :-
    uk_pecr_breach_notification_profile_for(in_time_at_72_hours, CaseTerm),
    uk_pecr_breach_notification_status(CaseTerm, eligible).
test(the_73_hour_status_holds_bound) :-
    uk_pecr_breach_notification_profile_for(late_at_73_hours_without_reasons, CaseTerm),
    uk_pecr_breach_notification_status(CaseTerm, notification_requirement_not_met(reasons_for_delay)).
test(the_verdict_holds_with_its_cites_bound) :-
    uk_pecr_breach_notification_profile_for(in_time_at_72_hours, case(Profile, HoursElapsed)),
    breach_notification_verdict(Profile, HoursElapsed, eligible, [cite(uk_si_2003_2426_reg_5a_2)]).
test(the_reasons_verdict_holds_with_its_cites_bound) :-
    uk_pecr_breach_notification_profile_for(late_at_73_hours_without_reasons, case(Profile, HoursElapsed)),
    breach_notification_verdict(Profile, HoursElapsed, notification_requirement_not_met(reasons_for_delay), [cite(uk_si_2003_2426_reg_5a_3a)]).
test(the_unjustified_reasons_verdict_holds_bound) :-
    uk_pecr_breach_notification_profile_for(late_with_unjustified_reasons, case(Profile, HoursElapsed)),
    breach_notification_verdict(Profile, HoursElapsed, notification_requirement_not_met(within_72_hours_where_feasible), [cite(uk_si_2003_2426_reg_5a_2)]).
test(negative_hours_are_refused_bound) :-
    uk_pecr_breach_notification_profile_for(negative_hours, case(Profile, HoursElapsed)),
    breach_notification_verdict(Profile, HoursElapsed, input_problems([wrong_type(hours_elapsed)]), []).
test(a_non_integer_hour_count_is_refused_bound) :-
    breach_notification_verdict([], twelve, input_problems([wrong_type(hours_elapsed)]), []).
test(the_required_notification_holds_bound) :-
    uk_pecr_breach_notification_profile_for(commission_required_individual_notification, case(Profile, _)),
    personal_data_breach_notification_status(Profile, authority_and_individual_notification_due, [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3)]).
test(the_unsure_breach_fixture_asks_for_the_requirement_bound) :-
    uk_pecr_breach_notification_profile_for(unsure_breach, case(Profile, _)),
    personal_data_breach_notification_status(Profile, indeterminate([authority_required_individual_notification]), []).
test(the_referral_holds_bound) :-
    personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, unsure), attribute(authority_required_individual_notification, false), attribute(breach_likely_to_adversely_affect_subscriber_or_user, false)], needs_legal_review(open_textured(personal_data_breach_occurred, cite(uk_si_2003_2426_reg_2_1)), [inputs_relied_on([breach_provider_of_public_electronic_communications_service - true, personal_data_breach_occurred - unsure, authority_required_individual_notification - false, breach_likely_to_adversely_affect_subscriber_or_user - false])]), []).
test(the_full_commission_notification_holds_bound) :-
    uk_pecr_breach_notification_profile_for(in_time_at_72_hours, case(Profile, _)),
    authority_notification_content_check(Profile, all_requirements_met, [cite(uk_si_2003_2426_reg_5a_4)]).
test(the_missing_consequences_hold_bound) :-
    uk_pecr_breach_notification_profile_for(authority_notification_missing_consequences, case(Profile, _)),
    authority_notification_content_check(Profile, requirements_not_met([consequences_of_breach]), [cite(uk_si_2003_2426_reg_5a_4)]).
test(the_missing_contact_point_holds_bound) :-
    uk_pecr_breach_notification_profile_for(subscriber_notification_missing_contact_point, case(Profile, _)),
    subscriber_or_user_notification_check(Profile, requirements_not_met([contact_point]), [cite(uk_si_2003_2426_reg_5a_3), cite(uk_si_2003_2426_reg_5a_5)]).
test(the_duplicate_key_is_refused_by_every_query_bound) :-
    uk_pecr_breach_notification_profile_for(duplicate_breach_key, case(Profile, _)),
    personal_data_breach_notification_status(Profile, input_problems([duplicate_key(personal_data_breach_occurred)]), []),
    authority_notification_content_check(Profile, input_problems([duplicate_key(personal_data_breach_occurred)]), []),
    subscriber_or_user_notification_check(Profile, input_problems([duplicate_key(personal_data_breach_occurred)]), []).

test(every_other_bound_status_is_rejected_at_72_hours, fail) :-
    uk_pecr_breach_notification_profile_for(in_time_at_72_hours, CaseTerm),
    uk_pecr_breach_notification_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, eligible),
    uk_pecr_breach_notification_status(CaseTerm, Other).
test(every_other_bound_status_is_rejected_at_73_hours, fail) :-
    uk_pecr_breach_notification_profile_for(late_at_73_hours_without_reasons, CaseTerm),
    uk_pecr_breach_notification_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, notification_requirement_not_met(reasons_for_delay)),
    uk_pecr_breach_notification_status(CaseTerm, Other).
test(the_verdict_with_the_wrong_cites_bound_fails, fail) :-
    uk_pecr_breach_notification_profile_for(in_time_at_72_hours, case(Profile, HoursElapsed)),
    breach_notification_verdict(Profile, HoursElapsed, eligible, [cite(uk_si_2003_2426_reg_5a_3a)]).
test(the_unjustified_reasons_are_not_eligible_bound, fail) :-
    uk_pecr_breach_notification_profile_for(late_with_unjustified_reasons, case(Profile, HoursElapsed)),
    breach_notification_verdict(Profile, HoursElapsed, eligible, _).
test(the_required_notification_is_not_the_commission_only_bound, fail) :-
    uk_pecr_breach_notification_profile_for(commission_required_individual_notification, case(Profile, _)),
    personal_data_breach_notification_status(Profile, authority_notification_due, _).
test(the_missing_consequences_are_not_all_met_bound, fail) :-
    uk_pecr_breach_notification_profile_for(authority_notification_missing_consequences, case(Profile, _)),
    authority_notification_content_check(Profile, all_requirements_met, _).

cp_test_names([the_72_hour_status_holds_bound, the_73_hour_status_holds_bound, the_verdict_holds_with_its_cites_bound, the_reasons_verdict_holds_with_its_cites_bound, the_unjustified_reasons_verdict_holds_bound, negative_hours_are_refused_bound, a_non_integer_hour_count_is_refused_bound, the_required_notification_holds_bound, the_unsure_breach_fixture_asks_for_the_requirement_bound, the_referral_holds_bound, the_full_commission_notification_holds_bound, the_missing_consequences_hold_bound, the_missing_contact_point_holds_bound, the_duplicate_key_is_refused_by_every_query_bound]).
cp_test_fail_names([every_other_bound_status_is_rejected_at_72_hours, every_other_bound_status_is_rejected_at_73_hours, the_verdict_with_the_wrong_cites_bound_fails, the_unjustified_reasons_are_not_eligible_bound, the_required_notification_is_not_the_commission_only_bound, the_missing_consequences_are_not_all_met_bound]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
