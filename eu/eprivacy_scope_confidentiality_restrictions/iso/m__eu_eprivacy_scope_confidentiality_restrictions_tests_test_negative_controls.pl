% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_eprivacy_scope_confidentiality_restrictions_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_eprivacy_scope_confidentiality_restrictions_eprivacy_scope_confidentiality_restrictions, [services_concerned_status/3, communication_confidentiality_status/3, article_15_1_restriction_status/3, eprivacy_scope_confidentiality_restrictions_status_values/1]).
:- use_module(m__eu_eprivacy_scope_confidentiality_restrictions_fixtures, [eprivacy_scope_confidentiality_restrictions_profile_for/2]).

services_result(Subject, Result) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(Subject, Profile),
    services_concerned_status(Profile, Result, _Citations).

confidentiality_result(Subject, Result) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(Subject, Profile),
    communication_confidentiality_status(Profile, Result, _Citations).

restriction_result(Subject, Result) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(Subject, Profile),
    article_15_1_restriction_status(Profile, Result, _Citations).

test(the_status_table_names_every_confidentiality_atom) :-
    eprivacy_scope_confidentiality_restrictions_status_values(StatusValues),
    clausal_msort(StatusValues, [not_applicable, not_prohibited, prohibited]).
test(services_in_scope_positive) :-
    services_result(services_in_scope, in_scope).
test(services_outside_community_near_miss) :-
    services_result(services_network_outside_community, out_of_scope).
test(not_public_network_positive) :-
    confidentiality_result(confidentiality_not_public_network, not_applicable).
test(public_network_near_miss_is_prohibited) :-
    confidentiality_result(confidentiality_listening_prohibited, prohibited).
test(user_concerned_positive) :-
    confidentiality_result(confidentiality_act_by_user_concerned, not_prohibited).
test(consent_positive) :-
    confidentiality_result(confidentiality_consent_of_all_users, not_prohibited).
test(authorised_under_article_15_1_positive) :-
    confidentiality_result(confidentiality_authorised_under_article_15_1, not_prohibited).
test(measure_outside_article_15_1_near_miss) :-
    confidentiality_result(confidentiality_measure_outside_article_15_1, prohibited).
test(technical_storage_positive) :-
    confidentiality_result(confidentiality_technical_storage, not_prohibited).
test(storage_not_technical_near_miss) :-
    confidentiality_result(confidentiality_storage_not_technical, prohibited).
test(technical_storage_does_not_lift_listening) :-
    communication_confidentiality_status([attribute(confidentiality_communication_over_public_network_and_service, true), attribute(confidentiality_act_by_user_concerned, false), attribute(confidentiality_consent_of_all_users_concerned, false), attribute(confidentiality_authorised_by_national_legislative_measure, false), attribute(confidentiality_act_kind, listening), attribute(confidentiality_technical_storage_necessary_for_conveyance, true)], prohibited, _Citations).
test(business_recording_positive) :-
    confidentiality_result(confidentiality_business_recording, not_prohibited).
test(recording_not_business_near_miss) :-
    confidentiality_result(confidentiality_recording_not_business, prohibited).
test(business_recording_rule_does_not_lift_tapping) :-
    communication_confidentiality_status([attribute(confidentiality_communication_over_public_network_and_service, true), attribute(confidentiality_act_by_user_concerned, false), attribute(confidentiality_consent_of_all_users_concerned, false), attribute(confidentiality_authorised_by_national_legislative_measure, false), attribute(confidentiality_act_kind, tapping), attribute(recording_legally_authorised, true), attribute(recording_in_lawful_business_practice_for_evidence, true)], prohibited, _Citations).
test(restriction_within_positive) :-
    restriction_result(restriction_within, restriction_within_article_15_1).
test(other_objective_near_miss) :-
    restriction_result(restriction_other_objective, restriction_outside_article_15_1).
test(necessity_false_near_miss) :-
    restriction_result(restriction_necessity_false, restriction_outside_article_15_1).
test(retention_limited_positive) :-
    restriction_result(restriction_retention_limited, restriction_within_article_15_1).
test(retention_not_limited_near_miss) :-
    restriction_result(restriction_retention_not_limited, restriction_outside_article_15_1).
test(missing_key_positive) :-
    services_result(services_processing_absent, indeterminate([scope_processing_of_personal_data])).
test(referral_positive) :-
    services_result(services_processing_unsure, needs_legal_review(open_textured(scope_processing_of_personal_data, cite(eu_dir_2002_58_art_3)), _Context)).
test(retention_boolean_named_first_positive) :-
    restriction_result(restriction_retention_absent, indeterminate([restriction_provides_for_data_retention])).
test(input_problems_positive) :-
    services_result(input_problems_ordered, input_problems([duplicate_key(scope_processing_of_personal_data), wrong_type(scope_network_in_the_community), unknown_key(colour)])).

test(services_outside_community_is_not_in_scope, fail) :-
    services_result(services_network_outside_community, in_scope).
test(services_in_scope_is_not_out_of_scope, fail) :-
    services_result(services_in_scope, out_of_scope).
test(public_network_is_not_not_applicable, fail) :-
    confidentiality_result(confidentiality_listening_prohibited, not_applicable).
test(not_public_network_is_not_prohibited_route, fail) :-
    confidentiality_result(confidentiality_not_public_network, prohibited).
test(user_concerned_is_not_prohibited_verdict, fail) :-
    confidentiality_result(confidentiality_act_by_user_concerned, prohibited).
test(person_other_than_user_is_not_not_prohibited, fail) :-
    confidentiality_result(confidentiality_listening_prohibited, not_prohibited).
test(consent_is_not_prohibited_verdict, fail) :-
    confidentiality_result(confidentiality_consent_of_all_users, prohibited).
test(measure_outside_article_15_1_is_not_not_prohibited, fail) :-
    confidentiality_result(confidentiality_measure_outside_article_15_1, not_prohibited).
test(authorised_under_article_15_1_is_not_prohibited_verdict, fail) :-
    confidentiality_result(confidentiality_authorised_under_article_15_1, prohibited).
test(storage_not_technical_is_not_not_prohibited, fail) :-
    confidentiality_result(confidentiality_storage_not_technical, not_prohibited).
test(recording_not_business_is_not_not_prohibited, fail) :-
    confidentiality_result(confidentiality_recording_not_business, not_prohibited).
test(other_objective_is_not_within, fail) :-
    restriction_result(restriction_other_objective, restriction_within_article_15_1).
test(restriction_within_is_not_outside, fail) :-
    restriction_result(restriction_within, restriction_outside_article_15_1).
test(necessity_false_is_not_within, fail) :-
    restriction_result(restriction_necessity_false, restriction_within_article_15_1).
test(retention_not_limited_is_not_within, fail) :-
    restriction_result(restriction_retention_not_limited, restriction_within_article_15_1).
test(missing_key_is_not_referred, fail) :-
    services_result(services_processing_absent, needs_legal_review(_Reason, _Context)).
test(complete_true_profile_is_not_referred, fail) :-
    services_result(services_in_scope, needs_legal_review(_Reason, _Context)).
test(retention_period_not_named_first, fail) :-
    restriction_result(restriction_retention_absent, indeterminate([retention_for_limited_period_justified_on_these_grounds])).
test(input_problems_profile_gets_no_final_answer, fail) :-
    services_result(input_problems_ordered, out_of_scope).

cp_test_names([the_status_table_names_every_confidentiality_atom, services_in_scope_positive, services_outside_community_near_miss, not_public_network_positive, public_network_near_miss_is_prohibited, user_concerned_positive, consent_positive, authorised_under_article_15_1_positive, measure_outside_article_15_1_near_miss, technical_storage_positive, storage_not_technical_near_miss, technical_storage_does_not_lift_listening, business_recording_positive, recording_not_business_near_miss, business_recording_rule_does_not_lift_tapping, restriction_within_positive, other_objective_near_miss, necessity_false_near_miss, retention_limited_positive, retention_not_limited_near_miss, missing_key_positive, referral_positive, retention_boolean_named_first_positive, input_problems_positive]).
cp_test_fail_names([services_outside_community_is_not_in_scope, services_in_scope_is_not_out_of_scope, public_network_is_not_not_applicable, not_public_network_is_not_prohibited_route, user_concerned_is_not_prohibited_verdict, person_other_than_user_is_not_not_prohibited, consent_is_not_prohibited_verdict, measure_outside_article_15_1_is_not_not_prohibited, authorised_under_article_15_1_is_not_prohibited_verdict, storage_not_technical_is_not_not_prohibited, recording_not_business_is_not_not_prohibited, other_objective_is_not_within, restriction_within_is_not_outside, necessity_false_is_not_within, retention_not_limited_is_not_within, missing_key_is_not_referred, complete_true_profile_is_not_referred, retention_period_not_named_first, input_problems_profile_gets_no_final_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
