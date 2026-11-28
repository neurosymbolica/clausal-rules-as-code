% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_competence_and_lead_authority_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_queries, [gdpr_competence_and_lead_authority_profile_keys/1, gdpr_competence_and_lead_authority_what_if/4]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_kernel, [gdpr_competence_and_lead_authority_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_gdpr_competence_and_lead_authority, [lead_authority_check/3, case_handling_check/3, gdpr_competence_and_lead_authority_checklist/2]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_fixtures, [gdpr_competence_and_lead_authority_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    gdpr_competence_and_lead_authority_profile_keys(ProfileKeys),
    ProfileKeys == [gdpr_applies, processing_by_body_acting_on_article_6_1_c_or_e, member_state_concerned, cross_border_processing, main_or_single_establishment_member_state, seized_authority_member_state, subject_matter_relates_only_to_establishment_in_seized_member_state, substantially_affects_data_subjects_only_in_seized_member_state, lead_authority_decision, interlocutor_member_state].
test(the_re_exported_input_check_answers_once) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    findall(Problems, gdpr_competence_and_lead_authority_input_problems(Profile, Problems), All),
    All == [[]].
test(status_determination_names_the_lead) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    findall(Result, lead_authority_check(Profile, Result, _), Results),
    Results == [competence_result(lead_authority_of_the_main_or_single_establishment, supervisory_authority_of(ireland))].
test(compliance_check_names_the_handling_authority) :-
    gdpr_competence_and_lead_authority_profile_for(case_local_handled_by_the_informing_authority, Profile),
    findall(Result, case_handling_check(Profile, Result, _), Results),
    Results == [competence_result(local_case_handled_by_the_informing_authority, supervisory_authority_of(france))].
test(justification_checklist_carries_provenance) :-
    gdpr_competence_and_lead_authority_profile_for(interlocutor_is_the_lead, Profile),
    findall(Checklist, gdpr_competence_and_lead_authority_checklist(Profile, Checklist), Checklists),
    Checklists == [[item(lead_authority, competence_result(lead_authority_of_the_main_or_single_establishment, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_1)]), item(case_handling, indeterminate([seized_authority_member_state]), []), item(sole_interlocutor, competence_result(is_the_sole_interlocutor, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_6)])]].
test(what_if_not_cross_border) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    findall(Status, gdpr_competence_and_lead_authority_what_if(Profile, cross_border_processing, not_met, Status), Statuses),
    Statuses == [no_lead_processing_not_cross_border].
test(what_if_scope_does_not_apply) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    gdpr_competence_and_lead_authority_what_if(Profile, gdpr_applies, does_not_apply, gdpr_does_not_apply).
test(what_if_adds_an_absent_key) :-
    gdpr_competence_and_lead_authority_profile_for(empty_profile, Profile),
    findall(Status, gdpr_competence_and_lead_authority_what_if(Profile, gdpr_applies, applies, Status), Statuses),
    Statuses == [indeterminate([processing_by_body_acting_on_article_6_1_c_or_e])].
test(what_if_repairs_a_wrong_type) :-
    gdpr_competence_and_lead_authority_profile_for(norway_establishment_profile, Profile),
    gdpr_competence_and_lead_authority_what_if(Profile, main_or_single_establishment_member_state, luxembourg, lead_authority_of_the_main_or_single_establishment).
test(what_if_a_wrong_value_gives_the_input_problem) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    gdpr_competence_and_lead_authority_what_if(Profile, main_or_single_establishment_member_state, norway, input_problems([wrong_type(main_or_single_establishment_member_state)])).

test(what_if_does_not_keep_the_old_value, fail) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    gdpr_competence_and_lead_authority_what_if(Profile, cross_border_processing, not_met, lead_authority_of_the_main_or_single_establishment).

cp_test_names([profile_keys_are_the_contract_keys, the_re_exported_input_check_answers_once, status_determination_names_the_lead, compliance_check_names_the_handling_authority, justification_checklist_carries_provenance, what_if_not_cross_border, what_if_scope_does_not_apply, what_if_adds_an_absent_key, what_if_repairs_a_wrong_type, what_if_a_wrong_value_gives_the_input_problem]).
cp_test_fail_names([what_if_does_not_keep_the_old_value]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
