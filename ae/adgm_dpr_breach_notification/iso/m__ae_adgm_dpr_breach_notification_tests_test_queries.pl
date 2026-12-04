% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_adgm_dpr_breach_notification_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_adgm_dpr_breach_notification_queries, [adgm_dpr_breach_notification_profile_keys/1, adgm_dpr_breach_notification_what_if/4, none_required/0, complete/0, start_of_hour/0]).
:- use_module(m__ae_adgm_dpr_breach_notification_kernel, [adgm_dpr_breach_notification_input_problems/2]).
:- use_module(m__ae_adgm_dpr_breach_notification_adgm_dpr_breach_notification, [adgm_breach_notifications_due/3, adgm_breach_commissioner_timing/3, adgm_breach_notice_content/3, adgm_breach_commissioner_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__ae_adgm_dpr_breach_notification_adgm_dpr_breach_notification, [adgm_dpr_breach_notification_checklist/2]).
:- use_module(m__ae_adgm_dpr_breach_notification_fixtures, [adgm_dpr_breach_notification_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    adgm_dpr_breach_notification_profile_keys(ProfileKeys),
    ProfileKeys == [processing_within_material_scope, processing_for_personal_household_or_criminal_law_purposes, processing_in_context_of_adgm_establishment, personal_data_breach, actor_role, breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk, protection_measures_applied_to_affected_data, subsequent_measures_make_high_risk_unlikely, communication_involves_disproportionate_effort, notified_without_undue_delay, hours_from_awareness_to_notification, notification_within_72_hours_feasible, notification_accompanied_by_reasons_for_delay, notification_describes_nature_of_breach, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures].
test(eligibility_query_answers_once) :-
    adgm_dpr_breach_notification_profile_for(processor_in_scope, Profile),
    findall(Result, adgm_breach_notifications_due(Profile, Result, _), Results),
    Results == [duties_due([processor_notifies_controller])].
test(justification_checklist_items_carry_citations) :-
    adgm_dpr_breach_notification_profile_for(controller_high_risk_communicates, Profile),
    adgm_dpr_breach_notification_checklist(Profile, Items),
    member(item(breach_likely_to_result_in_high_risk, met, cite(adgm_dpr_2021_s_33_1)), Items),
    member(item(protection_measures_applied_to_affected_data, unmet(protection_measures_applied_to_affected_data), cite(adgm_dpr_2021_s_33_3_a)), Items).
test(deadline_mark_and_other_reading) :-
    adgm_breach_commissioner_period_end(date(2026, 12, 1), 10, period_end(date(2026, 12, 4), 11)),
    notification_period_end_other_reading(date(2026, 12, 1), 10, drafters_reading(start_of_hour), period_end(date(2026, 12, 4), 10)).
test(deadline_consequence_reasons_are_needed_after_72_hours) :-
    adgm_breach_commissioner_timing([attribute(notified_without_undue_delay, true), attribute(hours_from_awareness_to_notification, 90), attribute(notification_within_72_hours_feasible, false), attribute(notification_accompanied_by_reasons_for_delay, false)], timing_not_met([no_reasons_for_delay]), [cite(adgm_dpr_2021_s_32_1)]).
test(what_if_high_risk_asks_for_the_protection_condition) :-
    adgm_dpr_breach_notification_profile_for(controller_no_high_risk, Profile),
    findall(Status, adgm_dpr_breach_notification_what_if(Profile, breach_likely_to_result_in_high_risk, true, Status), Statuses),
    Statuses == [information_missing].
test(what_if_out_of_establishment_is_outside) :-
    adgm_dpr_breach_notification_profile_for(processor_in_scope, Profile),
    adgm_dpr_breach_notification_what_if(Profile, processing_in_context_of_adgm_establishment, false, outside_regulations).
test(what_if_hours_above_the_maximum_is_malformed) :-
    adgm_dpr_breach_notification_profile_for(hours_at_added_maximum, Profile),
    adgm_dpr_breach_notification_what_if(Profile, hours_from_awareness_to_notification, 100001, malformed_profile).
test(what_if_repairs_a_bad_value) :-
    adgm_dpr_breach_notification_profile_for(hours_above_added_maximum, Profile),
    adgm_dpr_breach_notification_what_if(Profile, hours_from_awareness_to_notification, 100000, notification_duties_due).
test(the_reexported_input_check_answers) :-
    adgm_dpr_breach_notification_input_problems([attribute(actor_role, unsure)], [wrong_type(actor_role)]).
test(the_reexported_content_query_answers) :-
    adgm_breach_notice_content([attribute(notification_describes_nature_of_breach, false)], missing_item(item_a_nature_of_breach), [cite(adgm_dpr_2021_s_32_3), cite(adgm_dpr_2021_s_32_3_a)]).
test(the_result_vocabulary_is_served) :-
    none_required,
    complete,
    start_of_hour,
    DutiesTerm = duties_due([controller_documents_breach]),
    functor(DutiesTerm, duties_due, 1),
    EndTerm = period_end(date(2026, 12, 4), 11),
    functor(EndTerm, period_end, 2),
    ReadingTerm = drafters_reading(start_of_hour),
    functor(ReadingTerm, drafters_reading, 1).

cp_test_names([profile_keys_are_the_contract_keys, eligibility_query_answers_once, justification_checklist_items_carry_citations, deadline_mark_and_other_reading, deadline_consequence_reasons_are_needed_after_72_hours, what_if_high_risk_asks_for_the_protection_condition, what_if_out_of_establishment_is_outside, what_if_hours_above_the_maximum_is_malformed, what_if_repairs_a_bad_value, the_reexported_input_check_answers, the_reexported_content_query_answers, the_result_vocabulary_is_served]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
