% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_oversight_followup_fees_and_cooperation_kernel, [dora_oversight_followup_fees_and_cooperation_input_problems/2, kernel_day_number/2, kernel_date_plus_days/3, kernel_date_on_or_before/2, kernel_date_after/2, kernel_days_to_year_end_inclusive/2, kernel_year_days/2, kernel_reduced_amount/3]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

dora_oversight_followup_fees_and_cooperation_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [provider_designated_as_critical, recommendations_issued_to_provider, recommendations_received_on, provider_response, provider_response_given_on, lead_overseer_deems_explanation_insufficient, competent_authority_deems_risks_not_addressed, possible_decision_notification_given, possible_decision_notification_received_on, appropriate_contractual_arrangements_in_place, suspension_decision_taken, termination_required, audited_figures_with_financial_entity_revenues_given_in_time, audited_figures_with_union_revenues_given_in_time, revenue_in_reporting_currency_minor_units, reporting_currency_minor_units_per_unit, euro_rate_currency_units_numerator, euro_rate_currency_units_denominator, overall_annual_costs_estimated, turnover_coefficient_numerator, turnover_coefficient_denominator, fee_year_is_first_year_of_designation, provider_on_first_published_list, first_list_overall_estimated_expenditure, first_list_number_of_designated_providers, designation_date, designation_requested_under_article_31_11, fee_year, subject_to_oversight_on_1_january, fee_paid, fee_paid_on, assessment_date],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(provider_designated_as_critical, boolean).
key_type(recommendations_issued_to_provider, boolean).
key_type(recommendations_received_on, date).
key_type(provider_response, provider_response).
key_type(provider_response_given_on, date).
key_type(lead_overseer_deems_explanation_insufficient, boolean).
key_type(competent_authority_deems_risks_not_addressed, boolean).
key_type(possible_decision_notification_given, boolean).
key_type(possible_decision_notification_received_on, date).
key_type(appropriate_contractual_arrangements_in_place, boolean).
key_type(suspension_decision_taken, boolean).
key_type(termination_required, boolean).
key_type(audited_figures_with_financial_entity_revenues_given_in_time, boolean).
key_type(audited_figures_with_union_revenues_given_in_time, boolean).
key_type(revenue_in_reporting_currency_minor_units, non_negative_integer).
key_type(reporting_currency_minor_units_per_unit, non_negative_integer).
key_type(euro_rate_currency_units_numerator, non_negative_integer).
key_type(euro_rate_currency_units_denominator, non_negative_integer).
key_type(overall_annual_costs_estimated, non_negative_integer).
key_type(turnover_coefficient_numerator, non_negative_integer).
key_type(turnover_coefficient_denominator, non_negative_integer).
key_type(fee_year_is_first_year_of_designation, boolean).
key_type(provider_on_first_published_list, boolean).
key_type(first_list_overall_estimated_expenditure, non_negative_integer).
key_type(first_list_number_of_designated_providers, non_negative_integer).
key_type(designation_date, date).
key_type(designation_requested_under_article_31_11, boolean).
key_type(fee_year, non_negative_integer).
key_type(subject_to_oversight_on_1_january, boolean).
key_type(fee_paid, boolean).
key_type(fee_paid_on, date).
key_type(assessment_date, date).

key_added_check(provider_designated_as_critical, none).
key_added_check(recommendations_issued_to_provider, none).
key_added_check(recommendations_received_on, input_year_date).
key_added_check(provider_response, none).
key_added_check(provider_response_given_on, input_year_date).
key_added_check(lead_overseer_deems_explanation_insufficient, none).
key_added_check(competent_authority_deems_risks_not_addressed, none).
key_added_check(possible_decision_notification_given, none).
key_added_check(possible_decision_notification_received_on, input_year_date).
key_added_check(appropriate_contractual_arrangements_in_place, none).
key_added_check(suspension_decision_taken, none).
key_added_check(termination_required, none).
key_added_check(audited_figures_with_financial_entity_revenues_given_in_time, none).
key_added_check(audited_figures_with_union_revenues_given_in_time, none).
key_added_check(revenue_in_reporting_currency_minor_units, none).
key_added_check(reporting_currency_minor_units_per_unit, at_least_one).
key_added_check(euro_rate_currency_units_numerator, at_least_one).
key_added_check(euro_rate_currency_units_denominator, at_least_one).
key_added_check(overall_annual_costs_estimated, none).
key_added_check(turnover_coefficient_numerator, none).
key_added_check(turnover_coefficient_denominator, at_least_one).
key_added_check(fee_year_is_first_year_of_designation, none).
key_added_check(provider_on_first_published_list, none).
key_added_check(first_list_overall_estimated_expenditure, none).
key_added_check(first_list_number_of_designated_providers, at_least_one).
key_added_check(designation_date, input_year_date).
key_added_check(designation_requested_under_article_31_11, none).
key_added_check(fee_year, input_year).
key_added_check(subject_to_oversight_on_1_january, none).
key_added_check(fee_paid, none).
key_added_check(fee_paid_on, input_year_date).
key_added_check(assessment_date, input_year_date).

earliest_input_year(1900).

latest_input_year(2199).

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
    value_in_contract_t(Key, Type, Value, ValueInType),
    values_in_type_t(Elements, Key, Type, RestInType),
    truth_and(ValueInType, RestInType, T).
values_in_type_t([attribute(ElementKey, _)|Elements], Key, Type, T) :-
    ElementKey \== Key,
    values_in_type_t(Elements, Key, Type, T).

value_in_contract_t(Key, Type, Value, T) :-
    term_variables(Value, Variables),
    ground_value_in_contract_t(Variables, Key, Type, Value, T).

ground_value_in_contract_t([_|_], _, _, _, false).
ground_value_in_contract_t([], Key, Type, Value, T) :-
    in_type_t(Type, Value, TypeHolds),
    added_check_t(TypeHolds, Key, Value, T).

added_check_t(false, _, _, false).
added_check_t(true, Key, Value, T) :-
    key_added_check(Key, Check),
    added_value_t(Check, Value, T).

added_value_t(none, _, true).
added_value_t(at_least_one, Value, T) :-
    at_least_one_t(Value, T).
added_value_t(input_year, Value, T) :-
    input_year_t(Value, T).
added_value_t(input_year_date, date(Year, _, _), T) :-
    input_year_t(Year, T).

input_year_t(Year, T) :-
    earliest_input_year(Earliest),
    latest_input_year(Latest),
    between_t(Earliest, Latest, Year, T).

at_least_one_t(Value, true) :-
    Value >= 1.
at_least_one_t(Value, false) :-
    Value < 1.

in_type_t(provider_response, Value, T) :-
    in_type_t(enum([intention_to_follow, reasoned_explanation, no_response]), Value, T).
in_type_t(boolean, Value, T) :-
    memberd_t(Value, [true, false], T).
in_type_t(date, Value, T) :-
    calendar_date_t(Value, T).
in_type_t(enum(Values), Value, T) :-
    memberd_t(Value, Values, T).
in_type_t(non_negative_integer, Value, T) :-
    non_negative_integer_t(Value, T).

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
gregorian_leap_year_t(0, CenturyRemainder, FourCenturyRemainder, true) :-
    CenturyRemainder =\= 0,
    FourCenturyRemainder =\= 0.
gregorian_leap_year_t(_, 0, FourCenturyRemainder, false) :-
    FourCenturyRemainder =\= 0.
gregorian_leap_year_t(FourYearRemainder, CenturyRemainder, _, false) :-
    FourYearRemainder =\= 0,
    CenturyRemainder =\= 0.

non_negative_integer_t(Value, T) :-
    integer_t(Value, IsInteger),
    not_below_zero_t(IsInteger, Value, T).

not_below_zero_t(false, _, false).
not_below_zero_t(true, Value, true) :-
    Value >= 0.
not_below_zero_t(true, Value, false) :-
    Value < 0.

kernel_day_number(date(YearNumber, MonthNumber, DayOfMonth), DayNumber) :-
    YearShift is (14 - MonthNumber) // 12,
    MarchYear is YearNumber - YearShift,
    EraNumber is MarchYear // 400,
    YearOfEra is MarchYear - EraNumber * 400,
    MarchMonth is (MonthNumber + 9) mod 12,
    DayOfYear is (153 * MarchMonth + 2) // 5 + DayOfMonth - 1,
    DayOfEra is YearOfEra * 365 + YearOfEra // 4 - YearOfEra // 100 + DayOfYear,
    DayNumber is EraNumber * 146097 + DayOfEra - 719468.

date_of_day_number(DayNumber, date(YearNumber, MonthNumber, DayOfMonth)) :-
    ShiftedDays is DayNumber + 719468,
    EraNumber is ShiftedDays // 146097,
    DayOfEra is ShiftedDays - EraNumber * 146097,
    YearOfEra is (DayOfEra - DayOfEra // 1460 + DayOfEra // 36524 - DayOfEra // 146096) // 365,
    MarchYear is YearOfEra + EraNumber * 400,
    DayOfYear is DayOfEra - (365 * YearOfEra + YearOfEra // 4 - YearOfEra // 100),
    MarchMonth is (5 * DayOfYear + 2) // 153,
    DayOfMonth is DayOfYear - (153 * MarchMonth + 2) // 5 + 1,
    MonthNumber is (MarchMonth + 2) mod 12 + 1,
    YearNumber is MarchYear + (14 - MonthNumber) // 12.

kernel_date_plus_days(Date, Days, LaterDate) :-
    kernel_day_number(Date, DayNumber),
    LaterDayNumber is DayNumber + Days,
    date_of_day_number(LaterDayNumber, LaterDate).

kernel_date_on_or_before(Earlier, Later) :-
    kernel_day_number(Earlier, EarlierDayNumber),
    kernel_day_number(Later, LaterDayNumber),
    EarlierDayNumber =< LaterDayNumber.

kernel_date_after(Later, Earlier) :-
    kernel_day_number(Later, LaterDayNumber),
    kernel_day_number(Earlier, EarlierDayNumber),
    LaterDayNumber > EarlierDayNumber.

kernel_days_to_year_end_inclusive(date(YearNumber, MonthNumber, DayOfMonth), Days) :-
    kernel_day_number(date(YearNumber, MonthNumber, DayOfMonth), DayNumber),
    kernel_day_number(date(YearNumber, 12, 31), YearEndDayNumber),
    Days is YearEndDayNumber - DayNumber + 1.

kernel_year_days(YearNumber, Days) :-
    leap_year_t(YearNumber, IsLeapYear),
    year_length(IsLeapYear, Days).

year_length(true, 366).
year_length(false, 365).

kernel_reduced_amount(Numerator, _, amount(0, 1)) :-
    Numerator =:= 0.
kernel_reduced_amount(Numerator, Denominator, amount(ReducedNumerator, ReducedDenominator)) :-
    Numerator > 0,
    greatest_common_divisor(Numerator, Denominator, Divisor),
    ReducedNumerator is Numerator // Divisor,
    ReducedDenominator is Denominator // Divisor.

greatest_common_divisor(First, Second, First) :-
    Second =:= 0.
greatest_common_divisor(First, Second, Divisor) :-
    Second > 0,
    Remainder is First mod Second,
    greatest_common_divisor(Second, Remainder, Divisor).

test(a_well_formed_profile_has_no_problem) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(fee_year, 2025), attribute(fee_paid, true)], Problems),
    Problems == [].
test(a_fee_year_of_five_is_wrong_type) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(fee_year, 5)], Problems),
    Problems == [wrong_type(fee_year)].
test(a_fee_year_of_2200_is_wrong_type) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(fee_year, 2200)], Problems),
    Problems == [wrong_type(fee_year)].
test(a_zero_denominator_is_wrong_type) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(turnover_coefficient_denominator, 0)], Problems),
    Problems == [wrong_type(turnover_coefficient_denominator)].
test(a_zero_numerator_is_no_problem) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(turnover_coefficient_numerator, 0)], Problems),
    Problems == [].
test(a_date_before_1900_is_wrong_type) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(assessment_date, date(1899, 12, 31))], Problems),
    Problems == [wrong_type(assessment_date)].
test(the_twenty_ninth_of_february_2023_is_wrong_type) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(fee_paid_on, date(2023, 2, 29))], Problems),
    Problems == [wrong_type(fee_paid_on)].
test(a_duplicate_key_is_named_once) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(fee_paid, true), attribute(fee_paid, 7)], Problems),
    Problems == [duplicate_key(fee_paid)].
test(an_unbound_profile_is_wrong_type) :-
    dora_oversight_followup_fees_and_cooperation_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(an_unknown_key_comes_after_contract_keys) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(colour, red), attribute(fee_paid, unsure)], Problems),
    Problems == [wrong_type(fee_paid), unknown_key(colour)].
test(sixty_days_after_the_first_of_january_2024) :-
    kernel_date_plus_days(date(2024, 1, 1), 60, LaterDate),
    LaterDate == date(2024, 3, 1).
test(the_day_number_of_the_first_of_january_2024) :-
    kernel_day_number(date(2024, 1, 1), DayNumber),
    DayNumber =:= 19723.
test(a_leap_year_has_366_days_to_its_end) :-
    kernel_days_to_year_end_inclusive(date(2024, 1, 1), Days),
    Days =:= 366.
test(the_last_day_of_the_year_counts_one_day) :-
    kernel_days_to_year_end_inclusive(date(2025, 12, 31), Days),
    Days =:= 1.
test(the_year_1900_is_not_a_leap_year) :-
    kernel_year_days(1900, Days),
    Days =:= 365.
test(an_amount_is_reduced) :-
    kernel_reduced_amount(10, 4, Amount),
    Amount == amount(5, 2).
test(nothing_is_zero_over_one) :-
    kernel_reduced_amount(0, 7, Amount),
    Amount == amount(0, 1).
test(a_day_is_on_or_before_itself) :-
    kernel_date_on_or_before(date(2025, 4, 30), date(2025, 4, 30)).
test(the_next_day_is_after) :-
    kernel_date_after(date(2025, 5, 1), date(2025, 4, 30)).

test(a_day_is_not_after_itself, fail) :-
    kernel_date_after(date(2025, 4, 30), date(2025, 4, 30)).
