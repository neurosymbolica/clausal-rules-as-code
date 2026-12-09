% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_arts33_34_breach_notification_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_breach_notification_verdict, [breach_notification_verdict/4, breach_notification_verdict_status_values/1, notification_obligation/2, reporting_obligation/2, authority_notification_period_end/3, notification_timing/5, authority_notification_content_check/2]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_fixtures, [gdpr_arts33_34_breach_notification_profile_for/2, gdpr_arts33_34_breach_notification_assess/2]).

test(the_status_table_has_a_near_miss_atom) :-
    breach_notification_verdict_status_values(StatusValues),
    StatusValues = [_, _|_].
test(the_status_table_holds_the_three_bare_verdicts) :-
    breach_notification_verdict_status_values([eligible, ineligible, not_a_personal_data_breach]).
test(at_72_hours_the_notification_is_eligible) :-
    gdpr_arts33_34_breach_notification_profile_for(timely_notification_without_undue_delay, Profile),
    breach_notification_verdict(Profile, 72, eligible, [cite(eu_reg_2016_679_art_33_1)]).
test(at_73_hours_the_reasons_key_is_needed) :-
    gdpr_arts33_34_breach_notification_profile_for(timely_notification_without_undue_delay, Profile),
    breach_notification_verdict(Profile, 73, indeterminate([notification_accompanied_by_reasons_for_delay]), []).
test(a_breach_unlikely_to_result_in_risk_is_ineligible) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, true), attribute(notification_accompanied_by_reasons_for_delay, false)], 500, ineligible, [cite(eu_reg_2016_679_art_33_1)]).
test(the_risk_near_miss_fails_the_reasons_requirement) :-
    gdpr_arts33_34_breach_notification_assess(breach_not_unlikely_to_result_in_risk_near_miss, breach_notification_verdict_verdict(notification_requirement_not_met(reasons_for_delay), [cite(eu_reg_2016_679_art_33_1)])).
test(a_false_breach_key_gives_the_atom) :-
    gdpr_arts33_34_breach_notification_assess(incident_not_a_personal_data_breach, breach_notification_verdict_verdict(not_a_personal_data_breach, [cite(eu_reg_2016_679_art_4_12)])).
test(a_true_breach_key_is_judged_on_the_notification) :-
    gdpr_arts33_34_breach_notification_assess(incident_confirmed_personal_data_breach_near_miss, breach_notification_verdict_verdict(eligible, [cite(eu_reg_2016_679_art_33_1)])).
test(a_false_breach_key_gives_the_atom_as_the_whole_obligation) :-
    notification_obligation([attribute(personal_data_breach_occurred, false)], not_a_personal_data_breach).
test(a_false_breach_key_gives_the_atom_for_the_reporting_query) :-
    reporting_obligation([attribute(personal_data_breach_occurred, false)], not_a_personal_data_breach).
test(an_undue_delay_fails_the_requirement) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, false)], 10, notification_requirement_not_met(without_undue_delay), [cite(eu_reg_2016_679_art_33_1)]).
test(no_undue_delay_is_eligible) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 10, eligible, [cite(eu_reg_2016_679_art_33_1)]).
test(no_reasons_fails_the_requirement) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_accompanied_by_reasons_for_delay, false)], 73, notification_requirement_not_met(reasons_for_delay), [cite(eu_reg_2016_679_art_33_1)]).
test(justified_reasons_are_eligible) :-
    gdpr_arts33_34_breach_notification_assess(late_notification_with_justified_reasons, breach_notification_verdict_verdict(eligible, [cite(eu_reg_2016_679_art_33_1)])).
test(unjustified_reasons_are_referred) :-
    gdpr_arts33_34_breach_notification_assess(late_notification_with_unjustified_reasons, breach_notification_verdict_verdict(needs_legal_review(open_textured(delay_justified_by_reasons, cite(eu_reg_2016_679_art_33_1)), _), [])).
test(a_processor_notifies_the_controller) :-
    notification_obligation([attribute(party_role, processor)], [notify_controller(cite(eu_reg_2016_679_art_33_2))]).
test(an_absent_role_is_asked_for) :-
    gdpr_arts33_34_breach_notification_profile_for(party_role_missing_near_miss, Profile),
    notification_obligation(Profile, indeterminate([party_role])).
test(an_absent_decision_is_shown) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, false)], [_, _, _, inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])]).
test(a_present_no_decision_is_not_shown) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision)], [notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), no_communication_required(cite(eu_reg_2016_679_art_34_1))]).
test(a_required_communication_is_listed) :-
    gdpr_arts33_34_breach_notification_profile_for(authority_requires_communication, Profile),
    notification_obligation(Profile, [notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), communicate_to_data_subject(cite(eu_reg_2016_679_art_34_4))]).
test(the_book_end_is_hour_11_for_awareness_at_10) :-
    authority_notification_period_end(date(2026, 1, 10), 10, PeriodEnd),
    PeriodEnd = period_end(date(2026, 1, 13), 11).
test(a_send_in_the_boundary_hour_is_within) :-
    notification_timing(date(2026, 1, 10), 10, date(2026, 1, 13), 10, timing_position(within_period, after_period_on_other_reading)).
test(a_send_one_hour_later_is_after) :-
    notification_timing(date(2026, 1, 10), 10, date(2026, 1, 13), 11, timing_position(after_period, same_on_other_reading)).
test(missing_information_may_follow_in_phases) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, true)], information_to_follow_in_phases([nature_of_breach])).
test(missing_information_without_phases_fails) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, false)], requirements_not_met([nature_of_breach])).

test(at_73_hours_the_notification_is_not_eligible, fail) :-
    gdpr_arts33_34_breach_notification_profile_for(timely_notification_without_undue_delay, Profile),
    breach_notification_verdict(Profile, 73, eligible, _).
test(the_risk_near_miss_is_not_ineligible, fail) :-
    gdpr_arts33_34_breach_notification_assess(breach_not_unlikely_to_result_in_risk_near_miss, breach_notification_verdict_verdict(ineligible, _)).
test(a_true_breach_key_is_not_the_atom, fail) :-
    gdpr_arts33_34_breach_notification_assess(incident_confirmed_personal_data_breach_near_miss, breach_notification_verdict_verdict(not_a_personal_data_breach, _)).
test(a_false_breach_key_is_not_a_list, fail) :-
    notification_obligation([attribute(personal_data_breach_occurred, false)], [_|_]).
test(no_undue_delay_does_not_fail_the_requirement, fail) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 10, notification_requirement_not_met(_), _).
test(justified_reasons_do_not_fail_the_requirement, fail) :-
    gdpr_arts33_34_breach_notification_assess(late_notification_with_justified_reasons, breach_notification_verdict_verdict(notification_requirement_not_met(_), _)).
test(unjustified_reasons_are_never_ineligible, fail) :-
    gdpr_arts33_34_breach_notification_assess(late_notification_with_unjustified_reasons, breach_notification_verdict_verdict(ineligible, _)).
test(an_absent_role_is_not_a_processor, fail) :-
    gdpr_arts33_34_breach_notification_profile_for(party_role_missing_near_miss, Profile),
    notification_obligation(Profile, [notify_controller(_)]).
test(a_present_no_decision_has_no_last_item, fail) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision)], [_, _, _, _]).
test(a_required_communication_does_not_ask_for_the_high_risk, fail) :-
    gdpr_arts33_34_breach_notification_profile_for(authority_requires_communication, Profile),
    notification_obligation(Profile, indeterminate(_)).
test(the_book_end_is_not_hour_10, fail) :-
    authority_notification_period_end(date(2026, 1, 10), 10, period_end(_, 10)).
test(a_send_one_hour_later_is_not_within, fail) :-
    notification_timing(date(2026, 1, 10), 10, date(2026, 1, 13), 11, timing_position(within_period, _)).
test(missing_information_without_phases_does_not_follow_in_phases, fail) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, false)], information_to_follow_in_phases(_)).

cp_test_names([the_status_table_has_a_near_miss_atom, the_status_table_holds_the_three_bare_verdicts, at_72_hours_the_notification_is_eligible, at_73_hours_the_reasons_key_is_needed, a_breach_unlikely_to_result_in_risk_is_ineligible, the_risk_near_miss_fails_the_reasons_requirement, a_false_breach_key_gives_the_atom, a_true_breach_key_is_judged_on_the_notification, a_false_breach_key_gives_the_atom_as_the_whole_obligation, a_false_breach_key_gives_the_atom_for_the_reporting_query, an_undue_delay_fails_the_requirement, no_undue_delay_is_eligible, no_reasons_fails_the_requirement, justified_reasons_are_eligible, unjustified_reasons_are_referred, a_processor_notifies_the_controller, an_absent_role_is_asked_for, an_absent_decision_is_shown, a_present_no_decision_is_not_shown, a_required_communication_is_listed, the_book_end_is_hour_11_for_awareness_at_10, a_send_in_the_boundary_hour_is_within, a_send_one_hour_later_is_after, missing_information_may_follow_in_phases, missing_information_without_phases_fails]).
cp_test_fail_names([at_73_hours_the_notification_is_not_eligible, the_risk_near_miss_is_not_ineligible, a_true_breach_key_is_not_the_atom, a_false_breach_key_is_not_a_list, no_undue_delay_does_not_fail_the_requirement, justified_reasons_do_not_fail_the_requirement, unjustified_reasons_are_never_ineligible, an_absent_role_is_not_a_processor, a_present_no_decision_has_no_last_item, a_required_communication_does_not_ask_for_the_high_risk, the_book_end_is_not_hour_10, a_send_one_hour_later_is_not_within, missing_information_without_phases_does_not_follow_in_phases]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
