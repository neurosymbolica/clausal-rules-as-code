% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [breach_notification_verdict_status/2, breach_notification_verdict_status_values/1, notification_obligation/2, authority_notification_content_check/2, data_subject_communication_check/2, authority_notification_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_fixtures, [je_data_protection_law_2018_art_20_breach_notification_profile_for/2]).

status_of(Subject, Status) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(Subject, Request),
    breach_notification_verdict_status(Request, Status).

test(the_status_table_names_the_final_atoms) :-
    breach_notification_verdict_status_values(StatusValues),
    StatusValues == [eligible, ineligible, not_a_personal_data_breach].
test(seventy_two_hours_is_within_the_period) :-
    status_of(within_period_at_72_hours, eligible).
test(seventy_three_hours_without_reasons_is_not_met) :-
    status_of(after_period_at_73_hours, notification_requirement_not_met(reasons_for_delay)).
test(undue_delay_inside_the_period_is_not_met) :-
    status_of(within_period_with_undue_delay, notification_requirement_not_met(without_undue_delay)).
test(justified_reasons_make_a_late_notification_eligible) :-
    status_of(late_with_justified_reasons, eligible).
test(unjustified_reasons_refer) :-
    status_of(late_with_unjustified_reasons, needs_legal_review(open_textured(delay_justified_by_reasons, cite(je_dp_law_2018_art_20_p_2)), _)).
test(a_notification_not_in_writing_is_not_met) :-
    status_of(not_in_writing, notification_requirement_not_met(in_writing)).
test(a_breach_unlikely_to_result_in_risk_is_ineligible) :-
    status_of(unlikely_to_result_in_risk, ineligible).
test(a_missing_risk_judgement_is_asked_for) :-
    status_of(risk_judgement_missing, indeterminate([breach_unlikely_to_result_in_risk])).
test(an_unsure_risk_judgement_refers) :-
    status_of(risk_judgement_unsure, needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)), _)).
test(a_false_breach_key_is_not_a_personal_data_breach) :-
    status_of(not_a_personal_data_breach, not_a_personal_data_breach).
test(a_true_breach_key_leaves_the_answer_as_before) :-
    status_of(personal_data_breach_confirmed, eligible).
test(an_unsure_breach_key_refers) :-
    status_of(personal_data_breach_unsure, needs_legal_review(open_textured(personal_data_breach_occurred, _), _)).
test(an_ill_typed_party_role_is_refused) :-
    status_of(ill_typed_party_role, input_problems([wrong_type(party_role)])).
test(a_well_typed_party_role_is_answered) :-
    status_of(well_typed_party_role, ineligible).
test(a_contradictory_pair_is_refused) :-
    status_of(contradictory_risk_judgements, input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])])).
test(a_negative_hour_count_is_refused) :-
    status_of(negative_hours_elapsed, input_problems([wrong_type(hours_elapsed)])).
test(the_processor_notifies_the_controller) :-
    notification_obligation([attribute(party_role, processor), attribute(breach_unlikely_to_result_in_risk, false)], [notify_controller(cite(je_dp_law_2018_art_22_p_1_g))]).
test(the_controller_notifies_the_authority) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, required_communication)], [notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_8))]).
test(a_high_risk_without_exemption_owes_the_communication) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, true), attribute(proportionate_protection_measures_applied_to_affected_data, false), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, false), attribute(communication_would_involve_disproportionate_effort, false)], [_, _, communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_6))]).
test(protection_measures_remove_the_communication) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, true), attribute(proportionate_protection_measures_applied_to_affected_data, true)], [_, _, no_communication_required(cite(je_dp_law_2018_art_20_p_7))]).
test(no_high_risk_gives_the_article_20_6_ground) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, false), attribute(proportionate_protection_measures_applied_to_affected_data, true)], [_, _, no_communication_required(cite(je_dp_law_2018_art_20_p_6))]).
test(an_absent_authority_decision_is_asked_for) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true)], indeterminate([supervisory_authority_decision_on_communication])).
test(missing_items_may_follow_in_phases) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, true)], information_to_follow_in_phases([nature_of_breach])).
test(missing_items_without_phases_are_not_met) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, false)], requirements_not_met([nature_of_breach])).
test(categories_not_possible_are_not_missing) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_categories_and_approximate_numbers, false), attribute(categories_and_approximate_numbers_possible, false), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true)], all_requirements_met).
test(categories_possible_but_not_given_are_missing) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_categories_and_approximate_numbers, false), attribute(categories_and_approximate_numbers_possible, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, false)], requirements_not_met([categories_and_approximate_numbers])).
test(a_complete_communication_is_met) :-
    data_subject_communication_check([attribute(communication_made_without_undue_delay, true), attribute(communication_describes_nature_in_clear_and_plain_language, true), attribute(communication_gives_contact_point, true), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, true)], all_requirements_met).
test(a_communication_without_contact_point_is_not_met) :-
    data_subject_communication_check([attribute(communication_made_without_undue_delay, true), attribute(communication_describes_nature_in_clear_and_plain_language, true), attribute(communication_gives_contact_point, false), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, true)], requirements_not_met([contact_point])).
test(the_own_end_is_the_end_of_the_hour) :-
    authority_notification_period_end(date(2025, 12, 1), 10, period_end(date(2025, 12, 4), 11)).
test(the_other_reading_is_the_start_of_the_hour) :-
    notification_period_end_other_reading(date(2025, 12, 1), 10, drafters_reading(start_of_hour), period_end(date(2025, 12, 4), 10)).
test(the_other_reading_of_hour_zero_is_hour_twenty_four_of_the_day_before) :-
    notification_period_end_other_reading(date(2025, 12, 1), 0, drafters_reading(start_of_hour), period_end(date(2025, 12, 3), 24)).

test(seventy_three_hours_is_not_eligible_on_the_same_profile, fail) :-
    status_of(after_period_at_73_hours, eligible).
test(undue_delay_inside_the_period_is_not_ineligible, fail) :-
    status_of(within_period_with_undue_delay, ineligible).
test(undue_delay_inside_the_period_is_not_eligible, fail) :-
    status_of(within_period_with_undue_delay, eligible).
test(unjustified_reasons_are_never_ineligible, fail) :-
    status_of(late_with_unjustified_reasons, ineligible).
test(a_notification_not_in_writing_is_not_eligible, fail) :-
    status_of(not_in_writing, eligible).
test(a_breach_unlikely_to_result_in_risk_is_not_met_on_form_alone, fail) :-
    status_of(unlikely_to_result_in_risk, notification_requirement_not_met(in_writing)).
test(an_unsure_risk_judgement_is_not_eligible, fail) :-
    status_of(risk_judgement_unsure, eligible).
test(a_true_breach_key_is_not_the_breach_atom, fail) :-
    status_of(personal_data_breach_confirmed, not_a_personal_data_breach).
test(an_unsure_breach_key_is_not_eligible, fail) :-
    status_of(personal_data_breach_unsure, eligible).
test(an_ill_typed_party_role_is_not_answered, fail) :-
    status_of(ill_typed_party_role, ineligible).
test(a_contradictory_pair_is_not_answered_by_the_first_key, fail) :-
    status_of(contradictory_risk_judgements, ineligible).
test(a_negative_hour_count_is_not_answered, fail) :-
    status_of(negative_hours_elapsed, ineligible).
test(the_controller_does_not_notify_the_controller, fail) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, required_communication)], [notify_controller(_)]).
test(protection_measures_do_not_owe_the_communication, fail) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, true), attribute(proportionate_protection_measures_applied_to_affected_data, true)], [_, _, communicate_to_data_subject(_)]).
test(no_high_risk_is_not_the_article_20_7_ground, fail) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, false), attribute(proportionate_protection_measures_applied_to_affected_data, true)], [_, _, no_communication_required(cite(je_dp_law_2018_art_20_p_7))]).
test(an_absent_authority_decision_is_not_read_as_no_decision, fail) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true)], [_, _, _]).
test(missing_items_without_phases_do_not_follow_in_phases, fail) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, false)], information_to_follow_in_phases(_)).
test(a_communication_without_contact_point_is_not_all_met, fail) :-
    data_subject_communication_check([attribute(communication_made_without_undue_delay, true), attribute(communication_describes_nature_in_clear_and_plain_language, true), attribute(communication_gives_contact_point, false), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, true)], all_requirements_met).
test(the_own_end_is_not_the_start_of_the_hour, fail) :-
    authority_notification_period_end(date(2025, 12, 1), 10, period_end(date(2025, 12, 4), 10)).
test(the_other_reading_is_not_the_end_of_the_hour, fail) :-
    notification_period_end_other_reading(date(2025, 12, 1), 10, _, period_end(date(2025, 12, 4), 11)).
test(the_other_reading_of_hour_zero_is_never_hour_zero, fail) :-
    notification_period_end_other_reading(date(2025, 12, 1), 0, _, period_end(date(2025, 12, 4), 0)).

cp_test_names([the_status_table_names_the_final_atoms, seventy_two_hours_is_within_the_period, seventy_three_hours_without_reasons_is_not_met, undue_delay_inside_the_period_is_not_met, justified_reasons_make_a_late_notification_eligible, unjustified_reasons_refer, a_notification_not_in_writing_is_not_met, a_breach_unlikely_to_result_in_risk_is_ineligible, a_missing_risk_judgement_is_asked_for, an_unsure_risk_judgement_refers, a_false_breach_key_is_not_a_personal_data_breach, a_true_breach_key_leaves_the_answer_as_before, an_unsure_breach_key_refers, an_ill_typed_party_role_is_refused, a_well_typed_party_role_is_answered, a_contradictory_pair_is_refused, a_negative_hour_count_is_refused, the_processor_notifies_the_controller, the_controller_notifies_the_authority, a_high_risk_without_exemption_owes_the_communication, protection_measures_remove_the_communication, no_high_risk_gives_the_article_20_6_ground, an_absent_authority_decision_is_asked_for, missing_items_may_follow_in_phases, missing_items_without_phases_are_not_met, categories_not_possible_are_not_missing, categories_possible_but_not_given_are_missing, a_complete_communication_is_met, a_communication_without_contact_point_is_not_met, the_own_end_is_the_end_of_the_hour, the_other_reading_is_the_start_of_the_hour, the_other_reading_of_hour_zero_is_hour_twenty_four_of_the_day_before]).
cp_test_fail_names([seventy_three_hours_is_not_eligible_on_the_same_profile, undue_delay_inside_the_period_is_not_ineligible, undue_delay_inside_the_period_is_not_eligible, unjustified_reasons_are_never_ineligible, a_notification_not_in_writing_is_not_eligible, a_breach_unlikely_to_result_in_risk_is_not_met_on_form_alone, an_unsure_risk_judgement_is_not_eligible, a_true_breach_key_is_not_the_breach_atom, an_unsure_breach_key_is_not_eligible, an_ill_typed_party_role_is_not_answered, a_contradictory_pair_is_not_answered_by_the_first_key, a_negative_hour_count_is_not_answered, the_controller_does_not_notify_the_controller, protection_measures_do_not_owe_the_communication, no_high_risk_is_not_the_article_20_7_ground, an_absent_authority_decision_is_not_read_as_no_decision, missing_items_without_phases_do_not_follow_in_phases, a_communication_without_contact_point_is_not_all_met, the_own_end_is_not_the_start_of_the_hour, the_other_reading_is_not_the_end_of_the_hour, the_other_reading_of_hour_zero_is_never_hour_zero]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
