% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_cross_border_transfer_kernel, [pipl_cross_border_transfer_input_problems/2, key_absent/2, key_true/2, key_false/2, key_unsure/2, key_not_true/2, key_not_false/2, relied_pairs/3]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).

pipl_cross_border_transfer_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [pinned_text_in_force_at_provision, decides_purposes_and_means, processing_in_china, personal_information_of_individuals_in_china, offers_products_or_services_to_individuals_in_china, analyses_or_evaluates_individuals_in_china, other_case_prescribed_by_law, collected_or_generated_in_china, critical_information_infrastructure_operator, reaches_prescribed_quantity, security_assessment_passed, security_assessment_dispensed_with, protection_certification_obtained, standard_contract_concluded, other_prescribed_condition_met, treaty_conditions_followed, individuals_informed_of_transfer_matters, separate_consent_obtained, necessary_measures_taken, recipient_is_foreign_judicial_or_enforcement_body, stored_in_china, competent_authority_approved, recipient_on_restriction_list],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(pinned_text_in_force_at_provision, boolean).
key_type(decides_purposes_and_means, judgement).
key_type(processing_in_china, boolean).
key_type(personal_information_of_individuals_in_china, boolean).
key_type(offers_products_or_services_to_individuals_in_china, judgement).
key_type(analyses_or_evaluates_individuals_in_china, judgement).
key_type(other_case_prescribed_by_law, boolean).
key_type(collected_or_generated_in_china, boolean).
key_type(critical_information_infrastructure_operator, boolean).
key_type(reaches_prescribed_quantity, boolean).
key_type(security_assessment_passed, boolean).
key_type(security_assessment_dispensed_with, boolean).
key_type(protection_certification_obtained, boolean).
key_type(standard_contract_concluded, boolean).
key_type(other_prescribed_condition_met, boolean).
key_type(treaty_conditions_followed, boolean).
key_type(individuals_informed_of_transfer_matters, judgement).
key_type(separate_consent_obtained, judgement).
key_type(necessary_measures_taken, judgement).
key_type(recipient_is_foreign_judicial_or_enforcement_body, boolean).
key_type(stored_in_china, boolean).
key_type(competent_authority_approved, boolean).
key_type(recipient_on_restriction_list, boolean).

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
    known_key_t(Key, Known, IsKnown),
    name_unknown_key(IsKnown, Key, Known, Elements, Problems).

known_key_t(_, [], false).
known_key_t(Key, [KnownKey|_], true) :-
    KnownKey == Key.
known_key_t(Key, [KnownKey|KnownKeys], T) :-
    KnownKey \== Key,
    known_key_t(Key, KnownKeys, T).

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

key_absent(Profile, Key) :-
    profile_lacks(Profile, Key).

key_true(Profile, Key) :-
    profile_get(Profile, Key, true).

key_false(Profile, Key) :-
    profile_get(Profile, Key, false).

key_unsure(Profile, Key) :-
    profile_get(Profile, Key, unsure).

key_not_true(Profile, Key) :-
    profile_lacks(Profile, Key).
key_not_true(Profile, Key) :-
    profile_get(Profile, Key, false).
key_not_true(Profile, Key) :-
    profile_get(Profile, Key, unsure).

key_not_false(Profile, Key) :-
    profile_lacks(Profile, Key).
key_not_false(Profile, Key) :-
    profile_get(Profile, Key, true).
key_not_false(Profile, Key) :-
    profile_get(Profile, Key, unsure).

relied_pairs([], _, []).
relied_pairs([Key|Keys], Profile, [Key - Value|Pairs]) :-
    profile_get(Profile, Key, Value),
    relied_pairs(Keys, Profile, Pairs).
relied_pairs([Key|Keys], Profile, Pairs) :-
    profile_lacks(Profile, Key),
    relied_pairs(Keys, Profile, Pairs).

test(an_empty_profile_has_no_problem) :-
    pipl_cross_border_transfer_input_problems([], Problems),
    Problems == [].
test(a_well_formed_profile_has_no_problem) :-
    pipl_cross_border_transfer_input_problems([attribute(pinned_text_in_force_at_provision, true), attribute(decides_purposes_and_means, unsure)], Problems),
    Problems == [].
test(an_unbound_profile_is_not_an_attribute_list) :-
    pipl_cross_border_transfer_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_not_an_attribute_list) :-
    pipl_cross_border_transfer_input_problems([attribute(stored_in_china, true)|_], Problems),
    Problems == [wrong_type(profile)].
test(a_foreign_element_is_not_an_attribute_list) :-
    pipl_cross_border_transfer_input_problems([attribute(stored_in_china, true), stored_in_china], Problems),
    Problems == [wrong_type(profile)].
test(problems_come_in_contract_order_then_unknown_keys) :-
    pipl_cross_border_transfer_input_problems([attribute(processing_in_china, maybe), attribute(security_assessment_passed, true), attribute(security_assessment_passed, false), attribute(recipient_country, usa), attribute(recipient_country, usa)], Problems),
    Problems == [wrong_type(processing_in_china), duplicate_key(security_assessment_passed), unknown_key(recipient_country)].
test(a_crisp_key_is_not_unsure) :-
    pipl_cross_border_transfer_input_problems([attribute(stored_in_china, unsure)], Problems),
    Problems == [wrong_type(stored_in_china)].
test(an_unbound_value_is_a_wrong_type) :-
    pipl_cross_border_transfer_input_problems([attribute(stored_in_china, _)], Problems),
    Problems == [wrong_type(stored_in_china)].
test(an_unbound_key_is_an_unknown_key_as_given) :-
    pipl_cross_border_transfer_input_problems([attribute(Key, true)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(the_input_check_has_one_solution) :-
    findall(Problems, pipl_cross_border_transfer_input_problems([attribute(stored_in_china, true)], Problems), Solutions),
    Solutions == [[]].
test(the_pairs_keep_present_keys_in_order) :-
    relied_pairs([individuals_informed_of_transfer_matters, separate_consent_obtained], [attribute(separate_consent_obtained, unsure)], Pairs),
    Pairs == [separate_consent_obtained - unsure].
