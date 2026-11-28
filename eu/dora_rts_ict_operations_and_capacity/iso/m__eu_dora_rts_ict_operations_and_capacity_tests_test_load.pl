% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_ict_operations_and_capacity_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_kernel, [dora_rts_ict_operations_and_capacity_input_problems/2]).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_citations, [citation/2, implements/1]).

test(an_empty_profile_has_no_input_problem) :-
    dora_rts_ict_operations_and_capacity_input_problems([], []).
test(the_gate_true_is_well_formed) :-
    dora_rts_ict_operations_and_capacity_input_problems([attribute(financial_entity_is_article_16_1_entity, true)], []).
test(unsure_on_the_trigger_is_wrong_type) :-
    dora_rts_ict_operations_and_capacity_input_problems([attribute(development_or_testing_performed_in_production_environment, unsure)], [wrong_type(development_or_testing_performed_in_production_environment)]).
test(unsure_on_a_judgement_key_is_well_formed) :-
    dora_rts_ict_operations_and_capacity_input_problems([attribute(capacity_procedures_ensure_measures_for_long_procurement_or_resource_intensive_systems, unsure)], []).
test(the_input_check_has_exactly_one_answer) :-
    findall(Problems, dora_rts_ict_operations_and_capacity_input_problems([attribute(other_key, 1), attribute(capacity_procedures_apply_resource_optimisation, maybe)], Problems), Answers),
    Answers == [[wrong_type(capacity_procedures_apply_resource_optimisation), unknown_key(other_key)]].
test(the_required_term_carries_its_duties) :-
    Result = required([ict_operations_policies_and_procedures, measures_for_long_procurement_or_resource_intensive_systems]),
    Result = required(Duties),
    Duties == [ict_operations_policies_and_procedures, measures_for_long_procurement_or_resource_intensive_systems].
test(the_outstanding_term_carries_its_duties) :-
    Result = outstanding([security_during_production_testing]),
    Result = outstanding(Duties),
    Duties == [security_during_production_testing].
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([financial_entity_is_article_16_1_entity]),
    Result = indeterminate([Key]),
    Key == financial_entity_is_article_16_1_entity.
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(capacity_procedures_apply_resource_optimisation, cite(eu_reg_2024_1774_art_9_1_b)), [inputs_relied_on([financial_entity_is_article_16_1_entity - false, capacity_procedures_apply_resource_optimisation - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == capacity_procedures_apply_resource_optimisation,
    CitationKey == eu_reg_2024_1774_art_9_1_b,
    Pairs == [financial_entity_is_article_16_1_entity - false, capacity_procedures_apply_resource_optimisation - unsure].
test(the_input_problems_term_destructures) :-
    Result = input_problems([duplicate_key(capacity_procedures_apply_resource_optimisation)]),
    Result = input_problems([duplicate_key(Key)]),
    Key == capacity_procedures_apply_resource_optimisation.
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = dora_rts_ict_operations_and_capacity_verdict(complete, [cite(eu_reg_2024_1774_art_8_1)]),
    Verdict = dora_rts_ict_operations_and_capacity_verdict(Status, Citations),
    Status == complete,
    Citations == [cite(eu_reg_2024_1774_art_8_1)].
test(complete_and_incomplete_are_distinct) :-
    dif(complete, incomplete).
test(complete_and_the_gate_answer_are_distinct) :-
    dif(complete, simplified_framework_entity).
test(incomplete_and_the_gate_answer_are_distinct) :-
    dif(incomplete, simplified_framework_entity).
test(none_outstanding_and_the_gate_answer_are_distinct) :-
    dif(none_outstanding, simplified_framework_entity).
test(none_outstanding_and_complete_are_distinct) :-
    dif(none_outstanding, complete).
test(the_gate_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_16_1, _Record).
test(the_article_8_1_citation_is_recorded) :-
    citation(eu_reg_2024_1774_art_8_1, Record),
    Record = [label - _, ref - _, verbatim - _].
test(the_article_9_2_citation_is_recorded) :-
    citation(eu_reg_2024_1774_art_9_2, _Record).
test(a_recorded_key_is_implemented) :-
    implements(eu_reg_2024_1774_art_8_2).

test(an_empty_profile_has_no_input_problem_listed, fail) :-
    dora_rts_ict_operations_and_capacity_input_problems([], [_|_]).
test(unsure_on_the_trigger_is_not_accepted, fail) :-
    dora_rts_ict_operations_and_capacity_input_problems([attribute(development_or_testing_performed_in_production_environment, unsure)], []).
test(complete_does_not_unify_with_incomplete, fail) :-
    complete = incomplete.
test(the_placeholder_citation_is_not_recorded, fail) :-
    citation(eu_todo_primary_source, _Record).
test(a_shortened_key_is_not_implemented, fail) :-
    implements(art_9_1).

cp_test_names([an_empty_profile_has_no_input_problem, the_gate_true_is_well_formed, unsure_on_the_trigger_is_wrong_type, unsure_on_a_judgement_key_is_well_formed, the_input_check_has_exactly_one_answer, the_required_term_carries_its_duties, the_outstanding_term_carries_its_duties, the_indeterminate_term_names_one_key, the_referral_term_destructures, the_input_problems_term_destructures, the_verdict_term_carries_status_and_citations, complete_and_incomplete_are_distinct, complete_and_the_gate_answer_are_distinct, incomplete_and_the_gate_answer_are_distinct, none_outstanding_and_the_gate_answer_are_distinct, none_outstanding_and_complete_are_distinct, the_gate_citation_is_recorded, the_article_8_1_citation_is_recorded, the_article_9_2_citation_is_recorded, a_recorded_key_is_implemented]).
cp_test_fail_names([an_empty_profile_has_no_input_problem_listed, unsure_on_the_trigger_is_not_accepted, complete_does_not_unify_with_incomplete, the_placeholder_citation_is_not_recorded, a_shortened_key_is_not_implemented]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
