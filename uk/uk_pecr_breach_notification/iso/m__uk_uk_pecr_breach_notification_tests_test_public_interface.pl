% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [decide_uk_pecr_breach_notification/2, uk_pecr_breach_notification_status/2, uk_pecr_breach_notification_checklist/2, uk_pecr_breach_notification_decision_resolvable/1, uk_pecr_breach_notification_status_values/1, personal_data_breach_notification_status/3, breach_notification_verdict/4, authority_notification_content_check/3, subscriber_or_user_notification_check/3, authority_notification_period_end/3, notification_period_end_other_reading/4, notification_position/3, nature_of_breach/0, measures_taken_or_proposed/0, mitigation_measures_recommendations/0]).
:- use_module(m__uk_uk_pecr_breach_notification_fixtures, [uk_pecr_breach_notification_subject/1, uk_pecr_breach_notification_profile_for/2, uk_pecr_breach_notification_assess/2]).
:- use_module(m__uk_uk_pecr_breach_notification_queries, [uk_pecr_breach_notification_what_if/4]).
:- use_module(m__uk_uk_pecr_breach_notification_kernel, [uk_pecr_breach_notification_input_problems/2]).

test(every_subject_has_exactly_one_assessment) :-
    findall(Subject, uk_pecr_breach_notification_subject(Subject), Subjects),
    length(Subjects, 18),
    maplist(one_assessment, Subjects).
test(due_both_owes_the_commission_and_the_subscriber) :-
    uk_pecr_breach_notification_assess(fixture_due_both, uk_pecr_breach_notification_verdict(authority_and_individual_notification_due, [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3)])).
test(protection_demonstrated_owes_the_commission_only) :-
    uk_pecr_breach_notification_assess(fixture_protection_demonstrated, uk_pecr_breach_notification_verdict(authority_notification_due, [cite(uk_si_2003_2426_reg_5a_2)])).
test(commission_requirement_owes_both) :-
    uk_pecr_breach_notification_assess(fixture_commission_required, uk_pecr_breach_notification_verdict(authority_and_individual_notification_due, [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3)])).
test(not_provider_is_not_applicable) :-
    uk_pecr_breach_notification_assess(fixture_not_provider, uk_pecr_breach_notification_verdict(not_applicable, [cite(uk_si_2003_2426_reg_5a_2)])).
test(provider_without_adverse_effect_owes_the_commission_only) :-
    uk_pecr_breach_notification_assess(fixture_provider_no_effect, uk_pecr_breach_notification_verdict(authority_notification_due, [cite(uk_si_2003_2426_reg_5a_2)])).
test(no_breach_is_not_applicable) :-
    uk_pecr_breach_notification_profile_for(fixture_no_breach, Profile),
    uk_pecr_breach_notification_status(Profile, not_applicable).
test(status_values_hold_every_settled_status) :-
    uk_pecr_breach_notification_status_values(StatusValues),
    StatusValues == [authority_and_individual_notification_due, authority_notification_due, not_applicable].
test(unsure_provider_is_referred) :-
    uk_pecr_breach_notification_profile_for(fixture_unsure_provider, Profile),
    personal_data_breach_notification_status(Profile, needs_legal_review(open_textured(breach_provider_of_public_electronic_communications_service, cite(uk_si_2003_2426_reg_5a_1)), [inputs_relied_on([breach_provider_of_public_electronic_communications_service - unsure, personal_data_breach_occurred - true, authority_required_individual_notification - false, breach_likely_to_adversely_affect_subscriber_or_user - false, protection_measures_demonstrated_to_authority - false])]), []).
test(missing_likely_effect_is_named) :-
    uk_pecr_breach_notification_profile_for(fixture_missing_likely_effect, Profile),
    personal_data_breach_notification_status(Profile, indeterminate([breach_likely_to_adversely_affect_subscriber_or_user]), []).
test(contradictory_pair_is_refused_by_every_profile_query) :-
    uk_pecr_breach_notification_profile_for(fixture_contradictory_pair, Profile),
    Problems = [contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])],
    uk_pecr_breach_notification_input_problems(Profile, Problems),
    personal_data_breach_notification_status(Profile, input_problems(Problems), []),
    breach_notification_verdict(Profile, 80, input_problems(Problems), []),
    authority_notification_content_check(Profile, input_problems(Problems), []),
    subscriber_or_user_notification_check(Profile, input_problems(Problems), []).
test(duplicate_key_is_refused) :-
    uk_pecr_breach_notification_profile_for(fixture_duplicate_key, Profile),
    personal_data_breach_notification_status(Profile, input_problems([duplicate_key(personal_data_breach_occurred)]), []).
test(unknown_key_is_refused) :-
    uk_pecr_breach_notification_profile_for(fixture_unknown_key, Profile),
    personal_data_breach_notification_status(Profile, input_problems([unknown_key(incident_reference)]), []).
test(a_well_formed_fixture_has_no_problem) :-
    uk_pecr_breach_notification_profile_for(fixture_due_both, Profile),
    uk_pecr_breach_notification_input_problems(Profile, []).
test(notified_at_seventy_two_hours_is_eligible) :-
    uk_pecr_breach_notification_profile_for(fixture_notified_without_undue_delay, Profile),
    breach_notification_verdict(Profile, 72, eligible, [cite(uk_si_2003_2426_reg_5a_2)]).
test(notified_at_seventy_three_hours_without_reasons_is_not_met) :-
    uk_pecr_breach_notification_profile_for(fixture_notified_without_undue_delay, Profile),
    breach_notification_verdict(Profile, 73, notification_requirement_not_met(reasons_for_delay), [cite(uk_si_2003_2426_reg_5a_3a)]).
test(late_with_justified_reasons_is_eligible) :-
    uk_pecr_breach_notification_profile_for(fixture_late_with_justified_reasons, Profile),
    breach_notification_verdict(Profile, 73, eligible, [cite(uk_si_2003_2426_reg_5a_2)]).
test(late_with_unjustified_reasons_is_not_met) :-
    uk_pecr_breach_notification_profile_for(fixture_late_with_unjustified_reasons, Profile),
    breach_notification_verdict(Profile, 73, notification_requirement_not_met(within_72_hours_where_feasible), [cite(uk_si_2003_2426_reg_5a_2)]).
test(no_breach_gives_an_ineligible_verdict) :-
    uk_pecr_breach_notification_profile_for(fixture_no_breach, Profile),
    breach_notification_verdict(Profile, 10, ineligible, [cite(uk_si_2003_2426_reg_5a_2)]).
test(verdict_fixture_status_names_the_first_missing_key) :-
    uk_pecr_breach_notification_assess(fixture_notified_without_undue_delay, uk_pecr_breach_notification_verdict(indeterminate([authority_required_individual_notification]), [])).
test(verdict_refuses_a_negative_hour_count) :-
    breach_notification_verdict([], -1, input_problems([wrong_type(hours_elapsed)]), []).
test(complete_content_meets_reg_5a_4) :-
    uk_pecr_breach_notification_profile_for(fixture_content_complete, Profile),
    authority_notification_content_check(Profile, all_requirements_met, [cite(uk_si_2003_2426_reg_5a_4)]).
test(missing_consequences_is_listed) :-
    uk_pecr_breach_notification_profile_for(fixture_content_missing_consequences, Profile),
    authority_notification_content_check(Profile, requirements_not_met([consequences_of_breach]), [cite(uk_si_2003_2426_reg_5a_4)]).
test(empty_authority_notification_lists_every_item_in_order) :-
    nature_of_breach,
    measures_taken_or_proposed,
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_describes_consequences_of_breach, false), attribute(notification_describes_measures_taken_or_proposed, false)], requirements_not_met([nature_of_breach, consequences_of_breach, measures_taken_or_proposed]), [cite(uk_si_2003_2426_reg_5a_4)]).
test(missing_nature_of_breach_is_listed_alone) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_describes_consequences_of_breach, true), attribute(notification_describes_measures_taken_or_proposed, true)], requirements_not_met([nature_of_breach]), [cite(uk_si_2003_2426_reg_5a_4)]).
test(missing_measures_taken_or_proposed_is_listed_alone) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, true), attribute(notification_describes_consequences_of_breach, true), attribute(notification_describes_measures_taken_or_proposed, false)], requirements_not_met([measures_taken_or_proposed]), [cite(uk_si_2003_2426_reg_5a_4)]).
test(complete_subscriber_notification_meets_reg_5a_5) :-
    uk_pecr_breach_notification_profile_for(fixture_subscriber_complete, Profile),
    subscriber_or_user_notification_check(Profile, all_requirements_met, [cite(uk_si_2003_2426_reg_5a_3), cite(uk_si_2003_2426_reg_5a_5)]).
test(late_subscriber_notification_without_contact_lists_both) :-
    uk_pecr_breach_notification_profile_for(fixture_subscriber_late_missing_contact, Profile),
    subscriber_or_user_notification_check(Profile, requirements_not_met([without_undue_delay, contact_point]), [cite(uk_si_2003_2426_reg_5a_3), cite(uk_si_2003_2426_reg_5a_5)]).
test(empty_subscriber_notification_lists_every_item_in_order) :-
    mitigation_measures_recommendations,
    subscriber_or_user_notification_check([attribute(communication_made_without_undue_delay, false), attribute(communication_describes_nature_of_breach, false), attribute(communication_gives_contact_point, false), attribute(communication_recommends_mitigation_measures, false)], requirements_not_met([without_undue_delay, nature_of_breach, contact_point, mitigation_measures_recommendations]), [cite(uk_si_2003_2426_reg_5a_3), cite(uk_si_2003_2426_reg_5a_5)]).
test(missing_mitigation_measures_recommendations_is_listed_alone) :-
    subscriber_or_user_notification_check([attribute(communication_made_without_undue_delay, true), attribute(communication_describes_nature_of_breach, true), attribute(communication_gives_contact_point, true), attribute(communication_recommends_mitigation_measures, false)], requirements_not_met([mitigation_measures_recommendations]), [cite(uk_si_2003_2426_reg_5a_3), cite(uk_si_2003_2426_reg_5a_5)]).
test(missing_subscriber_nature_of_breach_is_listed_alone) :-
    subscriber_or_user_notification_check([attribute(communication_made_without_undue_delay, true), attribute(communication_describes_nature_of_breach, false), attribute(communication_gives_contact_point, true), attribute(communication_recommends_mitigation_measures, true)], requirements_not_met([nature_of_breach]), [cite(uk_si_2003_2426_reg_5a_3), cite(uk_si_2003_2426_reg_5a_5)]).
test(provenance_is_a_result_constructor) :-
    Item = provenance(status_referral, [cite(uk_si_2003_2426_reg_5a_1)]),
    Item = provenance(Clause, Citations),
    Clause == status_referral,
    Citations == [cite(uk_si_2003_2426_reg_5a_1)].
test(provenance_closes_a_referral_context) :-
    Context = [inputs_relied_on([breach_provider_of_public_electronic_communications_service - unsure]), provenance(status_referral, [cite(uk_si_2003_2426_reg_5a_1)])],
    last(Context, provenance(Clause, Citations)),
    Clause == status_referral,
    Citations == [cite(uk_si_2003_2426_reg_5a_1)].
test(the_referral_this_order_gives_carries_no_provenance_item) :-
    uk_pecr_breach_notification_profile_for(fixture_unsure_provider, Profile),
    personal_data_breach_notification_status(Profile, needs_legal_review(_Reason, Context), []),
    length(Context, 1).
test(checklist_is_cited_and_non_empty) :-
    uk_pecr_breach_notification_profile_for(fixture_content_complete, Profile),
    uk_pecr_breach_notification_decision_resolvable(Profile),
    uk_pecr_breach_notification_checklist(Profile, [item(notification_describes_nature_of_breach, met, cite(uk_si_2003_2426_reg_5a_4_a))|_OtherItems]).
test(checklist_marks_a_missing_item_unmet) :-
    uk_pecr_breach_notification_profile_for(fixture_content_missing_consequences, Profile),
    uk_pecr_breach_notification_checklist(Profile, Items),
    member(item(notification_describes_consequences_of_breach, unmet(consequences_of_breach), cite(uk_si_2003_2426_reg_5a_4_b)), Items).
test(what_if_withdrawn_protection_owes_both) :-
    uk_pecr_breach_notification_profile_for(fixture_protection_demonstrated, Profile),
    uk_pecr_breach_notification_what_if(Profile, protection_measures_demonstrated_to_authority, false, authority_and_individual_notification_due).
test(what_if_no_provider_is_not_applicable) :-
    uk_pecr_breach_notification_profile_for(fixture_provider_no_effect, Profile),
    uk_pecr_breach_notification_what_if(Profile, breach_provider_of_public_electronic_communications_service, false, not_applicable).
test(facade_decision_matches_the_status_query) :-
    uk_pecr_breach_notification_profile_for(fixture_due_both, Profile),
    decide_uk_pecr_breach_notification(Profile, uk_pecr_breach_notification_verdict(Status, Citations)),
    personal_data_breach_notification_status(Profile, Status, Citations).
test(own_end_is_the_end_of_the_hour_three_days_later) :-
    authority_notification_period_end(date(2026, 12, 1), 10, period_end(date(2026, 12, 4), 11)).
test(own_end_crosses_the_year_end) :-
    authority_notification_period_end(date(2026, 12, 31), 23, period_end(date(2027, 1, 3), 24)).
test(own_end_crosses_the_leap_day) :-
    authority_notification_period_end(date(2028, 2, 28), 0, period_end(date(2028, 3, 2), 1)).
test(own_end_accepts_the_last_answerable_day) :-
    authority_notification_period_end(date(9999, 12, 28), 23, period_end(date(9999, 12, 31), 24)).
test(own_end_refuses_the_first_unanswerable_day) :-
    authority_notification_period_end(date(9999, 12, 29), 23, input_problems([wrong_type(awareness_date)])).
test(own_end_refuses_hour_twenty_four) :-
    authority_notification_period_end(date(2026, 12, 1), 24, input_problems([wrong_type(awareness_hour)])).
test(other_reading_is_one_hour_earlier) :-
    notification_period_end_other_reading(date(2026, 12, 1), 10, drafters_reading(start_of_hour), period_end(date(2026, 12, 4), 10)).
test(other_reading_hour_one_ends_at_hour_one) :-
    notification_period_end_other_reading(date(2026, 12, 1), 1, drafters_reading(start_of_hour), period_end(date(2026, 12, 4), 1)).
test(other_reading_hour_zero_ends_the_second_day) :-
    notification_period_end_other_reading(date(2026, 12, 1), 0, drafters_reading(start_of_hour), period_end(date(2026, 12, 3), 24)).
test(other_reading_refuses_the_range_end_at_hour_zero) :-
    notification_period_end_other_reading(date(9999, 12, 29), 0, drafters_reading(start_of_hour), input_problems([wrong_type(awareness_date)])).
test(position_seventy_two_is_within) :-
    notification_position(72, within_72_hours, [cite(uk_si_2003_2426_reg_5a_2)]).
test(position_seventy_three_is_after) :-
    notification_position(73, after_72_hours, [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3a)]).
test(position_refuses_a_negative_count) :-
    notification_position(-1, input_problems([wrong_type(hours_elapsed)]), []).

one_assessment(Subject) :-
    findall(Result, uk_pecr_breach_notification_assess(Subject, Result), Results),
    length(Results, 1).

test(due_both_is_not_commission_only, fail) :-
    uk_pecr_breach_notification_assess(fixture_due_both, uk_pecr_breach_notification_verdict(authority_notification_due, _)).
test(protection_demonstrated_is_not_both, fail) :-
    uk_pecr_breach_notification_assess(fixture_protection_demonstrated, uk_pecr_breach_notification_verdict(authority_and_individual_notification_due, _)).
test(not_provider_owes_nothing_to_the_commission, fail) :-
    uk_pecr_breach_notification_assess(fixture_not_provider, uk_pecr_breach_notification_verdict(authority_notification_due, _)).
test(provider_without_adverse_effect_is_applicable, fail) :-
    uk_pecr_breach_notification_assess(fixture_provider_no_effect, uk_pecr_breach_notification_verdict(not_applicable, _)).
test(unsure_provider_is_not_settled, fail) :-
    uk_pecr_breach_notification_profile_for(fixture_unsure_provider, Profile),
    personal_data_breach_notification_status(Profile, authority_notification_due, _).
test(notified_at_seventy_three_hours_without_reasons_is_not_eligible, fail) :-
    uk_pecr_breach_notification_profile_for(fixture_notified_without_undue_delay, Profile),
    breach_notification_verdict(Profile, 73, eligible, _).
test(late_with_unjustified_reasons_is_not_eligible, fail) :-
    uk_pecr_breach_notification_profile_for(fixture_late_with_unjustified_reasons, Profile),
    breach_notification_verdict(Profile, 73, eligible, _).
test(missing_consequences_is_not_all_met, fail) :-
    uk_pecr_breach_notification_profile_for(fixture_content_missing_consequences, Profile),
    authority_notification_content_check(Profile, all_requirements_met, _).
test(late_subscriber_notification_is_not_all_met, fail) :-
    uk_pecr_breach_notification_profile_for(fixture_subscriber_late_missing_contact, Profile),
    subscriber_or_user_notification_check(Profile, all_requirements_met, _).
test(position_seventy_two_is_not_after, fail) :-
    notification_position(72, after_72_hours, _).

cp_test_names([every_subject_has_exactly_one_assessment, due_both_owes_the_commission_and_the_subscriber, protection_demonstrated_owes_the_commission_only, commission_requirement_owes_both, not_provider_is_not_applicable, provider_without_adverse_effect_owes_the_commission_only, no_breach_is_not_applicable, status_values_hold_every_settled_status, unsure_provider_is_referred, missing_likely_effect_is_named, contradictory_pair_is_refused_by_every_profile_query, duplicate_key_is_refused, unknown_key_is_refused, a_well_formed_fixture_has_no_problem, notified_at_seventy_two_hours_is_eligible, notified_at_seventy_three_hours_without_reasons_is_not_met, late_with_justified_reasons_is_eligible, late_with_unjustified_reasons_is_not_met, no_breach_gives_an_ineligible_verdict, verdict_fixture_status_names_the_first_missing_key, verdict_refuses_a_negative_hour_count, complete_content_meets_reg_5a_4, missing_consequences_is_listed, empty_authority_notification_lists_every_item_in_order, missing_nature_of_breach_is_listed_alone, missing_measures_taken_or_proposed_is_listed_alone, complete_subscriber_notification_meets_reg_5a_5, late_subscriber_notification_without_contact_lists_both, empty_subscriber_notification_lists_every_item_in_order, missing_mitigation_measures_recommendations_is_listed_alone, missing_subscriber_nature_of_breach_is_listed_alone, provenance_is_a_result_constructor, provenance_closes_a_referral_context, the_referral_this_order_gives_carries_no_provenance_item, checklist_is_cited_and_non_empty, checklist_marks_a_missing_item_unmet, what_if_withdrawn_protection_owes_both, what_if_no_provider_is_not_applicable, facade_decision_matches_the_status_query, own_end_is_the_end_of_the_hour_three_days_later, own_end_crosses_the_year_end, own_end_crosses_the_leap_day, own_end_accepts_the_last_answerable_day, own_end_refuses_the_first_unanswerable_day, own_end_refuses_hour_twenty_four, other_reading_is_one_hour_earlier, other_reading_hour_one_ends_at_hour_one, other_reading_hour_zero_ends_the_second_day, other_reading_refuses_the_range_end_at_hour_zero, position_seventy_two_is_within, position_seventy_three_is_after, position_refuses_a_negative_count]).
cp_test_fail_names([due_both_is_not_commission_only, protection_demonstrated_is_not_both, not_provider_owes_nothing_to_the_commission, provider_without_adverse_effect_is_applicable, unsure_provider_is_not_settled, notified_at_seventy_three_hours_without_reasons_is_not_eligible, late_with_unjustified_reasons_is_not_eligible, missing_consequences_is_not_all_met, late_subscriber_notification_is_not_all_met, position_seventy_two_is_not_after]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
