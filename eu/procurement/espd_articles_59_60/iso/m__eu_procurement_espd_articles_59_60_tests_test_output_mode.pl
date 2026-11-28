% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_espd_articles_59_60_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_procurement_espd_articles_59_60_espd_articles_59_60, [decide_espd_articles_59_60/2, espd_articles_59_60_status/2, espd_item_status/5, espd_verdict/4, espd_checklist/2, supporting_documents_position/5, means_of_proof_status/6, requested_means_permission/5]).
:- use_module(m__eu_procurement_espd_articles_59_60_fixtures, [espd_articles_59_60_profile_for/2]).

test(complete_profile_yields_exactly_one_status) :-
    espd_articles_59_60_profile_for(complete_espd_all_items_applicable, Profile),
    findall(Status, espd_articles_59_60_status(Profile, Status), Statuses),
    Statuses == [espd_complete].
test(incomplete_verdict_carries_a_citation) :-
    espd_articles_59_60_profile_for(incomplete_missing_relied_on_entity_information, Profile),
    findall(Verdict, decide_espd_articles_59_60(Profile, Verdict), Verdicts),
    Verdicts == [espd_articles_59_60_verdict(espd_incomplete, [cite(eu_dir_2014_24_art_59_1), cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)])].
test(complete_verdict_carries_no_citation) :-
    espd_articles_59_60_profile_for(complete_espd_nothing_optional_applies, Profile),
    findall(Verdict - Deciding - Citations, espd_verdict(Profile, Verdict, Deciding, Citations), Answers),
    Answers == [espd_complete - no_item - []].
test(empty_profile_asks_for_the_first_key) :-
    findall(Verdict - Deciding - Citations, espd_verdict([], Verdict, Deciding, Citations), Answers),
    Answers == [indeterminate([espd_is_updated_self_declaration]) - updated_self_declaration - []].
test(later_single_key_is_asked_before_double_open_item) :-
    espd_articles_59_60_profile_for(unknown_article_65_both_absent_later_item_absent, Profile),
    findall(Verdict - Deciding, espd_verdict(Profile, Verdict, Deciding, _), Answers),
    Answers == [indeterminate([espd_uses_standard_form]) - standard_form].
test(checklist_rows_in_item_order) :-
    espd_articles_59_60_profile_for(complete_espd_nothing_optional_applies, Profile),
    findall(Rows, espd_checklist(Profile, Rows), [Rows]),
    findall(ItemName - Result, member(row(ItemName, Result, _, _), Rows), Pairs),
    Pairs == [updated_self_declaration - contained, no_article_57_situation_declared - contained, selection_criteria_declared - contained, article_65_rules_declared - not_applicable, relied_on_entity_information - not_applicable, information_required_by_authority - contained, issuing_authority_identified - contained, availability_statement - contained, database_access_information - not_applicable, reuse_confirmed - not_applicable, standard_form - contained, electronic_form - contained].
test(checklist_lapse_bases) :-
    espd_articles_59_60_profile_for(complete_espd_nothing_optional_applies, Profile),
    espd_checklist(Profile, Rows),
    member(row(database_access_information, not_applicable, DatabaseBasis, DatabaseCitations), Rows),
    DatabaseBasis == [documents_not_obtainable_from_free_national_database],
    DatabaseCitations == [cite(eu_dir_2014_24_art_59_1_subparas_2_to_5), cite(eu_dir_2014_24_art_59_5)],
    member(row(reuse_confirmed, not_applicable, [espd_not_reused], _), Rows),
    member(row(relied_on_entity_information, not_applicable, [no_reliance_on_other_entities], _), Rows).
test(item_status_reads_out_one_answer) :-
    espd_articles_59_60_profile_for(complete_espd_all_items_applicable, Profile),
    findall(Result - Basis - Citations, espd_item_status(Profile, database_access_information, Result, Basis, Citations), Answers),
    Answers == [contained - [item_contained] - [cite(eu_dir_2014_24_art_59_1_subparas_2_to_5), cite(eu_dir_2014_24_art_59_5)]].
test(item_status_asks_the_applicability_key_first) :-
    findall(Result - Basis - Citations, espd_item_status([attribute(reused_espd_information_confirmed_correct, true)], reuse_confirmed, Result, Basis, Citations), Answers),
    Answers == [indeterminate([espd_reused_from_previous_procedure]) - [] - []].
test(supporting_documents_read_out) :-
    espd_articles_59_60_profile_for(pre_award_framework_call_off, Profile),
    findall(Result - Basis, supporting_documents_position(Profile, before_award, Result, Basis, _), Answers),
    Answers == [may_be_requested - [framework_call_off_exception]].
test(missing_tenderer_fact_is_asked) :-
    espd_articles_59_60_profile_for(pre_award_tenderer_unknown, Profile),
    findall(Result - Basis - Citations, supporting_documents_position(Profile, before_award, Result, Basis, Citations), Answers),
    Answers == [indeterminate([operator_is_the_successful_tenderer]) - [] - []].
test(referral_reads_out_its_pairs) :-
    espd_articles_59_60_profile_for(other_document_reason_unsure, Profile),
    findall(Result - Basis - Citations, means_of_proof_status(Profile, economic_and_financial_standing, other_document_considered_appropriate, Result, Basis, Citations), Answers),
    Answers == [needs_legal_review(open_textured(valid_reason_unable_to_provide_references, cite(eu_dir_2014_24_art_60_3)), [inputs_relied_on([valid_reason_unable_to_provide_references - unsure, authority_considers_document_appropriate - true])]) - [] - []].
test(second_judgement_unsure_is_referred) :-
    findall(Result, means_of_proof_status([attribute(valid_reason_unable_to_provide_references, true), attribute(authority_considers_document_appropriate, unsure)], economic_and_financial_standing, other_document_considered_appropriate, Result, _, _), Results),
    Results == [needs_legal_review(open_textured(authority_considers_document_appropriate, cite(eu_dir_2014_24_art_60_3)), [inputs_relied_on([valid_reason_unable_to_provide_references - true, authority_considers_document_appropriate - unsure])])].
test(listed_means_read_out) :-
    findall(Result - Basis - Citations, means_of_proof_status([], economic_and_financial_standing, annex_xii_part_i_reference, Result, Basis, Citations), Answers),
    Answers == [listed_means - [listed_in_annex_xii_part_i] - [cite(eu_dir_2014_24_art_60_1), cite(eu_dir_2014_24_art_60_3), cite(eu_dir_2014_24_annex_12_part_1)]].
test(article_62_certificate_read_out) :-
    findall(Result - Basis, means_of_proof_status([], technical_and_professional_ability, article_62_certificate, Result, Basis, _), Answers),
    Answers == [no_rule_in_article_60 - [means_under_article_62]].
test(permission_read_out) :-
    findall(Result - Basis, requested_means_permission(no_article_57_2_or_57_4_b_ground, extract_from_relevant_register, Result, Basis, _), Answers),
    Answers == [shall_not_require - [means_not_listed_for_purpose]].

cp_test_names([complete_profile_yields_exactly_one_status, incomplete_verdict_carries_a_citation, complete_verdict_carries_no_citation, empty_profile_asks_for_the_first_key, later_single_key_is_asked_before_double_open_item, checklist_rows_in_item_order, checklist_lapse_bases, item_status_reads_out_one_answer, item_status_asks_the_applicability_key_first, supporting_documents_read_out, missing_tenderer_fact_is_asked, referral_reads_out_its_pairs, second_judgement_unsure_is_referred, listed_means_read_out, article_62_certificate_read_out, permission_read_out]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
