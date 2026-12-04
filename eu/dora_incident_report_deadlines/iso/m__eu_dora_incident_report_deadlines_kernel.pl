% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_kernel, [dora_incident_report_deadlines_input_problems/2, dora_incident_report_deadlines_argument_problems/2]).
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

dora_incident_report_deadlines_argument_problems([], []).
dora_incident_report_deadlines_argument_problems([Check|Checks], Problems) :-
    argument_check(Check, CheckProblems),
    dora_incident_report_deadlines_argument_problems(Checks, LaterProblems),
    append(CheckProblems, LaterProblems, Problems).

argument_check(date_argument(ArgumentName, ArgumentValue), Problems) :-
    value_in_type_t(date, ArgumentValue, InType),
    argument_problem(InType, ArgumentName, Problems).
argument_check(hour_argument(ArgumentName, ArgumentValue), Problems) :-
    clock_field_range(hour, Lowest, Highest),
    bounded_integer_value_t(ArgumentValue, Lowest, Highest, InType),
    argument_problem(InType, ArgumentName, Problems).
argument_check(minute_argument(ArgumentName, ArgumentValue), Problems) :-
    clock_field_range(minute, Lowest, Highest),
    bounded_integer_value_t(ArgumentValue, Lowest, Highest, InType),
    argument_problem(InType, ArgumentName, Problems).

clock_field_range(hour, 0, 23).
clock_field_range(minute, 0, 59).

bounded_integer_value_t(Value, Lowest, Highest, T) :-
    term_variables(Value, Variables),
    ground_bounded_integer_t(Variables, Value, Lowest, Highest, T).

ground_bounded_integer_t([_|_], _, _, _, false).
ground_bounded_integer_t([], Value, Lowest, Highest, T) :-
    integer_t(Value, IsInteger),
    integer_in_range_t(IsInteger, Value, Lowest, Highest, T).

integer_in_range_t(false, _, _, _, false).
integer_in_range_t(true, Value, Lowest, Highest, T) :-
    between_t(Lowest, Highest, Value, T).

argument_problem(true, _, []).
argument_problem(false, ArgumentName, [wrong_type(ArgumentName)]).

test(an_empty_profile_has_no_problem) :-
    dora_incident_report_deadlines_input_problems([], []).
test(a_full_profile_has_no_problem) :-
    dora_incident_report_deadlines_input_problems([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, true), attribute(bank_holidays, [date(2025, 12, 25), date(2025, 12, 25)])], []).
test(a_non_list_is_not_a_profile) :-
    dora_incident_report_deadlines_input_problems(profile, [wrong_type(profile)]).
test(an_unbound_profile_is_not_a_profile) :-
    dora_incident_report_deadlines_input_problems(_, [wrong_type(profile)]).
test(a_repeated_key_is_a_duplicate_only) :-
    dora_incident_report_deadlines_input_problems([attribute(bank_holidays, []), attribute(bank_holidays, wrong)], [duplicate_key(bank_holidays)]).
test(a_non_boolean_fact_is_wrong_type) :-
    dora_incident_report_deadlines_input_problems([attribute(entity_excluded_from_weekend_relief, yes)], [wrong_type(entity_excluded_from_weekend_relief)]).
test(a_non_day_holiday_is_wrong_type) :-
    dora_incident_report_deadlines_input_problems([attribute(bank_holidays, [date(2025, 2, 29)])], [wrong_type(bank_holidays)]).
test(a_leap_day_holiday_is_well_typed) :-
    dora_incident_report_deadlines_input_problems([attribute(bank_holidays, [date(2028, 2, 29)])], []).
test(a_holiday_in_the_year_ten_thousand_is_wrong_type) :-
    dora_incident_report_deadlines_input_problems([attribute(bank_holidays, [date(10000, 1, 1)])], [wrong_type(bank_holidays)]).
test(an_unknown_key_follows_the_contract_keys) :-
    dora_incident_report_deadlines_input_problems([attribute(other, 1), attribute(competent_authority_decision_notified, maybe)], [wrong_type(competent_authority_decision_notified), unknown_key(other)]).
test(well_typed_arguments_have_no_problem) :-
    dora_incident_report_deadlines_argument_problems([date_argument(awareness_date, date(2025, 12, 1)), hour_argument(awareness_hour, 23), minute_argument(awareness_minute, 59)], []).
test(arguments_at_fault_are_named_in_order) :-
    dora_incident_report_deadlines_argument_problems([date_argument(awareness_date, date(2025, 2, 29)), hour_argument(awareness_hour, 24), minute_argument(awareness_minute, 60)], [wrong_type(awareness_date), wrong_type(awareness_hour), wrong_type(awareness_minute)]).
test(an_atom_minute_is_wrong_type) :-
    dora_incident_report_deadlines_argument_problems([minute_argument(delay_notice_minute, five)], [wrong_type(delay_notice_minute)]).
test(an_unbound_date_is_wrong_type) :-
    dora_incident_report_deadlines_argument_problems([date_argument(final_report_date, _)], [wrong_type(final_report_date)]).
test(a_good_hour_has_no_problem) :-
    dora_incident_report_deadlines_argument_problems([hour_argument(awareness_hour, 0)], []).

test(a_good_hour_is_not_wrong_type, fail) :-
    dora_incident_report_deadlines_argument_problems([hour_argument(awareness_hour, 0)], [wrong_type(awareness_hour)]).
