% SPDX-License-Identifier: EUPL-1.2
:- module(m__ch_swiss_fadp_art24_breach_notification_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ch_swiss_fadp_art24_breach_notification_queries, [swiss_fadp_art24_breach_notification_profile_keys/1, swiss_fadp_art24_breach_notification_what_if/4, swiss_fadp_art24_breach_notification_obligations/2]).
:- use_module(m__ch_swiss_fadp_art24_breach_notification_swiss_fadp_art24_breach_notification, [swiss_fadp_art24_breach_notification_status/2, swiss_fadp_art24_breach_notification_checklist/2, compare_swiss_eu_authority_notification/5]).
:- use_module(m__ch_swiss_fadp_art24_breach_notification_fixtures, [swiss_fadp_art24_breach_notification_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    swiss_fadp_art24_breach_notification_profile_keys(ProfileKeys),
    ProfileKeys == [breach_of_data_security, breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, information_necessary_for_protection_of_data_subject, commissioner_requested_information_of_data_subject, article_26_ground_or_statutory_secrecy_obligation_applies, information_impossible_or_requires_disproportionate_effort, information_ensured_comparably_by_public_announcement, personal_data_breach, breach_unlikely_to_result_in_risk, report_states_nature_of_breach, report_states_time_and_duration_so_far_as_possible, report_states_categories_and_approximate_number_of_personal_data_so_far_as_possible, report_states_categories_and_approximate_number_of_data_subjects_so_far_as_possible, report_states_consequences_including_risks, report_states_measures_taken_or_planned, report_states_contact_person, data_subject_information_states_nature_of_breach, data_subject_information_states_consequences_including_risks, data_subject_information_states_measures_taken_or_planned, data_subject_information_states_contact_person, data_subject_information_in_simple_and_understandable_language].
test(status_reads_the_headline_duty) :-
    swiss_fadp_art24_breach_notification_profile_for(high_risk_breach, Profile),
    findall(Status, swiss_fadp_art24_breach_notification_status(Profile, Status), Statuses),
    Statuses == [authority_notification_required].
test(comparison_names_the_threshold_provisions) :-
    swiss_fadp_art24_breach_notification_profile_for(swiss_not_required_eu_required, Profile),
    findall(Difference - ChangedBy, compare_swiss_eu_authority_notification(Profile, _, _, Difference, ChangedBy), Answers),
    Answers == [differs - [cite(ch_fadp_art_24_1), cite(eu_reg_2016_679_art_33_1)]].
test(comparison_same_has_no_changed_by) :-
    swiss_fadp_art24_breach_notification_profile_for(swiss_and_eu_both_required, Profile),
    compare_swiss_eu_authority_notification(Profile, authority_notification_required, authority_notification_required, same, []).
test(checklist_carries_a_citation_per_item) :-
    swiss_fadp_art24_breach_notification_profile_for(high_risk_breach, Profile),
    swiss_fadp_art24_breach_notification_checklist(Profile, ChecklistItems),
    ChecklistItems == [item(breach_of_data_security, met, cite(ch_fadp_art_5_h)), item(likely_high_risk_to_personality_or_fundamental_rights, met, cite(ch_fadp_art_24_1))].
test(checklist_marks_the_unmet_ground) :-
    swiss_fadp_art24_breach_notification_profile_for(low_risk_breach, Profile),
    swiss_fadp_art24_breach_notification_checklist(Profile, ChecklistItems),
    ChecklistItems == [item(breach_of_data_security, met, cite(ch_fadp_art_5_h)), item(likely_high_risk_to_personality_or_fundamental_rights, unmet(breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights), cite(ch_fadp_art_24_1))].
test(checklist_reports_input_problems) :-
    swiss_fadp_art24_breach_notification_profile_for(crisp_key_given_unsure, Profile),
    swiss_fadp_art24_breach_notification_checklist(Profile, ChecklistItems),
    ChecklistItems == [item(input_check, input_problems([wrong_type(commissioner_requested_information_of_data_subject)]), cite(ch_fadp_art_24_1))].
test(obligations_for_a_high_risk_breach) :-
    swiss_fadp_art24_breach_notification_profile_for(high_risk_breach, Profile),
    findall(Obligations, swiss_fadp_art24_breach_notification_obligations(Profile, Obligations), Answers),
    Answers == [[obligation(controller_report_to_commissioner, authority_notification_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_1)]), obligation(processor_report_to_controller, report_to_controller_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_3)]), obligation(controller_information_of_data_subject, indeterminate([information_necessary_for_protection_of_data_subject]), []), obligation(controller_notification_to_supervisory_authority, indeterminate([personal_data_breach]), [])]].
test(obligations_with_input_problems) :-
    swiss_fadp_art24_breach_notification_profile_for(crisp_key_given_unsure, Profile),
    swiss_fadp_art24_breach_notification_obligations(Profile, Obligations),
    Obligations = [obligation(controller_report_to_commissioner, ControllerResult, [])|_],
    ControllerResult == input_problems([wrong_type(commissioner_requested_information_of_data_subject)]).
test(what_if_lowers_the_risk_of_a_high_risk_breach) :-
    swiss_fadp_art24_breach_notification_profile_for(high_risk_breach, Profile),
    swiss_fadp_art24_breach_notification_what_if(Profile, breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, false, authority_notification_not_required).
test(what_if_unsure_risk_is_referred) :-
    swiss_fadp_art24_breach_notification_profile_for(high_risk_breach, Profile),
    swiss_fadp_art24_breach_notification_what_if(Profile, breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, unsure, NewStatus),
    NewStatus == needs_legal_review(open_textured(breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, cite(ch_fadp_art_24_1)), [inputs_relied_on([breach_of_data_security - true, breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights - unsure])]).
test(what_if_keeps_an_unknown_key_problem) :-
    swiss_fadp_art24_breach_notification_what_if([attribute(zebra, 1)], breach_of_data_security, true, NewStatus),
    NewStatus == input_problems([unknown_key(zebra)]).

test(what_if_does_not_keep_the_old_verdict, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(high_risk_breach, Profile),
    swiss_fadp_art24_breach_notification_what_if(Profile, breach_of_data_security, false, authority_notification_required).

cp_test_names([profile_keys_are_the_contract_keys, status_reads_the_headline_duty, comparison_names_the_threshold_provisions, comparison_same_has_no_changed_by, checklist_carries_a_citation_per_item, checklist_marks_the_unmet_ground, checklist_reports_input_problems, obligations_for_a_high_risk_breach, obligations_with_input_problems, what_if_lowers_the_risk_of_a_high_risk_breach, what_if_unsure_risk_is_referred, what_if_keeps_an_unknown_key_problem]).
cp_test_fail_names([what_if_does_not_keep_the_old_verdict]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
