% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_content_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_content_nis2_incident_report_content, [report_content_requirement/4, report_content_items/3, report_recipient/3, onward_transmission_duties/3, decide_nis2_incident_report_content/2, nis2_incident_report_content_status/2]).
:- use_module(m__eu_nis2_incident_report_content_fixtures, [nis2_incident_report_content_subject/1, nis2_incident_report_content_profile_for/2]).

report_step_list([early_warning, incident_notification, intermediate_report, final_report, progress_report, final_report_after_handling]).

content_item_list([suspected_unlawful_or_malicious_acts, possible_cross_border_impact, update_of_early_warning_information, initial_assessment_including_severity_and_impact, indicators_of_compromise, relevant_status_updates, detailed_description_including_severity_and_impact, type_of_threat_or_root_cause, applied_and_ongoing_mitigation_measures, cross_border_impact, information_enabling_determination_of_cross_border_impact, contact_person]).

expected_status(both_duties, duties([competent_authority_forwards_notification_to_csirt, single_point_of_contact_provided_with_relevant_information])).
expected_status(competent_authority_domestic, duties([competent_authority_forwards_notification_to_csirt])).
expected_status(csirt_cross_border, duties([single_point_of_contact_provided_with_relevant_information])).
expected_status(no_duty, no_onward_transmission_duty).
expected_status(unsure_judgement, needs_legal_review(open_textured(significant_incident_cross_border_or_cross_sectoral, cite(eu_dir_2022_2555_art_23_1)), [inputs_relied_on([member_state_provides_notification_to_competent_authority - true, significant_incident_cross_border_or_cross_sectoral - unsure])])).
expected_status(missing_judgement, indeterminate([significant_incident_cross_border_or_cross_sectoral])).
expected_status(missing_member_state_choice, indeterminate([member_state_provides_notification_to_competent_authority])).
expected_status(fact_key_unsure, input_problems([wrong_type(member_state_provides_notification_to_competent_authority)])).
expected_status(duplicate_fact_key, input_problems([duplicate_key(member_state_provides_notification_to_competent_authority)])).
expected_status(unknown_key_present, input_problems([unknown_key(reporting_member_state)])).
expected_status(not_attribute_list, input_problems([wrong_type(profile)])).

subject_matches_expected(Subject) :-
    nis2_incident_report_content_subject(Subject),
    nis2_incident_report_content_profile_for(Subject, Profile),
    expected_status(Subject, ExpectedStatus),
    findall(Status, nis2_incident_report_content_status(Profile, Status), Statuses),
    Statuses == [ExpectedStatus].

test(every_subject_yields_exactly_its_expected_status) :-
    findall(Subject, nis2_incident_report_content_subject(Subject), Subjects),
    findall(Subject, subject_matches_expected(Subject), MatchingSubjects),
    MatchingSubjects == Subjects.
test(the_final_verdict_carries_a_citation) :-
    nis2_incident_report_content_profile_for(both_duties, Profile),
    decide_nis2_incident_report_content(Profile, nis2_incident_report_content_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(every_pair_answers_exactly_once) :-
    report_step_list(ReportSteps),
    content_item_list(ContentItems),
    findall(ReportStep - ContentItem, (member(ReportStep, ReportSteps), member(ContentItem, ContentItems)), AllPairs),
    findall(ReportStep - ContentItem, (member(ReportStep, ReportSteps), member(ContentItem, ContentItems), report_content_requirement(ReportStep, ContentItem, _, _)), AnsweredPairs),
    AnsweredPairs == AllPairs.
test(the_table_counts_its_qualifiers) :-
    report_step_list(ReportSteps),
    content_item_list(ContentItems),
    findall(Result, (member(ReportStep, ReportSteps), member(ContentItem, ContentItems), report_content_requirement(ReportStep, ContentItem, Result, _)), Results),
    findall(required, member(required, Results), RequiredCells),
    findall(applicable, member(required_where_applicable, Results), ApplicableCells),
    findall(available, member(required_where_available, Results), AvailableCells),
    findall(unnamed, member(not_named_for_this_step, Results), UnnamedCells),
    length(RequiredCells, 12),
    length(ApplicableCells, 6),
    length(AvailableCells, 1),
    length(UnnamedCells, 53).
test(incident_notification_items_enumerated) :-
    findall(Result - Citations, report_content_items(incident_notification, Result, Citations), Answers),
    Answers == [items([item(update_of_early_warning_information, required_where_applicable), item(initial_assessment_including_severity_and_impact, required_where_applicable), item(indicators_of_compromise, required_where_available), item(information_enabling_determination_of_cross_border_impact, required)]) - [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_b), cite(eu_dir_2022_2555_art_23_1)]].
test(intermediate_report_items_enumerated) :-
    findall(Result - Citations, report_content_items(intermediate_report, Result, Citations), Answers),
    Answers == [items([item(relevant_status_updates, required), item(information_enabling_determination_of_cross_border_impact, required)]) - [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_c), cite(eu_dir_2022_2555_art_23_1)]].
test(final_report_items_enumerated) :-
    findall(Result - Citations, report_content_items(final_report, Result, Citations), Answers),
    Answers == [items([item(detailed_description_including_severity_and_impact, required), item(type_of_threat_or_root_cause, required), item(applied_and_ongoing_mitigation_measures, required), item(cross_border_impact, required_where_applicable), item(information_enabling_determination_of_cross_border_impact, required)]) - [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_d), cite(eu_dir_2022_2555_art_23_4_d_i), cite(eu_dir_2022_2555_art_23_4_d_ii), cite(eu_dir_2022_2555_art_23_4_d_iii), cite(eu_dir_2022_2555_art_23_4_d_iv), cite(eu_dir_2022_2555_art_23_1)]].
test(final_report_after_handling_has_the_items_of_point_d) :-
    report_content_items(final_report, FinalResult, _),
    findall(Result, report_content_items(final_report_after_handling, Result, _), Results),
    Results == [FinalResult].
test(recipient_enumerated_true) :-
    findall(Result - Citations, report_recipient([attribute(member_state_provides_notification_to_competent_authority, true)], Result, Citations), Answers),
    Answers == [competent_authority - [cite(eu_dir_2022_2555_art_23_1), cite(eu_dir_2022_2555_art_23_4)]].
test(recipient_enumerated_false) :-
    findall(Result - Citations, report_recipient([attribute(member_state_provides_notification_to_competent_authority, false)], Result, Citations), Answers),
    Answers == [csirt - [cite(eu_dir_2022_2555_art_23_1), cite(eu_dir_2022_2555_art_23_4)]].
test(recipient_enumerated_absent) :-
    findall(Result - Citations, report_recipient([attribute(significant_incident_cross_border_or_cross_sectoral, true)], Result, Citations), Answers),
    Answers == [indeterminate([member_state_provides_notification_to_competent_authority]) - []].
test(onward_absent_judgement_with_csirt) :-
    findall(Result - Citations, onward_transmission_duties([attribute(member_state_provides_notification_to_competent_authority, false)], Result, Citations), Answers),
    Answers == [indeterminate([significant_incident_cross_border_or_cross_sectoral]) - []].
test(onward_both_absent_names_the_member_state_choice) :-
    findall(Result - Citations, onward_transmission_duties([], Result, Citations), Answers),
    Answers == [indeterminate([member_state_provides_notification_to_competent_authority]) - []].

cp_test_names([every_subject_yields_exactly_its_expected_status, the_final_verdict_carries_a_citation, every_pair_answers_exactly_once, the_table_counts_its_qualifiers, incident_notification_items_enumerated, intermediate_report_items_enumerated, final_report_items_enumerated, final_report_after_handling_has_the_items_of_point_d, recipient_enumerated_true, recipient_enumerated_false, recipient_enumerated_absent, onward_absent_judgement_with_csirt, onward_both_absent_names_the_member_state_choice]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
