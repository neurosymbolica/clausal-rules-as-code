% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_simplified_testing_continuity_and_report_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_kernel, [dora_rts_simplified_testing_continuity_and_report_input_problems/2]).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_citations, [citation/2, implements/1]).

test(the_required_term_carries_its_duties) :-
    Result = required([ict_security_testing_plan, review_and_testing_of_security_measures]),
    Result = required(Duties),
    Duties == [ict_security_testing_plan, review_and_testing_of_security_measures].
test(the_outstanding_term_carries_its_duties) :-
    Result = outstanding([report_overall_conclusions]),
    Result = outstanding(Duties),
    Duties == [report_overall_conclusions].
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([financial_entity_is_article_16_1_entity]),
    Result = indeterminate([MissingKey]),
    MissingKey == financial_entity_is_article_16_1_entity.
test(the_referral_term_carries_reason_and_context) :-
    Result = needs_legal_review(open_textured(ict_security_testing_plan_established_and_implemented, cite(eu_reg_2024_1774_art_36_1)), [inputs_relied_on([financial_entity_is_article_16_1_entity - true, ict_security_testing_plan_established_and_implemented - unsure])]),
    Result = needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]),
    Key == ict_security_testing_plan_established_and_implemented,
    Citation == cite(eu_reg_2024_1774_art_36_1),
    Pairs == [financial_entity_is_article_16_1_entity - true, ict_security_testing_plan_established_and_implemented - unsure].
test(the_input_problems_term_carries_its_problems) :-
    Result = input_problems([wrong_type(profile)]),
    Result = input_problems(Problems),
    Problems == [wrong_type(profile)].
test(complete_and_incomplete_are_distinct) :-
    dif(complete, incomplete).
test(complete_and_not_article_16_1_entity_are_distinct) :-
    dif(complete, not_article_16_1_entity).
test(incomplete_and_not_article_16_1_entity_are_distinct) :-
    dif(incomplete, not_article_16_1_entity).
test(none_outstanding_and_not_article_16_1_entity_are_distinct) :-
    dif(none_outstanding, not_article_16_1_entity).
test(the_judgement_value_unsure_is_neither_boolean) :-
    dif(unsure, true),
    dif(unsure, false).
test(the_gate_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_16_1, _Record).
test(the_report_content_citation_is_recorded) :-
    citation(eu_reg_2024_1774_art_41_2, _Record).
test(the_marker_succeeds_for_a_recorded_key) :-
    implements(eu_reg_2024_1774_art_39_2).
test(the_fourteen_fixed_citations_are_recorded) :-
    Keys = [eu_reg_2022_2554_art_16_1, eu_reg_2024_1774_art_36_1, eu_reg_2024_1774_art_36_2, eu_reg_2024_1774_art_36_3, eu_reg_2024_1774_art_37, eu_reg_2024_1774_art_38_1, eu_reg_2024_1774_art_38_2, eu_reg_2024_1774_art_39_1, eu_reg_2024_1774_art_39_2, eu_reg_2024_1774_art_40_1, eu_reg_2024_1774_art_40_2, eu_reg_2024_1774_art_40_3, eu_reg_2024_1774_art_41_1, eu_reg_2024_1774_art_41_2],
    maplist(implements, Keys).
test(an_empty_profile_has_no_problem) :-
    findall(Problems, dora_rts_simplified_testing_continuity_and_report_input_problems([], Problems), All),
    All == [[]].
test(a_well_typed_profile_has_no_problem) :-
    dora_rts_simplified_testing_continuity_and_report_input_problems([attribute(financial_entity_is_article_16_1_entity, true), attribute(authority_requested_framework_review_report, false), attribute(ict_security_testing_plan_established_and_implemented, unsure)], Problems),
    Problems == [].
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    dora_rts_simplified_testing_continuity_and_report_input_problems(profile, Problems),
    Problems == [wrong_type(profile)].
test(an_unsure_gate_is_wrong_type) :-
    dora_rts_simplified_testing_continuity_and_report_input_problems([attribute(financial_entity_is_article_16_1_entity, unsure)], Problems),
    Problems == [wrong_type(financial_entity_is_article_16_1_entity)].
test(a_repeated_key_is_duplicate_key_only) :-
    dora_rts_simplified_testing_continuity_and_report_input_problems([attribute(authority_requested_framework_review_report, true), attribute(authority_requested_framework_review_report, maybe)], Problems),
    Problems == [duplicate_key(authority_requested_framework_review_report)].
test(a_key_outside_the_contract_is_unknown_key) :-
    dora_rts_simplified_testing_continuity_and_report_input_problems([attribute(financial_entity_is_microenterprise, true)], Problems),
    Problems == [unknown_key(financial_entity_is_microenterprise)].

test(the_marker_fails_for_an_unrecorded_key, fail) :-
    implements(eu_reg_2024_1774_art_42).

cp_test_names([the_required_term_carries_its_duties, the_outstanding_term_carries_its_duties, the_indeterminate_term_names_one_key, the_referral_term_carries_reason_and_context, the_input_problems_term_carries_its_problems, complete_and_incomplete_are_distinct, complete_and_not_article_16_1_entity_are_distinct, incomplete_and_not_article_16_1_entity_are_distinct, none_outstanding_and_not_article_16_1_entity_are_distinct, the_judgement_value_unsure_is_neither_boolean, the_gate_citation_is_recorded, the_report_content_citation_is_recorded, the_marker_succeeds_for_a_recorded_key, the_fourteen_fixed_citations_are_recorded, an_empty_profile_has_no_problem, a_well_typed_profile_has_no_problem, a_term_that_is_not_a_list_is_wrong_type_profile, an_unsure_gate_is_wrong_type, a_repeated_key_is_duplicate_key_only, a_key_outside_the_contract_is_unknown_key]).
cp_test_fail_names([the_marker_fails_for_an_unrecorded_key]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
