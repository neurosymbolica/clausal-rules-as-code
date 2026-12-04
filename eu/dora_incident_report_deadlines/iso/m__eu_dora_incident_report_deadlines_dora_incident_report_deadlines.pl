% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [decide_dora_incident_report_deadlines/2, dora_incident_report_deadlines_status/2, dora_incident_report_deadlines_checklist/2, dora_incident_report_deadlines_decision_resolvable/1, dora_incident_report_deadlines_status_values/1, initial_notification_period_end/9, initial_notification_deadline_met/12, intermediate_report_period_end/6, intermediate_report_deadline_met/9, final_report_period_end/4, final_report_deadline_met/7, notification_period_end_other_reading/10, notification_period_end_other_reading/7, initial_notification_delay_notice_period_end/9, initial_notification_delay_notice_deadline_met/12, intermediate_report_delay_notice_period_end/6, intermediate_report_delay_notice_deadline_met/9, final_report_delay_notice_period_end/4, final_report_delay_notice_deadline_met/7, delay_notice_duty_content/3, met/0, not_met/0, start_of_hour/0, inform_competent_authority_of_inability/0, explain_reasons_for_delay/0, ends/1, drafters_reading/1, duties/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__eu_dora_incident_report_deadlines_citations, [implements/1]).
:- use_module(m__eu_dora_incident_report_deadlines_kernel, [dora_incident_report_deadlines_input_problems/2, argument_problems/2, month_length/3, weekend_day_t/2, non_working_day_t/3, next_working_day/3, first_weekday_after/2, add_hours_to_moment/5, moment_not_later_than/4, moment_later_than/4, earlier_end/3]).

met.

not_met.

start_of_hour.

inform_competent_authority_of_inability.

explain_reasons_for_delay.

ends(period_end(_EndDate, _EndHour, _EndMinute)).

drafters_reading(start_of_hour).

duties([inform_competent_authority_of_inability, explain_reasons_for_delay]).

report_hour_limit(initial_notification_from_classification, 4, cite(eu_reg_2025_301_art_5_1_a)).
report_hour_limit(initial_notification_from_awareness, 24, cite(eu_reg_2025_301_art_5_1_a)).
report_hour_limit(initial_notification_after_late_classification, 4, cite(eu_reg_2025_301_art_5_2)).
report_hour_limit(intermediate_report_from_initial_notification, 72, cite(eu_reg_2025_301_art_5_1_b)).

final_report_period_months(1, cite(eu_reg_2025_301_art_5_1_c)).

period_day_expiry(24, 0, cite(eu_reg_1971_1182_art_3_2_c)).

weekend_relief_deadline_time(12, 0, cite(eu_reg_2025_301_art_5_4)).

delay_notice_duty(1, inform_competent_authority_of_inability, cite(eu_reg_2025_301_art_5_3)).
delay_notice_duty(2, explain_reasons_for_delay, cite(eu_reg_2025_301_art_5_3)).

report_citations(initial_notification, [cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4)]).
report_citations(intermediate_report, [cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4)]).
report_citations(final_report, [cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_4)]).

delay_notice_citations(initial_notification, [cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4), cite(eu_reg_2025_301_art_5_3)]).
delay_notice_citations(intermediate_report, [cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4), cite(eu_reg_2025_301_art_5_3)]).
delay_notice_citations(final_report, [cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_4), cite(eu_reg_2025_301_art_5_3)]).

dora_incident_report_deadlines_status_values([met, not_met, ends, duties, indeterminate, input_problems]).

initial_notification_period_end(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, Result, Citations) :-
    implements(eu_reg_2022_2554_art_19_4_a),
    report_citations(initial_notification, ReportCitations),
    report_period_end(initial_notification(AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute), Profile, ReportCitations, Result, Citations).

initial_notification_deadline_met(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, SubmissionDate, SubmissionHour, SubmissionMinute, Result, Citations) :-
    implements(eu_reg_2022_2554_art_19_4_a),
    report_citations(initial_notification, ReportCitations),
    report_deadline_met(initial_notification(AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute), submission(initial_notification_date, initial_notification_hour, initial_notification_minute, SubmissionDate, SubmissionHour, SubmissionMinute), Profile, ReportCitations, Result, Citations).

intermediate_report_period_end(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, Result, Citations) :-
    implements(eu_reg_2022_2554_art_19_4_b),
    report_citations(intermediate_report, ReportCitations),
    report_period_end(intermediate_report(InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute), Profile, ReportCitations, Result, Citations).

intermediate_report_deadline_met(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, SubmissionDate, SubmissionHour, SubmissionMinute, Result, Citations) :-
    implements(eu_reg_2022_2554_art_19_4_b),
    report_citations(intermediate_report, ReportCitations),
    report_deadline_met(intermediate_report(InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute), submission(intermediate_report_date, intermediate_report_hour, intermediate_report_minute, SubmissionDate, SubmissionHour, SubmissionMinute), Profile, ReportCitations, Result, Citations).

final_report_period_end(Profile, LatestIntermediateReportDate, Result, Citations) :-
    implements(eu_reg_2022_2554_art_19_4_c),
    report_citations(final_report, ReportCitations),
    report_period_end(final_report(LatestIntermediateReportDate), Profile, ReportCitations, Result, Citations).

final_report_deadline_met(Profile, LatestIntermediateReportDate, SubmissionDate, SubmissionHour, SubmissionMinute, Result, Citations) :-
    implements(eu_reg_2022_2554_art_19_4_c),
    report_citations(final_report, ReportCitations),
    report_deadline_met(final_report(LatestIntermediateReportDate), submission(final_report_date, final_report_hour, final_report_minute, SubmissionDate, SubmissionHour, SubmissionMinute), Profile, ReportCitations, Result, Citations).

notification_period_end_other_reading(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, drafters_reading(start_of_hour), Result, Citations) :-
    implements(eu_reg_2025_301_art_5_1_a),
    report_citations(initial_notification, ReportCitations),
    other_reading_period_end(initial_notification(AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute), Profile, ReportCitations, Result, Citations).

notification_period_end_other_reading(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, drafters_reading(start_of_hour), Result, Citations) :-
    implements(eu_reg_2025_301_art_5_1_b),
    report_citations(intermediate_report, ReportCitations),
    other_reading_period_end(intermediate_report(InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute), Profile, ReportCitations, Result, Citations).

initial_notification_delay_notice_period_end(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, Result, Citations) :-
    implements(eu_reg_2025_301_art_5_3),
    delay_notice_citations(initial_notification, NoticeCitations),
    report_period_end(initial_notification(AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute), Profile, NoticeCitations, Result, Citations).

initial_notification_delay_notice_deadline_met(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, NoticeDate, NoticeHour, NoticeMinute, Result, Citations) :-
    implements(eu_reg_2025_301_art_5_3),
    delay_notice_citations(initial_notification, NoticeCitations),
    report_deadline_met(initial_notification(AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute), submission(delay_notice_date, delay_notice_hour, delay_notice_minute, NoticeDate, NoticeHour, NoticeMinute), Profile, NoticeCitations, Result, Citations).

intermediate_report_delay_notice_period_end(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, Result, Citations) :-
    implements(eu_reg_2025_301_art_5_3),
    delay_notice_citations(intermediate_report, NoticeCitations),
    report_period_end(intermediate_report(InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute), Profile, NoticeCitations, Result, Citations).

intermediate_report_delay_notice_deadline_met(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, NoticeDate, NoticeHour, NoticeMinute, Result, Citations) :-
    implements(eu_reg_2025_301_art_5_3),
    delay_notice_citations(intermediate_report, NoticeCitations),
    report_deadline_met(intermediate_report(InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute), submission(delay_notice_date, delay_notice_hour, delay_notice_minute, NoticeDate, NoticeHour, NoticeMinute), Profile, NoticeCitations, Result, Citations).

final_report_delay_notice_period_end(Profile, LatestIntermediateReportDate, Result, Citations) :-
    implements(eu_reg_2025_301_art_5_3),
    delay_notice_citations(final_report, NoticeCitations),
    report_period_end(final_report(LatestIntermediateReportDate), Profile, NoticeCitations, Result, Citations).

final_report_delay_notice_deadline_met(Profile, LatestIntermediateReportDate, NoticeDate, NoticeHour, NoticeMinute, Result, Citations) :-
    implements(eu_reg_2025_301_art_5_3),
    delay_notice_citations(final_report, NoticeCitations),
    report_deadline_met(final_report(LatestIntermediateReportDate), submission(delay_notice_date, delay_notice_hour, delay_notice_minute, NoticeDate, NoticeHour, NoticeMinute), Profile, NoticeCitations, Result, Citations).

delay_notice_duty_content(Profile, Result, Citations) :-
    implements(eu_reg_2025_301_art_5_3),
    query_problems(Profile, [], Problems),
    duty_content_answer(Problems, Result, Citations).

duty_content_answer([Problem|LaterProblems], input_problems([Problem|LaterProblems]), []).
duty_content_answer([], duties(Duties), [cite(eu_reg_2025_301_art_5_3)]) :-
    implements(eu_reg_2025_301_art_5_3),
    findall(Duty, delay_notice_duty(_Position, Duty, _Citation), Duties).

query_problems(Profile, Arguments, Problems) :-
    dora_incident_report_deadlines_input_problems(Profile, ProfileProblems),
    argument_problems(Arguments, ArgumentProblems),
    append(ProfileProblems, ArgumentProblems, Problems).

report_arguments(initial_notification(AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute), [argument(awareness_date, date, AwarenessDate), argument(awareness_hour, hour, AwarenessHour), argument(awareness_minute, minute, AwarenessMinute), argument(classification_date, date, ClassificationDate), argument(classification_hour, hour, ClassificationHour), argument(classification_minute, minute, ClassificationMinute)]).
report_arguments(intermediate_report(InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute), [argument(initial_notification_date, date, InitialNotificationDate), argument(initial_notification_hour, hour, InitialNotificationHour), argument(initial_notification_minute, minute, InitialNotificationMinute)]).
report_arguments(final_report(LatestIntermediateReportDate), [argument(latest_intermediate_report_date, date, LatestIntermediateReportDate)]).

submission_arguments(submission(DateName, HourName, MinuteName, SubmissionDate, SubmissionHour, SubmissionMinute), [argument(DateName, date, SubmissionDate), argument(HourName, hour, SubmissionHour), argument(MinuteName, minute, SubmissionMinute)], moment(SubmissionDate, SubmissionHour, SubmissionMinute)).

report_period_end(Report, Profile, ReportCitations, Result, Citations) :-
    implements(eu_reg_2022_2554_art_19_4),
    report_arguments(Report, Arguments),
    query_problems(Profile, Arguments, Problems),
    period_end_answer(Problems, Report, Profile, ReportCitations, Result, Citations).

period_end_answer([Problem|LaterProblems], _, _, _, input_problems([Problem|LaterProblems]), []).
period_end_answer([], Report, Profile, ReportCitations, Result, Citations) :-
    own_end_before_relief(Report, EndBeforeRelief),
    relief_outcome_for(Report, Profile, EndBeforeRelief, Outcome),
    period_end_result(Outcome, EndBeforeRelief, ReportCitations, Result, Citations).

other_reading_period_end(Report, Profile, ReportCitations, Result, Citations) :-
    implements(eu_reg_2022_2554_art_19_4),
    report_arguments(Report, Arguments),
    query_problems(Profile, Arguments, Problems),
    other_period_end_answer(Problems, Report, Profile, ReportCitations, Result, Citations).

other_period_end_answer([Problem|LaterProblems], _, _, _, input_problems([Problem|LaterProblems]), []).
other_period_end_answer([], Report, Profile, ReportCitations, Result, Citations) :-
    own_end_before_relief(Report, EndBeforeRelief),
    other_end_before_relief(Report, OtherEndBeforeRelief),
    relief_outcome_for(Report, Profile, EndBeforeRelief, Outcome),
    period_end_result(Outcome, OtherEndBeforeRelief, ReportCitations, Result, Citations).

period_end_result(no_relief, EndBeforeRelief, ReportCitations, ends(EndBeforeRelief), ReportCitations).
period_end_result(relief(NextWorkingDay), _, ReportCitations, ends(NoonEnd), ReportCitations) :-
    implements(eu_reg_2025_301_art_5_4),
    noon_end(NextWorkingDay, NoonEnd).
period_end_result(missing(ProfileKey), _, _, indeterminate([ProfileKey]), []).

report_deadline_met(Report, Submission, Profile, ReportCitations, Result, Citations) :-
    implements(eu_reg_2022_2554_art_19_4),
    report_arguments(Report, ReportArguments),
    submission_arguments(Submission, SubmissionArguments, Moment),
    append(ReportArguments, SubmissionArguments, Arguments),
    query_problems(Profile, Arguments, Problems),
    deadline_answer(Problems, Report, Moment, Profile, ReportCitations, Result, Citations).

deadline_answer([Problem|LaterProblems], _, _, _, _, input_problems([Problem|LaterProblems]), []).
deadline_answer([], Report, Moment, Profile, ReportCitations, Result, Citations) :-
    own_end_before_relief(Report, EndBeforeRelief),
    moment_position(Moment, EndBeforeRelief, Position),
    deadline_from_position(Position, Report, Moment, Profile, EndBeforeRelief, Outcome),
    deadline_result(Outcome, ReportCitations, Result, Citations).

deadline_from_position(not_later, _, _, _, _, met) :-
    implements(eu_reg_2025_301_art_5_1).
deadline_from_position(later, Report, Moment, Profile, EndBeforeRelief, Outcome) :-
    implements(eu_reg_2025_301_art_5_4),
    report_fact_key_states(Report, Profile, ExcludedState, DecisionState),
    key_state(Profile, bank_holidays, HolidayState),
    end_day(EndBeforeRelief, LimitDay),
    holiday_standing(HolidayState, LimitDay, Moment, Standing),
    deadline_route(ExcludedState, DecisionState, Standing, LimitDay, Moment, Outcome).

deadline_result(met, ReportCitations, met, ReportCitations).
deadline_result(not_met, ReportCitations, not_met, ReportCitations).
deadline_result(missing(ProfileKey), _, indeterminate([ProfileKey]), []).

own_end_before_relief(initial_notification(AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute), EndBeforeRelief) :-
    implements(eu_reg_2025_301_art_5_1_a),
    report_hour_limit(initial_notification_from_classification, ClassificationHours, _ClassificationCitation),
    report_hour_limit(initial_notification_from_awareness, AwarenessHours, _AwarenessCitation),
    add_hours_to_moment(ClassificationDate, ClassificationHour, ClassificationMinute, ClassificationHours, FourHourEnd),
    add_hours_to_moment(AwarenessDate, AwarenessHour, AwarenessMinute, AwarenessHours, DayLimitEnd),
    moment_position(moment(ClassificationDate, ClassificationHour, ClassificationMinute), DayLimitEnd, Position),
    classification_end_choice(Position, FourHourEnd, DayLimitEnd, EndBeforeRelief).
own_end_before_relief(intermediate_report(InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute), EndBeforeRelief) :-
    implements(eu_reg_2025_301_art_5_1_b),
    report_hour_limit(intermediate_report_from_initial_notification, ReportHours, _ReportCitation),
    add_hours_to_moment(InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, ReportHours, EndBeforeRelief).
own_end_before_relief(final_report(LatestIntermediateReportDate), EndBeforeRelief) :-
    implements(eu_reg_2025_301_art_5_1_c),
    final_end_before_relief(LatestIntermediateReportDate, EndBeforeRelief).

classification_end_choice(later, FourHourEnd, _, FourHourEnd) :-
    implements(eu_reg_2025_301_art_5_2),
    report_hour_limit(initial_notification_after_late_classification, _LateHours, _LateCitation).
classification_end_choice(not_later, FourHourEnd, DayLimitEnd, EndBeforeRelief) :-
    implements(eu_reg_2025_301_art_5_1_a),
    earlier_end(FourHourEnd, DayLimitEnd, EndBeforeRelief).

other_end_before_relief(initial_notification(AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute), OtherEndBeforeRelief) :-
    implements(eu_reg_2025_301_art_5_1_a),
    report_hour_limit(initial_notification_from_classification, ClassificationHours, _ClassificationCitation),
    report_hour_limit(initial_notification_from_awareness, AwarenessHours, _AwarenessCitation),
    add_hours_to_moment(ClassificationDate, ClassificationHour, 0, ClassificationHours, FourHourStartEnd),
    add_hours_to_moment(AwarenessDate, AwarenessHour, 0, AwarenessHours, DayLimitStartEnd),
    add_hours_to_moment(AwarenessDate, AwarenessHour, AwarenessMinute, AwarenessHours, DayLimitEnd),
    moment_position(moment(ClassificationDate, ClassificationHour, ClassificationMinute), DayLimitEnd, Position),
    classification_end_choice(Position, FourHourStartEnd, DayLimitStartEnd, OtherEndBeforeRelief).
other_end_before_relief(intermediate_report(InitialNotificationDate, InitialNotificationHour, _InitialNotificationMinute), OtherEndBeforeRelief) :-
    implements(eu_reg_2025_301_art_5_1_b),
    report_hour_limit(intermediate_report_from_initial_notification, ReportHours, _ReportCitation),
    add_hours_to_moment(InitialNotificationDate, InitialNotificationHour, 0, ReportHours, OtherEndBeforeRelief).

final_end_before_relief(date(StartYear, StartMonth, StartDay), period_end(date(EndYear, EndMonth, EndDay), ExpiryHour, ExpiryMinute)) :-
    implements(eu_reg_1971_1182_art_3_2_c),
    implements(eu_reg_1971_1182_art_3_1),
    implements(eu_reg_1971_1182_art_1),
    implements(eu_reg_1971_1182_art_3_2),
    implements(eu_reg_1971_1182_art_3_4),
    final_report_period_months(PeriodMonths, _PeriodCitation),
    period_day_expiry(ExpiryHour, ExpiryMinute, _ExpiryCitation),
    MonthIndex #= StartYear * 12 + StartMonth - 1 + PeriodMonths,
    EndYear #= MonthIndex // 12,
    EndMonth #= MonthIndex mod 12 + 1,
    month_length(EndYear, EndMonth, MonthDays),
    day_in_last_month(StartDay, MonthDays, EndDay).

day_in_last_month(StartDay, MonthDays, StartDay) :-
    implements(eu_reg_1971_1182_art_3_2_c),
    StartDay #=< MonthDays.
day_in_last_month(StartDay, MonthDays, MonthDays) :-
    implements(eu_reg_1971_1182_art_3_2_c),
    StartDay #> MonthDays.

moment_position(moment(MomentDate, MomentHour, MomentMinute), PeriodEnd, not_later) :-
    implements(eu_reg_2025_301_art_5_1),
    moment_not_later_than(MomentDate, MomentHour, MomentMinute, PeriodEnd).
moment_position(moment(MomentDate, MomentHour, MomentMinute), PeriodEnd, later) :-
    implements(eu_reg_2025_301_art_5_1),
    moment_later_than(MomentDate, MomentHour, MomentMinute, PeriodEnd).

end_day(period_end(LimitDay, _EndHour, _EndMinute), LimitDay).

noon_end(WorkingDay, period_end(WorkingDay, NoonHour, NoonMinute)) :-
    implements(eu_reg_2025_301_art_5_4),
    weekend_relief_deadline_time(NoonHour, NoonMinute, _NoonCitation).

key_state(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).
key_state(Profile, ProfileKey, present(Value)) :-
    profile_get(Profile, ProfileKey, Value).

report_fact_key_states(initial_notification(_, _, _, _, _, _), Profile, ExcludedState, DecisionState) :-
    implements(eu_reg_2025_301_art_5_5),
    implements(eu_reg_2025_301_art_5_6),
    key_state(Profile, entity_excluded_from_weekend_relief, ExcludedState),
    key_state(Profile, competent_authority_decision_notified, DecisionState).
report_fact_key_states(intermediate_report(_, _, _), Profile, ExcludedState, DecisionState) :-
    implements(eu_reg_2025_301_art_5_5),
    implements(eu_reg_2025_301_art_5_6),
    key_state(Profile, entity_excluded_from_weekend_relief, ExcludedState),
    key_state(Profile, competent_authority_decision_notified, DecisionState).
report_fact_key_states(final_report(_), _, not_engaged, not_engaged) :-
    implements(eu_reg_2025_301_art_5_4).

not_true_state(absent).
not_true_state(present(false)).
not_true_state(not_engaged).

relief_open_state(present(false)).
relief_open_state(not_engaged).

relief_outcome_for(Report, Profile, EndBeforeRelief, Outcome) :-
    report_fact_key_states(Report, Profile, ExcludedState, DecisionState),
    key_state(Profile, bank_holidays, HolidayState),
    end_day(EndBeforeRelief, LimitDay),
    day_status(HolidayState, LimitDay, DayStatus),
    relief_route(ExcludedState, DecisionState, DayStatus, Outcome).

day_status(absent, _, unknown).
day_status(present(Holidays), LimitDay, DayStatus) :-
    implements(eu_reg_2025_301_art_5_4),
    non_working_day_t(LimitDay, Holidays, IsNonWorkingDay),
    day_status_from(IsNonWorkingDay, LimitDay, Holidays, DayStatus).

day_status_from(false, _, _, working).
day_status_from(true, LimitDay, Holidays, non_working(NextWorkingDay)) :-
    implements(eu_reg_2025_301_art_5_4),
    next_working_day(LimitDay, Holidays, NextWorkingDay).

unsettled_day(unknown).
unsettled_day(non_working(_NextWorkingDay)).

relief_route(present(true), _, _, no_relief) :-
    implements(eu_reg_2025_301_art_5_5).
relief_route(ExcludedState, present(true), _, no_relief) :-
    implements(eu_reg_2025_301_art_5_6),
    not_true_state(ExcludedState).
relief_route(ExcludedState, DecisionState, working, no_relief) :-
    implements(eu_reg_2025_301_art_5_4),
    not_true_state(ExcludedState),
    not_true_state(DecisionState).
relief_route(absent, DecisionState, DayStatus, missing(entity_excluded_from_weekend_relief)) :-
    implements(eu_reg_2025_301_art_5_5),
    not_true_state(DecisionState),
    unsettled_day(DayStatus).
relief_route(ExcludedState, absent, DayStatus, missing(competent_authority_decision_notified)) :-
    implements(eu_reg_2025_301_art_5_6),
    relief_open_state(ExcludedState),
    unsettled_day(DayStatus).
relief_route(ExcludedState, DecisionState, unknown, missing(bank_holidays)) :-
    implements(eu_reg_2025_301_art_5_4),
    relief_open_state(ExcludedState),
    relief_open_state(DecisionState).
relief_route(ExcludedState, DecisionState, non_working(NextWorkingDay), relief(NextWorkingDay)) :-
    implements(eu_reg_2025_301_art_5_4),
    relief_open_state(ExcludedState),
    relief_open_state(DecisionState).

holiday_standing(absent, _, _, unknown).
holiday_standing(present(Holidays), LimitDay, Moment, Standing) :-
    implements(eu_reg_2025_301_art_5_4),
    day_status(present(Holidays), LimitDay, DayStatus),
    standing_from_day(DayStatus, Moment, Standing).

standing_from_day(working, _, settled_late).
standing_from_day(non_working(NextWorkingDay), Moment, Standing) :-
    implements(eu_reg_2025_301_art_5_4),
    noon_end(NextWorkingDay, NoonEnd),
    moment_position(Moment, NoonEnd, Position),
    standing_from_position(Position, Standing).

standing_from_position(not_later, in_time).
standing_from_position(later, settled_late).

unsettled_standing(unknown).
unsettled_standing(in_time).

deadline_route(present(true), _, _, _, _, not_met) :-
    implements(eu_reg_2025_301_art_5_5).
deadline_route(ExcludedState, present(true), _, _, _, not_met) :-
    implements(eu_reg_2025_301_art_5_6),
    not_true_state(ExcludedState).
deadline_route(ExcludedState, DecisionState, settled_late, _, _, not_met) :-
    implements(eu_reg_2025_301_art_5_4),
    not_true_state(ExcludedState),
    not_true_state(DecisionState).
deadline_route(absent, DecisionState, Standing, _, _, missing(entity_excluded_from_weekend_relief)) :-
    implements(eu_reg_2025_301_art_5_5),
    not_true_state(DecisionState),
    unsettled_standing(Standing).
deadline_route(ExcludedState, absent, Standing, _, _, missing(competent_authority_decision_notified)) :-
    implements(eu_reg_2025_301_art_5_6),
    relief_open_state(ExcludedState),
    unsettled_standing(Standing).
deadline_route(ExcludedState, DecisionState, unknown, LimitDay, Moment, Outcome) :-
    implements(eu_reg_2025_301_art_5_4),
    relief_open_state(ExcludedState),
    relief_open_state(DecisionState),
    weekend_fallback(LimitDay, Moment, Outcome).
deadline_route(ExcludedState, DecisionState, in_time, _, _, met) :-
    implements(eu_reg_2025_301_art_5_4),
    relief_open_state(ExcludedState),
    relief_open_state(DecisionState).

weekend_fallback(LimitDay, Moment, Outcome) :-
    implements(eu_reg_2025_301_art_5_4),
    weekend_day_t(LimitDay, IsWeekendDay),
    weekend_fallback_from(IsWeekendDay, LimitDay, Moment, Outcome).

weekend_fallback_from(false, _, _, missing(bank_holidays)).
weekend_fallback_from(true, LimitDay, Moment, Outcome) :-
    implements(eu_reg_2025_301_art_5_4),
    first_weekday_after(LimitDay, FirstWeekday),
    noon_end(FirstWeekday, NoonEnd),
    moment_position(Moment, NoonEnd, Position),
    fallback_from_position(Position, Outcome).

fallback_from_position(not_later, met).
fallback_from_position(later, missing(bank_holidays)).

decide_dora_incident_report_deadlines(Request, dora_incident_report_deadlines_verdict(Status, Citations)) :-
    request_answer(Request, Status, Citations).

request_answer(initial_notification_period_end(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute), Status, Citations) :-
    initial_notification_period_end(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, Status, Citations).
request_answer(initial_notification_deadline_met(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, SubmissionDate, SubmissionHour, SubmissionMinute), Status, Citations) :-
    initial_notification_deadline_met(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, SubmissionDate, SubmissionHour, SubmissionMinute, Status, Citations).
request_answer(intermediate_report_period_end(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute), Status, Citations) :-
    intermediate_report_period_end(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, Status, Citations).
request_answer(intermediate_report_deadline_met(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, SubmissionDate, SubmissionHour, SubmissionMinute), Status, Citations) :-
    intermediate_report_deadline_met(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, SubmissionDate, SubmissionHour, SubmissionMinute, Status, Citations).
request_answer(final_report_period_end(Profile, LatestIntermediateReportDate), Status, Citations) :-
    final_report_period_end(Profile, LatestIntermediateReportDate, Status, Citations).
request_answer(final_report_deadline_met(Profile, LatestIntermediateReportDate, SubmissionDate, SubmissionHour, SubmissionMinute), Status, Citations) :-
    final_report_deadline_met(Profile, LatestIntermediateReportDate, SubmissionDate, SubmissionHour, SubmissionMinute, Status, Citations).
request_answer(notification_period_end_other_reading(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute), Status, Citations) :-
    notification_period_end_other_reading(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, _Reading, Status, Citations).
request_answer(notification_period_end_other_reading(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute), Status, Citations) :-
    notification_period_end_other_reading(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, _Reading, Status, Citations).
request_answer(initial_notification_delay_notice_period_end(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute), Status, Citations) :-
    initial_notification_delay_notice_period_end(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, Status, Citations).
request_answer(initial_notification_delay_notice_deadline_met(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, NoticeDate, NoticeHour, NoticeMinute), Status, Citations) :-
    initial_notification_delay_notice_deadline_met(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, NoticeDate, NoticeHour, NoticeMinute, Status, Citations).
request_answer(intermediate_report_delay_notice_period_end(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute), Status, Citations) :-
    intermediate_report_delay_notice_period_end(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, Status, Citations).
request_answer(intermediate_report_delay_notice_deadline_met(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, NoticeDate, NoticeHour, NoticeMinute), Status, Citations) :-
    intermediate_report_delay_notice_deadline_met(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, NoticeDate, NoticeHour, NoticeMinute, Status, Citations).
request_answer(final_report_delay_notice_period_end(Profile, LatestIntermediateReportDate), Status, Citations) :-
    final_report_delay_notice_period_end(Profile, LatestIntermediateReportDate, Status, Citations).
request_answer(final_report_delay_notice_deadline_met(Profile, LatestIntermediateReportDate, NoticeDate, NoticeHour, NoticeMinute), Status, Citations) :-
    final_report_delay_notice_deadline_met(Profile, LatestIntermediateReportDate, NoticeDate, NoticeHour, NoticeMinute, Status, Citations).
request_answer(delay_notice_duty_content(Profile), Status, Citations) :-
    delay_notice_duty_content(Profile, Status, Citations).

dora_incident_report_deadlines_status(Request, Status) :-
    decide_dora_incident_report_deadlines(Request, dora_incident_report_deadlines_verdict(Status, _Citations)).

dora_incident_report_deadlines_checklist(Request, [item(QueryName, Status, Citations)]) :-
    decide_dora_incident_report_deadlines(Request, dora_incident_report_deadlines_verdict(Status, Citations)),
    functor(Request, QueryName, _InputCount).

dora_incident_report_deadlines_decision_resolvable(Request) :-
    decide_dora_incident_report_deadlines(Request, dora_incident_report_deadlines_verdict(Status, _Citations)),
    final_status(Status).

final_status(ends(_PeriodEnd)).
final_status(met).
final_status(not_met).
final_status(duties(_DutyList)).

test(intermediate_report_end_to_the_minute) :-
    findall(Result - Citations, intermediate_report_period_end([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], date(2025, 12, 1), 10, 30, Result, Citations), Answers),
    Answers == [ends(period_end(date(2025, 12, 4), 10, 30)) - [cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4)]].
test(intermediate_report_other_reading_from_the_start_of_the_hour) :-
    findall(Reading - Result, notification_period_end_other_reading([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], date(2025, 12, 1), 10, 30, Reading, Result, _Citations), Answers),
    Answers == [drafters_reading(start_of_hour) - ends(period_end(date(2025, 12, 4), 10, 0))].
test(other_reading_just_after_midnight_is_the_day_before) :-
    notification_period_end_other_reading([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], date(2025, 12, 2), 0, 30, drafters_reading(start_of_hour), ends(period_end(date(2025, 12, 4), 24, 0)), _Citations).
test(a_weekday_end_with_an_empty_profile_names_the_exclusion) :-
    intermediate_report_period_end([], date(2025, 12, 1), 10, 30, indeterminate([entity_excluded_from_weekend_relief]), []).
test(a_saturday_end_moves_to_noon_of_monday) :-
    intermediate_report_period_end([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], date(2025, 12, 3), 9, 15, ends(period_end(date(2025, 12, 8), 12, 0)), _Citations).
test(an_excluded_entity_keeps_the_saturday_end) :-
    intermediate_report_period_end([attribute(entity_excluded_from_weekend_relief, true)], date(2025, 12, 3), 9, 15, ends(period_end(date(2025, 12, 6), 9, 15)), _Citations).
test(a_saturday_end_without_holidays_names_the_list) :-
    intermediate_report_period_end([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false)], date(2025, 12, 3), 9, 15, indeterminate([bank_holidays]), []).
test(by_noon_of_the_first_weekday_is_met_whatever_the_holidays) :-
    intermediate_report_deadline_met([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false)], date(2025, 12, 3), 9, 15, date(2025, 12, 8), 11, 0, met, _Citations).
test(after_noon_of_the_next_working_day_is_not_met) :-
    intermediate_report_deadline_met([attribute(bank_holidays, [])], date(2025, 12, 3), 9, 15, date(2025, 12, 8), 12, 1, not_met, _Citations).
test(after_noon_of_the_next_working_day_is_not_met_alone) :-
    findall(Result, intermediate_report_deadline_met([attribute(bank_holidays, [])], date(2025, 12, 3), 9, 15, date(2025, 12, 8), 12, 1, Result, _Citations), Results),
    Results == [not_met].
test(initial_notification_four_hours_from_classification) :-
    initial_notification_period_end([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], date(2025, 12, 1), 8, 0, date(2025, 12, 1), 10, 20, ends(period_end(date(2025, 12, 1), 14, 20)), [cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4)]).
test(initial_notification_other_reading_four_hours) :-
    notification_period_end_other_reading([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], date(2025, 12, 1), 8, 0, date(2025, 12, 1), 10, 20, drafters_reading(start_of_hour), ends(period_end(date(2025, 12, 1), 14, 0)), _Citations).
test(a_late_classification_keeps_only_four_hours) :-
    initial_notification_period_end([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], date(2025, 12, 1), 8, 0, date(2025, 12, 2), 9, 0, ends(period_end(date(2025, 12, 2), 13, 0)), _Citations).
test(the_twenty_four_hours_cut_the_four_hours_short) :-
    initial_notification_period_end([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], date(2025, 12, 1), 8, 0, date(2025, 12, 2), 7, 0, ends(period_end(date(2025, 12, 2), 8, 0)), _Citations).
test(twenty_four_hours_and_one_minute_is_not_met) :-
    initial_notification_deadline_met([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], date(2025, 12, 1), 8, 0, date(2025, 12, 2), 7, 0, date(2025, 12, 2), 8, 1, not_met, _Citations).
test(twenty_three_hours_fifty_minutes_is_met) :-
    initial_notification_deadline_met([], date(2025, 12, 1), 8, 0, date(2025, 12, 2), 7, 0, date(2025, 12, 2), 7, 50, met, _Citations).
test(final_report_month_ends_on_the_last_day_of_february) :-
    final_report_period_end([attribute(bank_holidays, [])], date(2025, 1, 31), ends(period_end(date(2025, 2, 28), 24, 0)), [cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_4)]).
test(final_report_ignores_the_fact_keys) :-
    final_report_period_end([attribute(entity_excluded_from_weekend_relief, true), attribute(bank_holidays, [date(2025, 4, 15)])], date(2025, 3, 15), ends(period_end(date(2025, 4, 16), 12, 0)), _Citations).
test(final_report_without_holidays_names_the_list) :-
    final_report_period_end([], date(2025, 1, 31), indeterminate([bank_holidays]), []).
test(final_report_at_midnight_is_met) :-
    final_report_deadline_met([], date(2025, 1, 31), date(2025, 3, 1), 0, 0, met, _Citations).
test(final_report_one_minute_later_is_not_met) :-
    final_report_deadline_met([attribute(bank_holidays, [])], date(2025, 1, 31), date(2025, 3, 1), 0, 1, not_met, _Citations).
test(final_report_month_reaches_the_year_10000) :-
    final_end_before_relief(date(9999, 12, 31), period_end(date(10000, 1, 31), 24, 0)).
test(final_report_month_in_a_leap_year) :-
    final_end_before_relief(date(2028, 1, 31), period_end(date(2028, 2, 29), 24, 0)).
test(delay_notice_end_is_the_report_end_with_article_5_3) :-
    initial_notification_delay_notice_period_end([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], date(2025, 12, 1), 8, 0, date(2025, 12, 1), 10, 20, ends(period_end(date(2025, 12, 1), 14, 20)), [cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4), cite(eu_reg_2025_301_art_5_3)]).
test(delay_notice_by_noon_of_the_next_working_day_is_met) :-
    intermediate_report_delay_notice_deadline_met([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], date(2025, 12, 3), 9, 15, date(2025, 12, 8), 12, 0, met, _Citations).
test(delay_notice_duty_content_in_order) :-
    findall(Result - Citations, delay_notice_duty_content([], Result, Citations), Answers),
    Answers == [duties([inform_competent_authority_of_inability, explain_reasons_for_delay]) - [cite(eu_reg_2025_301_art_5_3)]].
test(argument_problems_follow_in_order) :-
    intermediate_report_period_end([], date(2025, 2, 29), 24, 5, input_problems([wrong_type(initial_notification_date), wrong_type(initial_notification_hour)]), []).
test(a_profile_that_is_not_a_list_keeps_the_reading) :-
    notification_period_end_other_reading(not_a_list, date(2025, 12, 1), 10, 30, drafters_reading(start_of_hour), input_problems([wrong_type(profile)]), []).
test(the_facade_routes_a_request) :-
    decide_dora_incident_report_deadlines(final_report_period_end([attribute(bank_holidays, [])], date(2025, 1, 31)), dora_incident_report_deadlines_verdict(ends(period_end(date(2025, 2, 28), 24, 0)), _Citations)).
test(the_result_constructors_hold_their_pinned_shapes) :-
    ends(period_end(date(2025, 2, 28), 24, 0)),
    drafters_reading(start_of_hour),
    duties([inform_competent_authority_of_inability, explain_reasons_for_delay]).

test(a_saturday_end_does_not_stay_on_saturday_with_relief, fail) :-
    intermediate_report_period_end([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], date(2025, 12, 3), 9, 15, ends(period_end(date(2025, 12, 6), 9, 15)), _Citations).
test(twenty_three_hours_fifty_minutes_is_not_not_met, fail) :-
    initial_notification_deadline_met([], date(2025, 12, 1), 8, 0, date(2025, 12, 2), 7, 0, date(2025, 12, 2), 7, 50, not_met, _Citations).
test(the_reading_constructor_holds_no_other_reading, fail) :-
    drafters_reading(end_of_hour).
