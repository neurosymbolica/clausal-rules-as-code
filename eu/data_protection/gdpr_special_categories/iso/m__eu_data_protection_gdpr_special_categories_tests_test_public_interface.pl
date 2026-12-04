% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_special_categories_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__eu_data_protection_gdpr_special_categories_processing_permitted, [decide_special_category_processing/2, processing_permitted/2, special_category_scope/2, special_category_outside_facts/2, decide_processing_permitted/2, processing_permitted_status/2, processing_permitted_checklist/2, processing_permitted_decision_resolvable/1, processing_permitted_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_special_categories_permitted_bases, [permitted_bases/2]).
:- use_module(m__eu_data_protection_gdpr_special_categories_kernel, [gdpr_special_categories_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_special_categories_queries, [gdpr_special_categories_what_if/4, gdpr_special_categories_profile_keys/1]).
:- use_module(m__eu_data_protection_gdpr_special_categories_fixtures, [gdpr_special_categories_subject/1, gdpr_special_categories_profile_for/2, gdpr_special_categories_assess/2]).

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

verdict_of(Subject, Verdict) :-
    gdpr_special_categories_profile_for(Subject, Profile),
    decide_special_category_processing(Profile, Verdict).

resolves_as_expected(Subject) :-
    expected_verdict(Subject, Expected),
    findall(Verdict, verdict_of(Subject, Verdict), Verdicts),
    Verdicts == [Expected].

status_of(Subject, Status) :-
    gdpr_special_categories_profile_for(Subject, Profile),
    processing_permitted(Profile, Status).

has_expected_verdict(Subject) :-
    expected_verdict(Subject, _).

has_checklist(Subject) :-
    gdpr_special_categories_profile_for(Subject, Profile),
    processing_permitted_checklist(Profile, [_FirstItem|_OtherItems]).

checklist_items_cite(Subject) :-
    gdpr_special_categories_profile_for(Subject, Profile),
    processing_permitted_checklist(Profile, Items),
    maplist(item_cites, Items).

item_cites(item(_, _, cite(CitationKey))) :-
    atom(CitationKey).

assess_agrees(Subject) :-
    expected_verdict(Subject, special_category_verdict(Status, _, _, Citations)),
    findall(Result, gdpr_special_categories_assess(Subject, Result), Results),
    Results == [processing_permitted_verdict(Status, Citations)].

resolvable(Subject) :-
    gdpr_special_categories_profile_for(Subject, Profile),
    processing_permitted_decision_resolvable(Profile).

all_subjects(Subjects) :-
    findall(Subject, gdpr_special_categories_subject(Subject), Subjects).

further_conditions_with_evidence(Evidence, Profile) :-
    gdpr_special_categories_profile_for(health_explicit_consent_eligible, Base),
    Profile = [attribute(member_state_further_conditions_exist, attested(false, attestation(decision_layer, attested_2026_11_30, statute_checked, Evidence)))|Base].

criminal_law_with_evidence(Evidence, Profile) :-
    gdpr_special_categories_profile_for(not_special_category, Quiet),
    Profile = [attribute(criminal_offence_data_present, true), attribute(processing_under_official_authority_control, false), attribute(criminal_data_authorising_law_exists, attested(true, attestation(decision_layer, attested_2026_11_30, statute_checked, Evidence))), attribute(criminal_data_law_safeguards_appropriate, true)|QuietRest],
    select(attribute(criminal_offence_data_present, false), Quiet, QuietRest).

test(every_subject_has_an_expected_verdict) :-
    all_subjects(Subjects),
    maplist(has_expected_verdict, Subjects).
test(every_subject_resolves_to_its_expected_verdict_exactly_once) :-
    all_subjects(Subjects),
    maplist(resolves_as_expected, Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    all_subjects(Subjects),
    maplist(has_checklist, Subjects).
test(every_checklist_item_carries_a_citation) :-
    all_subjects(Subjects),
    maplist(checklist_items_cite, Subjects).
test(the_assess_wrapper_agrees_with_the_verdict) :-
    all_subjects(Subjects),
    maplist(assess_agrees, Subjects).
test(every_subject_is_resolvable) :-
    all_subjects(Subjects),
    maplist(resolvable, Subjects).
test(not_special_category_is_eligible) :-
    status_of(not_special_category, eligible).
test(health_no_claim_is_ineligible) :-
    status_of(health_no_claim_ineligible, ineligible).
test(explicit_consent_is_eligible) :-
    resolves_as_expected(health_explicit_consent_eligible),
    status_of(health_explicit_consent_eligible, eligible).
test(a_legal_bar_makes_consent_ineligible) :-
    resolves_as_expected(health_consent_barred_by_law_ineligible),
    status_of(health_consent_barred_by_law_ineligible, ineligible).
test(an_unsure_consent_definition_is_referred) :-
    resolves_as_expected(health_consent_unsure_referral),
    status_of(health_consent_unsure_referral, needs_legal_review(open_textured(consent_satisfies_definition, _), _)).
test(further_conditions_attested_false_append_a_condition) :-
    resolves_as_expected(health_consent_further_conditions_attested_false_eligible),
    status_of(health_consent_further_conditions_attested_false_eligible, eligible).
test(further_conditions_attested_true_are_referred) :-
    resolves_as_expected(health_consent_further_conditions_attested_true_referral),
    status_of(health_consent_further_conditions_attested_true_referral, needs_legal_review(cross_reference_unresolved(_, _), _)).
test(both_articles_met_is_eligible) :-
    resolves_as_expected(health_consent_with_official_authority_eligible),
    status_of(health_consent_with_official_authority_eligible, eligible).
test(both_articles_without_a_route_is_indeterminate) :-
    resolves_as_expected(health_consent_without_official_authority_indeterminate),
    status_of(health_consent_without_official_authority_indeterminate, indeterminate([criminal_data_law_safeguards_appropriate])).
test(political_opinions_without_a_claim_are_ineligible) :-
    status_of(political_no_claim_ineligible, ineligible).
test(manifestly_public_data_are_eligible) :-
    resolves_as_expected(political_made_public_eligible),
    status_of(political_made_public_eligible, eligible).
test(public_data_not_limited_are_ineligible) :-
    resolves_as_expected(political_public_but_not_limited_ineligible),
    status_of(political_public_but_not_limited_ineligible, ineligible).
test(an_absent_employment_law_is_referred) :-
    resolves_as_expected(employment_law_absent_referral),
    status_of(employment_law_absent_referral, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_9_2_b), cite(eu_reg_2016_679_art_9_2_b)), _)).
test(an_attested_employment_law_is_eligible) :-
    status_of(employment_law_attested_eligible, eligible).
test(an_employment_law_attested_false_is_ineligible) :-
    status_of(employment_law_attested_false_ineligible, ineligible).
test(health_care_by_contract_is_eligible) :-
    resolves_as_expected(health_care_contract_eligible),
    status_of(health_care_contract_eligible, eligible).
test(health_care_without_contract_or_law_is_referred) :-
    resolves_as_expected(health_care_no_contract_referral),
    status_of(health_care_no_contract_referral, needs_legal_review(cross_reference_unresolved(_, _), _)).
test(the_order_scope_example_is_referred) :-
    resolves_as_expected(scope_sex_life_unsure_referral).
test(the_scope_key_true_is_ineligible) :-
    status_of(scope_sex_life_true_ineligible, ineligible).
test(a_comprehensive_register_defeats_the_law_route) :-
    status_of(criminal_register_route_b_ineligible, ineligible).
test(the_law_route_without_a_register_is_eligible) :-
    resolves_as_expected(criminal_authorised_by_law_eligible),
    status_of(criminal_authorised_by_law_eligible, eligible).
test(official_authority_is_eligible) :-
    resolves_as_expected(criminal_official_authority_eligible),
    status_of(criminal_official_authority_eligible, eligible).
test(no_article_10_route_is_ineligible) :-
    status_of(criminal_no_route_ineligible, ineligible).
test(research_with_missing_keys_names_them) :-
    resolves_as_expected(research_missing_keys_indeterminate),
    status_of(research_missing_keys_indeterminate, indeterminate([accordance_with_article_89_1, authorising_law_proportionate_and_respects_essence, suitable_and_specific_measures])).
test(complete_research_is_eligible) :-
    status_of(research_complete_eligible, eligible).
test(input_problems_come_first) :-
    status_of(duplicate_and_unknown_key_problems, input_problems([duplicate_key(concerns_health), unknown_key(colour)])).
test(the_well_formed_control_is_ineligible) :-
    status_of(well_formed_health_control_ineligible, ineligible).
test(processing_permitted_status_matches) :-
    gdpr_special_categories_profile_for(health_explicit_consent_eligible, Profile),
    processing_permitted_status(Profile, eligible).
test(decide_processing_permitted_carries_the_citations) :-
    gdpr_special_categories_profile_for(criminal_official_authority_eligible, Profile),
    decide_processing_permitted(Profile, processing_permitted_verdict(eligible, [cite(eu_reg_2016_679_art_10)])).
test(the_status_vocabulary_names_eligible) :-
    processing_permitted_status_values(StatusValues),
    member(eligible, StatusValues),
    member(ineligible, StatusValues).
test(bases_put_article_9_before_article_10) :-
    gdpr_special_categories_profile_for(health_consent_with_official_authority_eligible, Profile),
    findall(Bases, permitted_bases(Profile, Bases), Answers),
    Answers == [[art9_2_a, art10_official_authority]].
test(no_special_category_is_its_own_base) :-
    gdpr_special_categories_profile_for(not_special_category, Profile),
    permitted_bases(Profile, [not_special_category_data]).
test(an_ineligible_subject_has_no_base) :-
    gdpr_special_categories_profile_for(health_no_claim_ineligible, Profile),
    permitted_bases(Profile, []).
test(input_problems_have_no_base) :-
    gdpr_special_categories_profile_for(duplicate_and_unknown_key_problems, Profile),
    permitted_bases(Profile, []).
test(the_scope_lists_the_true_category) :-
    gdpr_special_categories_profile_for(political_no_claim_ineligible, Profile),
    special_category_scope(Profile, [political_opinions]).
test(the_scope_of_quiet_data_is_empty) :-
    gdpr_special_categories_profile_for(not_special_category, Profile),
    special_category_scope(Profile, []).
test(the_open_scope_is_referred_with_the_pairs_rule) :-
    gdpr_special_categories_profile_for(scope_sex_life_unsure_referral, Profile),
    special_category_scope(Profile, needs_legal_review(open_textured(concerns_sex_life_or_sexual_orientation, cite(eu_reg_2016_679_art_9_1)), [inputs_relied_on([exception_claimed - absent, concerns_health - false, concerns_sex_life_or_sexual_orientation - unsure, reveals_political_opinions - false, reveals_racial_or_ethnic_origin - false, reveals_religious_or_philosophical_beliefs - unsure, reveals_trade_union_membership - unsure])])).
test(the_scope_reports_input_problems) :-
    gdpr_special_categories_profile_for(duplicate_and_unknown_key_problems, Profile),
    special_category_scope(Profile, input_problems([duplicate_key(concerns_health), unknown_key(colour)])).
test(outside_facts_are_listed_in_block_order) :-
    gdpr_special_categories_profile_for(health_consent_further_conditions_attested_true_referral, Profile),
    special_category_outside_facts(Profile, [outside_fact(prohibition_lifting_barred_by_law, absent), outside_fact(employment_law_or_collective_agreement_authorises, absent), outside_fact(substantial_public_interest_law_exists, absent), outside_fact(health_care_law_basis_exists, absent), outside_fact(public_health_law_basis_exists, absent), outside_fact(research_archiving_statistics_law_basis_exists, absent), outside_fact(criminal_data_authorising_law_exists, absent), outside_fact(member_state_further_conditions_exist, attested(true, attestation(decision_layer, attested_2026_11_30, statute_checked, none)))]).
test(outside_facts_report_input_problems) :-
    gdpr_special_categories_profile_for(duplicate_and_unknown_key_problems, Profile),
    special_category_outside_facts(Profile, input_problems([duplicate_key(concerns_health), unknown_key(colour)])).
test(the_input_check_on_a_fixture) :-
    gdpr_special_categories_profile_for(duplicate_and_unknown_key_problems, Profile),
    gdpr_special_categories_input_problems(Profile, [duplicate_key(concerns_health), unknown_key(colour)]).
test(the_input_check_on_a_well_formed_fixture) :-
    gdpr_special_categories_profile_for(research_complete_eligible, Profile),
    gdpr_special_categories_input_problems(Profile, []).
test(the_profile_schema_has_forty_six_keys) :-
    gdpr_special_categories_profile_keys(SchemaKeys),
    length(SchemaKeys, 46).
test(what_if_the_register_were_not_kept) :-
    gdpr_special_categories_profile_for(criminal_register_route_b_ineligible, Profile),
    gdpr_special_categories_what_if(Profile, comprehensive_register_of_criminal_convictions, false, special_category_verdict(eligible, [art10_authorised_by_law], [authorising_law, appropriate_safeguards], [cite(eu_reg_2016_679_art_10)])).
test(what_if_the_data_were_limited_to_public_data) :-
    gdpr_special_categories_profile_for(political_public_but_not_limited_ineligible, Profile),
    gdpr_special_categories_what_if(Profile, processing_limited_to_data_made_public_by_the_data_subject, true, special_category_verdict(eligible, [art9_2_e], [manifestly_made_public], _)).
test(what_if_has_exactly_one_answer) :-
    gdpr_special_categories_profile_for(employment_law_absent_referral, Profile),
    findall(NewVerdict, gdpr_special_categories_what_if(Profile, processing_necessary, false, NewVerdict), NewVerdicts),
    NewVerdicts == [special_category_verdict(ineligible, [], [], [cite(eu_reg_2016_679_art_9_1)])].
test(url_evidence_is_accepted_and_copied_through) :-
    Evidence = url('https://example.org/statute', retrieved_2026_11_30),
    further_conditions_with_evidence(Evidence, Profile),
    gdpr_special_categories_input_problems(Profile, []),
    special_category_outside_facts(Profile, OutsideFacts),
    last(OutsideFacts, outside_fact(member_state_further_conditions_exist, attested(false, attestation(_, _, _, Copied)))),
    Copied == url('https://example.org/statute', retrieved_2026_11_30).
test(url_evidence_leaves_the_answer_as_attested_false) :-
    further_conditions_with_evidence(url('https://example.org/statute', retrieved_2026_11_30), Profile),
    findall(Verdict, decide_special_category_processing(Profile, Verdict), Verdicts),
    Verdicts == [special_category_verdict(eligible, [art9_2_a], [explicit_consent, specified_purposes, consent_definition, no_legal_bar, no_further_conditions], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_2_a), cite(eu_reg_2016_679_art_9_4)])].
test(a_url_with_an_unbound_part_is_the_wrong_type) :-
    further_conditions_with_evidence(url(_, retrieved_2026_11_30), Profile),
    gdpr_special_categories_input_problems(Profile, [wrong_type(member_state_further_conditions_exist)]).
test(document_evidence_is_accepted_and_copied_through) :-
    Evidence = document(upload_1, sha256_value),
    criminal_law_with_evidence(Evidence, Profile),
    gdpr_special_categories_input_problems(Profile, []),
    special_category_outside_facts(Profile, OutsideFacts),
    member(outside_fact(criminal_data_authorising_law_exists, attested(true, attestation(_, _, _, Copied))), OutsideFacts),
    Copied == document(upload_1, sha256_value).
test(document_evidence_gives_the_law_route) :-
    criminal_law_with_evidence(document(upload_1, sha256_value), Profile),
    findall(Verdict, decide_special_category_processing(Profile, Verdict), Verdicts),
    Verdicts == [special_category_verdict(eligible, [art10_authorised_by_law], [authorising_law, appropriate_safeguards], [cite(eu_reg_2016_679_art_10)])].
test(a_document_with_an_unbound_part_is_the_wrong_type) :-
    criminal_law_with_evidence(document(upload_1, _), Profile),
    gdpr_special_categories_input_problems(Profile, [wrong_type(criminal_data_authorising_law_exists)]).
test(a_context_extended_with_provenance_keeps_the_scored_items_first) :-
    gdpr_special_categories_profile_for(health_consent_unsure_referral, Profile),
    processing_permitted(Profile, needs_legal_review(Reason, Context)),
    append(Context, [provenance(exception_a_consent_satisfies_definition, [cite(eu_reg_2016_679_art_4_11)])], Extended),
    Extended = [inputs_relied_on(Pairs), provenance(Clause, ProvenanceCitations)],
    Reason == open_textured(consent_satisfies_definition, cite(eu_reg_2016_679_art_4_11)),
    Pairs == [exception_claimed - art9_2_a, consent_satisfies_definition - unsure],
    Clause == exception_a_consent_satisfies_definition,
    ProvenanceCitations == [cite(eu_reg_2016_679_art_4_11)].

test(health_no_claim_is_not_eligible, fail) :-
    status_of(health_no_claim_ineligible, eligible).
test(a_legal_bar_is_not_eligible, fail) :-
    status_of(health_consent_barred_by_law_ineligible, eligible).
test(an_unsure_consent_definition_is_not_eligible, fail) :-
    status_of(health_consent_unsure_referral, eligible).
test(further_conditions_attested_true_are_not_eligible, fail) :-
    status_of(health_consent_further_conditions_attested_true_referral, eligible).
test(both_articles_without_a_route_is_not_eligible, fail) :-
    status_of(health_consent_without_official_authority_indeterminate, eligible).
test(public_data_not_limited_are_not_eligible, fail) :-
    status_of(political_public_but_not_limited_ineligible, eligible).
test(an_absent_employment_law_is_not_eligible, fail) :-
    status_of(employment_law_absent_referral, eligible).
test(an_employment_law_attested_false_is_not_referred, fail) :-
    status_of(employment_law_attested_false_ineligible, needs_legal_review(_, _)).
test(health_care_without_contract_or_law_is_not_eligible, fail) :-
    status_of(health_care_no_contract_referral, eligible).
test(the_scope_key_true_is_not_referred, fail) :-
    status_of(scope_sex_life_true_ineligible, needs_legal_review(_, _)).
test(a_comprehensive_register_is_not_eligible, fail) :-
    status_of(criminal_register_route_b_ineligible, eligible).
test(no_article_10_route_is_not_eligible, fail) :-
    status_of(criminal_no_route_ineligible, eligible).
test(research_with_missing_keys_is_not_eligible, fail) :-
    status_of(research_missing_keys_indeterminate, eligible).
test(input_problems_are_not_ineligible, fail) :-
    status_of(duplicate_and_unknown_key_problems, ineligible).
test(a_url_with_an_unbound_part_is_not_eligible, fail) :-
    further_conditions_with_evidence(url(_, retrieved_2026_11_30), Profile),
    processing_permitted(Profile, eligible).
test(the_produced_context_carries_no_provenance_item, fail) :-
    gdpr_special_categories_profile_for(health_consent_unsure_referral, Profile),
    processing_permitted(Profile, needs_legal_review(_, Context)),
    member(provenance(_, _), Context).

cp_test_names([every_subject_has_an_expected_verdict, every_subject_resolves_to_its_expected_verdict_exactly_once, every_subject_has_a_non_empty_checklist, every_checklist_item_carries_a_citation, the_assess_wrapper_agrees_with_the_verdict, every_subject_is_resolvable, not_special_category_is_eligible, health_no_claim_is_ineligible, explicit_consent_is_eligible, a_legal_bar_makes_consent_ineligible, an_unsure_consent_definition_is_referred, further_conditions_attested_false_append_a_condition, further_conditions_attested_true_are_referred, both_articles_met_is_eligible, both_articles_without_a_route_is_indeterminate, political_opinions_without_a_claim_are_ineligible, manifestly_public_data_are_eligible, public_data_not_limited_are_ineligible, an_absent_employment_law_is_referred, an_attested_employment_law_is_eligible, an_employment_law_attested_false_is_ineligible, health_care_by_contract_is_eligible, health_care_without_contract_or_law_is_referred, the_order_scope_example_is_referred, the_scope_key_true_is_ineligible, a_comprehensive_register_defeats_the_law_route, the_law_route_without_a_register_is_eligible, official_authority_is_eligible, no_article_10_route_is_ineligible, research_with_missing_keys_names_them, complete_research_is_eligible, input_problems_come_first, the_well_formed_control_is_ineligible, processing_permitted_status_matches, decide_processing_permitted_carries_the_citations, the_status_vocabulary_names_eligible, bases_put_article_9_before_article_10, no_special_category_is_its_own_base, an_ineligible_subject_has_no_base, input_problems_have_no_base, the_scope_lists_the_true_category, the_scope_of_quiet_data_is_empty, the_open_scope_is_referred_with_the_pairs_rule, the_scope_reports_input_problems, outside_facts_are_listed_in_block_order, outside_facts_report_input_problems, the_input_check_on_a_fixture, the_input_check_on_a_well_formed_fixture, the_profile_schema_has_forty_six_keys, what_if_the_register_were_not_kept, what_if_the_data_were_limited_to_public_data, what_if_has_exactly_one_answer, url_evidence_is_accepted_and_copied_through, url_evidence_leaves_the_answer_as_attested_false, a_url_with_an_unbound_part_is_the_wrong_type, document_evidence_is_accepted_and_copied_through, document_evidence_gives_the_law_route, a_document_with_an_unbound_part_is_the_wrong_type, a_context_extended_with_provenance_keeps_the_scored_items_first]).
cp_test_fail_names([health_no_claim_is_not_eligible, a_legal_bar_is_not_eligible, an_unsure_consent_definition_is_not_eligible, further_conditions_attested_true_are_not_eligible, both_articles_without_a_route_is_not_eligible, public_data_not_limited_are_not_eligible, an_absent_employment_law_is_not_eligible, an_employment_law_attested_false_is_not_referred, health_care_without_contract_or_law_is_not_eligible, the_scope_key_true_is_not_referred, a_comprehensive_register_is_not_eligible, no_article_10_route_is_not_eligible, research_with_missing_keys_is_not_eligible, input_problems_are_not_ineligible, a_url_with_an_unbound_part_is_not_eligible, the_produced_context_carries_no_provenance_item]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
