% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_duaa_complaints_to_controllers_fixtures, [uk_duaa_complaints_to_controllers_subject/1, uk_duaa_complaints_to_controllers_profile_for/2, uk_duaa_complaints_to_controllers_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_uk_duaa_complaints_to_controllers, [decide_uk_duaa_complaints_to_controllers/2]).

uk_duaa_complaints_to_controllers_subject(facilitation_controller_taking_steps).
uk_duaa_complaints_to_controllers_subject(facilitation_controller_not_taking_steps).
uk_duaa_complaints_to_controllers_subject(facilitation_person_not_a_controller).
uk_duaa_complaints_to_controllers_subject(facilitation_steps_unsure).
uk_duaa_complaints_to_controllers_subject(facilitation_controller_unstated).
uk_duaa_complaints_to_controllers_subject(facilitation_duplicate_controller_key).
uk_duaa_complaints_to_controllers_subject(acknowledgement_on_last_day).
uk_duaa_complaints_to_controllers_subject(acknowledgement_day_after_last_day).
uk_duaa_complaints_to_controllers_subject(acknowledgement_pending_on_last_day).
uk_duaa_complaints_to_controllers_subject(acknowledgement_pending_day_after_last_day).
uk_duaa_complaints_to_controllers_subject(acknowledgement_received_day_before_commencement).
uk_duaa_complaints_to_controllers_subject(acknowledgement_received_on_commencement_day_complaint_unstated).
uk_duaa_complaints_to_controllers_subject(acknowledgement_not_a_complaint).
uk_duaa_complaints_to_controllers_subject(acknowledgement_year_end_on_last_day).
uk_duaa_complaints_to_controllers_subject(acknowledgement_year_end_day_after_last_day).
uk_duaa_complaints_to_controllers_subject(acknowledgement_leap_february_on_last_day).
uk_duaa_complaints_to_controllers_subject(acknowledgement_leap_february_day_after_last_day).
uk_duaa_complaints_to_controllers_subject(acknowledgement_common_february_on_last_day).
uk_duaa_complaints_to_controllers_subject(acknowledgement_common_february_day_after_last_day).
uk_duaa_complaints_to_controllers_subject(acknowledgement_last_year_of_range_pending).
uk_duaa_complaints_to_controllers_subject(acknowledgement_earlier_than_receipt).
uk_duaa_complaints_to_controllers_subject(acknowledgement_same_day_as_receipt).
uk_duaa_complaints_to_controllers_subject(assessment_earlier_than_receipt).
uk_duaa_complaints_to_controllers_subject(assessment_same_day_as_receipt).
uk_duaa_complaints_to_controllers_subject(acknowledgement_later_than_assessment).
uk_duaa_complaints_to_controllers_subject(acknowledgement_same_day_as_assessment).
uk_duaa_complaints_to_controllers_subject(receipt_on_a_missing_leap_day).
uk_duaa_complaints_to_controllers_subject(receipt_on_a_real_leap_day).
uk_duaa_complaints_to_controllers_subject(response_all_parts_met).
uk_duaa_complaints_to_controllers_subject(response_progress_not_given).
uk_duaa_complaints_to_controllers_subject(response_every_part_failed).
uk_duaa_complaints_to_controllers_subject(response_received_day_before_commencement).
uk_duaa_complaints_to_controllers_subject(response_not_a_complaint).
uk_duaa_complaints_to_controllers_subject(response_complaint_unstated).
uk_duaa_complaints_to_controllers_subject(response_progress_unstated_behind_unsure).
uk_duaa_complaints_to_controllers_subject(response_progress_unsure).
uk_duaa_complaints_to_controllers_subject(outcome_informed).
uk_duaa_complaints_to_controllers_subject(outcome_not_informed).
uk_duaa_complaints_to_controllers_subject(outcome_unsure).
uk_duaa_complaints_to_controllers_subject(outcome_unstated).
uk_duaa_complaints_to_controllers_subject(outcome_received_day_before_commencement).
uk_duaa_complaints_to_controllers_subject(outcome_not_a_complaint).

uk_duaa_complaints_to_controllers_profile_for(facilitation_controller_taking_steps, facilitation([attribute(is_a_controller, true), attribute(steps_taken_to_facilitate_complaints, true)])).
uk_duaa_complaints_to_controllers_profile_for(facilitation_controller_not_taking_steps, facilitation([attribute(is_a_controller, true), attribute(steps_taken_to_facilitate_complaints, false)])).
uk_duaa_complaints_to_controllers_profile_for(facilitation_person_not_a_controller, facilitation([attribute(is_a_controller, false), attribute(steps_taken_to_facilitate_complaints, true)])).
uk_duaa_complaints_to_controllers_profile_for(facilitation_steps_unsure, facilitation([attribute(is_a_controller, true), attribute(steps_taken_to_facilitate_complaints, unsure)])).
uk_duaa_complaints_to_controllers_profile_for(facilitation_controller_unstated, facilitation([attribute(steps_taken_to_facilitate_complaints, true)])).
uk_duaa_complaints_to_controllers_profile_for(facilitation_duplicate_controller_key, facilitation([attribute(is_a_controller, true), attribute(is_a_controller, true)])).
uk_duaa_complaints_to_controllers_profile_for(acknowledgement_on_last_day, acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2026, 6, 19), date(2026, 7, 18), date(2026, 7, 20))).
uk_duaa_complaints_to_controllers_profile_for(acknowledgement_day_after_last_day, acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2026, 6, 19), date(2026, 7, 19), date(2026, 7, 20))).
uk_duaa_complaints_to_controllers_profile_for(acknowledgement_pending_on_last_day, acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2026, 6, 19), not_acknowledged, date(2026, 7, 18))).
uk_duaa_complaints_to_controllers_profile_for(acknowledgement_pending_day_after_last_day, acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2026, 6, 19), not_acknowledged, date(2026, 7, 19))).
uk_duaa_complaints_to_controllers_profile_for(acknowledgement_received_day_before_commencement, acknowledgement([], date(2026, 6, 18), not_acknowledged, date(2026, 7, 1))).
uk_duaa_complaints_to_controllers_profile_for(acknowledgement_received_on_commencement_day_complaint_unstated, acknowledgement([], date(2026, 6, 19), not_acknowledged, date(2026, 7, 1))).
uk_duaa_complaints_to_controllers_profile_for(acknowledgement_not_a_complaint, acknowledgement([attribute(complaint_received_under_section_164a, false)], date(2026, 7, 1), not_acknowledged, date(2026, 7, 2))).
uk_duaa_complaints_to_controllers_profile_for(acknowledgement_year_end_on_last_day, acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2026, 12, 15), date(2027, 1, 13), date(2027, 1, 20))).
uk_duaa_complaints_to_controllers_profile_for(acknowledgement_year_end_day_after_last_day, acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2026, 12, 15), date(2027, 1, 14), date(2027, 1, 20))).
uk_duaa_complaints_to_controllers_profile_for(acknowledgement_leap_february_on_last_day, acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2028, 2, 10), date(2028, 3, 10), date(2028, 3, 20))).
uk_duaa_complaints_to_controllers_profile_for(acknowledgement_leap_february_day_after_last_day, acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2028, 2, 10), date(2028, 3, 11), date(2028, 3, 20))).
uk_duaa_complaints_to_controllers_profile_for(acknowledgement_common_february_on_last_day, acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2027, 2, 10), date(2027, 3, 11), date(2027, 3, 20))).
uk_duaa_complaints_to_controllers_profile_for(acknowledgement_common_february_day_after_last_day, acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2027, 2, 10), date(2027, 3, 12), date(2027, 3, 20))).
uk_duaa_complaints_to_controllers_profile_for(acknowledgement_last_year_of_range_pending, acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2199, 12, 31), not_acknowledged, date(2199, 12, 31))).
uk_duaa_complaints_to_controllers_profile_for(acknowledgement_earlier_than_receipt, acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2030, 5, 10), date(2030, 5, 9), date(2030, 5, 20))).
uk_duaa_complaints_to_controllers_profile_for(acknowledgement_same_day_as_receipt, acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2030, 5, 10), date(2030, 5, 10), date(2030, 5, 20))).
uk_duaa_complaints_to_controllers_profile_for(assessment_earlier_than_receipt, acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2030, 5, 10), not_acknowledged, date(2030, 5, 9))).
uk_duaa_complaints_to_controllers_profile_for(assessment_same_day_as_receipt, acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2030, 5, 10), not_acknowledged, date(2030, 5, 10))).
uk_duaa_complaints_to_controllers_profile_for(acknowledgement_later_than_assessment, acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2030, 5, 10), date(2030, 5, 21), date(2030, 5, 20))).
uk_duaa_complaints_to_controllers_profile_for(acknowledgement_same_day_as_assessment, acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2030, 5, 10), date(2030, 5, 20), date(2030, 5, 20))).
uk_duaa_complaints_to_controllers_profile_for(receipt_on_a_missing_leap_day, acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2027, 2, 29), not_acknowledged, date(2027, 3, 1))).
uk_duaa_complaints_to_controllers_profile_for(receipt_on_a_real_leap_day, acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2028, 2, 29), not_acknowledged, date(2028, 3, 1))).
uk_duaa_complaints_to_controllers_profile_for(response_all_parts_met, response_steps([attribute(complaint_received_under_section_164a, true), attribute(enquiries_made_to_extent_appropriate, true), attribute(complainant_informed_about_progress, true), attribute(appropriate_response_steps_taken_without_undue_delay, true)], date(2026, 6, 19))).
uk_duaa_complaints_to_controllers_profile_for(response_progress_not_given, response_steps([attribute(complaint_received_under_section_164a, true), attribute(enquiries_made_to_extent_appropriate, true), attribute(complainant_informed_about_progress, false), attribute(appropriate_response_steps_taken_without_undue_delay, true)], date(2026, 6, 19))).
uk_duaa_complaints_to_controllers_profile_for(response_every_part_failed, response_steps([attribute(complaint_received_under_section_164a, true), attribute(enquiries_made_to_extent_appropriate, false), attribute(complainant_informed_about_progress, false), attribute(appropriate_response_steps_taken_without_undue_delay, false)], date(2026, 6, 19))).
uk_duaa_complaints_to_controllers_profile_for(response_received_day_before_commencement, response_steps([attribute(complaint_received_under_section_164a, true), attribute(enquiries_made_to_extent_appropriate, true), attribute(complainant_informed_about_progress, true), attribute(appropriate_response_steps_taken_without_undue_delay, true)], date(2026, 6, 18))).
uk_duaa_complaints_to_controllers_profile_for(response_not_a_complaint, response_steps([attribute(complaint_received_under_section_164a, false), attribute(enquiries_made_to_extent_appropriate, true), attribute(complainant_informed_about_progress, true), attribute(appropriate_response_steps_taken_without_undue_delay, true)], date(2026, 6, 19))).
uk_duaa_complaints_to_controllers_profile_for(response_complaint_unstated, response_steps([attribute(enquiries_made_to_extent_appropriate, true), attribute(complainant_informed_about_progress, true), attribute(appropriate_response_steps_taken_without_undue_delay, true)], date(2026, 6, 19))).
uk_duaa_complaints_to_controllers_profile_for(response_progress_unstated_behind_unsure, response_steps([attribute(complaint_received_under_section_164a, true), attribute(enquiries_made_to_extent_appropriate, unsure)], date(2026, 7, 1))).
uk_duaa_complaints_to_controllers_profile_for(response_progress_unsure, response_steps([attribute(complaint_received_under_section_164a, true), attribute(enquiries_made_to_extent_appropriate, true), attribute(complainant_informed_about_progress, unsure), attribute(appropriate_response_steps_taken_without_undue_delay, unsure)], date(2026, 7, 1))).
uk_duaa_complaints_to_controllers_profile_for(outcome_informed, outcome_information([attribute(complaint_received_under_section_164a, true), attribute(complainant_informed_of_outcome_without_undue_delay, true)], date(2026, 6, 19))).
uk_duaa_complaints_to_controllers_profile_for(outcome_not_informed, outcome_information([attribute(complaint_received_under_section_164a, true), attribute(complainant_informed_of_outcome_without_undue_delay, false)], date(2026, 6, 19))).
uk_duaa_complaints_to_controllers_profile_for(outcome_unsure, outcome_information([attribute(complaint_received_under_section_164a, true), attribute(complainant_informed_of_outcome_without_undue_delay, unsure)], date(2026, 6, 19))).
uk_duaa_complaints_to_controllers_profile_for(outcome_unstated, outcome_information([attribute(complaint_received_under_section_164a, true)], date(2026, 6, 19))).
uk_duaa_complaints_to_controllers_profile_for(outcome_received_day_before_commencement, outcome_information([], date(2026, 6, 18))).
uk_duaa_complaints_to_controllers_profile_for(outcome_not_a_complaint, outcome_information([attribute(complaint_received_under_section_164a, false), attribute(complainant_informed_of_outcome_without_undue_delay, true)], date(2026, 6, 19))).

uk_duaa_complaints_to_controllers_assess(Subject, Result) :-
    uk_duaa_complaints_to_controllers_profile_for(Subject, Question),
    decide_uk_duaa_complaints_to_controllers(Question, Result).
