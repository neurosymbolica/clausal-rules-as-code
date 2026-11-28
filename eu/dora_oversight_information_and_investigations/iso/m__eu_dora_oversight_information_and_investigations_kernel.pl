% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_oversight_information_and_investigations_kernel, [dora_oversight_information_and_investigations_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

dora_oversight_information_and_investigations_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [provider_designated_as_critical, oversight_activity, exercise_location, oversight_objectives_not_attainable_in_union, third_country_premises_serve_union_financial_entities, lead_overseer_deems_third_country_inspection_necessary, third_country_inspection_directly_related_to_union_services, provider_consents_to_third_country_inspection, third_country_authority_notified_and_not_objecting, oversight_act, act_refers_to_article_37_as_legal_basis, act_states_purpose, act_specifies_information_required, act_sets_time_limit, act_informs_no_obligation_to_provide_information, act_specifies_subject_matter_and_purpose, act_fixes_inspection_start_date, act_indicates_periodic_penalty_payments, act_indicates_right_of_appeal_and_court_review, act_indicates_legal_remedies_and_court_review, simple_request_for_information_received, voluntary_reply_given, decision_to_supply_information_received, investigation_decision_received, on_site_inspection_decision_received, information_time_limit_last_day, information_supply, information_supplied_on, on_site_inspection_planned, notice_impossible_due_to_emergency_or_crisis, notice_would_make_inspection_ineffective, provider_opposes_ordered_inspection, recommendations_adopted, investigation_or_inspection_completed_on, assessment_date],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(provider_designated_as_critical, boolean).
key_type(oversight_activity, oversight_activity).
key_type(exercise_location, exercise_location).
key_type(oversight_objectives_not_attainable_in_union, boolean).
key_type(third_country_premises_serve_union_financial_entities, boolean).
key_type(lead_overseer_deems_third_country_inspection_necessary, boolean).
key_type(third_country_inspection_directly_related_to_union_services, boolean).
key_type(provider_consents_to_third_country_inspection, boolean).
key_type(third_country_authority_notified_and_not_objecting, boolean).
key_type(oversight_act, oversight_act).
key_type(act_refers_to_article_37_as_legal_basis, boolean).
key_type(act_states_purpose, boolean).
key_type(act_specifies_information_required, boolean).
key_type(act_sets_time_limit, boolean).
key_type(act_informs_no_obligation_to_provide_information, boolean).
key_type(act_specifies_subject_matter_and_purpose, boolean).
key_type(act_fixes_inspection_start_date, boolean).
key_type(act_indicates_periodic_penalty_payments, boolean).
key_type(act_indicates_right_of_appeal_and_court_review, boolean).
key_type(act_indicates_legal_remedies_and_court_review, boolean).
key_type(simple_request_for_information_received, boolean).
key_type(voluntary_reply_given, boolean).
key_type(decision_to_supply_information_received, boolean).
key_type(investigation_decision_received, boolean).
key_type(on_site_inspection_decision_received, boolean).
key_type(information_time_limit_last_day, date).
key_type(information_supply, information_supply).
key_type(information_supplied_on, date).
key_type(on_site_inspection_planned, boolean).
key_type(notice_impossible_due_to_emergency_or_crisis, boolean).
key_type(notice_would_make_inspection_ineffective, boolean).
key_type(provider_opposes_ordered_inspection, boolean).
key_type(recommendations_adopted, boolean).
key_type(investigation_or_inspection_completed_on, date).
key_type(assessment_date, date).

input_year_minimum(1900).

input_year_maximum(2199).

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

in_type_t(oversight_activity, Value, T) :-
    in_type_t(enum([information_request, general_investigation, inspection]), Value, T).
in_type_t(exercise_location, Value, T) :-
    in_type_t(enum([union, third_country]), Value, T).
in_type_t(oversight_act, Value, T) :-
    in_type_t(enum([simple_information_request, information_decision, investigation_authorisation, investigation_decision, inspection_authorisation, inspection_decision]), Value, T).
in_type_t(information_supply, Value, T) :-
    in_type_t(enum([complete, incomplete, not_supplied]), Value, T).
in_type_t(boolean, Value, T) :-
    memberd_t(Value, [true, false], T).
in_type_t(date, Value, T) :-
    calendar_date_t(Value, T).
in_type_t(enum(Values), Value, T) :-
    memberd_t(Value, Values, T).

truth_and(true, T, T).
truth_and(false, _, false).

integer_t(Value, true) :-
    integer(Value).
integer_t(Value, false) :-
    float(Value).
integer_t(Value, false) :-
    atom(Value).
integer_t(Value, false) :-
    compound(Value).

calendar_date_t(date(Year, Month, DayNumber), T) :-
    integer_t(Year, YearIsInteger),
    integer_t(Month, MonthIsInteger),
    integer_t(DayNumber, DayNumberIsInteger),
    truth_and(YearIsInteger, MonthIsInteger, YearAndMonthAreIntegers),
    truth_and(YearAndMonthAreIntegers, DayNumberIsInteger, AllAreIntegers),
    calendar_day_t(AllAreIntegers, Year, Month, DayNumber, T).
calendar_date_t(Value, false) :-
    Value \= date(_, _, _).

calendar_day_t(false, _, _, _, false).
calendar_day_t(true, Year, Month, DayNumber, T) :-
    input_year_minimum(MinimumYear),
    input_year_maximum(MaximumYear),
    between_t(MinimumYear, MaximumYear, Year, IsInputYear),
    input_year_day_t(IsInputYear, Year, Month, DayNumber, T).

input_year_day_t(false, _, _, _, false).
input_year_day_t(true, Year, Month, DayNumber, T) :-
    between_t(1, 12, Month, IsMonth),
    day_of_month_t(IsMonth, Year, Month, DayNumber, T).

day_of_month_t(false, _, _, _, false).
day_of_month_t(true, Year, Month, DayNumber, T) :-
    month_length(Year, Month, Length),
    between_t(1, Length, DayNumber, T).

between_t(Lowest, Highest, Number, true) :-
    Number >= Lowest,
    Number =< Highest.
between_t(Lowest, _, Number, false) :-
    Number < Lowest.
between_t(_, Highest, Number, false) :-
    Number > Highest.

month_length(_, 1, 31).
month_length(Year, 2, Length) :-
    leap_year_t(Year, IsLeapYear),
    february_length(IsLeapYear, Length).
month_length(_, 3, 31).
month_length(_, 4, 30).
month_length(_, 5, 31).
month_length(_, 6, 30).
month_length(_, 7, 31).
month_length(_, 8, 31).
month_length(_, 9, 30).
month_length(_, 10, 31).
month_length(_, 11, 30).
month_length(_, 12, 31).

february_length(true, 29).
february_length(false, 28).

leap_year_t(Year, IsLeapYear) :-
    FourYearRemainder is Year mod 4,
    CenturyRemainder is Year mod 100,
    FourCenturyRemainder is Year mod 400,
    gregorian_leap_year_t(FourYearRemainder, CenturyRemainder, FourCenturyRemainder, IsLeapYear).

gregorian_leap_year_t(_, _, 0, true).
gregorian_leap_year_t(0, CenturyRemainder, _, true) :-
    CenturyRemainder =\= 0.
gregorian_leap_year_t(_, 0, FourCenturyRemainder, false) :-
    FourCenturyRemainder =\= 0.
gregorian_leap_year_t(FourYearRemainder, _, _, false) :-
    FourYearRemainder =\= 0.

test(an_empty_profile_has_no_problem) :-
    dora_oversight_information_and_investigations_input_problems([], []).
test(a_good_date_has_no_problem) :-
    dora_oversight_information_and_investigations_input_problems([attribute(assessment_date, date(2026, 2, 28))], []).
test(a_year_before_1900_is_wrong_type) :-
    dora_oversight_information_and_investigations_input_problems([attribute(assessment_date, date(1899, 12, 31))], [wrong_type(assessment_date)]).
test(a_year_after_2199_is_wrong_type) :-
    dora_oversight_information_and_investigations_input_problems([attribute(assessment_date, date(2200, 1, 1))], [wrong_type(assessment_date)]).
test(the_bounding_years_are_input_years) :-
    dora_oversight_information_and_investigations_input_problems([attribute(assessment_date, date(1900, 1, 1)), attribute(information_supplied_on, date(2199, 12, 31))], []).
test(february_29_in_a_common_year_is_wrong_type) :-
    dora_oversight_information_and_investigations_input_problems([attribute(assessment_date, date(2025, 2, 29))], [wrong_type(assessment_date)]).
test(unsure_is_wrong_type) :-
    dora_oversight_information_and_investigations_input_problems([attribute(provider_designated_as_critical, unsure)], [wrong_type(provider_designated_as_critical)]).
test(a_duplicate_is_named_once) :-
    dora_oversight_information_and_investigations_input_problems([attribute(provider_designated_as_critical, true), attribute(provider_designated_as_critical, 7)], [duplicate_key(provider_designated_as_critical)]).
test(an_unknown_key_comes_last) :-
    dora_oversight_information_and_investigations_input_problems([attribute(colour, 15), attribute(oversight_act, nonsense)], [wrong_type(oversight_act), unknown_key(colour)]).
test(an_unbound_profile_is_not_an_attribute_list) :-
    dora_oversight_information_and_investigations_input_problems(_, [wrong_type(profile)]).
