% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_change_management_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_change_management_kernel, [dora_rts_change_management_input_problems/2]).
:- use_module(m__eu_dora_rts_change_management_citations, [citation/2, implements/1]).

test(the_verdict_term_carries_status_and_citations) :-
    Verdict = dora_rts_change_management_verdict(complete, [cite(eu_reg_2024_1774_art_17_1), cite(eu_reg_2024_1774_art_17_2)]),
    Verdict = dora_rts_change_management_verdict(Status, Citations),
    Status == complete,
    Citations == [cite(eu_reg_2024_1774_art_17_1), cite(eu_reg_2024_1774_art_17_2)].
test(the_required_term_carries_its_duties) :-
    Result = required([verification_of_ict_security_requirements, independence_of_change_approval_functions]),
    Result = required(Duties),
    Duties == [verification_of_ict_security_requirements, independence_of_change_approval_functions].
test(the_outstanding_term_carries_its_duties) :-
    Result = outstanding([stringent_testing_after_significant_changes]),
    Result = outstanding(Duties),
    Duties == [stringent_testing_after_significant_changes].
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([financial_entity_is_article_16_1_entity]),
    Result = indeterminate([Key]),
    Key == financial_entity_is_article_16_1_entity.
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(change_procedures_verify_whether_ict_security_requirements_met, cite(eu_reg_2024_1774_art_17_1)), [inputs_relied_on([financial_entity_is_article_16_1_entity - false, change_procedures_verify_whether_ict_security_requirements_met - unsure])]),
    Result = needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]),
    Key == change_procedures_verify_whether_ict_security_requirements_met,
    Citation == cite(eu_reg_2024_1774_art_17_1),
    Pairs == [financial_entity_is_article_16_1_entity - false, change_procedures_verify_whether_ict_security_requirements_met - unsure].
test(the_input_problems_term_destructures) :-
    Result = input_problems([wrong_type(dora_entity_type), unknown_key(some_other_key)]),
    Result = input_problems(Problems),
    Problems == [wrong_type(dora_entity_type), unknown_key(some_other_key)].
test(the_complete_query_atoms_are_distinct) :-
    dif(complete, incomplete),
    dif(complete, simplified_framework_entity),
    dif(incomplete, simplified_framework_entity).
test(the_outstanding_query_atoms_are_distinct) :-
    dif(none_outstanding, complete),
    dif(none_outstanding, simplified_framework_entity).
test(the_bare_atom_is_not_the_indeterminate_compound) :-
    dif(indeterminate, indeterminate([dora_entity_type])).
test(the_entity_type_atoms_are_distinct) :-
    dif(central_counterparty, central_securities_depository).
test(the_primary_citation_is_recorded) :-
    citation(eu_reg_2024_1774_art_17_1, _Record).
test(the_testing_citation_is_recorded) :-
    citation(eu_reg_2024_1774_art_17_2, _Record).
test(the_gate_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_16_1, _Record).
test(the_record_has_label_reference_and_verbatim) :-
    citation(eu_reg_2024_1774_art_17_1, [label - Label, ref - Reference, verbatim - Verbatim]),
    atom(Label),
    atom(Reference),
    atom(Verbatim).
test(a_recorded_key_is_implemented) :-
    implements(eu_reg_2024_1774_art_17_2).
test(an_empty_profile_has_no_problem) :-
    dora_rts_change_management_input_problems([], []).
test(a_wrong_gate_value_is_named) :-
    dora_rts_change_management_input_problems([attribute(financial_entity_is_article_16_1_entity, unsure)], [wrong_type(financial_entity_is_article_16_1_entity)]).
test(the_input_check_has_exactly_one_answer) :-
    findall(Problems, dora_rts_change_management_input_problems([attribute(dora_entity_type, central_counterparty)], Problems), Answers),
    Answers == [[]].

test(an_unrecorded_key_is_not_implemented, fail) :-
    implements(eu_reg_2024_1774_art_16_1).
test(a_wrong_gate_value_is_a_problem, fail) :-
    dora_rts_change_management_input_problems([attribute(financial_entity_is_article_16_1_entity, unsure)], []).

cp_test_names([the_verdict_term_carries_status_and_citations, the_required_term_carries_its_duties, the_outstanding_term_carries_its_duties, the_indeterminate_term_names_one_key, the_referral_term_destructures, the_input_problems_term_destructures, the_complete_query_atoms_are_distinct, the_outstanding_query_atoms_are_distinct, the_bare_atom_is_not_the_indeterminate_compound, the_entity_type_atoms_are_distinct, the_primary_citation_is_recorded, the_testing_citation_is_recorded, the_gate_citation_is_recorded, the_record_has_label_reference_and_verbatim, a_recorded_key_is_implemented, an_empty_profile_has_no_problem, a_wrong_gate_value_is_named, the_input_check_has_exactly_one_answer]).
cp_test_fail_names([an_unrecorded_key_is_not_implemented, a_wrong_gate_value_is_a_problem]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
