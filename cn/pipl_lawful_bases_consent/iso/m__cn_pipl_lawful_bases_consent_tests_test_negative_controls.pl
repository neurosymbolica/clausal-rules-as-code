% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_lawful_bases_consent_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_lawful_bases_consent_pipl_lawful_bases_consent, [pipl_lawful_bases_consent_status/2, pipl_lawful_bases_consent_status_values/1, lawful_basis/4, consent_validity/4, withdrawal_method/4, refusal_of_service/3, notice_duty/3, sensitive_processing_conditions/3, separate_consent/4, sensitive_information_notice/3, guardian_consent/4, minor_processing_rules/3]).
:- use_module(m__cn_pipl_lawful_bases_consent_fixtures, [pipl_lawful_bases_consent_profile_for/2]).

subject_status(Subject, Status) :-
    pipl_lawful_bases_consent_profile_for(Subject, Profile),
    pipl_lawful_bases_consent_status(Profile, Status).

test(every_facade_status_is_a_table_atom) :-
    pipl_lawful_bases_consent_status_values(StatusValues),
    member(checklist_satisfied, StatusValues),
    member(checklist_breached, StatusValues),
    member(checklist_open, StatusValues),
    member(input_rejected, StatusValues),
    member(pinned_text_not_applicable, StatusValues).
test(a_timely_notice_is_satisfied) :-
    subject_status(adult_routine_notice_given, checklist_satisfied).
test(a_late_notice_is_breached) :-
    subject_status(adult_notice_given_late, checklist_breached).
test(a_child_with_dedicated_rules_is_satisfied) :-
    subject_status(child_with_guardian_and_dedicated_rules, checklist_satisfied).
test(a_child_without_dedicated_rules_is_breached) :-
    subject_status(child_without_dedicated_rules, checklist_breached).
test(a_necessary_refusal_is_satisfied) :-
    subject_status(refusal_necessary_for_service, checklist_satisfied).
test(an_unnecessary_refusal_is_breached) :-
    subject_status(refusal_not_necessary_for_service, checklist_breached).
test(a_confirmed_sensitivity_is_satisfied) :-
    subject_status(sensitive_information_confirmed, checklist_satisfied).
test(an_unsure_sensitivity_is_open) :-
    subject_status(sensitive_information_judgement_unsure, checklist_open).
test(an_emergency_is_satisfied) :-
    subject_status(emergency_delays_notice, checklist_satisfied).
test(no_emergency_and_no_notice_keys_is_open) :-
    subject_status(no_emergency_notice_unstated, checklist_open).
test(a_text_not_in_force_is_not_applicable) :-
    subject_status(pinned_text_not_in_force, pinned_text_not_applicable).
test(an_unstated_gate_is_open) :-
    subject_status(pinned_text_in_force_unstated, checklist_open).
test(a_crisp_key_given_unsure_is_rejected) :-
    subject_status(crisp_key_given_unsure, input_rejected).
test(consent_obtained_meets_the_basis) :-
    pipl_lawful_bases_consent_profile_for(adult_routine_notice_given, Profile),
    lawful_basis(Profile, consent, basis_met, _).
test(consent_not_obtained_fails_the_basis) :-
    pipl_lawful_bases_consent_profile_for(consent_not_obtained, Profile),
    lawful_basis(Profile, consent, basis_not_met, _).
test(a_text_not_in_force_gives_no_basis) :-
    lawful_basis([attribute(pinned_text_in_force_at_processing, false), attribute(consent_obtained, true)], consent, pinned_text_not_applicable, []).
test(a_full_consent_is_valid) :-
    consent_validity([attribute(pinned_text_in_force_at_processing, true), attribute(consent_fully_informed, true), attribute(consent_voluntary, true), attribute(consent_explicit, true), attribute(purposes_methods_or_categories_changed, false)], consent, consent_valid, [cite(cn_pipl_art_14_p1), cite(cn_pipl_art_14_p2)]).
test(an_implicit_consent_is_not_valid) :-
    consent_validity([attribute(pinned_text_in_force_at_processing, true), attribute(consent_fully_informed, true), attribute(consent_voluntary, true), attribute(consent_explicit, false), attribute(purposes_methods_or_categories_changed, false)], consent, consent_not_valid, [cite(cn_pipl_art_14_p1)]).
test(a_change_without_renewal_needs_renewed_consent) :-
    consent_validity([attribute(pinned_text_in_force_at_processing, true), attribute(consent_fully_informed, true), attribute(consent_voluntary, true), attribute(consent_explicit, true), attribute(purposes_methods_or_categories_changed, true), attribute(consent_obtained_again_after_change, false)], consent, renewed_consent_required, [cite(cn_pipl_art_14_p2)]).
test(a_convenient_withdrawal_meets_the_requirement) :-
    withdrawal_method([attribute(pinned_text_in_force_at_processing, true), attribute(convenient_withdrawal_method_provided, true)], consent, requirement_met, [cite(cn_pipl_art_15_p1)]).
test(no_convenient_withdrawal_fails_the_requirement) :-
    withdrawal_method([attribute(pinned_text_in_force_at_processing, true), attribute(convenient_withdrawal_method_provided, false)], consent, requirement_not_met, [cite(cn_pipl_art_15_p1)]).
test(another_item_needs_no_withdrawal_method) :-
    withdrawal_method([attribute(pinned_text_in_force_at_processing, true), attribute(convenient_withdrawal_method_provided, false)], statutory_duty_or_obligation, not_required, [cite(cn_pipl_art_15_p1)]).
test(a_necessary_refusal_is_permitted) :-
    pipl_lawful_bases_consent_profile_for(refusal_necessary_for_service, Profile),
    refusal_of_service(Profile, refusal_permitted, [cite(cn_pipl_art_16_p1)]).
test(an_unnecessary_refusal_is_prohibited) :-
    pipl_lawful_bases_consent_profile_for(refusal_not_necessary_for_service, Profile),
    refusal_of_service(Profile, refusal_prohibited, [cite(cn_pipl_art_16_p1)]).
test(no_refusal_is_no_refusal) :-
    pipl_lawful_bases_consent_profile_for(adult_routine_notice_given, Profile),
    refusal_of_service(Profile, no_refusal, [cite(cn_pipl_art_16_p1)]).
test(an_emergency_delays_the_notice) :-
    pipl_lawful_bases_consent_profile_for(emergency_delays_notice, Profile),
    notice_duty(Profile, notice_after_emergency_ends, _).
test(no_emergency_names_the_first_notice_key) :-
    pipl_lawful_bases_consent_profile_for(no_emergency_notice_unstated, Profile),
    notice_duty(Profile, Result, []),
    Result == indeterminate([notice_given_before_processing]).
test(a_confidentiality_law_dispenses_with_notice) :-
    notice_duty([attribute(pinned_text_in_force_at_processing, true), attribute(confidentiality_or_no_notice_prescribed_by_law, true)], notice_not_required, [cite(cn_pipl_art_18_p1)]).
test(a_child_with_every_condition_is_met) :-
    sensitive_processing_conditions([attribute(pinned_text_in_force_at_processing, true), attribute(individual_under_fourteen, true), attribute(specific_purpose_for_sensitive_information, true), attribute(sufficient_necessity_for_sensitive_information, true), attribute(strict_protection_measures_taken, true)], conditions_met, [cite(cn_pipl_art_28_p1), cite(cn_pipl_art_28_p2)]).
test(a_child_without_strict_measures_is_not_met) :-
    sensitive_processing_conditions([attribute(pinned_text_in_force_at_processing, true), attribute(individual_under_fourteen, true), attribute(specific_purpose_for_sensitive_information, true), attribute(sufficient_necessity_for_sensitive_information, true), attribute(strict_protection_measures_taken, false)], conditions_not_met, [cite(cn_pipl_art_28_p1), cite(cn_pipl_art_28_p2)]).
test(an_adult_with_ordinary_information_is_not_sensitive) :-
    pipl_lawful_bases_consent_profile_for(adult_routine_notice_given, Profile),
    sensitive_processing_conditions(Profile, not_sensitive, [cite(cn_pipl_art_28_p1)]).
test(a_met_contract_item_lifts_separate_consent) :-
    separate_consent([attribute(pinned_text_in_force_at_processing, true), attribute(necessary_for_contract_or_human_resources, true), attribute(sensitive_personal_information, true)], contract_or_human_resources, not_required, [cite(cn_pipl_art_13_p2), cite(cn_pipl_art_28_p1), cite(cn_pipl_art_29_p1)]).
test(a_failed_contract_item_needs_separate_consent) :-
    separate_consent([attribute(pinned_text_in_force_at_processing, true), attribute(necessary_for_contract_or_human_resources, false), attribute(sensitive_personal_information, true), attribute(separate_consent_obtained, true), attribute(written_consent_prescribed_by_law, false)], contract_or_human_resources, requirement_met, [cite(cn_pipl_art_29_p1)]).
test(a_missing_written_consent_is_not_met) :-
    separate_consent([attribute(pinned_text_in_force_at_processing, true), attribute(sensitive_personal_information, true), attribute(separate_consent_obtained, true), attribute(written_consent_prescribed_by_law, true), attribute(written_consent_obtained, false)], consent, requirement_not_met, [cite(cn_pipl_art_29_p1)]).
test(a_told_necessity_and_impact_is_met) :-
    sensitive_information_notice([attribute(pinned_text_in_force_at_processing, true), attribute(confidentiality_or_no_notice_prescribed_by_law, false), attribute(individual_under_fourteen, true), attribute(necessity_and_impact_notified, true)], requirement_met, [cite(cn_pipl_art_30_p1)]).
test(an_untold_necessity_and_impact_is_not_met) :-
    sensitive_information_notice([attribute(pinned_text_in_force_at_processing, true), attribute(confidentiality_or_no_notice_prescribed_by_law, false), attribute(individual_under_fourteen, true), attribute(necessity_and_impact_notified, false)], requirement_not_met, [cite(cn_pipl_art_30_p1)]).
test(a_confidentiality_law_lifts_the_added_notice) :-
    sensitive_information_notice([attribute(pinned_text_in_force_at_processing, true), attribute(confidentiality_or_no_notice_prescribed_by_law, true), attribute(individual_under_fourteen, true), attribute(necessity_and_impact_notified, false)], not_required, [cite(cn_pipl_art_18_p1), cite(cn_pipl_art_28_p1), cite(cn_pipl_art_30_p1)]).
test(a_guardian_consent_meets_the_requirement) :-
    pipl_lawful_bases_consent_profile_for(child_with_guardian_and_dedicated_rules, Profile),
    guardian_consent(Profile, consent, requirement_met, [cite(cn_pipl_art_31_p1)]).
test(no_guardian_consent_fails_the_requirement) :-
    pipl_lawful_bases_consent_profile_for(child_without_guardian_consent, Profile),
    guardian_consent(Profile, consent, requirement_not_met, [cite(cn_pipl_art_31_p1)]).
test(a_met_contract_item_lifts_guardian_consent) :-
    pipl_lawful_bases_consent_profile_for(child_without_guardian_consent, Profile),
    guardian_consent(Profile, contract_or_human_resources, not_required, [cite(cn_pipl_art_13_p2), cite(cn_pipl_art_31_p1)]).
test(an_adult_needs_no_guardian_consent) :-
    pipl_lawful_bases_consent_profile_for(adult_routine_notice_given, Profile),
    guardian_consent(Profile, consent, not_required, [cite(cn_pipl_art_13_p2), cite(cn_pipl_art_31_p1)]).
test(dedicated_rules_meet_the_requirement) :-
    pipl_lawful_bases_consent_profile_for(child_with_guardian_and_dedicated_rules, Profile),
    minor_processing_rules(Profile, requirement_met, [cite(cn_pipl_art_31_p2)]).
test(no_dedicated_rules_fail_the_requirement) :-
    pipl_lawful_bases_consent_profile_for(child_without_dedicated_rules, Profile),
    minor_processing_rules(Profile, requirement_not_met, [cite(cn_pipl_art_31_p2)]).

test(a_late_notice_is_not_satisfied, fail) :-
    subject_status(adult_notice_given_late, checklist_satisfied).
test(a_child_without_dedicated_rules_is_not_satisfied, fail) :-
    subject_status(child_without_dedicated_rules, checklist_satisfied).
test(an_unnecessary_refusal_is_not_satisfied, fail) :-
    subject_status(refusal_not_necessary_for_service, checklist_satisfied).
test(an_unsure_sensitivity_is_not_satisfied, fail) :-
    subject_status(sensitive_information_judgement_unsure, checklist_satisfied).
test(no_emergency_and_no_notice_keys_is_not_satisfied, fail) :-
    subject_status(no_emergency_notice_unstated, checklist_satisfied).
test(a_text_not_in_force_is_not_satisfied, fail) :-
    subject_status(pinned_text_not_in_force, checklist_satisfied).
test(an_unstated_gate_is_not_satisfied, fail) :-
    subject_status(pinned_text_in_force_unstated, checklist_satisfied).
test(a_crisp_key_given_unsure_is_not_satisfied, fail) :-
    subject_status(crisp_key_given_unsure, checklist_satisfied).
test(consent_not_obtained_does_not_meet_the_basis, fail) :-
    pipl_lawful_bases_consent_profile_for(consent_not_obtained, Profile),
    lawful_basis(Profile, consent, basis_met, _).
test(a_text_not_in_force_is_not_basis_met, fail) :-
    lawful_basis([attribute(pinned_text_in_force_at_processing, false), attribute(consent_obtained, true)], consent, basis_met, _).
test(an_implicit_consent_is_not_consent_valid, fail) :-
    consent_validity([attribute(pinned_text_in_force_at_processing, true), attribute(consent_fully_informed, true), attribute(consent_voluntary, true), attribute(consent_explicit, false), attribute(purposes_methods_or_categories_changed, false)], consent, consent_valid, _).
test(a_change_without_renewal_is_not_consent_valid, fail) :-
    consent_validity([attribute(pinned_text_in_force_at_processing, true), attribute(consent_fully_informed, true), attribute(consent_voluntary, true), attribute(consent_explicit, true), attribute(purposes_methods_or_categories_changed, true), attribute(consent_obtained_again_after_change, false)], consent, consent_valid, _).
test(no_convenient_withdrawal_is_not_met, fail) :-
    withdrawal_method([attribute(pinned_text_in_force_at_processing, true), attribute(convenient_withdrawal_method_provided, false)], consent, requirement_met, _).
test(an_unnecessary_refusal_is_not_permitted, fail) :-
    pipl_lawful_bases_consent_profile_for(refusal_not_necessary_for_service, Profile),
    refusal_of_service(Profile, refusal_permitted, _).
test(no_emergency_does_not_delay_the_notice, fail) :-
    pipl_lawful_bases_consent_profile_for(no_emergency_notice_unstated, Profile),
    notice_duty(Profile, notice_after_emergency_ends, _).
test(without_a_confidentiality_law_notice_is_due, fail) :-
    notice_duty([attribute(pinned_text_in_force_at_processing, true), attribute(confidentiality_or_no_notice_prescribed_by_law, false)], notice_not_required, _).
test(a_child_without_strict_measures_is_not_conditions_met, fail) :-
    sensitive_processing_conditions([attribute(pinned_text_in_force_at_processing, true), attribute(individual_under_fourteen, true), attribute(specific_purpose_for_sensitive_information, true), attribute(sufficient_necessity_for_sensitive_information, true), attribute(strict_protection_measures_taken, false)], conditions_met, _).
test(a_failed_contract_item_is_not_lifted, fail) :-
    separate_consent([attribute(pinned_text_in_force_at_processing, true), attribute(necessary_for_contract_or_human_resources, false), attribute(sensitive_personal_information, true), attribute(separate_consent_obtained, true), attribute(written_consent_prescribed_by_law, false)], contract_or_human_resources, not_required, _).
test(a_missing_written_consent_is_not_requirement_met, fail) :-
    separate_consent([attribute(pinned_text_in_force_at_processing, true), attribute(sensitive_personal_information, true), attribute(separate_consent_obtained, true), attribute(written_consent_prescribed_by_law, true), attribute(written_consent_obtained, false)], consent, requirement_met, _).
test(an_untold_necessity_and_impact_is_not_requirement_met, fail) :-
    sensitive_information_notice([attribute(pinned_text_in_force_at_processing, true), attribute(confidentiality_or_no_notice_prescribed_by_law, false), attribute(individual_under_fourteen, true), attribute(necessity_and_impact_notified, false)], requirement_met, _).
test(no_guardian_consent_is_not_met, fail) :-
    pipl_lawful_bases_consent_profile_for(child_without_guardian_consent, Profile),
    guardian_consent(Profile, consent, requirement_met, _).
test(no_dedicated_rules_are_not_met, fail) :-
    pipl_lawful_bases_consent_profile_for(child_without_dedicated_rules, Profile),
    minor_processing_rules(Profile, requirement_met, _).

cp_test_names([every_facade_status_is_a_table_atom, a_timely_notice_is_satisfied, a_late_notice_is_breached, a_child_with_dedicated_rules_is_satisfied, a_child_without_dedicated_rules_is_breached, a_necessary_refusal_is_satisfied, an_unnecessary_refusal_is_breached, a_confirmed_sensitivity_is_satisfied, an_unsure_sensitivity_is_open, an_emergency_is_satisfied, no_emergency_and_no_notice_keys_is_open, a_text_not_in_force_is_not_applicable, an_unstated_gate_is_open, a_crisp_key_given_unsure_is_rejected, consent_obtained_meets_the_basis, consent_not_obtained_fails_the_basis, a_text_not_in_force_gives_no_basis, a_full_consent_is_valid, an_implicit_consent_is_not_valid, a_change_without_renewal_needs_renewed_consent, a_convenient_withdrawal_meets_the_requirement, no_convenient_withdrawal_fails_the_requirement, another_item_needs_no_withdrawal_method, a_necessary_refusal_is_permitted, an_unnecessary_refusal_is_prohibited, no_refusal_is_no_refusal, an_emergency_delays_the_notice, no_emergency_names_the_first_notice_key, a_confidentiality_law_dispenses_with_notice, a_child_with_every_condition_is_met, a_child_without_strict_measures_is_not_met, an_adult_with_ordinary_information_is_not_sensitive, a_met_contract_item_lifts_separate_consent, a_failed_contract_item_needs_separate_consent, a_missing_written_consent_is_not_met, a_told_necessity_and_impact_is_met, an_untold_necessity_and_impact_is_not_met, a_confidentiality_law_lifts_the_added_notice, a_guardian_consent_meets_the_requirement, no_guardian_consent_fails_the_requirement, a_met_contract_item_lifts_guardian_consent, an_adult_needs_no_guardian_consent, dedicated_rules_meet_the_requirement, no_dedicated_rules_fail_the_requirement]).
cp_test_fail_names([a_late_notice_is_not_satisfied, a_child_without_dedicated_rules_is_not_satisfied, an_unnecessary_refusal_is_not_satisfied, an_unsure_sensitivity_is_not_satisfied, no_emergency_and_no_notice_keys_is_not_satisfied, a_text_not_in_force_is_not_satisfied, an_unstated_gate_is_not_satisfied, a_crisp_key_given_unsure_is_not_satisfied, consent_not_obtained_does_not_meet_the_basis, a_text_not_in_force_is_not_basis_met, an_implicit_consent_is_not_consent_valid, a_change_without_renewal_is_not_consent_valid, no_convenient_withdrawal_is_not_met, an_unnecessary_refusal_is_not_permitted, no_emergency_does_not_delay_the_notice, without_a_confidentiality_law_notice_is_due, a_child_without_strict_measures_is_not_conditions_met, a_failed_contract_item_is_not_lifted, a_missing_written_consent_is_not_requirement_met, an_untold_necessity_and_impact_is_not_requirement_met, no_guardian_consent_is_not_met, no_dedicated_rules_are_not_met]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
