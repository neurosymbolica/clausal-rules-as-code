% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_espd_articles_59_60_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__eu_procurement_espd_articles_59_60_espd_articles_59_60, [decide_espd_articles_59_60/2, espd_articles_59_60_status/2, espd_articles_59_60_checklist/2, espd_articles_59_60_decision_resolvable/1, espd_articles_59_60_status_values/1, espd_item_status/5, espd_verdict/4, espd_checklist/2, supporting_documents_position/5, means_of_proof_status/6, requested_means_permission/5, article_65_rules_not_set/0, documents_not_obtainable_from_free_national_database/0, espd_not_reused/0, purpose_not_covered_by_article_60/0, listed_in_annex_xii_part_i/0, listed_in_annex_xii_part_ii/0, means_not_listed_for_purpose/0, country_documents_cover_the_case/0, declaration_not_made_before_competent_body/0, document_not_considered_appropriate/0]).
:- use_module(m__eu_procurement_espd_articles_59_60_fixtures, [espd_articles_59_60_subject/1, espd_articles_59_60_profile_for/2, espd_articles_59_60_assess/2]).
:- use_module(m__eu_procurement_espd_articles_59_60_kernel, [espd_articles_59_60_input_problems/2]).

expected_status(complete_espd_all_items_applicable, espd_complete).
expected_status(incomplete_missing_electronic_form, espd_incomplete).
expected_status(complete_espd_nothing_optional_applies, espd_complete).
expected_status(incomplete_article_65_rules_not_declared, espd_incomplete).
expected_status(complete_article_65_rules_not_set, espd_complete).
expected_status(incomplete_missing_relied_on_entity_information, espd_incomplete).
expected_status(complete_no_reliance_entity_information_missing, espd_complete).
expected_status(unknown_article_65_both_absent_later_item_absent, indeterminate([espd_uses_standard_form])).
expected_status(unknown_article_65_both_absent_only, indeterminate([article_65_rules_set])).
expected_status(unknown_selection_criteria_declaration, indeterminate([espd_declares_selection_criteria_met])).
expected_status(pre_award_successful_tenderer, espd_complete).
expected_status(pre_award_framework_call_off, espd_complete).
expected_status(pre_award_unsuccessful_tenderer, espd_complete).
expected_status(pre_award_tenderer_unknown, espd_complete).
expected_status(documents_already_possessed, espd_complete).
expected_status(register_extract_home_country, espd_complete).
expected_status(register_extract_foreign_country, espd_complete).
expected_status(equivalent_document_no_register_extract, espd_complete).
expected_status(equivalent_document_register_extract_available, espd_complete).
expected_status(solemn_declaration_no_oath_provision, espd_complete).
expected_status(solemn_declaration_oath_provided, espd_complete).
expected_status(other_document_accepted, espd_complete).
expected_status(other_document_reason_unsure, espd_complete).
expected_status(other_document_reason_absent, espd_complete).
expected_status(other_document_no_valid_reason, espd_complete).

expected_deciding(incomplete_missing_electronic_form, electronic_form, [cite(eu_dir_2014_24_art_59_2)]).
expected_deciding(incomplete_article_65_rules_not_declared, article_65_rules_declared, [cite(eu_dir_2014_24_art_59_1), cite(eu_dir_2014_24_art_59_1_c), cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)]).
expected_deciding(incomplete_missing_relied_on_entity_information, relied_on_entity_information, [cite(eu_dir_2014_24_art_59_1), cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)]).
expected_deciding(unknown_article_65_both_absent_later_item_absent, standard_form, []).
expected_deciding(unknown_article_65_both_absent_only, article_65_rules_declared, []).
expected_deciding(unknown_selection_criteria_declaration, selection_criteria_declared, []).
expected_deciding(complete_espd_all_items_applicable, no_item, []).
expected_deciding(complete_article_65_rules_not_set, no_item, []).

expected_documents(pre_award_successful_tenderer, before_award, shall_be_required, [pre_award_duty_for_successful_tenderer]).
expected_documents(pre_award_successful_tenderer, during_procedure, may_be_requested, [may_ask_where_necessary]).
expected_documents(pre_award_framework_call_off, before_award, may_be_requested, [framework_call_off_exception]).
expected_documents(pre_award_unsuccessful_tenderer, before_award, may_be_requested, [may_ask_where_necessary]).
expected_documents(pre_award_tenderer_unknown, before_award, indeterminate([operator_is_the_successful_tenderer]), []).
expected_documents(documents_already_possessed, before_award, shall_not_be_required, [already_possessed_by_awarding_authority]).
expected_documents(complete_espd_all_items_applicable, before_award, shall_not_be_required, [obtainable_from_free_national_database]).

expected_means(register_extract_home_country, no_article_57_1_ground, extract_from_relevant_register, shall_be_accepted_as_sufficient, [sufficient_under_article_60_2]).
expected_means(register_extract_foreign_country, no_article_57_1_ground, extract_from_relevant_register, not_a_means_under_article_60, [not_issued_in_country_of_origin_or_establishment]).
expected_means(equivalent_document_no_register_extract, no_article_57_1_ground, equivalent_document_from_competent_authority, shall_be_accepted_as_sufficient, [sufficient_under_article_60_2]).
expected_means(equivalent_document_register_extract_available, no_article_57_1_ground, equivalent_document_from_competent_authority, not_a_means_under_article_60, [register_extract_issued_instead]).
expected_means(solemn_declaration_no_oath_provision, no_article_57_2_or_57_4_b_ground, solemn_declaration, shall_be_accepted_as_sufficient, [declaration_replaces_documents]).
expected_means(solemn_declaration_oath_provided, no_article_57_2_or_57_4_b_ground, solemn_declaration, not_a_means_under_article_60, [declaration_on_oath_available]).
expected_means(other_document_accepted, economic_and_financial_standing, other_document_considered_appropriate, acceptable_proof, [other_document_accepted]).
expected_means(other_document_reason_unsure, economic_and_financial_standing, other_document_considered_appropriate, needs_legal_review(open_textured(valid_reason_unable_to_provide_references, cite(eu_dir_2014_24_art_60_3)), [inputs_relied_on([valid_reason_unable_to_provide_references - unsure, authority_considers_document_appropriate - true])]), []).
expected_means(other_document_reason_absent, economic_and_financial_standing, other_document_considered_appropriate, indeterminate([valid_reason_unable_to_provide_references]), []).
expected_means(other_document_no_valid_reason, economic_and_financial_standing, other_document_considered_appropriate, not_a_means_under_article_60, [no_valid_reason_for_other_document]).

subject_has_expected_status(Subject) :-
    expected_status(Subject, ExpectedStatus),
    findall(Status, espd_articles_59_60_assess(Subject, espd_articles_59_60_verdict(Status, _)), Statuses),
    Statuses == [ExpectedStatus].

subject_is_registered(Subject) :-
    espd_articles_59_60_subject(Subject).

subject_profile_is_well_formed(Subject) :-
    espd_articles_59_60_profile_for(Subject, Profile),
    espd_articles_59_60_input_problems(Profile, Problems),
    Problems == [].

subject_checklist_is_full(Subject) :-
    espd_articles_59_60_profile_for(Subject, Profile),
    espd_articles_59_60_checklist(Profile, [_FirstItem|_OtherItems]),
    findall(ChecklistRows, espd_checklist(Profile, ChecklistRows), Answers),
    Answers = [OnlyRows],
    length(OnlyRows, 12).

deciding_case_holds(Subject - ExpectedVerdict - ExpectedItem - ExpectedCitations) :-
    espd_articles_59_60_profile_for(Subject, Profile),
    findall(Verdict - Deciding - Citations, espd_verdict(Profile, Verdict, Deciding, Citations), Answers),
    Answers == [ExpectedVerdict - ExpectedItem - ExpectedCitations].

documents_case_holds(Subject - Stage - ExpectedResult - ExpectedBasis) :-
    espd_articles_59_60_profile_for(Subject, Profile),
    findall(Result - Basis, supporting_documents_position(Profile, Stage, Result, Basis, _), Answers),
    Answers == [ExpectedResult - ExpectedBasis].

means_case_holds(Subject - Purpose - Means - ExpectedResult - ExpectedBasis) :-
    espd_articles_59_60_profile_for(Subject, Profile),
    findall(Result - Basis, means_of_proof_status(Profile, Purpose, Means, Result, Basis, _), Answers),
    Answers == [ExpectedResult - ExpectedBasis].

test(every_registered_subject_resolves_to_its_expected_status) :-
    findall(Subject, espd_articles_59_60_subject(Subject), Subjects),
    Subjects = [_|_],
    maplist(subject_has_expected_status, Subjects).
test(every_expected_subject_is_registered) :-
    findall(Subject, expected_status(Subject, _), Subjects),
    maplist(subject_is_registered, Subjects).
test(every_fixture_profile_is_well_formed) :-
    findall(Subject, espd_articles_59_60_subject(Subject), Subjects),
    maplist(subject_profile_is_well_formed, Subjects).
test(every_fixture_has_a_full_checklist) :-
    findall(Subject, espd_articles_59_60_subject(Subject), Subjects),
    maplist(subject_checklist_is_full, Subjects).
test(the_deciding_item_and_citations_of_each_verdict) :-
    findall(Subject - Verdict - Item - Citations, (expected_deciding(Subject, Item, Citations), expected_status(Subject, Verdict)), Cases),
    Cases = [_|_],
    maplist(deciding_case_holds, Cases).
test(the_supporting_documents_position_of_each_documents_subject) :-
    findall(Subject - Stage - Result - Basis, expected_documents(Subject, Stage, Result, Basis), Cases),
    Cases = [_|_],
    maplist(documents_case_holds, Cases).
test(the_means_of_proof_status_of_each_means_subject) :-
    findall(Subject - Purpose - Means - Result - Basis, expected_means(Subject, Purpose, Means, Result, Basis), Cases),
    Cases = [_|_],
    maplist(means_case_holds, Cases).
test(all_items_applicable_and_contained_is_complete) :-
    espd_articles_59_60_assess(complete_espd_all_items_applicable, espd_articles_59_60_verdict(espd_complete, [])).
test(missing_electronic_form_is_incomplete) :-
    espd_articles_59_60_assess(incomplete_missing_electronic_form, espd_articles_59_60_verdict(espd_incomplete, [cite(eu_dir_2014_24_art_59_2)])).
test(article_65_rules_set_but_not_declared_is_incomplete) :-
    espd_articles_59_60_assess(incomplete_article_65_rules_not_declared, espd_articles_59_60_verdict(espd_incomplete, _)).
test(article_65_rules_not_set_is_complete) :-
    espd_articles_59_60_assess(complete_article_65_rules_not_set, espd_articles_59_60_verdict(espd_complete, [])).
test(missing_relied_on_entity_information_is_incomplete) :-
    espd_articles_59_60_assess(incomplete_missing_relied_on_entity_information, espd_articles_59_60_verdict(espd_incomplete, _)).
test(no_reliance_makes_the_missing_information_not_applicable) :-
    espd_articles_59_60_profile_for(complete_no_reliance_entity_information_missing, Profile),
    findall(Result - Basis, espd_item_status(Profile, relied_on_entity_information, Result, Basis, _), Answers),
    Answers == [not_applicable - [no_reliance_on_other_entities]].
test(a_later_single_key_is_asked_before_a_double_open_item) :-
    espd_articles_59_60_assess(unknown_article_65_both_absent_later_item_absent, espd_articles_59_60_verdict(indeterminate([espd_uses_standard_form]), [])).
test(a_double_open_item_alone_asks_its_applicability_key) :-
    espd_articles_59_60_assess(unknown_article_65_both_absent_only, espd_articles_59_60_verdict(indeterminate([article_65_rules_set]), [])).
test(a_complete_verdict_is_resolvable) :-
    espd_articles_59_60_profile_for(complete_espd_nothing_optional_applies, Profile),
    espd_articles_59_60_decision_resolvable(Profile),
    espd_articles_59_60_status(Profile, espd_complete).
test(the_status_table_is_the_two_final_verdicts) :-
    espd_articles_59_60_status_values(StatusValues),
    StatusValues == [espd_complete, espd_incomplete].
test(the_facade_verdict_matches_the_espd_verdict) :-
    espd_articles_59_60_profile_for(incomplete_missing_electronic_form, Profile),
    decide_espd_articles_59_60(Profile, espd_articles_59_60_verdict(Status, Citations)),
    espd_verdict(Profile, Status, electronic_form, Citations).
test(article_65_rules_not_set_makes_the_item_not_applicable) :-
    espd_articles_59_60_profile_for(complete_article_65_rules_not_set, Profile),
    findall(Result - Basis - Citations, espd_item_status(Profile, article_65_rules_declared, Result, Basis, Citations), Answers),
    Answers == [not_applicable - [article_65_rules_not_set] - [cite(eu_dir_2014_24_art_59_1), cite(eu_dir_2014_24_art_59_1_c), cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)]].
test(article_65_rules_set_makes_the_item_apply) :-
    espd_articles_59_60_profile_for(incomplete_article_65_rules_not_declared, Profile),
    findall(Result - Basis, espd_item_status(Profile, article_65_rules_declared, Result, Basis, _), Answers),
    Answers == [not_contained - [item_not_contained]].
test(no_free_database_makes_the_access_information_not_applicable) :-
    espd_articles_59_60_profile_for(complete_espd_nothing_optional_applies, Profile),
    findall(Result - Basis - Citations, espd_item_status(Profile, database_access_information, Result, Basis, Citations), Answers),
    Answers == [not_applicable - [documents_not_obtainable_from_free_national_database] - [cite(eu_dir_2014_24_art_59_1_subparas_2_to_5), cite(eu_dir_2014_24_art_59_5)]].
test(a_free_database_makes_the_access_information_apply) :-
    espd_articles_59_60_profile_for(complete_espd_all_items_applicable, Profile),
    findall(Result - Basis, espd_item_status(Profile, database_access_information, Result, Basis, _), Answers),
    Answers == [contained - [item_contained]].
test(an_espd_not_reused_needs_no_reuse_confirmation) :-
    espd_articles_59_60_profile_for(complete_espd_nothing_optional_applies, Profile),
    findall(Result - Basis - Citations, espd_item_status(Profile, reuse_confirmed, Result, Basis, Citations), Answers),
    Answers == [not_applicable - [espd_not_reused] - [cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)]].
test(a_reused_espd_needs_reuse_confirmation) :-
    espd_articles_59_60_profile_for(complete_espd_all_items_applicable, Profile),
    findall(Result - Basis, espd_item_status(Profile, reuse_confirmed, Result, Basis, _), Answers),
    Answers == [contained - [item_contained]].
test(the_checklist_names_the_missing_electronic_form_last) :-
    espd_articles_59_60_profile_for(incomplete_missing_electronic_form, Profile),
    espd_checklist(Profile, ChecklistRows),
    last(ChecklistRows, row(electronic_form, not_contained, [item_not_contained], [cite(eu_dir_2014_24_art_59_2)])).
test(the_checklist_starts_with_the_self_declaration) :-
    espd_articles_59_60_profile_for(complete_espd_all_items_applicable, Profile),
    espd_checklist(Profile, [row(updated_self_declaration, contained, [item_contained], [cite(eu_dir_2014_24_art_59_1)])|_]).
test(the_successful_tenderer_must_supply_documents_before_award) :-
    espd_articles_59_60_profile_for(pre_award_successful_tenderer, Profile),
    supporting_documents_position(Profile, before_award, shall_be_required, [pre_award_duty_for_successful_tenderer], [cite(eu_dir_2014_24_art_59_4), cite(eu_dir_2014_24_art_59_5)]).
test(an_unknown_stage_is_an_input_problem) :-
    espd_articles_59_60_profile_for(pre_award_successful_tenderer, Profile),
    supporting_documents_position(Profile, after_award, input_problems([wrong_type(stage)]), [], []).
test(an_accepted_other_document_carries_the_purpose_citations) :-
    espd_articles_59_60_profile_for(other_document_accepted, Profile),
    means_of_proof_status(Profile, economic_and_financial_standing, other_document_considered_appropriate, acceptable_proof, [other_document_accepted], [cite(eu_dir_2014_24_art_60_1), cite(eu_dir_2014_24_art_60_3), cite(eu_dir_2014_24_annex_12_part_1)]).
test(a_referral_has_no_basis_and_no_citations) :-
    espd_articles_59_60_profile_for(other_document_reason_unsure, Profile),
    means_of_proof_status(Profile, economic_and_financial_standing, other_document_considered_appropriate, needs_legal_review(_, _), [], []).
test(a_document_the_authority_does_not_consider_appropriate_is_not_a_means) :-
    findall(Result - Basis - Citations, means_of_proof_status([attribute(valid_reason_unable_to_provide_references, true), attribute(authority_considers_document_appropriate, false)], economic_and_financial_standing, other_document_considered_appropriate, Result, Basis, Citations), Answers),
    Answers == [not_a_means_under_article_60 - [document_not_considered_appropriate] - [cite(eu_dir_2014_24_art_60_1), cite(eu_dir_2014_24_art_60_3), cite(eu_dir_2014_24_annex_12_part_1)]].
test(a_declaration_on_oath_where_documents_cover_the_case_is_not_a_means) :-
    findall(Result - Basis, means_of_proof_status([attribute(country_documents_cover_case, true)], no_article_57_1_ground, declaration_on_oath, Result, Basis, _), Answers),
    Answers == [not_a_means_under_article_60 - [country_documents_cover_the_case]].
test(a_declaration_on_oath_not_before_a_competent_body_is_not_a_means) :-
    findall(Result - Basis, means_of_proof_status([attribute(country_documents_cover_case, false), attribute(declaration_made_before_competent_body, false)], no_article_57_1_ground, declaration_on_oath, Result, Basis, _), Answers),
    Answers == [not_a_means_under_article_60 - [declaration_not_made_before_competent_body]].
test(a_declaration_on_oath_before_a_competent_body_is_sufficient) :-
    findall(Result - Basis, means_of_proof_status([attribute(country_documents_cover_case, false), attribute(declaration_made_before_competent_body, true)], no_article_57_1_ground, declaration_on_oath, Result, Basis, _), Answers),
    Answers == [shall_be_accepted_as_sufficient - [declaration_replaces_documents]].
test(an_annex_xii_part_i_reference_is_a_listed_means) :-
    findall(Result - Basis - Citations, means_of_proof_status([], economic_and_financial_standing, annex_xii_part_i_reference, Result, Basis, Citations), Answers),
    Answers == [listed_means - [listed_in_annex_xii_part_i] - [cite(eu_dir_2014_24_art_60_1), cite(eu_dir_2014_24_art_60_3), cite(eu_dir_2014_24_annex_12_part_1)]].
test(an_annex_xii_part_ii_means_is_a_listed_means) :-
    findall(Result - Basis - Citations, means_of_proof_status([], technical_and_professional_ability, annex_xii_part_ii_means, Result, Basis, Citations), Answers),
    Answers == [listed_means - [listed_in_annex_xii_part_ii] - [cite(eu_dir_2014_24_art_60_1), cite(eu_dir_2014_24_art_60_4), cite(eu_dir_2014_24_annex_12_part_2)]].
test(a_means_listed_only_for_another_purpose_is_not_a_means) :-
    findall(Result - Basis, means_of_proof_status([], technical_and_professional_ability, extract_from_relevant_register, Result, Basis, _), Answers),
    Answers == [not_a_means_under_article_60 - [means_not_listed_for_purpose]].
test(an_uncovered_purpose_has_no_rule_for_means_of_proof) :-
    findall(Result - Basis - Citations, means_of_proof_status([], no_other_article_57_4_ground, declaration_on_oath, Result, Basis, Citations), Answers),
    Answers == [no_rule_in_article_60 - [purpose_not_covered_by_article_60] - [cite(eu_dir_2014_24_art_60_1)]].
test(an_annex_xii_part_ii_means_may_be_required) :-
    findall(Result - Basis - Citations, requested_means_permission(technical_and_professional_ability, annex_xii_part_ii_means, Result, Basis, Citations), Answers),
    Answers == [may_require - [means_referred_to_in_article_60] - [cite(eu_dir_2014_24_art_60_1), cite(eu_dir_2014_24_art_60_4), cite(eu_dir_2014_24_annex_12_part_2)]].
test(other_evidence_shall_not_be_required) :-
    requested_means_permission(economic_and_financial_standing, other_means, shall_not_require, [means_outside_articles_60_and_62], _).
test(an_article_62_certificate_has_no_rule_here) :-
    requested_means_permission(technical_and_professional_ability, article_62_certificate, no_rule_in_article_60, [means_under_article_62], _).
test(a_means_named_for_another_purpose_shall_not_be_required) :-
    findall(Result - Basis, requested_means_permission(no_article_57_2_or_57_4_b_ground, extract_from_relevant_register, Result, Basis, _), Answers),
    Answers == [shall_not_require - [means_not_listed_for_purpose]].
test(an_uncovered_purpose_has_no_rule_for_permission) :-
    findall(Result - Basis - Citations, requested_means_permission(suitability_to_pursue_professional_activity, extract_from_relevant_register, Result, Basis, Citations), Answers),
    Answers == [no_rule_in_article_60 - [purpose_not_covered_by_article_60] - [cite(eu_dir_2014_24_art_60_1)]].
test(the_basis_atoms_are_callable_through_the_facade) :-
    article_65_rules_not_set,
    documents_not_obtainable_from_free_national_database,
    espd_not_reused,
    purpose_not_covered_by_article_60,
    listed_in_annex_xii_part_i,
    listed_in_annex_xii_part_ii,
    means_not_listed_for_purpose,
    country_documents_cover_the_case,
    declaration_not_made_before_competent_body,
    document_not_considered_appropriate.
test(a_duplicate_key_is_named_once) :-
    espd_articles_59_60_input_problems([attribute(espd_uses_standard_form, maybe), attribute(espd_uses_standard_form, true)], [duplicate_key(espd_uses_standard_form)]).
test(a_profile_with_problems_gets_input_problems_as_its_verdict) :-
    espd_articles_59_60_status([attribute(espd_in_electronic_form, yes)], input_problems([wrong_type(espd_in_electronic_form)])).
test(a_non_list_profile_has_a_checklist_of_problems) :-
    espd_checklist(not_a_profile, input_problems([wrong_type(profile)])).

test(all_items_applicable_is_not_incomplete, fail) :-
    espd_articles_59_60_assess(complete_espd_all_items_applicable, espd_articles_59_60_verdict(espd_incomplete, _)).
test(missing_electronic_form_is_not_complete, fail) :-
    espd_articles_59_60_assess(incomplete_missing_electronic_form, espd_articles_59_60_verdict(espd_complete, _)).
test(article_65_rules_not_set_is_not_incomplete, fail) :-
    espd_articles_59_60_assess(complete_article_65_rules_not_set, espd_articles_59_60_verdict(espd_incomplete, _)).
test(no_reliance_is_not_incomplete, fail) :-
    espd_articles_59_60_assess(complete_no_reliance_entity_information_missing, espd_articles_59_60_verdict(espd_incomplete, _)).
test(an_unknown_verdict_is_not_resolvable, fail) :-
    espd_articles_59_60_profile_for(unknown_article_65_both_absent_only, Profile),
    espd_articles_59_60_decision_resolvable(Profile).
test(a_call_off_is_not_a_pre_award_duty, fail) :-
    espd_articles_59_60_profile_for(pre_award_framework_call_off, Profile),
    supporting_documents_position(Profile, before_award, shall_be_required, _, _).
test(possessed_documents_are_not_required, fail) :-
    espd_articles_59_60_profile_for(documents_already_possessed, Profile),
    supporting_documents_position(Profile, before_award, shall_be_required, _, _).
test(a_foreign_register_extract_is_not_sufficient, fail) :-
    espd_articles_59_60_profile_for(register_extract_foreign_country, Profile),
    means_of_proof_status(Profile, no_article_57_1_ground, extract_from_relevant_register, shall_be_accepted_as_sufficient, _, _).
test(an_unsure_reason_is_not_acceptable_proof, fail) :-
    espd_articles_59_60_profile_for(other_document_reason_unsure, Profile),
    means_of_proof_status(Profile, economic_and_financial_standing, other_document_considered_appropriate, acceptable_proof, _, _).
test(other_evidence_may_not_be_required, fail) :-
    requested_means_permission(economic_and_financial_standing, other_means, may_require, _, _).

cp_test_names([every_registered_subject_resolves_to_its_expected_status, every_expected_subject_is_registered, every_fixture_profile_is_well_formed, every_fixture_has_a_full_checklist, the_deciding_item_and_citations_of_each_verdict, the_supporting_documents_position_of_each_documents_subject, the_means_of_proof_status_of_each_means_subject, all_items_applicable_and_contained_is_complete, missing_electronic_form_is_incomplete, article_65_rules_set_but_not_declared_is_incomplete, article_65_rules_not_set_is_complete, missing_relied_on_entity_information_is_incomplete, no_reliance_makes_the_missing_information_not_applicable, a_later_single_key_is_asked_before_a_double_open_item, a_double_open_item_alone_asks_its_applicability_key, a_complete_verdict_is_resolvable, the_status_table_is_the_two_final_verdicts, the_facade_verdict_matches_the_espd_verdict, article_65_rules_not_set_makes_the_item_not_applicable, article_65_rules_set_makes_the_item_apply, no_free_database_makes_the_access_information_not_applicable, a_free_database_makes_the_access_information_apply, an_espd_not_reused_needs_no_reuse_confirmation, a_reused_espd_needs_reuse_confirmation, the_checklist_names_the_missing_electronic_form_last, the_checklist_starts_with_the_self_declaration, the_successful_tenderer_must_supply_documents_before_award, an_unknown_stage_is_an_input_problem, an_accepted_other_document_carries_the_purpose_citations, a_referral_has_no_basis_and_no_citations, a_document_the_authority_does_not_consider_appropriate_is_not_a_means, a_declaration_on_oath_where_documents_cover_the_case_is_not_a_means, a_declaration_on_oath_not_before_a_competent_body_is_not_a_means, a_declaration_on_oath_before_a_competent_body_is_sufficient, an_annex_xii_part_i_reference_is_a_listed_means, an_annex_xii_part_ii_means_is_a_listed_means, a_means_listed_only_for_another_purpose_is_not_a_means, an_uncovered_purpose_has_no_rule_for_means_of_proof, an_annex_xii_part_ii_means_may_be_required, other_evidence_shall_not_be_required, an_article_62_certificate_has_no_rule_here, a_means_named_for_another_purpose_shall_not_be_required, an_uncovered_purpose_has_no_rule_for_permission, the_basis_atoms_are_callable_through_the_facade, a_duplicate_key_is_named_once, a_profile_with_problems_gets_input_problems_as_its_verdict, a_non_list_profile_has_a_checklist_of_problems]).
cp_test_fail_names([all_items_applicable_is_not_incomplete, missing_electronic_form_is_not_complete, article_65_rules_not_set_is_not_incomplete, no_reliance_is_not_incomplete, an_unknown_verdict_is_not_resolvable, a_call_off_is_not_a_pre_award_duty, possessed_documents_are_not_required, a_foreign_register_extract_is_not_sufficient, an_unsure_reason_is_not_acceptable_proof, other_evidence_may_not_be_required]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
