% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_significant_fiduciary_kernel, [dpdp_significant_fiduciary_input_problems/2, real_calendar_day/1, calendar_day_before/2, calendar_day_on_or_after/2, day_before/2, clamped_same_day/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(library(clpz)).

dpdp_significant_fiduciary_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [section_10_in_force_on_reference_date, is_significant_data_fiduciary, reference_date, processes_specified_personal_data],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(section_10_in_force_on_reference_date, boolean).
key_type(is_significant_data_fiduciary, judgement).
key_type(reference_date, date).
key_type(processes_specified_personal_data, boolean).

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
in_type_t(date, Value, T) :-
    calendar_date_t(Value, T).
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
    year_t(Year, IsYear),
    between_t(1, 12, Month, IsMonth),
    truth_and(IsYear, IsMonth, YearAndMonthAreValid),
    day_of_month_t(YearAndMonthAreValid, Year, Month, DayNumber, T).

year_t(Year, true) :-
    Year >= 1.
year_t(Year, false) :-
    Year < 1.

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

real_calendar_day(Term) :-
    calendar_date_t(Term, true).

calendar_day_before(date(EarlierYear, _, _), date(LaterYear, _, _)) :-
    EarlierYear #< LaterYear.
calendar_day_before(date(Year, EarlierMonth, _), date(Year, LaterMonth, _)) :-
    EarlierMonth #< LaterMonth.
calendar_day_before(date(Year, Month, EarlierDayNumber), date(Year, Month, LaterDayNumber)) :-
    EarlierDayNumber #< LaterDayNumber.

calendar_day_on_or_after(date(LaterYear, _, _), date(EarlierYear, _, _)) :-
    LaterYear #> EarlierYear.
calendar_day_on_or_after(date(Year, LaterMonth, _), date(Year, EarlierMonth, _)) :-
    LaterMonth #> EarlierMonth.
calendar_day_on_or_after(date(Year, Month, LaterDayNumber), date(Year, Month, EarlierDayNumber)) :-
    LaterDayNumber #>= EarlierDayNumber.

day_before(date(Year, Month, DayNumber), date(Year, Month, PreviousDayNumber)) :-
    DayNumber #> 1,
    PreviousDayNumber #= DayNumber - 1.
day_before(date(Year, Month, 1), date(Year, PreviousMonth, LastDayNumber)) :-
    Month #> 1,
    PreviousMonth #= Month - 1,
    month_length(Year, PreviousMonth, LastDayNumber).
day_before(date(Year, 1, 1), date(PreviousYear, 12, 31)) :-
    PreviousYear #= Year - 1.

clamped_same_day(Year, Month, DayNumber, date(Year, Month, DayNumber)) :-
    month_length(Year, Month, Length),
    DayNumber #=< Length.
clamped_same_day(Year, Month, DayNumber, date(Year, Month, Length)) :-
    month_length(Year, Month, Length),
    DayNumber #> Length.

test(a_well_formed_profile_has_no_problem) :-
    dpdp_significant_fiduciary_input_problems([attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, unsure), attribute(reference_date, date(2027, 5, 13)), attribute(processes_specified_personal_data, false)], Problems),
    Problems == [].
test(year_zero_is_not_a_real_day) :-
    dpdp_significant_fiduciary_input_problems([attribute(reference_date, date(0, 1, 1))], [wrong_type(reference_date)]).
test(a_year_beyond_9999_is_a_real_calendar_day) :-
    real_calendar_day(date(12000, 2, 29)).
test(an_unbound_profile_is_wrong_type) :-
    findall(Problems, dpdp_significant_fiduciary_input_problems(_, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(duplicate_then_unknown) :-
    findall(Problems, dpdp_significant_fiduciary_input_problems([attribute(section_10_in_force_on_reference_date, true), attribute(turnover_inr_paise, 5), attribute(section_10_in_force_on_reference_date, maybe)], Problems), Answers),
    Answers == [[duplicate_key(section_10_in_force_on_reference_date), unknown_key(turnover_inr_paise)]].
test(the_day_before_rule_13_starts_is_earlier) :-
    calendar_day_before(date(2027, 5, 12), date(2027, 5, 13)).
test(the_same_day_is_on_or_after) :-
    calendar_day_on_or_after(date(2027, 5, 13), date(2027, 5, 13)).
test(day_before_crosses_a_leap_february) :-
    findall(Previous, day_before(date(2028, 3, 1), Previous), Answers),
    Answers == [date(2028, 2, 29)].
test(day_before_crosses_a_year_end) :-
    day_before(date(2028, 1, 1), date(2027, 12, 31)).
test(twenty_ninth_february_clamps_in_a_common_year) :-
    findall(Date, clamped_same_day(2029, 2, 29, Date), Answers),
    Answers == [date(2029, 2, 28)].
test(twenty_ninth_february_stays_in_a_leap_year) :-
    clamped_same_day(2032, 2, 29, date(2032, 2, 29)).

test(year_zero_is_not_a_real_calendar_day, fail) :-
    real_calendar_day(date(0, 1, 1)).
test(an_unbound_term_is_not_a_real_calendar_day, fail) :-
    real_calendar_day(_).
test(thirtieth_february_is_not_a_real_calendar_day, fail) :-
    real_calendar_day(date(2027, 2, 30)).
test(the_same_day_is_not_earlier, fail) :-
    calendar_day_before(date(2027, 5, 13), date(2027, 5, 13)).
test(an_earlier_day_is_not_on_or_after, fail) :-
    calendar_day_on_or_after(date(2027, 5, 12), date(2027, 5, 13)).
