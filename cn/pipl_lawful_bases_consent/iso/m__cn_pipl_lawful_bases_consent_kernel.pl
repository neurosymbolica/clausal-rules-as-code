% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_lawful_bases_consent_kernel, [pipl_lawful_bases_consent_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

pipl_lawful_bases_consent_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [pinned_text_in_force_at_processing, consent_obtained, necessary_for_contract_or_human_resources, necessary_for_statutory_duty_or_obligation, necessary_for_public_health_or_emergency_protection, news_reporting_within_reasonable_scope, information_disclosed_by_individual_or_lawfully, disclosed_information_within_reasonable_scope, other_case_prescribed_by_law, consent_fully_informed, consent_voluntary, consent_explicit, purposes_methods_or_categories_changed, consent_obtained_again_after_change, convenient_withdrawal_method_provided, service_refused_over_consent, processing_necessary_for_service, confidentiality_or_no_notice_prescribed_by_law, emergency_prevents_timely_notice, notice_given_before_processing, notice_covers_listed_matters, notice_prominent_clear_and_truthful, notified_matters_changed, changes_notified, notice_given_by_processing_rules, processing_rules_public_and_easy_to_consult, individual_under_fourteen, sensitive_personal_information, specific_purpose_for_sensitive_information, sufficient_necessity_for_sensitive_information, strict_protection_measures_taken, separate_consent_obtained, written_consent_prescribed_by_law, written_consent_obtained, necessity_and_impact_notified, guardian_consent_obtained, dedicated_processing_rules_adopted],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(pinned_text_in_force_at_processing, boolean).
key_type(consent_obtained, boolean).
key_type(necessary_for_contract_or_human_resources, judgement).
key_type(necessary_for_statutory_duty_or_obligation, judgement).
key_type(necessary_for_public_health_or_emergency_protection, judgement).
key_type(news_reporting_within_reasonable_scope, judgement).
key_type(information_disclosed_by_individual_or_lawfully, boolean).
key_type(disclosed_information_within_reasonable_scope, judgement).
key_type(other_case_prescribed_by_law, boolean).
key_type(consent_fully_informed, judgement).
key_type(consent_voluntary, judgement).
key_type(consent_explicit, judgement).
key_type(purposes_methods_or_categories_changed, boolean).
key_type(consent_obtained_again_after_change, boolean).
key_type(convenient_withdrawal_method_provided, judgement).
key_type(service_refused_over_consent, boolean).
key_type(processing_necessary_for_service, judgement).
key_type(confidentiality_or_no_notice_prescribed_by_law, boolean).
key_type(emergency_prevents_timely_notice, boolean).
key_type(notice_given_before_processing, boolean).
key_type(notice_covers_listed_matters, judgement).
key_type(notice_prominent_clear_and_truthful, judgement).
key_type(notified_matters_changed, boolean).
key_type(changes_notified, boolean).
key_type(notice_given_by_processing_rules, boolean).
key_type(processing_rules_public_and_easy_to_consult, judgement).
key_type(individual_under_fourteen, boolean).
key_type(sensitive_personal_information, judgement).
key_type(specific_purpose_for_sensitive_information, judgement).
key_type(sufficient_necessity_for_sensitive_information, judgement).
key_type(strict_protection_measures_taken, judgement).
key_type(separate_consent_obtained, judgement).
key_type(written_consent_prescribed_by_law, boolean).
key_type(written_consent_obtained, boolean).
key_type(necessity_and_impact_notified, judgement).
key_type(guardian_consent_obtained, boolean).
key_type(dedicated_processing_rules_adopted, boolean).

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
