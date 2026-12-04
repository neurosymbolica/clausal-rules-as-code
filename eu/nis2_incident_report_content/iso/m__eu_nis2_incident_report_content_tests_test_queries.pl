% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_content_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_content_queries, [nis2_incident_report_content_profile_keys/1, nis2_incident_report_content_what_if/4]).
:- use_module(m__eu_nis2_incident_report_content_kernel, [nis2_incident_report_content_input_problems/2]).
:- use_module(m__eu_nis2_incident_report_content_nis2_incident_report_content, [report_content_requirement/4, report_content_items/3, report_recipient/3, nis2_incident_report_content_checklist/2]).
:- use_module(m__eu_nis2_incident_report_content_fixtures, [nis2_incident_report_content_profile_for/2, nis2_incident_report_content_assess/2]).

test(profile_keys_are_the_contract_keys) :-
    nis2_incident_report_content_profile_keys(ProfileKeys),
    ProfileKeys == [member_state_provides_notification_to_competent_authority, significant_incident_cross_border_or_cross_sectoral].
test(input_problems_is_served_by_the_query_layer) :-
    nis2_incident_report_content_input_problems([attribute(reporting_member_state, deu)], Problems),
    Problems == [unknown_key(reporting_member_state)].
test(what_if_replaces_a_present_key) :-
    nis2_incident_report_content_profile_for(both_duties, Profile),
    findall(NewStatus, nis2_incident_report_content_what_if(Profile, significant_incident_cross_border_or_cross_sectoral, false, NewStatus), NewStatuses),
    NewStatuses == [duties([competent_authority_forwards_notification_to_csirt])].
test(what_if_adds_an_absent_key) :-
    nis2_incident_report_content_profile_for(missing_judgement, Profile),
    findall(NewStatus, nis2_incident_report_content_what_if(Profile, significant_incident_cross_border_or_cross_sectoral, true, NewStatus), NewStatuses),
    NewStatuses == [duties([competent_authority_forwards_notification_to_csirt, single_point_of_contact_provided_with_relevant_information])].
test(what_if_to_unsure_refers) :-
    nis2_incident_report_content_profile_for(no_duty, Profile),
    nis2_incident_report_content_what_if(Profile, significant_incident_cross_border_or_cross_sectoral, unsure, NewStatus),
    NewStatus == needs_legal_review(open_textured(significant_incident_cross_border_or_cross_sectoral, cite(eu_dir_2022_2555_art_23_1)), [inputs_relied_on([member_state_provides_notification_to_competent_authority - false, significant_incident_cross_border_or_cross_sectoral - unsure])]).
test(what_if_out_of_type_value_is_an_input_problem) :-
    nis2_incident_report_content_profile_for(both_duties, Profile),
    nis2_incident_report_content_what_if(Profile, member_state_provides_notification_to_competent_authority, unsure, NewStatus),
    NewStatus == input_problems([wrong_type(member_state_provides_notification_to_competent_authority)]).
test(what_if_can_repair_a_missing_choice) :-
    nis2_incident_report_content_profile_for(missing_member_state_choice, Profile),
    nis2_incident_report_content_what_if(Profile, member_state_provides_notification_to_competent_authority, false, NewStatus),
    NewStatus = needs_legal_review(_, _).
test(what_if_on_a_non_attribute_list) :-
    nis2_incident_report_content_profile_for(not_attribute_list, Profile),
    findall(NewStatus, nis2_incident_report_content_what_if(Profile, significant_incident_cross_border_or_cross_sectoral, true, NewStatus), NewStatuses),
    NewStatuses == [input_problems([wrong_type(profile)])].
test(what_if_leaves_the_original_answer_alone) :-
    nis2_incident_report_content_assess(both_duties, nis2_incident_report_content_verdict(Status, _)),
    Status == duties([competent_authority_forwards_notification_to_csirt, single_point_of_contact_provided_with_relevant_information]).
test(factual_lookup_cell) :-
    findall(Result, report_content_requirement(final_report, type_of_threat_or_root_cause, Result, _), Results),
    Results == [required].
test(status_determination_recipient) :-
    nis2_incident_report_content_profile_for(csirt_cross_border, Profile),
    findall(Result, report_recipient(Profile, Result, _), Results),
    Results == [csirt].
test(obligation_surfacing_items) :-
    report_content_items(early_warning, items(Items), _),
    Items == [item(suspected_unlawful_or_malicious_acts, required_where_applicable), item(possible_cross_border_impact, required_where_applicable), item(information_enabling_determination_of_cross_border_impact, required)].
test(justification_rows_carry_citations) :-
    nis2_incident_report_content_profile_for(both_duties, Profile),
    nis2_incident_report_content_checklist(Profile, Rows),
    Rows == [item(report_recipient, competent_authority, [cite(eu_dir_2022_2555_art_23_1), cite(eu_dir_2022_2555_art_23_4)]), item(onward_transmission_duties, duties([competent_authority_forwards_notification_to_csirt, single_point_of_contact_provided_with_relevant_information]), [cite(eu_dir_2022_2555_art_23_1)])].
test(justification_status_rows_carry_no_citation) :-
    nis2_incident_report_content_profile_for(missing_member_state_choice, Profile),
    nis2_incident_report_content_checklist(Profile, Rows),
    Rows == [item(report_recipient, indeterminate([member_state_provides_notification_to_competent_authority]), []), item(onward_transmission_duties, indeterminate([member_state_provides_notification_to_competent_authority]), [])].

cp_test_names([profile_keys_are_the_contract_keys, input_problems_is_served_by_the_query_layer, what_if_replaces_a_present_key, what_if_adds_an_absent_key, what_if_to_unsure_refers, what_if_out_of_type_value_is_an_input_problem, what_if_can_repair_a_missing_choice, what_if_on_a_non_attribute_list, what_if_leaves_the_original_answer_alone, factual_lookup_cell, status_determination_recipient, obligation_surfacing_items, justification_rows_carry_citations, justification_status_rows_carry_no_citation]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
