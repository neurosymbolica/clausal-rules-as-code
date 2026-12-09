% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [personal_data_breach_notification_status/3, breach_notification_verdict/4, authority_notification_content_check/3, subscriber_or_user_notification_check/3, authority_notification_period_end/3, notification_period_end_other_reading/4, notification_position/3, uk_pecr_breach_notification_status_values/1]).
:- use_module(m__uk_uk_pecr_breach_notification_kernel, [uk_pecr_breach_notification_input_problems/2]).
:- use_module(m__uk_uk_pecr_breach_notification_fixtures, [uk_pecr_breach_notification_profile_for/2]).

test(the_status_table_has_a_near_miss_atom) :-
    uk_pecr_breach_notification_status_values(StatusValues),
    StatusValues == [authority_and_individual_notification_due, authority_notification_due, not_applicable].
test(protection_withheld_owes_both) :-
    uk_pecr_breach_notification_profile_for(fixture_due_both, Profile),
    personal_data_breach_notification_status(Profile, authority_and_individual_notification_due, _Citations).
test(protection_demonstrated_owes_the_commission_only) :-
    uk_pecr_breach_notification_profile_for(fixture_protection_demonstrated, Profile),
    personal_data_breach_notification_status(Profile, authority_notification_due, [cite(uk_si_2003_2426_reg_5a_2)]).
test(commission_requirement_owes_both) :-
    uk_pecr_breach_notification_profile_for(fixture_commission_required, Profile),
    personal_data_breach_notification_status(Profile, authority_and_individual_notification_due, _Citations).
test(no_commission_requirement_with_protection_owes_the_commission_only) :-
    personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, false), attribute(breach_likely_to_adversely_affect_subscriber_or_user, true), attribute(protection_measures_demonstrated_to_authority, true)], authority_notification_due, _Citations).
test(not_a_provider_is_not_applicable) :-
    uk_pecr_breach_notification_profile_for(fixture_not_provider, Profile),
    personal_data_breach_notification_status(Profile, not_applicable, [cite(uk_si_2003_2426_reg_5a_2)]).
test(a_provider_with_a_breach_owes_the_commission) :-
    uk_pecr_breach_notification_profile_for(fixture_provider_no_effect, Profile),
    personal_data_breach_notification_status(Profile, authority_notification_due, _Citations).
test(no_breach_is_not_applicable) :-
    uk_pecr_breach_notification_profile_for(fixture_no_breach, Profile),
    personal_data_breach_notification_status(Profile, not_applicable, _Citations).
test(no_breach_verdict_is_ineligible) :-
    uk_pecr_breach_notification_profile_for(fixture_no_breach, Profile),
    breach_notification_verdict(Profile, 10, ineligible, [cite(uk_si_2003_2426_reg_5a_2)]).
test(a_breach_notified_without_undue_delay_is_eligible) :-
    uk_pecr_breach_notification_profile_for(fixture_notified_without_undue_delay, Profile),
    breach_notification_verdict(Profile, 10, eligible, _Cites).
test(seventy_two_hours_is_eligible) :-
    uk_pecr_breach_notification_profile_for(fixture_notified_without_undue_delay, Profile),
    breach_notification_verdict(Profile, 72, eligible, _Cites).
test(seventy_three_hours_without_reasons_needs_reasons) :-
    uk_pecr_breach_notification_profile_for(fixture_notified_without_undue_delay, Profile),
    breach_notification_verdict(Profile, 73, notification_requirement_not_met(reasons_for_delay), [cite(uk_si_2003_2426_reg_5a_3a)]).
test(undue_delay_within_seventy_two_hours_fails_the_requirement) :-
    breach_notification_verdict([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_made_without_undue_delay, false)], 24, notification_requirement_not_met(without_undue_delay), [cite(uk_si_2003_2426_reg_5a_2)]).
test(justified_reasons_after_seventy_two_hours_are_eligible) :-
    uk_pecr_breach_notification_profile_for(fixture_late_with_justified_reasons, Profile),
    breach_notification_verdict(Profile, 73, eligible, [cite(uk_si_2003_2426_reg_5a_2)]).
test(unjustified_reasons_fail_where_feasible) :-
    uk_pecr_breach_notification_profile_for(fixture_late_with_unjustified_reasons, Profile),
    breach_notification_verdict(Profile, 73, notification_requirement_not_met(within_72_hours_where_feasible), _Cites).
test(complete_content_meets_regulation_5a_4) :-
    uk_pecr_breach_notification_profile_for(fixture_content_complete, Profile),
    authority_notification_content_check(Profile, all_requirements_met, [cite(uk_si_2003_2426_reg_5a_4)]).
test(missing_consequences_are_listed) :-
    uk_pecr_breach_notification_profile_for(fixture_content_missing_consequences, Profile),
    authority_notification_content_check(Profile, requirements_not_met([consequences_of_breach]), _Citations).
test(complete_communication_meets_regulation_5a_5) :-
    uk_pecr_breach_notification_profile_for(fixture_subscriber_complete, Profile),
    subscriber_or_user_notification_check(Profile, all_requirements_met, _Citations).
test(late_communication_items_are_listed) :-
    uk_pecr_breach_notification_profile_for(fixture_subscriber_late_missing_contact, Profile),
    subscriber_or_user_notification_check(Profile, requirements_not_met([without_undue_delay, contact_point]), _Citations).
test(own_end_is_the_end_of_the_hour) :-
    authority_notification_period_end(date(2026, 12, 1), 10, period_end(date(2026, 12, 4), 11)).
test(other_reading_is_the_start_of_the_hour) :-
    notification_period_end_other_reading(date(2026, 12, 1), 10, drafters_reading(start_of_hour), period_end(date(2026, 12, 4), 10)).
test(other_reading_at_hour_zero_ends_the_second_day) :-
    notification_period_end_other_reading(date(2026, 3, 1), 0, drafters_reading(start_of_hour), period_end(date(2026, 3, 3), 24)).
test(seventy_two_hours_is_within) :-
    notification_position(72, within_72_hours, [cite(uk_si_2003_2426_reg_5a_2)]).
test(seventy_three_hours_is_after) :-
    notification_position(73, after_72_hours, _Citations).
test(justified_reasons_not_given_are_contradictory) :-
    uk_pecr_breach_notification_input_problems([attribute(delay_justified_by_reasons, true), attribute(notification_accompanied_by_reasons_for_delay, false)], [contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])]).
test(justified_reasons_given_have_no_problem) :-
    uk_pecr_breach_notification_input_problems([attribute(delay_justified_by_reasons, true), attribute(notification_accompanied_by_reasons_for_delay, true)], []).
test(an_absent_likely_effect_is_asked_for) :-
    uk_pecr_breach_notification_profile_for(fixture_missing_likely_effect, Profile),
    personal_data_breach_notification_status(Profile, indeterminate([breach_likely_to_adversely_affect_subscriber_or_user]), []).
test(an_unsure_likely_effect_is_referred) :-
    personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, false), attribute(breach_likely_to_adversely_affect_subscriber_or_user, unsure), attribute(protection_measures_demonstrated_to_authority, false)], needs_legal_review(open_textured(breach_likely_to_adversely_affect_subscriber_or_user, cite(uk_si_2003_2426_reg_5a_3)), [inputs_relied_on(_Pairs)|_Provenance]), []).
test(a_commission_requirement_settles_an_unsure_likely_effect) :-
    personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, true), attribute(breach_likely_to_adversely_affect_subscriber_or_user, unsure)], authority_and_individual_notification_due, _Citations).

test(protection_demonstrated_does_not_owe_both, fail) :-
    uk_pecr_breach_notification_profile_for(fixture_protection_demonstrated, Profile),
    personal_data_breach_notification_status(Profile, authority_and_individual_notification_due, _Citations).
test(no_commission_requirement_with_protection_does_not_owe_both, fail) :-
    personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, false), attribute(breach_likely_to_adversely_affect_subscriber_or_user, true), attribute(protection_measures_demonstrated_to_authority, true)], authority_and_individual_notification_due, _Citations).
test(a_provider_is_not_not_applicable, fail) :-
    uk_pecr_breach_notification_profile_for(fixture_provider_no_effect, Profile),
    personal_data_breach_notification_status(Profile, not_applicable, _Citations).
test(a_breach_verdict_is_not_ineligible, fail) :-
    uk_pecr_breach_notification_profile_for(fixture_notified_without_undue_delay, Profile),
    breach_notification_verdict(Profile, 10, ineligible, _Cites).
test(seventy_three_hours_is_not_eligible, fail) :-
    uk_pecr_breach_notification_profile_for(fixture_notified_without_undue_delay, Profile),
    breach_notification_verdict(Profile, 73, eligible, _Cites).
test(no_undue_delay_does_not_fail_the_requirement, fail) :-
    uk_pecr_breach_notification_profile_for(fixture_notified_without_undue_delay, Profile),
    breach_notification_verdict(Profile, 24, notification_requirement_not_met(without_undue_delay), _Cites).
test(unjustified_reasons_are_not_eligible, fail) :-
    uk_pecr_breach_notification_profile_for(fixture_late_with_unjustified_reasons, Profile),
    breach_notification_verdict(Profile, 73, eligible, _Cites).
test(missing_consequences_do_not_meet_regulation_5a_4, fail) :-
    uk_pecr_breach_notification_profile_for(fixture_content_missing_consequences, Profile),
    authority_notification_content_check(Profile, all_requirements_met, _Citations).
test(late_communication_does_not_meet_regulation_5a_5, fail) :-
    uk_pecr_breach_notification_profile_for(fixture_subscriber_late_missing_contact, Profile),
    subscriber_or_user_notification_check(Profile, all_requirements_met, _Citations).
test(own_end_is_not_the_start_of_the_hour, fail) :-
    authority_notification_period_end(date(2026, 12, 1), 10, period_end(date(2026, 12, 4), 10)).
test(other_reading_is_not_the_end_of_the_hour, fail) :-
    notification_period_end_other_reading(date(2026, 12, 1), 10, _Reading, period_end(date(2026, 12, 4), 11)).
test(other_reading_at_hour_zero_is_never_hour_zero, fail) :-
    notification_period_end_other_reading(date(2026, 3, 1), 0, _Reading, period_end(date(2026, 3, 4), 0)).
test(seventy_three_hours_is_not_within, fail) :-
    notification_position(73, within_72_hours, _Citations).
test(justified_reasons_given_are_not_contradictory, fail) :-
    uk_pecr_breach_notification_input_problems([attribute(delay_justified_by_reasons, true), attribute(notification_accompanied_by_reasons_for_delay, true)], [contradictory_inputs(_ProfileKeys)]).
test(an_absent_likely_effect_is_not_referred, fail) :-
    uk_pecr_breach_notification_profile_for(fixture_missing_likely_effect, Profile),
    personal_data_breach_notification_status(Profile, needs_legal_review(_Reason, _Context), _Citations).

cp_test_names([the_status_table_has_a_near_miss_atom, protection_withheld_owes_both, protection_demonstrated_owes_the_commission_only, commission_requirement_owes_both, no_commission_requirement_with_protection_owes_the_commission_only, not_a_provider_is_not_applicable, a_provider_with_a_breach_owes_the_commission, no_breach_is_not_applicable, no_breach_verdict_is_ineligible, a_breach_notified_without_undue_delay_is_eligible, seventy_two_hours_is_eligible, seventy_three_hours_without_reasons_needs_reasons, undue_delay_within_seventy_two_hours_fails_the_requirement, justified_reasons_after_seventy_two_hours_are_eligible, unjustified_reasons_fail_where_feasible, complete_content_meets_regulation_5a_4, missing_consequences_are_listed, complete_communication_meets_regulation_5a_5, late_communication_items_are_listed, own_end_is_the_end_of_the_hour, other_reading_is_the_start_of_the_hour, other_reading_at_hour_zero_ends_the_second_day, seventy_two_hours_is_within, seventy_three_hours_is_after, justified_reasons_not_given_are_contradictory, justified_reasons_given_have_no_problem, an_absent_likely_effect_is_asked_for, an_unsure_likely_effect_is_referred, a_commission_requirement_settles_an_unsure_likely_effect]).
cp_test_fail_names([protection_demonstrated_does_not_owe_both, no_commission_requirement_with_protection_does_not_owe_both, a_provider_is_not_not_applicable, a_breach_verdict_is_not_ineligible, seventy_three_hours_is_not_eligible, no_undue_delay_does_not_fail_the_requirement, unjustified_reasons_are_not_eligible, missing_consequences_do_not_meet_regulation_5a_4, late_communication_does_not_meet_regulation_5a_5, own_end_is_not_the_start_of_the_hour, other_reading_is_not_the_end_of_the_hour, other_reading_at_hour_zero_is_never_hour_zero, seventy_three_hours_is_not_within, justified_reasons_given_are_not_contradictory, an_absent_likely_effect_is_not_referred]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
