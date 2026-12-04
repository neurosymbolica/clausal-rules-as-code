% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_content_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_incident_report_content_dora_incident_report_content, [decide_dora_incident_report_content/2, dora_incident_report_content_status/2, dora_incident_report_content_checklist/2, dora_incident_report_content_decision_resolvable/1, dora_incident_report_content_status_values/1, incident_field_requirement/5, report_field_type/3, incident_report_duties/4, joint_submission_status/3, recurring_incidents_status/3, secure_channel_status/3, reclassification_status/3, outsourcing_notification_status/3, aggregated_reporting_status/3, cyber_threat_notification_duties/3, cyber_threat_field_requirement/4, iso_8601_utc_date_time/0, boolean_yes_or_no/0]).
:- use_module(m__eu_dora_incident_report_content_fixtures, [dora_incident_report_content_subject/1, dora_incident_report_content_profile_for/2, dora_incident_report_content_assess/2]).
:- use_module(m__eu_dora_incident_report_content_kernel, [dora_incident_report_content_input_problems/2]).

expected_status(settled_baseline, determined).
expected_status(joint_may_combine_by_root_cause, determined).
expected_status(joint_near_miss_neither_recovered, determined).
expected_status(joint_time_limits_missed, determined).
expected_status(joint_time_limits_absent, open).
expected_status(recurring_aggregated_form, determined).
expected_status(recurring_near_miss_conditions_not_met, determined).
expected_status(recurring_unsure_referred, open).
expected_status(recurring_providing_absent, open).
expected_status(secure_resubmit, determined).
expected_status(secure_near_miss_not_yet_able, determined).
expected_status(secure_able_absent, open).
expected_status(reclassification_notify, determined).
expected_status(reclassification_near_miss_not_concluded, determined).
expected_status(outsourcing_inform, determined).
expected_status(outsourcing_ended_informed, determined).
expected_status(outsourcing_ended_absent, open).
expected_status(aggregation_permitted, determined).
expected_status(aggregation_near_miss_excluded_type, determined).
expected_status(aggregation_near_miss_permission_absent, open).
expected_status(cyber_threat_notified, determined).
expected_status(cyber_field_second_contact_available, determined).
expected_status(cyber_field_second_contact_unavailable, determined).
expected_status(field_geographical_spread_unsure, determined).
expected_status(field_geographical_spread_met, determined).
expected_status(field_reference_code_provided, determined).
expected_status(field_reference_code_not_provided, determined).
expected_status(duties_intermediate_with_estimates, determined).
expected_status(duties_intermediate_near_miss_accurate, determined).
expected_status(refused_fact_given_unsure, refused).
expected_status(refused_undeclared_key, refused).

profile_of(Subject, Profile) :-
    dora_incident_report_content_profile_for(Subject, Profile).

test(every_subject_resolves_to_its_expected_status) :-
    findall(Subject - Status, (dora_incident_report_content_subject(Subject), dora_incident_report_content_assess(Subject, dora_incident_report_content_verdict(Status, _))), Actual),
    findall(Subject - Status, expected_status(Subject, Status), Expected),
    clausal_msort(Actual, SortedActual),
    clausal_msort(Expected, SortedExpected),
    SortedActual == SortedExpected.
test(every_status_is_in_the_status_values) :-
    dora_incident_report_content_status_values(StatusValues),
    findall(Status, (dora_incident_report_content_subject(Subject), dora_incident_report_content_assess(Subject, dora_incident_report_content_verdict(Status, _))), Statuses),
    sort(Statuses, DistinctStatuses),
    clausal_msort(StatusValues, SortedValues),
    DistinctStatuses == SortedValues.
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, (dora_incident_report_content_subject(Subject), profile_of(Subject, Profile), dora_incident_report_content_checklist(Profile, [_|_])), WithChecklist),
    findall(Subject, dora_incident_report_content_subject(Subject), AllSubjects),
    WithChecklist == AllSubjects.
test(every_subject_is_resolvable) :-
    findall(Subject, (dora_incident_report_content_subject(Subject), profile_of(Subject, Profile), dora_incident_report_content_decision_resolvable(Profile)), Resolvable),
    findall(Subject, dora_incident_report_content_subject(Subject), AllSubjects),
    Resolvable == AllSubjects.
test(determined_verdicts_carry_citations) :-
    dora_incident_report_content_assess(settled_baseline, dora_incident_report_content_verdict(determined, [_|_])).
test(the_settled_baseline_status_is_determined) :-
    profile_of(settled_baseline, Profile),
    findall(Status, dora_incident_report_content_status(Profile, Status), Statuses),
    Statuses == [determined].
test(the_checklist_items_carry_citations) :-
    profile_of(settled_baseline, Profile),
    dora_incident_report_content_checklist(Profile, Items),
    member(item(joint_submission, may_combine, [cite(eu_reg_2025_302_art_2)]), Items).
test(joint_may_combine_by_root_cause) :-
    profile_of(joint_may_combine_by_root_cause, Profile),
    findall(Result - Citations, joint_submission_status(Profile, Result, Citations), Answers),
    Answers == [may_combine - [cite(eu_reg_2025_302_art_2)]].
test(joint_near_miss_neither_recovered_may_not_combine) :-
    profile_of(joint_near_miss_neither_recovered, Profile),
    findall(Result, joint_submission_status(Profile, Result, _), Results),
    Results == [may_not_combine].
test(joint_time_limits_missed_decides_alone) :-
    profile_of(joint_time_limits_missed, Profile),
    findall(Result, joint_submission_status(Profile, Result, _), Results),
    Results == [may_not_combine].
test(joint_time_limits_absent_is_named) :-
    profile_of(joint_time_limits_absent, Profile),
    findall(Result - Citations, joint_submission_status(Profile, Result, Citations), Answers),
    Answers == [indeterminate([time_limits_met]) - []].
test(recurring_aggregated_form) :-
    profile_of(recurring_aggregated_form, Profile),
    findall(Result - Citations, recurring_incidents_status(Profile, Result, Citations), Answers),
    Answers == [provide_in_aggregated_form - [cite(eu_reg_2025_302_art_3)]].
test(recurring_near_miss_has_no_aggregation_duty) :-
    profile_of(recurring_near_miss_conditions_not_met, Profile),
    findall(Result, recurring_incidents_status(Profile, Result, _), Results),
    Results == [no_aggregation_duty].
test(recurring_unsure_is_referred) :-
    profile_of(recurring_unsure_referred, Profile),
    findall(Result - Citations, recurring_incidents_status(Profile, Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(recurring_incidents_cumulatively_meet_major_conditions, cite(eu_reg_2025_302_art_3)), [inputs_relied_on([providing_information_on_non_major_recurring_incidents - true, recurring_incidents_cumulatively_meet_major_conditions - unsure])]) - []].
test(recurring_missing_fact_named_before_referral) :-
    profile_of(recurring_providing_absent, Profile),
    findall(Result, recurring_incidents_status(Profile, Result, _), Results),
    Results == [indeterminate([providing_information_on_non_major_recurring_incidents])].
test(secure_channel_used_on_the_baseline) :-
    profile_of(settled_baseline, Profile),
    findall(Result - Citations, secure_channel_status(Profile, Result, Citations), Answers),
    Answers == [use_secure_electronic_channel - [cite(eu_reg_2025_302_art_4_1)]].
test(secure_resubmit) :-
    profile_of(secure_resubmit, Profile),
    findall(Result - Citations, secure_channel_status(Profile, Result, Citations), Answers),
    Answers == [resubmit_through_secure_electronic_channel - [cite(eu_reg_2025_302_art_4_1), cite(eu_reg_2025_302_art_4_2)]].
test(secure_near_miss_informs_by_other_means) :-
    profile_of(secure_near_miss_not_yet_able, Profile),
    findall(Result, secure_channel_status(Profile, Result, _), Results),
    Results == [inform_through_other_agreed_secure_means].
test(secure_able_absent_names_only_the_leading_key) :-
    profile_of(secure_able_absent, Profile),
    findall(Result, secure_channel_status(Profile, Result, _), Results),
    Results == [indeterminate([able_to_use_secure_electronic_channel])].
test(reclassification_notify) :-
    profile_of(reclassification_notify, Profile),
    findall(Result - Citations, reclassification_status(Profile, Result, Citations), Answers),
    Answers == [notify_reclassification([incident_field_1_1, incident_field_2_10]) - [cite(eu_reg_2025_302_art_5)]].
test(reclassification_near_miss_no_notification) :-
    profile_of(reclassification_near_miss_not_concluded, Profile),
    findall(Result, reclassification_status(Profile, Result, _), Results),
    Results == [no_reclassification_notification].
test(outsourcing_inform) :-
    profile_of(outsourcing_inform, Profile),
    findall(Result - Citations, outsourcing_notification_status(Profile, Result, Citations), Answers),
    Answers == [inform_of_outsourcing([third_party_name, third_party_contact_details, third_party_identification_code]) - [cite(eu_reg_2025_302_art_6_1), cite(eu_reg_2025_302_art_6_2)]].
test(outsourcing_ended_informed) :-
    profile_of(outsourcing_ended_informed, Profile),
    findall(Result - Citations, outsourcing_notification_status(Profile, Result, Citations), Answers),
    Answers == [inform_of_end_of_outsourcing - [cite(eu_reg_2025_302_art_6_3)]].
test(outsourcing_baseline_has_no_notification) :-
    profile_of(settled_baseline, Profile),
    findall(Result, outsourcing_notification_status(Profile, Result, _), Results),
    Results == [no_outsourcing_notification].
test(outsourcing_ended_absent_is_named) :-
    profile_of(outsourcing_ended_absent, Profile),
    findall(Result, outsourcing_notification_status(Profile, Result, _), Results),
    Results == [indeterminate([outsourcing_ended])].
test(aggregation_permitted) :-
    profile_of(aggregation_permitted, Profile),
    findall(Result, aggregated_reporting_status(Profile, Result, _), Results),
    Results == [may_aggregate].
test(aggregation_near_miss_excluded_type_may_not_aggregate) :-
    profile_of(aggregation_near_miss_excluded_type, Profile),
    findall(Result, aggregated_reporting_status(Profile, Result, _), Results),
    Results == [may_not_aggregate].
test(aggregation_permission_absent_is_named) :-
    profile_of(aggregation_near_miss_permission_absent, Profile),
    findall(Result - Citations, aggregated_reporting_status(Profile, Result, Citations), Answers),
    Answers == [indeterminate([authorities_explicitly_permitted_aggregation]) - []].
test(cyber_threat_notified_duties) :-
    profile_of(cyber_threat_notified, Profile),
    findall(Result - Citations, cyber_threat_notification_duties(Profile, Result, Citations), Answers),
    Answers == [duties([use_annex_iii_template, follow_annex_iv_glossary, ensure_complete_and_accurate]) - [cite(eu_reg_2025_302_art_8_1), cite(eu_reg_2025_302_art_8_2)]].
test(cyber_threat_baseline_has_no_duty) :-
    profile_of(settled_baseline, Profile),
    findall(Result, cyber_threat_notification_duties(Profile, Result, _), Results),
    Results == [no_cyber_threat_template_duty].
test(cyber_field_9_required_when_available) :-
    profile_of(cyber_field_second_contact_available, Profile),
    findall(Result - Citations, cyber_threat_field_requirement(Profile, cyber_threat_field_9, Result, Citations), Answers),
    Answers == [required - [cite(eu_reg_2025_302_art_8_1), cite(eu_reg_2025_302_annex_iii_9), cite(eu_reg_2025_302_annex_iv_9)]].
test(cyber_field_9_near_miss_not_required) :-
    profile_of(cyber_field_second_contact_unavailable, Profile),
    findall(Result, cyber_threat_field_requirement(Profile, cyber_threat_field_9, Result, _), Results),
    Results == [not_required].
test(cyber_field_1_always_required) :-
    profile_of(settled_baseline, Profile),
    findall(Result, cyber_threat_field_requirement(Profile, cyber_threat_field_1, Result, _), Results),
    Results == [required].
test(field_2_6_unsure_is_referred) :-
    profile_of(field_geographical_spread_unsure, Profile),
    findall(Result - Citations, incident_field_requirement(Profile, final_report, incident_field_2_6, Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(geographical_spread_threshold_met, cite(eu_reg_2025_302_annex_ii_2_6)), [inputs_relied_on([geographical_spread_threshold_met - unsure])]) - []].
test(field_2_6_required_when_threshold_met) :-
    profile_of(field_geographical_spread_met, Profile),
    findall(Result - Citations, incident_field_requirement(Profile, final_report, incident_field_2_6, Result, Citations), Answers),
    Answers == [required - [cite(eu_reg_2025_302_art_1_1), cite(eu_reg_2025_302_art_1_1_c), cite(eu_reg_2025_302_art_1_5), cite(eu_reg_2025_302_annex_i_2_6), cite(eu_reg_2025_302_annex_ii_2_6)]].
test(field_3_1_initial_may_complete_when_code_provided) :-
    profile_of(field_reference_code_provided, Profile),
    findall(Result, incident_field_requirement(Profile, initial_notification, incident_field_3_1, Result, _), Results),
    Results == [may_complete_where_information_held].
test(field_3_1_initial_near_miss_not_required) :-
    profile_of(field_reference_code_not_provided, Profile),
    findall(Result, incident_field_requirement(Profile, initial_notification, incident_field_3_1, Result, _), Results),
    Results == [not_required].
test(field_3_1_absent_key_is_named) :-
    profile_of(settled_baseline, Profile),
    findall(Result, incident_field_requirement(Profile, intermediate_report, incident_field_3_1, Result, _), Results),
    Results == [indeterminate([competent_authority_reference_code_provided])].
test(field_4_1_intermediate_may_complete) :-
    profile_of(settled_baseline, Profile),
    findall(Result, incident_field_requirement(Profile, intermediate_report, incident_field_4_1, Result, _), Results),
    Results == [may_complete_where_information_held].
test(reclassification_requires_field_1_1) :-
    profile_of(settled_baseline, Profile),
    findall(Result - Citations, incident_field_requirement(Profile, major_incident_reclassified_as_non_major, incident_field_1_1, Result, Citations), Answers),
    Answers == [required - [cite(eu_reg_2025_302_art_5), cite(eu_reg_2025_302_annex_i_1_1), cite(eu_reg_2025_302_annex_ii_1_1)]].
test(reclassification_does_not_name_field_1_2) :-
    profile_of(settled_baseline, Profile),
    findall(Result, incident_field_requirement(Profile, major_incident_reclassified_as_non_major, incident_field_1_2, Result, _), Results),
    Results == [not_named_for_reclassification].
test(field_requirement_refuses_bad_arguments) :-
    profile_of(settled_baseline, Profile),
    findall(Result - Citations, incident_field_requirement(Profile, weekly_report, cyber_threat_field_1, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(report_type), wrong_type(incident_field)]) - []].
test(intermediate_duties_with_estimates) :-
    profile_of(duties_intermediate_with_estimates, Profile),
    findall(Result, incident_report_duties(Profile, intermediate_report, Result, _), Results),
    Results == [duties([use_annex_i_template, complete_required_fields, ensure_complete_and_accurate, provide_estimated_values, update_previously_provided_information, follow_annex_ii_glossary, submit_individual_report_on_request])].
test(intermediate_duties_near_miss_without_estimates) :-
    profile_of(duties_intermediate_near_miss_accurate, Profile),
    findall(Result, incident_report_duties(Profile, intermediate_report, Result, _), Results),
    Results == [duties([use_annex_i_template, complete_required_fields, ensure_complete_and_accurate, follow_annex_ii_glossary])].
test(initial_duties_name_the_first_missing_key) :-
    profile_of(settled_baseline, Profile),
    findall(Result, incident_report_duties(Profile, initial_notification, Result, _), Results),
    Results == [indeterminate([accurate_data_available])].
test(reclassification_duties) :-
    profile_of(settled_baseline, Profile),
    findall(Result - Citations, incident_report_duties(Profile, major_incident_reclassified_as_non_major, Result, Citations), Answers),
    Answers == [duties([use_annex_i_template, complete_reclassification_fields, follow_annex_ii_glossary]) - [cite(eu_reg_2025_302_art_5), cite(eu_reg_2025_302_art_1_5)]].
test(field_type_of_incident_field_1_15) :-
    findall(Result - Citations, report_field_type(incident_field_1_15, Result, Citations), Answers),
    Answers == [choice_iso_4217_currency_code - [cite(eu_reg_2025_302_art_1_5), cite(eu_reg_2025_302_annex_ii_1_15)]].
test(field_type_of_incident_field_4_13) :-
    findall(Result, report_field_type(incident_field_4_13, Result, _), Results),
    Results == [monetary].
test(field_type_of_cyber_threat_field_16) :-
    findall(Result - Citations, report_field_type(cyber_threat_field_16, Result, Citations), Answers),
    Answers == [choice_single - [cite(eu_reg_2025_302_art_8_1), cite(eu_reg_2025_302_annex_iv_16)]].
test(field_type_of_an_unknown_field) :-
    findall(Result - Citations, report_field_type(incident_field_9_9, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(report_field)]) - []].
test(the_iso_8601_utc_date_time_atom_is_exported) :-
    iso_8601_utc_date_time.
test(field_type_of_incident_field_2_2_is_iso_8601_utc_date_time) :-
    findall(Result - Citations, report_field_type(incident_field_2_2, Result, Citations), Answers),
    Answers == [iso_8601_utc_date_time - [cite(eu_reg_2025_302_art_1_5), cite(eu_reg_2025_302_annex_ii_2_2)]].
test(field_type_of_cyber_threat_field_12_is_iso_8601_utc_date_time) :-
    findall(Result, report_field_type(cyber_threat_field_12, Result, _), Results),
    Results == [iso_8601_utc_date_time].
test(the_boolean_yes_or_no_atom_is_exported) :-
    boolean_yes_or_no.
test(field_type_of_incident_field_2_9_is_boolean_yes_or_no) :-
    findall(Result - Citations, report_field_type(incident_field_2_9, Result, Citations), Answers),
    Answers == [boolean_yes_or_no - [cite(eu_reg_2025_302_art_1_5), cite(eu_reg_2025_302_annex_ii_2_9)]].
test(field_type_of_incident_field_3_33_is_boolean_yes_or_no) :-
    findall(Result, report_field_type(incident_field_3_33, Result, _), Results),
    Results == [boolean_yes_or_no].
test(the_provenance_item_may_follow_the_inputs_relied_on) :-
    Context = [inputs_relied_on([geographical_spread_threshold_met - unsure]), provenance(condition_test, [cite(eu_reg_2025_302_annex_ii_2_6)])],
    Context = [_, provenance(Clause, Citations)],
    Clause == condition_test,
    Citations == [cite(eu_reg_2025_302_annex_ii_2_6)].
test(settled_baseline_has_no_input_problem) :-
    profile_of(settled_baseline, Profile),
    findall(Problems, dora_incident_report_content_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(fact_given_unsure_is_wrong_type) :-
    profile_of(refused_fact_given_unsure, Profile),
    findall(Problems, dora_incident_report_content_input_problems(Profile, Problems), Answers),
    Answers == [[wrong_type(time_limits_met)]].
test(undeclared_key_is_unknown_key) :-
    profile_of(refused_undeclared_key, Profile),
    findall(Problems, dora_incident_report_content_input_problems(Profile, Problems), Answers),
    Answers == [[unknown_key(undeclared_extra_key)]].
test(refused_profile_gets_input_problems_from_a_query) :-
    profile_of(refused_fact_given_unsure, Profile),
    findall(Result - Citations, joint_submission_status(Profile, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(time_limits_met)]) - []].

test(joint_near_miss_is_not_may_combine, fail) :-
    profile_of(joint_near_miss_neither_recovered, Profile),
    joint_submission_status(Profile, may_combine, _).
test(recurring_near_miss_is_not_aggregated, fail) :-
    profile_of(recurring_near_miss_conditions_not_met, Profile),
    recurring_incidents_status(Profile, provide_in_aggregated_form, _).
test(secure_near_miss_does_not_resubmit, fail) :-
    profile_of(secure_near_miss_not_yet_able, Profile),
    secure_channel_status(Profile, resubmit_through_secure_electronic_channel, _).
test(reclassification_near_miss_is_not_notified, fail) :-
    profile_of(reclassification_near_miss_not_concluded, Profile),
    reclassification_status(Profile, notify_reclassification(_), _).
test(aggregation_near_miss_excluded_type_is_not_permitted, fail) :-
    profile_of(aggregation_near_miss_excluded_type, Profile),
    aggregated_reporting_status(Profile, may_aggregate, _).
test(cyber_field_9_near_miss_is_not_required, fail) :-
    profile_of(cyber_field_second_contact_unavailable, Profile),
    cyber_threat_field_requirement(Profile, cyber_threat_field_9, required, _).
test(field_3_1_initial_near_miss_is_not_may_complete, fail) :-
    profile_of(field_reference_code_not_provided, Profile),
    incident_field_requirement(Profile, initial_notification, incident_field_3_1, may_complete_where_information_held, _).
test(intermediate_duties_near_miss_has_no_estimate_duty, fail) :-
    profile_of(duties_intermediate_near_miss_accurate, Profile),
    incident_report_duties(Profile, intermediate_report, duties(Duties), _),
    member(provide_estimated_values, Duties).
test(field_type_of_incident_field_2_2_is_not_alphanumeric, fail) :-
    report_field_type(incident_field_2_2, alphanumeric, _).
test(field_type_of_incident_field_2_1_is_not_boolean_yes_or_no, fail) :-
    report_field_type(incident_field_2_1, boolean_yes_or_no, _).
test(refused_profile_is_not_determined, fail) :-
    dora_incident_report_content_assess(refused_undeclared_key, dora_incident_report_content_verdict(determined, _)).

cp_test_names([every_subject_resolves_to_its_expected_status, every_status_is_in_the_status_values, every_subject_has_a_non_empty_checklist, every_subject_is_resolvable, determined_verdicts_carry_citations, the_settled_baseline_status_is_determined, the_checklist_items_carry_citations, joint_may_combine_by_root_cause, joint_near_miss_neither_recovered_may_not_combine, joint_time_limits_missed_decides_alone, joint_time_limits_absent_is_named, recurring_aggregated_form, recurring_near_miss_has_no_aggregation_duty, recurring_unsure_is_referred, recurring_missing_fact_named_before_referral, secure_channel_used_on_the_baseline, secure_resubmit, secure_near_miss_informs_by_other_means, secure_able_absent_names_only_the_leading_key, reclassification_notify, reclassification_near_miss_no_notification, outsourcing_inform, outsourcing_ended_informed, outsourcing_baseline_has_no_notification, outsourcing_ended_absent_is_named, aggregation_permitted, aggregation_near_miss_excluded_type_may_not_aggregate, aggregation_permission_absent_is_named, cyber_threat_notified_duties, cyber_threat_baseline_has_no_duty, cyber_field_9_required_when_available, cyber_field_9_near_miss_not_required, cyber_field_1_always_required, field_2_6_unsure_is_referred, field_2_6_required_when_threshold_met, field_3_1_initial_may_complete_when_code_provided, field_3_1_initial_near_miss_not_required, field_3_1_absent_key_is_named, field_4_1_intermediate_may_complete, reclassification_requires_field_1_1, reclassification_does_not_name_field_1_2, field_requirement_refuses_bad_arguments, intermediate_duties_with_estimates, intermediate_duties_near_miss_without_estimates, initial_duties_name_the_first_missing_key, reclassification_duties, field_type_of_incident_field_1_15, field_type_of_incident_field_4_13, field_type_of_cyber_threat_field_16, field_type_of_an_unknown_field, the_iso_8601_utc_date_time_atom_is_exported, field_type_of_incident_field_2_2_is_iso_8601_utc_date_time, field_type_of_cyber_threat_field_12_is_iso_8601_utc_date_time, the_boolean_yes_or_no_atom_is_exported, field_type_of_incident_field_2_9_is_boolean_yes_or_no, field_type_of_incident_field_3_33_is_boolean_yes_or_no, the_provenance_item_may_follow_the_inputs_relied_on, settled_baseline_has_no_input_problem, fact_given_unsure_is_wrong_type, undeclared_key_is_unknown_key, refused_profile_gets_input_problems_from_a_query]).
cp_test_fail_names([joint_near_miss_is_not_may_combine, recurring_near_miss_is_not_aggregated, secure_near_miss_does_not_resubmit, reclassification_near_miss_is_not_notified, aggregation_near_miss_excluded_type_is_not_permitted, cyber_field_9_near_miss_is_not_required, field_3_1_initial_near_miss_is_not_may_complete, intermediate_duties_near_miss_has_no_estimate_duty, field_type_of_incident_field_2_2_is_not_alphanumeric, field_type_of_incident_field_2_1_is_not_boolean_yes_or_no, refused_profile_is_not_determined]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
