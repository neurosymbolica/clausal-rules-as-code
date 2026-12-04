% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_art6_lawful_basis_fixtures, [gdpr_art6_lawful_basis_subject/1, gdpr_art6_lawful_basis_profile_for/2, gdpr_art6_lawful_basis_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_art6_lawful_basis_gdpr_art6_lawful_basis, [decide_gdpr_art6_lawful_basis/2]).

gdpr_art6_lawful_basis_subject(todo_baseline_subject).
gdpr_art6_lawful_basis_subject(consent_claimed_attested_true).
gdpr_art6_lawful_basis_subject(consent_claimed_attested_false).
gdpr_art6_lawful_basis_subject(contract_claimed_necessary).
gdpr_art6_lawful_basis_subject(contract_claimed_not_necessary).
gdpr_art6_lawful_basis_subject(legal_obligation_claimed_with_law).
gdpr_art6_lawful_basis_subject(legal_obligation_claimed_without_law).
gdpr_art6_lawful_basis_subject(legal_obligation_claimed_not_necessary).
gdpr_art6_lawful_basis_subject(vital_interests_claimed_necessary).
gdpr_art6_lawful_basis_subject(vital_interests_claimed_not_necessary).
gdpr_art6_lawful_basis_subject(public_interest_task_claimed_with_law).
gdpr_art6_lawful_basis_subject(public_interest_task_claimed_without_law).
gdpr_art6_lawful_basis_subject(legitimate_interests_claimed_not_overridden).
gdpr_art6_lawful_basis_subject(legitimate_interests_claimed_public_authority).
gdpr_art6_lawful_basis_subject(legitimate_interests_claimed_overridden).
gdpr_art6_lawful_basis_subject(legitimate_interests_with_child_and_special_category).
gdpr_art6_lawful_basis_subject(every_way_ruled_out).
gdpr_art6_lawful_basis_subject(every_way_ruled_out_but_contract).
gdpr_art6_lawful_basis_subject(empty_profile).
gdpr_art6_lawful_basis_subject(one_step_statement_before_missing_judgement).
gdpr_art6_lawful_basis_subject(missing_judgement_of_two_key_way).
gdpr_art6_lawful_basis_subject(absent_law_statement_before_unsure_judgement).
gdpr_art6_lawful_basis_subject(unsure_contract_necessity).
gdpr_art6_lawful_basis_subject(unsure_balance_with_child).
gdpr_art6_lawful_basis_subject(unknown_key_profile).
gdpr_art6_lawful_basis_subject(duplicate_key_profile).
gdpr_art6_lawful_basis_subject(three_argument_attestation).
gdpr_art6_lawful_basis_subject(further_processing_not_new_purpose).
gdpr_art6_lawful_basis_subject(further_processing_compatible).
gdpr_art6_lawful_basis_subject(further_processing_not_compatible).
gdpr_art6_lawful_basis_subject(further_processing_factor_left_out).
gdpr_art6_lawful_basis_subject(further_processing_compatibility_unsure).

host_statement(Value, attested(Value, attestation(controller_host, stated_on_2026_11_30, host_statement_reason, none))).

gdpr_art6_lawful_basis_profile_for(todo_baseline_subject, [attribute(basis_claimed, contract), attribute(contract_necessary, true)]).
gdpr_art6_lawful_basis_profile_for(consent_claimed_attested_true, [attribute(basis_claimed, consent), attribute(consent_given_and_conditions_met, Statement)]) :-
    host_statement(true, Statement).
gdpr_art6_lawful_basis_profile_for(consent_claimed_attested_false, [attribute(basis_claimed, consent), attribute(consent_given_and_conditions_met, Statement)]) :-
    host_statement(false, Statement).
gdpr_art6_lawful_basis_profile_for(contract_claimed_necessary, [attribute(basis_claimed, contract), attribute(contract_necessary, true)]).
gdpr_art6_lawful_basis_profile_for(contract_claimed_not_necessary, [attribute(basis_claimed, contract), attribute(contract_necessary, false)]).
gdpr_art6_lawful_basis_profile_for(legal_obligation_claimed_with_law, [attribute(basis_claimed, legal_obligation), attribute(legal_obligation_necessary, true), attribute(legal_obligation_laid_down_by_law, Statement)]) :-
    host_statement(true, Statement).
gdpr_art6_lawful_basis_profile_for(legal_obligation_claimed_without_law, [attribute(basis_claimed, legal_obligation), attribute(legal_obligation_necessary, true), attribute(legal_obligation_laid_down_by_law, Statement)]) :-
    host_statement(false, Statement).
gdpr_art6_lawful_basis_profile_for(legal_obligation_claimed_not_necessary, [attribute(basis_claimed, legal_obligation), attribute(legal_obligation_necessary, false), attribute(legal_obligation_laid_down_by_law, Statement)]) :-
    host_statement(true, Statement).
gdpr_art6_lawful_basis_profile_for(vital_interests_claimed_necessary, [attribute(basis_claimed, vital_interests), attribute(vital_interests_necessary, true)]).
gdpr_art6_lawful_basis_profile_for(vital_interests_claimed_not_necessary, [attribute(basis_claimed, vital_interests), attribute(vital_interests_necessary, false)]).
gdpr_art6_lawful_basis_profile_for(public_interest_task_claimed_with_law, [attribute(basis_claimed, public_interest_task), attribute(public_interest_task_necessary, true), attribute(public_interest_task_laid_down_by_law, Statement)]) :-
    host_statement(true, Statement).
gdpr_art6_lawful_basis_profile_for(public_interest_task_claimed_without_law, [attribute(basis_claimed, public_interest_task), attribute(public_interest_task_necessary, true), attribute(public_interest_task_laid_down_by_law, Statement)]) :-
    host_statement(false, Statement).
gdpr_art6_lawful_basis_profile_for(legitimate_interests_claimed_not_overridden, [attribute(basis_claimed, legitimate_interests), attribute(processing_by_public_authority_in_its_tasks, false), attribute(legitimate_interests_pursued, true), attribute(interests_overridden, false)]).
gdpr_art6_lawful_basis_profile_for(legitimate_interests_claimed_public_authority, [attribute(basis_claimed, legitimate_interests), attribute(processing_by_public_authority_in_its_tasks, true), attribute(legitimate_interests_pursued, true), attribute(interests_overridden, false)]).
gdpr_art6_lawful_basis_profile_for(legitimate_interests_claimed_overridden, [attribute(basis_claimed, legitimate_interests), attribute(processing_by_public_authority_in_its_tasks, false), attribute(legitimate_interests_pursued, true), attribute(interests_overridden, true)]).
gdpr_art6_lawful_basis_profile_for(legitimate_interests_with_child_and_special_category, [attribute(processing_by_public_authority_in_its_tasks, false), attribute(legitimate_interests_pursued, true), attribute(interests_overridden, false), attribute(child_data_subject, ChildStatement), attribute(special_category, SpecialStatement)]) :-
    host_statement(true, ChildStatement),
    host_statement(true, SpecialStatement).
gdpr_art6_lawful_basis_profile_for(every_way_ruled_out, [attribute(consent_given_and_conditions_met, Statement), attribute(contract_necessary, false), attribute(legal_obligation_necessary, false), attribute(vital_interests_necessary, false), attribute(public_interest_task_necessary, false), attribute(legitimate_interests_pursued, false)]) :-
    host_statement(false, Statement).
gdpr_art6_lawful_basis_profile_for(every_way_ruled_out_but_contract, [attribute(consent_given_and_conditions_met, Statement), attribute(contract_necessary, true), attribute(legal_obligation_necessary, false), attribute(vital_interests_necessary, false), attribute(public_interest_task_necessary, false), attribute(legitimate_interests_pursued, false)]) :-
    host_statement(false, Statement).
gdpr_art6_lawful_basis_profile_for(empty_profile, []).
gdpr_art6_lawful_basis_profile_for(one_step_statement_before_missing_judgement, [attribute(contract_necessary, false), attribute(vital_interests_necessary, false), attribute(public_interest_task_necessary, false), attribute(legitimate_interests_pursued, false)]).
gdpr_art6_lawful_basis_profile_for(missing_judgement_of_two_key_way, [attribute(consent_given_and_conditions_met, Statement), attribute(contract_necessary, false), attribute(vital_interests_necessary, false), attribute(public_interest_task_necessary, false), attribute(legitimate_interests_pursued, false)]) :-
    host_statement(false, Statement).
gdpr_art6_lawful_basis_profile_for(absent_law_statement_before_unsure_judgement, [attribute(basis_claimed, public_interest_task), attribute(public_interest_task_necessary, unsure)]).
gdpr_art6_lawful_basis_profile_for(unsure_contract_necessity, [attribute(basis_claimed, contract), attribute(contract_necessary, unsure)]).
gdpr_art6_lawful_basis_profile_for(unsure_balance_with_child, [attribute(basis_claimed, legitimate_interests), attribute(processing_by_public_authority_in_its_tasks, false), attribute(legitimate_interests_pursued, true), attribute(interests_overridden, unsure), attribute(child_data_subject, ChildStatement)]) :-
    host_statement(true, ChildStatement).
gdpr_art6_lawful_basis_profile_for(unknown_key_profile, [attribute(contract_necessary, true), attribute(colour, red)]).
gdpr_art6_lawful_basis_profile_for(duplicate_key_profile, [attribute(contract_necessary, true), attribute(contract_necessary, false)]).
gdpr_art6_lawful_basis_profile_for(three_argument_attestation, [attribute(basis_claimed, consent), attribute(consent_given_and_conditions_met, attested(true, attestation(controller_host, stated_on_2026_11_30, host_statement_reason)))]).
gdpr_art6_lawful_basis_profile_for(further_processing_not_new_purpose, [attribute(new_purpose_processing, false), attribute(compatible_purpose, true)]).
gdpr_art6_lawful_basis_profile_for(further_processing_compatible, [attribute(new_purpose_processing, true), attribute(compatible_purpose, true), attribute(link_between_purposes_taken_into_account, true), attribute(collection_context_taken_into_account, true), attribute(nature_of_data_taken_into_account, true), attribute(possible_consequences_taken_into_account, true), attribute(appropriate_safeguards_taken_into_account, true)]).
gdpr_art6_lawful_basis_profile_for(further_processing_not_compatible, [attribute(new_purpose_processing, true), attribute(compatible_purpose, false), attribute(link_between_purposes_taken_into_account, true), attribute(collection_context_taken_into_account, true), attribute(nature_of_data_taken_into_account, true), attribute(possible_consequences_taken_into_account, true), attribute(appropriate_safeguards_taken_into_account, true)]).
gdpr_art6_lawful_basis_profile_for(further_processing_factor_left_out, [attribute(new_purpose_processing, true), attribute(compatible_purpose, true), attribute(link_between_purposes_taken_into_account, true), attribute(collection_context_taken_into_account, true), attribute(nature_of_data_taken_into_account, true), attribute(possible_consequences_taken_into_account, true), attribute(appropriate_safeguards_taken_into_account, false)]).
gdpr_art6_lawful_basis_profile_for(further_processing_compatibility_unsure, [attribute(new_purpose_processing, true), attribute(compatible_purpose, unsure), attribute(link_between_purposes_taken_into_account, true)]).

gdpr_art6_lawful_basis_assess(Subject, Result) :-
    gdpr_art6_lawful_basis_profile_for(Subject, Profile),
    decide_gdpr_art6_lawful_basis(Profile, Result).
