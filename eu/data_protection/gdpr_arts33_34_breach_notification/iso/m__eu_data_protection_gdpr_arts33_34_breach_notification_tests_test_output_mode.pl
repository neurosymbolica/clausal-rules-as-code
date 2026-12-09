% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_arts33_34_breach_notification_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_breach_notification_verdict, [decide_breach_notification_verdict/2, breach_notification_verdict/4, notification_obligation/2, reporting_obligation/2, authority_notification_deadline/3, authority_notification_period_end/3, notification_period_end_other_reading/4, notification_timing/5, authority_notification_content_check/2, data_subject_communication_check/2]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_fixtures, [gdpr_arts33_34_breach_notification_profile_for/2]).

test(at_72_hours_exactly_one_verdict_eligible) :-
    gdpr_arts33_34_breach_notification_profile_for(timely_notification_without_undue_delay, Profile),
    findall(Verdict - Cites, breach_notification_verdict(Profile, 72, Verdict, Cites), Answers),
    Answers == [eligible - [cite(eu_reg_2016_679_art_33_1)]].
test(at_73_hours_the_reasons_key_is_asked_for) :-
    gdpr_arts33_34_breach_notification_profile_for(timely_notification_without_undue_delay, Profile),
    findall(Verdict - Cites, breach_notification_verdict(Profile, 73, Verdict, Cites), Answers),
    Answers == [indeterminate([notification_accompanied_by_reasons_for_delay]) - []].
test(the_verdict_carries_a_citation) :-
    gdpr_arts33_34_breach_notification_profile_for(timely_notification_without_undue_delay, Profile),
    decide_breach_notification_verdict(case(Profile, 72), breach_notification_verdict_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(the_undue_delay_referral_carries_the_timing_context) :-
    gdpr_arts33_34_breach_notification_profile_for(timely_notification_with_undue_delay_unsure, Profile),
    findall(Verdict, breach_notification_verdict(Profile, 72, Verdict, []), Verdicts),
    Verdicts == [needs_legal_review(open_textured(notification_made_without_undue_delay, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on([hours_elapsed - 72, breach_unlikely_to_result_in_risk - false, notification_made_without_undue_delay - unsure])])].
test(an_unsure_risk_within_the_period_is_referred_on_the_risk) :-
    gdpr_arts33_34_breach_notification_profile_for(risk_judgement_unsure, Profile),
    findall(Verdict, breach_notification_verdict(Profile, 10, Verdict, []), Verdicts),
    Verdicts == [needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])])].
test(the_deadline_is_read_element_wise) :-
    findall(Deadline - Hours, authority_notification_deadline(date(2025, 10, 31), Deadline, Hours), [date(Year, Month, DayOfMonth) - Hours]),
    Year == 2025,
    Month == 11,
    DayOfMonth == 3,
    Hours == 72.
test(the_deadline_reaches_a_leap_day) :-
    findall(Deadline, authority_notification_deadline(date(2032, 2, 26), Deadline, 72), [Deadline]),
    Deadline = date(2032, 2, 29).
test(the_deadline_crosses_a_year_end) :-
    authority_notification_deadline(date(2025, 12, 30), Deadline, 72),
    Deadline = date(2026, 1, 2).
test(the_book_end_is_one_hour_after_the_hour_of_awareness) :-
    findall(PeriodEnd, authority_notification_period_end(date(2025, 10, 31), 10, PeriodEnd), [PeriodEnd]),
    PeriodEnd = period_end(date(2025, 11, 3), 11).
test(the_other_reading_ends_at_the_hour_of_awareness) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(2025, 10, 31), 10, Reading, PeriodEnd), [Reading - PeriodEnd]),
    Reading == drafters_reading(start_of_hour),
    PeriodEnd = period_end(date(2025, 11, 3), 10).
test(the_other_reading_for_hour_zero_ends_at_the_end_of_the_second_day) :-
    notification_period_end_other_reading(date(2032, 2, 27), 0, drafters_reading(start_of_hour), PeriodEnd),
    PeriodEnd = period_end(date(2032, 2, 29), 24).
test(a_send_the_day_before_the_end_is_within_on_both_readings) :-
    findall(Result, notification_timing(date(2026, 1, 10), 10, date(2026, 1, 12), 23, Result), Results),
    Results == [timing_position(within_period, same_on_other_reading)].
test(a_send_in_the_boundary_hour_differs_on_the_other_reading) :-
    findall(Result, notification_timing(date(2026, 1, 10), 10, date(2026, 1, 13), 10, Result), Results),
    Results == [timing_position(within_period, after_period_on_other_reading)].
test(a_send_after_the_boundary_hour_is_after_on_both_readings) :-
    findall(Result, notification_timing(date(2026, 1, 10), 10, date(2026, 1, 13), 11, Result), Results),
    Results == [timing_position(after_period, same_on_other_reading)].
test(awareness_in_hour_23_has_its_boundary_hour_at_23) :-
    notification_timing(date(2025, 12, 30), 23, date(2026, 1, 2), 23, timing_position(within_period, after_period_on_other_reading)).
test(awareness_in_hour_23_is_after_the_period_at_midnight) :-
    notification_timing(date(2025, 12, 30), 23, date(2026, 1, 3), 0, timing_position(after_period, same_on_other_reading)).
test(awareness_in_hour_zero_has_its_boundary_hour_at_zero) :-
    notification_timing(date(2026, 1, 10), 0, date(2026, 1, 13), 0, timing_position(within_period, after_period_on_other_reading)).
test(a_defaulted_controller_list_is_one_solution) :-
    gdpr_arts33_34_breach_notification_profile_for(controller_with_defaulted_authority, Profile),
    findall(Obligation, notification_obligation(Profile, Obligation), Obligations),
    Obligations == [[notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), no_communication_required(cite(eu_reg_2016_679_art_34_1)), inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])]].
test(the_reporting_part_of_the_same_profile) :-
    gdpr_arts33_34_breach_notification_profile_for(controller_with_defaulted_authority, Profile),
    findall(Obligation, reporting_obligation(Profile, Obligation), Obligations),
    Obligations == [[notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5))]].
test(no_risk_gives_no_communication_under_article_34_1) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true)], Obligation),
    Obligation == [no_notification_required(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), no_communication_required(cite(eu_reg_2016_679_art_34_1)), inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])].
test(an_absent_high_risk_judgement_is_asked_for_alone) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false)], Obligation),
    Obligation == indeterminate([breach_likely_to_result_in_high_risk]).
test(exemption_point_a_settles_the_article_34_part) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, true), attribute(appropriate_protection_measures_applied_to_affected_data, true)], Obligation),
    Obligation == [notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), no_communication_required(cite(eu_reg_2016_679_art_34_3_a)), inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])].
test(an_absent_point_a_key_is_named) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, true), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, false), attribute(communication_would_involve_disproportionate_effort, false)], Obligation),
    Obligation == indeterminate([appropriate_protection_measures_applied_to_affected_data]).
test(an_unsure_breach_key_refers_with_the_default_pair) :-
    notification_obligation([attribute(personal_data_breach_occurred, unsure), attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, false)], Obligation),
    Obligation == needs_legal_review(open_textured(personal_data_breach_occurred, cite(eu_reg_2016_679_art_4_12)), [inputs_relied_on([personal_data_breach_occurred - unsure, supervisory_authority_decision_on_communication - no_decision])]).
test(a_processor_with_an_unsure_breach_key_refers_without_the_default_pair) :-
    notification_obligation([attribute(personal_data_breach_occurred, unsure), attribute(party_role, processor)], Obligation),
    Obligation == needs_legal_review(open_textured(personal_data_breach_occurred, cite(eu_reg_2016_679_art_4_12)), [inputs_relied_on([personal_data_breach_occurred - unsure])]).
test(the_reporting_risk_referral_carries_one_pair) :-
    reporting_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, unsure)], Obligation),
    Obligation == needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]).
test(two_missing_notification_items_are_listed_in_order) :-
    findall(Result, authority_notification_content_check([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, false), attribute(notification_describes_likely_consequences, false), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, false)], Result), Results),
    Results == [requirements_not_met([contact_point, likely_consequences])].
test(two_missing_communication_items_are_listed_in_order) :-
    findall(Result, data_subject_communication_check([attribute(communication_made_without_undue_delay, true), attribute(communication_describes_nature_in_clear_and_plain_language, false), attribute(communication_gives_contact_point, true), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, false), attribute(mitigation_measures_appropriate, true)], Result), Results),
    Results == [requirements_not_met([nature_of_breach_in_clear_and_plain_language, mitigation_measures])].
test(an_empty_communication_profile_names_every_independent_key) :-
    data_subject_communication_check([], Result),
    Result == indeterminate([communication_made_without_undue_delay, communication_describes_nature_in_clear_and_plain_language, communication_gives_contact_point, communication_describes_likely_consequences, communication_describes_measures_taken_or_proposed, communication_describes_mitigation_measures]).

cp_test_names([at_72_hours_exactly_one_verdict_eligible, at_73_hours_the_reasons_key_is_asked_for, the_verdict_carries_a_citation, the_undue_delay_referral_carries_the_timing_context, an_unsure_risk_within_the_period_is_referred_on_the_risk, the_deadline_is_read_element_wise, the_deadline_reaches_a_leap_day, the_deadline_crosses_a_year_end, the_book_end_is_one_hour_after_the_hour_of_awareness, the_other_reading_ends_at_the_hour_of_awareness, the_other_reading_for_hour_zero_ends_at_the_end_of_the_second_day, a_send_the_day_before_the_end_is_within_on_both_readings, a_send_in_the_boundary_hour_differs_on_the_other_reading, a_send_after_the_boundary_hour_is_after_on_both_readings, awareness_in_hour_23_has_its_boundary_hour_at_23, awareness_in_hour_23_is_after_the_period_at_midnight, awareness_in_hour_zero_has_its_boundary_hour_at_zero, a_defaulted_controller_list_is_one_solution, the_reporting_part_of_the_same_profile, no_risk_gives_no_communication_under_article_34_1, an_absent_high_risk_judgement_is_asked_for_alone, exemption_point_a_settles_the_article_34_part, an_absent_point_a_key_is_named, an_unsure_breach_key_refers_with_the_default_pair, a_processor_with_an_unsure_breach_key_refers_without_the_default_pair, the_reporting_risk_referral_carries_one_pair, two_missing_notification_items_are_listed_in_order, two_missing_communication_items_are_listed_in_order, an_empty_communication_profile_names_every_independent_key]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
