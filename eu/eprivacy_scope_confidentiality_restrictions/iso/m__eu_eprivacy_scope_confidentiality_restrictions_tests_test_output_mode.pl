% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_eprivacy_scope_confidentiality_restrictions_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_eprivacy_scope_confidentiality_restrictions_eprivacy_scope_confidentiality_restrictions, [services_concerned_status/3, communication_confidentiality_status/3, article_15_1_restriction_status/3, decide_eprivacy_scope_confidentiality_restrictions/2, eprivacy_scope_confidentiality_restrictions_status/2, eprivacy_scope_confidentiality_restrictions_status_values/1]).
:- use_module(m__eu_eprivacy_scope_confidentiality_restrictions_fixtures, [eprivacy_scope_confidentiality_restrictions_profile_for/2]).

confidentiality_route_subject(confidentiality_not_public_network).
confidentiality_route_subject(confidentiality_listening_prohibited).
confidentiality_route_subject(confidentiality_act_by_user_concerned).
confidentiality_route_subject(confidentiality_consent_of_all_users).
confidentiality_route_subject(confidentiality_authorised_under_article_15_1).
confidentiality_route_subject(confidentiality_measure_outside_article_15_1).
confidentiality_route_subject(confidentiality_technical_storage).
confidentiality_route_subject(confidentiality_storage_not_technical).
confidentiality_route_subject(confidentiality_business_recording).
confidentiality_route_subject(confidentiality_recording_not_business).

services_route_subject(services_in_scope).
services_route_subject(services_network_outside_community).

restriction_route_subject(restriction_within).
restriction_route_subject(restriction_other_objective).
restriction_route_subject(restriction_necessity_false).
restriction_route_subject(restriction_retention_not_limited).
restriction_route_subject(restriction_retention_limited).

confidentiality_route_result(Result) :-
    confidentiality_route_subject(Subject),
    eprivacy_scope_confidentiality_restrictions_profile_for(Subject, Profile),
    communication_confidentiality_status(Profile, Result, _Citations).

services_route_result(Result) :-
    services_route_subject(Subject),
    eprivacy_scope_confidentiality_restrictions_profile_for(Subject, Profile),
    services_concerned_status(Profile, Result, _Citations).

restriction_route_result(Result) :-
    restriction_route_subject(Subject),
    eprivacy_scope_confidentiality_restrictions_profile_for(Subject, Profile),
    article_15_1_restriction_status(Profile, Result, _Citations).

test(the_baseline_profile_yields_exactly_one_status) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_listening_prohibited, Profile),
    findall(Status, eprivacy_scope_confidentiality_restrictions_status(Profile, Status), Statuses),
    Statuses = [prohibited].
test(the_verdict_carries_a_citation) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_listening_prohibited, Profile),
    decide_eprivacy_scope_confidentiality_restrictions(Profile, eprivacy_scope_confidentiality_restrictions_verdict(prohibited, [_FirstCitation|_OtherCitations])).
test(confidentiality_routes_produce_the_whole_vocabulary) :-
    findall(Result, confidentiality_route_result(Result), Results),
    sort(Results, Distinct),
    eprivacy_scope_confidentiality_restrictions_status_values(StatusValues),
    clausal_msort(StatusValues, Distinct).
test(confidentiality_routes_yield_one_answer_each) :-
    findall(Subject, confidentiality_route_subject(Subject), Subjects),
    findall(Result, confidentiality_route_result(Result), Results),
    length(Subjects, Count),
    length(Results, Count).
test(services_routes_produce_the_whole_vocabulary) :-
    findall(Result, services_route_result(Result), Results),
    sort(Results, [in_scope, out_of_scope]).
test(restriction_routes_produce_the_whole_vocabulary) :-
    findall(Result, restriction_route_result(Result), Results),
    sort(Results, [restriction_outside_article_15_1, restriction_within_article_15_1]).
test(not_prohibited_citations_read_out_as_a_set) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_business_recording, Profile),
    communication_confidentiality_status(Profile, not_prohibited, Citations),
    clausal_msort(Citations, Sorted),
    clausal_msort([cite(eu_dir_2002_58_art_15_1), cite(eu_dir_2002_58_art_5_1), cite(eu_dir_2002_58_art_5_2)], Sorted).
test(missing_key_read_out) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_act_kind_absent, Profile),
    findall(Result - Citations, communication_confidentiality_status(Profile, Result, Citations), [indeterminate([confidentiality_act_kind]) - []]).
test(services_missing_key_named_despite_unsure) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(services_processing_absent, Profile),
    findall(Result - Citations, services_concerned_status(Profile, Result, Citations), [indeterminate([scope_processing_of_personal_data]) - []]).
test(services_referral_read_out) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(services_processing_unsure, Profile),
    findall(Result - Citations, services_concerned_status(Profile, Result, Citations), [needs_legal_review(open_textured(scope_processing_of_personal_data, cite(eu_dir_2002_58_art_3)), [inputs_relied_on([scope_processing_of_personal_data - unsure, scope_in_connection_with_publicly_available_electronic_communications_service - true, scope_in_public_communications_network - true, scope_network_in_the_community - true])]) - []]).
test(recording_referral_read_out) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_recording_business_unsure, Profile),
    findall(Result - Citations, communication_confidentiality_status(Profile, Result, Citations), [needs_legal_review(open_textured(recording_in_lawful_business_practice_for_evidence, cite(eu_dir_2002_58_art_5_2)), [inputs_relied_on([confidentiality_communication_over_public_network_and_service - true, confidentiality_act_by_user_concerned - false, confidentiality_consent_of_all_users_concerned - false, confidentiality_authorised_by_national_legislative_measure - false, confidentiality_act_kind - recording, recording_legally_authorised - true, recording_in_lawful_business_practice_for_evidence - unsure])]) - []]).
test(retention_referral_read_out) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(restriction_retention_period_unsure, Profile),
    findall(Result - Citations, article_15_1_restriction_status(Profile, Result, Citations), [needs_legal_review(open_textured(retention_for_limited_period_justified_on_these_grounds, cite(eu_dir_2002_58_art_15_1)), [inputs_relied_on([restriction_by_legislative_measure - true, restricted_provision - article_6, restriction_objective - public_security, restriction_necessary_appropriate_proportionate_in_democratic_society - true, restriction_in_accordance_with_general_principles_of_community_law - true, restriction_provides_for_data_retention - true, retention_for_limited_period_justified_on_these_grounds - unsure])]) - []]).
test(retention_boolean_named_first) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(restriction_retention_absent, Profile),
    findall(Result - Citations, article_15_1_restriction_status(Profile, Result, Citations), [indeterminate([restriction_provides_for_data_retention]) - []]).
test(input_problems_read_out) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(input_problems_ordered, Profile),
    findall(Result - Citations, article_15_1_restriction_status(Profile, Result, Citations), [input_problems([duplicate_key(scope_processing_of_personal_data), wrong_type(scope_network_in_the_community), unknown_key(colour)]) - []]).
test(empty_profile_asks_each_query_first_key) :-
    services_concerned_status([], indeterminate([scope_processing_of_personal_data]), []),
    communication_confidentiality_status([], indeterminate([confidentiality_communication_over_public_network_and_service]), []),
    article_15_1_restriction_status([], indeterminate([restriction_by_legislative_measure]), []).

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, confidentiality_routes_produce_the_whole_vocabulary, confidentiality_routes_yield_one_answer_each, services_routes_produce_the_whole_vocabulary, restriction_routes_produce_the_whole_vocabulary, not_prohibited_citations_read_out_as_a_set, missing_key_read_out, services_missing_key_named_despite_unsure, services_referral_read_out, recording_referral_read_out, retention_referral_read_out, retention_boolean_named_first, input_problems_read_out, empty_profile_asks_each_query_first_key]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
