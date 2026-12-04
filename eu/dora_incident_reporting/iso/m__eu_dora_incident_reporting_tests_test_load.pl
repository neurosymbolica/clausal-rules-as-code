% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_reporting_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_reporting_kernel, [dora_incident_reporting_input_problems/2]).
:- use_module(m__eu_dora_incident_reporting_citations, [citation/2, implements/1]).

test(an_empty_profile_has_no_problem) :-
    findall(Problems, dora_incident_reporting_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    Profile = [attribute(critical_services_affected, true), attribute(data_losses_malicious_access_threshold_met, unsure), attribute(impact_on_financial_interests_of_clients, false), attribute(initial_notification_weekend_extension, true), attribute(incident_classified_as_major, false)],
    findall(Problems, dora_incident_reporting_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    findall(Problems, dora_incident_reporting_input_problems(profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unbound_profile_is_wrong_type_profile) :-
    findall(Problems, dora_incident_reporting_input_problems(_, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_list_with_a_foreign_element_is_wrong_type_profile) :-
    findall(Problems, dora_incident_reporting_input_problems([critical_services_affected - true], Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(unsure_is_wrong_type_for_a_fact_key) :-
    findall(Problems, dora_incident_reporting_input_problems([attribute(incident_classified_as_major, unsure)], Problems), Answers),
    Answers == [[wrong_type(incident_classified_as_major)]].
test(unsure_is_in_type_for_a_judgement_key) :-
    dora_incident_reporting_input_problems([attribute(critical_services_affected, unsure)], []).
test(an_unbound_value_is_wrong_type) :-
    findall(Problems, dora_incident_reporting_input_problems([attribute(critical_services_affected, _)], Problems), Answers),
    Answers == [[wrong_type(critical_services_affected)]].
test(a_repeated_key_is_a_duplicate_and_never_wrong_type) :-
    Profile = [attribute(critical_services_affected, true), attribute(critical_services_affected, maybe)],
    findall(Problems, dora_incident_reporting_input_problems(Profile, Problems), Answers),
    Answers == [[duplicate_key(critical_services_affected)]].
test(contract_problems_come_before_unknown_keys) :-
    Profile = [attribute(competent_authority, true), attribute(incident_classified_as_major, unsure), attribute(competent_authority, false)],
    findall(Problems, dora_incident_reporting_input_problems(Profile, Problems), Answers),
    Answers == [[wrong_type(incident_classified_as_major), unknown_key(competent_authority)]].
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = dora_incident_reporting_verdict(major, [cite(eu_reg_2024_1772_art_8_1)]),
    Verdict = dora_incident_reporting_verdict(Status, Citations),
    Status == major,
    Citations == [cite(eu_reg_2024_1772_art_8_1)].
test(a_step_due_term_builds_and_destructures) :-
    Step = step_due(initial_notification, hours_after_classification_and_awareness(4, 24), cite(eu_reg_2025_301_art_5_1_a)),
    Step = step_due(Report, hours_after_classification_and_awareness(ClassificationHours, AwarenessHours), cite(Key)),
    Report == initial_notification,
    ClassificationHours == 4,
    AwarenessHours == 24,
    citation(Key, _Record).
test(a_referral_term_builds_and_destructures) :-
    Status = needs_legal_review(open_textured(critical_services_affected, cite(eu_reg_2024_1772_art_6)), [inputs_relied_on([critical_services_affected - unsure])]),
    Status = needs_legal_review(open_textured(Input, cite(Key)), [inputs_relied_on(Pairs)]),
    Input == critical_services_affected,
    Pairs == [critical_services_affected - unsure],
    citation(Key, _Record).
test(an_indeterminate_term_names_one_key) :-
    Status = indeterminate([impact_on_financial_interests_of_clients]),
    Status = indeterminate([MissingKey]),
    MissingKey == impact_on_financial_interests_of_clients.
test(the_major_atoms_are_distinct) :-
    dif(major, not_major).
test(the_client_atoms_are_distinct) :-
    dif(inform_clients, no_client_information_duty).
test(the_timeliness_results_are_distinct) :-
    dif(on_time, late(hour_limit)).
test(the_report_atoms_are_distinct) :-
    dif(initial_notification, intermediate_report),
    dif(intermediate_report, updated_intermediate_report),
    dif(updated_intermediate_report, final_report).
test(the_major_incident_citation_is_recorded) :-
    citation(eu_reg_2024_1772_art_8_1, Record),
    Record = [label - _, ref - _, verbatim - _].
test(the_client_information_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_19_3, _Record).
test(a_recorded_marker_key_is_implemented) :-
    implements(eu_reg_2025_301_art_5_2).
test(an_answer_key_is_implemented) :-
    implements(eu_reg_2025_301_art_5_1_a).

test(a_well_formed_profile_is_not_refused, fail) :-
    dora_incident_reporting_input_problems([attribute(critical_services_affected, unsure)], [_|_]).
test(an_unrecorded_key_is_not_implemented, fail) :-
    implements(eu_todo_primary_source).

cp_test_names([an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_a_list_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, a_list_with_a_foreign_element_is_wrong_type_profile, unsure_is_wrong_type_for_a_fact_key, unsure_is_in_type_for_a_judgement_key, an_unbound_value_is_wrong_type, a_repeated_key_is_a_duplicate_and_never_wrong_type, contract_problems_come_before_unknown_keys, the_verdict_term_carries_status_and_citations, a_step_due_term_builds_and_destructures, a_referral_term_builds_and_destructures, an_indeterminate_term_names_one_key, the_major_atoms_are_distinct, the_client_atoms_are_distinct, the_timeliness_results_are_distinct, the_report_atoms_are_distinct, the_major_incident_citation_is_recorded, the_client_information_citation_is_recorded, a_recorded_marker_key_is_implemented, an_answer_key_is_implemented]).
cp_test_fail_names([a_well_formed_profile_is_not_refused, an_unrecorded_key_is_not_implemented]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
