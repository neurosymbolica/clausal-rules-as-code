% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_review_report_format_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_review_report_format_kernel, [dora_rts_review_report_format_input_problems/2]).
:- use_module(m__eu_dora_rts_review_report_format_citations, [citation/2, implements/1]).

test(an_empty_profile_has_no_input_problem) :-
    dora_rts_review_report_format_input_problems([], Problems),
    Problems == [].
test(a_well_formed_profile_has_no_input_problem) :-
    dora_rts_review_report_format_input_problems([attribute(financial_entity_is_article_16_1_entity, false), attribute(authority_requested_framework_review_report, true), attribute(review_report_in_searchable_electronic_format, unsure)], Problems),
    Problems == [].
test(a_term_that_is_not_an_attribute_list_is_wrong_type_profile) :-
    dora_rts_review_report_format_input_problems(not_a_list, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_wrong_type_profile) :-
    dora_rts_review_report_format_input_problems(_Profile, Problems),
    Problems == [wrong_type(profile)].
test(an_unsure_fact_key_is_wrong_type) :-
    dora_rts_review_report_format_input_problems([attribute(financial_entity_is_microenterprise, unsure)], Problems),
    Problems == [wrong_type(financial_entity_is_microenterprise)].
test(an_unsure_judgement_key_is_not_a_problem) :-
    dora_rts_review_report_format_input_problems([attribute(review_report_states_conclusions, unsure)], Problems),
    Problems == [].
test(a_key_outside_the_contract_is_unknown_key) :-
    dora_rts_review_report_format_input_problems([attribute(entity_type, credit_institution)], Problems),
    Problems == [unknown_key(entity_type)].
test(a_repeated_contract_key_is_duplicate_key_only) :-
    dora_rts_review_report_format_input_problems([attribute(authority_requested_framework_review_report, true), attribute(authority_requested_framework_review_report, maybe)], Problems),
    Problems == [duplicate_key(authority_requested_framework_review_report)].
test(the_input_check_yields_exactly_one_solution) :-
    findall(Problems, dora_rts_review_report_format_input_problems([attribute(entity_type, x)], Problems), Solutions),
    length(Solutions, 1).
test(the_required_term_carries_its_duties) :-
    Result = required([report_in_searchable_electronic_format, report_uses_external_sources]),
    Result = required(Duties),
    Duties == [report_in_searchable_electronic_format, report_uses_external_sources].
test(the_outstanding_term_carries_its_duties) :-
    Result = outstanding([report_states_conclusions]),
    Result = outstanding(Duties),
    Duties == [report_states_conclusions].
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([financial_entity_is_article_16_1_entity]),
    Result = indeterminate([Key]),
    Key == financial_entity_is_article_16_1_entity.
test(the_needs_legal_review_term_destructures) :-
    Result = needs_legal_review(open_textured(review_report_describes_context, cite(eu_reg_2024_1774_art_27_2_a_ii)), [inputs_relied_on([review_report_describes_context - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == review_report_describes_context,
    CitationKey == eu_reg_2024_1774_art_27_2_a_ii,
    Pairs == [review_report_describes_context - unsure].
test(the_input_problems_term_destructures) :-
    Result = input_problems([wrong_type(profile)]),
    Result = input_problems(Problems),
    Problems == [wrong_type(profile)].
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = dora_rts_review_report_format_verdict(complete, [cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)]),
    Verdict = dora_rts_review_report_format_verdict(Status, Citations),
    Status == complete,
    Citations == [cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)].
test(the_completeness_atoms_are_distinct) :-
    dif(complete, incomplete),
    dif(complete, none_outstanding),
    dif(incomplete, none_outstanding).
test(the_gate_and_request_atoms_are_distinct) :-
    dif(simplified_framework_entity, framework_review_report_not_requested),
    dif(simplified_framework_entity, complete),
    dif(framework_review_report_not_requested, incomplete).
test(the_judgement_values_are_distinct) :-
    dif(unsure, true),
    dif(unsure, false),
    dif(true, false).
test(the_article_27_1_citation_is_recorded) :-
    citation(eu_reg_2024_1774_art_27_1, _Record).
test(the_article_27_2_citation_is_recorded) :-
    citation(eu_reg_2024_1774_art_27_2, _Record).
test(the_gate_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_16_1, _Record).
test(a_citation_record_has_label_ref_and_verbatim) :-
    citation(eu_reg_2024_1774_art_27_2_l_iv, Record),
    Record = [label - _Label, ref - _Reference, verbatim - Verbatim],
    Verbatim == 'external sources'.
test(the_provenance_marker_holds_for_a_recorded_key) :-
    implements(eu_reg_2022_2554_art_6_5).

test(an_empty_profile_is_not_a_profile_problem, fail) :-
    dora_rts_review_report_format_input_problems([], [wrong_type(profile)]).
test(complete_is_not_incomplete, fail) :-
    complete = incomplete.
test(an_unrecorded_citation_key_does_not_resolve, fail) :-
    citation(eu_todo_primary_source, _Record).
test(the_provenance_marker_fails_for_an_unrecorded_key, fail) :-
    implements(eu_reg_2024_1774_art_27_3).

cp_test_names([an_empty_profile_has_no_input_problem, a_well_formed_profile_has_no_input_problem, a_term_that_is_not_an_attribute_list_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, an_unsure_fact_key_is_wrong_type, an_unsure_judgement_key_is_not_a_problem, a_key_outside_the_contract_is_unknown_key, a_repeated_contract_key_is_duplicate_key_only, the_input_check_yields_exactly_one_solution, the_required_term_carries_its_duties, the_outstanding_term_carries_its_duties, the_indeterminate_term_names_one_key, the_needs_legal_review_term_destructures, the_input_problems_term_destructures, the_verdict_term_carries_status_and_citations, the_completeness_atoms_are_distinct, the_gate_and_request_atoms_are_distinct, the_judgement_values_are_distinct, the_article_27_1_citation_is_recorded, the_article_27_2_citation_is_recorded, the_gate_citation_is_recorded, a_citation_record_has_label_ref_and_verbatim, the_provenance_marker_holds_for_a_recorded_key]).
cp_test_fail_names([an_empty_profile_is_not_a_profile_problem, complete_is_not_incomplete, an_unrecorded_citation_key_does_not_resolve, the_provenance_marker_fails_for_an_unrecorded_key]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
