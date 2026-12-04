% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_chapter_v_transfers_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_queries, [gdpr_chapter_v_transfers_profile_keys/1, gdpr_chapter_v_transfers_what_if/4]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_kernel, [gdpr_chapter_v_transfers_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_transfer, [decide_transfer/2, transfer_status/2, transfer_permitted/2]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_transfer_basis, [decide_transfer_basis/2, transfer_basis_checklist/2]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_fixtures, [gdpr_chapter_v_transfers_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    gdpr_chapter_v_transfers_profile_keys(ProfileKeys),
    ProfileKeys == [adequacy_decision_in_force, safeguard_in_place, derogation_claimed, public_authority_public_powers, explicit_consent_obtained, contract_necessity, data_subject_interest_contract_necessity, important_public_interest, legal_claims_necessity, vital_interests_necessity, register_public_by_law, register_consultation_conditions_fulfilled, register_not_entire, register_requester_condition_met, legitimate_interests_derogation, transfer_is_onward_transfer, binding_corporate_rules_approved, third_country_judgment_or_decision_requires_transfer, international_agreement_basis_for_judgment_or_decision].
test(the_reexported_input_check_answers_once) :-
    gdpr_chapter_v_transfers_profile_for(malformed_profile, Profile),
    findall(Problems, gdpr_chapter_v_transfers_input_problems(Profile, Problems), Answers),
    Answers == [[duplicate_key(safeguard_in_place), wrong_type(explicit_consent_obtained), unknown_key(transfer_destination)]].
test(eligibility_reads_out_the_verdict) :-
    gdpr_chapter_v_transfers_profile_for(consent_made_out, Profile),
    findall(Verdict, decide_transfer(Profile, Verdict), Verdicts),
    Verdicts == [eligible].
test(status_determination_classifies_the_transfer) :-
    gdpr_chapter_v_transfers_profile_for(consent_public_powers, Profile),
    findall(Status, transfer_status(Profile, Status), Statuses),
    Statuses == [ineligible].
test(justification_cites_every_basis) :-
    gdpr_chapter_v_transfers_profile_for(consent_made_out, Profile),
    findall(Items, transfer_basis_checklist(Profile, Items), Answers),
    Answers == [[item(art45_adequacy, unmet(not_the_basis), cite(eu_reg_2016_679_art_45_1)), item(art46_safeguards, unmet(not_the_basis), cite(eu_reg_2016_679_art_46_1)), item(art49_derogation, met, cite(eu_reg_2016_679_art_49_1))]].
test(justification_verdict_carries_its_citation) :-
    gdpr_chapter_v_transfers_profile_for(consent_made_out, Profile),
    findall(Verdict, decide_transfer_basis(Profile, Verdict), Verdicts),
    Verdicts == [transfer_basis_verdict(art49_derogation, [cite(eu_reg_2016_679_art_49_1)])].
test(compliance_check_permits_an_adequate_transfer) :-
    gdpr_chapter_v_transfers_profile_for(adequacy_attested_true, Profile),
    findall(Permitted, transfer_permitted(Profile, Permitted), Answers),
    Answers == [true].
test(compliance_check_refuses_a_carved_out_transfer) :-
    gdpr_chapter_v_transfers_profile_for(contract_public_powers, Profile),
    findall(Permitted, transfer_permitted(Profile, Permitted), Answers),
    Answers == [false].
test(compliance_check_passes_a_status_through) :-
    gdpr_chapter_v_transfers_profile_for(vital_interests_absent, Profile),
    findall(Permitted, transfer_permitted(Profile, Permitted), Answers),
    Answers == [indeterminate([vital_interests_necessity])].
test(what_if_public_powers_defeat_consent) :-
    gdpr_chapter_v_transfers_profile_for(consent_made_out, Profile),
    findall(Status, gdpr_chapter_v_transfers_what_if(Profile, public_authority_public_powers, true, Status), Statuses),
    Statuses == [ineligible].
test(what_if_public_powers_leave_point_d_standing) :-
    gdpr_chapter_v_transfers_profile_for(public_interest_not_important, Profile),
    findall(Status, gdpr_chapter_v_transfers_what_if(Profile, important_public_interest, true, Status), Statuses),
    Statuses == [eligible].
test(what_if_a_claim_names_its_missing_key) :-
    gdpr_chapter_v_transfers_profile_for(adequacy_false_safeguard_false_no_claim, Profile),
    findall(Status, gdpr_chapter_v_transfers_what_if(Profile, derogation_claimed, art49_1_a, Status), Statuses),
    Statuses == [indeterminate([explicit_consent_obtained])].
test(what_if_no_adequacy_decision_names_the_safeguard) :-
    gdpr_chapter_v_transfers_profile_for(adequacy_attested_true, Profile),
    findall(Status, gdpr_chapter_v_transfers_what_if(Profile, adequacy_decision_in_force, attested(false, attestation(query_host, query_time, query_reason, none)), Status), Statuses),
    Statuses == [indeterminate([safeguard_in_place])].
test(what_if_an_approval_of_binding_corporate_rules_decides) :-
    gdpr_chapter_v_transfers_profile_for(binding_corporate_rules_false_inert, Profile),
    findall(Status, gdpr_chapter_v_transfers_what_if(Profile, binding_corporate_rules_approved, attested(true, attestation(query_host, query_time, query_reason, none)), Status), Statuses),
    Statuses == [eligible].
test(what_if_replaces_a_duplicated_key) :-
    gdpr_chapter_v_transfers_profile_for(malformed_profile, Profile),
    findall(Status, gdpr_chapter_v_transfers_what_if(Profile, safeguard_in_place, true, Status), Statuses),
    Statuses == [input_problems([wrong_type(explicit_consent_obtained), unknown_key(transfer_destination)])].
test(what_if_on_an_unbound_profile_gives_its_input_problem) :-
    findall(Status, gdpr_chapter_v_transfers_what_if(_, safeguard_in_place, true, Status), Statuses),
    Statuses == [input_problems([wrong_type(profile)])].

test(justification_of_no_basis_marks_nothing_met, fail) :-
    gdpr_chapter_v_transfers_profile_for(consent_public_powers, Profile),
    transfer_basis_checklist(Profile, Items),
    member(item(_, met, _), Items).
test(what_if_keeping_a_refused_value_does_not_permit, fail) :-
    gdpr_chapter_v_transfers_profile_for(consent_not_obtained, Profile),
    gdpr_chapter_v_transfers_what_if(Profile, explicit_consent_obtained, false, eligible).

cp_test_names([profile_keys_are_the_contract_keys, the_reexported_input_check_answers_once, eligibility_reads_out_the_verdict, status_determination_classifies_the_transfer, justification_cites_every_basis, justification_verdict_carries_its_citation, compliance_check_permits_an_adequate_transfer, compliance_check_refuses_a_carved_out_transfer, compliance_check_passes_a_status_through, what_if_public_powers_defeat_consent, what_if_public_powers_leave_point_d_standing, what_if_a_claim_names_its_missing_key, what_if_no_adequacy_decision_names_the_safeguard, what_if_an_approval_of_binding_corporate_rules_decides, what_if_replaces_a_duplicated_key, what_if_on_an_unbound_profile_gives_its_input_problem]).
cp_test_fail_names([justification_of_no_basis_marks_nothing_met, what_if_keeping_a_refused_value_does_not_permit]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
