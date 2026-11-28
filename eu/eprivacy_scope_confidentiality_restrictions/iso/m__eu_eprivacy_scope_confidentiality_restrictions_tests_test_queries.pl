% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_eprivacy_scope_confidentiality_restrictions_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_eprivacy_scope_confidentiality_restrictions_queries, [eprivacy_scope_confidentiality_restrictions_profile_keys/1, eprivacy_scope_confidentiality_restrictions_what_if/4, eprivacy_scope_confidentiality_restrictions_eligibility/3, input_problems/1, wrong_type/1, duplicate_key/1, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, provenance/2]).
:- use_module(m__eu_eprivacy_scope_confidentiality_restrictions_kernel, [eprivacy_scope_confidentiality_restrictions_input_problems/2]).
:- use_module(m__eu_eprivacy_scope_confidentiality_restrictions_fixtures, [eprivacy_scope_confidentiality_restrictions_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    eprivacy_scope_confidentiality_restrictions_profile_keys(ProfileKeys),
    ProfileKeys == [scope_processing_of_personal_data, scope_in_connection_with_publicly_available_electronic_communications_service, scope_in_public_communications_network, scope_network_in_the_community, confidentiality_communication_over_public_network_and_service, confidentiality_act_by_user_concerned, confidentiality_consent_of_all_users_concerned, confidentiality_authorised_by_national_legislative_measure, confidentiality_measure_within_article_15_1, confidentiality_act_kind, confidentiality_technical_storage_necessary_for_conveyance, recording_legally_authorised, recording_in_lawful_business_practice_for_evidence, restriction_by_legislative_measure, restricted_provision, restriction_objective, restriction_necessary_appropriate_proportionate_in_democratic_society, restriction_in_accordance_with_general_principles_of_community_law, restriction_provides_for_data_retention, retention_for_limited_period_justified_on_these_grounds].
test(reexported_input_check_accepts_a_good_profile) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(restriction_within, Profile),
    eprivacy_scope_confidentiality_restrictions_input_problems(Profile, []).
test(reexported_input_check_names_problems) :-
    eprivacy_scope_confidentiality_restrictions_input_problems([attribute(restricted_provision, article_99)], [wrong_type(restricted_provision)]).
test(reexported_input_check_names_an_unknown_key) :-
    eprivacy_scope_confidentiality_restrictions_input_problems([attribute(42, true)], [unknown_key(42)]).
test(what_if_consent_lifts_prohibition) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_listening_prohibited, Profile),
    eprivacy_scope_confidentiality_restrictions_what_if(Profile, confidentiality_consent_of_all_users_concerned, true, not_prohibited).
test(what_if_other_storage_asks_technical_storage) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_listening_prohibited, Profile),
    eprivacy_scope_confidentiality_restrictions_what_if(Profile, confidentiality_act_kind, other_storage, indeterminate([confidentiality_technical_storage_necessary_for_conveyance])).
test(what_if_replaces_every_item_of_the_key) :-
    eprivacy_scope_confidentiality_restrictions_what_if([attribute(confidentiality_communication_over_public_network_and_service, true), attribute(confidentiality_communication_over_public_network_and_service, true)], confidentiality_communication_over_public_network_and_service, false, not_applicable).
test(what_if_bad_value_is_an_input_problem) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_listening_prohibited, Profile),
    eprivacy_scope_confidentiality_restrictions_what_if(Profile, confidentiality_act_kind, banana, input_problems([wrong_type(confidentiality_act_kind)])).
test(what_if_yields_one_answer) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_technical_storage, Profile),
    findall(Status, eprivacy_scope_confidentiality_restrictions_what_if(Profile, confidentiality_technical_storage_necessary_for_conveyance, false, Status), [prohibited]).
test(prohibited_profile_is_eligible) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_listening_prohibited, Profile),
    eprivacy_scope_confidentiality_restrictions_eligibility(Profile, eligible, Items),
    length(Items, 6).
test(user_concerned_profile_is_ineligible) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_act_by_user_concerned, Profile),
    eprivacy_scope_confidentiality_restrictions_eligibility(Profile, ineligible, _Items).
test(empty_profile_is_undetermined) :-
    eprivacy_scope_confidentiality_restrictions_eligibility([], undetermined, _Items).
test(every_checklist_item_is_cited) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_business_recording, Profile),
    eprivacy_scope_confidentiality_restrictions_eligibility(Profile, ineligible, Items),
    findall(Identifier, member(item(Identifier, _Status, cite(_Citation)), Items), Cited),
    length(Items, Count),
    length(Cited, Count).
test(eligibility_yields_one_label) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_storage_not_technical, Profile),
    findall(Label, eprivacy_scope_confidentiality_restrictions_eligibility(Profile, Label, _Items), [eligible]).
test(good_profile_gets_a_label) :-
    eprivacy_scope_confidentiality_restrictions_eligibility([attribute(confidentiality_act_kind, listening)], undetermined, _Items).
test(constructors_hold_for_their_shapes) :-
    input_problems([unknown_key(colour)]),
    wrong_type(profile),
    duplicate_key(confidentiality_act_kind),
    indeterminate([restriction_objective]),
    needs_legal_review(open_textured(restriction_in_accordance_with_general_principles_of_community_law, cite(eu_dir_2002_58_art_15_1)), [inputs_relied_on([])]),
    open_textured(confidentiality_act_by_user_concerned, cite(eu_dir_2002_58_art_5_1)),
    inputs_relied_on([confidentiality_act_by_user_concerned - unsure]),
    provenance(limb_b_2, [cite(eu_dir_2002_58_art_5_1)]).

test(what_if_consent_does_not_keep_prohibition, fail) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_listening_prohibited, Profile),
    eprivacy_scope_confidentiality_restrictions_what_if(Profile, confidentiality_consent_of_all_users_concerned, true, prohibited).
test(user_concerned_profile_is_not_eligible, fail) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_act_by_user_concerned, Profile),
    eprivacy_scope_confidentiality_restrictions_eligibility(Profile, eligible, _Items).
test(input_problem_profile_gets_no_label, fail) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(input_problems_ordered, Profile),
    eprivacy_scope_confidentiality_restrictions_eligibility(Profile, _Label, _Items).
test(indeterminate_needs_a_list, fail) :-
    indeterminate(confidentiality_act_kind).

cp_test_names([profile_keys_are_the_contract_keys, reexported_input_check_accepts_a_good_profile, reexported_input_check_names_problems, reexported_input_check_names_an_unknown_key, what_if_consent_lifts_prohibition, what_if_other_storage_asks_technical_storage, what_if_replaces_every_item_of_the_key, what_if_bad_value_is_an_input_problem, what_if_yields_one_answer, prohibited_profile_is_eligible, user_concerned_profile_is_ineligible, empty_profile_is_undetermined, every_checklist_item_is_cited, eligibility_yields_one_label, good_profile_gets_a_label, constructors_hold_for_their_shapes]).
cp_test_fail_names([what_if_consent_does_not_keep_prohibition, user_concerned_profile_is_not_eligible, input_problem_profile_gets_no_label, indeterminate_needs_a_list]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
