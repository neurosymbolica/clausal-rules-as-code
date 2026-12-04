% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_accountability_security_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_accountability_security_queries, [gdpr_accountability_security_profile_keys/1, gdpr_accountability_security_what_if/4, accountability_demonstrated/0, by_default_not_accessible_to_indefinite_number_without_intervention/0, accountability/0, processing_on_instructions/0, accountability_principles/0, security_measures/0, unsure/0, met/0, content_requirements_not_met/0]).
:- use_module(m__eu_data_protection_gdpr_accountability_security_gdpr_accountability_security, [decide_gdpr_accountability_security/2, gdpr_accountability_security_checklist/2]).
:- use_module(m__eu_data_protection_gdpr_accountability_security_fixtures, [gdpr_accountability_security_profile_for/2, gdpr_accountability_security_assess/2]).

true_statement(attested(true, attestation(data_protection_officer, attested_moment, statement_supplied, none))).

false_statement(attested(false, attestation(data_protection_officer, attested_moment, statement_supplied, none))).

met_item(item(_, met, [_|_])).

test(profile_keys_are_the_contract_keys) :-
    gdpr_accountability_security_profile_keys(ProfileKeys),
    ProfileKeys == [accountability_demonstrated, controller_measures_implemented_and_reviewed, data_protection_policies_implemented, by_design_measures_implemented, by_default_only_necessary_data_processed, security_level_appropriate_to_risk, authorised_persons_process_only_on_instructions, controllers_jointly_determine_purposes_and_means, responsibilities_set_by_union_or_member_state_law, arrangement_between_controllers_exists, arrangement_reflects_roles_and_relationships, essence_of_arrangement_made_available, by_default_amount_collected_limited_to_necessary, by_default_extent_of_processing_limited_to_necessary, by_default_storage_period_limited_to_necessary, by_default_accessibility_limited_to_necessary, by_default_not_accessible_to_indefinite_number_without_intervention].
test(root_export_facts_are_defined) :-
    accountability_demonstrated,
    by_default_not_accessible_to_indefinite_number_without_intervention,
    accountability,
    processing_on_instructions,
    accountability_principles,
    security_measures,
    unsure,
    met,
    content_requirements_not_met.
test(eligibility_verdict_via_fixture_wrapper) :-
    findall(Verdict, gdpr_accountability_security_assess(all_duties_attested_true, Verdict), [gdpr_accountability_security_verdict(all_duties_met, [_|_])]).
test(eligibility_verdict_unresolved_without_statements) :-
    decide_gdpr_accountability_security([], gdpr_accountability_security_verdict(duties_unresolved, [_|_])).
test(checklist_has_a_cited_met_row_per_duty) :-
    gdpr_accountability_security_profile_for(all_duties_attested_true, Profile),
    gdpr_accountability_security_checklist(Profile, Items),
    length(Items, 7),
    maplist(met_item, Items).
test(checklist_names_the_unmet_duty) :-
    gdpr_accountability_security_profile_for(by_default_crisp_accessibility_false, Profile),
    gdpr_accountability_security_checklist(Profile, Items),
    member(item(data_protection_by_default, unmet(not_met), [cite(eu_reg_2016_679_art_25_2)]), Items).
test(checklist_is_empty_for_input_problems) :-
    gdpr_accountability_security_checklist(not_a_profile, []).
test(what_if_supplying_the_missing_statement_meets_every_duty) :-
    gdpr_accountability_security_profile_for(accountability_statement_absent, Profile),
    true_statement(Statement),
    findall(Status, gdpr_accountability_security_what_if(Profile, accountability_demonstrated, Statement, Status), Statuses),
    Statuses == [all_duties_met].
test(what_if_a_false_statement_gives_a_duty_not_met) :-
    gdpr_accountability_security_profile_for(all_duties_attested_true, Profile),
    false_statement(Statement),
    gdpr_accountability_security_what_if(Profile, controller_measures_implemented_and_reviewed, Statement, a_duty_not_met).
test(what_if_a_false_cut_key_gives_a_duty_not_met) :-
    gdpr_accountability_security_profile_for(by_default_all_cut_keys_true, Profile),
    gdpr_accountability_security_what_if(Profile, by_default_not_accessible_to_indefinite_number_without_intervention, false, a_duty_not_met).
test(what_if_a_true_cut_key_leaves_the_verdict) :-
    gdpr_accountability_security_profile_for(all_duties_attested_true, Profile),
    gdpr_accountability_security_what_if(Profile, by_default_not_accessible_to_indefinite_number_without_intervention, true, all_duties_met).
test(what_if_a_bad_value_is_an_input_problem) :-
    gdpr_accountability_security_profile_for(all_duties_attested_true, Profile),
    gdpr_accountability_security_what_if(Profile, essence_of_arrangement_made_available, unsure, input_problems([wrong_type(essence_of_arrangement_made_available)])).
test(what_if_overriding_a_duplicate_removes_it) :-
    gdpr_accountability_security_profile_for(duplicate_key_profile, Profile),
    gdpr_accountability_security_what_if(Profile, arrangement_between_controllers_exists, true, duties_unresolved).
test(what_if_keeps_a_non_list_profile_refused) :-
    findall(Status, gdpr_accountability_security_what_if(not_a_profile, accountability_demonstrated, true, Status), Statuses),
    Statuses == [input_problems([wrong_type(profile)])].

test(what_if_does_not_invent_all_met, fail) :-
    gdpr_accountability_security_profile_for(security_statement_false, Profile),
    true_statement(Statement),
    gdpr_accountability_security_what_if(Profile, accountability_demonstrated, Statement, all_duties_met).

cp_test_names([profile_keys_are_the_contract_keys, root_export_facts_are_defined, eligibility_verdict_via_fixture_wrapper, eligibility_verdict_unresolved_without_statements, checklist_has_a_cited_met_row_per_duty, checklist_names_the_unmet_duty, checklist_is_empty_for_input_problems, what_if_supplying_the_missing_statement_meets_every_duty, what_if_a_false_statement_gives_a_duty_not_met, what_if_a_false_cut_key_gives_a_duty_not_met, what_if_a_true_cut_key_leaves_the_verdict, what_if_a_bad_value_is_an_input_problem, what_if_overriding_a_duplicate_removes_it, what_if_keeps_a_non_list_profile_refused]).
cp_test_fail_names([what_if_does_not_invent_all_met]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
