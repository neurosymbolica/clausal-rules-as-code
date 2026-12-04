% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_reporting_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_reporting_queries, [nis2_incident_reporting_profile_keys/1, nis2_incident_reporting_what_if/4, significant/0, on_time/0, unsure/0]).
:- use_module(m__eu_nis2_incident_reporting_nis2_incident_reporting, [decide_nis2_incident_reporting/2, nis2_incident_reporting_checklist/2, incident_reporting_steps/2, reporting_step_timeliness/4]).
:- use_module(m__eu_nis2_incident_reporting_fixtures, [nis2_incident_reporting_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    nis2_incident_reporting_profile_keys(ProfileKeys),
    ProfileKeys == [severe_operational_disruption_or_financial_loss, considerable_damage_to_other_persons, trust_service_provider_incident_affects_trust_services, incident_ongoing_at_final_report_due, early_warning_without_undue_delay, incident_notification_without_undue_delay, incident_classified_as_significant].
test(eligibility_verdict_with_citations) :-
    nis2_incident_reporting_profile_for(recorded_significant_both_limbs_false, Profile),
    decide_nis2_incident_reporting(Profile, nis2_incident_reporting_verdict(significant, [cite(eu_dir_2022_2555_art_23_3), cite(eu_dir_2022_2555_art_23_3_a), cite(eu_dir_2022_2555_art_23_3_b)])).
test(eligibility_checklist_cites_each_ground) :-
    nis2_incident_reporting_profile_for(ordinary_entity_both_limbs_false, Profile),
    nis2_incident_reporting_checklist(Profile, Items),
    findall(Citation, member(item(_, _, Citation), Items), Citations),
    Citations == [cite(eu_dir_2022_2555_art_23_3_a), cite(eu_dir_2022_2555_art_23_3_b), cite(eu_dir_2022_2555_art_23_3)].
test(deadline_steps_list_the_hour_limits) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    incident_reporting_steps(Profile, Steps),
    findall(Limit, member(step_due(_, Limit, _), Steps), Limits),
    Limits == [hours_after_awareness(24), hours_after_awareness(72), on_request_of_csirt_or_competent_authority, months_after_notification(1)].
test(deadline_missed_is_late_with_no_excuse) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    reporting_step_timeliness(Profile, incident_notification, 73, late(hour_limit)).
test(what_if_limb_b_given_true_makes_a_fixture_significant) :-
    nis2_incident_reporting_profile_for(ordinary_entity_both_limbs_false, Profile),
    nis2_incident_reporting_what_if(Profile, considerable_damage_to_other_persons, true, significant).
test(what_if_dropping_limb_b_true_leaves_limb_a_unanswered) :-
    nis2_incident_reporting_profile_for(recorded_not_significant_beside_limb_b_true, Profile),
    nis2_incident_reporting_what_if(Profile, considerable_damage_to_other_persons, false, indeterminate([severe_operational_disruption_or_financial_loss])).
test(what_if_a_wrong_value_reports_the_input_problem) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    nis2_incident_reporting_what_if(Profile, trust_service_provider_incident_affects_trust_services, unsure, input_problems([wrong_type(trust_service_provider_incident_affects_trust_services)])).
test(what_if_overrides_a_duplicate_key_once) :-
    nis2_incident_reporting_profile_for(duplicate_and_unknown_key, Profile),
    nis2_incident_reporting_what_if(Profile, severe_operational_disruption_or_financial_loss, true, input_problems([unknown_key(entity_size)])).
test(the_served_result_atoms_hold) :-
    significant,
    on_time,
    unsure.

test(what_if_has_no_answer_for_a_profile_that_is_not_a_list, fail) :-
    nis2_incident_reporting_profile_for(profile_not_a_list, Profile),
    nis2_incident_reporting_what_if(Profile, severe_operational_disruption_or_financial_loss, true, _).

cp_test_names([profile_keys_are_the_contract_keys, eligibility_verdict_with_citations, eligibility_checklist_cites_each_ground, deadline_steps_list_the_hour_limits, deadline_missed_is_late_with_no_excuse, what_if_limb_b_given_true_makes_a_fixture_significant, what_if_dropping_limb_b_true_leaves_limb_a_unanswered, what_if_a_wrong_value_reports_the_input_problem, what_if_overrides_a_duplicate_key_once, the_served_result_atoms_hold]).
cp_test_fail_names([what_if_has_no_answer_for_a_profile_that_is_not_a_list]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
