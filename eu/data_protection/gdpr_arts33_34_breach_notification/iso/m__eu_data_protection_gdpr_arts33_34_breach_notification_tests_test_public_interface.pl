% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_arts33_34_breach_notification_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_breach_notification_verdict, [breach_notification_verdict/4, notification_obligation/2, reporting_obligation/2, authority_notification_deadline/3, authority_notification_period_end/3, notification_period_end_other_reading/4, notification_timing/5, authority_notification_content_check/2, data_subject_communication_check/2, decide_breach_notification_verdict/2, breach_notification_verdict_status/2, breach_notification_verdict_checklist/2, breach_notification_verdict_decision_resolvable/1, breach_notification_verdict_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_kernel, [gdpr_arts33_34_breach_notification_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_queries, [gdpr_arts33_34_breach_notification_what_if/4]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_fixtures, [gdpr_arts33_34_breach_notification_subject/1, gdpr_arts33_34_breach_notification_profile_for/2, gdpr_arts33_34_breach_notification_assess/2]).

verdict_of(Subject, Verdict, Citations) :-
    gdpr_arts33_34_breach_notification_assess(Subject, breach_notification_verdict_verdict(Verdict, Citations)).

obligation_of(Subject, Obligation) :-
    gdpr_arts33_34_breach_notification_profile_for(Subject, Profile),
    notification_obligation(Profile, Obligation).

reporting_of(Subject, Obligation) :-
    gdpr_arts33_34_breach_notification_profile_for(Subject, Profile),
    reporting_obligation(Profile, Obligation).

one_assessment(Subject) :-
    findall(Result, gdpr_arts33_34_breach_notification_assess(Subject, Result), Results),
    length(Results, 1).

one_obligation(Subject) :-
    findall(Obligation, obligation_of(Subject, Obligation), Obligations),
    length(Obligations, 1).

one_reporting(Subject) :-
    findall(Obligation, reporting_of(Subject, Obligation), Obligations),
    length(Obligations, 1).

unlikely_risk_profile([attribute(breach_unlikely_to_result_in_risk, true)]).

test(every_subject_is_registered_once) :-
    findall(Subject, gdpr_arts33_34_breach_notification_subject(Subject), Subjects),
    Subjects = [_|_],
    sort(Subjects, Sorted),
    same_length(Subjects, Sorted).
test(every_subject_has_exactly_one_verdict) :-
    findall(Subject, gdpr_arts33_34_breach_notification_subject(Subject), Subjects),
    maplist(one_assessment, Subjects).
test(every_subject_has_exactly_one_obligation) :-
    findall(Subject, gdpr_arts33_34_breach_notification_subject(Subject), Subjects),
    maplist(one_obligation, Subjects).
test(every_subject_has_exactly_one_reporting_obligation) :-
    findall(Subject, gdpr_arts33_34_breach_notification_subject(Subject), Subjects),
    maplist(one_reporting, Subjects).
test(a_notification_at_72_hours_without_undue_delay_is_eligible) :-
    verdict_of(timely_notification_without_undue_delay, eligible, [cite(eu_reg_2016_679_art_33_1)]).
test(a_notification_at_73_hours_asks_for_the_reasons) :-
    verdict_of(one_hour_past_the_period_without_reasons_key, Verdict, []),
    Verdict == indeterminate([notification_accompanied_by_reasons_for_delay]).
test(an_unduly_delayed_notification_within_the_period) :-
    verdict_of(timely_notification_unduly_delayed, notification_requirement_not_met(without_undue_delay), [cite(eu_reg_2016_679_art_33_1)]).
test(an_unsure_undue_delay_refers_with_the_timing_context) :-
    verdict_of(timely_notification_with_undue_delay_unsure, Verdict, []),
    Verdict == needs_legal_review(open_textured(notification_made_without_undue_delay, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on([hours_elapsed - 72, breach_unlikely_to_result_in_risk - false, notification_made_without_undue_delay - unsure])]).
test(a_late_notification_with_justified_reasons_is_eligible) :-
    verdict_of(late_notification_with_justified_reasons, eligible, [cite(eu_reg_2016_679_art_33_1)]).
test(a_late_notification_without_reasons_fails_the_requirement) :-
    verdict_of(late_notification_without_reasons, notification_requirement_not_met(reasons_for_delay), [cite(eu_reg_2016_679_art_33_1)]).
test(a_late_notification_with_unjustified_reasons_is_referred) :-
    verdict_of(late_notification_with_unjustified_reasons, Verdict, []),
    Verdict == needs_legal_review(open_textured(delay_justified_by_reasons, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on([hours_elapsed - 80, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - false])]).
test(a_breach_unlikely_to_result_in_risk_is_ineligible) :-
    unlikely_risk_profile(Profile),
    breach_notification_verdict(Profile, 500, ineligible, [cite(eu_reg_2016_679_art_33_1)]).
test(a_breach_not_unlikely_to_result_in_risk_is_not_ineligible) :-
    verdict_of(breach_not_unlikely_to_result_in_risk_near_miss, notification_requirement_not_met(reasons_for_delay), [cite(eu_reg_2016_679_art_33_1)]).
test(a_missing_risk_judgement_is_asked_for) :-
    verdict_of(risk_judgement_missing, Verdict, []),
    Verdict == indeterminate([breach_unlikely_to_result_in_risk]).
test(an_unsure_risk_judgement_is_referred) :-
    verdict_of(risk_judgement_unsure, Verdict, []),
    Verdict == needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]).
test(an_incident_that_is_not_a_breach_gives_the_atom) :-
    verdict_of(incident_not_a_personal_data_breach, not_a_personal_data_breach, [cite(eu_reg_2016_679_art_4_12)]).
test(a_confirmed_breach_is_judged_as_before) :-
    verdict_of(incident_confirmed_personal_data_breach_near_miss, eligible, [cite(eu_reg_2016_679_art_33_1)]).
test(an_unsure_breach_key_is_referred) :-
    verdict_of(personal_data_breach_unsure, Verdict, []),
    Verdict == needs_legal_review(open_textured(personal_data_breach_occurred, cite(eu_reg_2016_679_art_4_12)), [inputs_relied_on([personal_data_breach_occurred - unsure])]).
test(no_obligation_for_an_incident_that_is_not_a_breach) :-
    obligation_of(incident_not_a_personal_data_breach, not_a_personal_data_breach),
    reporting_of(incident_not_a_personal_data_breach, not_a_personal_data_breach).
test(contradictory_risk_judgements_are_refused) :-
    verdict_of(contradictory_risk_judgements, Verdict, []),
    Verdict == input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])]).
test(contradictory_reasons_are_refused) :-
    verdict_of(contradictory_reasons_for_delay, Verdict, []),
    Verdict == input_problems([contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])]).
test(both_obligation_queries_refuse_alike) :-
    obligation_of(contradictory_risk_judgements, Problems),
    reporting_of(contradictory_risk_judgements, Problems),
    Problems == input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])]).
test(an_unbound_key_is_reported_as_given) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(Key, anything)], Problems),
    Problems == [unknown_key(Key)].
test(a_well_formed_fixture_has_no_problem) :-
    gdpr_arts33_34_breach_notification_profile_for(controller_public_communication_example, Profile),
    gdpr_arts33_34_breach_notification_input_problems(Profile, []).
test(a_negative_hours_elapsed_is_wrong_type) :-
    breach_notification_verdict([], -1, input_problems([wrong_type(hours_elapsed)]), []).
test(a_repeated_key_gives_the_duplicate_key_problem) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(party_role, controller), attribute(party_role, processor)], Problems),
    Problems == [duplicate_key(party_role)].
test(a_repeated_key_refuses_the_obligation) :-
    notification_obligation([attribute(party_role, controller), attribute(party_role, controller)], Obligation),
    Obligation == input_problems([duplicate_key(party_role)]).
test(the_provenance_term_holds_a_clause_and_citations) :-
    Term = provenance(article_33_1_risk_assessment, [cite(eu_reg_2016_679_art_33_1)]),
    Term = provenance(Clause, [cite(CitationKey)]),
    Clause == article_33_1_risk_assessment,
    CitationKey == eu_reg_2016_679_art_33_1.
test(the_provenance_term_is_two_place) :-
    Term = provenance(deciding_clause, [cite(eu_reg_1971_1182_art_3_2_a)]),
    functor(Term, provenance, 2).
test(a_defaulted_controller_list_shows_the_default) :-
    obligation_of(controller_with_defaulted_authority, Obligation),
    Obligation == [notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), no_communication_required(cite(eu_reg_2016_679_art_34_1)), inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])].
test(a_present_no_decision_is_not_shown) :-
    obligation_of(controller_public_communication_example, Obligation),
    Obligation == [notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), public_communication_or_similar_measure(cite(eu_reg_2016_679_art_34_3_c))].
test(a_processor_notifies_the_controller) :-
    obligation_of(processor_notifies_controller, [notify_controller(cite(eu_reg_2016_679_art_33_2))]),
    reporting_of(processor_notifies_controller, [notify_controller(cite(eu_reg_2016_679_art_33_2))]).
test(an_absent_party_role_is_asked_for) :-
    obligation_of(party_role_missing_near_miss, Obligation),
    Obligation == indeterminate([party_role]).
test(a_required_communication_governs) :-
    obligation_of(authority_requires_communication, Obligation),
    Obligation == [notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), communicate_to_data_subject(cite(eu_reg_2016_679_art_34_4))].
test(a_required_communication_governs_over_an_unlikely_risk) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true), attribute(supervisory_authority_decision_on_communication, required_communication)], Obligation),
    Obligation == [no_notification_required(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), communicate_to_data_subject(cite(eu_reg_2016_679_art_34_4))].
test(the_reporting_part_is_the_start_of_the_duty_list) :-
    obligation_of(controller_with_defaulted_authority, [Article33Term, Documentation|_]),
    reporting_of(controller_with_defaulted_authority, Reporting),
    Reporting == [Article33Term, Documentation].
test(the_reporting_part_for_a_required_communication) :-
    reporting_of(authority_requires_communication, Reporting),
    Reporting == [notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5))].
test(an_unsure_breach_key_of_a_processor_refers_without_the_default) :-
    notification_obligation([attribute(party_role, processor), attribute(personal_data_breach_occurred, unsure)], Obligation),
    Obligation == needs_legal_review(open_textured(personal_data_breach_occurred, cite(eu_reg_2016_679_art_4_12)), [inputs_relied_on([personal_data_breach_occurred - unsure])]).
test(an_unsure_breach_key_of_a_controller_carries_the_default_pair) :-
    notification_obligation([attribute(party_role, controller), attribute(personal_data_breach_occurred, unsure), attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, false)], Obligation),
    Obligation == needs_legal_review(open_textured(personal_data_breach_occurred, cite(eu_reg_2016_679_art_4_12)), [inputs_relied_on([personal_data_breach_occurred - unsure, supervisory_authority_decision_on_communication - no_decision])]).
test(an_unsure_risk_in_the_reporting_part_carries_no_default_pair) :-
    reporting_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, unsure)], Obligation),
    Obligation == needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]).
test(the_deadline_crosses_a_month_end) :-
    authority_notification_deadline(date(2025, 10, 31), Deadline, 72),
    Deadline == date(2025, 11, 3).
test(the_deadline_lands_on_a_leap_day) :-
    authority_notification_deadline(date(2032, 2, 26), Deadline, 72),
    Deadline == date(2032, 2, 29).
test(the_deadline_crosses_a_leap_day) :-
    authority_notification_deadline(date(2032, 2, 27), Deadline, 72),
    Deadline == date(2032, 3, 1).
test(the_last_computable_awareness_day_is_accepted) :-
    authority_notification_deadline(date(9999, 12, 28), Deadline, 72),
    Deadline == date(9999, 12, 31).
test(the_first_refused_awareness_day) :-
    authority_notification_deadline(date(9999, 12, 29), input_problems([wrong_type(awareness_date)]), 72).
test(the_deadline_has_exactly_one_solution) :-
    findall(Deadline - Hours, authority_notification_deadline(date(2025, 10, 31), Deadline, Hours), Answers),
    length(Answers, 1).
test(the_book_end_at_hour_ten) :-
    authority_notification_period_end(date(2025, 10, 31), 10, PeriodEnd),
    PeriodEnd == period_end(date(2025, 11, 3), 11).
test(the_book_end_at_hour_twenty_three_crosses_a_year_end) :-
    authority_notification_period_end(date(2025, 12, 30), 23, PeriodEnd),
    PeriodEnd == period_end(date(2026, 1, 2), 24).
test(an_hour_of_twenty_four_is_wrong_type) :-
    authority_notification_period_end(date(2025, 12, 30), 24, input_problems([wrong_type(awareness_hour)])).
test(the_book_end_refuses_the_last_days_of_9999) :-
    authority_notification_period_end(date(9999, 12, 31), 5, input_problems([wrong_type(awareness_date)])).
test(the_other_reading_ends_one_hour_earlier) :-
    notification_period_end_other_reading(date(2025, 10, 31), 10, Reading, PeriodEnd),
    Reading == drafters_reading(start_of_hour),
    PeriodEnd == period_end(date(2025, 11, 3), 10).
test(the_other_reading_for_hour_zero) :-
    notification_period_end_other_reading(date(2025, 10, 31), 0, drafters_reading(start_of_hour), PeriodEnd),
    PeriodEnd == period_end(date(2025, 11, 2), 24).
test(the_other_reading_refuses_the_last_days_of_9999) :-
    notification_period_end_other_reading(date(9999, 12, 30), 0, drafters_reading(start_of_hour), input_problems([wrong_type(awareness_date)])).
test(a_send_in_the_boundary_hour) :-
    notification_timing(date(2026, 1, 10), 10, date(2026, 1, 13), 10, timing_position(within_period, after_period_on_other_reading)).
test(a_send_one_hour_after_the_boundary_hour) :-
    notification_timing(date(2026, 1, 10), 10, date(2026, 1, 13), 11, timing_position(after_period, same_on_other_reading)).
test(a_send_one_hour_before_the_boundary_hour) :-
    notification_timing(date(2026, 1, 10), 10, date(2026, 1, 13), 9, timing_position(within_period, same_on_other_reading)).
test(the_boundary_hour_for_awareness_at_hour_zero) :-
    notification_timing(date(2026, 1, 10), 0, date(2026, 1, 13), 0, timing_position(within_period, after_period_on_other_reading)).
test(the_next_hour_for_awareness_at_hour_twenty_three) :-
    notification_timing(date(2026, 1, 10), 23, date(2026, 1, 14), 0, timing_position(after_period, same_on_other_reading)).
test(a_send_in_the_hour_of_awareness_is_within) :-
    notification_timing(date(2026, 1, 10), 10, date(2026, 1, 10), 10, timing_position(within_period, same_on_other_reading)).
test(a_send_an_hour_before_the_awareness_is_contradictory) :-
    notification_timing(date(2026, 1, 10), 10, date(2026, 1, 10), 9, input_problems([contradictory_inputs([awareness_hour, sent_hour])])).
test(a_send_on_an_earlier_day_is_contradictory) :-
    notification_timing(date(2026, 1, 10), 10, date(2026, 1, 9), 23, input_problems([contradictory_inputs([awareness_date, sent_date])])).
test(a_send_on_the_last_day_of_9999_is_accepted) :-
    notification_timing(date(9999, 12, 28), 10, date(9999, 12, 31), 10, timing_position(within_period, after_period_on_other_reading)).
test(a_send_date_that_is_not_a_real_day_is_wrong_type) :-
    notification_timing(date(2026, 1, 10), 10, date(2026, 2, 30), 10, input_problems([wrong_type(sent_date)])).
test(an_awareness_on_the_last_day_of_9999_is_refused_by_the_timing) :-
    notification_timing(date(9999, 12, 31), 10, date(9999, 12, 31), 10, input_problems([wrong_type(awareness_date)])).
test(every_argument_at_fault_is_named_in_order) :-
    notification_timing(awareness, 24, sending, -1, Result),
    Result == input_problems([wrong_type(awareness_date), wrong_type(awareness_hour), wrong_type(sent_date), wrong_type(sent_hour)]).
test(the_timing_has_exactly_one_solution) :-
    findall(Result, notification_timing(date(2026, 1, 10), 10, date(2026, 1, 13), 10, Result), Results),
    length(Results, 1).
test(a_complete_notification_meets_every_requirement) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true)], all_requirements_met).
test(a_missing_nature_may_follow_in_phases) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, true)], information_to_follow_in_phases([nature_of_breach])).
test(a_missing_nature_without_phases_fails_the_requirement) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, false)], requirements_not_met([nature_of_breach])).
test(a_complete_communication_meets_every_requirement) :-
    data_subject_communication_check([attribute(communication_made_without_undue_delay, true), attribute(communication_describes_nature_in_clear_and_plain_language, true), attribute(communication_gives_contact_point, true), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, true)], all_requirements_met).
test(a_late_communication_fails_its_requirement) :-
    data_subject_communication_check([attribute(communication_made_without_undue_delay, false), attribute(communication_describes_nature_in_clear_and_plain_language, true), attribute(communication_gives_contact_point, true), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, true)], requirements_not_met([without_undue_delay])).
test(the_content_checks_give_the_atom_for_a_non_breach) :-
    authority_notification_content_check([attribute(personal_data_breach_occurred, false)], not_a_personal_data_breach),
    data_subject_communication_check([attribute(personal_data_breach_occurred, false)], not_a_personal_data_breach).
test(the_facade_decision_matches_the_verdict) :-
    gdpr_arts33_34_breach_notification_profile_for(timely_notification_without_undue_delay, Profile),
    decide_breach_notification_verdict(case(Profile, 72), breach_notification_verdict_verdict(eligible, [cite(eu_reg_2016_679_art_33_1)])),
    breach_notification_verdict(Profile, 72, eligible, [cite(eu_reg_2016_679_art_33_1)]).
test(the_status_projection) :-
    unlikely_risk_profile(Profile),
    breach_notification_verdict_status(case(Profile, 500), ineligible).
test(the_status_values_hold_the_final_atoms) :-
    breach_notification_verdict_status_values(Values),
    member(eligible, Values),
    member(ineligible, Values),
    member(not_a_personal_data_breach, Values).
test(the_checklist_of_an_eligible_case) :-
    gdpr_arts33_34_breach_notification_profile_for(timely_notification_without_undue_delay, Profile),
    breach_notification_verdict_decision_resolvable(case(Profile, 72)),
    breach_notification_verdict_checklist(case(Profile, 72), [item(article_33_1_notification, met, [cite(eu_reg_2016_679_art_33_1)])]).
test(the_checklist_of_an_ineligible_case) :-
    unlikely_risk_profile(Profile),
    breach_notification_verdict_checklist(case(Profile, 500), [item(article_33_1_notification, unmet(no_notification_duty), [cite(eu_reg_2016_679_art_33_1)])]).
test(the_checklist_of_an_indeterminate_case) :-
    gdpr_arts33_34_breach_notification_profile_for(one_hour_past_the_period_without_reasons_key, Profile),
    breach_notification_verdict_checklist(case(Profile, 73), [item(article_33_1_notification, unknown([notification_accompanied_by_reasons_for_delay]), [])]).
test(what_if_one_more_hour) :-
    gdpr_arts33_34_breach_notification_profile_for(timely_notification_without_undue_delay, Profile),
    gdpr_arts33_34_breach_notification_what_if(case(Profile, 72), hours_elapsed, 73, Status),
    Status == indeterminate([notification_accompanied_by_reasons_for_delay]).
test(what_if_the_incident_is_not_a_breach) :-
    gdpr_arts33_34_breach_notification_profile_for(incident_confirmed_personal_data_breach_near_miss, Profile),
    gdpr_arts33_34_breach_notification_what_if(case(Profile, 10), personal_data_breach_occurred, false, not_a_personal_data_breach).

test(a_notification_at_72_hours_is_not_ineligible, fail) :-
    verdict_of(timely_notification_without_undue_delay, ineligible, _).
test(a_notification_at_73_hours_is_not_eligible_on_the_same_facts, fail) :-
    verdict_of(one_hour_past_the_period_without_reasons_key, eligible, _).
test(a_late_notification_is_never_ineligible_on_lateness, fail) :-
    verdict_of(late_notification_without_reasons, ineligible, _).
test(the_near_miss_of_the_unlikely_risk_is_not_ineligible, fail) :-
    verdict_of(breach_not_unlikely_to_result_in_risk_near_miss, ineligible, _).
test(a_confirmed_breach_is_not_the_atom, fail) :-
    verdict_of(incident_confirmed_personal_data_breach_near_miss, not_a_personal_data_breach, _).
test(a_single_key_is_not_a_duplicate, fail) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(party_role, controller)], [duplicate_key(_)]).
test(an_absent_party_role_gives_no_processor_list, fail) :-
    obligation_of(party_role_missing_near_miss, [notify_controller(_)]).

cp_test_names([every_subject_is_registered_once, every_subject_has_exactly_one_verdict, every_subject_has_exactly_one_obligation, every_subject_has_exactly_one_reporting_obligation, a_notification_at_72_hours_without_undue_delay_is_eligible, a_notification_at_73_hours_asks_for_the_reasons, an_unduly_delayed_notification_within_the_period, an_unsure_undue_delay_refers_with_the_timing_context, a_late_notification_with_justified_reasons_is_eligible, a_late_notification_without_reasons_fails_the_requirement, a_late_notification_with_unjustified_reasons_is_referred, a_breach_unlikely_to_result_in_risk_is_ineligible, a_breach_not_unlikely_to_result_in_risk_is_not_ineligible, a_missing_risk_judgement_is_asked_for, an_unsure_risk_judgement_is_referred, an_incident_that_is_not_a_breach_gives_the_atom, a_confirmed_breach_is_judged_as_before, an_unsure_breach_key_is_referred, no_obligation_for_an_incident_that_is_not_a_breach, contradictory_risk_judgements_are_refused, contradictory_reasons_are_refused, both_obligation_queries_refuse_alike, an_unbound_key_is_reported_as_given, a_well_formed_fixture_has_no_problem, a_negative_hours_elapsed_is_wrong_type, a_repeated_key_gives_the_duplicate_key_problem, a_repeated_key_refuses_the_obligation, the_provenance_term_holds_a_clause_and_citations, the_provenance_term_is_two_place, a_defaulted_controller_list_shows_the_default, a_present_no_decision_is_not_shown, a_processor_notifies_the_controller, an_absent_party_role_is_asked_for, a_required_communication_governs, a_required_communication_governs_over_an_unlikely_risk, the_reporting_part_is_the_start_of_the_duty_list, the_reporting_part_for_a_required_communication, an_unsure_breach_key_of_a_processor_refers_without_the_default, an_unsure_breach_key_of_a_controller_carries_the_default_pair, an_unsure_risk_in_the_reporting_part_carries_no_default_pair, the_deadline_crosses_a_month_end, the_deadline_lands_on_a_leap_day, the_deadline_crosses_a_leap_day, the_last_computable_awareness_day_is_accepted, the_first_refused_awareness_day, the_deadline_has_exactly_one_solution, the_book_end_at_hour_ten, the_book_end_at_hour_twenty_three_crosses_a_year_end, an_hour_of_twenty_four_is_wrong_type, the_book_end_refuses_the_last_days_of_9999, the_other_reading_ends_one_hour_earlier, the_other_reading_for_hour_zero, the_other_reading_refuses_the_last_days_of_9999, a_send_in_the_boundary_hour, a_send_one_hour_after_the_boundary_hour, a_send_one_hour_before_the_boundary_hour, the_boundary_hour_for_awareness_at_hour_zero, the_next_hour_for_awareness_at_hour_twenty_three, a_send_in_the_hour_of_awareness_is_within, a_send_an_hour_before_the_awareness_is_contradictory, a_send_on_an_earlier_day_is_contradictory, a_send_on_the_last_day_of_9999_is_accepted, a_send_date_that_is_not_a_real_day_is_wrong_type, an_awareness_on_the_last_day_of_9999_is_refused_by_the_timing, every_argument_at_fault_is_named_in_order, the_timing_has_exactly_one_solution, a_complete_notification_meets_every_requirement, a_missing_nature_may_follow_in_phases, a_missing_nature_without_phases_fails_the_requirement, a_complete_communication_meets_every_requirement, a_late_communication_fails_its_requirement, the_content_checks_give_the_atom_for_a_non_breach, the_facade_decision_matches_the_verdict, the_status_projection, the_status_values_hold_the_final_atoms, the_checklist_of_an_eligible_case, the_checklist_of_an_ineligible_case, the_checklist_of_an_indeterminate_case, what_if_one_more_hour, what_if_the_incident_is_not_a_breach]).
cp_test_fail_names([a_notification_at_72_hours_is_not_ineligible, a_notification_at_73_hours_is_not_eligible_on_the_same_facts, a_late_notification_is_never_ineligible_on_lateness, the_near_miss_of_the_unlikely_risk_is_not_ineligible, a_confirmed_breach_is_not_the_atom, a_single_key_is_not_a_duplicate, an_absent_party_role_gives_no_processor_list]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
