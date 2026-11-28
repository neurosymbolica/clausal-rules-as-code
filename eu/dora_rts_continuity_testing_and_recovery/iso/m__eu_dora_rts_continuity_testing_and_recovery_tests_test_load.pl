% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_testing_and_recovery_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_continuity_testing_and_recovery_kernel, [dora_rts_continuity_testing_and_recovery_input_problems/2]).
:- use_module(m__eu_dora_rts_continuity_testing_and_recovery_citations, [citation/2, implements/1]).

test(the_complete_verdict_atoms_are_distinct) :-
    dif(complete, incomplete),
    dif(complete, simplified_framework_entity),
    dif(incomplete, simplified_framework_entity).
test(the_outstanding_verdict_atoms_are_distinct) :-
    dif(none_outstanding, simplified_framework_entity),
    dif(none_outstanding, complete).
test(the_problem_constructors_are_distinct) :-
    dif(duplicate_key(dora_entity_type), wrong_type(dora_entity_type)),
    dif(wrong_type(dora_entity_type), unknown_key(dora_entity_type)).
test(the_required_term_carries_its_duties) :-
    Result = required([testing_informed_by_business_impact_analysis_and_ict_risk_assessment, assessment_of_continuity_of_critical_or_important_functions]),
    Result = required(Duties),
    Duties == [testing_informed_by_business_impact_analysis_and_ict_risk_assessment, assessment_of_continuity_of_critical_or_important_functions].
test(the_outstanding_term_carries_its_duties) :-
    Result = outstanding([listed_disruption_scenarios]),
    Result = outstanding(Duties),
    Duties == [listed_disruption_scenarios].
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([financial_entity_is_article_16_1_entity]),
    Result = indeterminate([MissingKey]),
    MissingKey == financial_entity_is_article_16_1_entity.
test(the_referral_term_carries_reason_and_context) :-
    Result = needs_legal_review(open_textured(continuity_test_results_documented, cite(eu_reg_2024_1774_art_25_5)), [inputs_relied_on([financial_entity_is_article_16_1_entity - false, continuity_test_results_documented - unsure])]),
    Result = needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]),
    Key == continuity_test_results_documented,
    Citation == cite(eu_reg_2024_1774_art_25_5),
    Pairs == [financial_entity_is_article_16_1_entity - false, continuity_test_results_documented - unsure].
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = dora_rts_continuity_testing_and_recovery_verdict(simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    Verdict = dora_rts_continuity_testing_and_recovery_verdict(Status, Citations),
    Status == simplified_framework_entity,
    Citations == [cite(eu_reg_2022_2554_art_16_1)].
test(an_empty_profile_has_no_problem) :-
    dora_rts_continuity_testing_and_recovery_input_problems([], Problems),
    Problems == [].
test(a_well_formed_profile_has_no_problem) :-
    dora_rts_continuity_testing_and_recovery_input_problems([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, central_counterparty), attribute(continuity_test_results_documented, unsure)], Problems),
    Problems == [].
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    dora_rts_continuity_testing_and_recovery_input_problems(not_a_profile, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_wrong_type_profile) :-
    dora_rts_continuity_testing_and_recovery_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(a_key_outside_the_contract_is_unknown) :-
    dora_rts_continuity_testing_and_recovery_input_problems([attribute(colour, red)], Problems),
    Problems == [unknown_key(colour)].
test(unsure_is_wrong_type_for_the_gate) :-
    dora_rts_continuity_testing_and_recovery_input_problems([attribute(financial_entity_is_article_16_1_entity, unsure)], Problems),
    Problems == [wrong_type(financial_entity_is_article_16_1_entity)].
test(a_repeated_contract_key_is_a_duplicate) :-
    dora_rts_continuity_testing_and_recovery_input_problems([attribute(financial_entity_is_microenterprise, true), attribute(financial_entity_is_microenterprise, true)], Problems),
    Problems == [duplicate_key(financial_entity_is_microenterprise)].
test(the_input_check_has_one_answer) :-
    findall(Problems, dora_rts_continuity_testing_and_recovery_input_problems([attribute(colour, red)], Problems), Answers),
    length(Answers, 1).
test(the_dora_gate_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_16_1, _Record).
test(the_first_rts_paragraph_citation_is_recorded) :-
    citation(eu_reg_2024_1774_art_25_1, _Record).
test(the_last_rts_paragraph_citation_is_recorded) :-
    citation(eu_reg_2024_1774_art_26_4, _Record).
test(a_recorded_key_is_implemented) :-
    implements(eu_reg_2024_1774_art_26_2_i).

test(the_placeholder_citation_is_not_recorded, fail) :-
    citation(eu_todo_primary_source, _Record).
test(an_unrecorded_key_is_not_implemented, fail) :-
    implements(eu_reg_2024_1774_art_27).

cp_test_names([the_complete_verdict_atoms_are_distinct, the_outstanding_verdict_atoms_are_distinct, the_problem_constructors_are_distinct, the_required_term_carries_its_duties, the_outstanding_term_carries_its_duties, the_indeterminate_term_names_one_key, the_referral_term_carries_reason_and_context, the_verdict_term_carries_status_and_citations, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_a_list_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, a_key_outside_the_contract_is_unknown, unsure_is_wrong_type_for_the_gate, a_repeated_contract_key_is_a_duplicate, the_input_check_has_one_answer, the_dora_gate_citation_is_recorded, the_first_rts_paragraph_citation_is_recorded, the_last_rts_paragraph_citation_is_recorded, a_recorded_key_is_implemented]).
cp_test_fail_names([the_placeholder_citation_is_not_recorded, an_unrecorded_key_is_not_implemented]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
