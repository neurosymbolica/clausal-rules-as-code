% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_zdijz_request_deadlines_kernel, [zdijz_request_deadlines_input_problems/2, zdijz_request_deadlines_valid_date/1, zdijz_request_deadlines_date_order/3, zdijz_request_deadlines_next_day/2, zdijz_request_deadlines_previous_day/2, zdijz_request_deadlines_day_of_week/2, zdijz_request_deadlines_add_calendar_days/3]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(clausal_datetime, [date_add/3, date_sub/3, timedelta/3]).
:- use_module(clausal_dates, [days_between/3]).

zdijz_request_deadlines_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [authority_class, received_date, supplement_requested, supplement_requested_date, supplemented_date, extension_adopted, extension_resolution_date, extension_served_date, extension_working_days, answer, answer_date, work_free_days, work_free_days_years, authority_closed_days, offset_from, offset_working_days],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(authority_class, class).
key_type(received_date, date).
key_type(supplement_requested, boolean).
key_type(supplement_requested_date, date).
key_type(supplemented_date, date).
key_type(extension_adopted, boolean).
key_type(extension_resolution_date, date).
key_type(extension_served_date, date).
key_type(extension_working_days, extension_count).
key_type(answer, answer_kind).
key_type(answer_date, date).
key_type(work_free_days, date_list).
key_type(work_free_days_years, year_list).
key_type(authority_closed_days, date_list).
key_type(offset_from, date).
key_type(offset_working_days, integer).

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

in_type_t(class, Value, T) :-
    in_type_t(enum([public_body, controlled_company, mixed_body]), Value, T).
in_type_t(answer_kind, Value, T) :-
    in_type_t(enum([access_given, written_refusal, none]), Value, T).
in_type_t(date_list, Value, T) :-
    in_type_t(list(date), Value, T).
in_type_t(year_list, Value, T) :-
    in_type_t(list(year), Value, T).
in_type_t(year, Value, T) :-
    integer_t(Value, IsInteger),
    year_in_range_t(IsInteger, Value, T).
in_type_t(boolean, Value, T) :-
    memberd_t(Value, [true, false], T).
in_type_t(integer, Value, T) :-
    integer_t(Value, T).
in_type_t(date, Value, T) :-
    calendar_date_t(Value, T).
in_type_t(enum(Values), Value, T) :-
    memberd_t(Value, Values, T).
in_type_t(list(Type), Value, T) :-
    list_in_type_t(Value, Type, T).
in_type_t(non_negative_integer, Value, T) :-
    non_negative_integer_t(Value, T).
in_type_t(extension_count, Value, T) :-
    integer_t(Value, IsInteger),
    at_least_one_t(IsInteger, Value, T).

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

year_in_range_t(false, _, false).
year_in_range_t(true, Year, T) :-
    between_t(1, 9999, Year, T).

at_least_one_t(false, _, false).
at_least_one_t(true, Value, true) :-
    Value >= 1.
at_least_one_t(true, Value, false) :-
    Value < 1.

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
    year_month_day_t(IsYear, Year, Month, DayNumber, T).

year_month_day_t(false, _, _, _, false).
year_month_day_t(true, Year, Month, DayNumber, T) :-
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

non_negative_integer_t(Value, T) :-
    integer_t(Value, IsInteger),
    not_below_zero_t(IsInteger, Value, T).

not_below_zero_t(false, _, false).
not_below_zero_t(true, Value, true) :-
    Value >= 0.
not_below_zero_t(true, Value, false) :-
    Value < 0.

earliest_calendar_date(date(1, 1, 1)).

latest_calendar_date(date(9999, 12, 31)).

zdijz_request_deadlines_valid_date(Value) :-
    value_in_type_t(date, Value, true).

zdijz_request_deadlines_date_order(FirstDate, SecondDate, Order) :-
    date_sort_key(FirstDate, FirstKey),
    date_sort_key(SecondDate, SecondKey),
    compare(Comparison, FirstKey, SecondKey),
    comparison_order(Comparison, Order).

date_sort_key(date(Year, Month, DayNumber), SortKey) :-
    SortKey is Year * 10000 + Month * 100 + DayNumber.

comparison_order('<', before).
comparison_order('=', same).
comparison_order('>', after).

zdijz_request_deadlines_next_day(Date, Outcome) :-
    latest_calendar_date(LatestDate),
    zdijz_request_deadlines_date_order(Date, LatestDate, Order),
    next_day_outcome(Order, Date, Outcome).

next_day_outcome(before, Date, stepped(NextDate)) :-
    timedelta(1, 0, OneDay),
    date_add(Date, OneDay, NextDate).
next_day_outcome(same, _, stopped(outside_date_range)).
next_day_outcome(after, _, stopped(outside_date_range)).

zdijz_request_deadlines_previous_day(Date, Outcome) :-
    earliest_calendar_date(EarliestDate),
    zdijz_request_deadlines_date_order(Date, EarliestDate, Order),
    previous_day_outcome(Order, Date, Outcome).

previous_day_outcome(after, Date, stepped(PreviousDate)) :-
    timedelta(1, 0, OneDayBack),
    date_sub(Date, OneDayBack, PreviousDate).
previous_day_outcome(same, _, stopped(outside_date_range)).
previous_day_outcome(before, _, stopped(outside_date_range)).

zdijz_request_deadlines_day_of_week(Date, DayName) :-
    days_between(Date, date(2024, 1, 1), OffsetDays),
    WeekIndex is OffsetDays mod 7,
    week_day_name(WeekIndex, DayName).

week_day_name(0, monday).
week_day_name(1, tuesday).
week_day_name(2, wednesday).
week_day_name(3, thursday).
week_day_name(4, friday).
week_day_name(5, saturday).
week_day_name(6, sunday).

zdijz_request_deadlines_add_calendar_days(Date, Days, Outcome) :-
    latest_calendar_date(LatestDate),
    days_between(LatestDate, Date, RemainingDays),
    compare(Comparison, Days, RemainingDays),
    calendar_days_outcome(Comparison, Date, Days, Outcome).

calendar_days_outcome('<', Date, Days, stepped(ResultDate)) :-
    timedelta(Days, 0, Shift),
    date_add(Date, Shift, ResultDate).
calendar_days_outcome('=', Date, Days, stepped(ResultDate)) :-
    timedelta(Days, 0, Shift),
    date_add(Date, Shift, ResultDate).
calendar_days_outcome('>', _, _, stopped(outside_date_range)).

test(a_well_formed_profile_has_no_problem) :-
    zdijz_request_deadlines_input_problems([attribute(authority_class, public_body), attribute(received_date, date(2026, 3, 2)), attribute(work_free_days, [date(2026, 1, 1)]), attribute(work_free_days_years, [2026]), attribute(offset_working_days, -3)], []).
test(an_empty_profile_has_no_problem) :-
    zdijz_request_deadlines_input_problems([], []).
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    zdijz_request_deadlines_input_problems(profile, [wrong_type(profile)]).
test(a_partial_list_is_wrong_type_profile) :-
    zdijz_request_deadlines_input_problems([attribute(answer, none)|_], [wrong_type(profile)]).
test(an_unbound_profile_is_wrong_type_profile) :-
    zdijz_request_deadlines_input_problems(_, [wrong_type(profile)]).
test(an_extension_of_zero_working_days_is_wrong_type) :-
    zdijz_request_deadlines_input_problems([attribute(extension_working_days, 0)], [wrong_type(extension_working_days)]).
test(an_extension_of_one_working_day_is_well_typed) :-
    zdijz_request_deadlines_input_problems([attribute(extension_working_days, 1)], []).
test(a_year_zero_is_wrong_type) :-
    zdijz_request_deadlines_input_problems([attribute(work_free_days_years, [2026, 0])], [wrong_type(work_free_days_years)]).
test(a_year_ten_thousand_is_wrong_type) :-
    zdijz_request_deadlines_input_problems([attribute(work_free_days_years, [10000])], [wrong_type(work_free_days_years)]).
test(an_empty_year_list_is_well_typed) :-
    zdijz_request_deadlines_input_problems([attribute(work_free_days_years, [])], []).
test(a_non_leap_february_twenty_ninth_is_wrong_type) :-
    zdijz_request_deadlines_input_problems([attribute(received_date, date(2025, 2, 29))], [wrong_type(received_date)]).
test(a_leap_february_twenty_ninth_is_well_typed) :-
    zdijz_request_deadlines_input_problems([attribute(received_date, date(2024, 2, 29))], []).
test(a_date_of_year_zero_is_wrong_type) :-
    zdijz_request_deadlines_input_problems([attribute(answer_date, date(0, 1, 1))], [wrong_type(answer_date)]).
test(a_date_of_year_ten_thousand_is_wrong_type) :-
    zdijz_request_deadlines_input_problems([attribute(offset_from, date(10000, 1, 1))], [wrong_type(offset_from)]).
test(a_float_year_is_wrong_type) :-
    FloatYear is float(2025),
    zdijz_request_deadlines_input_problems([attribute(received_date, date(FloatYear, 1, 1))], [wrong_type(received_date)]).
test(an_unbound_value_is_wrong_type) :-
    zdijz_request_deadlines_input_problems([attribute(answer, _)], [wrong_type(answer)]).
test(problems_follow_the_contract_order_then_unknown_keys) :-
    zdijz_request_deadlines_input_problems([attribute(colour, red), attribute(answer, maybe), attribute(authority_class, public_body), attribute(authority_class, public_body), attribute(colour, blue)], [duplicate_key(authority_class), wrong_type(answer), unknown_key(colour)]).
test(two_distinct_unbound_keys_are_two_unknown_keys) :-
    zdijz_request_deadlines_input_problems([attribute(First, 1), attribute(Second, 2)], Problems),
    Problems = [unknown_key(NamedFirst), unknown_key(NamedSecond)],
    NamedFirst == First,
    NamedSecond == Second.
test(the_same_unbound_key_twice_is_one_unknown_key) :-
    zdijz_request_deadlines_input_problems([attribute(Key, 1), attribute(Key, 2)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(the_input_check_has_exactly_one_answer) :-
    findall(Problems, zdijz_request_deadlines_input_problems([attribute(answer, none)], Problems), Answers),
    Answers == [[]].
test(a_valid_date_is_valid) :-
    zdijz_request_deadlines_valid_date(date(2026, 2, 7)).
test(dates_order_by_calendar) :-
    zdijz_request_deadlines_date_order(date(2026, 1, 23), date(2026, 2, 7), before),
    zdijz_request_deadlines_date_order(date(2026, 2, 7), date(2026, 2, 7), same),
    zdijz_request_deadlines_date_order(date(2026, 10, 2), date(2026, 9, 30), after).
test(the_next_day_crosses_a_month_end) :-
    zdijz_request_deadlines_next_day(date(2026, 2, 28), stepped(date(2026, 3, 1))).
test(no_next_day_after_the_last_date) :-
    zdijz_request_deadlines_next_day(date(9999, 12, 31), stopped(outside_date_range)).
test(the_previous_day_crosses_a_year_end) :-
    zdijz_request_deadlines_previous_day(date(2026, 1, 1), stepped(date(2025, 12, 31))).
test(no_previous_day_before_the_first_date) :-
    zdijz_request_deadlines_previous_day(date(1, 1, 1), stopped(outside_date_range)).
test(second_march_2026_is_a_monday) :-
    zdijz_request_deadlines_day_of_week(date(2026, 3, 2), monday).
test(eighth_march_2026_is_a_sunday) :-
    zdijz_request_deadlines_day_of_week(date(2026, 3, 8), sunday).
test(a_day_before_the_reference_monday) :-
    zdijz_request_deadlines_day_of_week(date(2023, 12, 31), sunday).
test(fifteen_calendar_days_from_twenty_third_january) :-
    zdijz_request_deadlines_add_calendar_days(date(2026, 1, 23), 15, stepped(date(2026, 2, 7))).
test(calendar_days_past_the_last_date_stop) :-
    zdijz_request_deadlines_add_calendar_days(date(9999, 12, 20), 21, stopped(outside_date_range)).

test(an_impossible_date_is_not_valid, fail) :-
    zdijz_request_deadlines_valid_date(date(2026, 2, 30)).
