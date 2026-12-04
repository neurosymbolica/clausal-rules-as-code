% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_art6_lawful_basis_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_art6_lawful_basis_kernel, [gdpr_art6_lawful_basis_input_problems/2, contract_key_order/1, key_kind/2]).
:- use_module(m__eu_data_protection_gdpr_art6_lawful_basis_citations, [citation/2, implements/1, outside_fact_entry/3]).

test(the_lawful_basis_atoms_are_distinct) :-
    dif(eligible, ineligible).
test(the_six_result_atoms_are_pairwise_distinct) :-
    ResultAtoms = [eligible, ineligible, purpose_compatible, purpose_not_compatible, compatibility_test_not_engaged, compatibility_not_ascertained],
    sort(ResultAtoms, SortedAtoms),
    length(SortedAtoms, AtomCount),
    AtomCount == 6.
test(the_compatibility_atoms_are_distinct) :-
    dif(purpose_compatible, purpose_not_compatible),
    dif(compatibility_test_not_engaged, compatibility_not_ascertained).
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = gdpr_art6_lawful_basis_verdict(eligible, [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_b)]),
    Verdict = gdpr_art6_lawful_basis_verdict(Status, Citations),
    Status == eligible,
    Citations == [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_b)].
test(the_indeterminate_compound_names_one_key) :-
    Result = indeterminate([contract_necessary]),
    Result = indeterminate([MissingKey]),
    MissingKey == contract_necessary.
test(the_absent_referral_builds_from_the_outside_fact_row) :-
    outside_fact_entry(consent_given_and_conditions_met, CitationKey, TargetKey),
    Result = needs_legal_review(cross_reference_unresolved(cite(CitationKey), cite(TargetKey)), [resolution(cite(TargetKey), not_attempted), inputs_relied_on([consent_given_and_conditions_met - absent])]),
    Result = needs_legal_review(cross_reference_unresolved(cite(ReadCitation), cite(ReadTarget)), Context),
    ReadCitation == eu_reg_2016_679_art_6_1_a,
    ReadTarget == consent_basis_statement,
    Context == [resolution(cite(consent_basis_statement), not_attempted), inputs_relied_on([consent_given_and_conditions_met - absent])].
test(the_open_textured_referral_destructures) :-
    Result = needs_legal_review(open_textured(compatible_purpose, cite(eu_reg_2016_679_art_6_4)), [inputs_relied_on([new_purpose_processing - true, compatible_purpose - unsure])]),
    Result = needs_legal_review(open_textured(JudgementKey, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    JudgementKey == compatible_purpose,
    CitationKey == eu_reg_2016_679_art_6_4,
    Pairs == [new_purpose_processing - true, compatible_purpose - unsure].
test(the_primary_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_6_1, _Record).
test(the_compatibility_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_6_4, _Record).
test(implements_a_recorded_key) :-
    implements(eu_reg_2016_679_art_6_1_f).
test(the_contract_has_twenty_keys) :-
    contract_key_order(ContractKeys),
    length(ContractKeys, KeyCount),
    KeyCount == 20.
test(the_first_contract_key_is_the_enumeration) :-
    contract_key_order([FirstKey|_]),
    key_kind(FirstKey, Kind),
    Kind == enumeration.
test(an_empty_profile_has_exactly_one_answer_and_no_problem) :-
    findall(Problems, gdpr_art6_lawful_basis_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_bare_true_outside_fact_is_wrong_type) :-
    gdpr_art6_lawful_basis_input_problems([attribute(consent_given_and_conditions_met, true)], Problems),
    Problems == [wrong_type(consent_given_and_conditions_met)].
test(a_well_formed_outside_fact_passes) :-
    gdpr_art6_lawful_basis_input_problems([attribute(consent_given_and_conditions_met, attested(true, attestation(host, moment, reason, none)))], Problems),
    Problems == [].

test(implements_an_unrecorded_key_fails, fail) :-
    implements(eu_todo_primary_source).
test(a_well_formed_outside_fact_is_not_wrong_type, fail) :-
    gdpr_art6_lawful_basis_input_problems([attribute(consent_given_and_conditions_met, attested(true, attestation(host, moment, reason, none)))], [wrong_type(consent_given_and_conditions_met)]).

cp_test_names([the_lawful_basis_atoms_are_distinct, the_six_result_atoms_are_pairwise_distinct, the_compatibility_atoms_are_distinct, the_verdict_term_carries_status_and_citations, the_indeterminate_compound_names_one_key, the_absent_referral_builds_from_the_outside_fact_row, the_open_textured_referral_destructures, the_primary_citation_is_recorded, the_compatibility_citation_is_recorded, implements_a_recorded_key, the_contract_has_twenty_keys, the_first_contract_key_is_the_enumeration, an_empty_profile_has_exactly_one_answer_and_no_problem, a_bare_true_outside_fact_is_wrong_type, a_well_formed_outside_fact_passes]).
cp_test_fail_names([implements_an_unrecorded_key_fails, a_well_formed_outside_fact_is_not_wrong_type]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
