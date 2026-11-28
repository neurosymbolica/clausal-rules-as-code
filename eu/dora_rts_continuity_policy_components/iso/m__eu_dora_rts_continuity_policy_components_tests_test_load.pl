% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_policy_components_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_continuity_policy_components_kernel, [dora_rts_continuity_policy_components_input_problems/2]).
:- use_module(m__eu_dora_rts_continuity_policy_components_citations, [citation/2, implements/1]).

test(an_empty_profile_has_no_problem) :-
    dora_rts_continuity_policy_components_input_problems([], Problems),
    Problems == [].
test(a_well_formed_profile_has_no_problem) :-
    dora_rts_continuity_policy_components_input_problems([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, central_counterparty), attribute(continuity_policy_describes_objectives, unsure), attribute(crisis_communication_plans_in_place, true)], Problems),
    Problems == [].
test(the_input_check_has_exactly_one_answer) :-
    findall(Problems, dora_rts_continuity_policy_components_input_problems([attribute(dora_entity_type, trading_venue)], Problems), Answers),
    Answers == [[]].
test(a_term_that_is_not_a_list_is_not_a_profile) :-
    dora_rts_continuity_policy_components_input_problems(not_a_profile, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_not_a_profile) :-
    dora_rts_continuity_policy_components_input_problems(_Profile, Problems),
    Problems == [wrong_type(profile)].
test(a_key_outside_the_contract_is_unknown) :-
    dora_rts_continuity_policy_components_input_problems([attribute(financial_entity_is_microenterprise, true)], Problems),
    Problems == [unknown_key(financial_entity_is_microenterprise)].
test(unsure_is_wrong_type_for_the_gate) :-
    dora_rts_continuity_policy_components_input_problems([attribute(financial_entity_is_article_16_1_entity, unsure)], Problems),
    Problems == [wrong_type(financial_entity_is_article_16_1_entity)].
test(unsure_is_in_type_for_a_judgement) :-
    dora_rts_continuity_policy_components_input_problems([attribute(trading_venue_data_loss_close_to_zero, unsure)], Problems),
    Problems == [].
test(an_atom_outside_the_list_is_wrong_type_for_the_entity_type) :-
    dora_rts_continuity_policy_components_input_problems([attribute(dora_entity_type, bank)], Problems),
    Problems == [wrong_type(dora_entity_type)].
test(a_repeated_contract_key_is_a_duplicate_only) :-
    dora_rts_continuity_policy_components_input_problems([attribute(crisis_communication_plans_in_place, true), attribute(crisis_communication_plans_in_place, maybe)], Problems),
    Problems == [duplicate_key(crisis_communication_plans_in_place)].
test(contract_problems_come_before_unknown_keys) :-
    dora_rts_continuity_policy_components_input_problems([attribute(another_key, 7), attribute(dora_entity_type, 3)], Problems),
    Problems == [wrong_type(dora_entity_type), unknown_key(another_key)].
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
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(crisis_communication_plans_in_place, cite(eu_reg_2022_2554_art_14_1)), [inputs_relied_on([financial_entity_is_article_16_1_entity - false, crisis_communication_plans_in_place - unsure])]),
    Result = needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]),
    Key == crisis_communication_plans_in_place,
    Citation == cite(eu_reg_2022_2554_art_14_1),
    Pairs == [financial_entity_is_article_16_1_entity - false, crisis_communication_plans_in_place - unsure].
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([financial_entity_is_article_16_1_entity]),
    Result = indeterminate([Key]),
    Key == financial_entity_is_article_16_1_entity.
test(complete_and_incomplete_are_distinct) :-
    dif(complete, incomplete).
test(complete_and_the_gate_answer_are_distinct) :-
    dif(complete, simplified_framework_entity).
test(incomplete_and_the_gate_answer_are_distinct) :-
    dif(incomplete, simplified_framework_entity).
test(none_outstanding_and_the_gate_answer_are_distinct) :-
    dif(none_outstanding, simplified_framework_entity).
test(complete_is_complete) :-
    complete = complete.
test(the_first_paragraph_citation_is_recorded) :-
    citation(eu_reg_2024_1774_art_24_1, _Record).
test(the_gate_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_16_1, _Record).
test(the_citation_record_has_label_reference_and_verbatim) :-
    citation(eu_reg_2022_2554_art_14_3, [label - _Label, ref - _Reference, verbatim - _Verbatim]).
test(the_provenance_marker_holds_for_a_recorded_key) :-
    implements(eu_reg_2024_1774_art_24_2_c_ii).

test(complete_is_not_incomplete, fail) :-
    complete = incomplete.
test(the_placeholder_citation_is_not_recorded, fail) :-
    citation(eu_todo_primary_source, _Record).
test(the_provenance_marker_fails_for_an_unrecorded_key, fail) :-
    implements(eu_todo_primary_source).

cp_test_names([an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, the_input_check_has_exactly_one_answer, a_term_that_is_not_a_list_is_not_a_profile, an_unbound_profile_is_not_a_profile, a_key_outside_the_contract_is_unknown, unsure_is_wrong_type_for_the_gate, unsure_is_in_type_for_a_judgement, an_atom_outside_the_list_is_wrong_type_for_the_entity_type, a_repeated_contract_key_is_a_duplicate_only, contract_problems_come_before_unknown_keys, the_verdict_term_carries_status_and_citations, the_required_term_carries_its_duties, the_outstanding_term_carries_its_duties, the_referral_term_destructures, the_indeterminate_term_names_one_key, complete_and_incomplete_are_distinct, complete_and_the_gate_answer_are_distinct, incomplete_and_the_gate_answer_are_distinct, none_outstanding_and_the_gate_answer_are_distinct, complete_is_complete, the_first_paragraph_citation_is_recorded, the_gate_citation_is_recorded, the_citation_record_has_label_reference_and_verbatim, the_provenance_marker_holds_for_a_recorded_key]).
cp_test_fail_names([complete_is_not_incomplete, the_placeholder_citation_is_not_recorded, the_provenance_marker_fails_for_an_unrecorded_key]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
