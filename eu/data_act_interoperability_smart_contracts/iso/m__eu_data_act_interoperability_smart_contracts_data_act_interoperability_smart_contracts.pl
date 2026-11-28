% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_act_interoperability_smart_contracts_data_act_interoperability_smart_contracts, [data_space_participant_requirements_status/3, smart_contract_essential_requirements_status/3, smart_contract_conformity_duties_status/3, decide_data_act_interoperability_smart_contracts/2, data_act_interoperability_smart_contracts_status/2, data_act_interoperability_smart_contracts_checklist/2, data_act_interoperability_smart_contracts_decision_resolvable/1, data_act_interoperability_smart_contracts_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__eu_data_act_interoperability_smart_contracts_kernel, [data_act_interoperability_smart_contracts_input_problems/2]).
:- use_module(m__eu_data_act_interoperability_smart_contracts_citations, [implements/1]).

data_act_interoperability_smart_contracts_status_values([eligible, ineligible, not_applicable]).

data_space_participant_requirements_status(Profile, Result, Citations) :-
    data_act_interoperability_smart_contracts_input_problems(Profile, Problems),
    query_answer(Problems, data_space_participant, Profile, Result, Citations).

smart_contract_essential_requirements_status(Profile, Result, Citations) :-
    data_act_interoperability_smart_contracts_input_problems(Profile, Problems),
    query_answer(Problems, smart_contract_requirements, Profile, Result, Citations).

smart_contract_conformity_duties_status(Profile, Result, Citations) :-
    data_act_interoperability_smart_contracts_input_problems(Profile, Problems),
    query_answer(Problems, smart_contract_conformity, Profile, Result, Citations).

query_answer([First|Others], _, _, input_problems([First|Others]), []).
query_answer([], Query, Profile, Result, Citations) :-
    implements(eu_reg_2023_2854_art_50_t2),
    query_status(Query, Profile, Result, Citations).

query_keys(data_space_participant, [participant_in_data_space, participant_offers_data_or_data_services_to_other_participants, dataset_sufficiently_described, dataset_description_presumed_in_conformity, data_structures_description_publicly_available, data_structures_description_consistent, data_structures_description_presumed_in_conformity, access_means_sufficiently_described, access_means_description_presumed_in_conformity, participant_uses_automated_agreement_execution_tools, automated_execution_interoperability_means_provided, automated_execution_interoperability_presumed_in_conformity]).
query_keys(smart_contract_requirements, [program_is_smart_contract, smart_contract_used_to_execute_agreement_to_make_data_available, access_control_mechanisms_designed, very_high_degree_of_robustness, robustness_and_access_control_presumed_in_conformity, termination_mechanism_exists, internal_reset_stop_or_interrupt_functions_included, termination_and_interruption_safe, safe_termination_presumed_in_conformity, archiving_of_transactional_data_logic_and_code_possible, data_archiving_presumed_in_conformity, access_control_rigorous_at_governance_and_contract_layers, rigorous_access_control_presumed_in_conformity, consistent_with_data_sharing_agreement_terms, consistency_presumed_in_conformity]).
query_keys(smart_contract_conformity, [program_is_smart_contract, smart_contract_used_to_execute_agreement_to_make_data_available, responsible_person_identified, conformity_assessment_performed, access_control_mechanisms_designed, very_high_degree_of_robustness, robustness_and_access_control_presumed_in_conformity, termination_mechanism_exists, internal_reset_stop_or_interrupt_functions_included, termination_and_interruption_safe, safe_termination_presumed_in_conformity, archiving_of_transactional_data_logic_and_code_possible, data_archiving_presumed_in_conformity, access_control_rigorous_at_governance_and_contract_layers, rigorous_access_control_presumed_in_conformity, consistent_with_data_sharing_agreement_terms, consistency_presumed_in_conformity, eu_declaration_of_conformity_issued]).

query_citations(data_space_participant, not_applicable, [cite(eu_reg_2023_2854_art_33_1)]).
query_citations(data_space_participant, essential_requirements_not_met, [cite(eu_reg_2023_2854_art_33_1), cite(eu_reg_2023_2854_art_33_1_a), cite(eu_reg_2023_2854_art_33_1_b), cite(eu_reg_2023_2854_art_33_1_c), cite(eu_reg_2023_2854_art_33_1_d), cite(eu_reg_2023_2854_art_33_3), cite(eu_reg_2023_2854_art_33_8)]).
query_citations(data_space_participant, essential_requirements_met, [cite(eu_reg_2023_2854_art_33_1), cite(eu_reg_2023_2854_art_33_1_a), cite(eu_reg_2023_2854_art_33_1_b), cite(eu_reg_2023_2854_art_33_1_c), cite(eu_reg_2023_2854_art_33_1_d), cite(eu_reg_2023_2854_art_33_3), cite(eu_reg_2023_2854_art_33_8)]).
query_citations(smart_contract_requirements, not_applicable, [cite(eu_reg_2023_2854_art_2_39), cite(eu_reg_2023_2854_art_36_1)]).
query_citations(smart_contract_requirements, essential_requirements_not_met, [cite(eu_reg_2023_2854_art_36_1), cite(eu_reg_2023_2854_art_36_1_a), cite(eu_reg_2023_2854_art_36_1_b), cite(eu_reg_2023_2854_art_36_1_c), cite(eu_reg_2023_2854_art_36_1_d), cite(eu_reg_2023_2854_art_36_1_e), cite(eu_reg_2023_2854_art_36_4), cite(eu_reg_2023_2854_art_36_9)]).
query_citations(smart_contract_requirements, essential_requirements_met, [cite(eu_reg_2023_2854_art_36_1), cite(eu_reg_2023_2854_art_36_1_a), cite(eu_reg_2023_2854_art_36_1_b), cite(eu_reg_2023_2854_art_36_1_c), cite(eu_reg_2023_2854_art_36_1_d), cite(eu_reg_2023_2854_art_36_1_e), cite(eu_reg_2023_2854_art_36_4), cite(eu_reg_2023_2854_art_36_9)]).
query_citations(smart_contract_conformity, not_applicable, [cite(eu_reg_2023_2854_art_2_39), cite(eu_reg_2023_2854_art_36_1), cite(eu_reg_2023_2854_art_36_2)]).
query_citations(smart_contract_conformity, conformity_duties_not_met, [cite(eu_reg_2023_2854_art_36_2), cite(eu_reg_2023_2854_art_36_3)]).
query_citations(smart_contract_conformity, conformity_duties_met, [cite(eu_reg_2023_2854_art_36_2), cite(eu_reg_2023_2854_art_36_3)]).

referral_citation(data_space_participant, participant_in_data_space, cite(eu_reg_2023_2854_art_33_1)).
referral_citation(data_space_participant, dataset_sufficiently_described, cite(eu_reg_2023_2854_art_33_1_a)).
referral_citation(data_space_participant, data_structures_description_consistent, cite(eu_reg_2023_2854_art_33_1_b)).
referral_citation(data_space_participant, access_means_sufficiently_described, cite(eu_reg_2023_2854_art_33_1_c)).
referral_citation(smart_contract_requirements, program_is_smart_contract, cite(eu_reg_2023_2854_art_2_39)).
referral_citation(smart_contract_requirements, very_high_degree_of_robustness, cite(eu_reg_2023_2854_art_36_1_a)).
referral_citation(smart_contract_requirements, termination_and_interruption_safe, cite(eu_reg_2023_2854_art_36_1_b)).
referral_citation(smart_contract_requirements, access_control_rigorous_at_governance_and_contract_layers, cite(eu_reg_2023_2854_art_36_1_d)).
referral_citation(smart_contract_requirements, consistent_with_data_sharing_agreement_terms, cite(eu_reg_2023_2854_art_36_1_e)).
referral_citation(smart_contract_conformity, program_is_smart_contract, cite(eu_reg_2023_2854_art_2_39)).
referral_citation(smart_contract_conformity, very_high_degree_of_robustness, cite(eu_reg_2023_2854_art_36_1_a)).
referral_citation(smart_contract_conformity, termination_and_interruption_safe, cite(eu_reg_2023_2854_art_36_1_b)).
referral_citation(smart_contract_conformity, access_control_rigorous_at_governance_and_contract_layers, cite(eu_reg_2023_2854_art_36_1_d)).
referral_citation(smart_contract_conformity, consistent_with_data_sharing_agreement_terms, cite(eu_reg_2023_2854_art_36_1_e)).

data_space_point_unmet_formula(dataset_description, every([key_false(dataset_sufficiently_described), key_false(dataset_description_presumed_in_conformity)])) :-
    implements(eu_reg_2023_2854_art_33_1_a),
    implements(eu_reg_2023_2854_art_33_3),
    implements(eu_reg_2023_2854_art_33_8).
data_space_point_unmet_formula(data_structures_description, every([some([key_false(data_structures_description_publicly_available), key_false(data_structures_description_consistent)]), key_false(data_structures_description_presumed_in_conformity)])) :-
    implements(eu_reg_2023_2854_art_33_1_b),
    implements(eu_reg_2023_2854_art_33_3),
    implements(eu_reg_2023_2854_art_33_8).
data_space_point_unmet_formula(access_means_description, every([key_false(access_means_sufficiently_described), key_false(access_means_description_presumed_in_conformity)])) :-
    implements(eu_reg_2023_2854_art_33_1_c),
    implements(eu_reg_2023_2854_art_33_3),
    implements(eu_reg_2023_2854_art_33_8).
data_space_point_unmet_formula(automated_execution_interoperability, every([key_true(participant_uses_automated_agreement_execution_tools), key_false(automated_execution_interoperability_means_provided), key_false(automated_execution_interoperability_presumed_in_conformity)])) :-
    implements(eu_reg_2023_2854_art_33_1_d),
    implements(eu_reg_2023_2854_art_33_3),
    implements(eu_reg_2023_2854_art_33_8).

smart_contract_point(robustness_and_access_control, cite(eu_reg_2023_2854_art_36_1_a)).
smart_contract_point(safe_termination_and_interruption, cite(eu_reg_2023_2854_art_36_1_b)).
smart_contract_point(data_archiving_and_continuity, cite(eu_reg_2023_2854_art_36_1_c)).
smart_contract_point(rigorous_access_control, cite(eu_reg_2023_2854_art_36_1_d)).
smart_contract_point(consistency_with_agreement, cite(eu_reg_2023_2854_art_36_1_e)).

smart_contract_point_unmet_formula(robustness_and_access_control, every([some([key_false(access_control_mechanisms_designed), key_false(very_high_degree_of_robustness)]), key_false(robustness_and_access_control_presumed_in_conformity)])) :-
    implements(eu_reg_2023_2854_art_36_1_a),
    implements(eu_reg_2023_2854_art_36_4),
    implements(eu_reg_2023_2854_art_36_9).
smart_contract_point_unmet_formula(safe_termination_and_interruption, every([some([key_false(termination_mechanism_exists), key_false(internal_reset_stop_or_interrupt_functions_included), key_false(termination_and_interruption_safe)]), key_false(safe_termination_presumed_in_conformity)])) :-
    implements(eu_reg_2023_2854_art_36_1_b),
    implements(eu_reg_2023_2854_art_36_4),
    implements(eu_reg_2023_2854_art_36_9).
smart_contract_point_unmet_formula(data_archiving_and_continuity, every([key_false(archiving_of_transactional_data_logic_and_code_possible), key_false(data_archiving_presumed_in_conformity)])) :-
    implements(eu_reg_2023_2854_art_36_1_c),
    implements(eu_reg_2023_2854_art_36_4),
    implements(eu_reg_2023_2854_art_36_9).
smart_contract_point_unmet_formula(rigorous_access_control, every([key_false(access_control_rigorous_at_governance_and_contract_layers), key_false(rigorous_access_control_presumed_in_conformity)])) :-
    implements(eu_reg_2023_2854_art_36_1_d),
    implements(eu_reg_2023_2854_art_36_4),
    implements(eu_reg_2023_2854_art_36_9).
smart_contract_point_unmet_formula(consistency_with_agreement, every([key_false(consistent_with_data_sharing_agreement_terms), key_false(consistency_presumed_in_conformity)])) :-
    implements(eu_reg_2023_2854_art_36_1_e),
    implements(eu_reg_2023_2854_art_36_4),
    implements(eu_reg_2023_2854_art_36_9).

requirements_unmet_formula(some(Formulas)) :-
    implements(eu_reg_2023_2854_art_36_1),
    findall(Formula, (smart_contract_point(PointId, _), smart_contract_point_unmet_formula(PointId, Formula)), Formulas).

smart_contract_scope_formula([key_true(program_is_smart_contract), key_true(smart_contract_used_to_execute_agreement_to_make_data_available)]) :-
    implements(eu_reg_2023_2854_art_2_39),
    implements(eu_reg_2023_2854_art_36_1).

query_root(data_space_participant, [key_true(participant_in_data_space), key_true(participant_offers_data_or_data_services_to_other_participants), some([DatasetUnmet, StructuresUnmet, AccessUnmet, AutomationUnmet])]) :-
    implements(eu_reg_2023_2854_art_33_1),
    implements(eu_reg_2023_2854_art_2_40),
    implements(eu_reg_2023_2854_art_2_42),
    implements(eu_reg_2023_2854_art_2_43),
    data_space_point_unmet_formula(dataset_description, DatasetUnmet),
    data_space_point_unmet_formula(data_structures_description, StructuresUnmet),
    data_space_point_unmet_formula(access_means_description, AccessUnmet),
    data_space_point_unmet_formula(automated_execution_interoperability, AutomationUnmet).
query_root(smart_contract_requirements, [IsSmartContract, UsedForData, Unmet]) :-
    implements(eu_reg_2023_2854_art_36_1),
    smart_contract_scope_formula([IsSmartContract, UsedForData]),
    requirements_unmet_formula(Unmet).
query_root(smart_contract_conformity, [IsSmartContract, UsedForData, key_true(responsible_person_identified), key_true(conformity_assessment_performed), Unmet, key_true(eu_declaration_of_conformity_issued)]) :-
    implements(eu_reg_2023_2854_art_36_2),
    implements(eu_reg_2023_2854_art_36_3),
    smart_contract_scope_formula([IsSmartContract, UsedForData]),
    requirements_unmet_formula(Unmet).

query_result(data_space_participant, [InDataSpace, Offers, Unmet], Result) :-
    implements(eu_reg_2023_2854_art_33_1),
    truth_and(InDataSpace, Offers, Applies),
    participant_result(Applies, Unmet, Result).
query_result(smart_contract_requirements, [IsSmartContract, UsedForData, Unmet], Result) :-
    implements(eu_reg_2023_2854_art_36_1),
    truth_and(IsSmartContract, UsedForData, Applies),
    requirements_result(Applies, Unmet, Result).
query_result(smart_contract_conformity, [IsSmartContract, UsedForData, Responsible, Assessed, Unmet, Declared], Result) :-
    implements(eu_reg_2023_2854_art_36_2),
    truth_and(IsSmartContract, UsedForData, InScope),
    truth_and(InScope, Responsible, Applies),
    conformity_result(Applies, Assessed, Unmet, Declared, Result).

participant_result(false, _, not_applicable) :-
    implements(eu_reg_2023_2854_art_33_1).
participant_result(true, true, essential_requirements_not_met) :-
    implements(eu_reg_2023_2854_art_33_1).
participant_result(true, false, essential_requirements_met) :-
    implements(eu_reg_2023_2854_art_33_1).

requirements_result(false, _, not_applicable) :-
    implements(eu_reg_2023_2854_art_2_39).
requirements_result(true, true, essential_requirements_not_met) :-
    implements(eu_reg_2023_2854_art_36_1).
requirements_result(true, false, essential_requirements_met) :-
    implements(eu_reg_2023_2854_art_36_1).

conformity_result(false, _, _, _, not_applicable) :-
    implements(eu_reg_2023_2854_art_36_2).
conformity_result(true, false, _, _, conformity_duties_not_met) :-
    implements(eu_reg_2023_2854_art_36_2).
conformity_result(true, true, Unmet, Declared, Result) :-
    implements(eu_reg_2023_2854_art_36_2),
    declaration_result(Unmet, Declared, Result).

declaration_result(false, false, conformity_duties_not_met) :-
    implements(eu_reg_2023_2854_art_36_2).
declaration_result(true, true, conformity_duties_not_met) :-
    implements(eu_reg_2023_2854_art_36_3).
declaration_result(false, true, conformity_duties_met) :-
    implements(eu_reg_2023_2854_art_36_2).
declaration_result(true, false, conformity_duties_met) :-
    implements(eu_reg_2023_2854_art_36_2).

query_status(Query, Profile, Result, Citations) :-
    query_keys(Query, InputKeys),
    profile_states(InputKeys, Profile, States),
    query_answer_set(Query, States, AnswerSet),
    settled_status(AnswerSet, Query, States, Result, Citations).

profile_states([], _, []).
profile_states([InputKey|InputKeys], Profile, [InputKey - State|States]) :-
    key_profile_state(Profile, InputKey, State),
    profile_states(InputKeys, Profile, States).

key_profile_state(Profile, InputKey, absent) :-
    profile_lacks(Profile, InputKey).
key_profile_state(Profile, InputKey, State) :-
    profile_has(Profile, InputKey),
    profile_get(Profile, InputKey, Value),
    value_state(Value, State).

value_state(true, known(true)).
value_state(false, known(false)).
value_state(unsure, unsure).

state_value(known(Value), Value).
state_value(unsure, unsure).

free_state(absent).
free_state(unsure).

settled_status([Result], Query, _, Result, Citations) :-
    query_citations(Query, Result, Citations).
settled_status([_, _|_], Query, States, Result, []) :-
    open_status(Query, States, Result).

open_status(Query, States, Result) :-
    findall(InputKey, member(InputKey - absent, States), Absents),
    first_named(Query, States, Absents, Absents, Named),
    named_status(Named, Query, States, Absents, Result).

named_status(found(InputKey), _, _, _, indeterminate([InputKey])).
named_status(none, Query, States, Absents, Result) :-
    first_mattering(Query, States, Absents, Mattering),
    fallback_status(Mattering, Query, States, Result).

fallback_status(found(InputKey), _, _, indeterminate([InputKey])).
fallback_status(none, Query, States, needs_legal_review(open_textured(InputKey, Citation), [inputs_relied_on(Pairs)])) :-
    findall(UnsureKey, member(UnsureKey - unsure, States), Unsures),
    first_mattering(Query, States, Unsures, found(InputKey)),
    referral_citation(Query, InputKey, Citation),
    findall(PairKey - PairValue, (member(PairKey - State, States), state_value(State, PairValue)), Pairs).

first_named(_, _, [], _, none).
first_named(Query, States, [InputKey|InputKeys], Absents, Named) :-
    key_relevant_t(Query, States, InputKey, Matters),
    named_if_matters(Matters, Query, States, InputKey, InputKeys, Absents, Named).

named_if_matters(false, Query, States, _, InputKeys, Absents, Named) :-
    first_named(Query, States, InputKeys, Absents, Named).
named_if_matters(true, Query, States, InputKey, InputKeys, Absents, Named) :-
    behind_any_t(Query, States, InputKey, Absents, Behind),
    named_if_free(Behind, Query, States, InputKey, InputKeys, Absents, Named).

named_if_free(false, _, _, InputKey, _, _, found(InputKey)).
named_if_free(true, Query, States, _, InputKeys, Absents, Named) :-
    first_named(Query, States, InputKeys, Absents, Named).

first_mattering(_, _, [], none).
first_mattering(Query, States, [InputKey|InputKeys], Mattering) :-
    key_relevant_t(Query, States, InputKey, Matters),
    mattering_if(Matters, Query, States, InputKey, InputKeys, Mattering).

mattering_if(true, _, _, InputKey, _, found(InputKey)).
mattering_if(false, Query, States, _, InputKeys, Mattering) :-
    first_mattering(Query, States, InputKeys, Mattering).

behind_any_t(_, _, _, [], false).
behind_any_t(Query, States, InputKey, [OtherKey|OtherKeys], Truth) :-
    OtherKey == InputKey,
    behind_any_t(Query, States, InputKey, OtherKeys, Truth).
behind_any_t(Query, States, InputKey, [OtherKey|OtherKeys], Truth) :-
    OtherKey \== InputKey,
    behind_t(Query, States, InputKey, OtherKey, OtherTruth),
    behind_any_rest(OtherTruth, Query, States, InputKey, OtherKeys, Truth).

behind_any_rest(true, _, _, _, _, true).
behind_any_rest(false, Query, States, InputKey, OtherKeys, Truth) :-
    behind_any_t(Query, States, InputKey, OtherKeys, Truth).

behind_t(Query, States, InputKey, OtherKey, Truth) :-
    set_state(States, InputKey, known(true), KeyTrueStates),
    set_state(States, InputKey, known(false), KeyFalseStates),
    key_relevant_t(Query, KeyTrueStates, OtherKey, OtherForTrue),
    key_relevant_t(Query, KeyFalseStates, OtherKey, OtherForFalse),
    truth_and(OtherForTrue, OtherForFalse, OtherAlways),
    behind_rest(OtherAlways, Query, States, InputKey, OtherKey, Truth).

behind_rest(false, _, _, _, _, false).
behind_rest(true, Query, States, InputKey, OtherKey, Truth) :-
    set_state(States, OtherKey, known(true), OtherTrueStates),
    set_state(States, OtherKey, known(false), OtherFalseStates),
    key_relevant_t(Query, OtherTrueStates, InputKey, KeyForTrue),
    key_relevant_t(Query, OtherFalseStates, InputKey, KeyForFalse),
    truth_differs(KeyForTrue, KeyForFalse, Truth).

set_state([], _, _, []).
set_state([Entry - _|Remaining], InputKey, State, [InputKey - State|Remaining]) :-
    Entry == InputKey.
set_state([Entry - OldState|Remaining], InputKey, State, [Entry - OldState|NewRemaining]) :-
    Entry \== InputKey,
    set_state(Remaining, InputKey, State, NewRemaining).

query_answer_set(Query, States, AnswerSet) :-
    query_root(Query, Children),
    children_ranges(Children, States, Ranges),
    maplist(range_values, Ranges, ValueLists),
    findall(Result, (maplist(member, Values, ValueLists), query_result(Query, Values, Result)), Results),
    sort(Results, AnswerSet).

key_relevant_t(Query, States, InputKey, Truth) :-
    query_root(Query, Children),
    children_ranges(Children, States, Ranges),
    maplist(range_values, Ranges, ValueLists),
    nth0(Index, Children, Child),
    formula_mentions(Child, InputKey),
    root_sensitive_t(Query, ValueLists, Index, RootTruth),
    formula_sensitive_t(Child, States, InputKey, FormulaTruth),
    truth_and(RootTruth, FormulaTruth, Truth).

root_sensitive_t(Query, ValueLists, Index, Truth) :-
    replace_at(Index, ValueLists, [true], OtherLists),
    findall(TrueResult - FalseResult, (maplist(member, Values, OtherLists), replace_at(Index, Values, false, FalseValues), query_result(Query, Values, TrueResult), query_result(Query, FalseValues, FalseResult)), ResultPairs),
    some_pair_differs_t(ResultPairs, Truth).

some_pair_differs_t([], false).
some_pair_differs_t([First - Second|ResultPairs], Truth) :-
    First == Second,
    some_pair_differs_t(ResultPairs, Truth).
some_pair_differs_t([First - Second|_], true) :-
    First \== Second.

formula_sensitive_t(key_true(InputKey), _, InputKey, true).
formula_sensitive_t(key_false(InputKey), _, InputKey, true).
formula_sensitive_t(every(Children), States, InputKey, Truth) :-
    select(Child, Children, Siblings),
    formula_mentions(Child, InputKey),
    children_ranges(Siblings, States, Ranges),
    maplist(range_parts, Ranges, CanTrues, _),
    truths_all(CanTrues, SiblingsAllow),
    formula_sensitive_t(Child, States, InputKey, ChildTruth),
    truth_and(SiblingsAllow, ChildTruth, Truth).
formula_sensitive_t(some(Children), States, InputKey, Truth) :-
    select(Child, Children, Siblings),
    formula_mentions(Child, InputKey),
    children_ranges(Siblings, States, Ranges),
    maplist(range_parts, Ranges, _, CanFalses),
    truths_all(CanFalses, SiblingsAllow),
    formula_sensitive_t(Child, States, InputKey, ChildTruth),
    truth_and(SiblingsAllow, ChildTruth, Truth).

formula_mentions(key_true(InputKey), InputKey).
formula_mentions(key_false(InputKey), InputKey).
formula_mentions(every(Children), InputKey) :-
    member(Child, Children),
    formula_mentions(Child, InputKey).
formula_mentions(some(Children), InputKey) :-
    member(Child, Children),
    formula_mentions(Child, InputKey).

formula_range(key_true(InputKey), States, possible(CanTrue, CanFalse)) :-
    member(InputKey - State, States),
    state_range(State, CanTrue, CanFalse).
formula_range(key_false(InputKey), States, possible(CanTrue, CanFalse)) :-
    member(InputKey - State, States),
    state_range(State, CanFalse, CanTrue).
formula_range(every(Children), States, possible(CanTrue, CanFalse)) :-
    children_ranges(Children, States, Ranges),
    maplist(range_parts, Ranges, CanTrues, CanFalses),
    truths_all(CanTrues, CanTrue),
    truths_any(CanFalses, CanFalse).
formula_range(some(Children), States, possible(CanTrue, CanFalse)) :-
    children_ranges(Children, States, Ranges),
    maplist(range_parts, Ranges, CanTrues, CanFalses),
    truths_any(CanTrues, CanTrue),
    truths_all(CanFalses, CanFalse).

state_range(known(true), true, false).
state_range(known(false), false, true).
state_range(absent, true, true).
state_range(unsure, true, true).

children_ranges([], _, []).
children_ranges([Child|Children], States, [Range|Ranges]) :-
    formula_range(Child, States, Range),
    children_ranges(Children, States, Ranges).

range_parts(possible(CanTrue, CanFalse), CanTrue, CanFalse).

range_values(possible(true, true), [true, false]).
range_values(possible(true, false), [true]).
range_values(possible(false, true), [false]).

replace_at(0, [_|Remaining], Value, [Value|Remaining]).
replace_at(Index, [First|Remaining], Value, [First|NewRemaining]) :-
    succ(Previous, Index),
    replace_at(Previous, Remaining, Value, NewRemaining).

truths_all([], true).
truths_all([Truth|Truths], Result) :-
    truths_all(Truths, Later),
    truth_and(Truth, Later, Result).

truths_any([], false).
truths_any([Truth|Truths], Result) :-
    truths_any(Truths, Later),
    truth_or(Truth, Later, Result).

truth_and(true, Truth, Truth).
truth_and(false, _, false).

truth_or(true, _, true).
truth_or(false, Truth, Truth).

truth_differs(true, true, false).
truth_differs(true, false, true).
truth_differs(false, true, true).
truth_differs(false, false, false).

decide_data_act_interoperability_smart_contracts(Profile, data_act_interoperability_smart_contracts_verdict(Status, Citations)) :-
    smart_contract_essential_requirements_status(Profile, Result, Citations),
    facade_status(Result, Status).

facade_status(essential_requirements_met, eligible).
facade_status(essential_requirements_not_met, ineligible).
facade_status(not_applicable, not_applicable).
facade_status(indeterminate(MissingKeys), indeterminate(MissingKeys)).
facade_status(needs_legal_review(Reason, Context), needs_legal_review(Reason, Context)).
facade_status(input_problems(Problems), input_problems(Problems)).

data_act_interoperability_smart_contracts_status(Profile, Status) :-
    decide_data_act_interoperability_smart_contracts(Profile, data_act_interoperability_smart_contracts_verdict(Status, _Citations)).

data_act_interoperability_smart_contracts_checklist(Profile, Items) :-
    data_act_interoperability_smart_contracts_input_problems(Profile, Problems),
    checklist_for(Problems, Profile, Items).

checklist_for([First|Others], _, [item(profile, unmet(input_problems([First|Others])), cite(eu_reg_2023_2854_art_36_1))]).
checklist_for([], Profile, [item(scope, ScopeStatus, cite(eu_reg_2023_2854_art_2_39))|PointItems]) :-
    query_keys(smart_contract_requirements, InputKeys),
    profile_states(InputKeys, Profile, States),
    smart_contract_scope_formula(ScopeChildren),
    scope_item_status(every(ScopeChildren), States, ScopeStatus),
    findall(item(PointId, PointStatus, Citation), (smart_contract_point(PointId, Citation), point_item_status(PointId, States, PointStatus)), PointItems).

scope_item_status(Formula, States, Status) :-
    formula_range(Formula, States, Range),
    formula_free_keys(Formula, States, FreeKeys),
    scope_range_status(Range, FreeKeys, Status).

scope_range_status(possible(true, false), _, met).
scope_range_status(possible(false, true), _, unmet(outside_scope)).
scope_range_status(possible(true, true), FreeKeys, unknown(FreeKeys)).

point_item_status(PointId, States, Status) :-
    smart_contract_point_unmet_formula(PointId, Formula),
    formula_range(Formula, States, Range),
    formula_free_keys(Formula, States, FreeKeys),
    point_range_status(Range, FreeKeys, Status).

point_range_status(possible(true, false), _, unmet(essential_requirement_not_met)).
point_range_status(possible(false, true), _, met).
point_range_status(possible(true, true), FreeKeys, unknown(FreeKeys)).

formula_free_keys(Formula, States, FreeKeys) :-
    findall(InputKey, (formula_mentions(Formula, InputKey), member(InputKey - State, States), free_state(State)), FreeKeys).

data_act_interoperability_smart_contracts_decision_resolvable(Profile) :-
    decide_data_act_interoperability_smart_contracts(Profile, _Verdict).

test(an_unreadable_profile_is_refused_first) :-
    data_space_participant_requirements_status(not_a_list, Result, Citations),
    Result == input_problems([wrong_type(profile)]),
    Citations == [].
test(a_person_outside_a_data_space_is_not_applicable) :-
    data_space_participant_requirements_status([attribute(participant_in_data_space, false)], Result, Citations),
    Result == not_applicable,
    Citations == [cite(eu_reg_2023_2854_art_33_1)].
test(presumptions_meet_every_data_space_point) :-
    Profile = [attribute(participant_in_data_space, true), attribute(participant_offers_data_or_data_services_to_other_participants, true), attribute(dataset_description_presumed_in_conformity, true), attribute(data_structures_description_presumed_in_conformity, true), attribute(access_means_description_presumed_in_conformity, true), attribute(automated_execution_interoperability_presumed_in_conformity, true)],
    data_space_participant_requirements_status(Profile, Result, _),
    Result == essential_requirements_met.
test(one_unmet_point_settles_not_met) :-
    Profile = [attribute(participant_in_data_space, true), attribute(participant_offers_data_or_data_services_to_other_participants, true), attribute(dataset_sufficiently_described, false), attribute(dataset_description_presumed_in_conformity, false)],
    data_space_participant_requirements_status(Profile, Result, _),
    Result == essential_requirements_not_met.
test(a_key_behind_another_absent_key_is_not_named) :-
    Profile = [attribute(participant_in_data_space, true), attribute(participant_offers_data_or_data_services_to_other_participants, true), attribute(data_structures_description_publicly_available, true), attribute(data_structures_description_consistent, true), attribute(access_means_description_presumed_in_conformity, true), attribute(participant_uses_automated_agreement_execution_tools, true), attribute(automated_execution_interoperability_presumed_in_conformity, false)],
    data_space_participant_requirements_status(Profile, Result, Citations),
    Result == indeterminate([automated_execution_interoperability_means_provided]),
    Citations == [].
test(an_empty_profile_asks_for_the_first_smart_contract_key) :-
    smart_contract_essential_requirements_status([], Result, Citations),
    Result == indeterminate([program_is_smart_contract]),
    Citations == [].
test(an_unsure_judgement_settled_by_another_key) :-
    Profile = [attribute(program_is_smart_contract, unsure), attribute(smart_contract_used_to_execute_agreement_to_make_data_available, false)],
    smart_contract_essential_requirements_status(Profile, Result, Citations),
    Result == not_applicable,
    Citations == [cite(eu_reg_2023_2854_art_2_39), cite(eu_reg_2023_2854_art_36_1)].
test(an_unsure_smart_contract_goes_to_a_lawyer) :-
    Profile = [attribute(program_is_smart_contract, unsure), attribute(smart_contract_used_to_execute_agreement_to_make_data_available, true), attribute(robustness_and_access_control_presumed_in_conformity, true), attribute(safe_termination_presumed_in_conformity, true), attribute(data_archiving_presumed_in_conformity, true), attribute(rigorous_access_control_presumed_in_conformity, true), attribute(consistency_presumed_in_conformity, true)],
    smart_contract_essential_requirements_status(Profile, Result, Citations),
    Result == needs_legal_review(open_textured(program_is_smart_contract, cite(eu_reg_2023_2854_art_2_39)), [inputs_relied_on([program_is_smart_contract - unsure, smart_contract_used_to_execute_agreement_to_make_data_available - true, robustness_and_access_control_presumed_in_conformity - true, safe_termination_presumed_in_conformity - true, data_archiving_presumed_in_conformity - true, rigorous_access_control_presumed_in_conformity - true, consistency_presumed_in_conformity - true])]),
    Citations == [].
test(no_assessment_settles_conformity_not_met) :-
    Profile = [attribute(program_is_smart_contract, true), attribute(smart_contract_used_to_execute_agreement_to_make_data_available, true), attribute(responsible_person_identified, true), attribute(conformity_assessment_performed, false)],
    smart_contract_conformity_duties_status(Profile, Result, Citations),
    Result == conformity_duties_not_met,
    Citations == [cite(eu_reg_2023_2854_art_36_2), cite(eu_reg_2023_2854_art_36_3)].
test(requirements_presumed_and_declared_meet_the_duties) :-
    Profile = [attribute(program_is_smart_contract, true), attribute(smart_contract_used_to_execute_agreement_to_make_data_available, true), attribute(responsible_person_identified, true), attribute(conformity_assessment_performed, true), attribute(robustness_and_access_control_presumed_in_conformity, true), attribute(safe_termination_presumed_in_conformity, true), attribute(data_archiving_presumed_in_conformity, true), attribute(rigorous_access_control_presumed_in_conformity, true), attribute(consistency_presumed_in_conformity, true), attribute(eu_declaration_of_conformity_issued, true)],
    smart_contract_conformity_duties_status(Profile, Result, _),
    Result == conformity_duties_met.
test(unmet_requirements_without_declaration_meet_the_duties) :-
    Profile = [attribute(program_is_smart_contract, true), attribute(smart_contract_used_to_execute_agreement_to_make_data_available, true), attribute(responsible_person_identified, true), attribute(conformity_assessment_performed, true), attribute(archiving_of_transactional_data_logic_and_code_possible, false), attribute(data_archiving_presumed_in_conformity, false), attribute(eu_declaration_of_conformity_issued, false)],
    smart_contract_conformity_duties_status(Profile, Result, _),
    Result == conformity_duties_met.
test(unmet_requirements_with_declaration_do_not_meet_the_duties) :-
    Profile = [attribute(program_is_smart_contract, true), attribute(smart_contract_used_to_execute_agreement_to_make_data_available, true), attribute(responsible_person_identified, true), attribute(conformity_assessment_performed, true), attribute(archiving_of_transactional_data_logic_and_code_possible, false), attribute(data_archiving_presumed_in_conformity, false), attribute(eu_declaration_of_conformity_issued, true)],
    smart_contract_conformity_duties_status(Profile, Result, _),
    Result == conformity_duties_not_met.
test(every_query_gives_exactly_one_solution) :-
    findall(Result - Citations, smart_contract_conformity_duties_status([], Result, Citations), Answers),
    length(Answers, 1),
    findall(Result - Citations, data_space_participant_requirements_status([], Result, Citations), DataSpaceAnswers),
    length(DataSpaceAnswers, 1).
test(the_facade_maps_met_to_eligible) :-
    Profile = [attribute(program_is_smart_contract, true), attribute(smart_contract_used_to_execute_agreement_to_make_data_available, true), attribute(robustness_and_access_control_presumed_in_conformity, true), attribute(safe_termination_presumed_in_conformity, true), attribute(data_archiving_presumed_in_conformity, true), attribute(rigorous_access_control_presumed_in_conformity, true), attribute(consistency_presumed_in_conformity, true)],
    data_act_interoperability_smart_contracts_status(Profile, Status),
    Status == eligible.
test(the_checklist_marks_presumed_points_met) :-
    Profile = [attribute(program_is_smart_contract, true), attribute(smart_contract_used_to_execute_agreement_to_make_data_available, true), attribute(robustness_and_access_control_presumed_in_conformity, true), attribute(safe_termination_presumed_in_conformity, true), attribute(data_archiving_presumed_in_conformity, true), attribute(rigorous_access_control_presumed_in_conformity, true), attribute(consistency_presumed_in_conformity, true)],
    data_act_interoperability_smart_contracts_checklist(Profile, Items),
    member(item(scope, met, _), Items),
    member(item(data_archiving_and_continuity, met, _), Items),
    length(Items, 6).

test(presumed_points_are_not_unmet, fail) :-
    Profile = [attribute(participant_in_data_space, true), attribute(participant_offers_data_or_data_services_to_other_participants, true), attribute(dataset_description_presumed_in_conformity, true), attribute(data_structures_description_presumed_in_conformity, true), attribute(access_means_description_presumed_in_conformity, true), attribute(automated_execution_interoperability_presumed_in_conformity, true)],
    data_space_participant_requirements_status(Profile, essential_requirements_not_met, _).
