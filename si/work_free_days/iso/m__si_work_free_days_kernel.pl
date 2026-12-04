% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_work_free_days_kernel, [work_free_days_input_problems/2, work_free_days_date_before/2, work_free_days_date_on_or_before/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

work_free_days_date_before(date(EarlierYear, _, _), date(LaterYear, _, _)) :-
    EarlierYear < LaterYear.
work_free_days_date_before(date(EarlierYear, EarlierMonth, _), date(LaterYear, LaterMonth, _)) :-
    EarlierYear =:= LaterYear,
    EarlierMonth < LaterMonth.
work_free_days_date_before(date(EarlierYear, EarlierMonth, EarlierDay), date(LaterYear, LaterMonth, LaterDay)) :-
    EarlierYear =:= LaterYear,
    EarlierMonth =:= LaterMonth,
    EarlierDay < LaterDay.

work_free_days_date_on_or_before(date(EarlierYear, _, _), date(LaterYear, _, _)) :-
    EarlierYear < LaterYear.
work_free_days_date_on_or_before(date(EarlierYear, EarlierMonth, _), date(LaterYear, LaterMonth, _)) :-
    EarlierYear =:= LaterYear,
    EarlierMonth < LaterMonth.
work_free_days_date_on_or_before(date(EarlierYear, EarlierMonth, EarlierDay), date(LaterYear, LaterMonth, LaterDay)) :-
    EarlierYear =:= LaterYear,
    EarlierMonth =:= LaterMonth,
    EarlierDay =< LaterDay.

date_before_t(First, Second, true) :-
    work_free_days_date_before(First, Second).
date_before_t(First, Second, false) :-
    work_free_days_date_on_or_before(Second, First).

work_free_days_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [date, from, to],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    span_order_problems(Profile, SpanProblems),
    append(UnknownKeyProblems, SpanProblems, LaterProblems),
    key_problems(Keys, Profile, LaterProblems, Problems).

key_type(date, date).
key_type(from, date).
key_type(to, date).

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

in_type_t(date, Value, T) :-
    calendar_date_t(Value, T).

truth_and(true, T, T).
truth_and(false, _, false).

span_order_problems(Profile, Problems) :-
    key_occurrences(Profile, from, FromOccurrences),
    key_occurrences(Profile, to, ToOccurrences),
    span_occurrence_problems(FromOccurrences, ToOccurrences, Profile, Problems).

span_occurrence_problems(none, _, _, []).
span_occurrence_problems(many, _, _, []).
span_occurrence_problems(one, none, _, []).
span_occurrence_problems(one, many, _, []).
span_occurrence_problems(one, one, Profile, Problems) :-
    values_in_type_t(Profile, from, date, FromInType),
    values_in_type_t(Profile, to, date, ToInType),
    truth_and(FromInType, ToInType, BothInType),
    span_typed_problems(BothInType, Profile, Problems).

span_typed_problems(false, _, []).
span_typed_problems(true, Profile, Problems) :-
    contract_key_value(Profile, from, FromDate),
    contract_key_value(Profile, to, ToDate),
    date_before_t(ToDate, FromDate, ToIsBeforeFrom),
    to_before_from_problems(ToIsBeforeFrom, Problems).

to_before_from_problems(true, [to_before_from]).
to_before_from_problems(false, []).

contract_key_value([attribute(ElementKey, Value)|_], Key, Value) :-
    ElementKey == Key.
contract_key_value([attribute(ElementKey, _)|Elements], Key, Value) :-
    ElementKey \== Key,
    contract_key_value(Elements, Key, Value).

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
    between_t(1, 12, Month, IsMonth),
    truth_and(IsYear, IsMonth, YearAndMonthInRange),
    day_of_month_t(YearAndMonthInRange, Year, Month, DayNumber, T).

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

test(dates_order_by_integers_not_by_text) :-
    work_free_days_date_before(date(2026, 12, 2), date(2026, 12, 15)).
test(the_same_date_is_on_or_before) :-
    work_free_days_date_on_or_before(date(2025, 4, 23), date(2025, 4, 23)).
test(a_well_formed_profile_has_no_problem) :-
    work_free_days_input_problems([attribute(date, date(2026, 12, 25))], []).
test(a_one_day_span_is_well_formed) :-
    work_free_days_input_problems([attribute(from, date(2026, 5, 1)), attribute(to, date(2026, 5, 1))], []).
test(a_reversed_span_is_to_before_from) :-
    work_free_days_input_problems([attribute(from, date(2026, 5, 2)), attribute(to, date(2026, 5, 1))], [to_before_from]).
test(a_duplicate_from_is_named_without_the_span_check) :-
    work_free_days_input_problems([attribute(from, date(2026, 5, 2)), attribute(from, date(2026, 5, 3)), attribute(to, date(2026, 5, 1))], [duplicate_key(from)]).
test(problems_come_in_contract_then_unknown_then_span_order) :-
    work_free_days_input_problems([attribute(extra, 1), attribute(date, date(2025, 2, 29)), attribute(from, date(2026, 5, 2)), attribute(to, date(2026, 5, 1))], [wrong_type(date), unknown_key(extra), to_before_from]).
test(year_zero_is_wrong_type) :-
    work_free_days_input_problems([attribute(date, date(0, 1, 1))], [wrong_type(date)]).
test(year_ten_thousand_is_wrong_type) :-
    work_free_days_input_problems([attribute(date, date(10000, 1, 1))], [wrong_type(date)]).
test(a_float_year_is_wrong_type) :-
    FloatYear is float(2025),
    work_free_days_input_problems([attribute(date, date(FloatYear, 1, 1))], [wrong_type(date)]).
test(a_date_before_the_pinned_period_is_well_typed) :-
    work_free_days_input_problems([attribute(date, date(2025, 4, 22))], []).
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    work_free_days_input_problems(profile_term, [wrong_type(profile)]).

test(a_later_date_is_not_before, fail) :-
    work_free_days_date_before(date(2026, 12, 15), date(2026, 12, 2)).
test(the_same_date_is_not_before, fail) :-
    work_free_days_date_before(date(2025, 4, 23), date(2025, 4, 23)).
test(a_reversed_span_is_not_well_formed, fail) :-
    work_free_days_input_problems([attribute(from, date(2026, 5, 2)), attribute(to, date(2026, 5, 1))], []).
