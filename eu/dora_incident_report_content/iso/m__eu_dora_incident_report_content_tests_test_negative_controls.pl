% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_content_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_content_dora_incident_report_content, [dora_incident_report_content_status/2, dora_incident_report_content_status_values/1, incident_field_requirement/5, incident_report_duties/4, joint_submission_status/3, recurring_incidents_status/3, secure_channel_status/3, reclassification_status/3, outsourcing_notification_status/3, aggregated_reporting_status/3, cyber_threat_notification_duties/3, cyber_threat_field_requirement/4]).
:- use_module(m__eu_dora_incident_report_content_fixtures, [dora_incident_report_content_profile_for/2]).

profile_of(Subject, Profile) :-
    dora_incident_report_content_profile_for(Subject, Profile).

test(the_status_table_holds_each_status_atom) :-
    dora_incident_report_content_status_values(StatusValues),
    member(determined, StatusValues),
    member(open, StatusValues),
    member(refused, StatusValues).
test(baseline_is_determined) :-
    profile_of(settled_baseline, Profile),
    findall(Status, dora_incident_report_content_status(Profile, Status), [determined]).
test(refused_subject_is_refused) :-
    profile_of(refused_fact_given_unsure, Profile),
    dora_incident_report_content_status(Profile, refused).
test(undeclared_key_is_refused) :-
    profile_of(refused_undeclared_key, Profile),
    dora_incident_report_content_status(Profile, refused).
test(joint_root_cause_may_combine) :-
    profile_of(joint_may_combine_by_root_cause, Profile),
    joint_submission_status(Profile, may_combine, _).
test(joint_neither_may_not_combine) :-
    profile_of(joint_near_miss_neither_recovered, Profile),
    joint_submission_status(Profile, may_not_combine, _).
test(joint_time_limits_missed_may_not_combine) :-
    profile_of(joint_time_limits_missed, Profile),
    joint_submission_status(Profile, may_not_combine, _).
test(joint_time_limits_absent_named) :-
    profile_of(joint_time_limits_absent, Profile),
    joint_submission_status(Profile, indeterminate([time_limits_met]), []).
test(recurring_aggregated_form) :-
    profile_of(recurring_aggregated_form, Profile),
    recurring_incidents_status(Profile, provide_in_aggregated_form, [cite(eu_reg_2025_302_art_3)]).
test(recurring_near_miss_no_duty) :-
    profile_of(recurring_near_miss_conditions_not_met, Profile),
    recurring_incidents_status(Profile, no_aggregation_duty, _).
test(recurring_unsure_is_referred) :-
    profile_of(recurring_unsure_referred, Profile),
    recurring_incidents_status(Profile, needs_legal_review(open_textured(recurring_incidents_cumulatively_meet_major_conditions, cite(eu_reg_2025_302_art_3)), [inputs_relied_on([providing_information_on_non_major_recurring_incidents - true, recurring_incidents_cumulatively_meet_major_conditions - unsure])]), []).
test(recurring_missing_fact_named_before_referral) :-
    profile_of(recurring_providing_absent, Profile),
    recurring_incidents_status(Profile, indeterminate([providing_information_on_non_major_recurring_incidents]), []).
test(secure_resubmit) :-
    profile_of(secure_resubmit, Profile),
    secure_channel_status(Profile, resubmit_through_secure_electronic_channel, _).
test(secure_near_miss_inform) :-
    profile_of(secure_near_miss_not_yet_able, Profile),
    secure_channel_status(Profile, inform_through_other_agreed_secure_means, _).
test(secure_able_absent_named) :-
    profile_of(secure_able_absent, Profile),
    secure_channel_status(Profile, indeterminate([able_to_use_secure_electronic_channel]), []).
test(reclassification_notify) :-
    profile_of(reclassification_notify, Profile),
    reclassification_status(Profile, notify_reclassification([incident_field_1_1, incident_field_2_10]), [cite(eu_reg_2025_302_art_5)]).
test(reclassification_near_miss_no_notification) :-
    profile_of(reclassification_near_miss_not_concluded, Profile),
    reclassification_status(Profile, no_reclassification_notification, _).
test(outsourcing_inform) :-
    profile_of(outsourcing_inform, Profile),
    outsourcing_notification_status(Profile, inform_of_outsourcing([third_party_name, third_party_contact_details, third_party_identification_code]), _).
test(outsourcing_ended_inform_of_end) :-
    profile_of(outsourcing_ended_informed, Profile),
    outsourcing_notification_status(Profile, inform_of_end_of_outsourcing, [cite(eu_reg_2025_302_art_6_3)]).
test(outsourcing_ended_absent_named) :-
    profile_of(outsourcing_ended_absent, Profile),
    outsourcing_notification_status(Profile, indeterminate([outsourcing_ended]), []).
test(aggregation_permitted) :-
    profile_of(aggregation_permitted, Profile),
    aggregated_reporting_status(Profile, may_aggregate, _).
test(aggregation_excluded_type_bars) :-
    profile_of(aggregation_near_miss_excluded_type, Profile),
    aggregated_reporting_status(Profile, may_not_aggregate, _).
test(aggregation_permission_absent_named) :-
    profile_of(aggregation_near_miss_permission_absent, Profile),
    aggregated_reporting_status(Profile, indeterminate([authorities_explicitly_permitted_aggregation]), []).
test(cyber_threat_notified_duties) :-
    profile_of(cyber_threat_notified, Profile),
    cyber_threat_notification_duties(Profile, duties([use_annex_iii_template, follow_annex_iv_glossary, ensure_complete_and_accurate]), _).
test(cyber_threat_not_notified_no_duty) :-
    profile_of(settled_baseline, Profile),
    cyber_threat_notification_duties(Profile, no_cyber_threat_template_duty, _).
test(cyber_field_second_contact_required) :-
    profile_of(cyber_field_second_contact_available, Profile),
    cyber_threat_field_requirement(Profile, cyber_threat_field_9, required, _).
test(cyber_field_second_contact_not_required) :-
    profile_of(cyber_field_second_contact_unavailable, Profile),
    cyber_threat_field_requirement(Profile, cyber_threat_field_9, not_required, _).
test(field_geographical_spread_met_required) :-
    profile_of(field_geographical_spread_met, Profile),
    incident_field_requirement(Profile, final_report, incident_field_2_6, required, _).
test(field_geographical_spread_unsure_referred) :-
    profile_of(field_geographical_spread_unsure, Profile),
    incident_field_requirement(Profile, final_report, incident_field_2_6, needs_legal_review(open_textured(geographical_spread_threshold_met, cite(eu_reg_2025_302_annex_ii_2_6)), [inputs_relied_on([geographical_spread_threshold_met - unsure])]), []).
test(field_reference_code_may_complete) :-
    profile_of(field_reference_code_provided, Profile),
    incident_field_requirement(Profile, initial_notification, incident_field_3_1, may_complete_where_information_held, _).
test(field_reference_code_absent_not_required) :-
    profile_of(field_reference_code_not_provided, Profile),
    incident_field_requirement(Profile, initial_notification, incident_field_3_1, not_required, _).
test(reclassification_field_2_10_required) :-
    incident_field_requirement([], major_incident_reclassified_as_non_major, incident_field_2_10, required, _).
test(reclassification_field_2_9_not_named) :-
    incident_field_requirement([], major_incident_reclassified_as_non_major, incident_field_2_9, not_named_for_reclassification, _).
test(duties_with_estimates) :-
    profile_of(duties_intermediate_with_estimates, Profile),
    incident_report_duties(Profile, intermediate_report, duties([use_annex_i_template, complete_required_fields, ensure_complete_and_accurate, provide_estimated_values, update_previously_provided_information, follow_annex_ii_glossary, submit_individual_report_on_request]), _).
test(duties_near_miss_without_estimates) :-
    profile_of(duties_intermediate_near_miss_accurate, Profile),
    incident_report_duties(Profile, intermediate_report, duties([use_annex_i_template, complete_required_fields, ensure_complete_and_accurate, follow_annex_ii_glossary]), _).

test(refused_subject_is_not_determined, fail) :-
    profile_of(refused_fact_given_unsure, Profile),
    dora_incident_report_content_status(Profile, determined).
test(joint_neither_is_not_may_combine, fail) :-
    profile_of(joint_near_miss_neither_recovered, Profile),
    joint_submission_status(Profile, may_combine, _).
test(joint_time_limits_missed_is_not_may_combine, fail) :-
    profile_of(joint_time_limits_missed, Profile),
    joint_submission_status(Profile, may_combine, _).
test(recurring_near_miss_is_not_aggregated_form, fail) :-
    profile_of(recurring_near_miss_conditions_not_met, Profile),
    recurring_incidents_status(Profile, provide_in_aggregated_form, _).
test(recurring_unsure_is_not_a_final_answer, fail) :-
    profile_of(recurring_unsure_referred, Profile),
    recurring_incidents_status(Profile, provide_in_aggregated_form, _).
test(secure_near_miss_is_not_resubmit, fail) :-
    profile_of(secure_near_miss_not_yet_able, Profile),
    secure_channel_status(Profile, resubmit_through_secure_electronic_channel, _).
test(reclassification_near_miss_is_not_notify, fail) :-
    profile_of(reclassification_near_miss_not_concluded, Profile),
    reclassification_status(Profile, notify_reclassification(_), _).
test(outsourcing_ended_is_not_inform_of_outsourcing, fail) :-
    profile_of(outsourcing_ended_informed, Profile),
    outsourcing_notification_status(Profile, inform_of_outsourcing(_), _).
test(aggregation_excluded_type_is_not_may_aggregate, fail) :-
    profile_of(aggregation_near_miss_excluded_type, Profile),
    aggregated_reporting_status(Profile, may_aggregate, _).
test(aggregation_permission_absent_is_not_may_aggregate, fail) :-
    profile_of(aggregation_near_miss_permission_absent, Profile),
    aggregated_reporting_status(Profile, may_aggregate, _).
test(cyber_threat_not_notified_has_no_duties, fail) :-
    profile_of(settled_baseline, Profile),
    cyber_threat_notification_duties(Profile, duties(_), _).
test(cyber_field_second_contact_unavailable_is_not_required_answer, fail) :-
    profile_of(cyber_field_second_contact_unavailable, Profile),
    cyber_threat_field_requirement(Profile, cyber_threat_field_9, required, _).
test(field_geographical_spread_unsure_is_not_required, fail) :-
    profile_of(field_geographical_spread_unsure, Profile),
    incident_field_requirement(Profile, final_report, incident_field_2_6, required, _).
test(field_reference_code_absent_is_not_may_complete, fail) :-
    profile_of(field_reference_code_not_provided, Profile),
    incident_field_requirement(Profile, initial_notification, incident_field_3_1, may_complete_where_information_held, _).
test(reclassification_field_2_9_is_not_required, fail) :-
    incident_field_requirement([], major_incident_reclassified_as_non_major, incident_field_2_9, required, _).
test(duties_near_miss_has_no_estimate_duty, fail) :-
    profile_of(duties_intermediate_near_miss_accurate, Profile),
    incident_report_duties(Profile, intermediate_report, duties(Duties), _),
    member(provide_estimated_values, Duties).

cp_test_names([the_status_table_holds_each_status_atom, baseline_is_determined, refused_subject_is_refused, undeclared_key_is_refused, joint_root_cause_may_combine, joint_neither_may_not_combine, joint_time_limits_missed_may_not_combine, joint_time_limits_absent_named, recurring_aggregated_form, recurring_near_miss_no_duty, recurring_unsure_is_referred, recurring_missing_fact_named_before_referral, secure_resubmit, secure_near_miss_inform, secure_able_absent_named, reclassification_notify, reclassification_near_miss_no_notification, outsourcing_inform, outsourcing_ended_inform_of_end, outsourcing_ended_absent_named, aggregation_permitted, aggregation_excluded_type_bars, aggregation_permission_absent_named, cyber_threat_notified_duties, cyber_threat_not_notified_no_duty, cyber_field_second_contact_required, cyber_field_second_contact_not_required, field_geographical_spread_met_required, field_geographical_spread_unsure_referred, field_reference_code_may_complete, field_reference_code_absent_not_required, reclassification_field_2_10_required, reclassification_field_2_9_not_named, duties_with_estimates, duties_near_miss_without_estimates]).
cp_test_fail_names([refused_subject_is_not_determined, joint_neither_is_not_may_combine, joint_time_limits_missed_is_not_may_combine, recurring_near_miss_is_not_aggregated_form, recurring_unsure_is_not_a_final_answer, secure_near_miss_is_not_resubmit, reclassification_near_miss_is_not_notify, outsourcing_ended_is_not_inform_of_outsourcing, aggregation_excluded_type_is_not_may_aggregate, aggregation_permission_absent_is_not_may_aggregate, cyber_threat_not_notified_has_no_duties, cyber_field_second_contact_unavailable_is_not_required_answer, field_geographical_spread_unsure_is_not_required, field_reference_code_absent_is_not_may_complete, reclassification_field_2_9_is_not_required, duties_near_miss_has_no_estimate_duty]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
