% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [decide_uk_pecr_breach_notification/2, uk_pecr_breach_notification_status/2, uk_pecr_breach_notification_checklist/2, uk_pecr_breach_notification_decision_resolvable/1, uk_pecr_breach_notification_status_values/1, personal_data_breach_notification_status/3, breach_notification_verdict/4, authority_notification_content_check/3, subscriber_or_user_notification_check/3, authority_notification_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__uk_uk_pecr_breach_notification_fixtures, [uk_pecr_breach_notification_subject/1, uk_pecr_breach_notification_profile_for/2, uk_pecr_breach_notification_assess/2]).
:- use_module(m__uk_uk_pecr_breach_notification_queries, [uk_pecr_breach_notification_what_if/4]).
:- use_module(m__uk_uk_pecr_breach_notification_kernel, [uk_pecr_breach_notification_input_problems/2]).

expected_status(likely_harm_unprotected, authority_and_individual_notification_due).
expected_status(likely_harm_protected, authority_notification_due).
expected_status(commission_required, authority_and_individual_notification_due).
expected_status(no_commission_requirement, authority_notification_due).
expected_status(not_a_service_provider, not_applicable).
expected_status(no_personal_data_breach, not_applicable).
expected_status(late_without_reasons, authority_notification_due).
expected_status(late_reasons_not_justified, authority_notification_due).
expected_status(unduly_delayed_in_time, authority_notification_due).
expected_status(content_missing_consequences, authority_and_individual_notification_due).
expected_status(communication_late_without_contact, authority_and_individual_notification_due).
expected_status(status_incomplete, indeterminate([authority_required_individual_notification])).
expected_status(provider_unsure, needs_legal_review(open_textured(breach_provider_of_public_electronic_communications_service, cite(uk_si_2003_2426_reg_5a_1)), [inputs_relied_on([breach_provider_of_public_electronic_communications_service - unsure, personal_data_breach_occurred - true, authority_required_individual_notification - true])])).

subject_resolves_to_expected(Subject) :-
    expected_status(Subject, Expected),
    findall(Status, uk_pecr_breach_notification_assess(Subject, uk_pecr_breach_notification_verdict(Status, _)), Statuses),
    Statuses == [Expected].

subject_has_a_checklist(Subject) :-
    uk_pecr_breach_notification_profile_for(Subject, Profile),
    uk_pecr_breach_notification_decision_resolvable(Profile),
    uk_pecr_breach_notification_checklist(Profile, [_|_]).

verdict_of(Subject, HoursElapsed, Verdict, Cites) :-
    uk_pecr_breach_notification_profile_for(Subject, Profile),
    breach_notification_verdict(Profile, HoursElapsed, Verdict, Cites).

test(every_subject_resolves_to_its_expected_status) :-
    findall(Subject, uk_pecr_breach_notification_subject(Subject), Subjects),
    length(Subjects, 13),
    maplist(subject_resolves_to_expected, Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, uk_pecr_breach_notification_subject(Subject), Subjects),
    maplist(subject_has_a_checklist, Subjects).
test(final_statuses_are_in_the_status_vocabulary) :-
    uk_pecr_breach_notification_status_values(StatusValues),
    uk_pecr_breach_notification_assess(likely_harm_unprotected, uk_pecr_breach_notification_verdict(Status, _)),
    member(Status, StatusValues).
test(likely_harm_unprotected_both_due_with_citations) :-
    uk_pecr_breach_notification_assess(likely_harm_unprotected, uk_pecr_breach_notification_verdict(authority_and_individual_notification_due, [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3)])).
test(likely_harm_protected_is_authority_only) :-
    uk_pecr_breach_notification_profile_for(likely_harm_protected, Profile),
    personal_data_breach_notification_status(Profile, authority_notification_due, [cite(uk_si_2003_2426_reg_5a_2)]).
test(commission_requirement_makes_individual_notice_due) :-
    uk_pecr_breach_notification_status_of(commission_required, authority_and_individual_notification_due).
test(no_commission_requirement_is_authority_only) :-
    uk_pecr_breach_notification_status_of(no_commission_requirement, authority_notification_due).
test(not_a_service_provider_is_not_applicable) :-
    uk_pecr_breach_notification_status_of(not_a_service_provider, not_applicable).
test(no_personal_data_breach_is_not_applicable) :-
    uk_pecr_breach_notification_status_of(no_personal_data_breach, not_applicable).
test(status_incomplete_asks_for_the_commission_requirement) :-
    uk_pecr_breach_notification_profile_for(status_incomplete, Profile),
    findall(Result - Citations, personal_data_breach_notification_status(Profile, Result, Citations), Answers),
    Answers == [indeterminate([authority_required_individual_notification]) - []].
test(in_time_and_without_undue_delay_is_eligible_at_72) :-
    findall(Verdict - Cites, verdict_of(late_without_reasons, 72, Verdict, Cites), Answers),
    Answers == [eligible - [cite(uk_si_2003_2426_reg_5a_2)]].
test(one_hour_late_without_reasons_at_73) :-
    findall(Verdict - Cites, verdict_of(late_without_reasons, 73, Verdict, Cites), Answers),
    Answers == [notification_requirement_not_met(reasons_for_delay) - [cite(uk_si_2003_2426_reg_5a_3a)]].
test(late_with_unjustified_reasons_at_73) :-
    verdict_of(late_reasons_not_justified, 73, notification_requirement_not_met(within_72_hours_where_feasible), [cite(uk_si_2003_2426_reg_5a_2)]).
test(unjustified_reasons_in_time_is_eligible_at_72) :-
    verdict_of(late_reasons_not_justified, 72, eligible, [cite(uk_si_2003_2426_reg_5a_2)]).
test(late_with_justified_reasons_is_eligible_at_73) :-
    verdict_of(likely_harm_unprotected, 73, eligible, [cite(uk_si_2003_2426_reg_5a_2)]).
test(unduly_delayed_inside_72_hours) :-
    verdict_of(unduly_delayed_in_time, 72, notification_requirement_not_met(without_undue_delay), [cite(uk_si_2003_2426_reg_5a_2)]).
test(not_a_service_provider_is_ineligible) :-
    verdict_of(not_a_service_provider, 10, ineligible, [cite(uk_si_2003_2426_reg_5a_2)]).
test(negative_hours_are_refused) :-
    verdict_of(likely_harm_unprotected, -1, input_problems([wrong_type(hours_elapsed)]), []).
test(authority_content_all_met) :-
    uk_pecr_breach_notification_profile_for(likely_harm_unprotected, Profile),
    findall(Result - Citations, authority_notification_content_check(Profile, Result, Citations), Answers),
    Answers == [all_requirements_met - [cite(uk_si_2003_2426_reg_5a_4)]].
test(authority_content_missing_consequences) :-
    uk_pecr_breach_notification_profile_for(content_missing_consequences, Profile),
    authority_notification_content_check(Profile, requirements_not_met([consequences_of_breach]), [cite(uk_si_2003_2426_reg_5a_4)]).
test(subscriber_notification_all_met) :-
    uk_pecr_breach_notification_profile_for(likely_harm_unprotected, Profile),
    subscriber_or_user_notification_check(Profile, all_requirements_met, [cite(uk_si_2003_2426_reg_5a_3), cite(uk_si_2003_2426_reg_5a_5)]).
test(subscriber_notification_late_without_contact) :-
    uk_pecr_breach_notification_profile_for(communication_late_without_contact, Profile),
    findall(Result, subscriber_or_user_notification_check(Profile, Result, _), Results),
    Results == [requirements_not_met([without_undue_delay, contact_point])].
test(own_end_is_three_days_later_end_of_hour) :-
    findall(PeriodEnd, authority_notification_period_end(date(2026, 12, 1), 10, PeriodEnd), Ends),
    Ends == [period_end(date(2026, 12, 4), 11)].
test(other_reading_is_one_hour_earlier) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(2026, 12, 1), 10, Reading, PeriodEnd), Answers),
    Answers == [drafters_reading(start_of_hour) - period_end(date(2026, 12, 4), 10)].
test(own_end_hour_23_ends_the_day) :-
    authority_notification_period_end(date(2026, 12, 1), 23, period_end(date(2026, 12, 4), 24)).
test(own_end_hour_24_is_refused) :-
    authority_notification_period_end(date(2026, 12, 1), 24, input_problems([wrong_type(awareness_hour)])).
test(other_reading_hour_zero_ends_the_second_day) :-
    notification_period_end_other_reading(date(2026, 12, 1), 0, drafters_reading(start_of_hour), period_end(date(2026, 12, 3), 24)).
test(other_reading_hour_one_is_three_days_later) :-
    notification_period_end_other_reading(date(2026, 12, 1), 1, drafters_reading(start_of_hour), period_end(date(2026, 12, 4), 1)).
test(own_end_across_29_february_2028) :-
    authority_notification_period_end(date(2028, 2, 27), 5, period_end(date(2028, 3, 1), 6)).
test(own_end_in_a_common_year) :-
    authority_notification_period_end(date(2027, 2, 27), 5, period_end(date(2027, 3, 2), 6)).
test(own_end_2100_is_not_a_leap_year) :-
    authority_notification_period_end(date(2100, 2, 27), 5, period_end(date(2100, 3, 2), 6)).
test(own_end_last_accepted_day) :-
    authority_notification_period_end(date(9999, 12, 28), 0, period_end(date(9999, 12, 31), 1)).
test(own_end_first_refused_day) :-
    authority_notification_period_end(date(9999, 12, 29), 0, input_problems([wrong_type(awareness_date)])).
test(other_reading_refuses_the_same_day_at_hour_zero) :-
    notification_period_end_other_reading(date(9999, 12, 29), 0, drafters_reading(start_of_hour), input_problems([wrong_type(awareness_date)])).
test(no_29_february_2026) :-
    authority_notification_period_end(date(2026, 2, 29), 3, input_problems([wrong_type(awareness_date)])).
test(input_check_well_formed_profile) :-
    uk_pecr_breach_notification_profile_for(likely_harm_unprotected, Profile),
    uk_pecr_breach_notification_input_problems(Profile, []).
test(input_check_duplicate_and_unknown) :-
    uk_pecr_breach_notification_input_problems([attribute(personal_data_breach_occurred, true), attribute(personal_data_breach_occurred, false), attribute(colour, red)], Problems),
    Problems == [duplicate_key(personal_data_breach_occurred), unknown_key(colour)].
test(input_check_unsure_boolean_is_wrong_type) :-
    uk_pecr_breach_notification_input_problems([attribute(protection_measures_demonstrated_to_authority, unsure)], [wrong_type(protection_measures_demonstrated_to_authority)]).
test(contradictory_pair_is_refused_by_the_status_query) :-
    personal_data_breach_notification_status([attribute(delay_justified_by_reasons, true), attribute(notification_accompanied_by_reasons_for_delay, false)], input_problems([contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])]), []).
test(what_if_lifting_protection_flips_the_near_miss) :-
    uk_pecr_breach_notification_profile_for(likely_harm_protected, Profile),
    findall(Status, uk_pecr_breach_notification_what_if(Profile, protection_measures_demonstrated_to_authority, false, Status), Statuses),
    Statuses == [authority_and_individual_notification_due].
test(provenance_constructor_builds_a_deciding_clause_marker) :-
    Marker = provenance(limb_a_2, [cite(uk_si_2003_2426_reg_5a_3)]),
    Marker = provenance(Clause, Citations),
    Clause == limb_a_2,
    Citations == [cite(uk_si_2003_2426_reg_5a_3)].
test(provenance_may_close_a_referral_context) :-
    Context = [inputs_relied_on([breach_provider_of_public_electronic_communications_service - unsure]), provenance(limb_a_1, [cite(uk_si_2003_2426_reg_5a_1)])],
    last(Context, provenance(Clause, Citations)),
    Clause == limb_a_1,
    Citations == [cite(uk_si_2003_2426_reg_5a_1)].

test(likely_harm_protected_is_not_both_due, fail) :-
    uk_pecr_breach_notification_profile_for(likely_harm_protected, Profile),
    personal_data_breach_notification_status(Profile, authority_and_individual_notification_due, _).
test(no_commission_requirement_is_not_both_due, fail) :-
    uk_pecr_breach_notification_status_of(no_commission_requirement, authority_and_individual_notification_due).
test(no_personal_data_breach_is_not_due, fail) :-
    uk_pecr_breach_notification_status_of(no_personal_data_breach, authority_notification_due).
test(one_hour_late_without_reasons_is_not_eligible, fail) :-
    verdict_of(late_without_reasons, 73, eligible, _).
test(unduly_delayed_inside_72_hours_is_not_eligible, fail) :-
    verdict_of(unduly_delayed_in_time, 72, eligible, _).
test(authority_content_missing_consequences_is_not_all_met, fail) :-
    uk_pecr_breach_notification_profile_for(content_missing_consequences, Profile),
    authority_notification_content_check(Profile, all_requirements_met, _).
test(subscriber_notification_late_is_not_all_met, fail) :-
    uk_pecr_breach_notification_profile_for(communication_late_without_contact, Profile),
    subscriber_or_user_notification_check(Profile, all_requirements_met, _).

uk_pecr_breach_notification_status_of(Subject, Status) :-
    uk_pecr_breach_notification_profile_for(Subject, Profile),
    uk_pecr_breach_notification_status(Profile, Status).

cp_test_names([every_subject_resolves_to_its_expected_status, every_subject_has_a_non_empty_checklist, final_statuses_are_in_the_status_vocabulary, likely_harm_unprotected_both_due_with_citations, likely_harm_protected_is_authority_only, commission_requirement_makes_individual_notice_due, no_commission_requirement_is_authority_only, not_a_service_provider_is_not_applicable, no_personal_data_breach_is_not_applicable, status_incomplete_asks_for_the_commission_requirement, in_time_and_without_undue_delay_is_eligible_at_72, one_hour_late_without_reasons_at_73, late_with_unjustified_reasons_at_73, unjustified_reasons_in_time_is_eligible_at_72, late_with_justified_reasons_is_eligible_at_73, unduly_delayed_inside_72_hours, not_a_service_provider_is_ineligible, negative_hours_are_refused, authority_content_all_met, authority_content_missing_consequences, subscriber_notification_all_met, subscriber_notification_late_without_contact, own_end_is_three_days_later_end_of_hour, other_reading_is_one_hour_earlier, own_end_hour_23_ends_the_day, own_end_hour_24_is_refused, other_reading_hour_zero_ends_the_second_day, other_reading_hour_one_is_three_days_later, own_end_across_29_february_2028, own_end_in_a_common_year, own_end_2100_is_not_a_leap_year, own_end_last_accepted_day, own_end_first_refused_day, other_reading_refuses_the_same_day_at_hour_zero, no_29_february_2026, input_check_well_formed_profile, input_check_duplicate_and_unknown, input_check_unsure_boolean_is_wrong_type, contradictory_pair_is_refused_by_the_status_query, what_if_lifting_protection_flips_the_near_miss, provenance_constructor_builds_a_deciding_clause_marker, provenance_may_close_a_referral_context]).
cp_test_fail_names([likely_harm_protected_is_not_both_due, no_commission_requirement_is_not_both_due, no_personal_data_breach_is_not_due, one_hour_late_without_reasons_is_not_eligible, unduly_delayed_inside_72_hours_is_not_eligible, authority_content_missing_consequences_is_not_all_met, subscriber_notification_late_is_not_all_met]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
