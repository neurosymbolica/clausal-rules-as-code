% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_kernel, [dora_incident_report_deadlines_input_problems/2, dora_incident_report_deadlines_calendar_date_t/2, dora_incident_report_deadlines_month_length/3]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

dora_incident_report_deadlines_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [entity_excluded_from_weekend_relief, competent_authority_decision_notified, bank_holidays],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(entity_excluded_from_weekend_relief, fact).
key_type(competent_authority_decision_notified, fact).
key_type(bank_holidays, holiday_list).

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

in_type_t(fact, Value, T) :-
    in_type_t(boolean, Value, T).
in_type_t(holiday_list, Value, T) :-
    in_type_t(list(date), Value, T).
in_type_t(boolean, Value, T) :-
    memberd_t(Value, [true, false], T).
in_type_t(date, Value, T) :-
    calendar_date_t(Value, T).
in_type_t(list(Type), Value, T) :-
    list_in_type_t(Value, Type, T).

truth_and(true, T, T).
truth_and(false, _, false).

list_in_type_t(Value, _, true) :-
    Value == [].
list_in_type_t([Element|Elements], Type, T) :-
    in_type_t(Type, Element, ElementInType),
    list_in_type_t(Elements, Type, ElementsInType),
    truth_and(ElementInType, ElementsInType, T).
list_in_type_t(Value, _, false) :-
    Value \== [],
    Value \= [_|_].

integer_t(Value, true) :-
    integer(Value).
integer_t(Value, false) :-
    float(Value).
integer_t(Value, false) :-
    atom(Value).
integer_t(Value, false) :-
    compound(Value).

dora_incident_report_deadlines_calendar_date_t(Value, T) :-
    value_in_type_t(date, Value, T).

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
    between_t(1, 9999, Year, IsYear),
    year_day_t(IsYear, Year, Month, DayNumber, T).

year_day_t(false, _, _, _, false).
year_day_t(true, Year, Month, DayNumber, T) :-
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

dora_incident_report_deadlines_month_length(Year, Month, Length) :-
    month_length(Year, Month, Length).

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

test(a_well_formed_profile_has_no_problem) :-
    findall(Problems, dora_incident_report_deadlines_input_problems([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, true), attribute(bank_holidays, [date(2025, 4, 21), date(2025, 12, 25)])], Problems), Answers),
    Answers == [[]].
test(an_empty_profile_has_no_problem) :-
    dora_incident_report_deadlines_input_problems([], Problems),
    Problems == [].
test(an_empty_holiday_list_is_well_typed) :-
    dora_incident_report_deadlines_input_problems([attribute(bank_holidays, [])], Problems),
    Problems == [].
test(an_element_that_is_not_an_attribute) :-
    dora_incident_report_deadlines_input_problems([foo], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_not_an_attribute_list) :-
    findall(Problems, dora_incident_report_deadlines_input_problems(_, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_partial_profile_is_not_an_attribute_list) :-
    dora_incident_report_deadlines_input_problems([attribute(bank_holidays, [])|_], Problems),
    Problems == [wrong_type(profile)].
test(a_duplicate_key_reads_no_value) :-
    findall(Problems, dora_incident_report_deadlines_input_problems([attribute(bank_holidays, x), attribute(bank_holidays, x)], Problems), Answers),
    Answers == [[duplicate_key(bank_holidays)]].
test(problems_in_contract_order_then_unknown_keys) :-
    dora_incident_report_deadlines_input_problems([attribute(colour, red), attribute(bank_holidays, [x]), attribute(entity_excluded_from_weekend_relief, yes), attribute(colour, blue)], Problems),
    Problems == [wrong_type(entity_excluded_from_weekend_relief), wrong_type(bank_holidays), unknown_key(colour)].
test(two_distinct_unbound_keys_are_two_unknown_keys) :-
    dora_incident_report_deadlines_input_problems([attribute(First, 1), attribute(Second, 2), attribute(First, 3)], Problems),
    Problems == [unknown_key(First), unknown_key(Second)].
test(an_unbound_holiday_is_wrong_type) :-
    dora_incident_report_deadlines_input_problems([attribute(bank_holidays, [_])], Problems),
    Problems == [wrong_type(bank_holidays)].
test(a_partial_holiday_list_is_wrong_type) :-
    dora_incident_report_deadlines_input_problems([attribute(bank_holidays, [date(2025, 1, 1)|_])], Problems),
    Problems == [wrong_type(bank_holidays)].
test(an_unbound_fact_value_is_wrong_type) :-
    dora_incident_report_deadlines_input_problems([attribute(competent_authority_decision_notified, _)], Problems),
    Problems == [wrong_type(competent_authority_decision_notified)].
test(a_real_leap_day_is_a_date) :-
    dora_incident_report_deadlines_calendar_date_t(date(2028, 2, 29), true).
test(an_unbound_date_is_not_a_date) :-
    findall(T, dora_incident_report_deadlines_calendar_date_t(_, T), Answers),
    Answers == [false].
test(an_atom_is_not_a_date) :-
    dora_incident_report_deadlines_calendar_date_t(foo, false).
test(february_in_a_leap_year) :-
    dora_incident_report_deadlines_month_length(2028, 2, 29).
test(february_in_a_century_year) :-
    dora_incident_report_deadlines_month_length(2100, 2, 28).
test(february_in_a_four_century_year) :-
    dora_incident_report_deadlines_month_length(2000, 2, 29).
test(january_of_the_year_ten_thousand) :-
    dora_incident_report_deadlines_month_length(10000, 1, 31).

test(a_real_date_is_not_false, fail) :-
    dora_incident_report_deadlines_calendar_date_t(date(2025, 3, 8), false).
