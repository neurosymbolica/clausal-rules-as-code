% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_deadlines_nis2_incident_report_deadlines, [decide_nis2_incident_report_deadlines/2, nis2_incident_report_deadlines_status/2, nis2_incident_report_deadlines_checklist/2, nis2_incident_report_deadlines_decision_resolvable/1, nis2_incident_report_deadlines_status_values/1, report_period_end/6, report_deadline_met/8]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__eu_nis2_incident_report_deadlines_kernel, [nis2_incident_report_deadlines_query_problems/5, nis2_incident_report_deadlines_query_problems/7, nis2_incident_report_deadlines_month_length/3, nis2_incident_report_deadlines_day_number/2, nis2_incident_report_deadlines_date_of_day_number/2, nis2_incident_report_deadlines_weekday/2]).
:- use_module(m__eu_nis2_incident_report_deadlines_citations, [implements/1]).

nis2_incident_report_deadlines_status_values([ends, met, not_met, indeterminate, input_problems]).

hour_limit(early_warning_limit, Hours, cite(eu_dir_2022_2555_art_23_4_a)) :-
    implements(eu_dir_2022_2555_art_23_4_a),
    Hours #= 24.
hour_limit(incident_notification_limit, Hours, cite(eu_dir_2022_2555_art_23_4_b)) :-
    implements(eu_dir_2022_2555_art_23_4_b),
    Hours #= 72.
hour_limit(trust_service_notification_limit, Hours, cite(eu_dir_2022_2555_art_23_4)) :-
    implements(eu_dir_2022_2555_art_23_4),
    Hours #= 24.

month_step(final_report, [cite(eu_dir_2022_2555_art_23_4_d), cite(eu_reg_1971_1182_art_2_1), cite(eu_reg_1971_1182_art_2_2), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_1971_1182_art_3_3), cite(eu_reg_1971_1182_art_3_4), cite(eu_reg_1971_1182_art_3_5)]) :-
    implements(eu_dir_2022_2555_art_23_4_d).
month_step(progress_report, [cite(eu_dir_2022_2555_art_23_4_d), cite(eu_dir_2022_2555_art_23_4_e), cite(eu_reg_1971_1182_art_2_1), cite(eu_reg_1971_1182_art_2_2), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_1971_1182_art_3_3), cite(eu_reg_1971_1182_art_3_4), cite(eu_reg_1971_1182_art_3_5)]) :-
    implements(eu_dir_2022_2555_art_23_4_e).
month_step(final_report_after_handling, [cite(eu_dir_2022_2555_art_23_4_e), cite(eu_reg_1971_1182_art_2_1), cite(eu_reg_1971_1182_art_2_2), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_1971_1182_art_3_3), cite(eu_reg_1971_1182_art_3_4), cite(eu_reg_1971_1182_art_3_5)]) :-
    implements(eu_dir_2022_2555_art_23_4_e).

trust_service_state(Profile, absent) :-
    profile_lacks(Profile, trust_service_provider_incident_affects_trust_services).
trust_service_state(Profile, Value) :-
    profile_get(Profile, trust_service_provider_incident_affects_trust_services, Value).

holidays_state(Profile, absent) :-
    profile_lacks(Profile, public_holidays).
holidays_state(Profile, listed(Holidays)) :-
    profile_get(Profile, public_holidays, Holidays).

hour_end(AnchorDate, AnchorHour, Hours, period_end(EndDate, EndHour)) :-
    implements(eu_dir_2022_2555_art_23_4_a),
    TotalHours is AnchorHour + Hours,
    DayOffset is TotalHours // 24,
    EndHour is TotalHours mod 24,
    nis2_incident_report_deadlines_day_number(AnchorDate, AnchorNumber),
    EndNumber is AnchorNumber + DayOffset,
    nis2_incident_report_deadlines_date_of_day_number(EndNumber, EndDate).

early_warning_end(AnchorDate, AnchorHour, End) :-
    hour_limit(early_warning_limit, Hours, _),
    hour_end(AnchorDate, AnchorHour, Hours, End).

within_t(ActionDate, ActionHour, period_end(EndDate, EndHour), Truth) :-
    implements(eu_dir_2022_2555_art_23_4_a),
    instant_count(ActionDate, ActionHour, ActionStart),
    ActionFinish is ActionStart + 1,
    instant_count(EndDate, EndHour, EndCount),
    not_later_t(ActionFinish, EndCount, Truth).

instant_count(Date, Hour, Count) :-
    nis2_incident_report_deadlines_day_number(Date, DayNumber),
    Count is DayNumber * 24 + Hour.

not_later_t(Earlier, Later, true) :-
    Earlier =< Later.
not_later_t(Earlier, Later, false) :-
    Earlier > Later.

next_date(Date, NextDate) :-
    nis2_incident_report_deadlines_day_number(Date, DayNumber),
    NextNumber is DayNumber + 1,
    nis2_incident_report_deadlines_date_of_day_number(NextNumber, NextDate).

nominal_last_day(date(Year, Month, Day), date(NextYear, NextMonth, NominalDay)) :-
    implements(eu_reg_1971_1182_art_3_2_c),
    following_month(Year, Month, NextYear, NextMonth),
    nis2_incident_report_deadlines_month_length(NextYear, NextMonth, Length),
    day_in_month(Day, Length, NominalDay).

following_month(Year, Month, Year, NextMonth) :-
    Month < 12,
    NextMonth is Month + 1.
following_month(Year, 12, NextYear, 1) :-
    NextYear is Year + 1.

day_in_month(Day, Length, Day) :-
    Day =< Length.
day_in_month(Day, Length, Length) :-
    Day > Length.

listed_public_holiday_t(Date, Holidays, Listed) :-
    implements(eu_reg_1971_1182_art_2_1),
    memberd_t(Date, Holidays, Listed).

working_day_t(Date, Holidays, Truth) :-
    implements(eu_reg_1971_1182_art_2_2),
    weekday_kind(Date, Kind),
    working_kind_t(Kind, Date, Holidays, Truth).

weekday_kind(Date, weekend) :-
    nis2_incident_report_deadlines_weekday(Date, Weekday),
    Weekday >= 5.
weekday_kind(Date, weekday) :-
    nis2_incident_report_deadlines_weekday(Date, Weekday),
    Weekday < 5.

working_kind_t(weekend, _, _, false).
working_kind_t(weekday, Date, Holidays, Truth) :-
    listed_public_holiday_t(Date, Holidays, Listed),
    truth_not(Listed, Truth).

truth_not(true, false).
truth_not(false, true).

truth_count(true, 1).
truth_count(false, 0).

moved_last_day(Date, Holidays, MovedDay) :-
    implements(eu_reg_1971_1182_art_3_4),
    working_day_t(Date, Holidays, Truth),
    moved_from(Truth, Date, Holidays, MovedDay).

moved_from(true, Date, _, Date).
moved_from(false, Date, Holidays, MovedDay) :-
    next_date(Date, NextDate),
    moved_last_day(NextDate, Holidays, MovedDay).

first_counted_day(AnchorDate, FirstDay) :-
    implements(eu_reg_1971_1182_art_3_1),
    next_date(AnchorDate, FirstDay).

working_days_count(FirstNumber, LastNumber, _, 0) :-
    FirstNumber > LastNumber.
working_days_count(FirstNumber, LastNumber, Holidays, Count) :-
    FirstNumber =< LastNumber,
    nis2_incident_report_deadlines_date_of_day_number(FirstNumber, Date),
    working_day_t(Date, Holidays, Truth),
    truth_count(Truth, DayCount),
    NextNumber is FirstNumber + 1,
    working_days_count(NextNumber, LastNumber, Holidays, LaterCount),
    Count is DayCount + LaterCount.

working_day_minimum(Count, CandidateDay, _, _, CandidateDay) :-
    implements(eu_reg_1971_1182_art_3_5),
    Required #= 2,
    Count >= Required.
working_day_minimum(Count, _, FirstDay, Holidays, LastDay) :-
    implements(eu_reg_1971_1182_art_3_5),
    Required #= 2,
    Count < Required,
    counted_working_day(FirstDay, Holidays, Required, LastDay).

counted_working_day(Date, Holidays, Remaining, Found) :-
    working_day_t(Date, Holidays, Truth),
    counted_working_step(Truth, Date, Holidays, Remaining, Found).

counted_working_step(true, Date, _, 1, Date).
counted_working_step(true, Date, Holidays, Remaining, Found) :-
    Remaining > 1,
    LaterRemaining is Remaining - 1,
    next_date(Date, NextDate),
    counted_working_day(NextDate, Holidays, LaterRemaining, Found).
counted_working_step(false, Date, Holidays, Remaining, Found) :-
    next_date(Date, NextDate),
    counted_working_day(NextDate, Holidays, Remaining, Found).

last_day(AnchorDate, Holidays, LastDay) :-
    implements(eu_reg_1971_1182_art_3_3),
    nominal_last_day(AnchorDate, NominalDay),
    moved_last_day(NominalDay, Holidays, MovedDay),
    first_counted_day(AnchorDate, FirstDay),
    nis2_incident_report_deadlines_day_number(FirstDay, FirstNumber),
    nis2_incident_report_deadlines_day_number(MovedDay, MovedNumber),
    working_days_count(FirstNumber, MovedNumber, Holidays, Count),
    working_day_minimum(Count, MovedDay, FirstDay, Holidays, LastDay).

earliest_last_day(AnchorDate, EarliestDay) :-
    implements(eu_reg_1971_1182_art_3_4),
    nominal_last_day(AnchorDate, NominalDay),
    moved_last_day(NominalDay, [], EarliestDay).

decide_nis2_incident_report_deadlines(period_end_case(Profile, Step, AnchorDate, AnchorHour), nis2_incident_report_deadlines_verdict(input_problems([Problem|Problems]), [])) :-
    nis2_incident_report_deadlines_query_problems(Profile, Step, AnchorDate, AnchorHour, [Problem|Problems]).
decide_nis2_incident_report_deadlines(period_end_case(Profile, Step, AnchorDate, AnchorHour), Verdict) :-
    nis2_incident_report_deadlines_query_problems(Profile, Step, AnchorDate, AnchorHour, []),
    period_end_route(Step, Profile, AnchorDate, AnchorHour, Verdict).
decide_nis2_incident_report_deadlines(deadline_case(Profile, Step, AnchorDate, AnchorHour, ActionDate, ActionHour), nis2_incident_report_deadlines_verdict(input_problems([Problem|Problems]), [])) :-
    nis2_incident_report_deadlines_query_problems(Profile, Step, AnchorDate, AnchorHour, ActionDate, ActionHour, [Problem|Problems]).
decide_nis2_incident_report_deadlines(deadline_case(Profile, Step, AnchorDate, AnchorHour, ActionDate, ActionHour), Verdict) :-
    nis2_incident_report_deadlines_query_problems(Profile, Step, AnchorDate, AnchorHour, ActionDate, ActionHour, []),
    deadline_route(Step, Profile, AnchorDate, AnchorHour, ActionDate, ActionHour, Verdict).

period_end_route(early_warning, _, AnchorDate, AnchorHour, nis2_incident_report_deadlines_verdict(ends(End), [cite(eu_dir_2022_2555_art_23_4_a)])) :-
    implements(eu_dir_2022_2555_art_23_4_a),
    early_warning_end(AnchorDate, AnchorHour, End).
period_end_route(incident_notification, Profile, AnchorDate, AnchorHour, Verdict) :-
    trust_service_state(Profile, State),
    notification_period_end(State, AnchorDate, AnchorHour, Verdict).
period_end_route(Step, Profile, AnchorDate, _, Verdict) :-
    month_step(Step, Citations),
    holidays_state(Profile, HolidaysState),
    month_period_end(HolidaysState, AnchorDate, Citations, Verdict).

notification_period_end(absent, _, _, nis2_incident_report_deadlines_verdict(indeterminate([trust_service_provider_incident_affects_trust_services]), [])).
notification_period_end(true, AnchorDate, AnchorHour, nis2_incident_report_deadlines_verdict(ends(End), [cite(eu_dir_2022_2555_art_23_4)])) :-
    implements(eu_dir_2022_2555_art_23_4),
    hour_limit(trust_service_notification_limit, Hours, _),
    hour_end(AnchorDate, AnchorHour, Hours, End).
notification_period_end(false, AnchorDate, AnchorHour, nis2_incident_report_deadlines_verdict(ends(End), [cite(eu_dir_2022_2555_art_23_4_b)])) :-
    implements(eu_dir_2022_2555_art_23_4_b),
    hour_limit(incident_notification_limit, Hours, _),
    hour_end(AnchorDate, AnchorHour, Hours, End).

month_period_end(absent, _, _, nis2_incident_report_deadlines_verdict(indeterminate([public_holidays]), [])).
month_period_end(listed(Holidays), AnchorDate, Citations, nis2_incident_report_deadlines_verdict(ends(period_end(LastDay, 24)), Citations)) :-
    implements(eu_reg_1971_1182_art_3_2),
    last_day(AnchorDate, Holidays, LastDay).

deadline_route(early_warning, _, AnchorDate, AnchorHour, ActionDate, ActionHour, nis2_incident_report_deadlines_verdict(met, [cite(eu_dir_2022_2555_art_23_4_a)])) :-
    implements(eu_dir_2022_2555_art_23_4_a),
    early_warning_end(AnchorDate, AnchorHour, End),
    within_t(ActionDate, ActionHour, End, true).
deadline_route(early_warning, _, AnchorDate, AnchorHour, ActionDate, ActionHour, nis2_incident_report_deadlines_verdict(not_met, [cite(eu_dir_2022_2555_art_23_4_a)])) :-
    implements(eu_dir_2022_2555_art_23_4_a),
    early_warning_end(AnchorDate, AnchorHour, End),
    within_t(ActionDate, ActionHour, End, false).
deadline_route(incident_notification, Profile, AnchorDate, AnchorHour, ActionDate, ActionHour, Verdict) :-
    implements(eu_dir_2022_2555_art_23_4_b),
    hour_limit(trust_service_notification_limit, ShortHours, _),
    hour_limit(incident_notification_limit, LongHours, _),
    hour_end(AnchorDate, AnchorHour, ShortHours, ShortEnd),
    hour_end(AnchorDate, AnchorHour, LongHours, LongEnd),
    within_t(ActionDate, ActionHour, ShortEnd, WithinShort),
    within_t(ActionDate, ActionHour, LongEnd, WithinLong),
    notification_deadline(WithinShort, WithinLong, Profile, Verdict).
deadline_route(Step, Profile, AnchorDate, _, ActionDate, ActionHour, Verdict) :-
    month_step(Step, Citations),
    earliest_last_day(AnchorDate, EarliestDay),
    within_t(ActionDate, ActionHour, period_end(EarliestDay, 24), WithinEarliest),
    month_deadline(WithinEarliest, Profile, AnchorDate, ActionDate, ActionHour, Citations, Verdict).

notification_deadline(true, _, _, nis2_incident_report_deadlines_verdict(met, [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_b)])).
notification_deadline(false, false, _, nis2_incident_report_deadlines_verdict(not_met, [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_b)])).
notification_deadline(false, true, Profile, Verdict) :-
    trust_service_state(Profile, State),
    notification_between_limits(State, Verdict).

notification_between_limits(absent, nis2_incident_report_deadlines_verdict(indeterminate([trust_service_provider_incident_affects_trust_services]), [])).
notification_between_limits(true, nis2_incident_report_deadlines_verdict(not_met, [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_b)])) :-
    implements(eu_dir_2022_2555_art_23_4).
notification_between_limits(false, nis2_incident_report_deadlines_verdict(met, [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_b)])) :-
    implements(eu_dir_2022_2555_art_23_4_b).

month_deadline(true, _, _, _, _, Citations, nis2_incident_report_deadlines_verdict(met, Citations)) :-
    implements(eu_reg_1971_1182_art_3_4).
month_deadline(false, Profile, AnchorDate, ActionDate, ActionHour, Citations, Verdict) :-
    holidays_state(Profile, HolidaysState),
    month_late_deadline(HolidaysState, AnchorDate, ActionDate, ActionHour, Citations, Verdict).

month_late_deadline(absent, _, _, _, _, nis2_incident_report_deadlines_verdict(indeterminate([public_holidays]), [])).
month_late_deadline(listed(Holidays), AnchorDate, ActionDate, ActionHour, Citations, Verdict) :-
    implements(eu_reg_1971_1182_art_3_2),
    last_day(AnchorDate, Holidays, LastDay),
    within_t(ActionDate, ActionHour, period_end(LastDay, 24), Within),
    month_answer(Within, Citations, Verdict).

month_answer(true, Citations, nis2_incident_report_deadlines_verdict(met, Citations)).
month_answer(false, Citations, nis2_incident_report_deadlines_verdict(not_met, Citations)).

report_period_end(Profile, Step, AnchorDate, AnchorHour, Result, Citations) :-
    decide_nis2_incident_report_deadlines(period_end_case(Profile, Step, AnchorDate, AnchorHour), nis2_incident_report_deadlines_verdict(Result, Citations)).

report_deadline_met(Profile, Step, AnchorDate, AnchorHour, ActionDate, ActionHour, Result, Citations) :-
    decide_nis2_incident_report_deadlines(deadline_case(Profile, Step, AnchorDate, AnchorHour, ActionDate, ActionHour), nis2_incident_report_deadlines_verdict(Result, Citations)).

nis2_incident_report_deadlines_status(Case, Status) :-
    decide_nis2_incident_report_deadlines(Case, nis2_incident_report_deadlines_verdict(Status, _Citations)).

nis2_incident_report_deadlines_checklist(Case, [item(report_step, Status, Citations)]) :-
    decide_nis2_incident_report_deadlines(Case, nis2_incident_report_deadlines_verdict(Status, Citations)).

nis2_incident_report_deadlines_decision_resolvable(Case) :-
    decide_nis2_incident_report_deadlines(Case, _Verdict).

test(early_warning_ends_24_hours_later) :-
    findall(Result - Citations, report_period_end([], early_warning, date(2025, 3, 14), 10, Result, Citations), Answers),
    Answers == [ends(period_end(date(2025, 3, 15), 10)) - [cite(eu_dir_2022_2555_art_23_4_a)]].
test(incident_notification_ends_72_hours_later_past_year_9999) :-
    report_period_end([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(9999, 12, 31), 23, ends(period_end(date(10000, 1, 3), 23)), [cite(eu_dir_2022_2555_art_23_4_b)]).
test(trust_service_notification_ends_24_hours_later) :-
    report_period_end([attribute(trust_service_provider_incident_affects_trust_services, true)], incident_notification, date(2025, 3, 14), 10, ends(period_end(date(2025, 3, 15), 10)), [cite(eu_dir_2022_2555_art_23_4)]).
test(incident_notification_asks_for_the_trust_service_key) :-
    report_period_end([], incident_notification, date(2025, 3, 14), 10, indeterminate([trust_service_provider_incident_affects_trust_services]), []).
test(final_report_ends_on_the_same_day_next_month) :-
    findall(Result, report_period_end([attribute(public_holidays, [])], final_report, date(2025, 3, 14), 10, Result, _), Results),
    Results == [ends(period_end(date(2025, 4, 14), 24))].
test(final_report_from_31_january_ends_28_february) :-
    report_period_end([attribute(public_holidays, [])], final_report, date(2025, 1, 31), 0, ends(period_end(date(2025, 2, 28), 24)), _).
test(a_saturday_last_day_moves_to_monday) :-
    report_period_end([attribute(public_holidays, [])], progress_report, date(2025, 3, 12), 0, ends(period_end(date(2025, 4, 14), 24)), _).
test(a_holiday_monday_moves_to_tuesday) :-
    report_period_end([attribute(public_holidays, [date(2025, 4, 14)])], final_report_after_handling, date(2025, 3, 12), 0, ends(period_end(date(2025, 4, 15), 24)), [cite(eu_dir_2022_2555_art_23_4_e)|_]).
test(a_month_end_past_year_9999) :-
    report_period_end([attribute(public_holidays, [])], final_report, date(9999, 12, 15), 0, ends(period_end(date(10000, 1, 17), 24)), _).
test(a_month_step_asks_for_the_holidays) :-
    report_period_end([], final_report, date(2025, 3, 14), 10, indeterminate([public_holidays]), []).
test(the_second_working_day_from_a_saturday) :-
    counted_working_day(date(2025, 4, 12), [], 2, date(2025, 4, 15)).
test(an_unknown_step_is_an_input_problem) :-
    report_period_end([], annual_report, date(2025, 3, 14), 10, input_problems([wrong_type(step)]), []).
test(an_early_warning_at_the_last_hour_is_met) :-
    report_deadline_met([], early_warning, date(2025, 3, 14), 10, date(2025, 3, 15), 9, met, [cite(eu_dir_2022_2555_art_23_4_a)]).
test(an_early_warning_an_hour_late_is_not_met) :-
    report_deadline_met([], early_warning, date(2025, 3, 14), 10, date(2025, 3, 15), 10, not_met, _).
test(a_notification_within_24_hours_is_met_without_the_key) :-
    findall(Result, report_deadline_met([], incident_notification, date(2025, 3, 14), 10, date(2025, 3, 15), 9, Result, _), Results),
    Results == [met].
test(a_notification_between_the_limits_asks_for_the_key) :-
    report_deadline_met([], incident_notification, date(2025, 3, 14), 10, date(2025, 3, 15), 10, indeterminate([trust_service_provider_incident_affects_trust_services]), []).
test(a_trust_service_notification_between_the_limits_is_not_met) :-
    report_deadline_met([attribute(trust_service_provider_incident_affects_trust_services, true)], incident_notification, date(2025, 3, 14), 10, date(2025, 3, 15), 10, not_met, _).
test(an_ordinary_notification_between_the_limits_is_met) :-
    report_deadline_met([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(2025, 3, 14), 10, date(2025, 3, 15), 10, met, _).
test(a_notification_after_72_hours_is_not_met_without_the_key) :-
    report_deadline_met([], incident_notification, date(2025, 3, 14), 10, date(2025, 3, 17), 10, not_met, _).
test(a_final_report_by_the_earliest_last_day_is_met_without_holidays) :-
    report_deadline_met([], final_report, date(2025, 3, 12), 0, date(2025, 4, 14), 23, met, _).
test(a_later_final_report_asks_for_the_holidays) :-
    report_deadline_met([], final_report, date(2025, 3, 12), 0, date(2025, 4, 15), 0, indeterminate([public_holidays]), []).
test(a_final_report_on_the_moved_last_day_is_met) :-
    report_deadline_met([attribute(public_holidays, [date(2025, 4, 14)])], final_report, date(2025, 3, 12), 0, date(2025, 4, 15), 23, met, _).
test(a_final_report_after_the_moved_last_day_is_not_met) :-
    findall(Result, report_deadline_met([attribute(public_holidays, [date(2025, 4, 14)])], final_report, date(2025, 3, 12), 0, date(2025, 4, 16), 0, Result, _), Results),
    Results == [not_met].
test(a_late_final_report_is_not_met_positive_pair) :-
    report_deadline_met([attribute(public_holidays, [])], final_report, date(2025, 3, 12), 0, date(2025, 4, 15), 0, not_met, _).
test(a_bad_action_hour_is_an_input_problem) :-
    report_deadline_met([], early_warning, date(2025, 3, 14), 10, date(2025, 3, 15), 24, input_problems([wrong_type(action_hour)]), []).

test(a_late_final_report_is_not_met, fail) :-
    report_deadline_met([attribute(public_holidays, [])], final_report, date(2025, 3, 12), 0, date(2025, 4, 15), 0, met, _).
