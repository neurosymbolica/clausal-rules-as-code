% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_subcontracting_rts_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ict_subcontracting_rts_kernel, [dora_ict_subcontracting_rts_input_problems/2]).
:- use_module(m__eu_dora_ict_subcontracting_rts_citations, [citation/2, implements/1]).

test(the_verdict_term_carries_status_and_citations) :-
    Verdict = dora_ict_subcontracting_rts_verdict(complete, [cite(eu_reg_2025_532_art_1)]),
    Verdict = dora_ict_subcontracting_rts_verdict(Status, Citations),
    Status == complete,
    Citations == [cite(eu_reg_2025_532_art_1)].
test(the_required_term_carries_its_duties) :-
    Result = required([size_risk_profile_and_complexity_taken_into_account, decision_on_permission_to_subcontract, eligible_services_and_conditions_identified]),
    Result = required(Duties),
    length(Duties, 3),
    Duties = [FirstDuty|_],
    FirstDuty == size_risk_profile_and_complexity_taken_into_account.
test(the_outstanding_term_carries_its_duties) :-
    Result = outstanding([periodic_risk_assessment]),
    Result = outstanding(Duties),
    Duties == [periodic_risk_assessment].
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([supports_critical_or_important_function]),
    Result = indeterminate([MissingKey]),
    MissingKey == supports_critical_or_important_function.
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(supports_critical_or_important_function, cite(eu_reg_2022_2554_art_30_5)), [inputs_relied_on([supports_critical_or_important_function - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == supports_critical_or_important_function,
    CitationKey == eu_reg_2022_2554_art_30_5,
    Pairs == [supports_critical_or_important_function - unsure].
test(the_input_problems_term_destructures) :-
    Result = input_problems([unknown_key(dora_entity_type)]),
    Result = input_problems([unknown_key(Key)]),
    Key == dora_entity_type.
test(the_complete_atoms_are_distinct) :-
    dif(complete, incomplete),
    dif(complete, no_critical_or_important_function_supported),
    dif(incomplete, no_critical_or_important_function_supported).
test(the_outstanding_atoms_are_distinct) :-
    dif(none_outstanding, complete),
    dif(none_outstanding, no_critical_or_important_function_supported).
test(the_judgement_value_unsure_is_not_a_boolean) :-
    dif(unsure, true),
    dif(unsure, false).
test(an_empty_profile_has_no_problem) :-
    findall(Problems, dora_ict_subcontracting_rts_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    findall(Problems, dora_ict_subcontracting_rts_input_problems([attribute(supports_critical_or_important_function, unsure), attribute(subcontracting_of_critical_or_important_function_services_permitted, true), attribute(financial_entity_takes_into_account_size_risk_profile_and_complexity, false)], Problems), Answers),
    Answers == [[]].
test(an_unsure_trigger_is_wrong_type) :-
    dora_ict_subcontracting_rts_input_problems([attribute(subcontracting_of_critical_or_important_function_services_permitted, unsure)], Problems),
    Problems == [wrong_type(subcontracting_of_critical_or_important_function_services_permitted)].
test(a_key_of_another_order_is_unknown) :-
    dora_ict_subcontracting_rts_input_problems([attribute(dora_entity_type, bank)], Problems),
    Problems == [unknown_key(dora_entity_type)].
test(wrong_type_comes_before_unknown_key) :-
    dora_ict_subcontracting_rts_input_problems([attribute(financial_entity_is_microenterprise, true), attribute(supports_critical_or_important_function, 1)], Problems),
    Problems == [wrong_type(supports_critical_or_important_function), unknown_key(financial_entity_is_microenterprise)].
test(a_repeated_key_is_a_duplicate_only) :-
    dora_ict_subcontracting_rts_input_problems([attribute(supports_critical_or_important_function, true), attribute(supports_critical_or_important_function, maybe)], Problems),
    Problems == [duplicate_key(supports_critical_or_important_function)].
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    findall(Problems, dora_ict_subcontracting_rts_input_problems(not_a_profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unbound_profile_is_wrong_type_profile) :-
    findall(Problems, dora_ict_subcontracting_rts_input_problems(_, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(the_scope_citation_resolves) :-
    citation(eu_reg_2022_2554_art_30_5, Record),
    member(label - _, Record),
    member(verbatim - _, Record).
test(a_paragraph_citation_resolves) :-
    citation(eu_reg_2025_532_art_3_1, Record),
    member(ref - Reference, Record),
    Reference == 'https://eur-lex.europa.eu/eli/reg_del/2025/532/oj'.
test(a_point_citation_is_implemented) :-
    implements(eu_reg_2025_532_art_4_1_l).

test(complete_is_not_incomplete, fail) :-
    complete = incomplete.
test(an_unsure_trigger_is_not_well_formed, fail) :-
    dora_ict_subcontracting_rts_input_problems([attribute(subcontracting_of_critical_or_important_function_services_permitted, unsure)], []).
test(the_placeholder_citation_is_gone, fail) :-
    citation(eu_todo_primary_source, _).

cp_test_names([the_verdict_term_carries_status_and_citations, the_required_term_carries_its_duties, the_outstanding_term_carries_its_duties, the_indeterminate_term_names_one_key, the_referral_term_destructures, the_input_problems_term_destructures, the_complete_atoms_are_distinct, the_outstanding_atoms_are_distinct, the_judgement_value_unsure_is_not_a_boolean, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, an_unsure_trigger_is_wrong_type, a_key_of_another_order_is_unknown, wrong_type_comes_before_unknown_key, a_repeated_key_is_a_duplicate_only, a_term_that_is_not_a_list_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, the_scope_citation_resolves, a_paragraph_citation_resolves, a_point_citation_is_implemented]).
cp_test_fail_names([complete_is_not_incomplete, an_unsure_trigger_is_not_well_formed, the_placeholder_citation_is_gone]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
