% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_act_interoperability_smart_contracts_kernel, [data_act_interoperability_smart_contracts_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

data_act_interoperability_smart_contracts_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [participant_in_data_space, participant_offers_data_or_data_services_to_other_participants, dataset_sufficiently_described, dataset_description_presumed_in_conformity, data_structures_description_publicly_available, data_structures_description_consistent, data_structures_description_presumed_in_conformity, access_means_sufficiently_described, access_means_description_presumed_in_conformity, participant_uses_automated_agreement_execution_tools, automated_execution_interoperability_means_provided, automated_execution_interoperability_presumed_in_conformity, program_is_smart_contract, smart_contract_used_to_execute_agreement_to_make_data_available, responsible_person_identified, conformity_assessment_performed, access_control_mechanisms_designed, very_high_degree_of_robustness, robustness_and_access_control_presumed_in_conformity, termination_mechanism_exists, internal_reset_stop_or_interrupt_functions_included, termination_and_interruption_safe, safe_termination_presumed_in_conformity, archiving_of_transactional_data_logic_and_code_possible, data_archiving_presumed_in_conformity, access_control_rigorous_at_governance_and_contract_layers, rigorous_access_control_presumed_in_conformity, consistent_with_data_sharing_agreement_terms, consistency_presumed_in_conformity, eu_declaration_of_conformity_issued],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(participant_in_data_space, judgement).
key_type(participant_offers_data_or_data_services_to_other_participants, boolean).
key_type(dataset_sufficiently_described, judgement).
key_type(dataset_description_presumed_in_conformity, boolean).
key_type(data_structures_description_publicly_available, boolean).
key_type(data_structures_description_consistent, judgement).
key_type(data_structures_description_presumed_in_conformity, boolean).
key_type(access_means_sufficiently_described, judgement).
key_type(access_means_description_presumed_in_conformity, boolean).
key_type(participant_uses_automated_agreement_execution_tools, boolean).
key_type(automated_execution_interoperability_means_provided, boolean).
key_type(automated_execution_interoperability_presumed_in_conformity, boolean).
key_type(program_is_smart_contract, judgement).
key_type(smart_contract_used_to_execute_agreement_to_make_data_available, boolean).
key_type(responsible_person_identified, boolean).
key_type(conformity_assessment_performed, boolean).
key_type(access_control_mechanisms_designed, boolean).
key_type(very_high_degree_of_robustness, judgement).
key_type(robustness_and_access_control_presumed_in_conformity, boolean).
key_type(termination_mechanism_exists, boolean).
key_type(internal_reset_stop_or_interrupt_functions_included, boolean).
key_type(termination_and_interruption_safe, judgement).
key_type(safe_termination_presumed_in_conformity, boolean).
key_type(archiving_of_transactional_data_logic_and_code_possible, boolean).
key_type(data_archiving_presumed_in_conformity, boolean).
key_type(access_control_rigorous_at_governance_and_contract_layers, judgement).
key_type(rigorous_access_control_presumed_in_conformity, boolean).
key_type(consistent_with_data_sharing_agreement_terms, judgement).
key_type(consistency_presumed_in_conformity, boolean).
key_type(eu_declaration_of_conformity_issued, boolean).

attribute_list_t(Term, false) :-
    var(Term).
attribute_list_t(Term, true) :-
    Term == [].
attribute_list_t(Term, T) :-
    nonvar(Term),
    Term = [Element|Elements],
    attribute_t(Element, ElementIsAttribute),
    attribute_list_t(Elements, ElementsAreAttributes),
    truth_and(ElementIsAttribute, ElementsAreAttributes, T).
attribute_list_t(Term, false) :-
    nonvar(Term),
    Term \== [],
    Term \= [_|_].

attribute_t(Element, false) :-
    var(Element).
attribute_t(Element, true) :-
    nonvar(Element),
    Element = attribute(_, _).
attribute_t(Element, false) :-
    nonvar(Element),
    Element \= attribute(_, _).

unknown_keys([], _, []).
unknown_keys([attribute(Key, _)|Elements], Known, Problems) :-
    known_t(Key, Known, IsKnown),
    name_unknown_key(IsKnown, Key, Known, Elements, Problems).

known_t(_, [], false).
known_t(Key, [Known|_], true) :-
    Known == Key.
known_t(Key, [Known|Knowns], T) :-
    Known \== Key,
    known_t(Key, Knowns, T).

name_unknown_key(true, _, Known, Elements, Problems) :-
    unknown_keys(Elements, Known, Problems).
name_unknown_key(false, Key, Known, Elements, [unknown_key(Key)|Problems]) :-
    unknown_keys(Elements, [Key|Known], Problems).

key_problems([], _, Problems, Problems).
key_problems([Key|Keys], Profile, LaterProblems, Problems) :-
    key_type(Key, Type),
    key_occurrences(Profile, Key, Occurrences),
    key_problems(Keys, Profile, LaterProblems, KeyProblems),
    name_key_problem(Occurrences, Key, Type, Profile, KeyProblems, Problems).

key_occurrences([], _, none).
key_occurrences([attribute(ElementKey, _)|Elements], Key, Occurrences) :-
    ElementKey == Key,
    key_occurrences(Elements, Key, RestOccurrences),
    one_more_occurrence(RestOccurrences, Occurrences).
key_occurrences([attribute(ElementKey, _)|Elements], Key, Occurrences) :-
    ElementKey \== Key,
    key_occurrences(Elements, Key, Occurrences).

one_more_occurrence(none, one).
one_more_occurrence(one, many).
one_more_occurrence(many, many).

name_key_problem(none, _, _, _, Problems, Problems).
name_key_problem(many, Key, _, _, Problems, [duplicate_key(Key)|Problems]).
name_key_problem(one, Key, Type, Profile, KeyProblems, Problems) :-
    values_in_type_t(Profile, Key, Type, InType),
    name_wrong_type(InType, Key, KeyProblems, Problems).

name_wrong_type(true, _, Problems, Problems).
name_wrong_type(false, Key, Problems, [wrong_type(Key)|Problems]).

values_in_type_t([], _, _, true).
values_in_type_t([attribute(ElementKey, Value)|Elements], Key, Type, T) :-
    ElementKey == Key,
    value_in_type_t(Type, Value, ValueInType),
    values_in_type_t(Elements, Key, Type, RestInType),
    truth_and(ValueInType, RestInType, T).
values_in_type_t([attribute(ElementKey, _)|Elements], Key, Type, T) :-
    ElementKey \== Key,
    values_in_type_t(Elements, Key, Type, T).

value_in_type_t(Type, Value, T) :-
    term_variables(Value, Variables),
    ground_value_in_type_t(Variables, Type, Value, T).

ground_value_in_type_t([_|_], _, _, false).
ground_value_in_type_t([], Type, Value, T) :-
    in_type_t(Type, Value, T).

in_type_t(judgement, Value, T) :-
    in_type_t(one_of([boolean, enum([unsure])]), Value, T).
in_type_t(boolean, Value, T) :-
    memberd_t(Value, [true, false], T).
in_type_t(enum(Values), Value, T) :-
    memberd_t(Value, Values, T).
in_type_t(one_of(Types), Value, T) :-
    in_some_type_t(Types, Value, T).

truth_and(true, T, T).
truth_and(false, _, false).

in_some_type_t([], _, false).
in_some_type_t([Type|Types], Value, T) :-
    in_type_t(Type, Value, InType),
    in_some_type_t(Types, Value, InAnother),
    truth_or(InType, InAnother, T).

truth_or(true, _, true).
truth_or(false, T, T).
