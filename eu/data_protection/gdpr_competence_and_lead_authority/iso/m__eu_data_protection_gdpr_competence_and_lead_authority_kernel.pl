% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_competence_and_lead_authority_kernel, [gdpr_competence_and_lead_authority_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

gdpr_competence_and_lead_authority_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [gdpr_applies, processing_by_body_acting_on_article_6_1_c_or_e, member_state_concerned, cross_border_processing, main_or_single_establishment_member_state, seized_authority_member_state, subject_matter_relates_only_to_establishment_in_seized_member_state, substantially_affects_data_subjects_only_in_seized_member_state, lead_authority_decision, interlocutor_member_state],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(gdpr_applies, scope_answer).
key_type(processing_by_body_acting_on_article_6_1_c_or_e, boolean).
key_type(member_state_concerned, member_state).
key_type(cross_border_processing, cross_border_answer).
key_type(main_or_single_establishment_member_state, establishment_state).
key_type(seized_authority_member_state, member_state).
key_type(subject_matter_relates_only_to_establishment_in_seized_member_state, judgement).
key_type(substantially_affects_data_subjects_only_in_seized_member_state, judgement).
key_type(lead_authority_decision, lead_decision).
key_type(interlocutor_member_state, member_state).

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
attribute_t(Element, T) :-
    nonvar(Element),
    Element = attribute(Key, _),
    attribute_key_t(Key, T).
attribute_t(Element, false) :-
    nonvar(Element),
    Element \= attribute(_, _).

attribute_key_t(Key, true) :-
    var(Key).
attribute_key_t(Key, T) :-
    nonvar(Key),
    term_variables(Key, Variables),
    no_variables_t(Variables, T).

no_variables_t([], true).
no_variables_t([_|_], false).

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

in_type_t(scope_answer, Value, T) :-
    in_type_t(enum([applies, does_not_apply]), Value, T).
in_type_t(member_state, Value, T) :-
    in_type_t(enum([austria, belgium, bulgaria, croatia, cyprus, czechia, denmark, estonia, finland, france, germany, greece, hungary, ireland, italy, latvia, lithuania, luxembourg, malta, netherlands, poland, portugal, romania, slovakia, slovenia, spain, sweden]), Value, T).
in_type_t(cross_border_answer, Value, T) :-
    in_type_t(enum([met, not_met]), Value, T).
in_type_t(establishment_state, Value, T) :-
    in_type_t(enum([austria, belgium, bulgaria, croatia, cyprus, czechia, denmark, estonia, finland, france, germany, greece, hungary, ireland, italy, latvia, lithuania, luxembourg, malta, netherlands, poland, portugal, romania, slovakia, slovenia, spain, sweden, no_main_or_single_establishment_identified]), Value, T).
in_type_t(judgement, Value, T) :-
    in_type_t(one_of([boolean, enum([unsure])]), Value, T).
in_type_t(lead_decision, Value, T) :-
    in_type_t(enum([decided_to_handle, decided_not_to_handle, not_yet_decided]), Value, T).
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

test(a_well_formed_profile_has_no_problem) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(gdpr_applies, applies), attribute(main_or_single_establishment_member_state, ireland)], []).
test(an_empty_profile_has_no_problem) :-
    gdpr_competence_and_lead_authority_input_problems([], []).
test(an_unbound_profile_is_not_an_attribute_list) :-
    gdpr_competence_and_lead_authority_input_problems(_, [wrong_type(profile)]).
test(a_compound_key_holding_a_variable_is_not_an_attribute) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(f(_), a), attribute(nope, b)], [wrong_type(profile)]).
test(a_ground_compound_key_is_unknown) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(f(a), b)], [unknown_key(f(a))]).
test(a_duplicate_key_is_never_also_wrong_type) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(gdpr_applies, applies), attribute(gdpr_applies, true)], [duplicate_key(gdpr_applies)]).
test(a_non_member_state_is_wrong_type) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(interlocutor_member_state, norway)], [wrong_type(interlocutor_member_state)]).
test(no_establishment_is_wrong_type_for_the_seized_key) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(seized_authority_member_state, no_main_or_single_establishment_identified)], [wrong_type(seized_authority_member_state)]).
test(unsure_is_wrong_type_for_the_crisp_key) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(processing_by_body_acting_on_article_6_1_c_or_e, unsure)], [wrong_type(processing_by_body_acting_on_article_6_1_c_or_e)]).
test(two_unbound_keys_are_two_unknown_keys) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(First, a), attribute(Second, b)], Problems),
    Problems = [unknown_key(NamedFirst), unknown_key(NamedSecond)],
    NamedFirst == First,
    NamedSecond == Second.

test(a_well_formed_profile_is_not_refused, fail) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(gdpr_applies, applies)], [_|_]).
