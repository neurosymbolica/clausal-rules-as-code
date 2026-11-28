% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_deadlines_kernel, [nis2_incident_report_deadlines_input_problems/2, nis2_incident_report_deadlines_query_problems/5, nis2_incident_report_deadlines_query_problems/7, nis2_incident_report_deadlines_month_length/3, nis2_incident_report_deadlines_day_number/2, nis2_incident_report_deadlines_date_of_day_number/2, nis2_incident_report_deadlines_weekday/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

nis2_incident_report_deadlines_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [trust_service_provider_incident_affects_trust_services, public_holidays],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(trust_service_provider_incident_affects_trust_services, boolean).
key_type(public_holidays, holiday_list).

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

calendar_date_t(date(Year, Month, DayOfMonth), T) :-
    integer_t(Year, YearIsInteger),
    integer_t(Month, MonthIsInteger),
    integer_t(DayOfMonth, DayOfMonthIsInteger),
    truth_and(YearIsInteger, MonthIsInteger, YearAndMonthAreIntegers),
    truth_and(YearAndMonthAreIntegers, DayOfMonthIsInteger, AllAreIntegers),
    calendar_day_t(AllAreIntegers, Year, Month, DayOfMonth, T).
calendar_date_t(Value, false) :-
    Value \= date(_, _, _).

minimum_input_year(1).

maximum_input_year(9999).

calendar_day_t(false, _, _, _, false).
calendar_day_t(true, Year, Month, DayOfMonth, T) :-
    minimum_input_year(MinimumYear),
    maximum_input_year(MaximumYear),
    between_t(MinimumYear, MaximumYear, Year, IsInputYear),
    calendar_month_t(IsInputYear, Year, Month, DayOfMonth, T).

calendar_month_t(false, _, _, _, false).
calendar_month_t(true, Year, Month, DayOfMonth, T) :-
    between_t(1, 12, Month, IsMonth),
    day_of_month_t(IsMonth, Year, Month, DayOfMonth, T).

day_of_month_t(false, _, _, _, false).
day_of_month_t(true, Year, Month, DayOfMonth, T) :-
    nis2_incident_report_deadlines_month_length(Year, Month, Length),
    between_t(1, Length, DayOfMonth, T).

between_t(Lowest, Highest, Number, true) :-
    Number >= Lowest,
    Number =< Highest.
between_t(Lowest, _, Number, false) :-
    Number < Lowest.
between_t(_, Highest, Number, false) :-
    Number > Highest.

nis2_incident_report_deadlines_query_problems(Profile, Step, AnchorDate, AnchorHour, Problems) :-
    nis2_incident_report_deadlines_input_problems(Profile, ProfileProblems),
    step_t(Step, StepIsValid),
    date_t(AnchorDate, AnchorDateIsValid),
    hour_t(AnchorHour, AnchorHourIsValid),
    name_argument_problem(AnchorHourIsValid, anchor_hour, [], AnchorHourProblems),
    name_argument_problem(AnchorDateIsValid, anchor_date, AnchorHourProblems, AnchorProblems),
    name_argument_problem(StepIsValid, step, AnchorProblems, ArgumentProblems),
    append(ProfileProblems, ArgumentProblems, Problems).

nis2_incident_report_deadlines_query_problems(Profile, Step, AnchorDate, AnchorHour, ActionDate, ActionHour, Problems) :-
    nis2_incident_report_deadlines_input_problems(Profile, ProfileProblems),
    step_t(Step, StepIsValid),
    date_t(AnchorDate, AnchorDateIsValid),
    hour_t(AnchorHour, AnchorHourIsValid),
    date_t(ActionDate, ActionDateIsValid),
    hour_t(ActionHour, ActionHourIsValid),
    name_argument_problem(ActionHourIsValid, action_hour, [], ActionHourProblems),
    name_argument_problem(ActionDateIsValid, action_date, ActionHourProblems, ActionProblems),
    name_argument_problem(AnchorHourIsValid, anchor_hour, ActionProblems, AnchorHourProblems),
    name_argument_problem(AnchorDateIsValid, anchor_date, AnchorHourProblems, AnchorProblems),
    name_argument_problem(StepIsValid, step, AnchorProblems, ArgumentProblems),
    append(ProfileProblems, ArgumentProblems, Problems).

name_argument_problem(true, _, Problems, Problems).
name_argument_problem(false, Argument, Problems, [wrong_type(Argument)|Problems]).

step_t(Step, false) :-
    var(Step).
step_t(Step, T) :-
    nonvar(Step),
    memberd_t(Step, [early_warning, incident_notification, final_report, progress_report, final_report_after_handling], T).

date_t(Value, T) :-
    term_variables(Value, Variables),
    ground_value_in_type_t(Variables, date, Value, T).

hour_t(Hour, false) :-
    var(Hour).
hour_t(Hour, T) :-
    nonvar(Hour),
    integer_t(Hour, IsInteger),
    hour_range_t(IsInteger, Hour, T).

hour_range_t(false, _, false).
hour_range_t(true, Hour, T) :-
    between_t(0, 23, Hour, T).

nis2_incident_report_deadlines_month_length(_, 1, 31).
nis2_incident_report_deadlines_month_length(Year, 2, Length) :-
    leap_year_t(Year, IsLeapYear),
    february_length(IsLeapYear, Length).
nis2_incident_report_deadlines_month_length(_, 3, 31).
nis2_incident_report_deadlines_month_length(_, 4, 30).
nis2_incident_report_deadlines_month_length(_, 5, 31).
nis2_incident_report_deadlines_month_length(_, 6, 30).
nis2_incident_report_deadlines_month_length(_, 7, 31).
nis2_incident_report_deadlines_month_length(_, 8, 31).
nis2_incident_report_deadlines_month_length(_, 9, 30).
nis2_incident_report_deadlines_month_length(_, 10, 31).
nis2_incident_report_deadlines_month_length(_, 11, 30).
nis2_incident_report_deadlines_month_length(_, 12, 31).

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

nis2_incident_report_deadlines_day_number(date(Year, Month, DayOfMonth), DayNumber) :-
    march_based_year(Year, Month, MarchYear),
    EraNumber is MarchYear // 400,
    YearOfEra is MarchYear - EraNumber * 400,
    MarchMonth is (Month + 9) mod 12,
    DayOfYear is (153 * MarchMonth + 2) // 5 + DayOfMonth - 1,
    DayOfEra is YearOfEra * 365 + YearOfEra // 4 - YearOfEra // 100 + DayOfYear,
    DayNumber is EraNumber * 146097 + DayOfEra - 719468.

march_based_year(Year, Month, MarchYear) :-
    Month =< 2,
    MarchYear is Year - 1.
march_based_year(Year, Month, Year) :-
    Month > 2.

nis2_incident_report_deadlines_date_of_day_number(DayNumber, date(Year, Month, DayOfMonth)) :-
    ShiftedDayNumber is DayNumber + 719468,
    EraNumber is ShiftedDayNumber // 146097,
    DayOfEra is ShiftedDayNumber - EraNumber * 146097,
    YearOfEra is (DayOfEra - DayOfEra // 1460 + DayOfEra // 36524 - DayOfEra // 146096) // 365,
    MarchYear is YearOfEra + EraNumber * 400,
    DayOfYear is DayOfEra - (365 * YearOfEra + YearOfEra // 4 - YearOfEra // 100),
    MarchMonth is (5 * DayOfYear + 2) // 153,
    DayOfMonth is DayOfYear - (153 * MarchMonth + 2) // 5 + 1,
    civil_month(MarchMonth, Month),
    civil_year(MarchYear, Month, Year).

civil_month(MarchMonth, Month) :-
    MarchMonth < 10,
    Month is MarchMonth + 3.
civil_month(MarchMonth, Month) :-
    MarchMonth >= 10,
    Month is MarchMonth - 9.

civil_year(MarchYear, Month, Year) :-
    Month =< 2,
    Year is MarchYear + 1.
civil_year(MarchYear, Month, MarchYear) :-
    Month > 2.

reference_monday(date(2001, 1, 1)).

nis2_incident_report_deadlines_weekday(Date, Weekday) :-
    reference_monday(ReferenceMonday),
    nis2_incident_report_deadlines_day_number(ReferenceMonday, ReferenceDayNumber),
    nis2_incident_report_deadlines_day_number(Date, DayNumber),
    Weekday is (DayNumber - ReferenceDayNumber) mod 7.

test(the_reference_monday_is_a_monday) :-
    nis2_incident_report_deadlines_weekday(date(2001, 1, 1), 0).
test(the_reference_monday_has_its_day_number) :-
    nis2_incident_report_deadlines_day_number(date(2001, 1, 1), 11323).
test(fifteen_march_2025_is_a_saturday) :-
    nis2_incident_report_deadlines_weekday(date(2025, 3, 15), 5).
test(fifteen_january_10000_is_a_saturday) :-
    nis2_incident_report_deadlines_weekday(date(10000, 1, 15), 5).
test(a_day_number_round_trips_past_year_9999) :-
    nis2_incident_report_deadlines_day_number(date(9999, 12, 31), DayNumber),
    NextDayNumber is DayNumber + 1,
    nis2_incident_report_deadlines_date_of_day_number(NextDayNumber, date(10000, 1, 1)).
test(a_leap_day_round_trips) :-
    nis2_incident_report_deadlines_day_number(date(2024, 2, 29), DayNumber),
    nis2_incident_report_deadlines_date_of_day_number(DayNumber, date(2024, 2, 29)).
test(the_year_2000_february_has_29_days) :-
    nis2_incident_report_deadlines_month_length(2000, 2, 29).
test(the_year_1900_february_has_28_days) :-
    nis2_incident_report_deadlines_month_length(1900, 2, 28).
test(a_good_profile_has_no_problem) :-
    nis2_incident_report_deadlines_input_problems([attribute(trust_service_provider_incident_affects_trust_services, false), attribute(public_holidays, [date(2025, 5, 12)])], []).
test(an_empty_profile_has_no_problem) :-
    nis2_incident_report_deadlines_input_problems([], []).
test(a_non_day_holiday_is_wrong_type) :-
    nis2_incident_report_deadlines_input_problems([attribute(public_holidays, [date(2025, 2, 30)])], [wrong_type(public_holidays)]).
test(a_holiday_in_year_10000_is_wrong_type) :-
    nis2_incident_report_deadlines_input_problems([attribute(public_holidays, [date(10000, 1, 1)])], [wrong_type(public_holidays)]).
test(a_repeated_key_is_a_duplicate) :-
    nis2_incident_report_deadlines_input_problems([attribute(trust_service_provider_incident_affects_trust_services, true), attribute(trust_service_provider_incident_affects_trust_services, maybe)], [duplicate_key(trust_service_provider_incident_affects_trust_services)]).
test(an_unknown_key_with_an_unbound_value) :-
    nis2_incident_report_deadlines_input_problems([attribute(colour, _)], [unknown_key(colour)]).
test(a_non_list_profile_is_wrong_type) :-
    nis2_incident_report_deadlines_input_problems(profile, [wrong_type(profile)]).
test(bad_arguments_follow_in_order) :-
    nis2_incident_report_deadlines_query_problems([], annual_report, date(2025, 3, 14), 24, [wrong_type(step), wrong_type(anchor_hour)]).
test(good_arguments_have_no_problem) :-
    nis2_incident_report_deadlines_query_problems([], final_report, date(2025, 3, 14), 10, date(2025, 4, 14), 23, []).
test(an_unbound_action_hour_is_wrong_type) :-
    nis2_incident_report_deadlines_query_problems([], early_warning, date(2025, 3, 14), 10, date(2025, 3, 15), _, [wrong_type(action_hour)]).

test(a_good_hour_is_not_a_problem, fail) :-
    nis2_incident_report_deadlines_query_problems([], early_warning, date(2025, 3, 14), 10, [_|_]).
