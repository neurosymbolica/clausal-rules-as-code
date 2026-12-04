% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_special_categories_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_special_categories_processing_permitted, [decide_special_category_processing/2, processing_permitted/2, processing_permitted_status/2, processing_permitted_status_values/1, special_category_scope/2, special_category_outside_facts/2]).
:- use_module(m__eu_data_protection_gdpr_special_categories_permitted_bases, [permitted_bases/2]).
:- use_module(m__eu_data_protection_gdpr_special_categories_kernel, [gdpr_special_categories_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_special_categories_fixtures, [gdpr_special_categories_profile_for/2]).

test(the_eligible_verdict_holds_when_bound) :-
    gdpr_special_categories_profile_for(health_explicit_consent_eligible, Profile),
    decide_special_category_processing(Profile, special_category_verdict(eligible, [art9_2_a], [explicit_consent, specified_purposes, consent_definition, no_legal_bar], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_2_a)])).
test(the_eligible_status_holds_when_bound) :-
    gdpr_special_categories_profile_for(health_explicit_consent_eligible, Profile),
    processing_permitted(Profile, eligible).
test(the_slice_status_holds_when_bound) :-
    gdpr_special_categories_profile_for(health_explicit_consent_eligible, Profile),
    processing_permitted_status(Profile, eligible).
test(the_bound_bases_hold) :-
    gdpr_special_categories_profile_for(health_explicit_consent_eligible, Profile),
    permitted_bases(Profile, [art9_2_a]).
test(the_ineligible_status_holds_when_bound) :-
    gdpr_special_categories_profile_for(health_no_claim_ineligible, Profile),
    processing_permitted(Profile, ineligible).
test(the_indeterminate_status_holds_with_its_keys_bound) :-
    gdpr_special_categories_profile_for(research_missing_keys_indeterminate, Profile),
    processing_permitted(Profile, indeterminate([accordance_with_article_89_1, authorising_law_proportionate_and_respects_essence, suitable_and_specific_measures])).
test(the_referral_holds_when_bound) :-
    gdpr_special_categories_profile_for(health_consent_unsure_referral, Profile),
    processing_permitted(Profile, needs_legal_review(open_textured(consent_satisfies_definition, cite(eu_reg_2016_679_art_4_11)), [inputs_relied_on([exception_claimed - art9_2_a, consent_satisfies_definition - unsure])])).
test(the_scope_holds_when_bound) :-
    gdpr_special_categories_profile_for(political_made_public_eligible, Profile),
    special_category_scope(Profile, [political_opinions]).
test(the_empty_scope_holds_when_bound) :-
    gdpr_special_categories_profile_for(not_special_category, Profile),
    special_category_scope(Profile, []).
test(a_non_list_profile_is_the_wrong_type) :-
    decide_special_category_processing(profile, special_category_verdict(input_problems([wrong_type(profile)]), [], [], [])).
test(a_string_value_is_the_wrong_type) :-
    processing_permitted([attribute(concerns_health, "true")], input_problems([wrong_type(concerns_health)])).
test(duplicate_keys_come_before_unknown_keys) :-
    processing_permitted([attribute(colour, red), attribute(concerns_health, true), attribute(concerns_health, true)], input_problems([duplicate_key(concerns_health), unknown_key(colour)])).
test(input_problems_permit_no_base) :-
    permitted_bases([attribute(colour, red)], []).
test(input_problems_answer_the_scope) :-
    special_category_scope([attribute(colour, red)], input_problems([unknown_key(colour)])).
test(input_problems_answer_the_outside_facts) :-
    special_category_outside_facts([attribute(colour, red)], input_problems([unknown_key(colour)])).
test(an_absent_key_is_not_an_input_problem) :-
    gdpr_special_categories_input_problems([], []).
test(an_empty_profile_is_indeterminate) :-
    processing_permitted([], indeterminate(MissingKeys)),
    member(criminal_offence_data_present, MissingKeys),
    member(concerns_health, MissingKeys).
test(the_outside_facts_copy_the_attestation) :-
    gdpr_special_categories_profile_for(employment_law_attested_eligible, Profile),
    special_category_outside_facts(Profile, OutsideFacts),
    member(outside_fact(employment_law_or_collective_agreement_authorises, attested(true, attestation(decision_layer, attested_2026_11_30, statute_checked, none))), OutsideFacts),
    member(outside_fact(prohibition_lifting_barred_by_law, absent), OutsideFacts).

test(every_other_table_status_is_rejected_when_bound, fail) :-
    gdpr_special_categories_profile_for(health_explicit_consent_eligible, Profile),
    processing_permitted_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, eligible),
    processing_permitted_status(Profile, Other).
test(a_wrong_bound_base_is_rejected, fail) :-
    gdpr_special_categories_profile_for(health_explicit_consent_eligible, Profile),
    permitted_bases(Profile, [art9_2_b]).
test(the_bare_indeterminate_atom_never_holds, fail) :-
    gdpr_special_categories_profile_for(research_missing_keys_indeterminate, Profile),
    processing_permitted(Profile, indeterminate).

cp_test_names([the_eligible_verdict_holds_when_bound, the_eligible_status_holds_when_bound, the_slice_status_holds_when_bound, the_bound_bases_hold, the_ineligible_status_holds_when_bound, the_indeterminate_status_holds_with_its_keys_bound, the_referral_holds_when_bound, the_scope_holds_when_bound, the_empty_scope_holds_when_bound, a_non_list_profile_is_the_wrong_type, a_string_value_is_the_wrong_type, duplicate_keys_come_before_unknown_keys, input_problems_permit_no_base, input_problems_answer_the_scope, input_problems_answer_the_outside_facts, an_absent_key_is_not_an_input_problem, an_empty_profile_is_indeterminate, the_outside_facts_copy_the_attestation]).
cp_test_fail_names([every_other_table_status_is_rejected_when_bound, a_wrong_bound_base_is_rejected, the_bare_indeterminate_atom_never_holds]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
