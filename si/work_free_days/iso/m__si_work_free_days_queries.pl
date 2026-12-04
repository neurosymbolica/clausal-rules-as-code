% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_work_free_days_queries, [work_free_day/3, work_free_days_between/3, work_free_days_profile_keys/1, work_free_days_what_if/4, date/0, from/0, to/0, not_a_holiday/0, outside_pinned_period/0, to_before_from/0, work_free/1, holiday_not_work_free/1, work_free/2, holiday_not_work_free/2, indeterminate/1, input_problems/1, new_year/0, preseren_day_slovenian_cultural_holiday/0, day_of_uprising_against_occupation/0, labour_day/0, primoz_trubar_day/0, statehood_day/0, unification_of_prekmurje_slovenes_with_the_mother_nation/0, incorporation_of_primorska_into_the_homeland/0, slovenian_sports_day/0, sovereignty_day/0, remembrance_day_for_the_dead/0, science_day/0, rudolf_maister_day/0, independence_and_unity_day/0, easter_sunday/0, easter_monday/0, whit_sunday/0, assumption_day/0, reformation_day/0, christmas/0, annexation_of_prekmurje_and_unification_of_prekmurje_slovenes_with_the_mother_nation/0, triglav_day/0, return_of_primorska_to_the_homeland/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__si_work_free_days_kernel, [work_free_days_input_problems/2]).
:- use_module(m__si_work_free_days_work_free_days, [decide_work_free_days/2, decide_work_free_days_between/2, work_free_days_status/2]).

work_free_day(Profile, Result, Citations) :-
    decide_work_free_days(Profile, work_free_days_verdict(Result, Citations)).

work_free_days_between(Profile, Result, Citations) :-
    decide_work_free_days_between(Profile, work_free_days_between_verdict(Result, Citations)).

work_free_days_profile_keys([date, from, to]).

work_free_days_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    work_free_days_status(Hypothesis, NewStatus).

override_attribute([], OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)]).
override_attribute([attribute(ElementKey, _)|Elements], OverriddenKey, NewValue, NewAttributes) :-
    ElementKey == OverriddenKey,
    override_attribute(Elements, OverriddenKey, NewValue, NewAttributes).
override_attribute([attribute(ElementKey, ElementValue)|Elements], OverriddenKey, NewValue, [attribute(ElementKey, ElementValue)|NewAttributes]) :-
    ElementKey \== OverriddenKey,
    override_attribute(Elements, OverriddenKey, NewValue, NewAttributes).

date.

from.

to.

not_a_holiday.

outside_pinned_period.

to_before_from.

new_year.

preseren_day_slovenian_cultural_holiday.

day_of_uprising_against_occupation.

labour_day.

primoz_trubar_day.

statehood_day.

unification_of_prekmurje_slovenes_with_the_mother_nation.

incorporation_of_primorska_into_the_homeland.

slovenian_sports_day.

sovereignty_day.

remembrance_day_for_the_dead.

science_day.

rudolf_maister_day.

independence_and_unity_day.

easter_sunday.

easter_monday.

whit_sunday.

assumption_day.

reformation_day.

christmas.

annexation_of_prekmurje_and_unification_of_prekmurje_slovenes_with_the_mother_nation.

triglav_day.

return_of_primorska_to_the_homeland.

day_name(new_year).
day_name(preseren_day_slovenian_cultural_holiday).
day_name(day_of_uprising_against_occupation).
day_name(labour_day).
day_name(primoz_trubar_day).
day_name(statehood_day).
day_name(unification_of_prekmurje_slovenes_with_the_mother_nation).
day_name(incorporation_of_primorska_into_the_homeland).
day_name(slovenian_sports_day).
day_name(sovereignty_day).
day_name(remembrance_day_for_the_dead).
day_name(science_day).
day_name(rudolf_maister_day).
day_name(independence_and_unity_day).
day_name(easter_sunday).
day_name(easter_monday).
day_name(whit_sunday).
day_name(assumption_day).
day_name(reformation_day).
day_name(christmas).
day_name(annexation_of_prekmurje_and_unification_of_prekmurje_slovenes_with_the_mother_nation).
day_name(triglav_day).
day_name(return_of_primorska_to_the_homeland).

work_free(DayName) :-
    day_name(DayName).

holiday_not_work_free(DayName) :-
    day_name(DayName).

work_free(date(_CalendarYear, _MonthNumber, _DayNumber), DayName) :-
    day_name(DayName).

holiday_not_work_free(date(_CalendarYear, _MonthNumber, _DayNumber), DayName) :-
    day_name(DayName).

indeterminate([ProfileKey]) :-
    work_free_days_profile_keys(ProfileKeys),
    member(ProfileKey, ProfileKeys).

input_problems([_FirstProblem|_OtherProblems]).

test(christmas_2026_is_answered_once) :-
    findall(Result - Citations, work_free_day([attribute(date, date(2026, 12, 25))], Result, Citations), Answers),
    Answers == [work_free(christmas) - [cite(si_zpdpd_npb11_art_2), cite(si_zpdpd_i_art_2)]].
test(christmas_eve_2026_is_not_a_holiday) :-
    work_free_day([attribute(date, date(2026, 12, 24))], not_a_holiday, _).
test(the_span_lists_the_end_of_2026_once) :-
    findall(Result, work_free_days_between([attribute(from, date(2026, 12, 20)), attribute(to, date(2026, 12, 31))], Result, _), Results),
    Results == [[work_free(date(2026, 12, 25), christmas), work_free(date(2026, 12, 26), independence_and_unity_day)]].
test(the_span_before_the_period_is_outside) :-
    work_free_days_between([attribute(from, date(2025, 4, 22)), attribute(to, date(2025, 5, 31))], outside_pinned_period, []).
test(the_profile_keys_are_the_contract_keys) :-
    work_free_days_profile_keys([date, from, to]).
test(the_constructors_name_the_day_atoms) :-
    findall(DayName, work_free(DayName), DayNames),
    length(DayNames, 23).
test(the_override_replaces_the_key) :-
    override_attribute([attribute(date, date(2026, 12, 24)), attribute(from, date(2026, 1, 1))], date, date(2026, 12, 25), Hypothesis),
    Hypothesis == [attribute(from, date(2026, 1, 1)), attribute(date, date(2026, 12, 25))].

test(christmas_eve_2026_is_not_work_free, fail) :-
    work_free_day([attribute(date, date(2026, 12, 24))], work_free(_), _).
test(the_span_before_the_period_is_not_a_list, fail) :-
    work_free_days_between([attribute(from, date(2025, 4, 22)), attribute(to, date(2025, 5, 31))], [], _).
test(the_constructors_refuse_a_foreign_atom, fail) :-
    work_free(easter_saturday).
