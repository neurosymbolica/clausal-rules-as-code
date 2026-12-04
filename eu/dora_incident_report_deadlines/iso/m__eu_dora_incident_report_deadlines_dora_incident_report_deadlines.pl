% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [initial_notification_period_end/9, initial_notification_deadline_met/12, intermediate_report_period_end/6, intermediate_report_deadline_met/9, final_report_period_end/4, final_report_deadline_met/7, notification_period_end_other_reading/10, notification_period_end_other_reading/7, initial_notification_delay_notice_period_end/9, initial_notification_delay_notice_deadline_met/12, intermediate_report_delay_notice_period_end/6, intermediate_report_delay_notice_deadline_met/9, final_report_delay_notice_period_end/4, final_report_delay_notice_deadline_met/7, delay_notice_duty_content/3, met/0, not_met/0, start_of_hour/0, inform_competent_authority_of_inability/0, explain_reasons_for_delay/0, ends/1, drafters_reading/1, duties/1, decide_dora_incident_report_deadlines/2, dora_incident_report_deadlines_status/2, dora_incident_report_deadlines_checklist/2, dora_incident_report_deadlines_decision_resolvable/1, dora_incident_report_deadlines_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__eu_dora_incident_report_deadlines_kernel, [dora_incident_report_deadlines_input_problems/2, dora_incident_report_deadlines_argument_problems/2]).
:- use_module(m__eu_dora_incident_report_deadlines_citations, [implements/1]).

met.

not_met.

start_of_hour.

inform_competent_authority_of_inability.

explain_reasons_for_delay.

ends(period_end(date(EndYear, EndMonth, EndDayOfMonth), EndHour, EndMinute)) :-
    integer(EndYear),
    integer(EndMonth),
    integer(EndDayOfMonth),
    integer(EndHour),
    integer(EndMinute).

drafters_reading(start_of_hour).

duties([inform_competent_authority_of_inability, explain_reasons_for_delay]).

statutory_hour_limit(four_hours_from_classification, 4, cite(eu_reg_2025_301_art_5_1_a)).
statutory_hour_limit(hours_from_awareness, 24, cite(eu_reg_2025_301_art_5_1_a)).
statutory_hour_limit(hours_from_initial_notification, 72, cite(eu_reg_2025_301_art_5_1_b)).

final_report_period_months(1, cite(eu_reg_2025_301_art_5_1_c)).

weekend_relief_noon(12, 0, cite(eu_reg_2025_301_art_5_4)).

first_weekend_weekday_index(5, cite(eu_reg_2025_301_art_5_4)).

delay_notice_duty_list([inform_competent_authority_of_inability, explain_reasons_for_delay], cite(eu_reg_2025_301_art_5_3)).

query_citations(initial_notification, [cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4)]).
query_citations(intermediate_report, [cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4)]).
query_citations(final_report, [cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_4)]).
query_citations(initial_notification_delay_notice, [cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4), cite(eu_reg_2025_301_art_5_3)]).
query_citations(intermediate_report_delay_notice, [cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4), cite(eu_reg_2025_301_art_5_3)]).
query_citations(final_report_delay_notice, [cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_4), cite(eu_reg_2025_301_art_5_3)]).
query_citations(delay_notice_duty, [cite(eu_reg_2025_301_art_5_3)]).

result_citations(ends(_PeriodEnd), Citations, Citations).
result_citations(met, Citations, Citations).
result_citations(not_met, Citations, Citations).
result_citations(indeterminate(_MissingKeys), _Citations, []).

gregorian_day_number(date(CalendarYear, CalendarMonth, DayOfMonth), DayNumber) :-
    MonthShift #= (14 - CalendarMonth) // 12,
    ShiftedYear #= CalendarYear + 4800 - MonthShift,
    ShiftedMonth #= CalendarMonth + 12 * MonthShift - 3,
    DayNumber #= DayOfMonth + (153 * ShiftedMonth + 2) // 5 + 365 * ShiftedYear + ShiftedYear // 4 - ShiftedYear // 100 + ShiftedYear // 400 - 32045.

gregorian_date(DayNumber, date(CalendarYear, CalendarMonth, DayOfMonth)) :-
    ShiftedNumber #= DayNumber + 32044,
    CenturyCycles #= (4 * ShiftedNumber + 3) // 146097,
    CycleRemainder #= ShiftedNumber - 146097 * CenturyCycles // 4,
    YearCycles #= (4 * CycleRemainder + 3) // 1461,
    YearRemainder #= CycleRemainder - 1461 * YearCycles // 4,
    MonthIndex #= (5 * YearRemainder + 2) // 153,
    DayOfMonth #= YearRemainder - (153 * MonthIndex + 2) // 5 + 1,
    CalendarMonth #= MonthIndex + 3 - 12 * (MonthIndex // 10),
    CalendarYear #= 100 * CenturyCycles + YearCycles - 4800 + MonthIndex // 10.

day_after(CalendarDay, FollowingDay) :-
    gregorian_day_number(CalendarDay, DayNumber),
    FollowingNumber #= DayNumber + 1,
    gregorian_date(FollowingNumber, FollowingDay).

days_in_month(CalendarYear, 2, MonthLength) :-
    leap_year_t(CalendarYear, IsLeapYear),
    february_length(IsLeapYear, MonthLength).
days_in_month(_CalendarYear, CalendarMonth, 31) :-
    long_month(CalendarMonth).
days_in_month(_CalendarYear, CalendarMonth, 30) :-
    short_month(CalendarMonth).

long_month(1).
long_month(3).
long_month(5).
long_month(7).
long_month(8).
long_month(10).
long_month(12).

short_month(4).
short_month(6).
short_month(9).
short_month(11).

february_length(true, 29).
february_length(false, 28).

leap_year_t(CalendarYear, IsLeapYear) :-
    FourYearRemainder #= CalendarYear mod 4,
    CenturyRemainder #= CalendarYear mod 100,
    FourCenturyRemainder #= CalendarYear mod 400,
    gregorian_leap_year_t(FourYearRemainder, CenturyRemainder, FourCenturyRemainder, IsLeapYear).

gregorian_leap_year_t(_FourYearRemainder, _CenturyRemainder, 0, true).
gregorian_leap_year_t(0, CenturyRemainder, _FourCenturyRemainder, true) :-
    CenturyRemainder #> 0.
gregorian_leap_year_t(_FourYearRemainder, 0, FourCenturyRemainder, false) :-
    FourCenturyRemainder #> 0.
gregorian_leap_year_t(FourYearRemainder, _CenturyRemainder, _FourCenturyRemainder, false) :-
    FourYearRemainder #> 0.

moment_minutes(CalendarDay, ClockHour, ClockMinute, MinuteCount) :-
    gregorian_day_number(CalendarDay, DayNumber),
    MinuteCount #= DayNumber * 1440 + ClockHour * 60 + ClockMinute.

end_minutes(period_end(CalendarDay, ClockHour, ClockMinute), MinuteCount) :-
    moment_minutes(CalendarDay, ClockHour, ClockMinute, MinuteCount).

end_from_minutes(MinuteCount, period_end(CalendarDay, ClockHour, ClockMinute)) :-
    DayNumber #= (MinuteCount - 1) // 1440,
    MinuteOfDay #= (MinuteCount - 1) mod 1440 + 1,
    ClockHour #= MinuteOfDay // 60,
    ClockMinute #= MinuteOfDay mod 60,
    gregorian_date(DayNumber, CalendarDay).

add_hours_minutes(StartMinutes, LimitName, EndMinutes) :-
    implements(eu_reg_1971_1182_art_3_3),
    statutory_hour_limit(LimitName, LimitHours, _Citation),
    EndMinutes #= StartMinutes + LimitHours * 60.

initial_ends(timed(AwarenessDate, AwarenessHour, AwarenessMinute, _AwarenessDateName, _AwarenessHourName, _AwarenessMinuteName), timed(ClassificationDate, ClassificationHour, ClassificationMinute, _ClassificationDateName, _ClassificationHourName, _ClassificationMinuteName), OwnEnd, OtherEnd) :-
    implements(eu_reg_2022_2554_art_19_4_a),
    moment_minutes(AwarenessDate, AwarenessHour, AwarenessMinute, AwarenessMinutes),
    moment_minutes(ClassificationDate, ClassificationHour, ClassificationMinute, ClassificationMinutes),
    moment_minutes(AwarenessDate, AwarenessHour, 0, AwarenessHourStart),
    moment_minutes(ClassificationDate, ClassificationHour, 0, ClassificationHourStart),
    add_hours_minutes(AwarenessMinutes, hours_from_awareness, DayLimitMinutes),
    initial_notification_end_minutes(ClassificationMinutes, DayLimitMinutes, AwarenessMinutes, ClassificationMinutes, OwnMinutes),
    initial_notification_end_minutes(ClassificationMinutes, DayLimitMinutes, AwarenessHourStart, ClassificationHourStart, OtherMinutes),
    end_from_minutes(OwnMinutes, OwnEnd),
    end_from_minutes(OtherMinutes, OtherEnd).

initial_notification_end_minutes(ClassificationMinutes, DayLimitMinutes, AwarenessCountedFrom, ClassificationCountedFrom, EndMinutes) :-
    implements(eu_reg_2025_301_art_5_1_a),
    add_hours_minutes(ClassificationCountedFrom, four_hours_from_classification, FourHourMinutes),
    add_hours_minutes(AwarenessCountedFrom, hours_from_awareness, CountedDayLimitMinutes),
    classification_limit_minutes(ClassificationMinutes, DayLimitMinutes, FourHourMinutes, CountedDayLimitMinutes, EndMinutes).

classification_limit_minutes(ClassificationMinutes, DayLimitMinutes, FourHourMinutes, _CountedDayLimitMinutes, FourHourMinutes) :-
    implements(eu_reg_2025_301_art_5_2),
    ClassificationMinutes #> DayLimitMinutes.
classification_limit_minutes(ClassificationMinutes, DayLimitMinutes, FourHourMinutes, CountedDayLimitMinutes, EndMinutes) :-
    implements(eu_reg_2025_301_art_5_1_a),
    ClassificationMinutes #=< DayLimitMinutes,
    earlier_minutes(FourHourMinutes, CountedDayLimitMinutes, EndMinutes).

earlier_minutes(FirstMinutes, SecondMinutes, FirstMinutes) :-
    implements(eu_reg_2025_301_art_5_1_a),
    FirstMinutes #=< SecondMinutes.
earlier_minutes(FirstMinutes, SecondMinutes, SecondMinutes) :-
    implements(eu_reg_2025_301_art_5_1_a),
    FirstMinutes #> SecondMinutes.

intermediate_ends(timed(NotificationDate, NotificationHour, NotificationMinute, _DateName, _HourName, _MinuteName), OwnEnd, OtherEnd) :-
    implements(eu_reg_2022_2554_art_19_4_b),
    implements(eu_reg_2025_301_art_5_1_b),
    moment_minutes(NotificationDate, NotificationHour, NotificationMinute, NotificationMinutes),
    moment_minutes(NotificationDate, NotificationHour, 0, NotificationHourStart),
    add_hours_minutes(NotificationMinutes, hours_from_initial_notification, OwnMinutes),
    add_hours_minutes(NotificationHourStart, hours_from_initial_notification, OtherMinutes),
    end_from_minutes(OwnMinutes, OwnEnd),
    end_from_minutes(OtherMinutes, OtherEnd).

final_report_end(LatestDate, EndBeforeRelief) :-
    implements(eu_reg_2022_2554_art_19_4_c),
    implements(eu_reg_1971_1182_art_3_1),
    month_period_end(LatestDate, EndBeforeRelief).

month_period_end(date(CalendarYear, CalendarMonth, DayOfMonth), period_end(date(EndYear, EndMonth, EndDayOfMonth), 24, 0)) :-
    implements(eu_reg_1971_1182_art_3_2),
    implements(eu_reg_1971_1182_art_3_2_c),
    final_report_period_months(PeriodMonths, _Citation),
    MonthIndex #= CalendarYear * 12 + CalendarMonth - 1 + PeriodMonths,
    EndYear #= MonthIndex // 12,
    EndMonth #= MonthIndex mod 12 + 1,
    days_in_month(EndYear, EndMonth, MonthLength),
    last_day_within_month(DayOfMonth, MonthLength, EndDayOfMonth).

last_day_within_month(DayOfMonth, MonthLength, DayOfMonth) :-
    implements(eu_reg_1971_1182_art_3_2_c),
    DayOfMonth #=< MonthLength.
last_day_within_month(DayOfMonth, MonthLength, MonthLength) :-
    implements(eu_reg_1971_1182_art_3_2_c),
    DayOfMonth #> MonthLength.

weekend_t(CalendarDay, Truth) :-
    implements(eu_reg_2025_301_art_5_4),
    gregorian_day_number(CalendarDay, DayNumber),
    WeekdayIndex #= DayNumber mod 7,
    first_weekend_weekday_index(SaturdayIndex, _Citation),
    weekend_index_t(WeekdayIndex, SaturdayIndex, Truth).

weekend_index_t(WeekdayIndex, SaturdayIndex, true) :-
    implements(eu_reg_2025_301_art_5_4),
    WeekdayIndex #>= SaturdayIndex.
weekend_index_t(WeekdayIndex, SaturdayIndex, false) :-
    implements(eu_reg_2025_301_art_5_4),
    WeekdayIndex #< SaturdayIndex.

non_working_day_t(CalendarDay, Holidays, Truth) :-
    implements(eu_reg_1971_1182_art_2_2),
    weekend_t(CalendarDay, IsWeekend),
    weekend_or_holiday_t(IsWeekend, CalendarDay, Holidays, Truth).

weekend_or_holiday_t(true, _CalendarDay, _Holidays, true) :-
    implements(eu_reg_1971_1182_art_2_2).
weekend_or_holiday_t(false, CalendarDay, Holidays, Truth) :-
    implements(eu_reg_1971_1182_art_2_2),
    memberd_t(CalendarDay, Holidays, Truth).

next_working_day(CalendarDay, Holidays, NextWorkingDay) :-
    implements(eu_reg_2025_301_art_5_4),
    day_after(CalendarDay, CandidateDay),
    non_working_day_t(CandidateDay, Holidays, IsNonWorking),
    working_day_from(IsNonWorking, CandidateDay, Holidays, NextWorkingDay).

working_day_from(false, CandidateDay, _Holidays, CandidateDay) :-
    implements(eu_reg_2025_301_art_5_4).
working_day_from(true, CandidateDay, Holidays, NextWorkingDay) :-
    implements(eu_reg_2025_301_art_5_4),
    next_working_day(CandidateDay, Holidays, NextWorkingDay).

relief_noon_end(NextWorkingDay, period_end(NextWorkingDay, NoonHour, NoonMinute)) :-
    implements(eu_reg_2025_301_art_5_4),
    weekend_relief_noon(NoonHour, NoonMinute, _Citation).

noon_minutes(NextWorkingDay, NoonMinutes) :-
    relief_noon_end(NextWorkingDay, NoonEnd),
    end_minutes(NoonEnd, NoonMinutes).

noon_status(SubmissionMinutes, NoonMinutes, by_noon) :-
    implements(eu_reg_2025_301_art_5_4),
    SubmissionMinutes #=< NoonMinutes.
noon_status(SubmissionMinutes, NoonMinutes, past_noon) :-
    implements(eu_reg_2025_301_art_5_4),
    SubmissionMinutes #> NoonMinutes.

fact_key_state(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).
fact_key_state(Profile, ProfileKey, KeyValue) :-
    profile_has(Profile, ProfileKey),
    profile_get(Profile, ProfileKey, KeyValue).

holiday_state(Profile, absent) :-
    profile_lacks(Profile, bank_holidays).
holiday_state(Profile, given(Holidays)) :-
    profile_has(Profile, bank_holidays),
    profile_get(Profile, bank_holidays, Holidays).

relief_settings(Profile, Exclusion, Decision, HolidayState) :-
    fact_key_state(Profile, entity_excluded_from_weekend_relief, Exclusion),
    fact_key_state(Profile, competent_authority_decision_notified, Decision),
    holiday_state(Profile, HolidayState).

fact_not_true(false).
fact_not_true(absent).

day_status(absent, _LimitDay, unknown).
day_status(given(Holidays), LimitDay, DayStatus) :-
    non_working_day_t(LimitDay, Holidays, IsNonWorking),
    given_day_status(IsNonWorking, Holidays, DayStatus).

given_day_status(false, _Holidays, working).
given_day_status(true, Holidays, non_working(Holidays)).

day_unsettled(unknown).
day_unsettled(non_working(_Holidays)).

notification_relief(true, _Decision, _DayStatus, ShownEnd, _LimitDay, ends(ShownEnd)) :-
    implements(eu_reg_2025_301_art_5_5).
notification_relief(Exclusion, true, _DayStatus, ShownEnd, _LimitDay, ends(ShownEnd)) :-
    implements(eu_reg_2025_301_art_5_6),
    fact_not_true(Exclusion).
notification_relief(Exclusion, Decision, working, ShownEnd, _LimitDay, ends(ShownEnd)) :-
    implements(eu_reg_2025_301_art_5_4),
    fact_not_true(Exclusion),
    fact_not_true(Decision).
notification_relief(absent, Decision, DayStatus, _ShownEnd, _LimitDay, indeterminate([entity_excluded_from_weekend_relief])) :-
    implements(eu_reg_2025_301_art_5_5),
    fact_not_true(Decision),
    day_unsettled(DayStatus).
notification_relief(false, absent, DayStatus, _ShownEnd, _LimitDay, indeterminate([competent_authority_decision_notified])) :-
    implements(eu_reg_2025_301_art_5_6),
    day_unsettled(DayStatus).
notification_relief(false, false, unknown, _ShownEnd, _LimitDay, indeterminate([bank_holidays])) :-
    implements(eu_reg_2025_301_art_5_4).
notification_relief(false, false, non_working(Holidays), _ShownEnd, LimitDay, ends(NoonEnd)) :-
    implements(eu_reg_2025_301_art_5_4),
    next_working_day(LimitDay, Holidays, NextWorkingDay),
    relief_noon_end(NextWorkingDay, NoonEnd).

notification_relief_result(Profile, OwnEnd, ShownEnd, Result) :-
    OwnEnd = period_end(LimitDay, _OwnHour, _OwnMinute),
    relief_settings(Profile, Exclusion, Decision, HolidayState),
    day_status(HolidayState, LimitDay, DayStatus),
    notification_relief(Exclusion, Decision, DayStatus, ShownEnd, LimitDay, Result).

final_relief(working, EndBeforeRelief, _LimitDay, ends(EndBeforeRelief)) :-
    implements(eu_reg_2025_301_art_5_4).
final_relief(unknown, _EndBeforeRelief, _LimitDay, indeterminate([bank_holidays])) :-
    implements(eu_reg_2025_301_art_5_4).
final_relief(non_working(Holidays), _EndBeforeRelief, LimitDay, ends(NoonEnd)) :-
    implements(eu_reg_2025_301_art_5_4),
    implements(eu_reg_1971_1182_art_1),
    implements(eu_reg_1971_1182_art_3_4),
    next_working_day(LimitDay, Holidays, NextWorkingDay),
    relief_noon_end(NextWorkingDay, NoonEnd).

notification_deadline(SubmissionMinutes, EndMinutes, _LimitDay, _Settings, met) :-
    implements(eu_reg_2022_2554_art_19_4),
    SubmissionMinutes #=< EndMinutes.
notification_deadline(SubmissionMinutes, EndMinutes, LimitDay, settings(Exclusion, Decision, HolidayState), Result) :-
    implements(eu_reg_2025_301_art_5_4),
    SubmissionMinutes #> EndMinutes,
    late_submission_status(HolidayState, LimitDay, SubmissionMinutes, LateStatus),
    late_notification_result(Exclusion, Decision, LateStatus, LimitDay, SubmissionMinutes, Result).

late_submission_status(absent, _LimitDay, _SubmissionMinutes, unknown).
late_submission_status(given(Holidays), LimitDay, SubmissionMinutes, LateStatus) :-
    non_working_day_t(LimitDay, Holidays, IsNonWorking),
    late_given_status(IsNonWorking, Holidays, LimitDay, SubmissionMinutes, LateStatus).

late_given_status(false, _Holidays, _LimitDay, _SubmissionMinutes, working) :-
    implements(eu_reg_2025_301_art_5_4).
late_given_status(true, Holidays, LimitDay, SubmissionMinutes, LateStatus) :-
    implements(eu_reg_2025_301_art_5_4),
    next_working_day(LimitDay, Holidays, NextWorkingDay),
    noon_minutes(NextWorkingDay, NoonMinutes),
    noon_status(SubmissionMinutes, NoonMinutes, LateStatus).

late_unsettled(unknown).
late_unsettled(by_noon).

late_notification_result(true, _Decision, _LateStatus, _LimitDay, _SubmissionMinutes, not_met) :-
    implements(eu_reg_2025_301_art_5_5).
late_notification_result(Exclusion, true, _LateStatus, _LimitDay, _SubmissionMinutes, not_met) :-
    implements(eu_reg_2025_301_art_5_6),
    fact_not_true(Exclusion).
late_notification_result(Exclusion, Decision, working, _LimitDay, _SubmissionMinutes, not_met) :-
    implements(eu_reg_2025_301_art_5_4),
    fact_not_true(Exclusion),
    fact_not_true(Decision).
late_notification_result(Exclusion, Decision, past_noon, _LimitDay, _SubmissionMinutes, not_met) :-
    implements(eu_reg_2025_301_art_5_4),
    fact_not_true(Exclusion),
    fact_not_true(Decision).
late_notification_result(absent, Decision, LateStatus, _LimitDay, _SubmissionMinutes, indeterminate([entity_excluded_from_weekend_relief])) :-
    implements(eu_reg_2025_301_art_5_5),
    fact_not_true(Decision),
    late_unsettled(LateStatus).
late_notification_result(false, absent, LateStatus, _LimitDay, _SubmissionMinutes, indeterminate([competent_authority_decision_notified])) :-
    implements(eu_reg_2025_301_art_5_6),
    late_unsettled(LateStatus).
late_notification_result(false, false, unknown, LimitDay, SubmissionMinutes, Result) :-
    implements(eu_reg_2025_301_art_5_4),
    weekend_noon_result(LimitDay, SubmissionMinutes, Result).
late_notification_result(false, false, by_noon, _LimitDay, _SubmissionMinutes, met) :-
    implements(eu_reg_2025_301_art_5_4).

weekend_noon_result(LimitDay, SubmissionMinutes, Result) :-
    implements(eu_reg_2025_301_art_5_4),
    weekend_t(LimitDay, IsWeekend),
    weekend_noon_route(IsWeekend, LimitDay, SubmissionMinutes, Result).

weekend_noon_route(false, _LimitDay, _SubmissionMinutes, indeterminate([bank_holidays])) :-
    implements(eu_reg_2025_301_art_5_4).
weekend_noon_route(true, LimitDay, SubmissionMinutes, Result) :-
    implements(eu_reg_2025_301_art_5_4),
    next_working_day(LimitDay, [], FirstWeekday),
    noon_minutes(FirstWeekday, NoonMinutes),
    noon_status(SubmissionMinutes, NoonMinutes, NoonStatus),
    first_weekday_result(NoonStatus, Result).

first_weekday_result(by_noon, met) :-
    implements(eu_reg_2025_301_art_5_4).
first_weekday_result(past_noon, indeterminate([bank_holidays])) :-
    implements(eu_reg_2025_301_art_5_4).

final_deadline(SubmissionMinutes, EndMinutes, _LimitDay, _HolidayState, met) :-
    implements(eu_reg_2025_301_art_5_1_c),
    SubmissionMinutes #=< EndMinutes.
final_deadline(SubmissionMinutes, EndMinutes, LimitDay, HolidayState, Result) :-
    implements(eu_reg_2025_301_art_5_4),
    SubmissionMinutes #> EndMinutes,
    late_submission_status(HolidayState, LimitDay, SubmissionMinutes, LateStatus),
    late_final_result(LateStatus, LimitDay, SubmissionMinutes, Result).

late_final_result(working, _LimitDay, _SubmissionMinutes, not_met) :-
    implements(eu_reg_2025_301_art_5_4).
late_final_result(past_noon, _LimitDay, _SubmissionMinutes, not_met) :-
    implements(eu_reg_2025_301_art_5_4).
late_final_result(by_noon, _LimitDay, _SubmissionMinutes, met) :-
    implements(eu_reg_2025_301_art_5_4).
late_final_result(unknown, LimitDay, SubmissionMinutes, Result) :-
    implements(eu_reg_2025_301_art_5_4),
    weekend_noon_result(LimitDay, SubmissionMinutes, Result).

period_result(initial_own(AwarenessStart, ClassificationStart), Profile, Result) :-
    initial_ends(AwarenessStart, ClassificationStart, OwnEnd, _OtherEnd),
    notification_relief_result(Profile, OwnEnd, OwnEnd, Result).
period_result(initial_other(AwarenessStart, ClassificationStart), Profile, Result) :-
    initial_ends(AwarenessStart, ClassificationStart, OwnEnd, OtherEnd),
    notification_relief_result(Profile, OwnEnd, OtherEnd, Result).
period_result(intermediate_own(NotificationStart), Profile, Result) :-
    intermediate_ends(NotificationStart, OwnEnd, _OtherEnd),
    notification_relief_result(Profile, OwnEnd, OwnEnd, Result).
period_result(intermediate_other(NotificationStart), Profile, Result) :-
    intermediate_ends(NotificationStart, OwnEnd, OtherEnd),
    notification_relief_result(Profile, OwnEnd, OtherEnd, Result).
period_result(final(LatestDate), Profile, Result) :-
    final_report_end(LatestDate, EndBeforeRelief),
    EndBeforeRelief = period_end(LimitDay, _EndHour, _EndMinute),
    holiday_state(Profile, HolidayState),
    day_status(HolidayState, LimitDay, DayStatus),
    final_relief(DayStatus, EndBeforeRelief, LimitDay, Result).

deadline_result(initial_own(AwarenessStart, ClassificationStart), Profile, Moment, Result) :-
    initial_ends(AwarenessStart, ClassificationStart, OwnEnd, _OtherEnd),
    notification_deadline_result(Profile, OwnEnd, Moment, Result).
deadline_result(intermediate_own(NotificationStart), Profile, Moment, Result) :-
    intermediate_ends(NotificationStart, OwnEnd, _OtherEnd),
    notification_deadline_result(Profile, OwnEnd, Moment, Result).
deadline_result(final(LatestDate), Profile, Moment, Result) :-
    final_report_end(LatestDate, EndBeforeRelief),
    final_deadline_result(Profile, EndBeforeRelief, Moment, Result).

notification_deadline_result(Profile, OwnEnd, timed(MomentDate, MomentHour, MomentMinute, _DateName, _HourName, _MinuteName), Result) :-
    OwnEnd = period_end(LimitDay, _OwnHour, _OwnMinute),
    end_minutes(OwnEnd, EndMinutes),
    moment_minutes(MomentDate, MomentHour, MomentMinute, SubmissionMinutes),
    relief_settings(Profile, Exclusion, Decision, HolidayState),
    notification_deadline(SubmissionMinutes, EndMinutes, LimitDay, settings(Exclusion, Decision, HolidayState), Result).

final_deadline_result(Profile, EndBeforeRelief, timed(MomentDate, MomentHour, MomentMinute, _DateName, _HourName, _MinuteName), Result) :-
    EndBeforeRelief = period_end(LimitDay, _EndHour, _EndMinute),
    end_minutes(EndBeforeRelief, EndMinutes),
    moment_minutes(MomentDate, MomentHour, MomentMinute, SubmissionMinutes),
    holiday_state(Profile, HolidayState),
    final_deadline(SubmissionMinutes, EndMinutes, LimitDay, HolidayState, Result).

timed_checks([], []).
timed_checks([timed(MomentDate, MomentHour, MomentMinute, DateName, HourName, MinuteName)|Moments], [date_argument(DateName, MomentDate), hour_argument(HourName, MomentHour), minute_argument(MinuteName, MomentMinute)|Checks]) :-
    timed_checks(Moments, Checks).

query_problems(Profile, Checks, Problems) :-
    dora_incident_report_deadlines_input_problems(Profile, ProfileProblems),
    dora_incident_report_deadlines_argument_problems(Checks, ArgumentProblems),
    append(ProfileProblems, ArgumentProblems, Problems).

deadline_problems(Profile, Checks, StartCheck, Problems) :-
    dora_incident_report_deadlines_input_problems(Profile, ProfileProblems),
    dora_incident_report_deadlines_argument_problems(Checks, ArgumentProblems),
    start_problems(ArgumentProblems, StartCheck, StartProblems),
    append(ProfileProblems, ArgumentProblems, TypeProblems),
    append(TypeProblems, StartProblems, Problems).

start_problems([], StartCheck, StartProblems) :-
    start_items(StartCheck, StartProblems).
start_problems([_Problem|_Problems], _StartCheck, []).

start_items(two_starts(FirstStart, SecondStart, Moment), Items) :-
    timed_before_items(FirstStart, Moment, FirstItems),
    timed_before_items(SecondStart, Moment, SecondItems),
    first_start_items(FirstItems, SecondItems, Items).
start_items(one_start(Start, Moment), Items) :-
    timed_before_items(Start, Moment, Items).
start_items(date_start(StartDate, StartName, timed(MomentDate, _MomentHour, _MomentMinute, MomentName, _HourName, _MinuteName)), Items) :-
    gregorian_day_number(StartDate, StartNumber),
    gregorian_day_number(MomentDate, MomentNumber),
    fields_before_items([field(StartNumber, MomentNumber, StartName, MomentName)], Items).

first_start_items([], SecondItems, SecondItems).
first_start_items([Item], _SecondItems, [Item]).

timed_before_items(timed(StartDate, StartHour, StartMinute, StartDateName, StartHourName, StartMinuteName), timed(MomentDate, MomentHour, MomentMinute, MomentDateName, MomentHourName, MomentMinuteName), Items) :-
    gregorian_day_number(StartDate, StartNumber),
    gregorian_day_number(MomentDate, MomentNumber),
    fields_before_items([field(StartNumber, MomentNumber, StartDateName, MomentDateName), field(StartHour, MomentHour, StartHourName, MomentHourName), field(StartMinute, MomentMinute, StartMinuteName, MomentMinuteName)], Items).

fields_before_items([], []).
fields_before_items([field(StartValue, MomentValue, StartName, MomentName)|_Fields], [contradictory_inputs([StartName, MomentName])]) :-
    MomentValue #< StartValue.
fields_before_items([field(StartValue, MomentValue, _StartName, _MomentName)|_Fields], []) :-
    MomentValue #> StartValue.
fields_before_items([field(StartValue, MomentValue, _StartName, _MomentName)|Fields], Items) :-
    MomentValue #= StartValue,
    fields_before_items(Fields, Items).

period_answer([], Profile, Computation, CitationName, Result, Citations) :-
    period_result(Computation, Profile, Result),
    query_citations(CitationName, FixedCitations),
    result_citations(Result, FixedCitations, Citations).
period_answer([Problem|Problems], _Profile, _Computation, _CitationName, input_problems([Problem|Problems]), []).

deadline_answer([], Profile, Computation, Moment, CitationName, Result, Citations) :-
    deadline_result(Computation, Profile, Moment, Result),
    query_citations(CitationName, FixedCitations),
    result_citations(Result, FixedCitations, Citations).
deadline_answer([Problem|Problems], _Profile, _Computation, _Moment, _CitationName, input_problems([Problem|Problems]), []).

initial_notification_starts(AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, timed(AwarenessDate, AwarenessHour, AwarenessMinute, awareness_date, awareness_hour, awareness_minute), timed(ClassificationDate, ClassificationHour, ClassificationMinute, classification_date, classification_hour, classification_minute)).

initial_notification_moment(NotificationDate, NotificationHour, NotificationMinute, timed(NotificationDate, NotificationHour, NotificationMinute, initial_notification_date, initial_notification_hour, initial_notification_minute)).

intermediate_report_moment(ReportDate, ReportHour, ReportMinute, timed(ReportDate, ReportHour, ReportMinute, intermediate_report_date, intermediate_report_hour, intermediate_report_minute)).

final_report_moment(ReportDate, ReportHour, ReportMinute, timed(ReportDate, ReportHour, ReportMinute, final_report_date, final_report_hour, final_report_minute)).

delay_notice_moment(NoticeDate, NoticeHour, NoticeMinute, timed(NoticeDate, NoticeHour, NoticeMinute, delay_notice_date, delay_notice_hour, delay_notice_minute)).

initial_notification_period_end(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, Result, Citations) :-
    initial_notification_starts(AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, AwarenessStart, ClassificationStart),
    timed_checks([AwarenessStart, ClassificationStart], Checks),
    query_problems(Profile, Checks, Problems),
    period_answer(Problems, Profile, initial_own(AwarenessStart, ClassificationStart), initial_notification, Result, Citations).

initial_notification_deadline_met(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, NotificationDate, NotificationHour, NotificationMinute, Result, Citations) :-
    initial_notification_starts(AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, AwarenessStart, ClassificationStart),
    initial_notification_moment(NotificationDate, NotificationHour, NotificationMinute, Moment),
    timed_checks([AwarenessStart, ClassificationStart, Moment], Checks),
    deadline_problems(Profile, Checks, two_starts(AwarenessStart, ClassificationStart, Moment), Problems),
    deadline_answer(Problems, Profile, initial_own(AwarenessStart, ClassificationStart), Moment, initial_notification, Result, Citations).

intermediate_report_period_end(Profile, NotificationDate, NotificationHour, NotificationMinute, Result, Citations) :-
    initial_notification_moment(NotificationDate, NotificationHour, NotificationMinute, NotificationStart),
    timed_checks([NotificationStart], Checks),
    query_problems(Profile, Checks, Problems),
    period_answer(Problems, Profile, intermediate_own(NotificationStart), intermediate_report, Result, Citations).

intermediate_report_deadline_met(Profile, NotificationDate, NotificationHour, NotificationMinute, ReportDate, ReportHour, ReportMinute, Result, Citations) :-
    initial_notification_moment(NotificationDate, NotificationHour, NotificationMinute, NotificationStart),
    intermediate_report_moment(ReportDate, ReportHour, ReportMinute, Moment),
    timed_checks([NotificationStart, Moment], Checks),
    deadline_problems(Profile, Checks, one_start(NotificationStart, Moment), Problems),
    deadline_answer(Problems, Profile, intermediate_own(NotificationStart), Moment, intermediate_report, Result, Citations).

final_report_period_end(Profile, LatestDate, Result, Citations) :-
    query_problems(Profile, [date_argument(latest_intermediate_report_date, LatestDate)], Problems),
    period_answer(Problems, Profile, final(LatestDate), final_report, Result, Citations).

final_report_deadline_met(Profile, LatestDate, ReportDate, ReportHour, ReportMinute, Result, Citations) :-
    final_report_moment(ReportDate, ReportHour, ReportMinute, Moment),
    timed_checks([Moment], MomentChecks),
    deadline_problems(Profile, [date_argument(latest_intermediate_report_date, LatestDate)|MomentChecks], date_start(LatestDate, latest_intermediate_report_date, Moment), Problems),
    deadline_answer(Problems, Profile, final(LatestDate), Moment, final_report, Result, Citations).

notification_period_end_other_reading(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, drafters_reading(start_of_hour), Result, Citations) :-
    initial_notification_starts(AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, AwarenessStart, ClassificationStart),
    timed_checks([AwarenessStart, ClassificationStart], Checks),
    query_problems(Profile, Checks, Problems),
    period_answer(Problems, Profile, initial_other(AwarenessStart, ClassificationStart), initial_notification, Result, Citations).

notification_period_end_other_reading(Profile, NotificationDate, NotificationHour, NotificationMinute, drafters_reading(start_of_hour), Result, Citations) :-
    initial_notification_moment(NotificationDate, NotificationHour, NotificationMinute, NotificationStart),
    timed_checks([NotificationStart], Checks),
    query_problems(Profile, Checks, Problems),
    period_answer(Problems, Profile, intermediate_other(NotificationStart), intermediate_report, Result, Citations).

initial_notification_delay_notice_period_end(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, Result, Citations) :-
    initial_notification_starts(AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, AwarenessStart, ClassificationStart),
    timed_checks([AwarenessStart, ClassificationStart], Checks),
    query_problems(Profile, Checks, Problems),
    period_answer(Problems, Profile, initial_own(AwarenessStart, ClassificationStart), initial_notification_delay_notice, Result, Citations).

initial_notification_delay_notice_deadline_met(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, NoticeDate, NoticeHour, NoticeMinute, Result, Citations) :-
    initial_notification_starts(AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, AwarenessStart, ClassificationStart),
    delay_notice_moment(NoticeDate, NoticeHour, NoticeMinute, Moment),
    timed_checks([AwarenessStart, ClassificationStart, Moment], Checks),
    deadline_problems(Profile, Checks, two_starts(AwarenessStart, ClassificationStart, Moment), Problems),
    deadline_answer(Problems, Profile, initial_own(AwarenessStart, ClassificationStart), Moment, initial_notification_delay_notice, Result, Citations).

intermediate_report_delay_notice_period_end(Profile, NotificationDate, NotificationHour, NotificationMinute, Result, Citations) :-
    initial_notification_moment(NotificationDate, NotificationHour, NotificationMinute, NotificationStart),
    timed_checks([NotificationStart], Checks),
    query_problems(Profile, Checks, Problems),
    period_answer(Problems, Profile, intermediate_own(NotificationStart), intermediate_report_delay_notice, Result, Citations).

intermediate_report_delay_notice_deadline_met(Profile, NotificationDate, NotificationHour, NotificationMinute, NoticeDate, NoticeHour, NoticeMinute, Result, Citations) :-
    initial_notification_moment(NotificationDate, NotificationHour, NotificationMinute, NotificationStart),
    delay_notice_moment(NoticeDate, NoticeHour, NoticeMinute, Moment),
    timed_checks([NotificationStart, Moment], Checks),
    deadline_problems(Profile, Checks, one_start(NotificationStart, Moment), Problems),
    deadline_answer(Problems, Profile, intermediate_own(NotificationStart), Moment, intermediate_report_delay_notice, Result, Citations).

final_report_delay_notice_period_end(Profile, LatestDate, Result, Citations) :-
    query_problems(Profile, [date_argument(latest_intermediate_report_date, LatestDate)], Problems),
    period_answer(Problems, Profile, final(LatestDate), final_report_delay_notice, Result, Citations).

final_report_delay_notice_deadline_met(Profile, LatestDate, NoticeDate, NoticeHour, NoticeMinute, Result, Citations) :-
    delay_notice_moment(NoticeDate, NoticeHour, NoticeMinute, Moment),
    timed_checks([Moment], MomentChecks),
    deadline_problems(Profile, [date_argument(latest_intermediate_report_date, LatestDate)|MomentChecks], date_start(LatestDate, latest_intermediate_report_date, Moment), Problems),
    deadline_answer(Problems, Profile, final(LatestDate), Moment, final_report_delay_notice, Result, Citations).

delay_notice_duty_content(Profile, Result, Citations) :-
    dora_incident_report_deadlines_input_problems(Profile, Problems),
    duty_answer(Problems, Result, Citations).

duty_answer([], duties(DutyList), Citations) :-
    implements(eu_reg_2025_301_art_5_3),
    delay_notice_duty_list(DutyList, _Citation),
    query_citations(delay_notice_duty, Citations).
duty_answer([Problem|Problems], input_problems([Problem|Problems]), []).

dora_incident_report_deadlines_status_values([weekend_relief_applies, weekend_relief_excluded]).

decide_dora_incident_report_deadlines(Profile, Verdict) :-
    dora_incident_report_deadlines_input_problems(Profile, Problems),
    facade_verdict(Problems, Profile, Verdict).

facade_verdict([Problem|Problems], _Profile, dora_incident_report_deadlines_verdict(input_problems([Problem|Problems]), [])).
facade_verdict([], Profile, Verdict) :-
    fact_key_state(Profile, entity_excluded_from_weekend_relief, Exclusion),
    fact_key_state(Profile, competent_authority_decision_notified, Decision),
    weekend_relief_standing(Exclusion, Decision, Verdict).

weekend_relief_standing(true, _Decision, dora_incident_report_deadlines_verdict(weekend_relief_excluded, [cite(eu_reg_2025_301_art_5_4)])) :-
    implements(eu_reg_2025_301_art_5_5).
weekend_relief_standing(Exclusion, true, dora_incident_report_deadlines_verdict(weekend_relief_excluded, [cite(eu_reg_2025_301_art_5_4)])) :-
    implements(eu_reg_2025_301_art_5_6),
    fact_not_true(Exclusion).
weekend_relief_standing(false, false, dora_incident_report_deadlines_verdict(weekend_relief_applies, [cite(eu_reg_2025_301_art_5_4)])) :-
    implements(eu_reg_2025_301_art_5_4).
weekend_relief_standing(absent, Decision, dora_incident_report_deadlines_verdict(indeterminate([entity_excluded_from_weekend_relief]), [])) :-
    implements(eu_reg_2025_301_art_5_5),
    fact_not_true(Decision).
weekend_relief_standing(false, absent, dora_incident_report_deadlines_verdict(indeterminate([competent_authority_decision_notified]), [])) :-
    implements(eu_reg_2025_301_art_5_6).

dora_incident_report_deadlines_status(Profile, Status) :-
    decide_dora_incident_report_deadlines(Profile, dora_incident_report_deadlines_verdict(Status, _Citations)).

dora_incident_report_deadlines_checklist(Profile, Checklist) :-
    dora_incident_report_deadlines_input_problems(Profile, Problems),
    facade_checklist(Problems, Profile, Checklist).

facade_checklist([Problem|Problems], _Profile, [item(profile_well_formed, unmet(input_problems([Problem|Problems])), cite(eu_reg_2025_301_art_5_4))]).
facade_checklist([], Profile, [item(entity_not_excluded_under_article_5_5, ExclusionStatus, cite(eu_reg_2025_301_art_5_4)), item(no_competent_authority_decision_under_article_5_6, DecisionStatus, cite(eu_reg_2025_301_art_5_4))]) :-
    fact_key_state(Profile, entity_excluded_from_weekend_relief, Exclusion),
    fact_key_state(Profile, competent_authority_decision_notified, Decision),
    relief_item_status(entity_excluded_from_weekend_relief, Exclusion, ExclusionStatus),
    relief_item_status(competent_authority_decision_notified, Decision, DecisionStatus).

relief_item_status(_ProfileKey, false, met) :-
    implements(eu_reg_2025_301_art_5_4).
relief_item_status(_ProfileKey, true, unmet(weekend_relief_excluded)) :-
    implements(eu_reg_2025_301_art_5_4).
relief_item_status(ProfileKey, absent, unknown([ProfileKey])) :-
    implements(eu_reg_2025_301_art_5_4).

dora_incident_report_deadlines_decision_resolvable(Profile) :-
    decide_dora_incident_report_deadlines(Profile, _Verdict).

test_profile(relief_holidays_empty, [attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])]).
test_profile(relief_holidays_unstated, [attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false)]).
test_profile(relief_monday_holiday, [attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [date(2025, 12, 8)])]).
test_profile(entity_excluded, [attribute(entity_excluded_from_weekend_relief, true)]).

test(the_result_constructors_hold_for_their_shapes) :-
    ends(period_end(date(2025, 12, 4), 10, 30)),
    drafters_reading(start_of_hour),
    duties([inform_competent_authority_of_inability, explain_reasons_for_delay]).
test(the_calendar_names_a_monday) :-
    gregorian_day_number(date(2025, 12, 1), DayNumber),
    DayNumber =:= 2461011,
    weekend_t(date(2025, 12, 1), false).
test(the_calendar_round_trips_a_leap_day) :-
    gregorian_day_number(date(2028, 2, 29), DayNumber),
    gregorian_date(DayNumber, date(2028, 2, 29)).
test(initial_notification_end_is_four_hours_after_classification) :-
    test_profile(relief_holidays_empty, Profile),
    findall(Result - Citations, initial_notification_period_end(Profile, date(2025, 12, 1), 10, 0, date(2025, 12, 1), 12, 30, Result, Citations), Answers),
    Answers = [ends(period_end(date(2025, 12, 1), 16, 30)) - [cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4)]].
test(an_absent_exclusion_is_named_first) :-
    findall(Result - Citations, initial_notification_period_end([], date(2025, 12, 1), 10, 0, date(2025, 12, 1), 12, 30, Result, Citations), Answers),
    Answers = [indeterminate([entity_excluded_from_weekend_relief]) - []].
test(a_late_classification_keeps_only_the_four_hours) :-
    test_profile(relief_holidays_empty, Profile),
    initial_notification_period_end(Profile, date(2025, 12, 1), 10, 0, date(2025, 12, 3), 9, 0, ends(period_end(date(2025, 12, 3), 13, 0)), _Citations).
test(the_twenty_four_hours_cut_the_four_hours_short) :-
    test_profile(relief_holidays_empty, Profile),
    initial_notification_period_end(Profile, date(2025, 12, 1), 10, 0, date(2025, 12, 2), 8, 0, ends(period_end(date(2025, 12, 2), 10, 0)), _Citations).
test(a_midnight_end_is_written_as_twenty_four_hundred) :-
    test_profile(relief_holidays_empty, Profile),
    initial_notification_period_end(Profile, date(2025, 12, 5), 0, 0, date(2025, 12, 5), 20, 0, ends(period_end(date(2025, 12, 5), 24, 0)), _Citations).
test(the_other_reading_counts_from_the_start_of_the_hour) :-
    test_profile(relief_holidays_empty, Profile),
    notification_period_end_other_reading(Profile, date(2025, 12, 1), 10, 20, date(2025, 12, 1), 12, 45, drafters_reading(start_of_hour), ends(period_end(date(2025, 12, 1), 16, 0)), _Citations).
test(intermediate_end_and_its_other_reading) :-
    test_profile(relief_holidays_empty, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 1), 10, 30, ends(period_end(date(2025, 12, 4), 10, 30)), [cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4)]),
    findall(Reading - Result, notification_period_end_other_reading(Profile, date(2025, 12, 1), 10, 30, Reading, Result, _Citations), Answers),
    Answers = [drafters_reading(start_of_hour) - ends(period_end(date(2025, 12, 4), 10, 0))].
test(a_saturday_end_moves_to_noon_after_the_holiday) :-
    test_profile(relief_monday_holiday, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 9, 15, ends(period_end(date(2025, 12, 9), 12, 0)), _Citations).
test(an_excluded_entity_keeps_the_saturday_end) :-
    test_profile(entity_excluded, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 9, 15, ends(period_end(date(2025, 12, 6), 9, 15)), _Citations).
test(the_other_reading_after_midnight_reads_the_own_day) :-
    test_profile(entity_excluded, ExcludedProfile),
    notification_period_end_other_reading(ExcludedProfile, date(2025, 12, 3), 0, 30, drafters_reading(start_of_hour), ends(period_end(date(2025, 12, 5), 24, 0)), _ExcludedCitations),
    test_profile(relief_holidays_empty, ReliefProfile),
    notification_period_end_other_reading(ReliefProfile, date(2025, 12, 3), 0, 30, drafters_reading(start_of_hour), ends(period_end(date(2025, 12, 8), 12, 0)), _ReliefCitations).
test(an_initial_notification_at_its_end_is_met) :-
    test_profile(relief_holidays_empty, Profile),
    initial_notification_deadline_met(Profile, date(2025, 12, 1), 10, 0, date(2025, 12, 1), 12, 30, date(2025, 12, 1), 16, 30, met, _Citations).
test(an_initial_notification_one_minute_late_is_not_met) :-
    test_profile(relief_holidays_empty, Profile),
    findall(Result, initial_notification_deadline_met(Profile, date(2025, 12, 1), 10, 0, date(2025, 12, 1), 12, 30, date(2025, 12, 1), 16, 31, Result, _Citations), Results),
    Results = [not_met].
test(a_late_notification_with_no_keys_names_the_exclusion) :-
    initial_notification_deadline_met([], date(2025, 12, 1), 10, 0, date(2025, 12, 1), 12, 30, date(2025, 12, 1), 16, 31, indeterminate([entity_excluded_from_weekend_relief]), []).
test(by_noon_of_the_first_weekday_is_met_whatever_the_holidays) :-
    test_profile(relief_holidays_unstated, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 9, 15, date(2025, 12, 8), 11, 0, met, _Citations).
test(after_noon_of_the_first_weekday_needs_the_holidays) :-
    test_profile(relief_holidays_unstated, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 9, 15, date(2025, 12, 8), 13, 0, indeterminate([bank_holidays]), []).
test(a_report_one_minute_before_its_start_is_refused) :-
    findall(Result - Citations, intermediate_report_deadline_met([], date(2025, 12, 1), 10, 30, date(2025, 12, 1), 10, 29, Result, Citations), Answers),
    Answers = [input_problems([contradictory_inputs([initial_notification_minute, intermediate_report_minute])]) - []].
test(a_report_at_its_start_minute_is_answered) :-
    test_profile(relief_holidays_empty, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 1), 10, 30, date(2025, 12, 1), 10, 30, met, _Citations).
test(the_item_follows_the_profile_problems) :-
    intermediate_report_deadline_met(wrong, date(2025, 12, 1), 10, 30, date(2025, 12, 1), 10, 29, input_problems([wrong_type(profile), contradictory_inputs([initial_notification_minute, intermediate_report_minute])]), []).
test(a_notification_before_awareness_names_the_dates) :-
    initial_notification_deadline_met([], date(2025, 12, 1), 10, 0, date(2025, 12, 1), 12, 30, date(2025, 11, 30), 23, 0, input_problems([contradictory_inputs([awareness_date, initial_notification_date])]), []).
test(a_notification_before_classification_names_the_hours) :-
    initial_notification_deadline_met([], date(2025, 12, 1), 10, 0, date(2025, 12, 1), 12, 30, date(2025, 12, 1), 11, 0, input_problems([contradictory_inputs([classification_hour, initial_notification_hour])]), []).
test(an_argument_at_fault_suppresses_the_item) :-
    intermediate_report_deadline_met([], date(2025, 12, 1), 10, 30, date(2025, 11, 1), 24, 0, input_problems([wrong_type(intermediate_report_hour)]), []).
test(the_final_report_month_ends_on_the_last_day_of_february) :-
    test_profile(relief_holidays_empty, Profile),
    final_report_period_end(Profile, date(2025, 1, 31), ends(period_end(date(2025, 2, 28), 24, 0)), [cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_4)]),
    final_report_period_end(Profile, date(2028, 1, 31), ends(period_end(date(2028, 2, 29), 24, 0)), _LeapCitations),
    final_report_period_end(Profile, date(2025, 3, 15), ends(period_end(date(2025, 4, 15), 24, 0)), _MarchCitations).
test(a_saturday_final_end_moves_to_monday_noon) :-
    test_profile(relief_holidays_empty, Profile),
    final_report_period_end(Profile, date(2025, 10, 1), ends(period_end(date(2025, 11, 3), 12, 0)), _Citations).
test(the_final_report_names_only_the_holidays) :-
    final_report_period_end([], date(2025, 1, 31), indeterminate([bank_holidays]), []).
test(a_final_report_by_monday_noon_is_met_without_holidays) :-
    final_report_deadline_met([], date(2025, 10, 1), date(2025, 11, 3), 12, 0, met, _Citations).
test(a_final_report_after_monday_noon_needs_the_holidays) :-
    final_report_deadline_met([], date(2025, 10, 1), date(2025, 11, 3), 12, 1, indeterminate([bank_holidays]), []).
test(a_final_report_after_monday_noon_is_not_met) :-
    test_profile(relief_holidays_empty, Profile),
    final_report_deadline_met(Profile, date(2025, 10, 1), date(2025, 11, 3), 12, 1, not_met, _Citations).
test(a_final_report_on_an_earlier_day_is_refused) :-
    final_report_deadline_met([], date(2025, 10, 1), date(2025, 9, 30), 23, 59, input_problems([contradictory_inputs([latest_intermediate_report_date, final_report_date])]), []).
test(a_final_report_on_the_same_day_is_answered) :-
    test_profile(relief_holidays_empty, Profile),
    final_report_deadline_met(Profile, date(2025, 10, 1), date(2025, 10, 1), 0, 0, met, _Citations).
test(the_delay_notice_end_is_the_report_end) :-
    test_profile(relief_holidays_empty, Profile),
    initial_notification_delay_notice_period_end(Profile, date(2025, 12, 1), 10, 0, date(2025, 12, 1), 12, 30, ends(period_end(date(2025, 12, 1), 16, 30)), [cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4), cite(eu_reg_2025_301_art_5_3)]).
test(a_late_delay_notice_is_not_met) :-
    test_profile(relief_holidays_empty, Profile),
    intermediate_report_delay_notice_deadline_met(Profile, date(2025, 12, 1), 10, 30, date(2025, 12, 4), 10, 31, not_met, [cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4), cite(eu_reg_2025_301_art_5_3)]).
test(a_delay_notice_before_its_start_is_refused) :-
    intermediate_report_delay_notice_deadline_met([], date(2025, 12, 1), 10, 30, date(2025, 12, 1), 9, 0, input_problems([contradictory_inputs([initial_notification_hour, delay_notice_hour])]), []).
test(a_final_delay_notice_on_the_last_minute_is_met) :-
    test_profile(relief_holidays_empty, Profile),
    final_report_delay_notice_deadline_met(Profile, date(2025, 3, 15), date(2025, 4, 15), 23, 59, met, _Citations),
    final_report_delay_notice_period_end(Profile, date(2025, 3, 15), ends(period_end(date(2025, 4, 15), 24, 0)), _EndCitations).
test(the_duty_has_two_parts_in_order) :-
    findall(Result - Citations, delay_notice_duty_content([], Result, Citations), Answers),
    Answers = [duties([inform_competent_authority_of_inability, explain_reasons_for_delay]) - [cite(eu_reg_2025_301_art_5_3)]].
test(the_duty_refuses_a_bad_profile) :-
    delay_notice_duty_content(wrong, input_problems([wrong_type(profile)]), []).
test(the_facade_names_the_exclusion_first) :-
    decide_dora_incident_report_deadlines([], dora_incident_report_deadlines_verdict(indeterminate([entity_excluded_from_weekend_relief]), [])).
test(the_facade_gives_the_relief) :-
    test_profile(relief_holidays_empty, Profile),
    dora_incident_report_deadlines_status(Profile, weekend_relief_applies),
    dora_incident_report_deadlines_checklist(Profile, [item(entity_not_excluded_under_article_5_5, met, cite(eu_reg_2025_301_art_5_4)), item(no_competent_authority_decision_under_article_5_6, met, cite(eu_reg_2025_301_art_5_4))]).
test(a_notified_decision_excludes_the_relief) :-
    dora_incident_report_deadlines_status([attribute(competent_authority_decision_notified, true)], weekend_relief_excluded).

test(the_reading_constructor_holds_for_no_other_reading, fail) :-
    drafters_reading(end_of_hour).
test(an_excluded_entity_does_not_move_to_noon, fail) :-
    test_profile(entity_excluded, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 9, 15, ends(period_end(date(2025, 12, 8), 12, 0)), _Citations).
test(an_initial_notification_one_minute_late_is_never_met, fail) :-
    test_profile(relief_holidays_empty, Profile),
    initial_notification_deadline_met(Profile, date(2025, 12, 1), 10, 0, date(2025, 12, 1), 12, 30, date(2025, 12, 1), 16, 31, met, _Citations).
test(a_notified_decision_does_not_give_the_relief, fail) :-
    dora_incident_report_deadlines_status([attribute(competent_authority_decision_notified, true)], weekend_relief_applies).
