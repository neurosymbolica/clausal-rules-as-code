% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_incident_policy_and_detection_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [(=)/3]).
:- use_module(library(reif), [if_/3]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_dora_rts_incident_policy_and_detection, [dora_rts_incident_policy_and_detection_status/2, dora_rts_incident_policy_and_detection_status_values/1, rts_incident_policy_and_detection_duties_required/3, rts_incident_policy_and_detection_duties_complete/3, rts_incident_policy_and_detection_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_kernel, [dora_rts_incident_policy_and_detection_input_problems/2]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_fixtures, [dora_rts_incident_policy_and_detection_profile_for/2]).

replace_attribute(Key, NewValue, attribute(AttributeKey, OldValue), attribute(AttributeKey, Value)) :-
    if_(AttributeKey = Key, Value = NewValue, Value = OldValue).

set_key(Profile, Key, Value, NewProfile) :-
    maplist(replace_attribute(Key, Value), Profile, NewProfile).

profile_with(Subject, Key, Value, Profile) :-
    dora_rts_incident_policy_and_detection_profile_for(Subject, Original),
    set_key(Original, Key, Value, Profile).

test(the_status_table_holds_the_final_atoms) :-
    dora_rts_incident_policy_and_detection_status_values(StatusValues),
    StatusValues == [complete, incomplete, simplified_framework_entity].
test(gate_true_is_simplified_framework_entity) :-
    dora_rts_incident_policy_and_detection_profile_for(simplified_framework_entity_case, Profile),
    dora_rts_incident_policy_and_detection_status(Profile, simplified_framework_entity).
test(gate_false_near_miss_is_incomplete) :-
    profile_with(simplified_framework_entity_case, financial_entity_is_article_16_1_entity, false, Profile),
    dora_rts_incident_policy_and_detection_status(Profile, incomplete).
test(gate_absent_is_indeterminate) :-
    dora_rts_incident_policy_and_detection_profile_for(gate_absent_case, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(gate_present_near_miss_is_none_outstanding) :-
    dora_rts_incident_policy_and_detection_profile_for(gate_absent_case, Duties),
    rts_incident_policy_and_detection_duties_outstanding([attribute(financial_entity_is_article_16_1_entity, false)|Duties], none_outstanding, _).
test(gate_false_is_required) :-
    rts_incident_policy_and_detection_duties_required([attribute(financial_entity_is_article_16_1_entity, false)], required([_|_]), _).
test(gate_true_near_miss_is_simplified_for_required) :-
    rts_incident_policy_and_detection_duties_required([attribute(financial_entity_is_article_16_1_entity, true)], simplified_framework_entity, _).
test(every_duty_true_is_complete) :-
    dora_rts_incident_policy_and_detection_profile_for(fully_performed_case, Profile),
    dora_rts_incident_policy_and_detection_status(Profile, complete).
test(one_false_near_miss_is_incomplete) :-
    profile_with(fully_performed_case, list_of_relevant_internal_and_external_contacts_established, false, Profile),
    dora_rts_incident_policy_and_detection_status(Profile, incomplete).
test(a_failed_duty_is_incomplete) :-
    dora_rts_incident_policy_and_detection_profile_for(one_duty_failed_case, Profile),
    dora_rts_incident_policy_and_detection_status(Profile, incomplete).
test(flipping_the_failed_duty_is_complete) :-
    profile_with(one_duty_failed_case, criticality_of_affected_services_considered, true, Profile),
    dora_rts_incident_policy_and_detection_status(Profile, complete).
test(false_with_absent_is_incomplete) :-
    dora_rts_incident_policy_and_detection_profile_for(false_and_absent_case, Profile),
    dora_rts_incident_policy_and_detection_status(Profile, incomplete).
test(absent_alone_near_miss_names_the_key) :-
    profile_with(false_and_absent_case, list_of_relevant_internal_and_external_contacts_established, true, Profile),
    dora_rts_incident_policy_and_detection_status(Profile, indeterminate([information_on_anomalous_activities_recorded_analysed_and_evaluated])).
test(false_with_unsure_is_incomplete) :-
    profile_with(one_duty_failed_case, ict_related_incident_policy_developed_documented_and_implemented, unsure, Profile),
    dora_rts_incident_policy_and_detection_status(Profile, incomplete).
test(an_absent_duty_is_named) :-
    dora_rts_incident_policy_and_detection_profile_for(absent_duty_case, Profile),
    dora_rts_incident_policy_and_detection_status(Profile, indeterminate([criticality_of_affected_services_considered])).
test(the_present_duty_near_miss_is_complete) :-
    dora_rts_incident_policy_and_detection_profile_for(absent_duty_case, Profile),
    dora_rts_incident_policy_and_detection_status([attribute(criticality_of_affected_services_considered, true)|Profile], complete).
test(absent_is_named_before_unsure) :-
    dora_rts_incident_policy_and_detection_profile_for(absent_before_unsure_case, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, indeterminate([alerting_tools_include_automated_alerts_on_data_source_and_log_integrity]), []).
test(answering_the_absent_key_refers_the_unsure_one) :-
    dora_rts_incident_policy_and_detection_profile_for(absent_before_unsure_case, Profile),
    rts_incident_policy_and_detection_duties_complete([attribute(alerting_tools_include_automated_alerts_on_data_source_and_log_integrity, true)|Profile], needs_legal_review(open_textured(alerts_prioritised_within_expected_resolution_time, cite(eu_reg_2024_1774_art_23_2_c)), _), []).
test(an_unsure_judgement_is_referred) :-
    dora_rts_incident_policy_and_detection_profile_for(unsure_referral_case, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, needs_legal_review(open_textured(alerts_prioritised_within_expected_resolution_time, cite(eu_reg_2024_1774_art_23_2_c)), [inputs_relied_on(_)]), []).
test(the_judged_near_miss_is_outstanding) :-
    profile_with(unsure_referral_case, alerts_prioritised_within_expected_resolution_time, false, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, outstanding([prioritisation_of_alerts]), [cite(eu_reg_2024_1774_art_23_2_c)]).
test(outstanding_lists_both_failing_duties) :-
    dora_rts_incident_policy_and_detection_profile_for(policy_and_secure_retention_failed_case, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, outstanding([ict_related_incident_policy, secure_retention_of_incident_evidence]), _).
test(one_flipped_near_miss_lists_one_duty) :-
    profile_with(policy_and_secure_retention_failed_case, ict_related_incident_policy_developed_documented_and_implemented, true, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, outstanding([secure_retention_of_incident_evidence]), [cite(eu_reg_2024_1774_art_22)]).
test(every_duty_true_is_none_outstanding) :-
    dora_rts_incident_policy_and_detection_profile_for(fully_performed_case, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, none_outstanding, _).
test(an_ill_formed_profile_is_refused) :-
    dora_rts_incident_policy_and_detection_profile_for(ill_formed_case, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, input_problems([_|_]), []).
test(a_well_formed_near_miss_has_no_problem) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(financial_entity_is_article_16_1_entity, false), attribute(ict_related_incident_policy_developed_documented_and_implemented, true)], []).
test(an_unknown_key_value_gives_unknown_only) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(colour, 1.5)], [unknown_key(colour)]).

test(gate_false_near_miss_is_not_simplified_framework_entity, fail) :-
    profile_with(simplified_framework_entity_case, financial_entity_is_article_16_1_entity, false, Profile),
    dora_rts_incident_policy_and_detection_status(Profile, simplified_framework_entity).
test(gate_present_near_miss_is_not_indeterminate, fail) :-
    dora_rts_incident_policy_and_detection_profile_for(gate_absent_case, Duties),
    rts_incident_policy_and_detection_duties_outstanding([attribute(financial_entity_is_article_16_1_entity, false)|Duties], indeterminate(_), _).
test(gate_true_near_miss_is_not_required, fail) :-
    rts_incident_policy_and_detection_duties_required([attribute(financial_entity_is_article_16_1_entity, true)], required(_), _).
test(one_false_near_miss_is_not_complete, fail) :-
    profile_with(fully_performed_case, list_of_relevant_internal_and_external_contacts_established, false, Profile),
    dora_rts_incident_policy_and_detection_status(Profile, complete).
test(flipping_the_failed_duty_is_not_incomplete, fail) :-
    profile_with(one_duty_failed_case, criticality_of_affected_services_considered, true, Profile),
    dora_rts_incident_policy_and_detection_status(Profile, incomplete).
test(absent_alone_near_miss_is_not_incomplete, fail) :-
    profile_with(false_and_absent_case, list_of_relevant_internal_and_external_contacts_established, true, Profile),
    dora_rts_incident_policy_and_detection_status(Profile, incomplete).
test(the_present_duty_near_miss_is_not_indeterminate, fail) :-
    dora_rts_incident_policy_and_detection_profile_for(absent_duty_case, Profile),
    dora_rts_incident_policy_and_detection_status([attribute(criticality_of_affected_services_considered, true)|Profile], indeterminate(_)).
test(answering_the_absent_key_is_not_indeterminate, fail) :-
    dora_rts_incident_policy_and_detection_profile_for(absent_before_unsure_case, Profile),
    rts_incident_policy_and_detection_duties_complete([attribute(alerting_tools_include_automated_alerts_on_data_source_and_log_integrity, true)|Profile], indeterminate(_), _).
test(the_judged_near_miss_is_not_referred, fail) :-
    profile_with(unsure_referral_case, alerts_prioritised_within_expected_resolution_time, false, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, needs_legal_review(_, _), _).
test(one_flipped_near_miss_does_not_list_both, fail) :-
    profile_with(policy_and_secure_retention_failed_case, ict_related_incident_policy_developed_documented_and_implemented, true, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, outstanding([ict_related_incident_policy, secure_retention_of_incident_evidence]), _).
test(a_failed_duty_is_not_none_outstanding, fail) :-
    dora_rts_incident_policy_and_detection_profile_for(one_duty_failed_case, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, none_outstanding, _).
test(a_well_formed_near_miss_is_not_refused, fail) :-
    rts_incident_policy_and_detection_duties_complete([attribute(financial_entity_is_article_16_1_entity, false), attribute(ict_related_incident_policy_developed_documented_and_implemented, true)], input_problems(_), _).
test(an_unknown_key_value_is_never_checked, fail) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(colour, 1.5)], [unknown_key(colour), wrong_type(colour)]).

cp_test_names([the_status_table_holds_the_final_atoms, gate_true_is_simplified_framework_entity, gate_false_near_miss_is_incomplete, gate_absent_is_indeterminate, gate_present_near_miss_is_none_outstanding, gate_false_is_required, gate_true_near_miss_is_simplified_for_required, every_duty_true_is_complete, one_false_near_miss_is_incomplete, a_failed_duty_is_incomplete, flipping_the_failed_duty_is_complete, false_with_absent_is_incomplete, absent_alone_near_miss_names_the_key, false_with_unsure_is_incomplete, an_absent_duty_is_named, the_present_duty_near_miss_is_complete, absent_is_named_before_unsure, answering_the_absent_key_refers_the_unsure_one, an_unsure_judgement_is_referred, the_judged_near_miss_is_outstanding, outstanding_lists_both_failing_duties, one_flipped_near_miss_lists_one_duty, every_duty_true_is_none_outstanding, an_ill_formed_profile_is_refused, a_well_formed_near_miss_has_no_problem, an_unknown_key_value_gives_unknown_only]).
cp_test_fail_names([gate_false_near_miss_is_not_simplified_framework_entity, gate_present_near_miss_is_not_indeterminate, gate_true_near_miss_is_not_required, one_false_near_miss_is_not_complete, flipping_the_failed_duty_is_not_incomplete, absent_alone_near_miss_is_not_incomplete, the_present_duty_near_miss_is_not_indeterminate, answering_the_absent_key_is_not_indeterminate, the_judged_near_miss_is_not_referred, one_flipped_near_miss_does_not_list_both, a_failed_duty_is_not_none_outstanding, a_well_formed_near_miss_is_not_refused, an_unknown_key_value_is_never_checked]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
