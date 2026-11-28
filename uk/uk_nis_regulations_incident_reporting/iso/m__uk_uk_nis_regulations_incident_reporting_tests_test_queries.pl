% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_nis_regulations_incident_reporting_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_queries, [uk_nis_regulations_incident_reporting_profile_keys/1, uk_nis_regulations_incident_reporting_what_if/4, entity_class/0, significant_impact_on_continuity_of_essential_service/0, substantial_impact_on_provision_of_digital_service/0, digital_service_provider_has_information_to_assess_impact/0, operator_notification_without_undue_delay/0, provider_notification_without_undue_delay/0, incident_notification/0, operator_of_essential_services/0, relevant_digital_service_provider/0, unsure/0]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_kernel, [uk_nis_regulations_incident_reporting_input_problems/2]).

test(profile_keys_are_the_contract_keys) :-
    uk_nis_regulations_incident_reporting_profile_keys(ProfileKeys),
    ProfileKeys == [entity_class, significant_impact_on_continuity_of_essential_service, substantial_impact_on_provision_of_digital_service, digital_service_provider_has_information_to_assess_impact, operator_notification_without_undue_delay, provider_notification_without_undue_delay].
test(every_contract_key_alone_is_well_formed_with_a_true_value) :-
    uk_nis_regulations_incident_reporting_profile_keys(ProfileKeys),
    findall(Problems, (member(ProfileKey, ProfileKeys), dif(ProfileKey, entity_class), uk_nis_regulations_incident_reporting_input_problems([attribute(ProfileKey, true)], Problems)), ProblemLists),
    ProblemLists == [[], [], [], [], []].
test(the_reexported_input_check_names_an_unknown_key) :-
    findall(Problems, uk_nis_regulations_incident_reporting_input_problems([attribute(colour, red)], Problems), Answers),
    Answers == [[unknown_key(colour)]].
test(the_root_vocabulary_atoms_hold) :-
    entity_class,
    significant_impact_on_continuity_of_essential_service,
    substantial_impact_on_provision_of_digital_service,
    digital_service_provider_has_information_to_assess_impact,
    operator_notification_without_undue_delay,
    provider_notification_without_undue_delay,
    incident_notification,
    operator_of_essential_services,
    relevant_digital_service_provider,
    unsure.
test(what_if_adding_the_impact_settles_the_operator) :-
    findall(NewStatus, uk_nis_regulations_incident_reporting_what_if([attribute(entity_class, operator_of_essential_services)], significant_impact_on_continuity_of_essential_service, true, NewStatus), Answers),
    Answers == [significant].
test(what_if_adding_a_false_impact_is_not_significant) :-
    uk_nis_regulations_incident_reporting_what_if([attribute(entity_class, relevant_digital_service_provider)], substantial_impact_on_provision_of_digital_service, false, not_significant).
test(what_if_adding_the_class_settles_the_provider) :-
    uk_nis_regulations_incident_reporting_what_if([attribute(substantial_impact_on_provision_of_digital_service, true)], entity_class, relevant_digital_service_provider, significant).

test(what_if_adding_an_unsure_impact_is_not_significant, fail) :-
    uk_nis_regulations_incident_reporting_what_if([attribute(entity_class, operator_of_essential_services)], significant_impact_on_continuity_of_essential_service, unsure, significant).

cp_test_names([profile_keys_are_the_contract_keys, every_contract_key_alone_is_well_formed_with_a_true_value, the_reexported_input_check_names_an_unknown_key, the_root_vocabulary_atoms_hold, what_if_adding_the_impact_settles_the_operator, what_if_adding_a_false_impact_is_not_significant, what_if_adding_the_class_settles_the_provider]).
cp_test_fail_names([what_if_adding_an_unsure_impact_is_not_significant]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
