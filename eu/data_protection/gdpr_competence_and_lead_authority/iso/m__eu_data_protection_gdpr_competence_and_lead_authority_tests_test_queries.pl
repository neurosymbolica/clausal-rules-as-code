% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_competence_and_lead_authority_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_queries, [gdpr_competence_and_lead_authority_profile_keys/1, gdpr_competence_and_lead_authority_what_if/4]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_kernel, [gdpr_competence_and_lead_authority_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_gdpr_competence_and_lead_authority, [gdpr_competence_and_lead_authority_status/2, gdpr_competence_and_lead_authority_checklist/2, case_handling_check/3]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_fixtures, [gdpr_competence_and_lead_authority_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    gdpr_competence_and_lead_authority_profile_keys(ProfileKeys),
    ProfileKeys == [gdpr_applies, processing_by_body_acting_on_article_6_1_c_or_e, member_state_concerned, cross_border_processing, main_or_single_establishment_member_state, seized_authority_member_state, subject_matter_relates_only_to_establishment_in_seized_member_state, substantially_affects_data_subjects_only_in_seized_member_state, lead_authority_decision, interlocutor_member_state].
test(status_determination_names_the_lead_outcome) :-
    gdpr_competence_and_lead_authority_profile_for(no_main_establishment, Profile),
    findall(Status, gdpr_competence_and_lead_authority_status(Profile, Status), Statuses),
    Statuses == [no_lead_main_or_single_establishment_not_identified].
test(justification_every_row_carries_a_citation) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    gdpr_competence_and_lead_authority_checklist(Profile, Items),
    length(Items, 4),
    findall(Citation, member(item(_, met, cite(Citation)), Items), Citations),
    length(Citations, 4).
test(justification_a_malformed_profile_has_no_rows) :-
    gdpr_competence_and_lead_authority_profile_for(malformed, Profile),
    gdpr_competence_and_lead_authority_checklist(Profile, []).
test(compliance_check_the_informing_authority_handles) :-
    gdpr_competence_and_lead_authority_profile_for(local_informing_handles, Profile),
    case_handling_check(Profile, competence_result(local_case_handled_by_the_informing_authority, supervisory_authority_of(france)), _).
test(what_if_flips_the_lead_to_article_55_2) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    gdpr_competence_and_lead_authority_what_if(Profile, processing_by_body_acting_on_article_6_1_c_or_e, true, article_55_2_applies).
test(what_if_no_main_establishment_names_no_lead) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    gdpr_competence_and_lead_authority_what_if(Profile, main_or_single_establishment_member_state, no_main_or_single_establishment_identified, no_lead_main_or_single_establishment_not_identified).
test(what_if_cannot_repair_an_unknown_key) :-
    gdpr_competence_and_lead_authority_profile_for(malformed, Profile),
    gdpr_competence_and_lead_authority_what_if(Profile, gdpr_applies, applies, input_problems([unknown_key(colour)])).
test(what_if_a_wrong_value_is_an_input_problem) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    gdpr_competence_and_lead_authority_what_if(Profile, cross_border_processing, true, input_problems([wrong_type(cross_border_processing)])).
test(what_if_yields_exactly_one_status) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    findall(Status, gdpr_competence_and_lead_authority_what_if(Profile, cross_border_processing, not_met, Status), Statuses),
    Statuses == [no_lead_processing_not_cross_border].
test(the_re_exported_input_check_names_the_problems) :-
    gdpr_competence_and_lead_authority_profile_for(malformed, Profile),
    gdpr_competence_and_lead_authority_input_problems(Profile, [duplicate_key(gdpr_applies), unknown_key(colour)]).
test(the_re_exported_input_check_accepts_a_fixture) :-
    gdpr_competence_and_lead_authority_profile_for(judgement_unsure, Profile),
    gdpr_competence_and_lead_authority_input_problems(Profile, []).

test(compliance_check_the_lead_does_not_handle_a_declined_case, fail) :-
    gdpr_competence_and_lead_authority_profile_for(local_informing_handles, Profile),
    case_handling_check(Profile, competence_result(_, supervisory_authority_of(ireland)), _).
test(what_if_not_cross_border_names_no_lead, fail) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    gdpr_competence_and_lead_authority_what_if(Profile, cross_border_processing, not_met, lead_authority_of_the_main_or_single_establishment).

cp_test_names([profile_keys_are_the_contract_keys, status_determination_names_the_lead_outcome, justification_every_row_carries_a_citation, justification_a_malformed_profile_has_no_rows, compliance_check_the_informing_authority_handles, what_if_flips_the_lead_to_article_55_2, what_if_no_main_establishment_names_no_lead, what_if_cannot_repair_an_unknown_key, what_if_a_wrong_value_is_an_input_problem, what_if_yields_exactly_one_status, the_re_exported_input_check_names_the_problems, the_re_exported_input_check_accepts_a_fixture]).
cp_test_fail_names([compliance_check_the_lead_does_not_handle_a_declined_case, what_if_not_cross_border_names_no_lead]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
