% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_queries, [dsa_arts_20_21_complaints_and_out_of_court_order_profile_keys/1, dsa_arts_20_21_complaints_and_out_of_court_order_what_if/4, unsure/0, absent/0, not_attempted/0, decided_in_favour_of_recipient/0, decided_in_favour_of_provider/0, not_decided_in_favour_of_either/0, selected_out_of_court_body_certified/0, designated_as_very_large_online_platform/0]).
:- use_module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_kernel, [dsa_arts_20_21_complaints_and_out_of_court_order_input_problems/2]).
:- use_module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_dsa_arts_20_21_complaints_and_out_of_court_order, [decide_dsa_arts_20_21_complaints_and_out_of_court_order/2, dsa_arts_20_21_complaints_and_out_of_court_order_checklist/2]).
:- use_module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_fixtures, [dsa_arts_20_21_complaints_and_out_of_court_order_profile_for/2]).

subject_profile(Subject, Profile) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(Subject, Profile).

test(profile_keys_are_the_contract_keys) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_keys(ProfileKeys),
    ProfileKeys == [person_concerned_is_recipient_or_notice_submitter, decision_is_notice_decision_or_listed_decision_on_illegality_or_terms_grounds, complaint_lodged_within_six_months_after_person_informed, complaint_can_be_lodged_electronically_and_free_of_charge, complaint_system_effective, complaint_system_easy_to_access_user_friendly_and_enables_substantiated_complaints, complaint_submitted_through_system, complaint_handled_timely_non_discriminatory_diligent_and_non_arbitrary, complaint_contains_sufficient_grounds_for_reversal, decision_reversed_without_undue_delay, complainant_informed_of_reasoned_decision_without_undue_delay, complainant_informed_of_out_of_court_settlement_and_other_redress, complaint_decision_supervised_by_appropriately_qualified_staff, complaint_decision_not_solely_automated, out_of_court_settlement_information_easily_accessible_clear_and_user_friendly, out_of_court_body_selected_by_person_concerned, same_dispute_already_resolved, provider_engaged_in_good_faith_with_out_of_court_body, out_of_court_decision_outcome, out_of_court_body_found_recipient_manifestly_acted_in_bad_faith, provider_qualifies_as_micro_or_small_enterprise, provider_within_12_months_after_losing_micro_or_small_status, selected_out_of_court_body_certified, designated_as_very_large_online_platform].
test(the_eligibility_verdict_is_one_cited_answer) :-
    subject_profile(large_provider_fully_compliant, Profile),
    findall(Verdict, decide_dsa_arts_20_21_complaints_and_out_of_court_order(Profile, Verdict), [dsa_arts_20_21_complaints_and_out_of_court_order_verdict(provider_compliant, [cite(_)|_])]).
test(the_eligibility_verdict_of_an_open_profile_is_undetermined) :-
    subject_profile(person_key_missing, Profile),
    decide_dsa_arts_20_21_complaints_and_out_of_court_order(Profile, dsa_arts_20_21_complaints_and_out_of_court_order_verdict(compliance_undetermined, _)).
test(the_justification_names_the_failed_question_with_its_citations) :-
    subject_profile(complaint_decision_solely_automated, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_checklist(Profile, Items),
    member(item(complaint_decision, art_20_5_6_complaint_decision_not_compliant, Citations), Items),
    Citations == [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_20_5), cite(eu_reg_2022_2065_art_20_6)].
test(the_justification_hands_an_unsure_judgement_to_the_user) :-
    subject_profile(complaint_system_effectiveness_unsure, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_checklist(Profile, Items),
    member(item(complaint_access, needs_legal_review(open_textured(complaint_system_effective, cite(eu_reg_2022_2065_art_20_1)), _), _), Items).
test(a_what_if_flips_a_compliant_provider) :-
    subject_profile(large_provider_fully_compliant, Profile),
    findall(Status, dsa_arts_20_21_complaints_and_out_of_court_order_what_if(Profile, out_of_court_settlement_information_easily_accessible_clear_and_user_friendly, false, Status), Statuses),
    Statuses == [provider_not_compliant].
test(a_what_if_repairs_a_failed_duty) :-
    subject_profile(large_provider_information_not_clear, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_what_if(Profile, out_of_court_settlement_information_easily_accessible_clear_and_user_friendly, true, provider_compliant).
test(a_what_if_exemption_removes_every_duty) :-
    subject_profile(large_provider_fully_compliant, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_what_if(Profile, provider_qualifies_as_micro_or_small_enterprise, true, no_provider_duty_applies).
test(a_what_if_with_a_wrong_value_is_rejected) :-
    subject_profile(large_provider_fully_compliant, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_what_if(Profile, complaint_system_effective, maybe, profile_rejected).
test(the_re_exported_check_reports_a_wrong_type) :-
    subject_profile(profile_wrong_type, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems(Profile, Problems),
    Problems == [wrong_type(complaint_system_effective)].
test(the_re_exported_check_passes_the_baseline) :-
    subject_profile(large_provider_fully_compliant, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems(Profile, []).
test(the_root_atoms_are_served) :-
    unsure,
    absent,
    not_attempted,
    decided_in_favour_of_recipient,
    decided_in_favour_of_provider,
    not_decided_in_favour_of_either,
    selected_out_of_court_body_certified,
    designated_as_very_large_online_platform.

test(a_what_if_never_keeps_the_old_status_after_a_failure, fail) :-
    subject_profile(large_provider_fully_compliant, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_what_if(Profile, complaint_decision_not_solely_automated, false, provider_compliant).

cp_test_names([profile_keys_are_the_contract_keys, the_eligibility_verdict_is_one_cited_answer, the_eligibility_verdict_of_an_open_profile_is_undetermined, the_justification_names_the_failed_question_with_its_citations, the_justification_hands_an_unsure_judgement_to_the_user, a_what_if_flips_a_compliant_provider, a_what_if_repairs_a_failed_duty, a_what_if_exemption_removes_every_duty, a_what_if_with_a_wrong_value_is_rejected, the_re_exported_check_reports_a_wrong_type, the_re_exported_check_passes_the_baseline, the_root_atoms_are_served]).
cp_test_fail_names([a_what_if_never_keeps_the_old_status_after_a_failure]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
