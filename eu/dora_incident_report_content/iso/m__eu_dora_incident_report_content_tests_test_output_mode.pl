% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_content_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_content_dora_incident_report_content, [decide_dora_incident_report_content/2, dora_incident_report_content_status/2, dora_incident_report_content_checklist/2, incident_field_requirement/5, report_field_type/3, incident_report_duties/4, joint_submission_status/3, recurring_incidents_status/3, secure_channel_status/3, reclassification_status/3, outsourcing_notification_status/3, aggregated_reporting_status/3, cyber_threat_notification_duties/3, cyber_threat_field_requirement/4]).
:- use_module(m__eu_dora_incident_report_content_fixtures, [dora_incident_report_content_profile_for/2]).

all_field_atoms([incident_field_1_1, incident_field_1_2, incident_field_1_3, incident_field_1_4, incident_field_1_5, incident_field_1_6, incident_field_1_7, incident_field_1_8, incident_field_1_9, incident_field_1_10, incident_field_1_11, incident_field_1_12, incident_field_1_13, incident_field_1_14, incident_field_1_15, incident_field_2_1, incident_field_2_2, incident_field_2_3, incident_field_2_4, incident_field_2_5, incident_field_2_6, incident_field_2_7, incident_field_2_8, incident_field_2_9, incident_field_2_10, incident_field_3_1, incident_field_3_2, incident_field_3_3, incident_field_3_4, incident_field_3_5, incident_field_3_6, incident_field_3_7, incident_field_3_8, incident_field_3_9, incident_field_3_10, incident_field_3_11, incident_field_3_12, incident_field_3_13, incident_field_3_14, incident_field_3_15, incident_field_3_16, incident_field_3_17, incident_field_3_18, incident_field_3_19, incident_field_3_20, incident_field_3_21, incident_field_3_22, incident_field_3_23, incident_field_3_24, incident_field_3_25, incident_field_3_26, incident_field_3_27, incident_field_3_28, incident_field_3_29, incident_field_3_30, incident_field_3_31, incident_field_3_32, incident_field_3_33, incident_field_3_34, incident_field_3_35, incident_field_4_1, incident_field_4_2, incident_field_4_3, incident_field_4_4, incident_field_4_5, incident_field_4_6, incident_field_4_7, incident_field_4_8, incident_field_4_9, incident_field_4_10, incident_field_4_11, incident_field_4_12, incident_field_4_13, incident_field_4_14, incident_field_4_15, incident_field_4_16, cyber_threat_field_1, cyber_threat_field_2, cyber_threat_field_3, cyber_threat_field_4, cyber_threat_field_5, cyber_threat_field_6, cyber_threat_field_7, cyber_threat_field_8, cyber_threat_field_9, cyber_threat_field_10, cyber_threat_field_11, cyber_threat_field_12, cyber_threat_field_13, cyber_threat_field_14, cyber_threat_field_15, cyber_threat_field_16, cyber_threat_field_17, cyber_threat_field_18, cyber_threat_field_19, cyber_threat_field_20]).

field_type_atom(alphanumeric).
field_type_atom(choice_single).
field_type_atom(choice_multiple).
field_type_atom(choice_multiple_iso_3166_country_codes).
field_type_atom(choice_iso_4217_currency_code).
field_type_atom(lei_code).
field_type_atom(iso_8601_utc_date_time).
field_type_atom(boolean_yes_or_no).
field_type_atom(numerical_integer).
field_type_atom(percentage).
field_type_atom(monetary).
field_type_atom(duration_days_hours_minutes).

one_field_type(Field) :-
    findall(Type - Citations, report_field_type(Field, Type, Citations), [FieldType - [cite(_), cite(_)]]),
    field_type_atom(FieldType).

field_answers(Profile, ReportType, Field, Answers) :-
    findall(Result - Citations, incident_field_requirement(Profile, ReportType, Field, Result, Citations), Answers).

test(the_baseline_profile_yields_exactly_one_status) :-
    dora_incident_report_content_profile_for(settled_baseline, Profile),
    findall(Status, dora_incident_report_content_status(Profile, Status), Statuses),
    Statuses == [determined].
test(the_verdict_carries_a_citation) :-
    dora_incident_report_content_profile_for(settled_baseline, Profile),
    decide_dora_incident_report_content(Profile, dora_incident_report_content_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(the_checklist_has_seven_items) :-
    dora_incident_report_content_profile_for(settled_baseline, Profile),
    findall(Items, dora_incident_report_content_checklist(Profile, Items), [Checklist]),
    length(Checklist, 7).
test(every_field_has_exactly_one_type) :-
    all_field_atoms(Fields),
    length(Fields, 96),
    maplist(one_field_type, Fields).
test(field_type_spot_checks) :-
    report_field_type(incident_field_2_6, choice_multiple_iso_3166_country_codes, _),
    report_field_type(incident_field_2_9, boolean_yes_or_no, _),
    report_field_type(incident_field_3_4, numerical_integer, _),
    report_field_type(incident_field_3_5, percentage, _),
    report_field_type(incident_field_4_13, monetary, _),
    report_field_type(incident_field_2_2, iso_8601_utc_date_time, _),
    report_field_type(incident_field_1_6, lei_code, _),
    report_field_type(cyber_threat_field_16, choice_single, _),
    report_field_type(cyber_threat_field_3, choice_multiple, [cite(eu_reg_2025_302_art_8_1), cite(eu_reg_2025_302_annex_iv_3)]).
test(column_no_later_yes_may_complete) :-
    field_answers([], initial_notification, incident_field_3_2, Answers),
    Answers == [may_complete_where_information_held - [cite(eu_reg_2025_302_art_1_1), cite(eu_reg_2025_302_art_1_1_a), cite(eu_reg_2025_302_art_1_5), cite(eu_reg_2025_302_annex_i_3_2), cite(eu_reg_2025_302_annex_ii_3_2)]].
test(column_no_later_condition_false_not_required) :-
    field_answers([attribute(other_root_cause_type_selected, false)], intermediate_report, incident_field_4_4, Answers),
    Answers == [not_required - [cite(eu_reg_2025_302_art_1_1), cite(eu_reg_2025_302_art_1_1_b), cite(eu_reg_2025_302_art_1_5), cite(eu_reg_2025_302_annex_i_4_4), cite(eu_reg_2025_302_annex_ii_4_4)]].
test(column_yes_if_condition_true_required) :-
    field_answers([attribute(affected_entity_differs_from_submitting_entity, true)], initial_notification, incident_field_1_5, [required - _]).
test(final_unsure_judgement_is_referred) :-
    field_answers([attribute(risk_to_critical_functions_for_resolution, unsure)], final_report, incident_field_4_10, Answers),
    Answers == [needs_legal_review(open_textured(risk_to_critical_functions_for_resolution, cite(eu_reg_2025_302_annex_ii_4_10)), [inputs_relied_on([risk_to_critical_functions_for_resolution - unsure])]) - []].
test(initial_unsure_judgement_of_a_later_column_is_referred) :-
    field_answers([attribute(relevant_clients_or_financial_counterparts_threshold_met, unsure)], initial_notification, incident_field_3_8, Answers),
    Answers == [needs_legal_review(open_textured(relevant_clients_or_financial_counterparts_threshold_met, cite(eu_reg_2025_302_annex_ii_3_8)), [inputs_relied_on([relevant_clients_or_financial_counterparts_threshold_met - unsure])]) - []].
test(field_3_26_both_true_required) :-
    field_answers([attribute(cybersecurity_related_incident_type_selected, true), attribute(other_threat_technique_selected, true)], intermediate_report, incident_field_3_26, [required - _]).
test(field_3_26_both_true_initial_may_complete) :-
    field_answers([attribute(cybersecurity_related_incident_type_selected, true), attribute(other_threat_technique_selected, true)], initial_notification, incident_field_3_26, [may_complete_where_information_held - _]).
test(field_3_26_second_key_named) :-
    field_answers([attribute(cybersecurity_related_incident_type_selected, true)], final_report, incident_field_3_26, Answers),
    Answers == [indeterminate([other_threat_technique_selected]) - []].
test(field_3_26_other_false_decides_alone) :-
    field_answers([attribute(other_threat_technique_selected, false)], final_report, incident_field_3_26, [not_required - _]).
test(reclassification_requires_field_1_1) :-
    field_answers([attribute(time_limits_met, true)], major_incident_reclassified_as_non_major, incident_field_1_1, Answers),
    Answers == [required - [cite(eu_reg_2025_302_art_5), cite(eu_reg_2025_302_annex_i_1_1), cite(eu_reg_2025_302_annex_ii_1_1)]].
test(reclassification_reads_no_condition) :-
    field_answers([], major_incident_reclassified_as_non_major, incident_field_2_6, [not_named_for_reclassification - _]).
test(initial_duties_with_request) :-
    findall(Result - Citations, incident_report_duties([attribute(accurate_data_available, true), attribute(competent_authority_requested_individual_report, true)], initial_notification, Result, Citations), Answers),
    Answers == [duties([use_annex_i_template, complete_required_fields, ensure_complete_and_accurate, follow_annex_ii_glossary, submit_individual_report_on_request]) - [cite(eu_reg_2025_302_art_1_1), cite(eu_reg_2025_302_art_1_1_a), cite(eu_reg_2025_302_art_1_2), cite(eu_reg_2025_302_art_1_3), cite(eu_reg_2025_302_art_1_5), cite(eu_reg_2025_302_art_7_3)]].
test(intermediate_duties_name_the_first_missing_key) :-
    findall(Result, incident_report_duties([attribute(accurate_data_available, true), attribute(competent_authority_requested_individual_report, false)], intermediate_report, Result, _), Results),
    Results == [indeterminate([previously_provided_information_changed])].
test(final_duties_ignore_accurate_data) :-
    findall(Result, incident_report_duties([attribute(accurate_data_available, false)], final_report, Result, _), Results),
    Results == [indeterminate([previously_provided_information_changed])].
test(joint_empty_names_time_limits) :-
    findall(Result - Citations, joint_submission_status([], Result, Citations), Answers),
    Answers == [indeterminate([time_limits_met]) - []].
test(joint_both_alternatives_false_decide) :-
    findall(Result, joint_submission_status([attribute(regular_activities_recovered, false), attribute(root_cause_analysis_completed, false)], Result, _), Results),
    Results == [may_not_combine].
test(joint_time_true_names_recovery) :-
    findall(Result, joint_submission_status([attribute(time_limits_met, true)], Result, _), Results),
    Results == [indeterminate([regular_activities_recovered])].
test(joint_recovery_false_names_root_cause) :-
    findall(Result, joint_submission_status([attribute(time_limits_met, true), attribute(regular_activities_recovered, false)], Result, _), Results),
    Results == [indeterminate([root_cause_analysis_completed])].
test(recurring_false_decides_with_unsure_other) :-
    findall(Result - Citations, recurring_incidents_status([attribute(providing_information_on_non_major_recurring_incidents, false), attribute(recurring_incidents_cumulatively_meet_major_conditions, unsure)], Result, Citations), Answers),
    Answers == [no_aggregation_duty - [cite(eu_reg_2025_302_art_3)]].
test(recurring_names_the_judgement) :-
    findall(Result, recurring_incidents_status([attribute(providing_information_on_non_major_recurring_incidents, true)], Result, _), Results),
    Results == [indeterminate([recurring_incidents_cumulatively_meet_major_conditions])].
test(secure_unable_names_resubmission) :-
    findall(Result, secure_channel_status([attribute(able_to_use_secure_electronic_channel, false)], Result, _), Results),
    Results == [indeterminate([competent_authority_requires_resubmission])].
test(secure_now_unable_decides_alone) :-
    findall(Result - Citations, secure_channel_status([attribute(able_to_use_secure_electronic_channel, false), attribute(now_able_to_use_secure_electronic_channel, false)], Result, Citations), Answers),
    Answers == [inform_through_other_agreed_secure_means - [cite(eu_reg_2025_302_art_4_1), cite(eu_reg_2025_302_art_4_2)]].
test(secure_behind_keys_not_named_while_able_absent) :-
    findall(Result, secure_channel_status([attribute(competent_authority_requires_resubmission, true)], Result, _), Results),
    Results == [indeterminate([able_to_use_secure_electronic_channel])].
test(reclassification_empty_names_first_key) :-
    findall(Result, reclassification_status([], Result, _), Results),
    Results == [indeterminate([incident_previously_reported_as_major])].
test(reclassification_names_second_key) :-
    findall(Result, reclassification_status([attribute(incident_previously_reported_as_major, true)], Result, _), Results),
    Results == [indeterminate([entity_concluded_criteria_never_fulfilled])].
test(reclassification_second_false_decides_alone) :-
    findall(Result, reclassification_status([attribute(entity_concluded_criteria_never_fulfilled, false)], Result, _), Results),
    Results == [no_reclassification_notification].
test(outsourcing_true_decides_alone) :-
    findall(Result - Citations, outsourcing_notification_status([attribute(reporting_obligation_outsourced, true), attribute(outsourcing_ended, true)], Result, Citations), Answers),
    Answers == [inform_of_outsourcing([third_party_name, third_party_contact_details, third_party_identification_code]) - [cite(eu_reg_2025_302_art_6_1), cite(eu_reg_2025_302_art_6_2)]].
test(outsourcing_ended_is_behind) :-
    findall(Result, outsourcing_notification_status([attribute(outsourcing_ended, true)], Result, _), Results),
    Results == [indeterminate([reporting_obligation_outsourced])].
test(outsourcing_none) :-
    findall(Result - Citations, outsourcing_notification_status([attribute(reporting_obligation_outsourced, false), attribute(outsourcing_ended, false)], Result, Citations), Answers),
    Answers == [no_outsourcing_notification - [cite(eu_reg_2025_302_art_6_1), cite(eu_reg_2025_302_art_6_3)]].
test(aggregated_empty_names_first_key) :-
    findall(Result, aggregated_reporting_status([], Result, _), Results),
    Results == [indeterminate([provider_reporting_obligations_outsourced])].
test(aggregated_one_false_decides_alone) :-
    findall(Result, aggregated_reporting_status([attribute(classified_major_by_each_covered_entity, false)], Result, _), Results),
    Results == [may_not_aggregate].
test(cyber_duties_empty_names_key) :-
    findall(Result - Citations, cyber_threat_notification_duties([], Result, Citations), Answers),
    Answers == [indeterminate([notifying_significant_cyber_threat]) - []].
test(cyber_duties_true) :-
    findall(Result - Citations, cyber_threat_notification_duties([attribute(notifying_significant_cyber_threat, true)], Result, Citations), Answers),
    Answers == [duties([use_annex_iii_template, follow_annex_iv_glossary, ensure_complete_and_accurate]) - [cite(eu_reg_2025_302_art_8_1), cite(eu_reg_2025_302_art_8_2)]].
test(cyber_field_condition_true) :-
    findall(Result - Citations, cyber_threat_field_requirement([attribute(report_not_provided_by_affected_entity_directly, true)], cyber_threat_field_3, Result, Citations), Answers),
    Answers == [required - [cite(eu_reg_2025_302_art_8_1), cite(eu_reg_2025_302_annex_iii_3), cite(eu_reg_2025_302_annex_iv_3)]].
test(cyber_field_condition_false) :-
    findall(Result, cyber_threat_field_requirement([attribute(other_threat_information_available, false)], cyber_threat_field_20, Result, _), Results),
    Results == [not_required].
test(cyber_field_does_not_read_notifying) :-
    findall(Result, cyber_threat_field_requirement([attribute(notifying_significant_cyber_threat, false)], cyber_threat_field_1, Result, _), Results),
    Results == [required].

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, the_checklist_has_seven_items, every_field_has_exactly_one_type, field_type_spot_checks, column_no_later_yes_may_complete, column_no_later_condition_false_not_required, column_yes_if_condition_true_required, final_unsure_judgement_is_referred, initial_unsure_judgement_of_a_later_column_is_referred, field_3_26_both_true_required, field_3_26_both_true_initial_may_complete, field_3_26_second_key_named, field_3_26_other_false_decides_alone, reclassification_requires_field_1_1, reclassification_reads_no_condition, initial_duties_with_request, intermediate_duties_name_the_first_missing_key, final_duties_ignore_accurate_data, joint_empty_names_time_limits, joint_both_alternatives_false_decide, joint_time_true_names_recovery, joint_recovery_false_names_root_cause, recurring_false_decides_with_unsure_other, recurring_names_the_judgement, secure_unable_names_resubmission, secure_now_unable_decides_alone, secure_behind_keys_not_named_while_able_absent, reclassification_empty_names_first_key, reclassification_names_second_key, reclassification_second_false_decides_alone, outsourcing_true_decides_alone, outsourcing_ended_is_behind, outsourcing_none, aggregated_empty_names_first_key, aggregated_one_false_decides_alone, cyber_duties_empty_names_key, cyber_duties_true, cyber_field_condition_true, cyber_field_condition_false, cyber_field_does_not_read_notifying]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
