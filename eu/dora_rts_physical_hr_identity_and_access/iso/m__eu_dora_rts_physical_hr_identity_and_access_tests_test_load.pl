% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_physical_hr_identity_and_access_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_kernel, [dora_rts_physical_hr_identity_and_access_input_problems/2, dora_rts_physical_hr_identity_and_access_contract_keys/1, dora_rts_physical_hr_identity_and_access_inputs_relied_on/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_citations, [citation/2, implements/1]).

test(the_verdict_term_carries_status_and_citations) :-
    Verdict = dora_rts_physical_hr_identity_and_access_verdict(complete, [cite(eu_reg_2024_1774_art_18_1)]),
    Verdict = dora_rts_physical_hr_identity_and_access_verdict(Status, Citations),
    Status == complete,
    Citations == [cite(eu_reg_2024_1774_art_18_1)].
test(the_required_term_destructures) :-
    Result = required([physical_and_environmental_security_policy, physical_security_policy_design_basis]),
    Result = required(Duties),
    Duties == [physical_and_environmental_security_policy, physical_security_policy_design_basis].
test(the_outstanding_term_destructures) :-
    Result = outstanding([segregation_of_duties]),
    Result = outstanding([Duty]),
    Duty == segregation_of_duties.
test(the_indeterminate_term_holds_one_key) :-
    Result = indeterminate([financial_entity_is_article_16_1_entity]),
    Result = indeterminate(MissingKeys),
    length(MissingKeys, 1).
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(access_control_policy_contains_segregation_of_duties, cite(eu_reg_2024_1774_art_21_b)), [inputs_relied_on([access_control_policy_contains_segregation_of_duties - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == access_control_policy_contains_segregation_of_duties,
    CitationKey == eu_reg_2024_1774_art_21_b,
    Pairs == [access_control_policy_contains_segregation_of_duties - unsure].
test(the_input_problems_term_destructures) :-
    Result = input_problems([unknown_key(colour)]),
    Result = input_problems([unknown_key(Key)]),
    Key == colour.
test(the_complete_atoms_are_distinct) :-
    dif(complete, incomplete),
    dif(complete, simplified_framework_entity),
    dif(incomplete, simplified_framework_entity).
test(the_outstanding_atoms_are_distinct) :-
    dif(none_outstanding, simplified_framework_entity),
    dif(none_outstanding, complete),
    dif(unsure, true),
    dif(unsure, false).
test(the_gate_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_16_1, _Record).
test(a_paragraph_citation_is_recorded) :-
    citation(eu_reg_2024_1774_art_18_1, Record),
    Record = [label - _, ref - _, verbatim - _].
test(a_whole_article_citation_is_implemented) :-
    implements(eu_reg_2024_1774_art_21).
test(the_contract_has_thirty_seven_keys) :-
    dora_rts_physical_hr_identity_and_access_contract_keys(Keys),
    length(Keys, 37).
test(an_empty_profile_has_no_problem) :-
    dora_rts_physical_hr_identity_and_access_input_problems([], []).
test(a_duplicate_key_is_named) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(financial_entity_is_article_16_1_entity, true), attribute(financial_entity_is_article_16_1_entity, false)], Problems),
    Problems == [duplicate_key(financial_entity_is_article_16_1_entity)].
test(the_pairs_of_a_profile_are_read) :-
    dora_rts_physical_hr_identity_and_access_inputs_relied_on([attribute(financial_entity_is_article_16_1_entity, false)], Pairs),
    Pairs == [financial_entity_is_article_16_1_entity - false].

test(the_complete_atom_is_not_incomplete, fail) :-
    complete = incomplete.
test(the_placeholder_citation_is_not_recorded, fail) :-
    citation(eu_todo_primary_source, _Record).

cp_test_names([the_verdict_term_carries_status_and_citations, the_required_term_destructures, the_outstanding_term_destructures, the_indeterminate_term_holds_one_key, the_referral_term_destructures, the_input_problems_term_destructures, the_complete_atoms_are_distinct, the_outstanding_atoms_are_distinct, the_gate_citation_is_recorded, a_paragraph_citation_is_recorded, a_whole_article_citation_is_implemented, the_contract_has_thirty_seven_keys, an_empty_profile_has_no_problem, a_duplicate_key_is_named, the_pairs_of_a_profile_are_read]).
cp_test_fail_names([the_complete_atom_is_not_incomplete, the_placeholder_citation_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
