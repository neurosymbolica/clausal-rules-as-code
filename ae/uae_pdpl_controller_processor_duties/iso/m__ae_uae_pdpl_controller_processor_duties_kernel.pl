% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_controller_processor_duties_kernel, [uae_pdpl_controller_processor_duties_input_problems/2, uae_pdpl_controller_processor_duties_key_presence/3, uae_pdpl_controller_processor_duties_present_pairs/3]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).

uae_pdpl_controller_processor_duties_key_presence(Profile, Key, given(Value)) :-
    profile_get(Profile, Key, Value).
uae_pdpl_controller_processor_duties_key_presence(Profile, Key, not_given) :-
    profile_lacks(Profile, Key).

uae_pdpl_controller_processor_duties_present_pairs(_, [], []).
uae_pdpl_controller_processor_duties_present_pairs(Profile, [Key|Keys], Pairs) :-
    uae_pdpl_controller_processor_duties_key_presence(Profile, Key, Presence),
    uae_pdpl_controller_processor_duties_present_pairs(Profile, Keys, LaterPairs),
    presence_pairs(Presence, Key, LaterPairs, Pairs).

presence_pairs(given(Value), Key, LaterPairs, [Key - Value|LaterPairs]).
presence_pairs(not_given, _, LaterPairs, LaterPairs).

uae_pdpl_controller_processor_duties_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [processing_would_cause_high_level_risk_through_new_technologies_or_volume_of_data, processing_involves_systematic_and_comprehensive_assessment_of_sensitive_personal_data, processing_on_large_volume_of_sensitive_personal_data, processing_uses_modern_technologies_posing_high_risk_to_privacy_and_confidentiality, processing_includes_systematic_automated_assessment_of_personal_aspects_with_legal_or_serious_effects, assessment_explains_processing_operations_and_purpose, assessment_evaluates_necessity_and_suitability_for_purpose, assessment_evaluates_risks_to_privacy_and_confidentiality, assessment_gives_measures_to_reduce_risks, record_gives_controller_data, record_gives_processor_data, data_protection_officer_appointed, record_gives_data_protection_officer_data, record_describes_categories_of_personal_data, record_gives_persons_authorised_to_access, record_gives_processing_times_limits_and_scope, record_gives_erasure_modification_and_processing_mechanism, record_gives_purpose_of_processing, record_gives_cross_border_movement_and_processing_data, record_gives_information_security_and_processing_measures, security_measures_ensure_highest_standard_suitable_for_risks, security_measures_include_encryption_and_pseudonymisation, security_measures_ensure_continuous_confidentiality_safety_accuracy_and_flexibility, security_measures_ensure_timely_retrieval_and_access_after_failure, security_measures_ensure_testing_and_evaluation_of_effectiveness],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(processing_would_cause_high_level_risk_through_new_technologies_or_volume_of_data, judgement).
key_type(processing_involves_systematic_and_comprehensive_assessment_of_sensitive_personal_data, judgement).
key_type(processing_on_large_volume_of_sensitive_personal_data, judgement).
key_type(processing_uses_modern_technologies_posing_high_risk_to_privacy_and_confidentiality, judgement).
key_type(processing_includes_systematic_automated_assessment_of_personal_aspects_with_legal_or_serious_effects, judgement).
key_type(assessment_explains_processing_operations_and_purpose, boolean).
key_type(assessment_evaluates_necessity_and_suitability_for_purpose, boolean).
key_type(assessment_evaluates_risks_to_privacy_and_confidentiality, boolean).
key_type(assessment_gives_measures_to_reduce_risks, boolean).
key_type(record_gives_controller_data, boolean).
key_type(record_gives_processor_data, boolean).
key_type(data_protection_officer_appointed, boolean).
key_type(record_gives_data_protection_officer_data, boolean).
key_type(record_describes_categories_of_personal_data, boolean).
key_type(record_gives_persons_authorised_to_access, boolean).
key_type(record_gives_processing_times_limits_and_scope, boolean).
key_type(record_gives_erasure_modification_and_processing_mechanism, boolean).
key_type(record_gives_purpose_of_processing, boolean).
key_type(record_gives_cross_border_movement_and_processing_data, boolean).
key_type(record_gives_information_security_and_processing_measures, boolean).
key_type(security_measures_ensure_highest_standard_suitable_for_risks, judgement).
key_type(security_measures_include_encryption_and_pseudonymisation, boolean).
key_type(security_measures_ensure_continuous_confidentiality_safety_accuracy_and_flexibility, boolean).
key_type(security_measures_ensure_timely_retrieval_and_access_after_failure, boolean).
key_type(security_measures_ensure_testing_and_evaluation_of_effectiveness, boolean).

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

test(an_empty_profile_has_no_problem) :-
    uae_pdpl_controller_processor_duties_input_problems([], Problems),
    Problems == [].
test(a_non_list_profile_is_wrong_type) :-
    uae_pdpl_controller_processor_duties_input_problems(not_a_list, Problems),
    Problems == [wrong_type(profile)].
test(a_crisp_key_given_unsure_is_wrong_type) :-
    uae_pdpl_controller_processor_duties_input_problems([attribute(record_gives_controller_data, unsure)], Problems),
    Problems == [wrong_type(record_gives_controller_data)].
test(a_judgement_given_unsure_is_well_formed) :-
    uae_pdpl_controller_processor_duties_input_problems([attribute(processing_on_large_volume_of_sensitive_personal_data, unsure)], Problems),
    Problems == [].
test(present_pairs_keep_only_present_keys_in_given_order) :-
    uae_pdpl_controller_processor_duties_present_pairs([attribute(record_gives_processor_data, false), attribute(record_gives_controller_data, true)], [record_gives_controller_data, data_protection_officer_appointed, record_gives_processor_data], Pairs),
    Pairs == [record_gives_controller_data - true, record_gives_processor_data - false].
test(an_absent_key_is_not_given) :-
    uae_pdpl_controller_processor_duties_key_presence([attribute(record_gives_controller_data, true)], data_protection_officer_appointed, not_given).

test(an_absent_key_is_not_given_a_value, fail) :-
    uae_pdpl_controller_processor_duties_key_presence([attribute(record_gives_controller_data, true)], data_protection_officer_appointed, given(_)).
