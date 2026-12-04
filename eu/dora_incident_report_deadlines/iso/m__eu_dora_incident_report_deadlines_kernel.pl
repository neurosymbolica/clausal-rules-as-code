% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_kernel, [dora_incident_report_deadlines_input_problems/2, real_gregorian_date/1, argument_problem/4, argument_problems/2, month_length/3, day_number/2, date_from_day_number/2, add_days/3, weekend_day_t/2, weekend_day/1, weekday_day/1, non_working_day_t/3, non_working_day/2, working_day/2, next_working_day/3, first_weekday_after/2, add_hours_to_moment/5, moment_not_later_than/4, moment_later_than/4, earlier_end/3, end_rounded_down_to_hour/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__eu_dora_incident_report_deadlines_citations, [implements/1]).

clock_minutes_per_hour(60).

clock_minutes_per_day(1440).

clock_hours_per_day(24).

days_per_week(7).

first_weekend_index(5).

earliest_input_year(1).

latest_input_year(9999).

latest_argument_value(hour, 23).
latest_argument_value(minute, 59).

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
calendar_day_t(true, CalendarYear, Month, DayNumber, Truth) :-
    earliest_input_year(EarliestYear),
    latest_input_year(LatestYear),
    between_t(EarliestYear, LatestYear, CalendarYear, IsInputYear),
    calendar_month_t(IsInputYear, CalendarYear, Month, DayNumber, Truth).

calendar_month_t(false, _, _, _, false).
calendar_month_t(true, CalendarYear, Month, DayNumber, Truth) :-
    between_t(1, 12, Month, IsMonth),
    day_of_month_t(IsMonth, CalendarYear, Month, DayNumber, Truth).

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

real_gregorian_date(CalendarDate) :-
    value_in_type_t(date, CalendarDate, true).

argument_problem(ArgumentName, date, Value, Problems) :-
    value_in_type_t(date, Value, InType),
    argument_result(InType, ArgumentName, Problems).
argument_problem(ArgumentName, ArgumentKind, Value, Problems) :-
    latest_argument_value(ArgumentKind, Highest),
    bounded_integer_t(Value, Highest, InType),
    argument_result(InType, ArgumentName, Problems).

argument_result(true, _, []).
argument_result(false, ArgumentName, [wrong_type(ArgumentName)]).

bounded_integer_t(Value, Highest, Truth) :-
    term_variables(Value, Variables),
    ground_bounded_integer_t(Variables, Value, Highest, Truth).

ground_bounded_integer_t([_|_], _, _, false).
ground_bounded_integer_t([], Value, Highest, Truth) :-
    integer_t(Value, IsInteger),
    integer_in_range_t(IsInteger, Value, Highest, Truth).

integer_in_range_t(false, _, _, false).
integer_in_range_t(true, Value, Highest, Truth) :-
    between_t(0, Highest, Value, Truth).

argument_problems([], []).
argument_problems([argument(ArgumentName, ArgumentKind, Value)|Arguments], Problems) :-
    argument_problem(ArgumentName, ArgumentKind, Value, FirstProblems),
    argument_problems(Arguments, LaterProblems),
    append(FirstProblems, LaterProblems, Problems).

day_number(date(CalendarYear, MonthNumber, DayOfMonth), Ordinal) :-
    MonthNumber #< 3,
    MarchYear #= CalendarYear - 1,
    MarchMonth #= MonthNumber + 9,
    march_day_number(MarchYear, MarchMonth, DayOfMonth, Ordinal).
day_number(date(CalendarYear, MonthNumber, DayOfMonth), Ordinal) :-
    MonthNumber #> 2,
    MarchMonth #= MonthNumber - 3,
    march_day_number(CalendarYear, MarchMonth, DayOfMonth, Ordinal).

march_day_number(MarchYear, MarchMonth, DayOfMonth, Ordinal) :-
    FourCenturyCycle #= MarchYear // 400,
    YearOfCycle #= MarchYear - FourCenturyCycle * 400,
    DayOfYear #= (153 * MarchMonth + 2) // 5 + DayOfMonth - 1,
    DayOfCycle #= YearOfCycle * 365 + YearOfCycle // 4 - YearOfCycle // 100 + DayOfYear,
    Ordinal #= FourCenturyCycle * 146097 + DayOfCycle - 305.

date_from_day_number(Ordinal, CalendarDate) :-
    ShiftedOrdinal #= Ordinal + 305,
    FourCenturyCycle #= ShiftedOrdinal // 146097,
    DayOfCycle #= ShiftedOrdinal - FourCenturyCycle * 146097,
    YearOfCycle #= (DayOfCycle - DayOfCycle // 1460 + DayOfCycle // 36524 - DayOfCycle // 146096) // 365,
    DayOfYear #= DayOfCycle - (365 * YearOfCycle + YearOfCycle // 4 - YearOfCycle // 100),
    MarchMonth #= (5 * DayOfYear + 2) // 153,
    DayOfMonth #= DayOfYear - (153 * MarchMonth + 2) // 5 + 1,
    MarchYear #= YearOfCycle + FourCenturyCycle * 400,
    civil_date(MarchYear, MarchMonth, DayOfMonth, CalendarDate).

civil_date(MarchYear, MarchMonth, DayOfMonth, date(MarchYear, MonthNumber, DayOfMonth)) :-
    MarchMonth #< 10,
    MonthNumber #= MarchMonth + 3.
civil_date(MarchYear, MarchMonth, DayOfMonth, date(CalendarYear, MonthNumber, DayOfMonth)) :-
    MarchMonth #>= 10,
    MonthNumber #= MarchMonth - 9,
    CalendarYear #= MarchYear + 1.

add_days(CalendarDate, DayCount, NewDate) :-
    day_number(CalendarDate, Ordinal),
    NewOrdinal #= Ordinal + DayCount,
    date_from_day_number(NewOrdinal, NewDate).

weekday_index(CalendarDate, WeekdayIndex) :-
    day_number(CalendarDate, Ordinal),
    days_per_week(DaysPerWeek),
    WeekdayIndex #= (Ordinal - 1) mod DaysPerWeek.

weekend_day_t(CalendarDate, Truth) :-
    weekday_index(CalendarDate, WeekdayIndex),
    first_weekend_index(FirstWeekendIndex),
    weekend_index_t(WeekdayIndex, FirstWeekendIndex, Truth).

weekend_index_t(WeekdayIndex, FirstWeekendIndex, true) :-
    WeekdayIndex #>= FirstWeekendIndex.
weekend_index_t(WeekdayIndex, FirstWeekendIndex, false) :-
    WeekdayIndex #< FirstWeekendIndex.

weekend_day(CalendarDate) :-
    weekend_day_t(CalendarDate, true).

weekday_day(CalendarDate) :-
    weekend_day_t(CalendarDate, false).

non_working_day_t(CalendarDate, Holidays, Truth) :-
    implements(eu_reg_2025_301_art_5_4),
    weekend_day_t(CalendarDate, IsWeekendDay),
    non_working_from(IsWeekendDay, CalendarDate, Holidays, Truth).

non_working_from(true, _, _, true).
non_working_from(false, CalendarDate, Holidays, Truth) :-
    memberd_t(CalendarDate, Holidays, Truth).

non_working_day(CalendarDate, Holidays) :-
    non_working_day_t(CalendarDate, Holidays, true).

working_day(CalendarDate, Holidays) :-
    implements(eu_reg_1971_1182_art_2_2),
    non_working_day_t(CalendarDate, Holidays, false).

next_working_day(CalendarDate, Holidays, NextDate) :-
    implements(eu_reg_2025_301_art_5_4),
    add_days(CalendarDate, 1, FollowingDate),
    non_working_day_t(FollowingDate, Holidays, IsNonWorkingDay),
    working_day_from(IsNonWorkingDay, FollowingDate, Holidays, NextDate).

working_day_from(false, FollowingDate, _, FollowingDate).
working_day_from(true, FollowingDate, Holidays, NextDate) :-
    next_working_day(FollowingDate, Holidays, NextDate).

first_weekday_after(CalendarDate, FirstWeekday) :-
    implements(eu_reg_2025_301_art_5_4),
    add_days(CalendarDate, 1, FollowingDate),
    weekend_day_t(FollowingDate, IsWeekendDay),
    weekday_from(IsWeekendDay, FollowingDate, FirstWeekday).

weekday_from(false, FollowingDate, FollowingDate).
weekday_from(true, FollowingDate, FirstWeekday) :-
    first_weekday_after(FollowingDate, FirstWeekday).

moment_instant(CalendarDate, ClockHour, ClockMinute, Instant) :-
    day_number(CalendarDate, Ordinal),
    clock_minutes_per_day(MinutesPerDay),
    clock_minutes_per_hour(MinutesPerHour),
    Instant #= Ordinal * MinutesPerDay + ClockHour * MinutesPerHour + ClockMinute.

end_instant(period_end(EndDate, EndHour, EndMinute), Instant) :-
    moment_instant(EndDate, EndHour, EndMinute, Instant).

add_hours_to_moment(CalendarDate, ClockHour, ClockMinute, HourCount, period_end(EndDate, EndHour, EndMinute)) :-
    implements(eu_reg_1971_1182_art_3_3),
    clock_minutes_per_hour(MinutesPerHour),
    clock_minutes_per_day(MinutesPerDay),
    TotalMinutes #= ClockHour * MinutesPerHour + ClockMinute + HourCount * MinutesPerHour,
    DayOffset #= (TotalMinutes - 1) // MinutesPerDay,
    RemainderMinutes #= (TotalMinutes - 1) mod MinutesPerDay + 1,
    EndHour #= RemainderMinutes // MinutesPerHour,
    EndMinute #= RemainderMinutes mod MinutesPerHour,
    add_days(CalendarDate, DayOffset, EndDate).

moment_not_later_than(CalendarDate, ClockHour, ClockMinute, End) :-
    implements(eu_reg_2025_301_art_5_1),
    moment_instant(CalendarDate, ClockHour, ClockMinute, MomentInstant),
    end_instant(End, EndInstant),
    MomentInstant #=< EndInstant.

moment_later_than(CalendarDate, ClockHour, ClockMinute, End) :-
    implements(eu_reg_2025_301_art_5_1),
    moment_instant(CalendarDate, ClockHour, ClockMinute, MomentInstant),
    end_instant(End, EndInstant),
    MomentInstant #> EndInstant.

earlier_end(FirstEnd, SecondEnd, FirstEnd) :-
    implements(eu_reg_2025_301_art_5_1_a),
    end_instant(FirstEnd, FirstInstant),
    end_instant(SecondEnd, SecondInstant),
    FirstInstant #=< SecondInstant.
earlier_end(FirstEnd, SecondEnd, SecondEnd) :-
    implements(eu_reg_2025_301_art_5_1_a),
    end_instant(FirstEnd, FirstInstant),
    end_instant(SecondEnd, SecondInstant),
    FirstInstant #> SecondInstant.

end_rounded_down_to_hour(period_end(EndDate, EndHour, _), period_end(EndDate, EndHour, 0)) :-
    EndHour #>= 1.
end_rounded_down_to_hour(period_end(EndDate, 0, _), period_end(DayBefore, HoursPerDay, 0)) :-
    clock_hours_per_day(HoursPerDay),
    add_days(EndDate, -1, DayBefore).

test(day_number_of_the_first_of_january_2001) :-
    day_number(date(2001, 1, 1), 730486).
test(day_number_of_the_last_input_day) :-
    day_number(date(9999, 12, 31), 3652059).
test(date_from_day_number_inverts_day_number) :-
    date_from_day_number(730486, date(2001, 1, 1)).
test(the_calendar_continues_into_the_year_10000) :-
    add_days(date(9999, 12, 31), 1, date(10000, 1, 1)).
test(the_first_of_december_2025_is_a_weekday) :-
    weekday_day(date(2025, 12, 1)).
test(the_sixth_of_december_2025_is_a_weekend_day) :-
    weekend_day(date(2025, 12, 6)).
test(a_listed_weekday_is_a_non_working_day) :-
    non_working_day(date(2025, 12, 8), [date(2025, 12, 8)]).
test(an_unlisted_weekday_is_a_working_day) :-
    working_day(date(2025, 12, 8), []).
test(next_working_day_skips_the_weekend_and_a_holiday) :-
    next_working_day(date(2025, 12, 6), [date(2025, 12, 8)], date(2025, 12, 9)).
test(next_working_day_without_holidays) :-
    next_working_day(date(2025, 12, 6), [], date(2025, 12, 8)).
test(first_weekday_after_a_saturday) :-
    first_weekday_after(date(2025, 12, 6), date(2025, 12, 8)).
test(seventy_two_hours_to_the_minute) :-
    add_hours_to_moment(date(2025, 12, 1), 10, 30, 72, period_end(date(2025, 12, 4), 10, 30)).
test(an_end_at_midnight_is_written_twenty_four_hundred) :-
    add_hours_to_moment(date(2025, 12, 2), 0, 0, 72, period_end(date(2025, 12, 4), 24, 0)).
test(twenty_four_hours_into_the_year_10000) :-
    add_hours_to_moment(date(9999, 12, 31), 23, 0, 24, period_end(date(10000, 1, 1), 23, 0)).
test(midnight_of_the_next_day_is_not_later_than_twenty_four_hundred) :-
    moment_not_later_than(date(2025, 12, 5), 0, 0, period_end(date(2025, 12, 4), 24, 0)).
test(one_minute_after_midnight_is_later) :-
    moment_later_than(date(2025, 12, 5), 0, 1, period_end(date(2025, 12, 4), 24, 0)).
test(the_earlier_of_two_ends) :-
    earlier_end(period_end(date(2025, 12, 2), 9, 0), period_end(date(2025, 12, 2), 0, 30), period_end(date(2025, 12, 2), 0, 30)).
test(an_end_after_midnight_rounds_down_to_the_day_before) :-
    end_rounded_down_to_hour(period_end(date(2025, 12, 2), 0, 30), period_end(date(2025, 12, 1), 24, 0)).
test(an_end_rounds_down_to_its_hour) :-
    end_rounded_down_to_hour(period_end(date(2025, 12, 4), 10, 30), period_end(date(2025, 12, 4), 10, 0)).
test(a_real_day_of_the_input_range) :-
    real_gregorian_date(date(9999, 12, 31)).
test(an_hour_and_a_minute_out_of_range) :-
    argument_problems([argument(initial_notification_date, date, date(2025, 12, 1)), argument(initial_notification_hour, hour, 24), argument(initial_notification_minute, minute, 60)], [wrong_type(initial_notification_hour), wrong_type(initial_notification_minute)]).
test(an_unbound_hour_is_wrong_type) :-
    argument_problem(awareness_hour, hour, _, [wrong_type(awareness_hour)]).
test(a_float_year_is_wrong_type) :-
    FloatYear is float(2024),
    argument_problem(awareness_date, date, date(FloatYear, 1, 1), [wrong_type(awareness_date)]).
test(good_arguments_have_no_problem) :-
    argument_problems([argument(awareness_date, date, date(2024, 2, 29)), argument(awareness_hour, hour, 23), argument(awareness_minute, minute, 59)], []).
test(a_wrong_holiday_list_then_an_unknown_key) :-
    dora_incident_report_deadlines_input_problems([attribute(foo, 1), attribute(bank_holidays, [date(2025, 2, 29)])], [wrong_type(bank_holidays), unknown_key(foo)]).
test(a_holiday_of_the_year_zero_is_wrong_type) :-
    dora_incident_report_deadlines_input_problems([attribute(bank_holidays, [date(0, 1, 1)])], [wrong_type(bank_holidays)]).
test(a_repeated_key_is_a_duplicate) :-
    dora_incident_report_deadlines_input_problems([attribute(entity_excluded_from_weekend_relief, true), attribute(entity_excluded_from_weekend_relief, true)], [duplicate_key(entity_excluded_from_weekend_relief)]).
test(a_term_that_is_not_a_list) :-
    dora_incident_report_deadlines_input_problems(not_a_list, [wrong_type(profile)]).
test(a_well_formed_profile_has_no_problem) :-
    dora_incident_report_deadlines_input_problems([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], []).

test(the_first_of_december_2025_is_not_a_weekend_day, fail) :-
    weekend_day(date(2025, 12, 1)).
test(an_unlisted_weekday_is_not_a_non_working_day, fail) :-
    non_working_day(date(2025, 12, 8), []).
test(one_minute_after_midnight_is_not_not_later, fail) :-
    moment_not_later_than(date(2025, 12, 5), 0, 1, period_end(date(2025, 12, 4), 24, 0)).
test(the_year_10000_is_not_an_input_date, fail) :-
    real_gregorian_date(date(10000, 1, 1)).
test(the_twenty_ninth_of_february_2025_is_not_a_date, fail) :-
    real_gregorian_date(date(2025, 2, 29)).
