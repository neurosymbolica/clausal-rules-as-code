% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_review_report_format_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_review_report_format_kernel, [dora_rts_review_report_format_input_problems/2]).
:- use_module(m__eu_dora_rts_review_report_format_citations, [citation/2, implements/1]).

test(the_format_paragraph_citation_is_recorded) :-
    citation(eu_reg_2024_1774_art_27_1, Record),
    Record = [label - _, ref - _, verbatim - _].
test(the_content_paragraph_citation_is_recorded) :-
    citation(eu_reg_2024_1774_art_27_2, _Record).
test(the_gate_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_16_1, _Record).
test(a_point_citation_is_recorded) :-
    citation(eu_reg_2024_1774_art_27_2_l_iv, _Record).
test(implements_succeeds_for_a_recorded_key) :-
    implements(eu_reg_2024_1774_art_27_2_h_vi).
test(implements_succeeds_for_a_recorded_only_key) :-
    implements(eu_reg_2022_2554_art_6_5).
test(the_completeness_atoms_are_distinct) :-
    dif(complete, incomplete),
    dif(complete, simplified_framework_entity),
    dif(complete, framework_review_report_not_requested),
    dif(incomplete, simplified_framework_entity),
    dif(incomplete, framework_review_report_not_requested),
    dif(simplified_framework_entity, framework_review_report_not_requested).
test(the_outstanding_atom_is_distinct) :-
    dif(none_outstanding, complete),
    dif(none_outstanding, simplified_framework_entity),
    dif(none_outstanding, framework_review_report_not_requested).
test(the_judgement_value_is_distinct_from_the_booleans) :-
    dif(unsure, true),
    dif(unsure, false).
test(the_required_term_carries_its_duties) :-
    Result = required([report_in_searchable_electronic_format, report_uses_external_sources]),
    Result = required(Duties),
    Duties == [report_in_searchable_electronic_format, report_uses_external_sources].
test(the_outstanding_term_carries_its_duties) :-
    Result = outstanding([report_states_conclusions]),
    Result = outstanding(Duties),
    Duties == [report_states_conclusions].
test(the_indeterminate_term_carries_one_key) :-
    Result = indeterminate([authority_requested_framework_review_report]),
    Result = indeterminate([MissingKey]),
    MissingKey == authority_requested_framework_review_report.
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(review_report_describes_context, cite(eu_reg_2024_1774_art_27_2_a_ii)), [inputs_relied_on([review_report_describes_context - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == review_report_describes_context,
    CitationKey == eu_reg_2024_1774_art_27_2_a_ii,
    Pairs == [review_report_describes_context - unsure].
test(the_cited_referral_key_is_recorded) :-
    Result = needs_legal_review(open_textured(review_report_describes_context, cite(eu_reg_2024_1774_art_27_2_a_ii)), [inputs_relied_on([])]),
    Result = needs_legal_review(open_textured(_, cite(CitationKey)), _),
    citation(CitationKey, _Record).
test(an_empty_profile_has_no_problem) :-
    findall(Problems, dora_rts_review_report_format_input_problems([], Problems), Solutions),
    Solutions == [[]].
test(a_well_formed_profile_has_no_problem) :-
    findall(Problems, dora_rts_review_report_format_input_problems([attribute(financial_entity_is_article_16_1_entity, false), attribute(authority_requested_framework_review_report, true), attribute(review_report_describes_context, unsure)], Problems), Solutions),
    Solutions == [[]].
test(a_term_that_is_not_a_list_is_a_wrong_profile) :-
    findall(Problems, dora_rts_review_report_format_input_problems(profile_term, Problems), Solutions),
    Solutions == [[wrong_type(profile)]].
test(an_unbound_profile_is_a_wrong_profile) :-
    findall(Problems, dora_rts_review_report_format_input_problems(_, Problems), Solutions),
    Solutions == [[wrong_type(profile)]].
test(a_list_with_a_foreign_element_is_a_wrong_profile) :-
    findall(Problems, dora_rts_review_report_format_input_problems([attribute(financial_entity_is_microenterprise, true), pair(colour, blue)], Problems), Solutions),
    Solutions == [[wrong_type(profile)]].
test(unsure_is_a_wrong_type_for_a_fact_key) :-
    findall(Problems, dora_rts_review_report_format_input_problems([attribute(financial_entity_is_microenterprise, unsure)], Problems), Solutions),
    Solutions == [[wrong_type(financial_entity_is_microenterprise)]].
test(a_repeated_contract_key_is_a_duplicate_only) :-
    findall(Problems, dora_rts_review_report_format_input_problems([attribute(financial_entity_is_article_16_1_entity, true), attribute(financial_entity_is_article_16_1_entity, unsure)], Problems), Solutions),
    Solutions == [[duplicate_key(financial_entity_is_article_16_1_entity)]].
test(a_key_outside_the_contract_is_unknown) :-
    findall(Problems, dora_rts_review_report_format_input_problems([attribute(colour, blue), attribute(colour, red)], Problems), Solutions),
    Solutions == [[unknown_key(colour)]].
test(contract_problems_come_before_unknown_keys) :-
    findall(Problems, dora_rts_review_report_format_input_problems([attribute(colour, blue), attribute(review_report_uses_external_sources, maybe), attribute(financial_entity_is_microenterprise, unsure)], Problems), Solutions),
    Solutions == [[wrong_type(financial_entity_is_microenterprise), wrong_type(review_report_uses_external_sources), unknown_key(colour)]].
test(an_unbound_value_of_a_contract_key_is_a_wrong_type) :-
    findall(Problems, dora_rts_review_report_format_input_problems([attribute(review_report_states_conclusions, _)], Problems), Solutions),
    Solutions = [[wrong_type(review_report_states_conclusions)]].
test(an_unbound_key_is_unknown_as_given) :-
    dora_rts_review_report_format_input_problems([attribute(UnboundKey, true)], Problems),
    Problems = [unknown_key(ReportedKey)],
    ReportedKey == UnboundKey.

test(implements_fails_for_the_placeholder_key, fail) :-
    implements(eu_todo_primary_source).
test(the_placeholder_citation_is_gone, fail) :-
    citation(eu_todo_primary_source, _Record).
test(unsure_is_not_a_wrong_type_for_a_fact_key_when_true, fail) :-
    dora_rts_review_report_format_input_problems([attribute(financial_entity_is_microenterprise, true)], [wrong_type(financial_entity_is_microenterprise)]).

cp_test_names([the_format_paragraph_citation_is_recorded, the_content_paragraph_citation_is_recorded, the_gate_citation_is_recorded, a_point_citation_is_recorded, implements_succeeds_for_a_recorded_key, implements_succeeds_for_a_recorded_only_key, the_completeness_atoms_are_distinct, the_outstanding_atom_is_distinct, the_judgement_value_is_distinct_from_the_booleans, the_required_term_carries_its_duties, the_outstanding_term_carries_its_duties, the_indeterminate_term_carries_one_key, the_referral_term_destructures, the_cited_referral_key_is_recorded, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_a_list_is_a_wrong_profile, an_unbound_profile_is_a_wrong_profile, a_list_with_a_foreign_element_is_a_wrong_profile, unsure_is_a_wrong_type_for_a_fact_key, a_repeated_contract_key_is_a_duplicate_only, a_key_outside_the_contract_is_unknown, contract_problems_come_before_unknown_keys, an_unbound_value_of_a_contract_key_is_a_wrong_type, an_unbound_key_is_unknown_as_given]).
cp_test_fail_names([implements_fails_for_the_placeholder_key, the_placeholder_citation_is_gone, unsure_is_not_a_wrong_type_for_a_fact_key_when_true]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
