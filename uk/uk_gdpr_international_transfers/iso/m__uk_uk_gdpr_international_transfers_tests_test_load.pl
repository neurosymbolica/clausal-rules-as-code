% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_international_transfers_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_gdpr_international_transfers_kernel, [uk_gdpr_international_transfers_input_problems/2]).
:- use_module(m__uk_uk_gdpr_international_transfers_citations, [citation/2, implements/1]).

test(a_well_formed_profile_has_no_problem) :-
    uk_gdpr_international_transfers_input_problems([attribute(transfer_approved_by_regulations_in_force, false), attribute(safeguard_mechanism, commission_standard_clauses), attribute(commission_clauses_document_status, in_force_at_transfer), attribute(controller_or_processor_considers_test_met, unsure), attribute(transfer_complies_with_other_provisions, true)], []).
test(an_empty_profile_has_no_problem) :-
    uk_gdpr_international_transfers_input_problems([], []).
test(the_input_check_yields_exactly_one_solution) :-
    findall(Problems, uk_gdpr_international_transfers_input_problems([attribute(secretary_of_state_considers_test_met, true)], Problems), Solutions),
    Solutions == [[]].
test(a_term_that_is_not_an_attribute_list_is_wrong_type_profile) :-
    uk_gdpr_international_transfers_input_problems(not_a_list, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_wrong_type_profile) :-
    uk_gdpr_international_transfers_input_problems(_Unbound, Problems),
    Problems == [wrong_type(profile)].
test(a_list_with_a_foreign_element_is_wrong_type_profile) :-
    uk_gdpr_international_transfers_input_problems([attribute(safeguard_mechanism, no_safeguards), stray], Problems),
    Problems == [wrong_type(profile)].
test(a_value_outside_its_type_is_wrong_type) :-
    uk_gdpr_international_transfers_input_problems([attribute(safeguard_mechanism, bogus_mechanism)], Problems),
    Problems == [wrong_type(safeguard_mechanism)].
test(a_crisp_key_given_unsure_is_wrong_type) :-
    uk_gdpr_international_transfers_input_problems([attribute(derogation_for_specific_situation_relied_on, unsure)], Problems),
    Problems == [wrong_type(derogation_for_specific_situation_relied_on)].
test(a_repeated_contract_key_is_duplicate_key_only) :-
    uk_gdpr_international_transfers_input_problems([attribute(transfer_approved_by_regulations_in_force, true), attribute(transfer_approved_by_regulations_in_force, bogus_value)], Problems),
    Problems == [duplicate_key(transfer_approved_by_regulations_in_force)].
test(contract_problems_come_before_unknown_keys) :-
    uk_gdpr_international_transfers_input_problems([attribute(stray_key, anything), attribute(safeguard_mechanism, bogus_mechanism), attribute(stray_key, again)], Problems),
    Problems == [wrong_type(safeguard_mechanism), unknown_key(stray_key)].
test(the_verdict_atoms_are_distinct) :-
    dif(subject_to_appropriate_safeguards, not_subject_to_appropriate_safeguards),
    dif(condition_met_by_approval_regulations, condition_met_by_appropriate_safeguards),
    dif(condition_met_by_appropriate_safeguards, condition_met_by_derogation),
    dif(condition_met_by_derogation, condition_not_met),
    dif(transfer_permitted, transfer_not_permitted),
    dif(approval_regulations_may_be_made, approval_regulations_may_not_be_made).
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = uk_gdpr_international_transfers_verdict(transfer_permitted, [cite(uk_gdpr_art_44a_1)]),
    Verdict = uk_gdpr_international_transfers_verdict(Status, Citations),
    Status == transfer_permitted,
    Citations == [cite(uk_gdpr_art_44a_1)].
test(the_referral_term_builds_and_destructures) :-
    Result = needs_legal_review(open_textured(secretary_of_state_considers_test_met, cite(uk_gdpr_art_45a_2)), [inputs_relied_on([secretary_of_state_considers_test_met - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(Cite)), [inputs_relied_on(Pairs)]),
    Key == secretary_of_state_considers_test_met,
    Cite == uk_gdpr_art_45a_2,
    Pairs == [secretary_of_state_considers_test_met - unsure].
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([safeguard_mechanism]),
    Result = indeterminate([MissingKey]),
    MissingKey == safeguard_mechanism.
test(the_input_problems_term_wraps_the_list) :-
    Result = input_problems([unknown_key(stray_key)]),
    Result = input_problems([unknown_key(Key)]),
    Key == stray_key.
test(the_checklist_item_term_builds_and_destructures) :-
    Item = item(approval_regulations_power, approval_regulations_may_be_made, [cite(uk_gdpr_art_45a_2)]),
    Item = item(Identifier, Result, Citations),
    Identifier == approval_regulations_power,
    Result == approval_regulations_may_be_made,
    Citations == [cite(uk_gdpr_art_45a_2)].
test(the_primary_citation_is_recorded) :-
    citation(uk_gdpr_art_44a_1, _Record).
test(the_referral_citations_are_recorded) :-
    citation(uk_gdpr_art_46_1a_a_ii, _ControllerRecord),
    citation(uk_gdpr_art_46_1a_b_ii, _PublicBodyRecord),
    citation(uk_gdpr_art_44a_1_b, _ComplianceRecord),
    citation(uk_gdpr_art_45a_2, _SecretaryRecord).
test(the_commission_clauses_citation_is_recorded) :-
    citation(uk_dpa_2018_s_119a_7_a, _Record).
test(a_recorded_key_is_implemented) :-
    implements(uk_gdpr_art_46_1a).

test(the_placeholder_citation_is_not_recorded, fail) :-
    citation(uk_todo_primary_source, _Record).
test(an_unrecorded_key_is_not_implemented, fail) :-
    implements(uk_todo_primary_source).

cp_test_names([a_well_formed_profile_has_no_problem, an_empty_profile_has_no_problem, the_input_check_yields_exactly_one_solution, a_term_that_is_not_an_attribute_list_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, a_list_with_a_foreign_element_is_wrong_type_profile, a_value_outside_its_type_is_wrong_type, a_crisp_key_given_unsure_is_wrong_type, a_repeated_contract_key_is_duplicate_key_only, contract_problems_come_before_unknown_keys, the_verdict_atoms_are_distinct, the_verdict_term_carries_status_and_citations, the_referral_term_builds_and_destructures, the_indeterminate_term_names_one_key, the_input_problems_term_wraps_the_list, the_checklist_item_term_builds_and_destructures, the_primary_citation_is_recorded, the_referral_citations_are_recorded, the_commission_clauses_citation_is_recorded, a_recorded_key_is_implemented]).
cp_test_fail_names([the_placeholder_citation_is_not_recorded, an_unrecorded_key_is_not_implemented]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
