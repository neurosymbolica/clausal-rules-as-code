% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_review_report_format_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_review_report_format_dora_rts_review_report_format, [dora_rts_review_report_format_status/2, dora_rts_review_report_format_status_values/1, ict_risk_framework_review_report_duties_required/3, ict_risk_framework_review_report_duties_complete/3, ict_risk_framework_review_report_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_review_report_format_fixtures, [dora_rts_review_report_format_profile_for/2]).

completeness(Subject, Result) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    ict_risk_framework_review_report_duties_complete(Profile, Result, _Citations).

outstanding_answer(Subject, Result) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, Result, _Citations).

required_answer(Subject, Result) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    ict_risk_framework_review_report_duties_required(Profile, Result, _Citations).

test(the_status_table_has_a_near_miss_atom) :-
    dora_rts_review_report_format_status_values(StatusValues),
    StatusValues = [_, _|_].
test(complete_and_incomplete_are_table_statuses) :-
    dora_rts_review_report_format_status_values(StatusValues),
    member(complete, StatusValues),
    member(incomplete, StatusValues).
test(the_baseline_profile_yields_exactly_one_status) :-
    dora_rts_review_report_format_profile_for(complete_report_non_microenterprise, Profile),
    findall(Status, dora_rts_review_report_format_status(Profile, Status), [_]).
test(a_full_report_is_complete) :-
    completeness(complete_report_non_microenterprise, complete).
test(a_missing_approval_date_is_incomplete) :-
    completeness(approval_date_missing, incomplete).
test(an_article_16_1_entity_is_a_simplified_framework_entity) :-
    completeness(article_16_1_entity, simplified_framework_entity).
test(an_unrequested_report_is_not_requested) :-
    outstanding_answer(report_not_requested, framework_review_report_not_requested).
test(an_unstated_gate_is_asked) :-
    required_answer(article_16_1_status_not_stated, indeterminate([financial_entity_is_article_16_1_entity])).
test(an_unstated_request_is_asked) :-
    completeness(request_not_stated, indeterminate([authority_requested_framework_review_report])).
test(an_unsure_judgement_goes_to_a_lawyer) :-
    completeness(entity_identification_unsure, needs_legal_review(open_textured(review_report_identifies_entity_and_group_structure, cite(eu_reg_2024_1774_art_27_2_a_i)), _)).
test(an_absent_key_is_asked_before_the_lawyer) :-
    completeness(unsure_judgement_with_absent_key, indeterminate([review_report_uses_external_sources])).
test(supervisory_initiation_makes_the_references_outstanding) :-
    outstanding_answer(supervisory_references_missing, outstanding([report_references_initiating_instructions_or_conclusions])).
test(without_supervisory_initiation_the_report_is_complete) :-
    completeness(supervisory_not_initiated_references_missing, complete).
test(incident_initiation_makes_the_list_outstanding) :-
    outstanding_answer(incident_list_missing, outstanding([report_lists_incidents_with_root_cause_analysis])).
test(without_incident_initiation_the_report_is_complete) :-
    completeness(incident_not_initiated_list_missing, complete).
test(uncorrected_weaknesses_make_the_explanation_outstanding) :-
    outstanding_answer(residual_risk_explanation_missing, outstanding([report_explains_residual_risk_acceptance])).
test(without_uncorrected_weaknesses_the_report_is_complete) :-
    completeness(no_uncorrected_weakness_explanation_missing, complete).
test(ineffective_measures_make_the_improvements_outstanding) :-
    outstanding_answer(corrective_improvements_missing, outstanding([report_describes_corrective_measure_improvements])).
test(with_effective_measures_the_report_is_complete) :-
    completeness(effective_measures_improvements_missing, complete).
test(a_non_microenterprise_must_use_internal_audit_results) :-
    required_answer(complete_report_non_microenterprise, required(Duties)),
    member(report_uses_internal_audit_results, Duties).
test(a_microenterprise_still_has_a_duty_list) :-
    required_answer(microenterprise_all_triggers, required([_|_])).
test(a_duplicated_key_is_refused) :-
    completeness(duplicate_and_unknown_keys, input_problems([duplicate_key(financial_entity_is_microenterprise), unknown_key(foo)])).
test(an_unsure_fact_is_a_wrong_type) :-
    completeness(fact_key_given_unsure, input_problems([wrong_type(financial_entity_is_microenterprise)])).
test(a_non_list_profile_is_refused) :-
    completeness(not_an_attribute_list, input_problems([wrong_type(profile)])).
test(none_outstanding_for_a_full_report) :-
    outstanding_answer(complete_report_non_microenterprise, none_outstanding).
test(two_missing_items_are_both_outstanding) :-
    outstanding_answer(approval_date_and_external_sources_missing, outstanding([report_states_approval_date, report_uses_external_sources])).

test(the_baseline_profile_yields_no_other_table_status, fail) :-
    dora_rts_review_report_format_profile_for(complete_report_non_microenterprise, Profile),
    findall(Status, dora_rts_review_report_format_status(Profile, Status), [BaselineStatus]),
    dora_rts_review_report_format_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    dora_rts_review_report_format_status(Profile, Other).
test(a_full_report_is_not_incomplete, fail) :-
    completeness(complete_report_non_microenterprise, incomplete).
test(a_missing_approval_date_is_not_complete, fail) :-
    completeness(approval_date_missing, complete).
test(an_ordinary_entity_is_not_a_simplified_framework_entity, fail) :-
    completeness(complete_report_non_microenterprise, simplified_framework_entity).
test(a_requested_report_is_not_unrequested, fail) :-
    outstanding_answer(complete_report_non_microenterprise, framework_review_report_not_requested).
test(a_stated_gate_is_not_asked, fail) :-
    required_answer(complete_report_non_microenterprise, indeterminate([financial_entity_is_article_16_1_entity])).
test(a_stated_request_is_not_asked, fail) :-
    completeness(complete_report_non_microenterprise, indeterminate([authority_requested_framework_review_report])).
test(an_absent_key_blocks_the_referral, fail) :-
    completeness(unsure_judgement_with_absent_key, needs_legal_review(_, _)).
test(without_supervisory_initiation_the_report_is_not_incomplete, fail) :-
    completeness(supervisory_not_initiated_references_missing, incomplete).
test(without_incident_initiation_the_report_is_not_incomplete, fail) :-
    completeness(incident_not_initiated_list_missing, incomplete).
test(without_uncorrected_weaknesses_the_report_is_not_incomplete, fail) :-
    completeness(no_uncorrected_weakness_explanation_missing, incomplete).
test(with_effective_measures_the_report_is_not_incomplete, fail) :-
    completeness(effective_measures_improvements_missing, incomplete).
test(a_microenterprise_need_not_use_internal_audit_results, fail) :-
    required_answer(microenterprise_all_triggers, required(Duties)),
    member(report_uses_internal_audit_results, Duties).
test(a_well_formed_profile_is_not_refused, fail) :-
    completeness(complete_report_non_microenterprise, input_problems(_)).
test(a_full_report_has_no_outstanding_list, fail) :-
    outstanding_answer(complete_report_non_microenterprise, outstanding(_)).
test(two_missing_items_are_not_none_outstanding, fail) :-
    outstanding_answer(approval_date_and_external_sources_missing, none_outstanding).

cp_test_names([the_status_table_has_a_near_miss_atom, complete_and_incomplete_are_table_statuses, the_baseline_profile_yields_exactly_one_status, a_full_report_is_complete, a_missing_approval_date_is_incomplete, an_article_16_1_entity_is_a_simplified_framework_entity, an_unrequested_report_is_not_requested, an_unstated_gate_is_asked, an_unstated_request_is_asked, an_unsure_judgement_goes_to_a_lawyer, an_absent_key_is_asked_before_the_lawyer, supervisory_initiation_makes_the_references_outstanding, without_supervisory_initiation_the_report_is_complete, incident_initiation_makes_the_list_outstanding, without_incident_initiation_the_report_is_complete, uncorrected_weaknesses_make_the_explanation_outstanding, without_uncorrected_weaknesses_the_report_is_complete, ineffective_measures_make_the_improvements_outstanding, with_effective_measures_the_report_is_complete, a_non_microenterprise_must_use_internal_audit_results, a_microenterprise_still_has_a_duty_list, a_duplicated_key_is_refused, an_unsure_fact_is_a_wrong_type, a_non_list_profile_is_refused, none_outstanding_for_a_full_report, two_missing_items_are_both_outstanding]).
cp_test_fail_names([the_baseline_profile_yields_no_other_table_status, a_full_report_is_not_incomplete, a_missing_approval_date_is_not_complete, an_ordinary_entity_is_not_a_simplified_framework_entity, a_requested_report_is_not_unrequested, a_stated_gate_is_not_asked, a_stated_request_is_not_asked, an_absent_key_blocks_the_referral, without_supervisory_initiation_the_report_is_not_incomplete, without_incident_initiation_the_report_is_not_incomplete, without_uncorrected_weaknesses_the_report_is_not_incomplete, with_effective_measures_the_report_is_not_incomplete, a_microenterprise_need_not_use_internal_audit_results, a_well_formed_profile_is_not_refused, a_full_report_has_no_outstanding_list, two_missing_items_are_not_none_outstanding]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
