% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_content_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_content_dora_incident_report_content, [dora_incident_report_content_status/2, dora_incident_report_content_status_values/1, incident_field_requirement/5, report_field_type/3, incident_report_duties/4, joint_submission_status/3, cyber_threat_field_requirement/4, report_information_requirement/4, report_information_items/3]).
:- use_module(m__eu_dora_incident_report_content_fixtures, [dora_incident_report_content_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    dora_incident_report_content_profile_for(baseline_all_obligations_determined, Profile),
    dora_incident_report_content_status(Profile, obligations_determined).
test(referral_status_bound) :-
    dora_incident_report_content_profile_for(recurring_judgement_unsure, Profile),
    dora_incident_report_content_status(Profile, referred_to_lawyer).
test(missing_fact_status_bound) :-
    dora_incident_report_content_profile_for(cyber_threat_fact_missing, Profile),
    dora_incident_report_content_status(Profile, facts_missing).
test(missing_fact_comes_before_referral_bound) :-
    dora_incident_report_content_profile_for(missing_fact_before_referral, Profile),
    dora_incident_report_content_status(Profile, facts_missing).
test(unsure_fact_is_rejected_bound) :-
    dora_incident_report_content_profile_for(fact_key_given_unsure, Profile),
    dora_incident_report_content_status(Profile, profile_rejected).
test(duplicate_key_is_rejected_bound) :-
    dora_incident_report_content_profile_for(duplicate_key_profile, Profile),
    dora_incident_report_content_status(Profile, profile_rejected).
test(field_requirement_with_result_and_citations_bound) :-
    incident_field_requirement([], final_report, incident_field_4_1, required, [cite(eu_reg_2025_302_art_1_1), cite(eu_reg_2025_302_art_1_1_c), cite(eu_reg_2025_302_art_1_5), cite(eu_reg_2025_302_annex_i_4_1), cite(eu_reg_2025_302_annex_ii_4_1)]).
test(field_type_bound) :-
    report_field_type(incident_field_1_15, choice_iso_4217_currency_code, [cite(eu_reg_2025_302_art_1_5), cite(eu_reg_2025_302_annex_ii_1_15)]).
test(duties_bound) :-
    incident_report_duties([attribute(accurate_data_available, true), attribute(competent_authority_requested_individual_report, false)], initial_notification, duties([use_annex_i_template, complete_required_fields, ensure_complete_and_accurate, follow_annex_ii_glossary]), _).
test(information_requirement_bound) :-
    report_information_requirement(intermediate_report, threats_and_techniques_used_by_threat_actor, required_where_applicable, [cite(eu_reg_2025_301_art_3), cite(eu_reg_2025_301_art_3_f)]).
test(a_present_unread_key_changes_nothing) :-
    incident_field_requirement([attribute(time_limits_met, false), attribute(resolvability_affected, unsure)], initial_notification, incident_field_1_2, required, _).
test(an_unknown_key_is_refused) :-
    joint_submission_status([attribute(unlisted_key, 3)], input_problems([unknown_key(unlisted_key)]), []).
test(an_unbound_key_is_reported_as_given) :-
    joint_submission_status([attribute(Key, true)], input_problems([unknown_key(Reported)]), []),
    Reported == Key.
test(a_number_for_a_fact_is_wrong_type) :-
    cyber_threat_field_requirement([attribute(second_contact_name_available, 1)], cyber_threat_field_9, input_problems([wrong_type(second_contact_name_available)]), []).
test(a_partial_list_is_not_a_profile) :-
    incident_report_duties([attribute(time_limits_met, true)|_], final_report, input_problems([wrong_type(profile)]), []).
test(an_incident_field_is_not_a_cyber_threat_field) :-
    cyber_threat_field_requirement([], incident_field_1_1, input_problems([wrong_type(cyber_threat_field)]), []).
test(a_number_is_not_a_report_field) :-
    report_field_type(7, input_problems([wrong_type(report_field)]), []).
test(a_profile_key_is_not_an_information_item) :-
    report_information_requirement(final_report, time_limits_met, input_problems([wrong_type(information_item)]), []).
test(an_unbound_document_is_at_fault) :-
    report_information_items(_, input_problems([wrong_type(document)]), []).
test(the_reclassification_type_is_not_a_document) :-
    report_information_requirement(major_incident_reclassified_as_non_major, type_of_submission, input_problems([wrong_type(document)]), []).

test(every_other_bound_status_is_rejected, fail) :-
    dora_incident_report_content_profile_for(baseline_all_obligations_determined, Profile),
    dora_incident_report_content_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, obligations_determined),
    dora_incident_report_content_status(Profile, Other).

cp_test_names([status_holds_with_the_verdict_bound, referral_status_bound, missing_fact_status_bound, missing_fact_comes_before_referral_bound, unsure_fact_is_rejected_bound, duplicate_key_is_rejected_bound, field_requirement_with_result_and_citations_bound, field_type_bound, duties_bound, information_requirement_bound, a_present_unread_key_changes_nothing, an_unknown_key_is_refused, an_unbound_key_is_reported_as_given, a_number_for_a_fact_is_wrong_type, a_partial_list_is_not_a_profile, an_incident_field_is_not_a_cyber_threat_field, a_number_is_not_a_report_field, a_profile_key_is_not_an_information_item, an_unbound_document_is_at_fault, the_reclassification_type_is_not_a_document]).
cp_test_fail_names([every_other_bound_status_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
