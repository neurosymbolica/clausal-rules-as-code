% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_content_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_content_dora_incident_report_content, [dora_incident_report_content_status/2, dora_incident_report_content_status_values/1, incident_field_requirement/5, report_field_type/3, incident_report_duties/4, joint_submission_status/3, recurring_incidents_status/3, secure_channel_status/3, reclassification_status/3, outsourcing_notification_status/3, aggregated_reporting_status/3, cyber_threat_notification_duties/3, cyber_threat_field_requirement/4]).
:- use_module(m__eu_dora_incident_report_content_kernel, [dora_incident_report_content_input_problems/2]).
:- use_module(m__eu_dora_incident_report_content_fixtures, [dora_incident_report_content_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    dora_incident_report_content_profile_for(settled_baseline, Profile),
    dora_incident_report_content_status(Profile, determined).
test(joint_submission_bound) :-
    dora_incident_report_content_profile_for(settled_baseline, Profile),
    joint_submission_status(Profile, may_combine, [cite(eu_reg_2025_302_art_2)]).
test(recurring_incidents_bound) :-
    dora_incident_report_content_profile_for(settled_baseline, Profile),
    recurring_incidents_status(Profile, no_aggregation_duty, [cite(eu_reg_2025_302_art_3)]).
test(secure_channel_bound) :-
    dora_incident_report_content_profile_for(settled_baseline, Profile),
    secure_channel_status(Profile, use_secure_electronic_channel, [cite(eu_reg_2025_302_art_4_1)]).
test(reclassification_bound) :-
    dora_incident_report_content_profile_for(settled_baseline, Profile),
    reclassification_status(Profile, no_reclassification_notification, [cite(eu_reg_2025_302_art_5)]).
test(outsourcing_bound) :-
    dora_incident_report_content_profile_for(settled_baseline, Profile),
    outsourcing_notification_status(Profile, no_outsourcing_notification, [cite(eu_reg_2025_302_art_6_1), cite(eu_reg_2025_302_art_6_3)]).
test(aggregated_reporting_bound) :-
    dora_incident_report_content_profile_for(settled_baseline, Profile),
    aggregated_reporting_status(Profile, may_not_aggregate, _).
test(cyber_threat_duties_bound) :-
    dora_incident_report_content_profile_for(settled_baseline, Profile),
    cyber_threat_notification_duties(Profile, no_cyber_threat_template_duty, [cite(eu_reg_2025_302_art_8_1)]).
test(incident_field_bound) :-
    incident_field_requirement([], final_report, incident_field_4_1, required, [cite(eu_reg_2025_302_art_1_1), cite(eu_reg_2025_302_art_1_1_c), cite(eu_reg_2025_302_art_1_5), cite(eu_reg_2025_302_annex_i_4_1), cite(eu_reg_2025_302_annex_ii_4_1)]).
test(report_field_type_bound) :-
    report_field_type(incident_field_1_15, choice_iso_4217_currency_code, [cite(eu_reg_2025_302_art_1_5), cite(eu_reg_2025_302_annex_ii_1_15)]).
test(cyber_threat_field_bound) :-
    cyber_threat_field_requirement([], cyber_threat_field_12, required, [cite(eu_reg_2025_302_art_8_1), cite(eu_reg_2025_302_annex_iii_12), cite(eu_reg_2025_302_annex_iv_12)]).
test(duties_bound) :-
    incident_report_duties([attribute(accurate_data_available, true), attribute(competent_authority_requested_individual_report, false)], initial_notification, duties([use_annex_i_template, complete_required_fields, ensure_complete_and_accurate, follow_annex_ii_glossary]), _).
test(unbound_profile_is_wrong_type) :-
    dora_incident_report_content_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(atom_profile_is_wrong_type) :-
    dora_incident_report_content_input_problems(foo, Problems),
    Problems == [wrong_type(profile)].
test(partial_list_is_wrong_type) :-
    dora_incident_report_content_input_problems([attribute(time_limits_met, true)|_], Problems),
    Problems == [wrong_type(profile)].
test(list_with_unbound_element_is_wrong_type) :-
    dora_incident_report_content_input_problems([_], Problems),
    Problems == [wrong_type(profile)].
test(list_with_foreign_element_is_wrong_type) :-
    dora_incident_report_content_input_problems([attribute(time_limits_met, unsure), foo], Problems),
    Problems == [wrong_type(profile)].
test(empty_profile_has_no_problem) :-
    dora_incident_report_content_input_problems([], Problems),
    Problems == [].
test(fact_key_given_unsure_is_wrong_type) :-
    dora_incident_report_content_input_problems([attribute(time_limits_met, unsure)], Problems),
    Problems == [wrong_type(time_limits_met)].
test(judgement_key_given_unsure_is_well_formed) :-
    dora_incident_report_content_input_problems([attribute(geographical_spread_threshold_met, unsure)], Problems),
    Problems == [].
test(number_value_is_wrong_type) :-
    dora_incident_report_content_input_problems([attribute(outsourcing_ended, 1)], Problems),
    Problems == [wrong_type(outsourcing_ended)].
test(unbound_value_is_wrong_type) :-
    dora_incident_report_content_input_problems([attribute(transactions_affected, _)], Problems),
    Problems == [wrong_type(transactions_affected)].
test(judgement_given_other_atom_is_wrong_type) :-
    dora_incident_report_content_input_problems([attribute(resolvability_affected, maybe)], Problems),
    Problems == [wrong_type(resolvability_affected)].
test(duplicate_key_with_equal_values) :-
    dora_incident_report_content_input_problems([attribute(time_limits_met, true), attribute(time_limits_met, true)], Problems),
    Problems == [duplicate_key(time_limits_met)].
test(duplicate_key_is_never_also_wrong_type) :-
    dora_incident_report_content_input_problems([attribute(time_limits_met, maybe), attribute(time_limits_met, true)], Problems),
    Problems == [duplicate_key(time_limits_met)].
test(unknown_key_value_is_not_checked) :-
    dora_incident_report_content_input_problems([attribute(extra_unknown_key, _)], Problems),
    Problems == [unknown_key(extra_unknown_key)].
test(repeated_unknown_key_is_named_once) :-
    dora_incident_report_content_input_problems([attribute(extra_unknown_key, 1), attribute(extra_unknown_key, 2)], Problems),
    Problems == [unknown_key(extra_unknown_key)].
test(problems_come_in_contract_order_then_unknown_keys) :-
    dora_incident_report_content_input_problems([attribute(extra_unknown_key, true), attribute(outsourcing_ended, 7), attribute(time_limits_met, maybe)], Problems),
    Problems == [wrong_type(time_limits_met), wrong_type(outsourcing_ended), unknown_key(extra_unknown_key)].
test(unbound_key_is_named_as_given) :-
    dora_incident_report_content_input_problems([attribute(Key, true)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key,
    var(Key).
test(two_distinct_unbound_keys_are_two_keys) :-
    dora_incident_report_content_input_problems([attribute(FirstKey, true), attribute(SecondKey, true)], Problems),
    Problems == [unknown_key(FirstKey), unknown_key(SecondKey)].
test(same_unbound_key_twice_is_one_key) :-
    dora_incident_report_content_input_problems([attribute(Key, true), attribute(Key, false)], Problems),
    Problems == [unknown_key(Key)].
test(integer_and_float_keys_are_two_keys) :-
    dora_incident_report_content_input_problems([attribute(7, a), attribute(7.0, b)], Problems),
    Problems == [unknown_key(7), unknown_key(7.0)].
test(compound_key_is_unknown) :-
    dora_incident_report_content_input_problems([attribute(time(limits), true)], Problems),
    Problems == [unknown_key(time(limits))].
test(query_refuses_a_bad_profile_first) :-
    findall(Result - Citations, joint_submission_status(foo, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(profile)]) - []].
test(an_unread_key_with_a_wrong_value_still_refuses) :-
    secure_channel_status([attribute(able_to_use_secure_electronic_channel, true), attribute(time_limits_met, unsure)], input_problems([wrong_type(time_limits_met)]), []).
test(incident_field_rejects_a_cyber_threat_field) :-
    incident_field_requirement([], initial_notification, cyber_threat_field_1, input_problems([wrong_type(incident_field)]), []).
test(cyber_threat_field_rejects_an_incident_field) :-
    cyber_threat_field_requirement([], incident_field_1_1, input_problems([wrong_type(cyber_threat_field)]), []).
test(duties_argument_problem_follows_profile_problem) :-
    incident_report_duties([attribute(time_limits_met, unsure)], foo, input_problems([wrong_type(time_limits_met), wrong_type(report_type)]), []).
test(unbound_report_field_is_wrong_type) :-
    report_field_type(_, input_problems([wrong_type(report_field)]), []).
test(compound_report_type_is_wrong_type) :-
    incident_field_requirement([], report(initial), incident_field_1_1, input_problems([wrong_type(report_type)]), []).
test(argument_problems_follow_wrong_profile) :-
    cyber_threat_field_requirement(foo, 7, input_problems([wrong_type(profile), wrong_type(cyber_threat_field)]), []).

test(every_other_bound_status_is_rejected, fail) :-
    dora_incident_report_content_profile_for(settled_baseline, Profile),
    dora_incident_report_content_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, determined),
    dora_incident_report_content_status(Profile, Other).
test(joint_submission_wrong_bound_is_rejected, fail) :-
    dora_incident_report_content_profile_for(settled_baseline, Profile),
    joint_submission_status(Profile, may_not_combine, _).
test(aggregated_reporting_wrong_bound_is_rejected, fail) :-
    dora_incident_report_content_profile_for(settled_baseline, Profile),
    aggregated_reporting_status(Profile, may_aggregate, _).
test(incident_field_wrong_bound_is_rejected, fail) :-
    incident_field_requirement([], final_report, incident_field_4_1, not_required, _).

cp_test_names([status_holds_with_the_verdict_bound, joint_submission_bound, recurring_incidents_bound, secure_channel_bound, reclassification_bound, outsourcing_bound, aggregated_reporting_bound, cyber_threat_duties_bound, incident_field_bound, report_field_type_bound, cyber_threat_field_bound, duties_bound, unbound_profile_is_wrong_type, atom_profile_is_wrong_type, partial_list_is_wrong_type, list_with_unbound_element_is_wrong_type, list_with_foreign_element_is_wrong_type, empty_profile_has_no_problem, fact_key_given_unsure_is_wrong_type, judgement_key_given_unsure_is_well_formed, number_value_is_wrong_type, unbound_value_is_wrong_type, judgement_given_other_atom_is_wrong_type, duplicate_key_with_equal_values, duplicate_key_is_never_also_wrong_type, unknown_key_value_is_not_checked, repeated_unknown_key_is_named_once, problems_come_in_contract_order_then_unknown_keys, unbound_key_is_named_as_given, two_distinct_unbound_keys_are_two_keys, same_unbound_key_twice_is_one_key, integer_and_float_keys_are_two_keys, compound_key_is_unknown, query_refuses_a_bad_profile_first, an_unread_key_with_a_wrong_value_still_refuses, incident_field_rejects_a_cyber_threat_field, cyber_threat_field_rejects_an_incident_field, duties_argument_problem_follows_profile_problem, unbound_report_field_is_wrong_type, compound_report_type_is_wrong_type, argument_problems_follow_wrong_profile]).
cp_test_fail_names([every_other_bound_status_is_rejected, joint_submission_wrong_bound_is_rejected, aggregated_reporting_wrong_bound_is_rejected, incident_field_wrong_bound_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
