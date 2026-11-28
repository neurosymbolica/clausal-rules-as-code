% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_eprivacy_scope_confidentiality_restrictions_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_eprivacy_scope_confidentiality_restrictions_eprivacy_scope_confidentiality_restrictions, [services_concerned_status/3, communication_confidentiality_status/3, article_15_1_restriction_status/3, decide_eprivacy_scope_confidentiality_restrictions/2, eprivacy_scope_confidentiality_restrictions_status/2, eprivacy_scope_confidentiality_restrictions_checklist/2, eprivacy_scope_confidentiality_restrictions_decision_resolvable/1, eprivacy_scope_confidentiality_restrictions_status_values/1]).
:- use_module(m__eu_eprivacy_scope_confidentiality_restrictions_kernel, [eprivacy_scope_confidentiality_restrictions_input_problems/2]).
:- use_module(m__eu_eprivacy_scope_confidentiality_restrictions_fixtures, [eprivacy_scope_confidentiality_restrictions_subject/1, eprivacy_scope_confidentiality_restrictions_profile_for/2, eprivacy_scope_confidentiality_restrictions_assess/2]).
:- use_module(m__eu_eprivacy_scope_confidentiality_restrictions_queries, [eprivacy_scope_confidentiality_restrictions_profile_keys/1, eprivacy_scope_confidentiality_restrictions_what_if/4, eprivacy_scope_confidentiality_restrictions_eligibility/3]).

test(every_subject_has_a_profile) :-
    findall(Subject, eprivacy_scope_confidentiality_restrictions_subject(Subject), Subjects),
    length(Subjects, 25),
    maplist(has_profile, Subjects).
test(every_subject_one_confidentiality_answer) :-
    findall(Subject, eprivacy_scope_confidentiality_restrictions_subject(Subject), Subjects),
    maplist(one_confidentiality_answer, Subjects).
test(every_subject_one_services_answer) :-
    findall(Subject, eprivacy_scope_confidentiality_restrictions_subject(Subject), Subjects),
    maplist(one_services_answer, Subjects).
test(every_subject_one_restriction_answer) :-
    findall(Subject, eprivacy_scope_confidentiality_restrictions_subject(Subject), Subjects),
    maplist(one_restriction_answer, Subjects).
test(services_in_scope) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(services_in_scope, Profile),
    services_concerned_status(Profile, in_scope, [cite(eu_dir_2002_58_art_3)]).
test(services_network_outside_community_out_of_scope) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(services_network_outside_community, Profile),
    services_concerned_status(Profile, out_of_scope, [cite(eu_dir_2002_58_art_3)]).
test(services_processing_absent_named_before_unsure) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(services_processing_absent, Profile),
    services_concerned_status(Profile, indeterminate([scope_processing_of_personal_data]), []).
test(services_processing_unsure_referred) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(services_processing_unsure, Profile),
    services_concerned_status(Profile, needs_legal_review(open_textured(scope_processing_of_personal_data, cite(eu_dir_2002_58_art_3)), [inputs_relied_on([scope_processing_of_personal_data - unsure, scope_in_connection_with_publicly_available_electronic_communications_service - true, scope_in_public_communications_network - true, scope_network_in_the_community - true])]), []).
test(referral_context_takes_optional_provenance) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(services_processing_unsure, Profile),
    services_concerned_status(Profile, needs_legal_review(Reason, [inputs_relied_on(Pairs)]), []),
    Reason == open_textured(scope_processing_of_personal_data, cite(eu_dir_2002_58_art_3)),
    Context = [inputs_relied_on(Pairs), provenance(services_concerned_status, [cite(eu_dir_2002_58_art_3)])],
    Context = [inputs_relied_on(FirstPairs), provenance(Clause, ProvenanceCitations)],
    FirstPairs == Pairs,
    Clause == services_concerned_status,
    ProvenanceCitations == [cite(eu_dir_2002_58_art_3)].
test(confidentiality_empty_profile_asks_communication) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_empty_profile, Profile),
    communication_confidentiality_status(Profile, indeterminate([confidentiality_communication_over_public_network_and_service]), []).
test(confidentiality_not_public_network_not_applicable) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_not_public_network, Profile),
    communication_confidentiality_status(Profile, not_applicable, [cite(eu_dir_2002_58_art_5_1)]).
test(confidentiality_listening_prohibited) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_listening_prohibited, Profile),
    communication_confidentiality_status(Profile, prohibited, [cite(eu_dir_2002_58_art_5_1), cite(eu_dir_2002_58_art_5_2), cite(eu_dir_2002_58_art_15_1)]).
test(confidentiality_act_by_user_concerned_not_prohibited) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_act_by_user_concerned, Profile),
    communication_confidentiality_status(Profile, not_prohibited, [cite(eu_dir_2002_58_art_5_1), cite(eu_dir_2002_58_art_5_2), cite(eu_dir_2002_58_art_15_1)]).
test(confidentiality_consent_of_all_users_not_prohibited) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_consent_of_all_users, Profile),
    communication_confidentiality_status(Profile, not_prohibited, [cite(eu_dir_2002_58_art_5_1), cite(eu_dir_2002_58_art_5_2), cite(eu_dir_2002_58_art_15_1)]).
test(confidentiality_authorised_under_article_15_1_not_prohibited) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_authorised_under_article_15_1, Profile),
    communication_confidentiality_status(Profile, not_prohibited, [cite(eu_dir_2002_58_art_5_1), cite(eu_dir_2002_58_art_5_2), cite(eu_dir_2002_58_art_15_1)]).
test(confidentiality_measure_outside_article_15_1_prohibited) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_measure_outside_article_15_1, Profile),
    communication_confidentiality_status(Profile, prohibited, [cite(eu_dir_2002_58_art_5_1), cite(eu_dir_2002_58_art_5_2), cite(eu_dir_2002_58_art_15_1)]).
test(confidentiality_technical_storage_not_prohibited) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_technical_storage, Profile),
    communication_confidentiality_status(Profile, not_prohibited, [cite(eu_dir_2002_58_art_5_1), cite(eu_dir_2002_58_art_5_2), cite(eu_dir_2002_58_art_15_1)]).
test(confidentiality_storage_not_technical_prohibited) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_storage_not_technical, Profile),
    communication_confidentiality_status(Profile, prohibited, [cite(eu_dir_2002_58_art_5_1), cite(eu_dir_2002_58_art_5_2), cite(eu_dir_2002_58_art_15_1)]).
test(confidentiality_business_recording_not_prohibited) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_business_recording, Profile),
    communication_confidentiality_status(Profile, not_prohibited, [cite(eu_dir_2002_58_art_5_1), cite(eu_dir_2002_58_art_5_2), cite(eu_dir_2002_58_art_15_1)]).
test(confidentiality_recording_not_business_prohibited) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_recording_not_business, Profile),
    communication_confidentiality_status(Profile, prohibited, [cite(eu_dir_2002_58_art_5_1), cite(eu_dir_2002_58_art_5_2), cite(eu_dir_2002_58_art_15_1)]).
test(confidentiality_recording_business_unsure_referred) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_recording_business_unsure, Profile),
    communication_confidentiality_status(Profile, needs_legal_review(open_textured(recording_in_lawful_business_practice_for_evidence, cite(eu_dir_2002_58_art_5_2)), [inputs_relied_on([confidentiality_communication_over_public_network_and_service - true, confidentiality_act_by_user_concerned - false, confidentiality_consent_of_all_users_concerned - false, confidentiality_authorised_by_national_legislative_measure - false, confidentiality_act_kind - recording, recording_legally_authorised - true, recording_in_lawful_business_practice_for_evidence - unsure])]), []).
test(confidentiality_act_kind_absent_named_not_storage) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_act_kind_absent, Profile),
    communication_confidentiality_status(Profile, indeterminate([confidentiality_act_kind]), []).
test(restriction_within) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(restriction_within, Profile),
    article_15_1_restriction_status(Profile, restriction_within_article_15_1, [cite(eu_dir_2002_58_art_15_1)]).
test(restriction_other_objective_outside) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(restriction_other_objective, Profile),
    article_15_1_restriction_status(Profile, restriction_outside_article_15_1, [cite(eu_dir_2002_58_art_15_1)]).
test(restriction_necessity_false_outside) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(restriction_necessity_false, Profile),
    article_15_1_restriction_status(Profile, restriction_outside_article_15_1, [cite(eu_dir_2002_58_art_15_1)]).
test(restriction_retention_not_limited_outside) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(restriction_retention_not_limited, Profile),
    article_15_1_restriction_status(Profile, restriction_outside_article_15_1, [cite(eu_dir_2002_58_art_15_1)]).
test(restriction_retention_limited_within) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(restriction_retention_limited, Profile),
    article_15_1_restriction_status(Profile, restriction_within_article_15_1, [cite(eu_dir_2002_58_art_15_1)]).
test(restriction_retention_absent_named_first) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(restriction_retention_absent, Profile),
    article_15_1_restriction_status(Profile, indeterminate([restriction_provides_for_data_retention]), []).
test(restriction_retention_period_unsure_referred) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(restriction_retention_period_unsure, Profile),
    article_15_1_restriction_status(Profile, needs_legal_review(open_textured(retention_for_limited_period_justified_on_these_grounds, cite(eu_dir_2002_58_art_15_1)), [inputs_relied_on([restriction_by_legislative_measure - true, restricted_provision - article_6, restriction_objective - public_security, restriction_necessary_appropriate_proportionate_in_democratic_society - true, restriction_in_accordance_with_general_principles_of_community_law - true, restriction_provides_for_data_retention - true, retention_for_limited_period_justified_on_these_grounds - unsure])]), []).
test(input_problems_ordered) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(input_problems_ordered, Profile),
    eprivacy_scope_confidentiality_restrictions_input_problems(Profile, [duplicate_key(scope_processing_of_personal_data), wrong_type(scope_network_in_the_community), unknown_key(colour)]).
test(input_problems_answered_first_by_every_query) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(input_problems_ordered, Profile),
    services_concerned_status(Profile, input_problems([duplicate_key(scope_processing_of_personal_data), wrong_type(scope_network_in_the_community), unknown_key(colour)]), []),
    communication_confidentiality_status(Profile, input_problems([duplicate_key(scope_processing_of_personal_data), wrong_type(scope_network_in_the_community), unknown_key(colour)]), []),
    article_15_1_restriction_status(Profile, input_problems([duplicate_key(scope_processing_of_personal_data), wrong_type(scope_network_in_the_community), unknown_key(colour)]), []).
test(well_formed_profile_has_no_problem) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_listening_prohibited, Profile),
    eprivacy_scope_confidentiality_restrictions_input_problems(Profile, []).
test(not_a_list_is_wrong_type_profile) :-
    eprivacy_scope_confidentiality_restrictions_input_problems(profile, [wrong_type(profile)]).
test(attested_value_is_wrong_type) :-
    eprivacy_scope_confidentiality_restrictions_input_problems([attribute(restriction_by_legislative_measure, attested(true))], [wrong_type(restriction_by_legislative_measure)]).
test(assess_listening_prohibited) :-
    eprivacy_scope_confidentiality_restrictions_assess(confidentiality_listening_prohibited, eprivacy_scope_confidentiality_restrictions_verdict(prohibited, [cite(eu_dir_2002_58_art_5_1), cite(eu_dir_2002_58_art_5_2), cite(eu_dir_2002_58_art_15_1)])).
test(assess_not_public_network_not_applicable) :-
    eprivacy_scope_confidentiality_restrictions_assess(confidentiality_not_public_network, eprivacy_scope_confidentiality_restrictions_verdict(not_applicable, [cite(eu_dir_2002_58_art_5_1)])).
test(assess_technical_storage_not_prohibited) :-
    eprivacy_scope_confidentiality_restrictions_assess(confidentiality_technical_storage, eprivacy_scope_confidentiality_restrictions_verdict(not_prohibited, _Citations)).
test(decide_business_recording_not_prohibited) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_business_recording, Profile),
    decide_eprivacy_scope_confidentiality_restrictions(Profile, eprivacy_scope_confidentiality_restrictions_verdict(not_prohibited, _Citations)).
test(status_is_in_status_values) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_consent_of_all_users, Profile),
    eprivacy_scope_confidentiality_restrictions_status(Profile, not_prohibited),
    eprivacy_scope_confidentiality_restrictions_status_values(StatusValues),
    member(not_prohibited, StatusValues).
test(checklist_non_empty_and_resolvable) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_listening_prohibited, Profile),
    eprivacy_scope_confidentiality_restrictions_decision_resolvable(Profile),
    eprivacy_scope_confidentiality_restrictions_checklist(Profile, [_FirstItem|_OtherItems]).
test(checklist_items_are_cited) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_listening_prohibited, Profile),
    eprivacy_scope_confidentiality_restrictions_checklist(Profile, Items),
    length(Items, 6),
    maplist(cited_item, Items).
test(eligibility_listening_eligible) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_listening_prohibited, Profile),
    eprivacy_scope_confidentiality_restrictions_eligibility(Profile, eligible, [_|_]).
test(eligibility_user_concerned_ineligible) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_act_by_user_concerned, Profile),
    eprivacy_scope_confidentiality_restrictions_eligibility(Profile, ineligible, [_|_]).
test(eligibility_empty_profile_undetermined) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_empty_profile, Profile),
    eprivacy_scope_confidentiality_restrictions_eligibility(Profile, undetermined, [_|_]).
test(what_if_consent_flips_prohibition) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_listening_prohibited, Profile),
    eprivacy_scope_confidentiality_restrictions_what_if(Profile, confidentiality_consent_of_all_users_concerned, true, not_prohibited).
test(what_if_consent_withdrawn_keeps_prohibition) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_listening_prohibited, Profile),
    eprivacy_scope_confidentiality_restrictions_what_if(Profile, confidentiality_consent_of_all_users_concerned, false, prohibited).
test(profile_keys_are_twenty) :-
    eprivacy_scope_confidentiality_restrictions_profile_keys(Keys),
    length(Keys, 20).

has_profile(Subject) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(Subject, _Profile).

one_confidentiality_answer(Subject) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(Subject, Profile),
    findall(Result - Citations, communication_confidentiality_status(Profile, Result, Citations), Answers),
    length(Answers, 1).

one_services_answer(Subject) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(Subject, Profile),
    findall(Result - Citations, services_concerned_status(Profile, Result, Citations), Answers),
    length(Answers, 1).

one_restriction_answer(Subject) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(Subject, Profile),
    findall(Result - Citations, article_15_1_restriction_status(Profile, Result, Citations), Answers),
    length(Answers, 1).

test(services_in_scope_is_not_out_of_scope, fail) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(services_in_scope, Profile),
    services_concerned_status(Profile, out_of_scope, _).
test(services_network_outside_community_not_in_scope, fail) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(services_network_outside_community, Profile),
    services_concerned_status(Profile, in_scope, _).
test(referral_context_has_no_provenance_first, fail) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(services_processing_unsure, Profile),
    services_concerned_status(Profile, needs_legal_review(_Reason, [provenance(_Clause, _Citations)|_]), []).
test(confidentiality_not_public_network_not_prohibited, fail) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_not_public_network, Profile),
    communication_confidentiality_status(Profile, prohibited, _).
test(confidentiality_listening_not_not_prohibited, fail) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_listening_prohibited, Profile),
    communication_confidentiality_status(Profile, not_prohibited, _).
test(confidentiality_act_by_user_concerned_not_prohibited_once, fail) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_act_by_user_concerned, Profile),
    communication_confidentiality_status(Profile, prohibited, _).
test(confidentiality_measure_outside_article_15_1_not_not_prohibited, fail) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_measure_outside_article_15_1, Profile),
    communication_confidentiality_status(Profile, not_prohibited, _).
test(confidentiality_storage_not_technical_not_not_prohibited, fail) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_storage_not_technical, Profile),
    communication_confidentiality_status(Profile, not_prohibited, _).
test(confidentiality_recording_not_business_not_not_prohibited, fail) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_recording_not_business, Profile),
    communication_confidentiality_status(Profile, not_prohibited, _).
test(restriction_within_is_not_outside, fail) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(restriction_within, Profile),
    article_15_1_restriction_status(Profile, restriction_outside_article_15_1, _).
test(restriction_other_objective_not_within, fail) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(restriction_other_objective, Profile),
    article_15_1_restriction_status(Profile, restriction_within_article_15_1, _).
test(restriction_retention_limited_not_outside, fail) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(restriction_retention_limited, Profile),
    article_15_1_restriction_status(Profile, restriction_outside_article_15_1, _).
test(assess_storage_not_technical_not_not_prohibited, fail) :-
    eprivacy_scope_confidentiality_restrictions_assess(confidentiality_storage_not_technical, eprivacy_scope_confidentiality_restrictions_verdict(not_prohibited, _Citations)).
test(checklist_refused_on_input_problems, fail) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(input_problems_ordered, Profile),
    eprivacy_scope_confidentiality_restrictions_checklist(Profile, _Items).
test(eligibility_user_concerned_not_eligible, fail) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_act_by_user_concerned, Profile),
    eprivacy_scope_confidentiality_restrictions_eligibility(Profile, eligible, _).

cited_item(item(_Identifier, _Status, cite(_Key))).

cp_test_names([every_subject_has_a_profile, every_subject_one_confidentiality_answer, every_subject_one_services_answer, every_subject_one_restriction_answer, services_in_scope, services_network_outside_community_out_of_scope, services_processing_absent_named_before_unsure, services_processing_unsure_referred, referral_context_takes_optional_provenance, confidentiality_empty_profile_asks_communication, confidentiality_not_public_network_not_applicable, confidentiality_listening_prohibited, confidentiality_act_by_user_concerned_not_prohibited, confidentiality_consent_of_all_users_not_prohibited, confidentiality_authorised_under_article_15_1_not_prohibited, confidentiality_measure_outside_article_15_1_prohibited, confidentiality_technical_storage_not_prohibited, confidentiality_storage_not_technical_prohibited, confidentiality_business_recording_not_prohibited, confidentiality_recording_not_business_prohibited, confidentiality_recording_business_unsure_referred, confidentiality_act_kind_absent_named_not_storage, restriction_within, restriction_other_objective_outside, restriction_necessity_false_outside, restriction_retention_not_limited_outside, restriction_retention_limited_within, restriction_retention_absent_named_first, restriction_retention_period_unsure_referred, input_problems_ordered, input_problems_answered_first_by_every_query, well_formed_profile_has_no_problem, not_a_list_is_wrong_type_profile, attested_value_is_wrong_type, assess_listening_prohibited, assess_not_public_network_not_applicable, assess_technical_storage_not_prohibited, decide_business_recording_not_prohibited, status_is_in_status_values, checklist_non_empty_and_resolvable, checklist_items_are_cited, eligibility_listening_eligible, eligibility_user_concerned_ineligible, eligibility_empty_profile_undetermined, what_if_consent_flips_prohibition, what_if_consent_withdrawn_keeps_prohibition, profile_keys_are_twenty]).
cp_test_fail_names([services_in_scope_is_not_out_of_scope, services_network_outside_community_not_in_scope, referral_context_has_no_provenance_first, confidentiality_not_public_network_not_prohibited, confidentiality_listening_not_not_prohibited, confidentiality_act_by_user_concerned_not_prohibited_once, confidentiality_measure_outside_article_15_1_not_not_prohibited, confidentiality_storage_not_technical_not_not_prohibited, confidentiality_recording_not_business_not_not_prohibited, restriction_within_is_not_outside, restriction_other_objective_not_within, restriction_retention_limited_not_outside, assess_storage_not_technical_not_not_prohibited, checklist_refused_on_input_problems, eligibility_user_concerned_not_eligible]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
