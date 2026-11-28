% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_policy_components_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__eu_dora_rts_continuity_policy_components_kernel, [dora_rts_continuity_policy_components_input_problems/2, dora_rts_continuity_policy_components_key_order/1, dora_rts_continuity_policy_components_key_type/2]).
:- use_module(m__eu_dora_rts_continuity_policy_components_citations, [citation/2, implements/1]).

test(the_key_order_has_twenty_nine_keys) :-
    dora_rts_continuity_policy_components_key_order(OrderedKeys),
    length(OrderedKeys, 29).
test(the_key_order_starts_with_the_gate_then_the_type) :-
    dora_rts_continuity_policy_components_key_order([financial_entity_is_article_16_1_entity, dora_entity_type|_]).
test(the_key_order_ends_with_the_person_tasked_duty_key) :-
    dora_rts_continuity_policy_components_key_order(OrderedKeys),
    last(OrderedKeys, person_tasked_with_communication_strategy_and_public_and_media_function).
test(the_gate_is_a_fact_key) :-
    dora_rts_continuity_policy_components_key_type(financial_entity_is_article_16_1_entity, fact).
test(the_type_key_carries_the_entity_type) :-
    dora_rts_continuity_policy_components_key_type(dora_entity_type, entity_type).
test(a_duty_key_is_a_judgement_key) :-
    dora_rts_continuity_policy_components_key_type(crisis_communication_plans_in_place, judgement).
test(an_empty_profile_has_no_problem) :-
    dora_rts_continuity_policy_components_input_problems([], []).
test(a_central_counterparty_profile_is_well_formed) :-
    dora_rts_continuity_policy_components_input_problems([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, central_counterparty), attribute(crisis_communication_plans_in_place, unsure)], []).
test(an_unsure_type_is_wrong_type) :-
    dora_rts_continuity_policy_components_input_problems([attribute(dora_entity_type, unsure)], [wrong_type(dora_entity_type)]).
test(a_key_outside_the_contract_is_unknown) :-
    dora_rts_continuity_policy_components_input_problems([attribute(financial_entity_is_microenterprise, true)], [unknown_key(financial_entity_is_microenterprise)]).
test(a_repeated_gate_is_a_duplicate_key) :-
    dora_rts_continuity_policy_components_input_problems([attribute(financial_entity_is_article_16_1_entity, true), attribute(financial_entity_is_article_16_1_entity, false)], [duplicate_key(financial_entity_is_article_16_1_entity)]).
test(a_non_list_profile_is_wrong_type) :-
    dora_rts_continuity_policy_components_input_problems(not_a_profile, [wrong_type(profile)]).
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = dora_rts_continuity_policy_components_verdict(complete, [cite(eu_reg_2024_1774_art_24_1)]),
    Verdict = dora_rts_continuity_policy_components_verdict(Status, Citations),
    Status == complete,
    Citations == [cite(eu_reg_2024_1774_art_24_1)].
test(the_required_term_carries_its_duties) :-
    Result = required([description_of_continuity_policy_objectives, crisis_communication_plans]),
    Result = required(Duties),
    Duties == [description_of_continuity_policy_objectives, crisis_communication_plans].
test(the_outstanding_term_carries_its_duties) :-
    Result = outstanding([trading_venue_data_loss]),
    Result = outstanding(Duties),
    Duties == [trading_venue_data_loss].
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([financial_entity_is_article_16_1_entity]),
    Result = indeterminate([MissingKey]),
    MissingKey == financial_entity_is_article_16_1_entity.
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(crisis_communication_plans_in_place, cite(eu_reg_2022_2554_art_14_1)), [inputs_relied_on([financial_entity_is_article_16_1_entity - false, crisis_communication_plans_in_place - unsure])]),
    Result = needs_legal_review(open_textured(JudgementKey, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    JudgementKey == crisis_communication_plans_in_place,
    CitationKey == eu_reg_2022_2554_art_14_1,
    length(Pairs, 2).
test(the_input_problems_term_destructures) :-
    Result = input_problems([wrong_type(dora_entity_type)]),
    Result = input_problems([Problem]),
    Problem == wrong_type(dora_entity_type).
test(the_verdict_atoms_are_distinct) :-
    dif(complete, incomplete),
    dif(complete, none_outstanding),
    dif(complete, simplified_framework_entity),
    dif(incomplete, none_outstanding),
    dif(incomplete, simplified_framework_entity),
    dif(none_outstanding, simplified_framework_entity).
test(the_status_compounds_are_distinct) :-
    dif(indeterminate([dora_entity_type]), input_problems([wrong_type(dora_entity_type)])),
    dif(required([crisis_communication_plans]), outstanding([crisis_communication_plans])).
test(the_problem_terms_are_distinct) :-
    dif(unknown_key(dora_entity_type), wrong_type(dora_entity_type)),
    dif(wrong_type(dora_entity_type), duplicate_key(dora_entity_type)).
test(the_gate_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_16_1, _CitationRecord).
test(the_rts_paragraph_citation_has_its_record_form) :-
    citation(eu_reg_2024_1774_art_24_1, [label - _, ref - _, verbatim - _]).
test(the_dora_communication_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_14_3, _CitationRecord).
test(implements_a_recorded_key) :-
    implements(eu_reg_2024_1774_art_24_2_c_ii).

test(the_gate_is_not_a_judgement_key, fail) :-
    dora_rts_continuity_policy_components_key_type(financial_entity_is_article_16_1_entity, judgement).
test(an_unsure_type_is_not_well_formed, fail) :-
    dora_rts_continuity_policy_components_input_problems([attribute(dora_entity_type, unsure)], []).
test(implements_refuses_an_unrecorded_key, fail) :-
    implements(eu_todo_primary_source).
test(the_placeholder_citation_is_not_recorded, fail) :-
    citation(eu_todo_primary_source, _CitationRecord).

cp_test_names([the_key_order_has_twenty_nine_keys, the_key_order_starts_with_the_gate_then_the_type, the_key_order_ends_with_the_person_tasked_duty_key, the_gate_is_a_fact_key, the_type_key_carries_the_entity_type, a_duty_key_is_a_judgement_key, an_empty_profile_has_no_problem, a_central_counterparty_profile_is_well_formed, an_unsure_type_is_wrong_type, a_key_outside_the_contract_is_unknown, a_repeated_gate_is_a_duplicate_key, a_non_list_profile_is_wrong_type, the_verdict_term_carries_status_and_citations, the_required_term_carries_its_duties, the_outstanding_term_carries_its_duties, the_indeterminate_term_names_one_key, the_referral_term_destructures, the_input_problems_term_destructures, the_verdict_atoms_are_distinct, the_status_compounds_are_distinct, the_problem_terms_are_distinct, the_gate_citation_is_recorded, the_rts_paragraph_citation_has_its_record_form, the_dora_communication_citation_is_recorded, implements_a_recorded_key]).
cp_test_fail_names([the_gate_is_not_a_judgement_key, an_unsure_type_is_not_well_formed, implements_refuses_an_unrecorded_key, the_placeholder_citation_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
