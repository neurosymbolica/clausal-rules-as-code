% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_content_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_content_nis2_incident_report_content, [report_content_requirement/4, report_content_items/3, report_recipient/3, onward_transmission_duties/3, decide_nis2_incident_report_content/2, nis2_incident_report_content_status/2, nis2_incident_report_content_checklist/2, nis2_incident_report_content_decision_resolvable/1, nis2_incident_report_content_status_values/1]).
:- use_module(m__eu_nis2_incident_report_content_kernel, [nis2_incident_report_content_input_problems/2]).
:- use_module(m__eu_nis2_incident_report_content_queries, [nis2_incident_report_content_what_if/4, nis2_incident_report_content_profile_keys/1]).
:- use_module(m__eu_nis2_incident_report_content_fixtures, [nis2_incident_report_content_subject/1, nis2_incident_report_content_profile_for/2, nis2_incident_report_content_assess/2]).

subject_verdicts(Subject, Verdicts) :-
    findall(Verdict, nis2_incident_report_content_assess(Subject, Verdict), Verdicts).

subjects_resolve_once([]).
subjects_resolve_once([Subject|Subjects]) :-
    subject_verdicts(Subject, Verdicts),
    length(Verdicts, 1),
    subjects_resolve_once(Subjects).

subjects_have_checklists([]).
subjects_have_checklists([Subject|Subjects]) :-
    nis2_incident_report_content_profile_for(Subject, Profile),
    findall(Checklist, nis2_incident_report_content_checklist(Profile, Checklist), Checklists),
    Checklists = [[_|_]],
    subjects_have_checklists(Subjects).

subjects_status_in_vocabulary([], _).
subjects_status_in_vocabulary([Subject|Subjects], StatusValues) :-
    nis2_incident_report_content_assess(Subject, nis2_incident_report_content_verdict(Status, _)),
    functor(Status, Name, _),
    member(Name, StatusValues),
    subjects_status_in_vocabulary(Subjects, StatusValues).

test(every_subject_resolves_exactly_once) :-
    findall(Subject, nis2_incident_report_content_subject(Subject), Subjects),
    length(Subjects, 11),
    subjects_resolve_once(Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, nis2_incident_report_content_subject(Subject), Subjects),
    subjects_have_checklists(Subjects).
test(every_subject_status_is_in_the_vocabulary) :-
    findall(Subject, nis2_incident_report_content_subject(Subject), Subjects),
    nis2_incident_report_content_status_values(StatusValues),
    subjects_status_in_vocabulary(Subjects, StatusValues).
test(both_duties_subject) :-
    subject_verdicts(both_duties, Verdicts),
    Verdicts == [nis2_incident_report_content_verdict(duties([competent_authority_forwards_notification_to_csirt, single_point_of_contact_provided_with_relevant_information]), [cite(eu_dir_2022_2555_art_23_1)])].
test(competent_authority_domestic_subject) :-
    subject_verdicts(competent_authority_domestic, Verdicts),
    Verdicts == [nis2_incident_report_content_verdict(duties([competent_authority_forwards_notification_to_csirt]), [cite(eu_dir_2022_2555_art_23_1)])].
test(csirt_cross_border_subject) :-
    subject_verdicts(csirt_cross_border, Verdicts),
    Verdicts == [nis2_incident_report_content_verdict(duties([single_point_of_contact_provided_with_relevant_information]), [cite(eu_dir_2022_2555_art_23_1)])].
test(no_duty_subject) :-
    subject_verdicts(no_duty, Verdicts),
    Verdicts == [nis2_incident_report_content_verdict(no_onward_transmission_duty, [cite(eu_dir_2022_2555_art_23_1)])].
test(unsure_judgement_subject_refers) :-
    subject_verdicts(unsure_judgement, Verdicts),
    Verdicts == [nis2_incident_report_content_verdict(needs_legal_review(open_textured(significant_incident_cross_border_or_cross_sectoral, cite(eu_dir_2022_2555_art_23_1)), [inputs_relied_on([member_state_provides_notification_to_competent_authority - true, significant_incident_cross_border_or_cross_sectoral - unsure])]), [])].
test(referral_context_with_optional_provenance_keeps_its_pairs) :-
    nis2_incident_report_content_profile_for(unsure_judgement, Profile),
    onward_transmission_duties(Profile, needs_legal_review(_, Context), []),
    append(Context, [provenance(onward_transmission_duties, [cite(eu_dir_2022_2555_art_23_1)])], ContextWithProvenance),
    ContextWithProvenance = [inputs_relied_on(Pairs), provenance(Clause, ClauseCitations)],
    Pairs == [member_state_provides_notification_to_competent_authority - true, significant_incident_cross_border_or_cross_sectoral - unsure],
    Clause == onward_transmission_duties,
    ClauseCitations == [cite(eu_dir_2022_2555_art_23_1)].
test(missing_judgement_subject) :-
    subject_verdicts(missing_judgement, Verdicts),
    Verdicts == [nis2_incident_report_content_verdict(indeterminate([significant_incident_cross_border_or_cross_sectoral]), [])].
test(missing_member_state_choice_subject_named_before_referral) :-
    subject_verdicts(missing_member_state_choice, Verdicts),
    Verdicts == [nis2_incident_report_content_verdict(indeterminate([member_state_provides_notification_to_competent_authority]), [])].
test(fact_key_unsure_subject) :-
    subject_verdicts(fact_key_unsure, Verdicts),
    Verdicts == [nis2_incident_report_content_verdict(input_problems([wrong_type(member_state_provides_notification_to_competent_authority)]), [])].
test(duplicate_fact_key_subject) :-
    subject_verdicts(duplicate_fact_key, Verdicts),
    Verdicts == [nis2_incident_report_content_verdict(input_problems([duplicate_key(member_state_provides_notification_to_competent_authority)]), [])].
test(unknown_key_present_subject) :-
    subject_verdicts(unknown_key_present, Verdicts),
    Verdicts == [nis2_incident_report_content_verdict(input_problems([unknown_key(reporting_member_state)]), [])].
test(not_attribute_list_subject) :-
    subject_verdicts(not_attribute_list, Verdicts),
    Verdicts == [nis2_incident_report_content_verdict(input_problems([wrong_type(profile)]), [])].
test(recipient_competent_authority_subject) :-
    nis2_incident_report_content_profile_for(competent_authority_domestic, Profile),
    findall(Result - Citations, report_recipient(Profile, Result, Citations), Answers),
    Answers == [competent_authority - [cite(eu_dir_2022_2555_art_23_1), cite(eu_dir_2022_2555_art_23_4)]].
test(recipient_csirt_subject) :-
    nis2_incident_report_content_profile_for(csirt_cross_border, Profile),
    findall(Result - Citations, report_recipient(Profile, Result, Citations), Answers),
    Answers == [csirt - [cite(eu_dir_2022_2555_art_23_1), cite(eu_dir_2022_2555_art_23_4)]].
test(recipient_final_when_only_the_judgement_is_missing) :-
    nis2_incident_report_content_profile_for(missing_judgement, Profile),
    report_recipient(Profile, competent_authority, [_|_]).
test(recipient_missing_choice) :-
    nis2_incident_report_content_profile_for(missing_member_state_choice, Profile),
    findall(Result - Citations, report_recipient(Profile, Result, Citations), Answers),
    Answers == [indeterminate([member_state_provides_notification_to_competent_authority]) - []].
test(status_projection_matches_onward_duties) :-
    nis2_incident_report_content_profile_for(both_duties, Profile),
    nis2_incident_report_content_status(Profile, Status),
    onward_transmission_duties(Profile, Result, _),
    Status == Result.
test(lookup_incident_notification_initial_assessment) :-
    findall(Result - Citations, report_content_requirement(incident_notification, initial_assessment_including_severity_and_impact, Result, Citations), Answers),
    Answers == [required_where_applicable - [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_b)]].
test(lookup_intermediate_status_updates_required) :-
    report_content_requirement(intermediate_report, relevant_status_updates, Result, Citations),
    Result == required,
    Citations == [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_c)].
test(lookup_final_report_cross_border_impact) :-
    report_content_requirement(final_report, cross_border_impact, Result, Citations),
    Result == required_where_applicable,
    Citations == [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_d), cite(eu_dir_2022_2555_art_23_4_d_iv)].
test(lookup_contact_person_not_named) :-
    report_content_requirement(early_warning, contact_person, Result, Citations),
    Result == not_named_for_this_step,
    Citations == [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_a)].
test(lookup_number_and_compound_arguments_at_fault) :-
    findall(Result - Citations, report_content_requirement(42, item(contact_person), Result, Citations), Answers),
    Answers == [input_problems([wrong_type(step), wrong_type(content_item)]) - []].
test(lookup_unbound_content_item_at_fault) :-
    report_content_requirement(final_report, _, Result, Citations),
    Result == input_problems([wrong_type(content_item)]),
    Citations == [].
test(items_incident_notification) :-
    findall(Result - Citations, report_content_items(incident_notification, Result, Citations), Answers),
    Answers == [items([item(update_of_early_warning_information, required_where_applicable), item(initial_assessment_including_severity_and_impact, required_where_applicable), item(indicators_of_compromise, required_where_available), item(information_enabling_determination_of_cross_border_impact, required)]) - [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_b), cite(eu_dir_2022_2555_art_23_1)]].
test(items_final_report) :-
    report_content_items(final_report, Result, Citations),
    Result == items([item(detailed_description_including_severity_and_impact, required), item(type_of_threat_or_root_cause, required), item(applied_and_ongoing_mitigation_measures, required), item(cross_border_impact, required_where_applicable), item(information_enabling_determination_of_cross_border_impact, required)]),
    Citations == [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_d), cite(eu_dir_2022_2555_art_23_4_d_i), cite(eu_dir_2022_2555_art_23_4_d_ii), cite(eu_dir_2022_2555_art_23_4_d_iii), cite(eu_dir_2022_2555_art_23_4_d_iv), cite(eu_dir_2022_2555_art_23_1)].
test(items_intermediate_report) :-
    report_content_items(intermediate_report, Result, _),
    Result == items([item(relevant_status_updates, required), item(information_enabling_determination_of_cross_border_impact, required)]).
test(items_progress_report_empty) :-
    report_content_items(progress_report, items([]), [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_e)]).
test(items_unbound_step_at_fault) :-
    findall(Result - Citations, report_content_items(_, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(step)]) - []].
test(onward_absent_profile_keys_names_the_fact_key) :-
    findall(Result, onward_transmission_duties([], Result, _), Results),
    Results == [indeterminate([member_state_provides_notification_to_competent_authority])].
test(onward_unsure_with_csirt_refers_with_false_pair) :-
    onward_transmission_duties([attribute(member_state_provides_notification_to_competent_authority, false), attribute(significant_incident_cross_border_or_cross_sectoral, unsure)], needs_legal_review(_, [inputs_relied_on(Pairs)]), []),
    Pairs == [member_state_provides_notification_to_competent_authority - false, significant_incident_cross_border_or_cross_sectoral - unsure].
test(input_check_well_formed) :-
    nis2_incident_report_content_profile_for(both_duties, Profile),
    findall(Problems, nis2_incident_report_content_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(input_check_empty_profile_is_well_formed) :-
    nis2_incident_report_content_input_problems([], []).
test(input_check_unbound_profile) :-
    findall(Problems, nis2_incident_report_content_input_problems(_, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(input_check_partial_list) :-
    nis2_incident_report_content_input_problems([attribute(significant_incident_cross_border_or_cross_sectoral, true)|_], Problems),
    Problems == [wrong_type(profile)].
test(input_check_contract_key_before_unknown_key) :-
    nis2_incident_report_content_input_problems([attribute(reporting_member_state, 1), attribute(significant_incident_cross_border_or_cross_sectoral, maybe)], Problems),
    Problems == [wrong_type(significant_incident_cross_border_or_cross_sectoral), unknown_key(reporting_member_state)].
test(input_check_unbound_value_of_contract_key) :-
    nis2_incident_report_content_input_problems([attribute(member_state_provides_notification_to_competent_authority, _)], Problems),
    Problems == [wrong_type(member_state_provides_notification_to_competent_authority)].
test(input_check_unknown_key_value_not_checked) :-
    nis2_incident_report_content_input_problems([attribute(reporting_member_state, _)], Problems),
    Problems == [unknown_key(reporting_member_state)].
test(input_check_variable_keys_by_identity) :-
    nis2_incident_report_content_input_problems([attribute(FirstKey, 1), attribute(SecondKey, 2), attribute(FirstKey, 3)], Problems),
    Problems == [unknown_key(FirstKey), unknown_key(SecondKey)].
test(input_check_integer_and_float_keys_differ) :-
    nis2_incident_report_content_input_problems([attribute(7, a), attribute(7.0, b), attribute(7, c)], Problems),
    Problems == [unknown_key(7), unknown_key(7.0)].
test(input_check_duplicate_with_equal_values) :-
    nis2_incident_report_content_input_problems([attribute(significant_incident_cross_border_or_cross_sectoral, true), attribute(significant_incident_cross_border_or_cross_sectoral, true)], Problems),
    Problems == [duplicate_key(significant_incident_cross_border_or_cross_sectoral)].
test(what_if_turns_on_the_forwarding_duty) :-
    nis2_incident_report_content_profile_for(no_duty, Profile),
    findall(Status, nis2_incident_report_content_what_if(Profile, member_state_provides_notification_to_competent_authority, true, Status), Statuses),
    Statuses == [duties([competent_authority_forwards_notification_to_csirt])].
test(what_if_adds_an_absent_key) :-
    nis2_incident_report_content_profile_for(missing_judgement, Profile),
    nis2_incident_report_content_what_if(Profile, significant_incident_cross_border_or_cross_sectoral, true, Status),
    Status == duties([competent_authority_forwards_notification_to_csirt, single_point_of_contact_provided_with_relevant_information]).
test(what_if_on_a_non_attribute_list) :-
    findall(Status, nis2_incident_report_content_what_if(not_a_profile, significant_incident_cross_border_or_cross_sectoral, true, Status), Statuses),
    Statuses == [input_problems([wrong_type(profile)])].
test(profile_keys_in_contract_order) :-
    nis2_incident_report_content_profile_keys(Keys),
    Keys == [member_state_provides_notification_to_competent_authority, significant_incident_cross_border_or_cross_sectoral].
test(checklist_rows_carry_citations_on_a_subject) :-
    nis2_incident_report_content_profile_for(csirt_cross_border, Profile),
    nis2_incident_report_content_checklist(Profile, Checklist),
    Checklist == [item(report_recipient, csirt, [cite(eu_dir_2022_2555_art_23_1), cite(eu_dir_2022_2555_art_23_4)]), item(onward_transmission_duties, duties([single_point_of_contact_provided_with_relevant_information]), [cite(eu_dir_2022_2555_art_23_1)])].
test(decision_resolvable_on_a_subject) :-
    nis2_incident_report_content_profile_for(no_duty, Profile),
    nis2_incident_report_content_decision_resolvable(Profile),
    decide_nis2_incident_report_content(Profile, nis2_incident_report_content_verdict(no_onward_transmission_duty, _)).

test(competent_authority_domestic_is_not_both_duties, fail) :-
    nis2_incident_report_content_assess(competent_authority_domestic, nis2_incident_report_content_verdict(duties([competent_authority_forwards_notification_to_csirt, single_point_of_contact_provided_with_relevant_information]), _)).
test(csirt_cross_border_is_not_no_duty, fail) :-
    nis2_incident_report_content_assess(csirt_cross_border, nis2_incident_report_content_verdict(no_onward_transmission_duty, _)).
test(no_duty_is_not_duties, fail) :-
    nis2_incident_report_content_assess(no_duty, nis2_incident_report_content_verdict(duties(_), _)).
test(unsure_judgement_is_not_a_final_duty, fail) :-
    nis2_incident_report_content_assess(unsure_judgement, nis2_incident_report_content_verdict(duties(_), _)).
test(referral_context_carries_no_provenance_item, fail) :-
    nis2_incident_report_content_profile_for(unsure_judgement, Profile),
    onward_transmission_duties(Profile, needs_legal_review(_, Context), []),
    member(provenance(_, _), Context).
test(missing_member_state_choice_does_not_refer, fail) :-
    nis2_incident_report_content_assess(missing_member_state_choice, nis2_incident_report_content_verdict(needs_legal_review(_, _), _)).
test(recipient_csirt_subject_is_not_competent_authority, fail) :-
    nis2_incident_report_content_profile_for(csirt_cross_border, Profile),
    report_recipient(Profile, competent_authority, _).
test(lookup_intermediate_status_updates_not_where_applicable, fail) :-
    report_content_requirement(intermediate_report, relevant_status_updates, required_where_applicable, _).
test(items_progress_report_names_no_item, fail) :-
    report_content_items(progress_report, items([_|_]), _).

cp_test_names([every_subject_resolves_exactly_once, every_subject_has_a_non_empty_checklist, every_subject_status_is_in_the_vocabulary, both_duties_subject, competent_authority_domestic_subject, csirt_cross_border_subject, no_duty_subject, unsure_judgement_subject_refers, referral_context_with_optional_provenance_keeps_its_pairs, missing_judgement_subject, missing_member_state_choice_subject_named_before_referral, fact_key_unsure_subject, duplicate_fact_key_subject, unknown_key_present_subject, not_attribute_list_subject, recipient_competent_authority_subject, recipient_csirt_subject, recipient_final_when_only_the_judgement_is_missing, recipient_missing_choice, status_projection_matches_onward_duties, lookup_incident_notification_initial_assessment, lookup_intermediate_status_updates_required, lookup_final_report_cross_border_impact, lookup_contact_person_not_named, lookup_number_and_compound_arguments_at_fault, lookup_unbound_content_item_at_fault, items_incident_notification, items_final_report, items_intermediate_report, items_progress_report_empty, items_unbound_step_at_fault, onward_absent_profile_keys_names_the_fact_key, onward_unsure_with_csirt_refers_with_false_pair, input_check_well_formed, input_check_empty_profile_is_well_formed, input_check_unbound_profile, input_check_partial_list, input_check_contract_key_before_unknown_key, input_check_unbound_value_of_contract_key, input_check_unknown_key_value_not_checked, input_check_variable_keys_by_identity, input_check_integer_and_float_keys_differ, input_check_duplicate_with_equal_values, what_if_turns_on_the_forwarding_duty, what_if_adds_an_absent_key, what_if_on_a_non_attribute_list, profile_keys_in_contract_order, checklist_rows_carry_citations_on_a_subject, decision_resolvable_on_a_subject]).
cp_test_fail_names([competent_authority_domestic_is_not_both_duties, csirt_cross_border_is_not_no_duty, no_duty_is_not_duties, unsure_judgement_is_not_a_final_duty, referral_context_carries_no_provenance_item, missing_member_state_choice_does_not_refer, recipient_csirt_subject_is_not_competent_authority, lookup_intermediate_status_updates_not_where_applicable, items_progress_report_names_no_item]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
