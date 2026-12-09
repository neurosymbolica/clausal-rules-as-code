% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_content_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_content_dora_incident_report_content, [decide_dora_incident_report_content/2, dora_incident_report_content_status/2, dora_incident_report_content_checklist/2, dora_incident_report_content_decision_resolvable/1, dora_incident_report_content_status_values/1, incident_field_requirement/5, report_field_type/3, incident_report_duties/4, joint_submission_status/3, recurring_incidents_status/3, secure_channel_status/3, reclassification_status/3, outsourcing_notification_status/3, aggregated_reporting_status/3, cyber_threat_notification_duties/3, cyber_threat_field_requirement/4, report_information_requirement/4, report_information_items/3, alphanumeric/0, choice_single/0, choice_multiple/0, choice_multiple_iso_3166_country_codes/0, lei_code/0, iso_8601_utc_date_time/0, boolean_yes_or_no/0, numerical_integer/0, percentage/0, monetary/0, duration_days_hours_minutes/0, provide_estimated_values/0, no_reclassification_notification/0]).
:- use_module(m__eu_dora_incident_report_content_fixtures, [dora_incident_report_content_subject/1, dora_incident_report_content_profile_for/2, dora_incident_report_content_assess/2]).
:- use_module(m__eu_dora_incident_report_content_kernel, [dora_incident_report_content_input_problems/2]).

subject_status(Subject, Status) :-
    dora_incident_report_content_profile_for(Subject, Profile),
    dora_incident_report_content_status(Profile, Status).

subject_checklist_item(Subject, Name, Result) :-
    dora_incident_report_content_profile_for(Subject, Profile),
    dora_incident_report_content_checklist(Profile, Checklist),
    member(item(Name, Result, _Citations), Checklist).

has_checklist(Subject) :-
    dora_incident_report_content_profile_for(Subject, Profile),
    dora_incident_report_content_checklist(Profile, [_FirstItem|_OtherItems]).

has_one_verdict(Subject) :-
    findall(Verdict, dora_incident_report_content_assess(Subject, Verdict), Verdicts),
    length(Verdicts, 1).

has_known_status(Subject) :-
    subject_status(Subject, Status),
    dora_incident_report_content_status_values(StatusValues),
    member(Status, StatusValues).

test(every_subject_has_exactly_one_verdict) :-
    findall(Subject, dora_incident_report_content_subject(Subject), Subjects),
    length(Subjects, 12),
    maplist(has_one_verdict, Subjects).
test(every_subject_has_a_known_status) :-
    findall(Subject, dora_incident_report_content_subject(Subject), Subjects),
    maplist(has_known_status, Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, dora_incident_report_content_subject(Subject), Subjects),
    maplist(has_checklist, Subjects).
test(every_subject_is_resolvable) :-
    findall(Subject, dora_incident_report_content_subject(Subject), Subjects),
    findall(Profile, (member(Subject, Subjects), dora_incident_report_content_profile_for(Subject, Profile)), Profiles),
    maplist(dora_incident_report_content_decision_resolvable, Profiles).
test(baseline_is_obligations_determined) :-
    dora_incident_report_content_assess(baseline_all_obligations_determined, dora_incident_report_content_verdict(obligations_determined, [_|_])).
test(baseline_profile_has_no_input_problem) :-
    dora_incident_report_content_profile_for(baseline_all_obligations_determined, Profile),
    dora_incident_report_content_input_problems(Profile, []).
test(baseline_reclassification_is_notified) :-
    subject_checklist_item(baseline_all_obligations_determined, reclassification, notify_reclassification([incident_field_1_1, incident_field_2_10])).
test(baseline_outsourcing_is_notified) :-
    subject_checklist_item(baseline_all_obligations_determined, outsourcing_notification, inform_of_outsourcing([third_party_name, third_party_contact_details, third_party_identification_code])).
test(baseline_cyber_threat_duties) :-
    subject_checklist_item(baseline_all_obligations_determined, cyber_threat_notification, duties([use_annex_iii_template, follow_annex_iv_glossary, ensure_complete_and_accurate])).
test(baseline_excluded_type_bars_aggregation) :-
    subject_checklist_item(baseline_all_obligations_determined, aggregated_reporting, may_not_aggregate).
test(baseline_joint_submission_may_combine) :-
    subject_checklist_item(baseline_all_obligations_determined, joint_submission, may_combine).
test(baseline_uses_the_secure_channel) :-
    subject_checklist_item(baseline_all_obligations_determined, secure_channel, use_secure_electronic_channel).
test(baseline_checklist_items_carry_citations) :-
    subject_checklist_item(baseline_all_obligations_determined, recurring_incidents, provide_in_aggregated_form),
    dora_incident_report_content_profile_for(baseline_all_obligations_determined, Profile),
    dora_incident_report_content_checklist(Profile, Checklist),
    member(item(recurring_incidents, provide_in_aggregated_form, [cite(eu_reg_2025_302_art_3)]), Checklist).
test(unsure_cumulative_judgement_is_referred) :-
    subject_status(recurring_judgement_unsure, referred_to_lawyer).
test(the_referral_carries_its_pairs) :-
    subject_checklist_item(recurring_judgement_unsure, recurring_incidents, needs_legal_review(open_textured(recurring_incidents_cumulatively_meet_major_conditions, cite(eu_reg_2025_302_art_3)), [inputs_relied_on([providing_information_on_non_major_recurring_incidents - true, recurring_incidents_cumulatively_meet_major_conditions - unsure])])).
test(settled_false_judgement_control_is_determined) :-
    subject_status(recurring_judgement_settled_false, obligations_determined).
test(settled_false_judgement_has_no_aggregation_duty) :-
    subject_checklist_item(recurring_judgement_settled_false, recurring_incidents, no_aggregation_duty).
test(missing_cyber_threat_fact_is_facts_missing) :-
    subject_status(cyber_threat_fact_missing, facts_missing).
test(missing_cyber_threat_fact_names_its_key) :-
    subject_checklist_item(cyber_threat_fact_missing, cyber_threat_notification, indeterminate([notifying_significant_cyber_threat])).
test(cyber_threat_fact_given_false_control_is_determined) :-
    subject_status(cyber_threat_fact_given_false, obligations_determined).
test(cyber_threat_fact_given_false_lays_no_duty) :-
    subject_checklist_item(cyber_threat_fact_given_false, cyber_threat_notification, no_cyber_threat_template_duty).
test(missing_fact_before_referral_is_facts_missing) :-
    subject_status(missing_fact_before_referral, facts_missing).
test(missing_fact_before_referral_names_the_fact) :-
    subject_checklist_item(missing_fact_before_referral, recurring_incidents, indeterminate([providing_information_on_non_major_recurring_incidents])).
test(unsure_fact_rejects_the_profile) :-
    dora_incident_report_content_assess(fact_key_given_unsure, dora_incident_report_content_verdict(profile_rejected, [])).
test(unsure_fact_is_wrong_type) :-
    dora_incident_report_content_profile_for(fact_key_given_unsure, Profile),
    dora_incident_report_content_input_problems(Profile, [wrong_type(time_limits_met)]).
test(duplicate_key_rejects_the_profile) :-
    subject_status(duplicate_key_profile, profile_rejected).
test(duplicate_key_is_named_once) :-
    dora_incident_report_content_profile_for(duplicate_key_profile, Profile),
    dora_incident_report_content_input_problems(Profile, [duplicate_key(time_limits_met)]).
test(rejected_checklist_carries_the_problems) :-
    subject_checklist_item(duplicate_key_profile, input_check, input_problems([duplicate_key(time_limits_met)])).
test(aggregation_permitted_may_aggregate) :-
    subject_checklist_item(aggregation_permitted, aggregated_reporting, may_aggregate).
test(aggregation_permitted_is_determined) :-
    subject_status(aggregation_permitted, obligations_determined).
test(missed_time_limits_may_not_combine) :-
    subject_checklist_item(joint_submission_time_limits_missed, joint_submission, may_not_combine).
test(unable_then_able_resubmits) :-
    subject_checklist_item(secure_channel_resubmission, secure_channel, resubmit_through_secure_electronic_channel).
test(unable_then_able_is_determined) :-
    subject_status(secure_channel_resubmission, obligations_determined).
test(absent_channel_ability_is_named_first) :-
    subject_checklist_item(secure_channel_ability_absent, secure_channel, indeterminate([able_to_use_secure_electronic_channel])).
test(absent_channel_ability_is_facts_missing) :-
    subject_status(secure_channel_ability_absent, facts_missing).
test(field_two_six_required_when_threshold_met) :-
    dora_incident_report_content_profile_for(baseline_all_obligations_determined, Profile),
    incident_field_requirement(Profile, intermediate_report, incident_field_2_6, required, [cite(eu_reg_2025_302_art_1_1), cite(eu_reg_2025_302_art_1_1_b), cite(eu_reg_2025_302_art_1_5), cite(eu_reg_2025_302_annex_i_2_6), cite(eu_reg_2025_302_annex_ii_2_6)]).
test(field_three_twenty_one_not_required_when_no_data_losses) :-
    dora_incident_report_content_profile_for(baseline_all_obligations_determined, Profile),
    incident_field_requirement(Profile, final_report, incident_field_3_21, not_required, _).
test(field_four_one_may_be_completed_early) :-
    incident_field_requirement([], initial_notification, incident_field_4_1, may_complete_where_information_held, _).
test(field_requirement_has_one_answer) :-
    findall(Result, incident_field_requirement([], initial_notification, incident_field_4_1, Result, _), Results),
    length(Results, 1).
test(currency_field_type) :-
    report_field_type(incident_field_1_15, choice_iso_4217_currency_code, [cite(eu_reg_2025_302_art_1_5), cite(eu_reg_2025_302_annex_ii_1_15)]).
test(intermediate_report_duties_on_the_baseline) :-
    dora_incident_report_content_profile_for(baseline_all_obligations_determined, Profile),
    incident_report_duties(Profile, intermediate_report, duties([use_annex_i_template, complete_required_fields, ensure_complete_and_accurate, update_previously_provided_information, follow_annex_ii_glossary, submit_individual_report_on_request]), _).
test(cyber_threat_field_eleven_not_required_on_the_baseline) :-
    dora_incident_report_content_profile_for(baseline_all_obligations_determined, Profile),
    cyber_threat_field_requirement(Profile, cyber_threat_field_11, not_required, _).
test(cyber_threat_field_ten_required_on_the_baseline) :-
    dora_incident_report_content_profile_for(baseline_all_obligations_determined, Profile),
    cyber_threat_field_requirement(Profile, cyber_threat_field_10, required, _).
test(origin_not_named_for_the_intermediate_report) :-
    report_information_requirement(intermediate_report, origin_of_incident, not_named_for_this_document, Citations),
    Citations == [cite(eu_reg_2025_301_art_1), cite(eu_reg_2025_301_art_3)].
test(origin_named_for_the_initial_notification) :-
    report_information_requirement(initial_notification, origin_of_incident, required_where_available, [cite(eu_reg_2025_301_art_2), cite(eu_reg_2025_301_art_2_g)]).
test(voluntary_notification_has_ten_items) :-
    report_information_items(voluntary_notification, items(List), _),
    length(List, 10).
test(intermediate_report_items_are_a_minimum_of_nineteen) :-
    report_information_items(intermediate_report, minimum_items(List), _),
    length(List, 19).
test(joint_submission_status_may_combine) :-
    joint_submission_status([attribute(time_limits_met, true), attribute(regular_activities_recovered, true)], may_combine, [cite(eu_reg_2025_302_art_2)]).
test(joint_submission_status_may_not_combine) :-
    joint_submission_status([attribute(time_limits_met, false)], may_not_combine, [cite(eu_reg_2025_302_art_2)]).
test(joint_submission_status_names_the_time_limits) :-
    joint_submission_status([], indeterminate([time_limits_met]), []).
test(joint_submission_status_rejects_a_bad_profile) :-
    joint_submission_status(profile_term, input_problems([wrong_type(profile)]), []).
test(joint_submission_status_has_one_answer) :-
    findall(Result, joint_submission_status([attribute(time_limits_met, true), attribute(regular_activities_recovered, true)], Result, _), Results),
    length(Results, 1).
test(recurring_incidents_status_provide_in_aggregated_form) :-
    recurring_incidents_status([attribute(providing_information_on_non_major_recurring_incidents, true), attribute(recurring_incidents_cumulatively_meet_major_conditions, true)], provide_in_aggregated_form, [cite(eu_reg_2025_302_art_3)]).
test(recurring_incidents_status_no_aggregation_duty) :-
    recurring_incidents_status([attribute(providing_information_on_non_major_recurring_incidents, false)], no_aggregation_duty, [cite(eu_reg_2025_302_art_3)]).
test(recurring_incidents_status_refers_an_unsure_judgement) :-
    recurring_incidents_status([attribute(providing_information_on_non_major_recurring_incidents, true), attribute(recurring_incidents_cumulatively_meet_major_conditions, unsure)], needs_legal_review(open_textured(recurring_incidents_cumulatively_meet_major_conditions, cite(eu_reg_2025_302_art_3)), [inputs_relied_on([providing_information_on_non_major_recurring_incidents - true, recurring_incidents_cumulatively_meet_major_conditions - unsure])]), []).
test(recurring_incidents_status_names_the_judgement) :-
    recurring_incidents_status([attribute(providing_information_on_non_major_recurring_incidents, true)], indeterminate([recurring_incidents_cumulatively_meet_major_conditions]), []).
test(secure_channel_status_use_the_channel) :-
    secure_channel_status([attribute(able_to_use_secure_electronic_channel, true)], use_secure_electronic_channel, [cite(eu_reg_2025_302_art_4_1)]).
test(secure_channel_status_inform_by_other_means) :-
    secure_channel_status([attribute(able_to_use_secure_electronic_channel, false), attribute(competent_authority_requires_resubmission, false)], inform_through_other_agreed_secure_means, [cite(eu_reg_2025_302_art_4_1), cite(eu_reg_2025_302_art_4_2)]).
test(secure_channel_status_resubmit) :-
    secure_channel_status([attribute(able_to_use_secure_electronic_channel, false), attribute(competent_authority_requires_resubmission, true), attribute(now_able_to_use_secure_electronic_channel, true)], resubmit_through_secure_electronic_channel, _).
test(secure_channel_status_names_the_ability) :-
    secure_channel_status([], indeterminate([able_to_use_secure_electronic_channel]), []).
test(reclassification_status_notifies) :-
    reclassification_status([attribute(incident_previously_reported_as_major, true), attribute(entity_concluded_criteria_never_fulfilled, true)], notify_reclassification([incident_field_1_1, incident_field_2_10]), [cite(eu_reg_2025_302_art_5)]).
test(reclassification_status_no_notification) :-
    reclassification_status([attribute(incident_previously_reported_as_major, false)], no_reclassification_notification, [cite(eu_reg_2025_302_art_5)]).
test(reclassification_status_names_the_conclusion) :-
    reclassification_status([attribute(incident_previously_reported_as_major, true)], indeterminate([entity_concluded_criteria_never_fulfilled]), []).
test(no_reclassification_notification_is_a_result_atom) :-
    no_reclassification_notification.
test(outsourcing_notification_status_inform_of_outsourcing) :-
    outsourcing_notification_status([attribute(reporting_obligation_outsourced, true)], inform_of_outsourcing([third_party_name, third_party_contact_details, third_party_identification_code]), [cite(eu_reg_2025_302_art_6_1), cite(eu_reg_2025_302_art_6_2)]).
test(outsourcing_notification_status_inform_of_end) :-
    outsourcing_notification_status([attribute(reporting_obligation_outsourced, false), attribute(outsourcing_ended, true)], inform_of_end_of_outsourcing, [cite(eu_reg_2025_302_art_6_3)]).
test(outsourcing_notification_status_no_notification) :-
    outsourcing_notification_status([attribute(reporting_obligation_outsourced, false), attribute(outsourcing_ended, false)], no_outsourcing_notification, [cite(eu_reg_2025_302_art_6_1), cite(eu_reg_2025_302_art_6_3)]).
test(outsourcing_notification_status_names_the_outsourcing) :-
    outsourcing_notification_status([attribute(outsourcing_ended, true)], indeterminate([reporting_obligation_outsourced]), []).
test(aggregated_reporting_status_may_aggregate) :-
    aggregated_reporting_status([attribute(provider_reporting_obligations_outsourced, true), attribute(incident_originates_from_third_party_ict_service_provider, true), attribute(provider_serves_more_than_one_entity_or_group, true), attribute(classified_major_by_each_covered_entity, true), attribute(affected_entities_in_single_member_state, true), attribute(covered_entities_supervised_by_same_authority, true), attribute(authorities_explicitly_permitted_aggregation, true), attribute(covered_entities_include_excluded_type, false)], may_aggregate, _).
test(aggregated_reporting_status_may_not_aggregate) :-
    aggregated_reporting_status([attribute(authorities_explicitly_permitted_aggregation, false)], may_not_aggregate, [cite(eu_reg_2025_302_art_7_1), cite(eu_reg_2025_302_art_7_1_a), cite(eu_reg_2025_302_art_7_1_b), cite(eu_reg_2025_302_art_7_1_c), cite(eu_reg_2025_302_art_7_1_d), cite(eu_reg_2025_302_art_7_1_e), cite(eu_reg_2025_302_art_7_2)]).
test(aggregated_reporting_status_names_the_first_key) :-
    aggregated_reporting_status([], indeterminate([provider_reporting_obligations_outsourced]), []).
test(cyber_threat_notification_duties_when_notifying) :-
    cyber_threat_notification_duties([attribute(notifying_significant_cyber_threat, true)], duties([use_annex_iii_template, follow_annex_iv_glossary, ensure_complete_and_accurate]), [cite(eu_reg_2025_302_art_8_1), cite(eu_reg_2025_302_art_8_2)]).
test(cyber_threat_notification_duties_when_not_notifying) :-
    cyber_threat_notification_duties([attribute(notifying_significant_cyber_threat, false)], no_cyber_threat_template_duty, [cite(eu_reg_2025_302_art_8_1)]).
test(cyber_threat_notification_duties_names_its_key) :-
    cyber_threat_notification_duties([], indeterminate([notifying_significant_cyber_threat]), []).
test(field_type_alphanumeric) :-
    alphanumeric,
    report_field_type(incident_field_1_2, alphanumeric, _).
test(field_type_choice_single) :-
    choice_single,
    report_field_type(incident_field_1_1, choice_single, _).
test(field_type_choice_multiple) :-
    choice_multiple,
    report_field_type(incident_field_1_4, choice_multiple, _).
test(field_type_choice_multiple_iso_3166_country_codes) :-
    choice_multiple_iso_3166_country_codes,
    report_field_type(incident_field_2_6, choice_multiple_iso_3166_country_codes, _).
test(field_type_lei_code) :-
    lei_code,
    report_field_type(incident_field_1_6, lei_code, _).
test(field_type_iso_8601_utc_date_time) :-
    iso_8601_utc_date_time,
    report_field_type(incident_field_2_2, iso_8601_utc_date_time, _).
test(field_type_boolean_yes_or_no) :-
    boolean_yes_or_no,
    report_field_type(incident_field_2_9, boolean_yes_or_no, _).
test(field_type_numerical_integer) :-
    numerical_integer,
    report_field_type(incident_field_3_4, numerical_integer, _).
test(field_type_percentage) :-
    percentage,
    report_field_type(incident_field_3_5, percentage, _).
test(field_type_monetary) :-
    monetary,
    report_field_type(incident_field_3_11, monetary, _).
test(field_type_duration_days_hours_minutes) :-
    duration_days_hours_minutes,
    report_field_type(incident_field_3_16, duration_days_hours_minutes, _).
test(provide_estimated_values_when_accurate_data_missing) :-
    provide_estimated_values,
    incident_report_duties([attribute(accurate_data_available, false), attribute(previously_provided_information_changed, false), attribute(competent_authority_requested_individual_report, false)], intermediate_report, duties([use_annex_i_template, complete_required_fields, ensure_complete_and_accurate, provide_estimated_values, follow_annex_ii_glossary]), _).
test(no_estimated_values_when_accurate_data_available) :-
    incident_report_duties([attribute(accurate_data_available, true), attribute(competent_authority_requested_individual_report, false)], initial_notification, duties([use_annex_i_template, complete_required_fields, ensure_complete_and_accurate, follow_annex_ii_glossary]), _).
test(provenance_is_a_data_term) :-
    Term = provenance(recurring_incidents_status, [cite(eu_reg_2025_302_art_3)]),
    Term = provenance(Clause, Citations),
    Clause == recurring_incidents_status,
    Citations == [cite(eu_reg_2025_302_art_3)].

test(baseline_is_not_facts_missing, fail) :-
    subject_status(baseline_all_obligations_determined, facts_missing).
test(unsure_cumulative_judgement_is_not_determined, fail) :-
    subject_status(recurring_judgement_unsure, obligations_determined).
test(settled_false_judgement_control_is_not_referred, fail) :-
    subject_status(recurring_judgement_settled_false, referred_to_lawyer).
test(cyber_threat_fact_given_false_control_is_not_missing, fail) :-
    subject_status(cyber_threat_fact_given_false, facts_missing).
test(missing_fact_before_referral_is_not_referred, fail) :-
    subject_status(missing_fact_before_referral, referred_to_lawyer).
test(unsure_judgement_control_is_not_rejected, fail) :-
    subject_status(recurring_judgement_unsure, profile_rejected).
test(aggregation_permitted_is_not_barred, fail) :-
    subject_checklist_item(aggregation_permitted, aggregated_reporting, may_not_aggregate).
test(missed_time_limits_do_not_combine, fail) :-
    subject_checklist_item(joint_submission_time_limits_missed, joint_submission, may_combine).
test(absent_channel_ability_is_not_determined, fail) :-
    subject_status(secure_channel_ability_absent, obligations_determined).
test(field_three_twenty_one_not_required_is_not_required_answer, fail) :-
    dora_incident_report_content_profile_for(baseline_all_obligations_determined, Profile),
    incident_field_requirement(Profile, final_report, incident_field_3_21, required, _).
test(joint_submission_status_missed_limits_do_not_combine, fail) :-
    joint_submission_status([attribute(time_limits_met, false)], may_combine, _).
test(recurring_incidents_status_not_providing_is_not_aggregated, fail) :-
    recurring_incidents_status([attribute(providing_information_on_non_major_recurring_incidents, false)], provide_in_aggregated_form, _).
test(secure_channel_status_unable_does_not_use_the_channel, fail) :-
    secure_channel_status([attribute(able_to_use_secure_electronic_channel, false), attribute(competent_authority_requires_resubmission, false)], use_secure_electronic_channel, _).
test(reclassification_status_not_reported_is_not_notified, fail) :-
    reclassification_status([attribute(incident_previously_reported_as_major, false)], notify_reclassification(_), _).
test(outsourcing_notification_status_no_notification_is_not_end, fail) :-
    outsourcing_notification_status([attribute(reporting_obligation_outsourced, false), attribute(outsourcing_ended, false)], inform_of_end_of_outsourcing, _).
test(aggregated_reporting_status_not_permitted_does_not_aggregate, fail) :-
    aggregated_reporting_status([attribute(authorities_explicitly_permitted_aggregation, false)], may_aggregate, _).
test(cyber_threat_notification_duties_not_notifying_has_no_duties, fail) :-
    cyber_threat_notification_duties([attribute(notifying_significant_cyber_threat, false)], duties(_), _).
test(field_type_of_field_three_four_is_not_percentage, fail) :-
    report_field_type(incident_field_3_4, percentage, _).

cp_test_names([every_subject_has_exactly_one_verdict, every_subject_has_a_known_status, every_subject_has_a_non_empty_checklist, every_subject_is_resolvable, baseline_is_obligations_determined, baseline_profile_has_no_input_problem, baseline_reclassification_is_notified, baseline_outsourcing_is_notified, baseline_cyber_threat_duties, baseline_excluded_type_bars_aggregation, baseline_joint_submission_may_combine, baseline_uses_the_secure_channel, baseline_checklist_items_carry_citations, unsure_cumulative_judgement_is_referred, the_referral_carries_its_pairs, settled_false_judgement_control_is_determined, settled_false_judgement_has_no_aggregation_duty, missing_cyber_threat_fact_is_facts_missing, missing_cyber_threat_fact_names_its_key, cyber_threat_fact_given_false_control_is_determined, cyber_threat_fact_given_false_lays_no_duty, missing_fact_before_referral_is_facts_missing, missing_fact_before_referral_names_the_fact, unsure_fact_rejects_the_profile, unsure_fact_is_wrong_type, duplicate_key_rejects_the_profile, duplicate_key_is_named_once, rejected_checklist_carries_the_problems, aggregation_permitted_may_aggregate, aggregation_permitted_is_determined, missed_time_limits_may_not_combine, unable_then_able_resubmits, unable_then_able_is_determined, absent_channel_ability_is_named_first, absent_channel_ability_is_facts_missing, field_two_six_required_when_threshold_met, field_three_twenty_one_not_required_when_no_data_losses, field_four_one_may_be_completed_early, field_requirement_has_one_answer, currency_field_type, intermediate_report_duties_on_the_baseline, cyber_threat_field_eleven_not_required_on_the_baseline, cyber_threat_field_ten_required_on_the_baseline, origin_not_named_for_the_intermediate_report, origin_named_for_the_initial_notification, voluntary_notification_has_ten_items, intermediate_report_items_are_a_minimum_of_nineteen, joint_submission_status_may_combine, joint_submission_status_may_not_combine, joint_submission_status_names_the_time_limits, joint_submission_status_rejects_a_bad_profile, joint_submission_status_has_one_answer, recurring_incidents_status_provide_in_aggregated_form, recurring_incidents_status_no_aggregation_duty, recurring_incidents_status_refers_an_unsure_judgement, recurring_incidents_status_names_the_judgement, secure_channel_status_use_the_channel, secure_channel_status_inform_by_other_means, secure_channel_status_resubmit, secure_channel_status_names_the_ability, reclassification_status_notifies, reclassification_status_no_notification, reclassification_status_names_the_conclusion, no_reclassification_notification_is_a_result_atom, outsourcing_notification_status_inform_of_outsourcing, outsourcing_notification_status_inform_of_end, outsourcing_notification_status_no_notification, outsourcing_notification_status_names_the_outsourcing, aggregated_reporting_status_may_aggregate, aggregated_reporting_status_may_not_aggregate, aggregated_reporting_status_names_the_first_key, cyber_threat_notification_duties_when_notifying, cyber_threat_notification_duties_when_not_notifying, cyber_threat_notification_duties_names_its_key, field_type_alphanumeric, field_type_choice_single, field_type_choice_multiple, field_type_choice_multiple_iso_3166_country_codes, field_type_lei_code, field_type_iso_8601_utc_date_time, field_type_boolean_yes_or_no, field_type_numerical_integer, field_type_percentage, field_type_monetary, field_type_duration_days_hours_minutes, provide_estimated_values_when_accurate_data_missing, no_estimated_values_when_accurate_data_available, provenance_is_a_data_term]).
cp_test_fail_names([baseline_is_not_facts_missing, unsure_cumulative_judgement_is_not_determined, settled_false_judgement_control_is_not_referred, cyber_threat_fact_given_false_control_is_not_missing, missing_fact_before_referral_is_not_referred, unsure_judgement_control_is_not_rejected, aggregation_permitted_is_not_barred, missed_time_limits_do_not_combine, absent_channel_ability_is_not_determined, field_three_twenty_one_not_required_is_not_required_answer, joint_submission_status_missed_limits_do_not_combine, recurring_incidents_status_not_providing_is_not_aggregated, secure_channel_status_unable_does_not_use_the_channel, reclassification_status_not_reported_is_not_notified, outsourcing_notification_status_no_notification_is_not_end, aggregated_reporting_status_not_permitted_does_not_aggregate, cyber_threat_notification_duties_not_notifying_has_no_duties, field_type_of_field_three_four_is_not_percentage]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
