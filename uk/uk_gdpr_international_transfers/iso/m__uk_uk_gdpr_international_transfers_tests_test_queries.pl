% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_international_transfers_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_gdpr_international_transfers_queries, [uk_gdpr_international_transfers_profile_keys/1, uk_gdpr_international_transfers_what_if/4, transfer_permitted/0, unsure/0, no_safeguards/0]).
:- use_module(m__uk_uk_gdpr_international_transfers_kernel, [uk_gdpr_international_transfers_input_problems/2]).
:- use_module(m__uk_uk_gdpr_international_transfers_uk_gdpr_international_transfers, [uk_gdpr_international_transfers_status/2, uk_gdpr_international_transfers_checklist/2]).
:- use_module(m__uk_uk_gdpr_international_transfers_fixtures, [uk_gdpr_international_transfers_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    uk_gdpr_international_transfers_profile_keys(ProfileKeys),
    ProfileKeys == [transfer_approved_by_regulations_in_force, safeguard_mechanism, commission_clauses_document_status, controller_or_processor_considers_test_met, public_body_parties_consider_test_met, derogation_for_specific_situation_relied_on, transfer_breaches_article_49a_restriction, transfer_complies_with_other_provisions, secretary_of_state_considers_test_met].
test(re_exported_input_check_answers) :-
    uk_gdpr_international_transfers_input_problems([attribute(colour, blue)], [unknown_key(colour)]).
test(what_if_compliance_turns_permission_on) :-
    uk_gdpr_international_transfers_profile_for(approved_but_not_compliant, Profile),
    uk_gdpr_international_transfers_what_if(Profile, transfer_complies_with_other_provisions, true, transfer_permitted).
test(what_if_compliance_without_override_stays_off) :-
    uk_gdpr_international_transfers_profile_for(approved_but_not_compliant, Profile),
    uk_gdpr_international_transfers_status(Profile, transfer_not_permitted).
test(what_if_restriction_defeats_safeguards) :-
    uk_gdpr_international_transfers_profile_for(binding_corporate_rules_route, Profile),
    uk_gdpr_international_transfers_what_if(Profile, transfer_breaches_article_49a_restriction, true, transfer_not_permitted).
test(what_if_supplies_the_missing_key) :-
    uk_gdpr_international_transfers_profile_for(approval_unknown, Profile),
    uk_gdpr_international_transfers_what_if(Profile, transfer_approved_by_regulations_in_force, true, transfer_permitted),
    uk_gdpr_international_transfers_what_if(Profile, transfer_approved_by_regulations_in_force, false, transfer_not_permitted).
test(what_if_settles_an_unsure_judgement) :-
    uk_gdpr_international_transfers_profile_for(compliance_unsure_after_approval, Profile),
    uk_gdpr_international_transfers_what_if(Profile, transfer_complies_with_other_provisions, true, transfer_permitted).
test(what_if_rechecks_the_input) :-
    uk_gdpr_international_transfers_profile_for(approval_unknown, Profile),
    uk_gdpr_international_transfers_what_if(Profile, safeguard_mechanism, contract, input_problems([wrong_type(safeguard_mechanism)])).
test(what_if_replaces_a_duplicated_key) :-
    uk_gdpr_international_transfers_profile_for(duplicate_and_wrong_type, Profile),
    uk_gdpr_international_transfers_what_if(Profile, safeguard_mechanism, no_safeguards, input_problems([wrong_type(transfer_breaches_article_49a_restriction), unknown_key(colour)])).
test(what_if_yields_exactly_one_answer) :-
    uk_gdpr_international_transfers_profile_for(binding_corporate_rules_route, Profile),
    findall(Status, uk_gdpr_international_transfers_what_if(Profile, transfer_complies_with_other_provisions, false, Status), Statuses),
    Statuses == [transfer_not_permitted].
test(status_determination_names_the_route_outcome) :-
    uk_gdpr_international_transfers_profile_for(public_body_case_b, Profile),
    findall(Status, uk_gdpr_international_transfers_status(Profile, Status), Statuses),
    Statuses == [transfer_permitted].
test(justification_checklist_carries_citations_per_final_item) :-
    uk_gdpr_international_transfers_profile_for(commission_clauses_in_force, Profile),
    uk_gdpr_international_transfers_checklist(Profile, Checklist),
    member(item(appropriate_safeguards, subject_to_appropriate_safeguards, SafeguardsCitations), Checklist),
    member(cite(uk_dpa_2018_s_119a_6), SafeguardsCitations),
    member(item(transfer_condition, condition_met_by_appropriate_safeguards, ConditionCitations), Checklist),
    member(cite(uk_gdpr_art_44a_2_b), ConditionCitations),
    member(item(transfer_permitted, transfer_permitted, [_|_]), Checklist),
    member(item(approval_regulations_power, indeterminate([secretary_of_state_considers_test_met]), []), Checklist).
test(root_export_atoms_are_defined) :-
    transfer_permitted,
    unsure,
    no_safeguards.

cp_test_names([profile_keys_are_the_contract_keys, re_exported_input_check_answers, what_if_compliance_turns_permission_on, what_if_compliance_without_override_stays_off, what_if_restriction_defeats_safeguards, what_if_supplies_the_missing_key, what_if_settles_an_unsure_judgement, what_if_rechecks_the_input, what_if_replaces_a_duplicated_key, what_if_yields_exactly_one_answer, status_determination_names_the_route_outcome, justification_checklist_carries_citations_per_final_item, root_export_atoms_are_defined]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
