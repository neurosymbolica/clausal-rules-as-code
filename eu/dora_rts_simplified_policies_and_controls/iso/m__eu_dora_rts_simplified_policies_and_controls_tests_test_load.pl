% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_simplified_policies_and_controls_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_kernel, [dora_rts_simplified_policies_and_controls_input_problems/2]).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_citations, [citation/2, implements/1]).

recorded_key(Key) :-
    citation(Key, _).

test(the_gate_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_16_1, _Record).
test(the_gate_record_has_label_ref_and_verbatim) :-
    citation(eu_reg_2022_2554_art_16_1, [label - Label, ref - Reference, verbatim - Verbatim]),
    atom(Label),
    atom(Reference),
    atom(Verbatim).
test(the_twenty_fixed_citations_are_recorded) :-
    FixedKeys = [eu_reg_2022_2554_art_16_1, eu_reg_2024_1774_art_28_1, eu_reg_2024_1774_art_28_2, eu_reg_2024_1774_art_28_4, eu_reg_2024_1774_art_28_5, eu_reg_2024_1774_art_28_6, eu_reg_2024_1774_art_29_1, eu_reg_2024_1774_art_29_2, eu_reg_2024_1774_art_30_1, eu_reg_2024_1774_art_30_2, eu_reg_2024_1774_art_31_1, eu_reg_2024_1774_art_31_2, eu_reg_2024_1774_art_31_3, eu_reg_2024_1774_art_31_4, eu_reg_2024_1774_art_32_1, eu_reg_2024_1774_art_32_2, eu_reg_2024_1774_art_32_3, eu_reg_2024_1774_art_33, eu_reg_2024_1774_art_34, eu_reg_2024_1774_art_35],
    maplist(recorded_key, FixedKeys),
    length(FixedKeys, 20).
test(exactly_twenty_keys_are_recorded) :-
    findall(Key, citation(Key, _), Keys),
    sort(Keys, SortedKeys),
    length(SortedKeys, 20).
test(a_recorded_key_is_implemented) :-
    implements(eu_reg_2024_1774_art_35).
test(the_complete_query_atoms_are_distinct) :-
    dif(complete, incomplete),
    dif(complete, not_article_16_1_entity),
    dif(incomplete, not_article_16_1_entity).
test(the_outstanding_query_atoms_are_distinct) :-
    dif(none_outstanding, not_article_16_1_entity),
    dif(none_outstanding, complete).
test(the_problem_constructors_are_distinct) :-
    dif(duplicate_key(financial_entity_is_article_16_1_entity), wrong_type(financial_entity_is_article_16_1_entity)),
    dif(wrong_type(financial_entity_is_article_16_1_entity), unknown_key(financial_entity_is_article_16_1_entity)).
test(the_required_term_carries_its_duties) :-
    Result = required([internal_governance_and_control_framework, teleworking_and_private_devices]),
    Result = required(Duties),
    Duties == [internal_governance_and_control_framework, teleworking_and_private_devices].
test(the_outstanding_term_carries_its_duties) :-
    Result = outstanding([event_logging]),
    Result = outstanding([Duty]),
    Duty == event_logging.
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([financial_entity_is_article_16_1_entity]),
    Result = indeterminate(MissingKeys),
    length(MissingKeys, 1).
test(the_referral_term_carries_reason_and_context) :-
    Result = needs_legal_review(open_textured(user_accountability_ensured, cite(eu_reg_2024_1774_art_33)), [inputs_relied_on([financial_entity_is_article_16_1_entity - true, user_accountability_ensured - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == user_accountability_ensured,
    recorded_key(CitationKey),
    Pairs == [financial_entity_is_article_16_1_entity - true, user_accountability_ensured - unsure].
test(the_input_problems_term_carries_its_problems) :-
    Result = input_problems([unknown_key(dora_entity_type)]),
    Result = input_problems(Problems),
    Problems == [unknown_key(dora_entity_type)].
test(an_empty_profile_has_no_problem) :-
    dora_rts_simplified_policies_and_controls_input_problems([], Problems),
    Problems == [].
test(a_well_formed_profile_has_no_problem) :-
    dora_rts_simplified_policies_and_controls_input_problems([attribute(financial_entity_is_article_16_1_entity, true), attribute(user_accountability_ensured, unsure)], Problems),
    Problems == [].
test(an_unsure_gate_is_wrong_type) :-
    dora_rts_simplified_policies_and_controls_input_problems([attribute(financial_entity_is_article_16_1_entity, unsure)], Problems),
    Problems == [wrong_type(financial_entity_is_article_16_1_entity)].
test(a_microenterprise_key_is_unknown) :-
    dora_rts_simplified_policies_and_controls_input_problems([attribute(financial_entity_is_microenterprise, true)], Problems),
    Problems == [unknown_key(financial_entity_is_microenterprise)].
test(a_repeated_contract_key_is_duplicate_only) :-
    dora_rts_simplified_policies_and_controls_input_problems([attribute(financial_entity_is_article_16_1_entity, true), attribute(financial_entity_is_article_16_1_entity, maybe)], Problems),
    Problems == [duplicate_key(financial_entity_is_article_16_1_entity)].
test(a_non_list_profile_is_wrong_type_profile) :-
    dora_rts_simplified_policies_and_controls_input_problems(not_a_list, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_wrong_type_profile) :-
    dora_rts_simplified_policies_and_controls_input_problems(_Profile, Problems),
    Problems == [wrong_type(profile)].
test(the_input_check_has_one_answer) :-
    findall(Problems, dora_rts_simplified_policies_and_controls_input_problems([attribute(user_accountability_ensured, 1)], Problems), Answers),
    Answers == [[wrong_type(user_accountability_ensured)]].

test(an_unrecorded_key_is_not_implemented, fail) :-
    implements(eu_todo_primary_source).

cp_test_names([the_gate_citation_is_recorded, the_gate_record_has_label_ref_and_verbatim, the_twenty_fixed_citations_are_recorded, exactly_twenty_keys_are_recorded, a_recorded_key_is_implemented, the_complete_query_atoms_are_distinct, the_outstanding_query_atoms_are_distinct, the_problem_constructors_are_distinct, the_required_term_carries_its_duties, the_outstanding_term_carries_its_duties, the_indeterminate_term_names_one_key, the_referral_term_carries_reason_and_context, the_input_problems_term_carries_its_problems, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, an_unsure_gate_is_wrong_type, a_microenterprise_key_is_unknown, a_repeated_contract_key_is_duplicate_only, a_non_list_profile_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, the_input_check_has_one_answer]).
cp_test_fail_names([an_unrecorded_key_is_not_implemented]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
