% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_deadlines_nis2_incident_report_deadlines, [report_period_end/6, report_deadline_met/8, notification_period_end_other_reading/7, decide_nis2_incident_report_deadlines/2, nis2_incident_report_deadlines_status/2, nis2_incident_report_deadlines_checklist/2, nis2_incident_report_deadlines_decision_resolvable/1, nis2_incident_report_deadlines_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(error), [must_be/2]).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__eu_nis2_incident_report_deadlines_kernel, [nis2_incident_report_deadlines_input_problems/2]).
:- use_module(m__eu_nis2_incident_report_deadlines_citations, [implements/1]).

early_warning_citations([cite(eu_dir_2022_2555_art_23_4_a)]).

notification_period_citations(true, [cite(eu_dir_2022_2555_art_23_4)]).
notification_period_citations(false, [cite(eu_dir_2022_2555_art_23_4_b)]).

notification_deadline_citations([cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_b)]).

other_reading_citations([cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2), cite(eu_reg_1971_1182_art_3_2_a)]).

month_citations(final_report, [cite(eu_dir_2022_2555_art_23_4_d), cite(eu_reg_1971_1182_art_2_1), cite(eu_reg_1971_1182_art_2_2), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_1971_1182_art_3_3), cite(eu_reg_1971_1182_art_3_4), cite(eu_reg_1971_1182_art_3_5)]).
month_citations(progress_report, [cite(eu_dir_2022_2555_art_23_4_d), cite(eu_dir_2022_2555_art_23_4_e), cite(eu_reg_1971_1182_art_2_1), cite(eu_reg_1971_1182_art_2_2), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_1971_1182_art_3_3), cite(eu_reg_1971_1182_art_3_4), cite(eu_reg_1971_1182_art_3_5)]).
month_citations(final_report_after_handling, [cite(eu_dir_2022_2555_art_23_4_e), cite(eu_reg_1971_1182_art_2_1), cite(eu_reg_1971_1182_art_2_2), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_1971_1182_art_3_3), cite(eu_reg_1971_1182_art_3_4), cite(eu_reg_1971_1182_art_3_5)]).

report_steps([early_warning, incident_notification, final_report, progress_report, final_report_after_handling]).

weekday_reference(date(2001, 1, 1), 0).

nis2_incident_report_deadlines_status_values([met, not_met, ends, indeterminate, input_problems]).

report_period_end(Profile, Step, AnchorDate, AnchorHour, Result, Citations) :-
    period_end_query(start_of_hour, Profile, Step, AnchorDate, AnchorHour, Result, Citations).

notification_period_end_other_reading(Profile, Step, AnchorDate, AnchorHour, end_of_hour, Result, Citations) :-
    period_end_query(end_of_hour, Profile, Step, AnchorDate, AnchorHour, Result, Citations).

period_end_query(Reading, Profile, Step, AnchorDate, AnchorHour, Result, Citations) :-
    nis2_incident_report_deadlines_input_problems(Profile, ProfileProblems),
    period_argument_problems(Step, AnchorDate, AnchorHour, ArgumentProblems),
    append(ProfileProblems, ArgumentProblems, Problems),
    period_end_answer(Problems, Reading, Profile, Step, AnchorDate, AnchorHour, Result, Citations).

period_end_answer([Problem|Problems], _, _, _, _, _, input_problems([Problem|Problems]), []).
period_end_answer([], Reading, Profile, Step, AnchorDate, AnchorHour, Result, Citations) :-
    step_period_end(Reading, Step, Profile, AnchorDate, AnchorHour, Result, Citations).

report_deadline_met(Profile, Step, AnchorDate, AnchorHour, ActionDate, ActionHour, Result, Citations) :-
    nis2_incident_report_deadlines_input_problems(Profile, ProfileProblems),
    deadline_argument_problems(Step, AnchorDate, AnchorHour, ActionDate, ActionHour, ArgumentProblems),
    append(ProfileProblems, ArgumentProblems, Problems),
    deadline_met_answer(Problems, Profile, Step, AnchorDate, AnchorHour, ActionDate, ActionHour, Result, Citations).

deadline_met_answer([Problem|Problems], _, _, _, _, _, _, input_problems([Problem|Problems]), []).
deadline_met_answer([], Profile, Step, AnchorDate, AnchorHour, ActionDate, ActionHour, Result, Citations) :-
    step_deadline_met(Step, Profile, AnchorDate, AnchorHour, ActionDate, ActionHour, Result, Citations).

period_argument_problems(Step, AnchorDate, AnchorHour, Problems) :-
    step_argument_t(Step, StepIsValid),
    date_argument_t(AnchorDate, AnchorDateIsValid),
    hour_argument_t(AnchorHour, AnchorHourIsValid),
    argument_problems([StepIsValid - step, AnchorDateIsValid - anchor_date, AnchorHourIsValid - anchor_hour], Problems).

deadline_argument_problems(Step, AnchorDate, AnchorHour, ActionDate, ActionHour, Problems) :-
    step_argument_t(Step, StepIsValid),
    date_argument_t(AnchorDate, AnchorDateIsValid),
    hour_argument_t(AnchorHour, AnchorHourIsValid),
    date_argument_t(ActionDate, ActionDateIsValid),
    hour_argument_t(ActionHour, ActionHourIsValid),
    argument_problems([StepIsValid - step, AnchorDateIsValid - anchor_date, AnchorHourIsValid - anchor_hour, ActionDateIsValid - action_date, ActionHourIsValid - action_hour], WrongTypeProblems),
    truth_all([StepIsValid, AnchorDateIsValid, AnchorHourIsValid, ActionDateIsValid, ActionHourIsValid], AllAreValid),
    before_anchor_problems(AllAreValid, AnchorDate, AnchorHour, ActionDate, ActionHour, OrderProblems),
    append(WrongTypeProblems, OrderProblems, Problems).

argument_problems([], []).
argument_problems([true - _|Checks], Problems) :-
    argument_problems(Checks, Problems).
argument_problems([false - ArgumentName|Checks], [wrong_type(ArgumentName)|Problems]) :-
    argument_problems(Checks, Problems).

before_anchor_problems(false, _, _, _, _, []).
before_anchor_problems(true, AnchorDate, AnchorHour, ActionDate, ActionHour, Problems) :-
    implements(eu_dir_2022_2555_art_23_4),
    day_number(AnchorDate, AnchorDayNumber),
    day_number(ActionDate, ActionDayNumber),
    moment_order_problems(AnchorDayNumber, AnchorHour, ActionDayNumber, ActionHour, Problems).

moment_order_problems(AnchorDayNumber, _, ActionDayNumber, _, [contradictory_inputs([anchor_date, action_date])]) :-
    implements(eu_dir_2022_2555_art_23_4),
    ActionDayNumber #< AnchorDayNumber.
moment_order_problems(AnchorDayNumber, _, ActionDayNumber, _, []) :-
    implements(eu_dir_2022_2555_art_23_4),
    ActionDayNumber #> AnchorDayNumber.
moment_order_problems(AnchorDayNumber, AnchorHour, ActionDayNumber, ActionHour, [contradictory_inputs([anchor_hour, action_hour])]) :-
    implements(eu_dir_2022_2555_art_23_4),
    ActionDayNumber #= AnchorDayNumber,
    ActionHour #< AnchorHour.
moment_order_problems(AnchorDayNumber, AnchorHour, ActionDayNumber, ActionHour, []) :-
    implements(eu_dir_2022_2555_art_23_4),
    ActionDayNumber #= AnchorDayNumber,
    ActionHour #>= AnchorHour.

step_argument_t(Step, IsValid) :-
    term_variables(Step, Variables),
    ground_step_t(Variables, Step, IsValid).

ground_step_t([_|_], _, false).
ground_step_t([], Step, IsValid) :-
    report_steps(Steps),
    memberd_t(Step, Steps, IsValid).

hour_argument_t(Hour, IsValid) :-
    term_variables(Hour, Variables),
    ground_hour_t(Variables, Hour, IsValid).

ground_hour_t([_|_], _, false).
ground_hour_t([], Hour, IsValid) :-
    integer_t(Hour, IsInteger),
    hour_range_t(IsInteger, Hour, IsValid).

hour_range_t(false, _, false).
hour_range_t(true, Hour, IsValid) :-
    LastHour #= 24 - 1,
    between_t(0, LastHour, Hour, IsValid).

date_argument_t(Value, IsValid) :-
    term_variables(Value, Variables),
    ground_date_t(Variables, Value, IsValid).

ground_date_t([_|_], _, false).
ground_date_t([], Value, IsValid) :-
    date_term_t(Value, IsValid).

date_term_t(date(Year, Month, DayOfMonth), IsValid) :-
    integer_t(Year, YearIsInteger),
    integer_t(Month, MonthIsInteger),
    integer_t(DayOfMonth, DayIsInteger),
    truth_all([YearIsInteger, MonthIsInteger, DayIsInteger], AllAreIntegers),
    calendar_day_t(AllAreIntegers, Year, Month, DayOfMonth, IsValid).
date_term_t(Value, false) :-
    Value \= date(_, _, _).

calendar_day_t(false, _, _, _, false).
calendar_day_t(true, Year, Month, DayOfMonth, IsValid) :-
    MinimumYear #= 1,
    MaximumYear #= 9999,
    between_t(MinimumYear, MaximumYear, Year, IsInputYear),
    calendar_month_t(IsInputYear, Year, Month, DayOfMonth, IsValid).

calendar_month_t(false, _, _, _, false).
calendar_month_t(true, Year, Month, DayOfMonth, IsValid) :-
    LastMonth #= 12,
    between_t(1, LastMonth, Month, IsMonth),
    calendar_day_of_month_t(IsMonth, Year, Month, DayOfMonth, IsValid).

calendar_day_of_month_t(false, _, _, _, false).
calendar_day_of_month_t(true, Year, Month, DayOfMonth, IsValid) :-
    month_length(Year, Month, MonthLength),
    between_t(1, MonthLength, DayOfMonth, IsValid).

integer_t(Value, Truth) :-
    catch(integer_truth(Value, Truth), _, Truth = false).

integer_truth(Value, true) :-
    must_be(integer, Value).

between_t(Lowest, Highest, Number, true) :-
    Number #>= Lowest,
    Number #=< Highest.
between_t(Lowest, _, Number, false) :-
    Number #< Lowest.
between_t(_, Highest, Number, false) :-
    Number #> Highest.

truth_and(true, Truth, Truth).
truth_and(false, _, false).

truth_all([], true).
truth_all([Truth|Truths], AllTrue) :-
    truth_all(Truths, RestTrue),
    truth_and(Truth, RestTrue, AllTrue).

profile_key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
profile_key_state(Profile, Key, given(Value)) :-
    profile_get(Profile, Key, Value).

step_period_end(Reading, early_warning, _, AnchorDate, AnchorHour, ends(EndTerm), Citations) :-
    implements(eu_dir_2022_2555_art_23_4_a),
    LimitHours #= 24,
    hour_period_end(Reading, AnchorDate, AnchorHour, LimitHours, EndTerm),
    early_warning_citations(StepCitations),
    reading_citations(Reading, StepCitations, Citations).
step_period_end(Reading, incident_notification, Profile, AnchorDate, AnchorHour, Result, Citations) :-
    profile_key_state(Profile, trust_service_provider_incident_affects_trust_services, TrustServiceState),
    notification_period_end(TrustServiceState, Reading, AnchorDate, AnchorHour, Result, Citations).
step_period_end(_, Step, Profile, AnchorDate, _, Result, Citations) :-
    month_citations(Step, StepCitations),
    profile_key_state(Profile, public_holidays, HolidayState),
    month_period_end(HolidayState, AnchorDate, StepCitations, Result, Citations).

notification_period_end(absent, _, _, _, indeterminate([trust_service_provider_incident_affects_trust_services]), []).
notification_period_end(given(true), Reading, AnchorDate, AnchorHour, ends(EndTerm), Citations) :-
    implements(eu_dir_2022_2555_art_23_4),
    LimitHours #= 24,
    hour_period_end(Reading, AnchorDate, AnchorHour, LimitHours, EndTerm),
    notification_period_citations(true, StepCitations),
    reading_citations(Reading, StepCitations, Citations).
notification_period_end(given(false), Reading, AnchorDate, AnchorHour, ends(EndTerm), Citations) :-
    implements(eu_dir_2022_2555_art_23_4_b),
    LimitHours #= 72,
    hour_period_end(Reading, AnchorDate, AnchorHour, LimitHours, EndTerm),
    notification_period_citations(false, StepCitations),
    reading_citations(Reading, StepCitations, Citations).

month_period_end(absent, _, _, indeterminate([public_holidays]), []).
month_period_end(given(Holidays), AnchorDate, StepCitations, ends(period_end(LastDate, EndHour)), StepCitations) :-
    implements(eu_reg_1971_1182_art_3_2_c),
    EndHour #= 24,
    nominal_last_day(AnchorDate, NominalDate),
    last_day_number(AnchorDate, NominalDate, Holidays, LastDayNumber),
    day_date(LastDayNumber, LastDate).

reading_citations(start_of_hour, Citations, Citations).
reading_citations(end_of_hour, StepCitations, Citations) :-
    other_reading_citations(ReadingCitations),
    append(StepCitations, ReadingCitations, Citations).

hour_period_end(Reading, AnchorDate, AnchorHour, LimitHours, EndTerm) :-
    reading_period_hours(Reading, LimitHours, PeriodHours),
    hour_end_instant(AnchorDate, AnchorHour, PeriodHours, EndInstant),
    instant_period_end(EndInstant, EndTerm).

reading_period_hours(start_of_hour, LimitHours, LimitHours) :-
    implements(eu_dir_2022_2555_art_23_4_a).
reading_period_hours(end_of_hour, LimitHours, PeriodHours) :-
    implements(eu_reg_1971_1182_art_3_2_a),
    PeriodHours #= LimitHours + 1.

hour_end_instant(AnchorDate, AnchorHour, PeriodHours, EndInstant) :-
    implements(eu_dir_2022_2555_art_23_4_a),
    day_number(AnchorDate, AnchorDayNumber),
    EndInstant #= AnchorDayNumber * 24 + AnchorHour + PeriodHours.

instant_period_end(Instant, period_end(EndDate, EndHour)) :-
    EndDayNumber #= Instant // 24,
    EndHour #= Instant mod 24,
    day_date(EndDayNumber, EndDate).

action_instant(ActionDate, ActionHour, ActionInstant) :-
    implements(eu_dir_2022_2555_art_23_4),
    day_number(ActionDate, ActionDayNumber),
    ActionInstant #= ActionDayNumber * 24 + ActionHour + 1.

nominal_last_day(date(Year, Month, DayOfMonth), date(LastYear, LastMonth, LastDayOfMonth)) :-
    implements(eu_reg_1971_1182_art_1),
    implements(eu_reg_1971_1182_art_3_2_c),
    MonthIndex #= Year * 12 + Month - 1 + 1,
    LastYear #= MonthIndex // 12,
    LastMonth #= MonthIndex mod 12 + 1,
    month_length(LastYear, LastMonth, MonthLength),
    LastDayOfMonth #= min(DayOfMonth, MonthLength).

last_day_number(AnchorDate, NominalDate, Holidays, LastDayNumber) :-
    implements(eu_reg_1971_1182_art_3_4),
    day_number(NominalDate, NominalDayNumber),
    move_to_working_day(NominalDayNumber, Holidays, MovedDayNumber),
    day_number(AnchorDate, AnchorDayNumber),
    FirstDayNumber #= AnchorDayNumber + 1,
    working_day_floor(FirstDayNumber, MovedDayNumber, Holidays, LastDayNumber).

earliest_last_day_number(NominalDate, EarliestDayNumber) :-
    implements(eu_reg_1971_1182_art_3_4),
    day_number(NominalDate, NominalDayNumber),
    move_to_working_day(NominalDayNumber, [], EarliestDayNumber).

move_to_working_day(DayNumber, Holidays, MovedDayNumber) :-
    implements(eu_reg_1971_1182_art_3_4),
    working_day_t(DayNumber, Holidays, IsWorkingDay),
    move_step(IsWorkingDay, DayNumber, Holidays, MovedDayNumber).

move_step(true, DayNumber, _, DayNumber).
move_step(false, DayNumber, Holidays, MovedDayNumber) :-
    NextDayNumber #= DayNumber + 1,
    move_to_working_day(NextDayNumber, Holidays, MovedDayNumber).

working_day_floor(FirstDayNumber, MovedDayNumber, Holidays, LastDayNumber) :-
    implements(eu_reg_1971_1182_art_3_5),
    count_working_days(FirstDayNumber, MovedDayNumber, Holidays, WorkingDayCount),
    MinimumCount #= 2,
    floor_answer(WorkingDayCount, MinimumCount, FirstDayNumber, MovedDayNumber, Holidays, LastDayNumber).

floor_answer(WorkingDayCount, MinimumCount, _, MovedDayNumber, _, MovedDayNumber) :-
    implements(eu_reg_1971_1182_art_3_5),
    WorkingDayCount #>= MinimumCount.
floor_answer(WorkingDayCount, MinimumCount, FirstDayNumber, _, Holidays, LastDayNumber) :-
    implements(eu_reg_1971_1182_art_3_5),
    WorkingDayCount #< MinimumCount,
    nth_working_day(FirstDayNumber, Holidays, MinimumCount, LastDayNumber).

count_working_days(FromDayNumber, ToDayNumber, _, 0) :-
    FromDayNumber #> ToDayNumber.
count_working_days(FromDayNumber, ToDayNumber, Holidays, WorkingDayCount) :-
    implements(eu_reg_1971_1182_art_3_5),
    FromDayNumber #=< ToDayNumber,
    working_day_t(FromDayNumber, Holidays, IsWorkingDay),
    truth_count(IsWorkingDay, DayCount),
    NextDayNumber #= FromDayNumber + 1,
    count_working_days(NextDayNumber, ToDayNumber, Holidays, RestCount),
    WorkingDayCount #= RestCount + DayCount.

truth_count(true, 1).
truth_count(false, 0).

nth_working_day(DayNumber, Holidays, Remaining, ResultDayNumber) :-
    implements(eu_reg_1971_1182_art_3_5),
    working_day_t(DayNumber, Holidays, IsWorkingDay),
    nth_step(IsWorkingDay, DayNumber, Holidays, Remaining, ResultDayNumber).

nth_step(true, DayNumber, _, 1, DayNumber).
nth_step(true, DayNumber, Holidays, Remaining, ResultDayNumber) :-
    Remaining #> 1,
    NextDayNumber #= DayNumber + 1,
    RestRemaining #= Remaining - 1,
    nth_working_day(NextDayNumber, Holidays, RestRemaining, ResultDayNumber).
nth_step(false, DayNumber, Holidays, Remaining, ResultDayNumber) :-
    NextDayNumber #= DayNumber + 1,
    nth_working_day(NextDayNumber, Holidays, Remaining, ResultDayNumber).

working_day_t(DayNumber, Holidays, IsWorkingDay) :-
    implements(eu_reg_1971_1182_art_2_2),
    weekday_index(DayNumber, WeekdayIndex),
    weekend_t(WeekdayIndex, IsWeekend),
    weekday_working_t(IsWeekend, DayNumber, Holidays, IsWorkingDay).

weekday_working_t(true, _, _, false).
weekday_working_t(false, DayNumber, Holidays, IsWorkingDay) :-
    implements(eu_reg_1971_1182_art_2_1),
    day_date(DayNumber, DayDate),
    memberd_t(DayDate, Holidays, IsHoliday),
    truth_not(IsHoliday, IsWorkingDay).

truth_not(true, false).
truth_not(false, true).

weekend_t(WeekdayIndex, true) :-
    WeekdayIndex #>= 5.
weekend_t(WeekdayIndex, false) :-
    WeekdayIndex #< 5.

weekday_index(DayNumber, WeekdayIndex) :-
    weekday_reference(ReferenceDate, ReferenceIndex),
    day_number(ReferenceDate, ReferenceDayNumber),
    WeekdayIndex #= (DayNumber - ReferenceDayNumber + ReferenceIndex) mod 7.

day_number(date(Year, Month, DayOfMonth), DayNumber) :-
    march_based(Year, Month, MarchYear, MarchMonth),
    Era #= MarchYear // 400,
    YearOfEra #= MarchYear - Era * 400,
    DayOfYear #= (153 * MarchMonth + 2) // 5 + DayOfMonth - 1,
    DayOfEra #= YearOfEra * 365 + YearOfEra // 4 - YearOfEra // 100 + DayOfYear,
    DayNumber #= Era * 146097 + DayOfEra.

march_based(Year, Month, MarchYear, MarchMonth) :-
    Month #< 3,
    MarchYear #= Year - 1,
    MarchMonth #= Month + 9.
march_based(Year, Month, Year, MarchMonth) :-
    Month #> 2,
    MarchMonth #= Month - 3.

day_date(DayNumber, date(Year, Month, DayOfMonth)) :-
    Era #= DayNumber // 146097,
    DayOfEra #= DayNumber - Era * 146097,
    YearOfEra #= (DayOfEra - DayOfEra // 1460 + DayOfEra // 36524 - DayOfEra // 146096) // 365,
    DayOfYear #= DayOfEra - (365 * YearOfEra + YearOfEra // 4 - YearOfEra // 100),
    MarchMonth #= (5 * DayOfYear + 2) // 153,
    DayOfMonth #= DayOfYear - (153 * MarchMonth + 2) // 5 + 1,
    MarchYear #= YearOfEra + Era * 400,
    civil_month(MarchMonth, MarchYear, Year, Month).

civil_month(MarchMonth, MarchYear, MarchYear, Month) :-
    MarchMonth #< 10,
    Month #= MarchMonth + 3.
civil_month(MarchMonth, MarchYear, Year, Month) :-
    MarchMonth #>= 10,
    Month #= MarchMonth - 9,
    Year #= MarchYear + 1.

month_length(_, 1, 31).
month_length(Year, 2, MonthLength) :-
    leap_year_t(Year, IsLeapYear),
    february_length(IsLeapYear, MonthLength).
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
    FourYearRemainder #= Year mod 4,
    CenturyRemainder #= Year mod 100,
    FourCenturyRemainder #= Year mod 400,
    gregorian_leap_year_t(FourYearRemainder, CenturyRemainder, FourCenturyRemainder, IsLeapYear).

gregorian_leap_year_t(_, _, 0, true).
gregorian_leap_year_t(0, CenturyRemainder, _, true) :-
    CenturyRemainder #> 0.
gregorian_leap_year_t(_, 0, FourCenturyRemainder, false) :-
    FourCenturyRemainder #> 0.
gregorian_leap_year_t(FourYearRemainder, _, _, false) :-
    FourYearRemainder #> 0.

step_deadline_met(early_warning, _, AnchorDate, AnchorHour, ActionDate, ActionHour, Result, Citations) :-
    implements(eu_dir_2022_2555_art_23_4_a),
    LimitHours #= 24,
    hour_end_instant(AnchorDate, AnchorHour, LimitHours, EndInstant),
    action_instant(ActionDate, ActionHour, ActionInstant),
    early_warning_citations(Citations),
    within_answer(ActionInstant, EndInstant, Result).
step_deadline_met(incident_notification, Profile, AnchorDate, AnchorHour, ActionDate, ActionHour, Result, Citations) :-
    implements(eu_dir_2022_2555_art_23_4_b),
    ShortLimitHours #= 24,
    LongLimitHours #= 72,
    hour_end_instant(AnchorDate, AnchorHour, ShortLimitHours, ShortEndInstant),
    hour_end_instant(AnchorDate, AnchorHour, LongLimitHours, LongEndInstant),
    action_instant(ActionDate, ActionHour, ActionInstant),
    notification_deadline_citations(StepCitations),
    notification_deadline_answer(ActionInstant, ShortEndInstant, LongEndInstant, Profile, StepCitations, Result, Citations).
step_deadline_met(Step, Profile, AnchorDate, _, ActionDate, _, Result, Citations) :-
    implements(eu_reg_1971_1182_art_3_2_c),
    month_citations(Step, StepCitations),
    nominal_last_day(AnchorDate, NominalDate),
    earliest_last_day_number(NominalDate, EarliestDayNumber),
    day_number(ActionDate, ActionDayNumber),
    month_deadline_answer(ActionDayNumber, EarliestDayNumber, Profile, AnchorDate, NominalDate, StepCitations, Result, Citations).

within_answer(ActionInstant, EndInstant, met) :-
    ActionInstant #=< EndInstant.
within_answer(ActionInstant, EndInstant, not_met) :-
    ActionInstant #> EndInstant.

notification_deadline_answer(ActionInstant, ShortEndInstant, _, _, StepCitations, met, StepCitations) :-
    implements(eu_dir_2022_2555_art_23_4),
    ActionInstant #=< ShortEndInstant.
notification_deadline_answer(ActionInstant, ShortEndInstant, LongEndInstant, _, StepCitations, not_met, StepCitations) :-
    implements(eu_dir_2022_2555_art_23_4_b),
    ActionInstant #> ShortEndInstant,
    ActionInstant #> LongEndInstant.
notification_deadline_answer(ActionInstant, ShortEndInstant, LongEndInstant, Profile, StepCitations, Result, Citations) :-
    implements(eu_dir_2022_2555_art_23_4),
    ActionInstant #> ShortEndInstant,
    ActionInstant #=< LongEndInstant,
    profile_key_state(Profile, trust_service_provider_incident_affects_trust_services, TrustServiceState),
    trust_service_deadline_answer(TrustServiceState, StepCitations, Result, Citations).

trust_service_deadline_answer(absent, _, indeterminate([trust_service_provider_incident_affects_trust_services]), []).
trust_service_deadline_answer(given(true), StepCitations, not_met, StepCitations) :-
    implements(eu_dir_2022_2555_art_23_4).
trust_service_deadline_answer(given(false), StepCitations, met, StepCitations) :-
    implements(eu_dir_2022_2555_art_23_4_b).

month_deadline_answer(ActionDayNumber, EarliestDayNumber, _, _, _, StepCitations, met, StepCitations) :-
    implements(eu_reg_1971_1182_art_3_4),
    ActionDayNumber #=< EarliestDayNumber.
month_deadline_answer(ActionDayNumber, EarliestDayNumber, Profile, AnchorDate, NominalDate, StepCitations, Result, Citations) :-
    implements(eu_reg_1971_1182_art_3_4),
    ActionDayNumber #> EarliestDayNumber,
    profile_key_state(Profile, public_holidays, HolidayState),
    holiday_deadline_answer(HolidayState, ActionDayNumber, AnchorDate, NominalDate, StepCitations, Result, Citations).

holiday_deadline_answer(absent, _, _, _, _, indeterminate([public_holidays]), []).
holiday_deadline_answer(given(Holidays), ActionDayNumber, AnchorDate, NominalDate, StepCitations, Result, StepCitations) :-
    implements(eu_reg_1971_1182_art_3_4),
    last_day_number(AnchorDate, NominalDate, Holidays, LastDayNumber),
    within_answer(ActionDayNumber, LastDayNumber, Result).

decide_nis2_incident_report_deadlines(Case, nis2_incident_report_deadlines_verdict(Result, Citations)) :-
    case_result(Case, Result, Citations).

case_result(period_end_case(Profile, Step, AnchorDate, AnchorHour), Result, Citations) :-
    report_period_end(Profile, Step, AnchorDate, AnchorHour, Result, Citations).
case_result(deadline_met_case(Profile, Step, AnchorDate, AnchorHour, ActionDate, ActionHour), Result, Citations) :-
    report_deadline_met(Profile, Step, AnchorDate, AnchorHour, ActionDate, ActionHour, Result, Citations).
case_result(other_reading_case(Profile, Step, AnchorDate, AnchorHour), Result, Citations) :-
    notification_period_end_other_reading(Profile, Step, AnchorDate, AnchorHour, _Reading, Result, Citations).

nis2_incident_report_deadlines_status(Case, Status) :-
    decide_nis2_incident_report_deadlines(Case, nis2_incident_report_deadlines_verdict(Status, _Citations)).

nis2_incident_report_deadlines_checklist(Case, [item(ItemIdentifier, Status, Citations)]) :-
    case_item(Case, ItemIdentifier),
    decide_nis2_incident_report_deadlines(Case, nis2_incident_report_deadlines_verdict(Status, Citations)).

case_item(period_end_case(_, _, _, _), report_period_end).
case_item(deadline_met_case(_, _, _, _, _, _), report_deadline_met).
case_item(other_reading_case(_, _, _, _), notification_period_end_other_reading).

nis2_incident_report_deadlines_decision_resolvable(Case) :-
    decide_nis2_incident_report_deadlines(Case, _Verdict).

test(calendar_round_trip_crosses_into_year_ten_thousand) :-
    day_number(date(9999, 12, 31), DayNumber),
    NextDayNumber #= DayNumber + 1,
    day_date(NextDayNumber, date(10000, 1, 1)).
test(fifth_december_2026_is_a_saturday) :-
    day_number(date(2026, 12, 5), DayNumber),
    weekday_index(DayNumber, 5).
test(early_warning_ends_24_hours_after_the_hour_of_awareness) :-
    report_period_end([], early_warning, date(2026, 12, 1), 10, Result, Citations),
    Result == ends(period_end(date(2026, 12, 2), 10)),
    Citations == [cite(eu_dir_2022_2555_art_23_4_a)].
test(incident_notification_ends_after_72_hours) :-
    report_period_end([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(2026, 12, 1), 10, Result, Citations),
    Result == ends(period_end(date(2026, 12, 4), 10)),
    Citations == [cite(eu_dir_2022_2555_art_23_4_b)].
test(trust_service_provider_notifies_within_24_hours) :-
    report_period_end([attribute(trust_service_provider_incident_affects_trust_services, true)], incident_notification, date(2026, 12, 1), 10, Result, Citations),
    Result == ends(period_end(date(2026, 12, 2), 10)),
    Citations == [cite(eu_dir_2022_2555_art_23_4)].
test(incident_notification_asks_for_the_trust_service_fact) :-
    report_period_end([], incident_notification, date(2026, 12, 1), 10, Result, Citations),
    Result == indeterminate([trust_service_provider_incident_affects_trust_services]),
    Citations == [].
test(other_reading_is_one_hour_later) :-
    notification_period_end_other_reading([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(2026, 12, 1), 10, Reading, Result, _),
    Reading == end_of_hour,
    Result == ends(period_end(date(2026, 12, 4), 11)).
test(other_reading_midnight_is_hour_zero_of_the_next_day) :-
    notification_period_end_other_reading([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(2026, 12, 1), 23, _, Result, _),
    Result == ends(period_end(date(2026, 12, 5), 0)).
test(other_reading_cites_the_regulation) :-
    notification_period_end_other_reading([], early_warning, date(2026, 12, 1), 10, _, _, Citations),
    Citations == [cite(eu_dir_2022_2555_art_23_4_a), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2), cite(eu_reg_1971_1182_art_3_2_a)].
test(other_reading_with_input_problems_still_says_end_of_hour) :-
    notification_period_end_other_reading(foo, early_warning, date(2026, 12, 1), 10, Reading, Result, Citations),
    Reading == end_of_hour,
    Result == input_problems([wrong_type(profile)]),
    Citations == [].
test(an_hour_end_after_year_9999_is_written_in_year_10000) :-
    report_period_end([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(9999, 12, 31), 23, Result, _),
    Result == ends(period_end(date(10000, 1, 3), 23)).
test(final_report_on_a_saturday_moves_to_monday) :-
    report_period_end([attribute(public_holidays, [])], final_report, date(2026, 1, 31), 9, Result, _),
    Result == ends(period_end(date(2026, 3, 2), 24)).
test(final_report_on_a_holiday_moves_to_the_next_working_day) :-
    report_period_end([attribute(public_holidays, [date(2026, 4, 15)])], final_report, date(2026, 3, 15), 9, Result, _),
    Result == ends(period_end(date(2026, 4, 16), 24)).
test(final_report_crosses_the_year) :-
    report_period_end([attribute(public_holidays, [])], final_report, date(2026, 12, 4), 9, Result, _),
    Result == ends(period_end(date(2027, 1, 4), 24)).
test(a_month_after_december_9999_is_in_year_10000) :-
    report_period_end([attribute(public_holidays, [])], final_report, date(9999, 12, 15), 0, Result, _),
    Result = ends(period_end(date(10000, 1, _), 24)).
test(final_report_asks_for_public_holidays) :-
    report_period_end([], progress_report, date(2026, 1, 31), 9, Result, Citations),
    Result == indeterminate([public_holidays]),
    Citations == [].
test(other_reading_month_end_equals_the_book_end) :-
    report_period_end([attribute(public_holidays, [])], final_report_after_handling, date(2026, 1, 31), 9, BookResult, BookCitations),
    notification_period_end_other_reading([attribute(public_holidays, [])], final_report_after_handling, date(2026, 1, 31), 9, _, OtherResult, OtherCitations),
    BookResult == OtherResult,
    BookCitations == OtherCitations.
test(argument_problems_follow_profile_problems) :-
    report_period_end(foo, bogus, date(2025, 2, 29), 24, Result, Citations),
    Result == input_problems([wrong_type(profile), wrong_type(step), wrong_type(anchor_date), wrong_type(anchor_hour)]),
    Citations == [].
test(an_unbound_step_is_wrong_type) :-
    report_period_end([], _, date(2026, 12, 1), 10, Result, _),
    Result == input_problems([wrong_type(step)]).
test(an_atom_hour_is_wrong_type) :-
    report_period_end([], early_warning, date(2026, 12, 1), ten, Result, _),
    Result == input_problems([wrong_type(anchor_hour)]).
test(early_warning_at_the_end_of_the_last_hour_is_met) :-
    report_deadline_met([], early_warning, date(2026, 12, 1), 10, date(2026, 12, 2), 9, Result, Citations),
    Result == met,
    Citations == [cite(eu_dir_2022_2555_art_23_4_a)].
test(early_warning_in_the_hour_of_the_end_is_not_met) :-
    report_deadline_met([], early_warning, date(2026, 12, 1), 10, date(2026, 12, 2), 10, not_met, _).
test(notification_within_24_hours_is_met_without_the_trust_fact) :-
    report_deadline_met([], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 2), 9, Result, Citations),
    Result == met,
    Citations == [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_b)].
test(notification_after_72_hours_is_not_met_without_the_trust_fact) :-
    report_deadline_met([], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 4), 10, not_met, _).
test(notification_between_the_limits_asks_for_the_trust_fact) :-
    report_deadline_met([], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 3), 10, Result, Citations),
    Result == indeterminate([trust_service_provider_incident_affects_trust_services]),
    Citations == [].
test(notification_between_the_limits_for_a_trust_service_provider_is_not_met) :-
    report_deadline_met([attribute(trust_service_provider_incident_affects_trust_services, true)], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 3), 10, not_met, _).
test(notification_between_the_limits_for_other_entities_is_met) :-
    report_deadline_met([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 4), 9, met, _).
test(month_step_on_the_earliest_last_day_is_met_without_holidays) :-
    report_deadline_met([], final_report, date(2026, 1, 31), 9, date(2026, 3, 2), 23, Result, _),
    Result == met.
test(month_step_after_the_earliest_last_day_asks_for_holidays) :-
    report_deadline_met([], final_report, date(2026, 1, 31), 9, date(2026, 3, 3), 0, Result, Citations),
    Result == indeterminate([public_holidays]),
    Citations == [].
test(month_step_moved_by_a_holiday_is_met) :-
    report_deadline_met([attribute(public_holidays, [date(2026, 3, 2), date(2026, 3, 2)])], final_report, date(2026, 1, 31), 9, date(2026, 3, 3), 0, met, _).
test(month_step_without_a_holiday_is_not_met) :-
    report_deadline_met([attribute(public_holidays, [])], final_report, date(2026, 1, 31), 9, date(2026, 3, 3), 0, not_met, _).
test(a_submission_on_an_earlier_day_is_contradictory) :-
    report_deadline_met([], early_warning, date(2026, 12, 1), 10, date(2026, 11, 30), 23, Result, Citations),
    Result == input_problems([contradictory_inputs([anchor_date, action_date])]),
    Citations == [].
test(a_submission_at_an_earlier_hour_is_contradictory) :-
    report_deadline_met([], final_report, date(2026, 12, 1), 10, date(2026, 12, 1), 9, Result, _),
    Result == input_problems([contradictory_inputs([anchor_hour, action_hour])]).
test(a_submission_at_its_anchor_is_answered) :-
    report_deadline_met([], early_warning, date(2026, 12, 1), 10, date(2026, 12, 1), 10, met, _).
test(the_contradiction_follows_profile_problems) :-
    report_deadline_met([attribute(extra_fact, 1)], early_warning, date(2026, 12, 1), 10, date(2026, 11, 30), 10, Result, _),
    Result == input_problems([unknown_key(extra_fact), contradictory_inputs([anchor_date, action_date])]).
test(no_contradiction_when_an_argument_is_at_fault) :-
    report_deadline_met([], early_warning, date(2026, 12, 1), 10, date(2026, 11, 30), 24, Result, _),
    Result == input_problems([wrong_type(action_hour)]).
test(each_query_gives_one_solution) :-
    findall(Result - Citations, report_deadline_met([attribute(public_holidays, [date(2026, 3, 2)])], final_report, date(2026, 1, 31), 9, date(2026, 3, 3), 0, Result, Citations), Answers),
    length(Answers, 1).
test(period_end_gives_one_solution) :-
    findall(Result, report_period_end([attribute(public_holidays, [])], final_report, date(2026, 1, 31), 9, Result, _), Answers),
    length(Answers, 1).
test(facade_verdict_and_checklist) :-
    decide_nis2_incident_report_deadlines(period_end_case([], early_warning, date(2026, 12, 1), 10), nis2_incident_report_deadlines_verdict(ends(period_end(date(2026, 12, 2), 10)), _)),
    nis2_incident_report_deadlines_checklist(deadline_met_case([], early_warning, date(2026, 12, 1), 10, date(2026, 12, 2), 9), [item(report_deadline_met, met, _)]).

test(early_warning_in_the_hour_of_the_end_is_not_met_never_met, fail) :-
    report_deadline_met([], early_warning, date(2026, 12, 1), 10, date(2026, 12, 2), 10, met, _).
