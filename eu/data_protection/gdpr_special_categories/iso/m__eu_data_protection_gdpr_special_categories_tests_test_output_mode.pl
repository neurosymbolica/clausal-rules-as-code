% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_special_categories_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_special_categories_processing_permitted, [decide_special_category_processing/2, decide_processing_permitted/2, processing_permitted_status/2, special_category_scope/2, special_category_outside_facts/2]).
:- use_module(m__eu_data_protection_gdpr_special_categories_permitted_bases, [permitted_bases/2]).
:- use_module(m__eu_data_protection_gdpr_special_categories_fixtures, [gdpr_special_categories_subject/1, gdpr_special_categories_profile_for/2]).

expected_verdict(not_special_category, special_category_verdict(eligible, [not_special_category_data], [], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_10)])).
expected_verdict(health_no_claim_ineligible, special_category_verdict(ineligible, [], [], [cite(eu_reg_2016_679_art_9_1)])).
expected_verdict(health_explicit_consent_eligible, special_category_verdict(eligible, [art9_2_a], [explicit_consent, specified_purposes, consent_definition, no_legal_bar], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_2_a)])).
expected_verdict(health_consent_barred_by_law_ineligible, special_category_verdict(ineligible, [], [], [cite(eu_reg_2016_679_art_9_1)])).
expected_verdict(health_consent_unsure_referral, special_category_verdict(needs_legal_review(open_textured(consent_satisfies_definition, cite(eu_reg_2016_679_art_4_11)), [inputs_relied_on([exception_claimed - art9_2_a, consent_satisfies_definition - unsure])]), [], [], [])).
expected_verdict(health_consent_further_conditions_attested_false_eligible, special_category_verdict(eligible, [art9_2_a], [explicit_consent, specified_purposes, consent_definition, no_legal_bar, no_further_conditions], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_2_a), cite(eu_reg_2016_679_art_9_4)])).
expected_verdict(health_consent_further_conditions_attested_true_referral, special_category_verdict(needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_4)), [resolution(cite(eu_reg_2016_679_art_9_4), attested_not_modelled), inputs_relied_on([exception_claimed - art9_2_a, concerns_health - true])]), [], [], [])).
expected_verdict(health_consent_with_official_authority_eligible, special_category_verdict(eligible, [art9_2_a, art10_official_authority], [explicit_consent, specified_purposes, consent_definition, no_legal_bar, official_authority], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_2_a), cite(eu_reg_2016_679_art_10)])).
expected_verdict(health_consent_without_official_authority_indeterminate, special_category_verdict(indeterminate([criminal_data_law_safeguards_appropriate]), [], [], [])).
expected_verdict(political_no_claim_ineligible, special_category_verdict(ineligible, [], [], [cite(eu_reg_2016_679_art_9_1)])).
expected_verdict(political_made_public_eligible, special_category_verdict(eligible, [art9_2_e], [manifestly_made_public], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_2_e)])).
expected_verdict(political_public_but_not_limited_ineligible, special_category_verdict(ineligible, [], [], [cite(eu_reg_2016_679_art_9_1)])).
expected_verdict(employment_law_absent_referral, special_category_verdict(needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_9_2_b), cite(eu_reg_2016_679_art_9_2_b)), [resolution(cite(eu_reg_2016_679_art_9_2_b), not_attempted), inputs_relied_on([exception_claimed - art9_2_b, appropriate_safeguards - true, employment_law_or_collective_agreement_authorises - absent, processing_necessary - true])]), [], [], [])).
expected_verdict(employment_law_attested_eligible, special_category_verdict(eligible, [art9_2_b], [necessity, employment_social_security_field, authorising_law, appropriate_safeguards], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_2_b)])).
expected_verdict(employment_law_attested_false_ineligible, special_category_verdict(ineligible, [], [], [cite(eu_reg_2016_679_art_9_1)])).
expected_verdict(health_care_contract_eligible, special_category_verdict(eligible, [art9_2_h], [necessity, health_care_purpose, law_or_contract, professional_secrecy], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_2_h), cite(eu_reg_2016_679_art_9_3)])).
expected_verdict(health_care_no_contract_referral, special_category_verdict(needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_9_2_h), cite(eu_reg_2016_679_art_9_2_h)), [resolution(cite(eu_reg_2016_679_art_9_2_h), not_attempted), inputs_relied_on([exception_claimed - art9_2_h, health_care_law_basis_exists - absent, processing_necessary - true])]), [], [], [])).
expected_verdict(scope_sex_life_unsure_referral, special_category_verdict(needs_legal_review(open_textured(concerns_sex_life_or_sexual_orientation, cite(eu_reg_2016_679_art_9_1)), [inputs_relied_on([exception_claimed - absent, concerns_health - false, concerns_sex_life_or_sexual_orientation - unsure, reveals_political_opinions - false, reveals_racial_or_ethnic_origin - false, reveals_religious_or_philosophical_beliefs - unsure, reveals_trade_union_membership - unsure])]), [], [], [])).
expected_verdict(scope_sex_life_true_ineligible, special_category_verdict(ineligible, [], [], [cite(eu_reg_2016_679_art_9_1)])).
expected_verdict(criminal_register_route_b_ineligible, special_category_verdict(ineligible, [], [], [cite(eu_reg_2016_679_art_10)])).
expected_verdict(criminal_authorised_by_law_eligible, special_category_verdict(eligible, [art10_authorised_by_law], [authorising_law, appropriate_safeguards], [cite(eu_reg_2016_679_art_10)])).
expected_verdict(criminal_official_authority_eligible, special_category_verdict(eligible, [art10_official_authority], [official_authority], [cite(eu_reg_2016_679_art_10)])).
expected_verdict(criminal_no_route_ineligible, special_category_verdict(ineligible, [], [], [cite(eu_reg_2016_679_art_10)])).
expected_verdict(research_missing_keys_indeterminate, special_category_verdict(indeterminate([accordance_with_article_89_1, authorising_law_proportionate_and_respects_essence, suitable_and_specific_measures]), [], [], [])).
expected_verdict(research_complete_eligible, special_category_verdict(eligible, [art9_2_j], [necessity, archiving_research_statistics_purpose, article_89_1, authorising_law, proportionate_law, suitable_measures], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_2_j)])).
expected_verdict(duplicate_and_unknown_key_problems, special_category_verdict(input_problems([duplicate_key(concerns_health), unknown_key(colour)]), [], [], [])).
expected_verdict(well_formed_health_control_ineligible, special_category_verdict(ineligible, [], [], [cite(eu_reg_2016_679_art_9_1)])).

verdict_matches(Subject) :-
    expected_verdict(Subject, Expected),
    gdpr_special_categories_profile_for(Subject, Profile),
    findall(Verdict, decide_special_category_processing(Profile, Verdict), Verdicts),
    Verdicts == [Expected].

has_expected_verdict(Subject) :-
    expected_verdict(Subject, _).

test(every_subject_has_an_expected_verdict) :-
    findall(Subject, gdpr_special_categories_subject(Subject), Subjects),
    maplist(has_expected_verdict, Subjects).
test(every_subject_yields_exactly_its_expected_verdict) :-
    findall(Subject, gdpr_special_categories_subject(Subject), Subjects),
    maplist(verdict_matches, Subjects).
test(the_slice_verdict_carries_its_citations) :-
    gdpr_special_categories_profile_for(health_explicit_consent_eligible, Profile),
    decide_processing_permitted(Profile, processing_permitted_verdict(eligible, [_FirstCitation|_OtherCitations])).
test(the_status_is_read_out_once) :-
    gdpr_special_categories_profile_for(criminal_no_route_ineligible, Profile),
    findall(Status, processing_permitted_status(Profile, Status), Statuses),
    Statuses == [ineligible].
test(the_bases_are_read_out_in_order) :-
    gdpr_special_categories_profile_for(health_consent_with_official_authority_eligible, Profile),
    findall(Bases, permitted_bases(Profile, Bases), Answers),
    Answers == [[art9_2_a, art10_official_authority]].
test(the_scope_is_read_out_for_an_open_scope) :-
    gdpr_special_categories_profile_for(scope_sex_life_unsure_referral, Profile),
    special_category_scope(Profile, needs_legal_review(open_textured(concerns_sex_life_or_sexual_orientation, cite(eu_reg_2016_679_art_9_1)), [inputs_relied_on([exception_claimed - absent|_])])).
test(the_outside_facts_are_read_out_in_block_order) :-
    gdpr_special_categories_profile_for(criminal_no_route_ineligible, Profile),
    special_category_outside_facts(Profile, [outside_fact(prohibition_lifting_barred_by_law, absent), outside_fact(employment_law_or_collective_agreement_authorises, absent), outside_fact(substantial_public_interest_law_exists, absent), outside_fact(health_care_law_basis_exists, absent), outside_fact(public_health_law_basis_exists, absent), outside_fact(research_archiving_statistics_law_basis_exists, absent), outside_fact(criminal_data_authorising_law_exists, attested(false, attestation(decision_layer, attested_2026_11_30, statute_checked, none))), outside_fact(member_state_further_conditions_exist, absent)]).

cp_test_names([every_subject_has_an_expected_verdict, every_subject_yields_exactly_its_expected_verdict, the_slice_verdict_carries_its_citations, the_status_is_read_out_once, the_bases_are_read_out_in_order, the_scope_is_read_out_for_an_open_scope, the_outside_facts_are_read_out_in_block_order]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
