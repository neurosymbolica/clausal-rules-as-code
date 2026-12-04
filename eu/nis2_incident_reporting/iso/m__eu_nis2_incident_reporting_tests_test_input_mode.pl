% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_reporting_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_reporting_nis2_incident_reporting, [incident_significance/3, incident_reporting_steps/2, incident_reporting_steps_settled/3, reporting_step_timeliness/4, nis2_incident_reporting_status/2, nis2_incident_reporting_status_values/1]).
:- use_module(m__eu_nis2_incident_reporting_kernel, [nis2_incident_reporting_input_problems/2]).
:- use_module(m__eu_nis2_incident_reporting_fixtures, [nis2_incident_reporting_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    nis2_incident_reporting_status(Profile, significant).
test(limb_a_bound_significant_with_its_citation) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    incident_significance(Profile, significant, [cite(eu_dir_2022_2555_art_23_3_a)]).
test(limb_b_bound_significant_with_its_citation) :-
    nis2_incident_reporting_profile_for(trust_service_limb_b_true_ongoing, Profile),
    incident_significance(Profile, significant, [cite(eu_dir_2022_2555_art_23_3_b)]).
test(recorded_classification_bound_significant) :-
    nis2_incident_reporting_profile_for(recorded_significant_both_limbs_false, Profile),
    incident_significance(Profile, significant, [cite(eu_dir_2022_2555_art_23_3), cite(eu_dir_2022_2555_art_23_3_a), cite(eu_dir_2022_2555_art_23_3_b)]).
test(both_limbs_false_bound_not_significant) :-
    nis2_incident_reporting_profile_for(ordinary_entity_both_limbs_false, Profile),
    incident_significance(Profile, not_significant, [cite(eu_dir_2022_2555_art_23_3_a), cite(eu_dir_2022_2555_art_23_3_b)]).
test(absent_limb_a_bound_indeterminate) :-
    nis2_incident_reporting_profile_for(limb_a_absent_limb_b_unsure, Profile),
    incident_significance(Profile, indeterminate([severe_operational_disruption_or_financial_loss]), []).
test(unsure_limb_a_bound_referral) :-
    nis2_incident_reporting_profile_for(limb_b_false_limb_a_unsure, Profile),
    incident_significance(Profile, needs_legal_review(open_textured(severe_operational_disruption_or_financial_loss, cite(eu_dir_2022_2555_art_23_3_a)), [inputs_relied_on([severe_operational_disruption_or_financial_loss - unsure, considerable_damage_to_other_persons - false])]), []).
test(steps_bound_for_an_ordinary_entity) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    incident_reporting_steps(Profile, [step_due(early_warning, hours_after_awareness(24), cite(eu_dir_2022_2555_art_23_4_a)), step_due(incident_notification, hours_after_awareness(72), cite(eu_dir_2022_2555_art_23_4_b)), step_due(intermediate_report, on_request_of_csirt_or_competent_authority, cite(eu_dir_2022_2555_art_23_4_c)), step_due(final_report, months_after_notification(1), cite(eu_dir_2022_2555_art_23_4_d))]).
test(steps_bound_empty_for_an_incident_that_is_not_significant) :-
    nis2_incident_reporting_profile_for(ordinary_entity_both_limbs_false, Profile),
    incident_reporting_steps(Profile, []).
test(settled_steps_bound_waiting_on_the_trust_service_key) :-
    nis2_incident_reporting_profile_for(significant_trust_service_absent, Profile),
    incident_reporting_steps_settled(Profile, [step_due(early_warning, hours_after_awareness(24), cite(eu_dir_2022_2555_art_23_4_a)), step_due(intermediate_report, on_request_of_csirt_or_competent_authority, cite(eu_dir_2022_2555_art_23_4_c)), step_due(final_report, months_after_notification(1), cite(eu_dir_2022_2555_art_23_4_d))], [trust_service_provider_incident_affects_trust_services]).
test(timeliness_bound_on_time_at_the_limit) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    reporting_step_timeliness(Profile, early_warning, 24, on_time).
test(timeliness_bound_late_over_the_limit) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    reporting_step_timeliness(Profile, early_warning, 25, late(hour_limit)).
test(timeliness_bound_referral) :-
    nis2_incident_reporting_profile_for(early_warning_unsure, Profile),
    reporting_step_timeliness(Profile, early_warning, 10, needs_legal_review(open_textured(early_warning_without_undue_delay, cite(eu_dir_2022_2555_art_23_4_a)), [inputs_relied_on([early_warning_without_undue_delay - unsure])])).
test(the_order_of_attributes_does_not_change_the_answer) :-
    incident_significance([attribute(considerable_damage_to_other_persons, false), attribute(severe_operational_disruption_or_financial_loss, false)], not_significant, _).
test(a_duplicate_and_an_unknown_key_are_named_in_order) :-
    nis2_incident_reporting_profile_for(duplicate_and_unknown_key, Profile),
    nis2_incident_reporting_input_problems(Profile, [duplicate_key(severe_operational_disruption_or_financial_loss), unknown_key(entity_size)]).
test(a_crisp_key_given_unsure_is_a_wrong_type) :-
    nis2_incident_reporting_profile_for(crisp_key_given_unsure, Profile),
    nis2_incident_reporting_input_problems(Profile, [wrong_type(trust_service_provider_incident_affects_trust_services)]).
test(a_recorded_classification_given_unsure_is_a_wrong_type) :-
    nis2_incident_reporting_input_problems([attribute(incident_classified_as_significant, unsure)], [wrong_type(incident_classified_as_significant)]).
test(a_term_that_is_not_a_list_is_a_wrong_profile) :-
    nis2_incident_reporting_profile_for(profile_not_a_list, Profile),
    nis2_incident_reporting_input_problems(Profile, [wrong_type(profile)]).
test(an_unbound_profile_is_a_wrong_profile) :-
    nis2_incident_reporting_input_problems(_Unbound, [wrong_type(profile)]).
test(a_partial_list_is_a_wrong_profile) :-
    nis2_incident_reporting_input_problems([attribute(severe_operational_disruption_or_financial_loss, true)|_Tail], [wrong_type(profile)]).
test(an_element_that_is_not_an_attribute_is_a_wrong_profile) :-
    nis2_incident_reporting_input_problems([attribute(severe_operational_disruption_or_financial_loss, true), severe_operational_disruption_or_financial_loss], [wrong_type(profile)]).
test(an_unbound_key_is_a_wrong_profile) :-
    nis2_incident_reporting_input_problems([attribute(_UnboundKey, true)], [wrong_type(profile)]).
test(a_number_key_is_an_unknown_key) :-
    nis2_incident_reporting_input_problems([attribute(42, true)], [unknown_key(42)]).
test(an_unknown_key_with_an_unbound_value_is_only_unknown) :-
    nis2_incident_reporting_input_problems([attribute(entity_size, _UnboundValue)], [unknown_key(entity_size)]).
test(an_unbound_value_of_a_contract_key_is_a_wrong_type) :-
    nis2_incident_reporting_input_problems([attribute(considerable_damage_to_other_persons, _UnboundValue)], [wrong_type(considerable_damage_to_other_persons)]).
test(an_unknown_key_repeated_is_named_once) :-
    nis2_incident_reporting_input_problems([attribute(entity_size, large), attribute(entity_size, small)], [unknown_key(entity_size)]).
test(an_empty_profile_has_no_problem) :-
    nis2_incident_reporting_input_problems([], []).
test(an_unbound_hour_count_is_a_wrong_type) :-
    reporting_step_timeliness([], early_warning, _UnboundHours, input_problems([wrong_type(hours_elapsed)])).
test(an_unbound_step_is_a_wrong_type) :-
    reporting_step_timeliness([], _UnboundStep, 3, input_problems([wrong_type(step)])).
test(input_problems_come_first_for_the_settled_steps) :-
    nis2_incident_reporting_profile_for(crisp_key_given_unsure, Profile),
    incident_reporting_steps_settled(Profile, input_problems([wrong_type(trust_service_provider_incident_affects_trust_services)]), []).

test(every_other_bound_status_is_rejected, fail) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    nis2_incident_reporting_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, significant),
    nis2_incident_reporting_status(Profile, Other).
test(limb_b_does_not_cite_limb_a, fail) :-
    nis2_incident_reporting_profile_for(trust_service_limb_b_true_ongoing, Profile),
    incident_significance(Profile, significant, [cite(eu_dir_2022_2555_art_23_3_a)]).

cp_test_names([status_holds_with_the_verdict_bound, limb_a_bound_significant_with_its_citation, limb_b_bound_significant_with_its_citation, recorded_classification_bound_significant, both_limbs_false_bound_not_significant, absent_limb_a_bound_indeterminate, unsure_limb_a_bound_referral, steps_bound_for_an_ordinary_entity, steps_bound_empty_for_an_incident_that_is_not_significant, settled_steps_bound_waiting_on_the_trust_service_key, timeliness_bound_on_time_at_the_limit, timeliness_bound_late_over_the_limit, timeliness_bound_referral, the_order_of_attributes_does_not_change_the_answer, a_duplicate_and_an_unknown_key_are_named_in_order, a_crisp_key_given_unsure_is_a_wrong_type, a_recorded_classification_given_unsure_is_a_wrong_type, a_term_that_is_not_a_list_is_a_wrong_profile, an_unbound_profile_is_a_wrong_profile, a_partial_list_is_a_wrong_profile, an_element_that_is_not_an_attribute_is_a_wrong_profile, an_unbound_key_is_a_wrong_profile, a_number_key_is_an_unknown_key, an_unknown_key_with_an_unbound_value_is_only_unknown, an_unbound_value_of_a_contract_key_is_a_wrong_type, an_unknown_key_repeated_is_named_once, an_empty_profile_has_no_problem, an_unbound_hour_count_is_a_wrong_type, an_unbound_step_is_a_wrong_type, input_problems_come_first_for_the_settled_steps]).
cp_test_fail_names([every_other_bound_status_is_rejected, limb_b_does_not_cite_limb_a]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
