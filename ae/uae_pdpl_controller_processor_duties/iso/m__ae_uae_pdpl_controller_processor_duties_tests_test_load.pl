% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_controller_processor_duties_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_controller_processor_duties_kernel, [uae_pdpl_controller_processor_duties_input_problems/2, uae_pdpl_controller_processor_duties_key_presence/3, uae_pdpl_controller_processor_duties_present_pairs/3]).
:- use_module(m__ae_uae_pdpl_controller_processor_duties_citations, [citation/2, implements/1, citation_vocabulary/1]).

test(the_officer_citation_is_recorded) :-
    citation(uae_pdpl_art_10_1, _Record).
test(the_controller_record_citation_is_recorded) :-
    citation(uae_pdpl_art_7_4, _Record).
test(the_security_citation_implements) :-
    implements(uae_pdpl_art_20_1).
test(the_vocabulary_holds_the_processor_record_citation) :-
    citation_vocabulary(VocabularyKeys),
    member(uae_pdpl_art_8_7, VocabularyKeys).
test(a_definition_key_is_recorded) :-
    citation(uae_pdpl_art_1_profiling, _Record).
test(the_officer_atoms_are_distinct) :-
    dif(officer_required, officer_not_required).
test(the_assessment_atoms_are_distinct) :-
    dif(assessment_required, assessment_not_required).
test(the_security_atoms_are_distinct) :-
    dif(security_measures_met, security_standard_not_met).
test(the_record_answers_are_distinct) :-
    dif(record_complete, record_missing_item(record_item_controller_data)).
test(the_missing_item_term_destructures) :-
    Result = record_missing_item(record_item_processor_data),
    Result = record_missing_item(MissingContent),
    MissingContent == record_item_processor_data.
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(security_measures_ensure_highest_standard_suitable_for_risks, cite(uae_pdpl_art_20_1)), [inputs_relied_on([security_measures_ensure_highest_standard_suitable_for_risks - unsure])]),
    Result = needs_legal_review(open_textured(ReferredKey, cite(CitationKey)), [inputs_relied_on(RelyPairs)]),
    ReferredKey == security_measures_ensure_highest_standard_suitable_for_risks,
    CitationKey == uae_pdpl_art_20_1,
    RelyPairs == [security_measures_ensure_highest_standard_suitable_for_risks - unsure],
    citation(CitationKey, _Record).
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([data_protection_officer_appointed]),
    Result = indeterminate([MissingKey]),
    MissingKey == data_protection_officer_appointed.
test(a_well_formed_profile_has_no_problem) :-
    uae_pdpl_controller_processor_duties_input_problems([attribute(processing_on_large_volume_of_sensitive_personal_data, unsure), attribute(record_gives_controller_data, true)], Problems),
    Problems == [].
test(a_repeated_contract_key_is_a_duplicate) :-
    uae_pdpl_controller_processor_duties_input_problems([attribute(record_gives_controller_data, true), attribute(record_gives_controller_data, unsure)], Problems),
    Problems == [duplicate_key(record_gives_controller_data)].
test(contract_problems_come_before_unknown_keys) :-
    uae_pdpl_controller_processor_duties_input_problems([attribute(outside_the_contract, 1), attribute(record_gives_controller_data, unsure)], Problems),
    Problems == [wrong_type(record_gives_controller_data), unknown_key(outside_the_contract)].
test(a_list_with_a_stray_element_is_wrong_type) :-
    uae_pdpl_controller_processor_duties_input_problems([stray], Problems),
    Problems == [wrong_type(profile)].
test(a_present_key_is_given_its_value) :-
    uae_pdpl_controller_processor_duties_key_presence([attribute(data_protection_officer_appointed, false)], data_protection_officer_appointed, given(false)).
test(present_pairs_follow_the_given_key_order) :-
    uae_pdpl_controller_processor_duties_present_pairs([attribute(security_measures_include_encryption_and_pseudonymisation, false), attribute(security_measures_ensure_highest_standard_suitable_for_risks, unsure)], [security_measures_ensure_highest_standard_suitable_for_risks, security_measures_include_encryption_and_pseudonymisation, security_measures_ensure_continuous_confidentiality_safety_accuracy_and_flexibility], RelyPairs),
    RelyPairs == [security_measures_ensure_highest_standard_suitable_for_risks - unsure, security_measures_include_encryption_and_pseudonymisation - false].

test(an_unrecorded_citation_does_not_resolve, fail) :-
    citation(uae_pdpl_art_99_9, _Record).
test(a_definition_key_is_recorded_but_not_in_the_vocabulary, fail) :-
    citation(uae_pdpl_art_1_profiling, _Record),
    citation_vocabulary(VocabularyKeys),
    member(uae_pdpl_art_1_profiling, VocabularyKeys).
test(a_present_key_is_not_reported_absent, fail) :-
    uae_pdpl_controller_processor_duties_key_presence([attribute(data_protection_officer_appointed, false)], data_protection_officer_appointed, not_given).

cp_test_names([the_officer_citation_is_recorded, the_controller_record_citation_is_recorded, the_security_citation_implements, the_vocabulary_holds_the_processor_record_citation, a_definition_key_is_recorded, the_officer_atoms_are_distinct, the_assessment_atoms_are_distinct, the_security_atoms_are_distinct, the_record_answers_are_distinct, the_missing_item_term_destructures, the_referral_term_destructures, the_indeterminate_term_names_one_key, a_well_formed_profile_has_no_problem, a_repeated_contract_key_is_a_duplicate, contract_problems_come_before_unknown_keys, a_list_with_a_stray_element_is_wrong_type, a_present_key_is_given_its_value, present_pairs_follow_the_given_key_order]).
cp_test_fail_names([an_unrecorded_citation_does_not_resolve, a_definition_key_is_recorded_but_not_in_the_vocabulary, a_present_key_is_not_reported_absent]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
