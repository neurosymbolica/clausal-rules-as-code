% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [initial_notification_period_end/9, initial_notification_deadline_met/12, intermediate_report_period_end/6, intermediate_report_deadline_met/9, final_report_period_end/4, final_report_deadline_met/7, met/0, not_met/0, ends/1, indeterminate/1, input_problems/1, decide_dora_incident_report_deadlines/2, dora_incident_report_deadlines_status/2, dora_incident_report_deadlines_checklist/2, dora_incident_report_deadlines_decision_resolvable/1, dora_incident_report_deadlines_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__eu_dora_incident_report_deadlines_kernel, [dora_incident_report_deadlines_input_problems/2, dora_incident_report_deadlines_calendar_date_t/2, dora_incident_report_deadlines_month_length/3]).
:- use_module(m__eu_dora_incident_report_deadlines_citations, [implements/1]).

report_citations(initial_notification, [cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4)]).
report_citations(intermediate_report, [cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4)]).
report_citations(final_report, [cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_4)]).

dora_incident_report_deadlines_status_values([met, not_met, ends, indeterminate, input_problems]).

met.

not_met.

ends(period_end(_, _, _)).

indeterminate([_]).

input_problems([_|_]).

initial_notification_period_end(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, Result, Citations) :-
    request_problems(Profile, [argument(awareness_date, date, AwarenessDate), argument(awareness_hour, hour, AwarenessHour), argument(awareness_minute, minute, AwarenessMinute), argument(classification_date, date, ClassificationDate), argument(classification_hour, hour, ClassificationHour), argument(classification_minute, minute, ClassificationMinute)], Problems),
    initial_period_answer(Problems, Profile, moment(AwarenessDate, AwarenessHour, AwarenessMinute), moment(ClassificationDate, ClassificationHour, ClassificationMinute), Result, Citations).

initial_notification_deadline_met(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, Result, Citations) :-
    request_problems(Profile, [argument(awareness_date, date, AwarenessDate), argument(awareness_hour, hour, AwarenessHour), argument(awareness_minute, minute, AwarenessMinute), argument(classification_date, date, ClassificationDate), argument(classification_hour, hour, ClassificationHour), argument(classification_minute, minute, ClassificationMinute), argument(initial_notification_date, date, InitialNotificationDate), argument(initial_notification_hour, hour, InitialNotificationHour), argument(initial_notification_minute, minute, InitialNotificationMinute)], Problems),
    initial_deadline_answer(Problems, Profile, moment(AwarenessDate, AwarenessHour, AwarenessMinute), moment(ClassificationDate, ClassificationHour, ClassificationMinute), moment(InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute), Result, Citations).

intermediate_report_period_end(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, Result, Citations) :-
    request_problems(Profile, [argument(initial_notification_date, date, InitialNotificationDate), argument(initial_notification_hour, hour, InitialNotificationHour), argument(initial_notification_minute, minute, InitialNotificationMinute)], Problems),
    intermediate_period_answer(Problems, Profile, moment(InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute), Result, Citations).

intermediate_report_deadline_met(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, IntermediateReportDate, IntermediateReportHour, IntermediateReportMinute, Result, Citations) :-
    request_problems(Profile, [argument(initial_notification_date, date, InitialNotificationDate), argument(initial_notification_hour, hour, InitialNotificationHour), argument(initial_notification_minute, minute, InitialNotificationMinute), argument(intermediate_report_date, date, IntermediateReportDate), argument(intermediate_report_hour, hour, IntermediateReportHour), argument(intermediate_report_minute, minute, IntermediateReportMinute)], Problems),
    intermediate_deadline_answer(Problems, Profile, moment(InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute), moment(IntermediateReportDate, IntermediateReportHour, IntermediateReportMinute), Result, Citations).

final_report_period_end(Profile, LatestIntermediateReportDate, Result, Citations) :-
    request_problems(Profile, [argument(latest_intermediate_report_date, date, LatestIntermediateReportDate)], Problems),
    final_period_answer(Problems, Profile, LatestIntermediateReportDate, Result, Citations).

final_report_deadline_met(Profile, LatestIntermediateReportDate, FinalReportDate, FinalReportHour, FinalReportMinute, Result, Citations) :-
    request_problems(Profile, [argument(latest_intermediate_report_date, date, LatestIntermediateReportDate), argument(final_report_date, date, FinalReportDate), argument(final_report_hour, hour, FinalReportHour), argument(final_report_minute, minute, FinalReportMinute)], Problems),
    final_deadline_answer(Problems, Profile, LatestIntermediateReportDate, moment(FinalReportDate, FinalReportHour, FinalReportMinute), Result, Citations).

request_problems(Profile, Arguments, Problems) :-
    dora_incident_report_deadlines_input_problems(Profile, ProfileProblems),
    argument_problems(Arguments, ArgumentProblems),
    append(ProfileProblems, ArgumentProblems, Problems).

argument_problems([], []).
argument_problems([argument(ArgumentName, Kind, Value)|Arguments], Problems) :-
    argument_in_type_t(Kind, Value, Truth),
    argument_problems(Arguments, LaterProblems),
    add_argument_problem(Truth, ArgumentName, LaterProblems, Problems).

add_argument_problem(true, _, Problems, Problems).
add_argument_problem(false, ArgumentName, Problems, [wrong_type(ArgumentName)|Problems]).

argument_in_type_t(date, Value, Truth) :-
    dora_incident_report_deadlines_calendar_date_t(Value, Truth).
argument_in_type_t(hour, Value, Truth) :-
    bounded_integer_t(Value, 0, 23, Truth).
argument_in_type_t(minute, Value, Truth) :-
    bounded_integer_t(Value, 0, 59, Truth).

bounded_integer_t(Value, _, _, false) :-
    var(Value).
bounded_integer_t(Value, Lowest, Highest, Truth) :-
    integer(Value),
    range_t(Lowest, Highest, Value, Truth).
bounded_integer_t(Value, _, _, false) :-
    float(Value).
bounded_integer_t(Value, _, _, false) :-
    atom(Value).
bounded_integer_t(Value, _, _, false) :-
    compound(Value).

range_t(Lowest, Highest, Value, true) :-
    Value >= Lowest,
    Value =< Highest.
range_t(Lowest, _, Value, false) :-
    Value < Lowest.
range_t(_, Highest, Value, false) :-
    Value > Highest.

initial_period_answer([Problem|Problems], _, _, _, input_problems([Problem|Problems]), []).
initial_period_answer([], Profile, Awareness, Classification, Result, Citations) :-
    implements(eu_reg_2022_2554_art_19_4_a),
    moment_minutes(Awareness, AwarenessMinutes),
    moment_minutes(Classification, ClassificationMinutes),
    initial_end_before_relief(AwarenessMinutes, ClassificationMinutes, EndMinutes),
    relieved_period_answer(Profile, EndMinutes, initial_notification, Result, Citations).

initial_deadline_answer([Problem|Problems], _, _, _, _, input_problems([Problem|Problems]), []).
initial_deadline_answer([], Profile, Awareness, Classification, Submission, Result, Citations) :-
    implements(eu_reg_2022_2554_art_19_4_a),
    moment_minutes(Awareness, AwarenessMinutes),
    moment_minutes(Classification, ClassificationMinutes),
    moment_minutes(Submission, SubmissionMinutes),
    initial_end_before_relief(AwarenessMinutes, ClassificationMinutes, EndMinutes),
    relieved_deadline_answer(Profile, EndMinutes, SubmissionMinutes, initial_notification, Result, Citations).

intermediate_period_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
intermediate_period_answer([], Profile, InitialNotification, Result, Citations) :-
    implements(eu_reg_2022_2554_art_19_4_b),
    moment_minutes(InitialNotification, InitialNotificationMinutes),
    intermediate_end_before_relief(InitialNotificationMinutes, EndMinutes),
    relieved_period_answer(Profile, EndMinutes, intermediate_report, Result, Citations).

intermediate_deadline_answer([Problem|Problems], _, _, _, input_problems([Problem|Problems]), []).
intermediate_deadline_answer([], Profile, InitialNotification, Submission, Result, Citations) :-
    implements(eu_reg_2022_2554_art_19_4_b),
    moment_minutes(InitialNotification, InitialNotificationMinutes),
    moment_minutes(Submission, SubmissionMinutes),
    intermediate_end_before_relief(InitialNotificationMinutes, EndMinutes),
    relieved_deadline_answer(Profile, EndMinutes, SubmissionMinutes, intermediate_report, Result, Citations).

final_period_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
final_period_answer([], Profile, LatestDate, Result, Citations) :-
    implements(eu_reg_2022_2554_art_19_4_c),
    final_end_before_relief(LatestDate, EndMinutes),
    holiday_state(Profile, HolidayState),
    holiday_view(HolidayState, EndMinutes, DayView),
    final_period_outcome(DayView, EndMinutes, Outcome),
    period_result(Outcome, final_report, Result, Citations).

final_deadline_answer([Problem|Problems], _, _, _, input_problems([Problem|Problems]), []).
final_deadline_answer([], Profile, LatestDate, Submission, Result, Citations) :-
    implements(eu_reg_2022_2554_art_19_4_c),
    final_end_before_relief(LatestDate, EndMinutes),
    moment_minutes(Submission, SubmissionMinutes),
    holiday_state(Profile, HolidayState),
    final_submission_outcome(SubmissionMinutes, EndMinutes, HolidayState, Outcome),
    deadline_result(Outcome, final_report, Result, Citations).

relieved_period_answer(Profile, EndMinutes, Report, Result, Citations) :-
    fact_view(Profile, entity_excluded_from_weekend_relief, Exclusion),
    fact_view(Profile, competent_authority_decision_notified, Decision),
    holiday_state(Profile, HolidayState),
    holiday_view(HolidayState, EndMinutes, DayView),
    relief_outcome(Exclusion, Decision, DayView, EndMinutes, Outcome),
    period_result(Outcome, Report, Result, Citations).

relieved_deadline_answer(Profile, EndMinutes, SubmissionMinutes, Report, Result, Citations) :-
    fact_view(Profile, entity_excluded_from_weekend_relief, Exclusion),
    fact_view(Profile, competent_authority_decision_notified, Decision),
    holiday_state(Profile, HolidayState),
    relieved_submission_outcome(SubmissionMinutes, EndMinutes, Exclusion, Decision, HolidayState, Outcome),
    deadline_result(Outcome, Report, Result, Citations).

period_result(end(EndMinutes), Report, ends(PeriodEnd), Citations) :-
    period_end_of(EndMinutes, PeriodEnd),
    report_citations(Report, Citations).
period_result(missing(KeyName), _, indeterminate([KeyName]), []).

deadline_result(answer(Answer), Report, Answer, Citations) :-
    report_citations(Report, Citations).
deadline_result(missing(KeyName), _, indeterminate([KeyName]), []).

fact_view(Profile, KeyName, absent) :-
    profile_lacks(Profile, KeyName).
fact_view(Profile, KeyName, Value) :-
    profile_get(Profile, KeyName, Value).

holiday_state(Profile, unknown) :-
    profile_lacks(Profile, bank_holidays).
holiday_state(Profile, given(HolidayOrdinals)) :-
    profile_get(Profile, bank_holidays, Holidays),
    maplist(date_ordinal, Holidays, HolidayOrdinals).

not_true(absent).
not_true(false).

initial_end_before_relief(AwarenessMinutes, ClassificationMinutes, FourHourEnd) :-
    implements(eu_reg_2025_301_art_5_2),
    FourHourEnd #= ClassificationMinutes + 4 * 60,
    DayLimitEnd #= AwarenessMinutes + 24 * 60,
    ClassificationMinutes #> DayLimitEnd.
initial_end_before_relief(AwarenessMinutes, ClassificationMinutes, EndMinutes) :-
    implements(eu_reg_2025_301_art_5_1_a),
    FourHourEnd #= ClassificationMinutes + 4 * 60,
    DayLimitEnd #= AwarenessMinutes + 24 * 60,
    ClassificationMinutes #=< DayLimitEnd,
    earlier_end(FourHourEnd, DayLimitEnd, EndMinutes).

earlier_end(FirstEnd, SecondEnd, FirstEnd) :-
    FirstEnd #=< SecondEnd.
earlier_end(FirstEnd, SecondEnd, SecondEnd) :-
    FirstEnd #> SecondEnd.

intermediate_end_before_relief(InitialNotificationMinutes, EndMinutes) :-
    implements(eu_reg_2025_301_art_5_1_b),
    implements(eu_reg_2025_301_art_5_1_lead_words),
    implements(eu_reg_1971_1182_art_3_3),
    EndMinutes #= InitialNotificationMinutes + 72 * 60.

final_end_before_relief(date(CalendarYear, MonthNumber, DayNumber), EndMinutes) :-
    implements(eu_reg_2025_301_art_5_1_c),
    implements(eu_reg_1971_1182_art_3_2),
    MonthIndex #= CalendarYear * 12 + MonthNumber - 1 + 1,
    ExpiryYear #= MonthIndex // 12,
    ExpiryMonth #= MonthIndex mod 12 + 1,
    expiry_day(ExpiryYear, ExpiryMonth, DayNumber, ExpiryDay),
    days_from_civil(ExpiryYear, ExpiryMonth, ExpiryDay, ExpiryOrdinal),
    end_of_day_minutes(ExpiryOrdinal, EndMinutes).

expiry_day(ExpiryYear, ExpiryMonth, DayNumber, DayNumber) :-
    implements(eu_reg_1971_1182_art_3_2_c),
    dora_incident_report_deadlines_month_length(ExpiryYear, ExpiryMonth, MonthLength),
    DayNumber #=< MonthLength.
expiry_day(ExpiryYear, ExpiryMonth, DayNumber, MonthLength) :-
    implements(eu_reg_1971_1182_art_3_2_c),
    dora_incident_report_deadlines_month_length(ExpiryYear, ExpiryMonth, MonthLength),
    DayNumber #> MonthLength.

end_of_day_minutes(DayOrdinal, EndMinutes) :-
    implements(eu_reg_1971_1182_art_3_1),
    EndMinutes #= DayOrdinal * 1440 + 1440.

end_day(EndMinutes, DayOrdinal) :-
    implements(eu_reg_2025_301_art_5_4),
    DayOrdinal #= (EndMinutes - 1) // 1440.

noon_minutes(DayOrdinal, NoonMinutes) :-
    implements(eu_reg_2025_301_art_5_4),
    NoonMinutes #= DayOrdinal * 1440 + 720.

weekend_t(DayOrdinal, Truth) :-
    implements(eu_reg_2025_301_art_5_4),
    WeekdayIndex #= (DayOrdinal - 1) mod 7,
    weekday_index_weekend(WeekdayIndex, Truth).

weekday_index_weekend(0, false).
weekday_index_weekend(1, false).
weekday_index_weekend(2, false).
weekday_index_weekend(3, false).
weekday_index_weekend(4, false).
weekday_index_weekend(5, true).
weekday_index_weekend(6, true).

non_working_day_t(DayOrdinal, HolidayOrdinals, Truth) :-
    implements(eu_reg_1971_1182_art_2_2),
    weekend_t(DayOrdinal, WeekendTruth),
    memberd_t(DayOrdinal, HolidayOrdinals, HolidayTruth),
    truth_or(WeekendTruth, HolidayTruth, Truth).

truth_or(true, _, true).
truth_or(false, Truth, Truth).

next_working_day(DayOrdinal, HolidayOrdinals, NextOrdinal) :-
    implements(eu_reg_2025_301_art_5_4),
    Candidate #= DayOrdinal + 1,
    working_day_from(Candidate, HolidayOrdinals, NextOrdinal).

working_day_from(Candidate, HolidayOrdinals, NextOrdinal) :-
    non_working_day_t(Candidate, HolidayOrdinals, Truth),
    working_day_step(Truth, Candidate, HolidayOrdinals, NextOrdinal).

working_day_step(false, Candidate, _, Candidate).
working_day_step(true, Candidate, HolidayOrdinals, NextOrdinal) :-
    Following #= Candidate + 1,
    working_day_from(Following, HolidayOrdinals, NextOrdinal).

first_weekday_after(DayOrdinal, FirstOrdinal) :-
    next_working_day(DayOrdinal, [], FirstOrdinal).

holiday_view(unknown, _, unknown).
holiday_view(given(HolidayOrdinals), EndMinutes, DayView) :-
    end_day(EndMinutes, DayOrdinal),
    non_working_day_t(DayOrdinal, HolidayOrdinals, Truth),
    day_view(Truth, DayOrdinal, HolidayOrdinals, DayView).

day_view(false, _, _, working).
day_view(true, DayOrdinal, HolidayOrdinals, non_working(NextOrdinal)) :-
    next_working_day(DayOrdinal, HolidayOrdinals, NextOrdinal).

open_day_view(unknown).
open_day_view(non_working(_)).

relief_outcome(true, _, _, EndMinutes, end(EndMinutes)) :-
    implements(eu_reg_2025_301_art_5_5).
relief_outcome(Exclusion, true, _, EndMinutes, end(EndMinutes)) :-
    implements(eu_reg_2025_301_art_5_6),
    not_true(Exclusion).
relief_outcome(Exclusion, Decision, working, EndMinutes, end(EndMinutes)) :-
    implements(eu_reg_2025_301_art_5_4),
    not_true(Exclusion),
    not_true(Decision).
relief_outcome(absent, Decision, DayView, _, missing(entity_excluded_from_weekend_relief)) :-
    implements(eu_reg_2025_301_art_5_5),
    not_true(Decision),
    open_day_view(DayView).
relief_outcome(false, absent, DayView, _, missing(competent_authority_decision_notified)) :-
    implements(eu_reg_2025_301_art_5_6),
    open_day_view(DayView).
relief_outcome(false, false, unknown, _, missing(bank_holidays)) :-
    implements(eu_reg_2025_301_art_5_4).
relief_outcome(false, false, non_working(NextOrdinal), _, end(NoonMinutes)) :-
    implements(eu_reg_2025_301_art_5_4),
    noon_minutes(NextOrdinal, NoonMinutes).

late_view(unknown, _, _, unknown).
late_view(given(HolidayOrdinals), EndMinutes, SubmissionMinutes, LateView) :-
    end_day(EndMinutes, DayOrdinal),
    non_working_day_t(DayOrdinal, HolidayOrdinals, Truth),
    late_day_view(Truth, DayOrdinal, HolidayOrdinals, SubmissionMinutes, LateView).

late_day_view(false, _, _, _, working).
late_day_view(true, DayOrdinal, HolidayOrdinals, SubmissionMinutes, LateView) :-
    next_working_day(DayOrdinal, HolidayOrdinals, NextOrdinal),
    noon_minutes(NextOrdinal, NoonMinutes),
    noon_view(SubmissionMinutes, NoonMinutes, LateView).

noon_view(SubmissionMinutes, NoonMinutes, in_relief) :-
    SubmissionMinutes #=< NoonMinutes.
noon_view(SubmissionMinutes, NoonMinutes, late) :-
    SubmissionMinutes #> NoonMinutes.

open_late_view(unknown).
open_late_view(in_relief).

weekend_fallback(EndMinutes, SubmissionMinutes, Fallback) :-
    implements(eu_reg_2025_301_art_5_4),
    end_day(EndMinutes, DayOrdinal),
    weekend_t(DayOrdinal, WeekendTruth),
    weekend_fallback_view(WeekendTruth, DayOrdinal, SubmissionMinutes, Fallback).

weekend_fallback_view(false, _, _, missing(bank_holidays)).
weekend_fallback_view(true, DayOrdinal, SubmissionMinutes, Fallback) :-
    first_weekday_after(DayOrdinal, FirstOrdinal),
    noon_minutes(FirstOrdinal, NoonMinutes),
    fallback_noon(SubmissionMinutes, NoonMinutes, Fallback).

fallback_noon(SubmissionMinutes, NoonMinutes, answer(met)) :-
    SubmissionMinutes #=< NoonMinutes.
fallback_noon(SubmissionMinutes, NoonMinutes, missing(bank_holidays)) :-
    SubmissionMinutes #> NoonMinutes.

relieved_submission_outcome(SubmissionMinutes, EndMinutes, _, _, _, answer(met)) :-
    implements(eu_reg_2022_2554_art_19_4),
    SubmissionMinutes #=< EndMinutes.
relieved_submission_outcome(SubmissionMinutes, EndMinutes, Exclusion, Decision, HolidayState, Outcome) :-
    implements(eu_reg_2025_301_art_5_4),
    SubmissionMinutes #> EndMinutes,
    late_view(HolidayState, EndMinutes, SubmissionMinutes, LateView),
    weekend_fallback(EndMinutes, SubmissionMinutes, Fallback),
    relief_deadline_outcome(Exclusion, Decision, LateView, Fallback, Outcome).

relief_deadline_outcome(true, _, _, _, answer(not_met)) :-
    implements(eu_reg_2025_301_art_5_5).
relief_deadline_outcome(Exclusion, true, _, _, answer(not_met)) :-
    implements(eu_reg_2025_301_art_5_6),
    not_true(Exclusion).
relief_deadline_outcome(Exclusion, Decision, working, _, answer(not_met)) :-
    implements(eu_reg_2025_301_art_5_4),
    not_true(Exclusion),
    not_true(Decision).
relief_deadline_outcome(Exclusion, Decision, late, _, answer(not_met)) :-
    implements(eu_reg_2025_301_art_5_4),
    not_true(Exclusion),
    not_true(Decision).
relief_deadline_outcome(absent, Decision, LateView, _, missing(entity_excluded_from_weekend_relief)) :-
    implements(eu_reg_2025_301_art_5_5),
    not_true(Decision),
    open_late_view(LateView).
relief_deadline_outcome(false, absent, LateView, _, missing(competent_authority_decision_notified)) :-
    implements(eu_reg_2025_301_art_5_6),
    open_late_view(LateView).
relief_deadline_outcome(false, false, unknown, Fallback, Fallback) :-
    implements(eu_reg_2025_301_art_5_4).
relief_deadline_outcome(false, false, in_relief, _, answer(met)) :-
    implements(eu_reg_2025_301_art_5_4).

final_period_outcome(working, EndMinutes, end(EndMinutes)) :-
    implements(eu_reg_2025_301_art_5_4).
final_period_outcome(unknown, _, missing(bank_holidays)) :-
    implements(eu_reg_2025_301_art_5_4).
final_period_outcome(non_working(NextOrdinal), _, end(NoonMinutes)) :-
    implements(eu_reg_1971_1182_art_1),
    implements(eu_reg_1971_1182_art_3_4),
    noon_minutes(NextOrdinal, NoonMinutes).

final_submission_outcome(SubmissionMinutes, EndMinutes, _, answer(met)) :-
    implements(eu_reg_2025_301_art_5_1_c),
    SubmissionMinutes #=< EndMinutes.
final_submission_outcome(SubmissionMinutes, EndMinutes, HolidayState, Outcome) :-
    implements(eu_reg_2025_301_art_5_4),
    SubmissionMinutes #> EndMinutes,
    late_view(HolidayState, EndMinutes, SubmissionMinutes, LateView),
    weekend_fallback(EndMinutes, SubmissionMinutes, Fallback),
    final_late_outcome(LateView, Fallback, Outcome).

final_late_outcome(working, _, answer(not_met)) :-
    implements(eu_reg_2025_301_art_5_4).
final_late_outcome(late, _, answer(not_met)) :-
    implements(eu_reg_2025_301_art_5_4).
final_late_outcome(in_relief, _, answer(met)) :-
    implements(eu_reg_2025_301_art_5_4).
final_late_outcome(unknown, Fallback, Fallback) :-
    implements(eu_reg_2025_301_art_5_4).

moment_minutes(moment(date(CalendarYear, MonthNumber, DayNumber), HourOfDay, MinuteOfHour), Minutes) :-
    days_from_civil(CalendarYear, MonthNumber, DayNumber, DayOrdinal),
    Minutes #= DayOrdinal * 1440 + HourOfDay * 60 + MinuteOfHour.

period_end_of(EndMinutes, period_end(date(CalendarYear, MonthNumber, DayNumber), HourOfDay, MinuteOfHour)) :-
    implements(eu_reg_2022_2554_art_19_4),
    DayOrdinal #= (EndMinutes - 1) // 1440,
    MinuteOfDay #= (EndMinutes - 1) mod 1440 + 1,
    HourOfDay #= MinuteOfDay // 60,
    MinuteOfHour #= MinuteOfDay mod 60,
    civil_from_days(DayOrdinal, CalendarYear, MonthNumber, DayNumber).

date_ordinal(date(CalendarYear, MonthNumber, DayNumber), DayOrdinal) :-
    days_from_civil(CalendarYear, MonthNumber, DayNumber, DayOrdinal).

days_from_civil(CalendarYear, MonthNumber, DayNumber, DayOrdinal) :-
    march_year(CalendarYear, MonthNumber, MarchYear, MarchMonth),
    EraIndex #= MarchYear // 400,
    YearOfEra #= MarchYear - EraIndex * 400,
    DayOfYear #= (153 * MarchMonth + 2) // 5 + DayNumber - 1,
    DayOfEra #= YearOfEra * 365 + YearOfEra // 4 - YearOfEra // 100 + DayOfYear,
    DayOrdinal #= EraIndex * 146097 + DayOfEra - 305.

march_year(CalendarYear, MonthNumber, CalendarYear, MarchMonth) :-
    MonthNumber #> 2,
    MarchMonth #= MonthNumber - 3.
march_year(CalendarYear, MonthNumber, MarchYear, MarchMonth) :-
    MonthNumber #< 3,
    MarchYear #= CalendarYear - 1,
    MarchMonth #= MonthNumber + 9.

civil_from_days(DayOrdinal, CalendarYear, MonthNumber, DayNumber) :-
    ShiftedDays #= DayOrdinal + 305,
    EraIndex #= ShiftedDays // 146097,
    DayOfEra #= ShiftedDays - EraIndex * 146097,
    YearOfEra #= (DayOfEra - DayOfEra // 1460 + DayOfEra // 36524 - DayOfEra // 146096) // 365,
    DayOfYear #= DayOfEra - (365 * YearOfEra + YearOfEra // 4 - YearOfEra // 100),
    MarchMonth #= (5 * DayOfYear + 2) // 153,
    DayNumber #= DayOfYear - (153 * MarchMonth + 2) // 5 + 1,
    MarchYear #= YearOfEra + EraIndex * 400,
    calendar_month(MarchYear, MarchMonth, CalendarYear, MonthNumber).

calendar_month(MarchYear, MarchMonth, MarchYear, MonthNumber) :-
    MarchMonth #< 10,
    MonthNumber #= MarchMonth + 3.
calendar_month(MarchYear, MarchMonth, CalendarYear, MonthNumber) :-
    MarchMonth #>= 10,
    MonthNumber #= MarchMonth - 9,
    CalendarYear #= MarchYear + 1.

decide_dora_incident_report_deadlines(initial_notification_period_end(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute), dora_incident_report_deadlines_verdict(Result, Citations)) :-
    initial_notification_period_end(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, Result, Citations).
decide_dora_incident_report_deadlines(initial_notification_deadline_met(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute), dora_incident_report_deadlines_verdict(Result, Citations)) :-
    initial_notification_deadline_met(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, Result, Citations).
decide_dora_incident_report_deadlines(intermediate_report_period_end(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute), dora_incident_report_deadlines_verdict(Result, Citations)) :-
    intermediate_report_period_end(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, Result, Citations).
decide_dora_incident_report_deadlines(intermediate_report_deadline_met(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, IntermediateReportDate, IntermediateReportHour, IntermediateReportMinute), dora_incident_report_deadlines_verdict(Result, Citations)) :-
    intermediate_report_deadline_met(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, IntermediateReportDate, IntermediateReportHour, IntermediateReportMinute, Result, Citations).
decide_dora_incident_report_deadlines(final_report_period_end(Profile, LatestIntermediateReportDate), dora_incident_report_deadlines_verdict(Result, Citations)) :-
    final_report_period_end(Profile, LatestIntermediateReportDate, Result, Citations).
decide_dora_incident_report_deadlines(final_report_deadline_met(Profile, LatestIntermediateReportDate, FinalReportDate, FinalReportHour, FinalReportMinute), dora_incident_report_deadlines_verdict(Result, Citations)) :-
    final_report_deadline_met(Profile, LatestIntermediateReportDate, FinalReportDate, FinalReportHour, FinalReportMinute, Result, Citations).

dora_incident_report_deadlines_status(Request, Status) :-
    decide_dora_incident_report_deadlines(Request, dora_incident_report_deadlines_verdict(Result, _Citations)),
    result_status(Result, Status).

result_status(met, met).
result_status(not_met, not_met).
result_status(ends(_), ends).
result_status(indeterminate(_), indeterminate).
result_status(input_problems(_), input_problems).

dora_incident_report_deadlines_checklist(Request, [item(Step, Result, Citations)]) :-
    decide_dora_incident_report_deadlines(Request, dora_incident_report_deadlines_verdict(Result, Citations)),
    functor(Request, Step, _).

dora_incident_report_deadlines_decision_resolvable(Request) :-
    dora_incident_report_deadlines_status(Request, Status),
    final_status(Status).

final_status(met).
final_status(not_met).
final_status(ends).

sample_profile(no_exclusion, [attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])]).
sample_profile(excluded_entity, [attribute(entity_excluded_from_weekend_relief, true), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])]).
sample_profile(exclusion_unknown, [attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])]).
sample_profile(decision_unknown, [attribute(entity_excluded_from_weekend_relief, false), attribute(bank_holidays, [])]).
sample_profile(holidays_unknown, [attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false)]).
sample_profile(decision_notified, [attribute(competent_authority_decision_notified, true), attribute(bank_holidays, [])]).
sample_profile(monday_holiday, [attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [date(2025, 3, 10)])]).
sample_profile(new_year_holiday, [attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [date(2026, 1, 1)])]).
sample_profile(holidays_only, [attribute(bank_holidays, [])]).
sample_profile(excluded_with_holidays, [attribute(entity_excluded_from_weekend_relief, true), attribute(bank_holidays, [])]).

test(day_numbers_agree_with_native_datetime) :-
    days_from_civil(2025, 3, 7, OwnOrdinal),
    OwnOrdinal =:= 739317.
test(the_first_day_is_ordinal_one) :-
    days_from_civil(1, 1, 1, DayOrdinal),
    DayOrdinal =:= 1.
test(day_numbers_round_trip_over_a_leap_day) :-
    days_from_civil(2028, 2, 29, DayOrdinal),
    civil_from_days(DayOrdinal, CalendarYear, MonthNumber, DayNumber),
    CalendarYear == 2028,
    MonthNumber == 2,
    DayNumber == 29.
test(the_eighth_of_march_2025_is_a_saturday) :-
    days_from_civil(2025, 3, 8, DayOrdinal),
    weekend_t(DayOrdinal, true).
test(the_seventh_of_march_2025_is_not_a_weekend_day) :-
    days_from_civil(2025, 3, 7, DayOrdinal),
    weekend_t(DayOrdinal, false).
test(initial_notification_cut_short_by_the_day_limit) :-
    sample_profile(no_exclusion, Profile),
    initial_notification_period_end(Profile, date(2025, 3, 3), 10, 0, date(2025, 3, 4), 8, 0, Result, Citations),
    Result == ends(period_end(date(2025, 3, 4), 10, 0)),
    sort(Citations, Sorted),
    Sorted == [cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4)].
test(initial_notification_late_classification_keeps_four_hours) :-
    sample_profile(no_exclusion, Profile),
    initial_notification_period_end(Profile, date(2025, 3, 3), 10, 0, date(2025, 3, 5), 9, 0, Result, _),
    Result == ends(period_end(date(2025, 3, 5), 13, 0)).
test(initial_notification_weekend_end_moves_to_monday_noon) :-
    sample_profile(no_exclusion, Profile),
    initial_notification_period_end(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 30, Result, _),
    Result == ends(period_end(date(2025, 3, 10), 12, 0)).
test(initial_notification_excluded_entity_keeps_the_saturday_end) :-
    sample_profile(excluded_entity, Profile),
    initial_notification_period_end(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 30, Result, _),
    Result == ends(period_end(date(2025, 3, 8), 0, 30)).
test(initial_notification_authority_decision_settles_before_the_exclusion) :-
    sample_profile(decision_notified, Profile),
    initial_notification_period_end(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 30, Result, _),
    Result == ends(period_end(date(2025, 3, 8), 0, 30)).
test(initial_notification_names_the_absent_exclusion) :-
    sample_profile(exclusion_unknown, Profile),
    initial_notification_period_end(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 30, Result, Citations),
    Result == indeterminate([entity_excluded_from_weekend_relief]),
    Citations == [].
test(initial_notification_names_the_absent_decision) :-
    sample_profile(decision_unknown, Profile),
    initial_notification_period_end(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 30, Result, _),
    Result == indeterminate([competent_authority_decision_notified]).
test(initial_notification_names_the_absent_holidays) :-
    sample_profile(holidays_unknown, Profile),
    initial_notification_period_end(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 30, Result, _),
    Result == indeterminate([bank_holidays]).
test(initial_notification_working_day_needs_no_fact_key) :-
    sample_profile(holidays_only, Profile),
    initial_notification_period_end(Profile, date(2025, 3, 3), 10, 0, date(2025, 3, 3), 10, 0, Result, _),
    Result == ends(period_end(date(2025, 3, 3), 14, 0)).
test(initial_notification_monday_holiday_moves_to_tuesday_noon) :-
    sample_profile(monday_holiday, Profile),
    initial_notification_period_end(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 30, Result, _),
    Result == ends(period_end(date(2025, 3, 11), 12, 0)).
test(initial_notification_midnight_end_is_written_as_twenty_four_hundred) :-
    sample_profile(no_exclusion, Profile),
    initial_notification_period_end(Profile, date(2025, 3, 7), 0, 0, date(2025, 3, 7), 20, 0, Result, _),
    Result == ends(period_end(date(2025, 3, 7), 24, 0)).
test(initial_notification_end_may_reach_the_year_ten_thousand) :-
    sample_profile(excluded_entity, Profile),
    initial_notification_period_end(Profile, date(9999, 12, 31), 23, 0, date(9999, 12, 31), 23, 0, ends(period_end(EndDate, HourOfDay, MinuteOfHour)), _),
    EndDate = date(CalendarYear, MonthNumber, DayNumber),
    CalendarYear =:= 10000,
    MonthNumber =:= 1,
    DayNumber =:= 1,
    HourOfDay =:= 3,
    MinuteOfHour =:= 0.
test(initial_notification_on_the_end_is_met) :-
    sample_profile(no_exclusion, Profile),
    initial_notification_deadline_met(Profile, date(2025, 3, 3), 10, 0, date(2025, 3, 3), 10, 0, date(2025, 3, 3), 14, 0, Result, Citations),
    Result == met,
    sort(Citations, Sorted),
    Sorted == [cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4)].
test(initial_notification_one_minute_late_is_not_met) :-
    sample_profile(no_exclusion, Profile),
    initial_notification_deadline_met(Profile, date(2025, 3, 3), 10, 0, date(2025, 3, 3), 10, 0, date(2025, 3, 3), 14, 1, Result, _),
    Result == not_met.
test(initial_notification_by_monday_noon_is_met) :-
    sample_profile(no_exclusion, Profile),
    initial_notification_deadline_met(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 30, date(2025, 3, 10), 11, 59, Result, _),
    Result == met.
test(initial_notification_after_monday_noon_is_not_met) :-
    sample_profile(no_exclusion, Profile),
    initial_notification_deadline_met(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 30, date(2025, 3, 10), 12, 1, Result, _),
    Result == not_met.
test(initial_notification_excluded_entity_on_saturday_is_not_met) :-
    sample_profile(excluded_entity, Profile),
    initial_notification_deadline_met(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 30, date(2025, 3, 8), 1, 0, Result, _),
    Result == not_met.
test(initial_notification_by_first_weekday_noon_needs_no_holidays) :-
    sample_profile(holidays_unknown, Profile),
    initial_notification_deadline_met(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 30, date(2025, 3, 10), 11, 0, Result, _),
    Result == met.
test(initial_notification_after_first_weekday_noon_names_the_holidays) :-
    sample_profile(holidays_unknown, Profile),
    initial_notification_deadline_met(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 30, date(2025, 3, 10), 13, 0, Result, Citations),
    Result == indeterminate([bank_holidays]),
    Citations == [].
test(initial_notification_late_on_the_holidays_given_settles_before_the_exclusion) :-
    sample_profile(exclusion_unknown, Profile),
    initial_notification_deadline_met(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 30, date(2025, 3, 10), 13, 0, Result, _),
    Result == not_met.
test(initial_notification_in_relief_names_the_exclusion) :-
    sample_profile(exclusion_unknown, Profile),
    initial_notification_deadline_met(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 30, date(2025, 3, 10), 11, 0, Result, _),
    Result == indeterminate([entity_excluded_from_weekend_relief]).
test(initial_notification_deadline_has_exactly_one_answer) :-
    sample_profile(exclusion_unknown, Profile),
    findall(Result - Citations, initial_notification_deadline_met(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 30, date(2025, 3, 10), 11, 0, Result, Citations), Answers),
    length(Answers, 1).
test(intermediate_report_crosses_the_year_end) :-
    sample_profile(no_exclusion, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 29), 23, 0, Result, Citations),
    Result == ends(period_end(date(2026, 1, 1), 23, 0)),
    sort(Citations, Sorted),
    Sorted == [cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4)].
test(intermediate_report_new_year_holiday_moves_to_friday_noon) :-
    sample_profile(new_year_holiday, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 29), 23, 0, Result, _),
    Result == ends(period_end(date(2026, 1, 2), 12, 0)).
test(intermediate_report_by_friday_noon_is_met) :-
    sample_profile(new_year_holiday, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 29), 23, 0, date(2026, 1, 2), 12, 0, Result, _),
    Result == met.
test(intermediate_report_after_friday_noon_is_not_met) :-
    sample_profile(new_year_holiday, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 29), 23, 0, date(2026, 1, 2), 12, 1, Result, _),
    Result == not_met.
test(final_report_end_of_february) :-
    sample_profile(holidays_only, Profile),
    final_report_period_end(Profile, date(2025, 1, 31), Result, Citations),
    Result == ends(period_end(date(2025, 2, 28), 24, 0)),
    sort(Citations, Sorted),
    Sorted == [cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_2025_301_art_5_4)].
test(final_report_leap_february) :-
    sample_profile(holidays_only, Profile),
    final_report_period_end(Profile, date(2028, 1, 31), Result, _),
    Result == ends(period_end(date(2028, 2, 29), 24, 0)).
test(final_report_same_day_number) :-
    sample_profile(holidays_only, Profile),
    final_report_period_end(Profile, date(2025, 3, 15), Result, _),
    Result == ends(period_end(date(2025, 4, 15), 24, 0)).
test(final_report_sunday_end_moves_to_monday_noon) :-
    sample_profile(holidays_only, Profile),
    final_report_period_end(Profile, date(2025, 5, 1), Result, _),
    Result == ends(period_end(date(2025, 6, 2), 12, 0)).
test(final_report_never_reads_the_fact_keys) :-
    sample_profile(excluded_with_holidays, Profile),
    final_report_period_end(Profile, date(2025, 5, 1), Result, _),
    Result == ends(period_end(date(2025, 6, 2), 12, 0)).
test(final_report_december_rolls_into_january) :-
    sample_profile(holidays_only, Profile),
    final_report_period_end(Profile, date(2025, 12, 31), Result, _),
    Result == ends(period_end(date(2026, 2, 2), 12, 0)).
test(final_report_without_holidays_is_indeterminate) :-
    final_report_period_end([], date(2025, 3, 15), Result, Citations),
    Result == indeterminate([bank_holidays]),
    Citations == [].
test(final_report_on_the_end_instant_is_met) :-
    sample_profile(holidays_only, Profile),
    final_report_deadline_met(Profile, date(2025, 5, 1), date(2025, 6, 2), 0, 0, Result, _),
    Result == met.
test(final_report_after_monday_noon_is_not_met) :-
    sample_profile(holidays_only, Profile),
    final_report_deadline_met(Profile, date(2025, 5, 1), date(2025, 6, 2), 13, 0, Result, _),
    Result == not_met.
test(final_report_by_monday_noon_needs_no_holidays) :-
    final_report_deadline_met([], date(2025, 5, 1), date(2025, 6, 2), 11, 0, Result, _),
    Result == met.
test(final_report_after_monday_noon_without_holidays_names_them) :-
    final_report_deadline_met([], date(2025, 5, 1), date(2025, 6, 2), 13, 0, Result, _),
    Result == indeterminate([bank_holidays]).
test(an_hour_of_twenty_four_is_an_input_problem) :-
    initial_notification_period_end([], date(2025, 3, 3), 24, 0, date(2025, 3, 3), 10, 0, Result, Citations),
    Result == input_problems([wrong_type(awareness_hour)]),
    Citations == [].
test(a_non_integer_hour_is_an_input_problem) :-
    initial_notification_period_end([], date(2025, 3, 3), 10, 0, date(2025, 3, 3), true, 0, Result, _),
    Result == input_problems([wrong_type(classification_hour)]).
test(profile_problems_come_before_argument_problems) :-
    initial_notification_period_end([foo], date(2025, 2, 29), 10, 0, date(2025, 3, 3), 10, 0, Result, _),
    Result == input_problems([wrong_type(profile), wrong_type(awareness_date)]).
test(an_unknown_key_and_a_bad_date) :-
    findall(Result, final_report_period_end([attribute(colour, red)], date(2025, 2, 29), Result, _), Answers),
    Answers == [input_problems([unknown_key(colour), wrong_type(latest_intermediate_report_date)])].
test(an_unbound_minute_is_an_input_problem) :-
    final_report_deadline_met([], date(2025, 1, 31), date(2025, 2, 1), 10, _, Result, _),
    Result == input_problems([wrong_type(final_report_minute)]).
test(a_minute_of_sixty_is_an_input_problem) :-
    intermediate_report_period_end([], date(2025, 3, 3), 10, 60, Result, _),
    Result == input_problems([wrong_type(initial_notification_minute)]).
test(facade_gives_the_final_report_end) :-
    sample_profile(holidays_only, Profile),
    decide_dora_incident_report_deadlines(final_report_period_end(Profile, date(2025, 3, 15)), dora_incident_report_deadlines_verdict(Result, _)),
    Result == ends(period_end(date(2025, 4, 15), 24, 0)).
test(status_projects_the_functor) :-
    sample_profile(holidays_only, Profile),
    dora_incident_report_deadlines_status(final_report_period_end(Profile, date(2025, 3, 15)), Status),
    Status == ends.
test(checklist_has_one_row) :-
    dora_incident_report_deadlines_checklist(final_report_period_end([], date(2025, 3, 15)), Items),
    Items == [item(final_report_period_end, indeterminate([bank_holidays]), [])].
test(a_final_request_is_resolvable) :-
    sample_profile(holidays_only, Profile),
    dora_incident_report_deadlines_decision_resolvable(final_report_period_end(Profile, date(2025, 3, 15))).

test(the_seventh_of_march_2025_is_not_a_weekend_day_positive_pair, fail) :-
    days_from_civil(2025, 3, 7, DayOrdinal),
    weekend_t(DayOrdinal, true).
test(initial_notification_excluded_entity_gets_no_relief, fail) :-
    sample_profile(excluded_entity, Profile),
    initial_notification_period_end(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 30, ends(period_end(date(2025, 3, 10), 12, 0)), _).
test(initial_notification_one_minute_late_is_not_met_pair, fail) :-
    sample_profile(no_exclusion, Profile),
    initial_notification_deadline_met(Profile, date(2025, 3, 3), 10, 0, date(2025, 3, 3), 10, 0, date(2025, 3, 3), 14, 1, met, _).
test(intermediate_report_after_friday_noon_is_not_met_pair, fail) :-
    sample_profile(new_year_holiday, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 29), 23, 0, date(2026, 1, 2), 12, 1, met, _).
test(final_report_after_monday_noon_without_holidays_is_not_met, fail) :-
    final_report_deadline_met([], date(2025, 5, 1), date(2025, 6, 2), 13, 0, not_met, _).
test(an_indeterminate_request_is_not_resolvable, fail) :-
    dora_incident_report_deadlines_decision_resolvable(final_report_period_end([], date(2025, 3, 15))).
