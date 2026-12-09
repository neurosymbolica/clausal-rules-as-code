% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_content_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_incident_report_content_dora_incident_report_content, [decide_dora_incident_report_content/2, dora_incident_report_content_status/2, incident_field_requirement/5, report_field_type/3, incident_report_duties/4, reclassification_status/3, outsourcing_notification_status/3, report_information_items/3]).
:- use_module(m__eu_dora_incident_report_content_fixtures, [dora_incident_report_content_profile_for/2]).

test(the_baseline_profile_yields_exactly_one_status) :-
    dora_incident_report_content_profile_for(baseline_all_obligations_determined, Profile),
    findall(Status, dora_incident_report_content_status(Profile, Status), Statuses),
    Statuses == [obligations_determined].
test(the_verdict_carries_a_citation) :-
    dora_incident_report_content_profile_for(baseline_all_obligations_determined, Profile),
    decide_dora_incident_report_content(Profile, dora_incident_report_content_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(a_rejected_profile_carries_no_citation) :-
    dora_incident_report_content_profile_for(duplicate_key_profile, Profile),
    decide_dora_incident_report_content(Profile, Verdict),
    Verdict == dora_incident_report_content_verdict(profile_rejected, []).
test(field_requirement_reads_out_one_answer) :-
    findall(Result - Citations, incident_field_requirement([], intermediate_report, incident_field_3_2, Result, Citations), Answers),
    Answers = [required - _].
test(field_requirement_reads_out_the_missing_key) :-
    findall(Result, incident_field_requirement([], final_report, incident_field_4_15, Result, _), Results),
    Results == [indeterminate([major_incident_comprises_recurring_incidents])].
test(cyber_threat_field_types_read_out_in_order) :-
    Fields = [cyber_threat_field_1, cyber_threat_field_2, cyber_threat_field_3, cyber_threat_field_4, cyber_threat_field_5, cyber_threat_field_6, cyber_threat_field_7, cyber_threat_field_8, cyber_threat_field_9, cyber_threat_field_10, cyber_threat_field_11, cyber_threat_field_12, cyber_threat_field_13, cyber_threat_field_14, cyber_threat_field_15, cyber_threat_field_16, cyber_threat_field_17, cyber_threat_field_18, cyber_threat_field_19, cyber_threat_field_20],
    findall(Type, (member(Field, Fields), report_field_type(Field, Type, _)), Types),
    Types == [alphanumeric, alphanumeric, choice_multiple, alphanumeric, lei_code, alphanumeric, alphanumeric, alphanumeric, alphanumeric, alphanumeric, alphanumeric, iso_8601_utc_date_time, alphanumeric, alphanumeric, choice_multiple, choice_single, alphanumeric, alphanumeric, alphanumeric, alphanumeric].
test(intermediate_duties_read_out_in_order) :-
    findall(Result, incident_report_duties([attribute(accurate_data_available, false), attribute(previously_provided_information_changed, true), attribute(competent_authority_requested_individual_report, true)], intermediate_report, Result, _), Results),
    Results == [duties([use_annex_i_template, complete_required_fields, ensure_complete_and_accurate, provide_estimated_values, update_previously_provided_information, follow_annex_ii_glossary, submit_individual_report_on_request])].
test(reclassification_fields_read_out_in_order) :-
    findall(Result, reclassification_status([attribute(incident_previously_reported_as_major, true), attribute(entity_concluded_criteria_never_fulfilled, true)], Result, _), Results),
    Results == [notify_reclassification([incident_field_1_1, incident_field_2_10])].
test(outsourcing_items_read_out_in_order) :-
    findall(Result, outsourcing_notification_status([attribute(reporting_obligation_outsourced, true)], Result, _), Results),
    Results == [inform_of_outsourcing([third_party_name, third_party_contact_details, third_party_identification_code])].
test(final_report_items_read_out) :-
    findall(Result - Citations, report_information_items(final_report, Result, Citations), [Result - Citations]),
    Result == items([item(type_of_submission, required), item(financial_entity_name_lei_code_and_type, required), item(submitting_entity_name_and_identification_code, required), item(covered_financial_entities_names_and_lei_codes, required_where_applicable), item(contact_details_of_persons_responsible_for_communication, required), item(parent_undertaking_of_group_identification, required_where_applicable), item(currency_of_amounts, required_where_applicable), item(root_causes, required), item(resolution_and_root_cause_addressed_dates_and_times, required), item(resolution_of_incident, required), item(information_relevant_for_resolution_authorities, required_where_applicable), item(costs_losses_and_financial_recoveries, required), item(recurring_incidents_information, required_where_applicable)]),
    clausal_msort(Citations, SortedCitations),
    clausal_msort([cite(eu_reg_2025_301_art_1), cite(eu_reg_2025_301_art_4), cite(eu_reg_2025_301_art_1_a), cite(eu_reg_2025_301_art_1_b), cite(eu_reg_2025_301_art_1_c), cite(eu_reg_2025_301_art_1_d), cite(eu_reg_2025_301_art_1_e), cite(eu_reg_2025_301_art_1_f), cite(eu_reg_2025_301_art_1_g), cite(eu_reg_2025_301_art_4_a), cite(eu_reg_2025_301_art_4_b), cite(eu_reg_2025_301_art_4_c), cite(eu_reg_2025_301_art_4_d), cite(eu_reg_2025_301_art_4_e), cite(eu_reg_2025_301_art_4_f)], SortedCitations).
test(voluntary_notification_items_read_out) :-
    report_information_items(voluntary_notification, Result, _),
    Result == items([item(general_information_about_notifying_financial_entity, required), item(cyber_threat_detection_date_time_and_other_timestamps, required), item(description_of_cyber_threat, required), item(potential_impact_of_cyber_threat, required), item(classification_criteria_that_would_have_triggered_major_incident_report, required), item(cyber_threat_status_and_changes_in_threat_activity, required), item(actions_taken_to_prevent_materialisation, required_where_applicable), item(notification_of_cyber_threat_to_other_entities_or_authorities, required), item(information_on_indicators_of_compromise, required_where_applicable), item(any_other_relevant_information, required_where_available)]).
test(minimum_lists_have_their_lengths) :-
    report_information_items(initial_notification, minimum_items(InitialList), _),
    report_information_items(intermediate_report, minimum_items(IntermediateList), _),
    length(InitialList, 17),
    length(IntermediateList, 19).

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, a_rejected_profile_carries_no_citation, field_requirement_reads_out_one_answer, field_requirement_reads_out_the_missing_key, cyber_threat_field_types_read_out_in_order, intermediate_duties_read_out_in_order, reclassification_fields_read_out_in_order, outsourcing_items_read_out_in_order, final_report_items_read_out, voluntary_notification_items_read_out, minimum_lists_have_their_lengths]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
