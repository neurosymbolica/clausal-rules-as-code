% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_content_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_content_dora_incident_report_content, [dora_incident_report_content_status/2, dora_incident_report_content_status_values/1, incident_field_requirement/5, incident_report_duties/4, joint_submission_status/3, recurring_incidents_status/3, secure_channel_status/3, reclassification_status/3, outsourcing_notification_status/3, aggregated_reporting_status/3, cyber_threat_notification_duties/3, cyber_threat_field_requirement/4, report_information_requirement/4, report_information_items/3]).
:- use_module(m__eu_dora_incident_report_content_fixtures, [dora_incident_report_content_profile_for/2]).

test(the_status_table_has_a_near_miss_atom) :-
    dora_incident_report_content_status_values(StatusValues),
    StatusValues = [_, _|_].
test(recurring_unsure_refers) :-
    dora_incident_report_content_profile_for(recurring_judgement_unsure, Profile),
    dora_incident_report_content_status(Profile, referred_to_lawyer).
test(recurring_settled_false_is_determined) :-
    dora_incident_report_content_profile_for(recurring_judgement_settled_false, Profile),
    dora_incident_report_content_status(Profile, obligations_determined).
test(cyber_threat_absent_is_missing) :-
    dora_incident_report_content_profile_for(cyber_threat_fact_missing, Profile),
    dora_incident_report_content_status(Profile, facts_missing).
test(joint_submission_may_combine) :-
    joint_submission_status([attribute(time_limits_met, true), attribute(regular_activities_recovered, true)], may_combine, [cite(eu_reg_2025_302_art_2)]).
test(joint_submission_missed_time_limit_may_not_combine) :-
    joint_submission_status([attribute(time_limits_met, false), attribute(regular_activities_recovered, true)], may_not_combine, [cite(eu_reg_2025_302_art_2)]).
test(recurring_aggregated_form) :-
    recurring_incidents_status([attribute(providing_information_on_non_major_recurring_incidents, true), attribute(recurring_incidents_cumulatively_meet_major_conditions, true)], provide_in_aggregated_form, [cite(eu_reg_2025_302_art_3)]).
test(recurring_not_providing_has_no_duty) :-
    recurring_incidents_status([attribute(providing_information_on_non_major_recurring_incidents, false), attribute(recurring_incidents_cumulatively_meet_major_conditions, true)], no_aggregation_duty, _).
test(secure_channel_able_uses_it) :-
    secure_channel_status([attribute(able_to_use_secure_electronic_channel, true)], use_secure_electronic_channel, [cite(eu_reg_2025_302_art_4_1)]).
test(secure_channel_unable_informs_otherwise) :-
    secure_channel_status([attribute(able_to_use_secure_electronic_channel, false), attribute(competent_authority_requires_resubmission, false)], inform_through_other_agreed_secure_means, _).
test(secure_channel_resubmits_when_required_and_able) :-
    secure_channel_status([attribute(able_to_use_secure_electronic_channel, false), attribute(competent_authority_requires_resubmission, true), attribute(now_able_to_use_secure_electronic_channel, true)], resubmit_through_secure_electronic_channel, _).
test(reclassification_notified) :-
    reclassification_status([attribute(incident_previously_reported_as_major, true), attribute(entity_concluded_criteria_never_fulfilled, true)], notify_reclassification([incident_field_1_1, incident_field_2_10]), _).
test(reclassification_without_conclusion_is_not_notified) :-
    reclassification_status([attribute(incident_previously_reported_as_major, true), attribute(entity_concluded_criteria_never_fulfilled, false)], no_reclassification_notification, _).
test(outsourcing_informed) :-
    outsourcing_notification_status([attribute(reporting_obligation_outsourced, true)], inform_of_outsourcing(_), [cite(eu_reg_2025_302_art_6_1), cite(eu_reg_2025_302_art_6_2)]).
test(outsourcing_ended_informed) :-
    outsourcing_notification_status([attribute(reporting_obligation_outsourced, false), attribute(outsourcing_ended, true)], inform_of_end_of_outsourcing, [cite(eu_reg_2025_302_art_6_3)]).
test(outsourcing_never_has_no_notice) :-
    outsourcing_notification_status([attribute(reporting_obligation_outsourced, false), attribute(outsourcing_ended, false)], no_outsourcing_notification, _).
test(aggregation_permitted) :-
    dora_incident_report_content_profile_for(aggregation_permitted, Profile),
    aggregated_reporting_status(Profile, may_aggregate, _).
test(aggregation_barred_by_excluded_type) :-
    dora_incident_report_content_profile_for(baseline_all_obligations_determined, Profile),
    aggregated_reporting_status(Profile, may_not_aggregate, _).
test(cyber_threat_notifier_has_duties) :-
    cyber_threat_notification_duties([attribute(notifying_significant_cyber_threat, true)], duties([use_annex_iii_template, follow_annex_iv_glossary, ensure_complete_and_accurate]), _).
test(cyber_threat_non_notifier_has_none) :-
    cyber_threat_notification_duties([attribute(notifying_significant_cyber_threat, false)], no_cyber_threat_template_duty, _).
test(cyber_threat_field_required_when_available) :-
    cyber_threat_field_requirement([attribute(second_contact_name_available, true)], cyber_threat_field_9, required, _).
test(cyber_threat_field_not_required_when_unavailable) :-
    cyber_threat_field_requirement([attribute(second_contact_name_available, false)], cyber_threat_field_9, not_required, _).
test(transactions_affected_requires_field_three_nine) :-
    incident_field_requirement([attribute(transactions_affected, true)], intermediate_report, incident_field_3_9, required, _).
test(no_transactions_does_not_require_field_three_nine) :-
    incident_field_requirement([attribute(transactions_affected, false)], intermediate_report, incident_field_3_9, not_required, _).
test(field_three_two_required_in_intermediate) :-
    incident_field_requirement([], intermediate_report, incident_field_3_2, required, _).
test(field_three_two_in_advance_in_initial) :-
    incident_field_requirement([], initial_notification, incident_field_3_2, may_complete_where_information_held, _).
test(reclassification_names_field_one_one) :-
    incident_field_requirement([], major_incident_reclassified_as_non_major, incident_field_1_1, required, _).
test(reclassification_does_not_name_field_one_two) :-
    incident_field_requirement([], major_incident_reclassified_as_non_major, incident_field_1_2, not_named_for_reclassification, _).
test(missing_accurate_data_needs_estimates) :-
    incident_report_duties([attribute(accurate_data_available, false), attribute(competent_authority_requested_individual_report, false)], initial_notification, duties([use_annex_i_template, complete_required_fields, ensure_complete_and_accurate, provide_estimated_values, follow_annex_ii_glossary]), _).
test(accurate_data_needs_no_estimates) :-
    incident_report_duties([attribute(accurate_data_available, true), attribute(competent_authority_requested_individual_report, false)], initial_notification, duties([use_annex_i_template, complete_required_fields, ensure_complete_and_accurate, follow_annex_ii_glossary]), _).
test(origin_named_for_initial_notification) :-
    report_information_requirement(initial_notification, origin_of_incident, required_where_available, [cite(eu_reg_2025_301_art_2), cite(eu_reg_2025_301_art_2_g)]).
test(origin_not_named_for_voluntary_notification) :-
    report_information_requirement(voluntary_notification, origin_of_incident, not_named_for_this_document, [cite(eu_reg_2025_301_art_6)]).
test(initial_list_is_a_minimum) :-
    report_information_items(initial_notification, minimum_items(_), _).
test(final_list_is_closed) :-
    report_information_items(final_report, items(_), _).

test(recurring_settled_false_does_not_refer, fail) :-
    dora_incident_report_content_profile_for(recurring_judgement_settled_false, Profile),
    dora_incident_report_content_status(Profile, referred_to_lawyer).
test(cyber_threat_false_is_not_missing, fail) :-
    dora_incident_report_content_profile_for(cyber_threat_fact_given_false, Profile),
    dora_incident_report_content_status(Profile, facts_missing).
test(joint_submission_missed_time_limit_is_not_may_combine, fail) :-
    joint_submission_status([attribute(time_limits_met, false), attribute(regular_activities_recovered, true)], may_combine, _).
test(recurring_not_providing_is_not_aggregated, fail) :-
    recurring_incidents_status([attribute(providing_information_on_non_major_recurring_incidents, false), attribute(recurring_incidents_cumulatively_meet_major_conditions, true)], provide_in_aggregated_form, _).
test(secure_channel_unable_does_not_use_it, fail) :-
    secure_channel_status([attribute(able_to_use_secure_electronic_channel, false), attribute(competent_authority_requires_resubmission, false)], use_secure_electronic_channel, _).
test(secure_channel_still_unable_does_not_resubmit, fail) :-
    secure_channel_status([attribute(able_to_use_secure_electronic_channel, false), attribute(competent_authority_requires_resubmission, true), attribute(now_able_to_use_secure_electronic_channel, false)], resubmit_through_secure_electronic_channel, _).
test(reclassification_without_conclusion_gives_no_notice, fail) :-
    reclassification_status([attribute(incident_previously_reported_as_major, true), attribute(entity_concluded_criteria_never_fulfilled, false)], notify_reclassification(_), _).
test(outsourcing_never_is_not_the_end, fail) :-
    outsourcing_notification_status([attribute(reporting_obligation_outsourced, false), attribute(outsourcing_ended, false)], inform_of_end_of_outsourcing, _).
test(aggregation_with_excluded_type_is_not_permitted, fail) :-
    dora_incident_report_content_profile_for(baseline_all_obligations_determined, Profile),
    aggregated_reporting_status(Profile, may_aggregate, _).
test(cyber_threat_non_notifier_has_no_duties, fail) :-
    cyber_threat_notification_duties([attribute(notifying_significant_cyber_threat, false)], duties(_), _).
test(cyber_threat_field_unavailable_is_not_required, fail) :-
    cyber_threat_field_requirement([attribute(second_contact_name_available, false)], cyber_threat_field_9, required, _).
test(no_transactions_is_not_required, fail) :-
    incident_field_requirement([attribute(transactions_affected, false)], intermediate_report, incident_field_3_9, required, _).
test(field_three_two_is_not_required_in_initial, fail) :-
    incident_field_requirement([], initial_notification, incident_field_3_2, required, _).
test(reclassification_field_one_two_is_not_required, fail) :-
    incident_field_requirement([], major_incident_reclassified_as_non_major, incident_field_1_2, required, _).
test(accurate_data_does_not_ask_for_estimates, fail) :-
    incident_report_duties([attribute(accurate_data_available, true), attribute(competent_authority_requested_individual_report, false)], initial_notification, duties([use_annex_i_template, complete_required_fields, ensure_complete_and_accurate, provide_estimated_values, follow_annex_ii_glossary]), _).
test(origin_for_voluntary_notification_is_not_available_wording, fail) :-
    report_information_requirement(voluntary_notification, origin_of_incident, required_where_available, _).
test(final_list_is_not_a_minimum, fail) :-
    report_information_items(final_report, minimum_items(_), _).

cp_test_names([the_status_table_has_a_near_miss_atom, recurring_unsure_refers, recurring_settled_false_is_determined, cyber_threat_absent_is_missing, joint_submission_may_combine, joint_submission_missed_time_limit_may_not_combine, recurring_aggregated_form, recurring_not_providing_has_no_duty, secure_channel_able_uses_it, secure_channel_unable_informs_otherwise, secure_channel_resubmits_when_required_and_able, reclassification_notified, reclassification_without_conclusion_is_not_notified, outsourcing_informed, outsourcing_ended_informed, outsourcing_never_has_no_notice, aggregation_permitted, aggregation_barred_by_excluded_type, cyber_threat_notifier_has_duties, cyber_threat_non_notifier_has_none, cyber_threat_field_required_when_available, cyber_threat_field_not_required_when_unavailable, transactions_affected_requires_field_three_nine, no_transactions_does_not_require_field_three_nine, field_three_two_required_in_intermediate, field_three_two_in_advance_in_initial, reclassification_names_field_one_one, reclassification_does_not_name_field_one_two, missing_accurate_data_needs_estimates, accurate_data_needs_no_estimates, origin_named_for_initial_notification, origin_not_named_for_voluntary_notification, initial_list_is_a_minimum, final_list_is_closed]).
cp_test_fail_names([recurring_settled_false_does_not_refer, cyber_threat_false_is_not_missing, joint_submission_missed_time_limit_is_not_may_combine, recurring_not_providing_is_not_aggregated, secure_channel_unable_does_not_use_it, secure_channel_still_unable_does_not_resubmit, reclassification_without_conclusion_gives_no_notice, outsourcing_never_is_not_the_end, aggregation_with_excluded_type_is_not_permitted, cyber_threat_non_notifier_has_no_duties, cyber_threat_field_unavailable_is_not_required, no_transactions_is_not_required, field_three_two_is_not_required_in_initial, reclassification_field_one_two_is_not_required, accurate_data_does_not_ask_for_estimates, origin_for_voluntary_notification_is_not_available_wording, final_list_is_not_a_minimum]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
