% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_arts33_34_breach_notification_breach_notification_verdict, [breach_notification_verdict/4, notification_obligation/2, reporting_obligation/2, authority_notification_deadline/3, authority_notification_period_end/3, notification_period_end_other_reading/4, notification_timing/5, authority_notification_content_check/2, data_subject_communication_check/2, no_notification_required/1, notify_supervisory_authority/1, communicate_to_data_subject/1, indeterminate/1, needs_legal_review/2, open_textured/2, input_problems/1, contradictory_inputs/1, notify_controller/1, document_breach/1, no_communication_required/1, public_communication_or_similar_measure/1, notification_requirement_not_met/1, requirements_not_met/1, information_to_follow_in_phases/1, drafters_reading/1, timing_position/2, decide_breach_notification_verdict/2, breach_notification_verdict_status/2, breach_notification_verdict_checklist/2, breach_notification_verdict_decision_resolvable/1, breach_notification_verdict_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(error), [must_be/2]).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(clausal_datetime, [date_add/3, timedelta/3]).
:- use_module(formalize_lib, [profile_get/3, profile_keys/2]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_kernel, [gdpr_arts33_34_breach_notification_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_citations, [implements/1]).

breach_notification_verdict_status_values([eligible, ineligible, not_a_personal_data_breach]).

article_33_1_term(true, no_notification_required(cite(eu_reg_2016_679_art_33_1))).
article_33_1_term(false, notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1))).

documentation_duty(document_breach(cite(eu_reg_2016_679_art_33_5))).

processor_duty(notify_controller(cite(eu_reg_2016_679_art_33_2))).

authority_decision_term(required_communication, communicate_to_data_subject(cite(eu_reg_2016_679_art_34_4))).
authority_decision_term(decided_point_a_condition_met, no_communication_required(cite(eu_reg_2016_679_art_34_4))).
authority_decision_term(decided_point_b_condition_met, no_communication_required(cite(eu_reg_2016_679_art_34_4))).
authority_decision_term(decided_point_c_condition_met, public_communication_or_similar_measure(cite(eu_reg_2016_679_art_34_4))).

no_communication_term(no_communication_required(cite(eu_reg_2016_679_art_34_1))).

no_notification_required(cite(_)).

notify_supervisory_authority(cite(_)).

notify_controller(cite(_)).

document_breach(cite(_)).

communicate_to_data_subject(cite(_)).

no_communication_required(cite(_)).

public_communication_or_similar_measure(cite(_)).

indeterminate([_|_]).

needs_legal_review(open_textured(_, cite(_)), _).

open_textured(_, cite(_)).

input_problems([_|_]).

contradictory_inputs([_, _]).

notification_requirement_not_met(without_undue_delay).
notification_requirement_not_met(reasons_for_delay).

requirements_not_met([_|_]).

information_to_follow_in_phases([_|_]).

drafters_reading(start_of_hour).

timing_position(within_period, same_on_other_reading).
timing_position(within_period, after_period_on_other_reading).
timing_position(after_period, same_on_other_reading).

profile_state(Profile, Key, State) :-
    profile_keys(Profile, Keys),
    memberd_t(Key, Keys, Present),
    present_state(Present, Profile, Key, State).

present_state(false, _, _, absent).
present_state(true, Profile, Key, Value) :-
    profile_get(Profile, Key, Value).

judgement_value(true).
judgement_value(false).
judgement_value(unsure).

present_value(true).
present_value(false).
present_value(unsure).

breach_key_open(absent).
breach_key_open(true).
breach_key_open(unsure).

duty_risk(false).
duty_risk(unsure).

settled_risk(true).
settled_risk(false).

high_risk_possible(true).
high_risk_possible(unsure).

present_not_true(false).
present_not_true(unsure).

not_true(absent).
not_true(false).
not_true(unsure).

crisp_not_false(absent).
crisp_not_false(true).

judgement_not_false(absent).
judgement_not_false(true).
judgement_not_false(unsure).

judgement_open(absent).
judgement_open(unsure).

delay_not_justified(false).
delay_not_justified(unsure).

authority_value(no_decision).
authority_value(required_communication).
authority_value(decided_point_a_condition_met).
authority_value(decided_point_b_condition_met).
authority_value(decided_point_c_condition_met).

authority_kind(no_decision, none).
authority_kind(Decision, decision) :-
    authority_decision_term(Decision, _).

state_is_t(State, Wanted, Truth) :-
    compare(Order, State, Wanted),
    order_equal(Order, Truth).

order_equal(=, true).
order_equal(<, false).
order_equal(>, false).

truth_and(true, Truth, Truth).
truth_and(false, _, false).

truth_or(true, _, true).
truth_or(false, Truth, Truth).

count_true([], 0).
count_true([true|Truths], Count) :-
    count_true(Truths, RestCount),
    Count #= RestCount + 1.
count_true([false|Truths], Count) :-
    count_true(Truths, Count).

optional_entry(true, Entry, [Entry]).
optional_entry(false, _, []).

item_if(true, Item, [Item]).
item_if(false, _, []).

absent_keys([], []).
absent_keys([Key - absent|Entries], [Key|Missing]) :-
    absent_keys(Entries, Missing).
absent_keys([_ - State|Entries], Missing) :-
    present_value(State),
    absent_keys(Entries, Missing).

read_pair(false, Key, Value, [Key - Value]).
read_pair(Crisp, _, _, []) :-
    crisp_not_false(Crisp).

integer_t(Term, Truth) :-
    catch(integer_check(Term, Truth), _, Truth = false).

integer_check(Term, true) :-
    must_be(integer, Term).

integer_in_range_t(Term, Low, High, Truth) :-
    integer_t(Term, IsInteger),
    integer_range_t(IsInteger, Term, Low, High, Truth).

integer_range_t(false, _, _, _, false).
integer_range_t(true, Value, Low, High, true) :-
    Value >= Low,
    Value =< High.
integer_range_t(true, Value, Low, _, false) :-
    Value < Low.
integer_range_t(true, Value, _, High, false) :-
    Value > High.

non_negative_integer_t(Term, Truth) :-
    integer_t(Term, IsInteger),
    non_negative_t(IsInteger, Term, Truth).

non_negative_t(false, _, false).
non_negative_t(true, Value, true) :-
    Value >= 0.
non_negative_t(true, Value, false) :-
    Value < 0.

clock_hour_t(Term, Truth) :-
    LastHour #= 23,
    integer_in_range_t(Term, 0, LastHour, Truth).

calendar_day_t(Term, false) :-
    var(Term).
calendar_day_t(Term, Truth) :-
    nonvar(Term),
    functor(Term, Name, Arity),
    compare(NameOrder, Name, date),
    compare(ArityOrder, Arity, 3),
    date_shape_t(NameOrder, ArityOrder, Term, Truth).

date_shape_t(<, _, _, false).
date_shape_t(>, _, _, false).
date_shape_t(=, <, _, false).
date_shape_t(=, >, _, false).
date_shape_t(=, =, Term, Truth) :-
    arg(1, Term, Year),
    arg(2, Term, Month),
    arg(3, Term, DayOfMonth),
    calendar_fields_t(Year, Month, DayOfMonth, Truth).

calendar_fields_t(Year, Month, DayOfMonth, Truth) :-
    FirstYear #= 1,
    LastYear #= 9999,
    integer_in_range_t(Year, FirstYear, LastYear, YearValid),
    integer_in_range_t(Month, 1, 12, MonthValid),
    truth_and(YearValid, MonthValid, YearMonthValid),
    day_of_month_t(YearMonthValid, Year, Month, DayOfMonth, Truth).

day_of_month_t(false, _, _, _, false).
day_of_month_t(true, Year, Month, DayOfMonth, Truth) :-
    calendar_month_days(Year, Month, LastDay),
    integer_in_range_t(DayOfMonth, 1, LastDay, Truth).

calendar_month_days(Year, 2, 29) :-
    leap_year_t(Year, true).
calendar_month_days(Year, 2, 28) :-
    leap_year_t(Year, false).
calendar_month_days(_, Month, Length) :-
    fixed_month_days(Month, Length).

fixed_month_days(1, 31).
fixed_month_days(3, 31).
fixed_month_days(4, 30).
fixed_month_days(5, 31).
fixed_month_days(6, 30).
fixed_month_days(7, 31).
fixed_month_days(8, 31).
fixed_month_days(9, 30).
fixed_month_days(10, 31).
fixed_month_days(11, 30).
fixed_month_days(12, 31).

leap_year_t(Year, Truth) :-
    Remainder400 is Year mod 400,
    Remainder100 is Year mod 100,
    Remainder4 is Year mod 4,
    leap_from_remainders(Remainder400, Remainder100, Remainder4, Truth).

leap_from_remainders(0, _, _, true).
leap_from_remainders(Remainder400, 0, _, false) :-
    Remainder400 > 0.
leap_from_remainders(Remainder400, Remainder100, 0, true) :-
    Remainder400 > 0,
    Remainder100 > 0.
leap_from_remainders(Remainder400, Remainder100, Remainder4, false) :-
    Remainder400 > 0,
    Remainder100 > 0,
    Remainder4 > 0.

awareness_date_t(Term, Truth) :-
    calendar_day_t(Term, IsCalendarDay),
    awareness_range_t(IsCalendarDay, Term, Truth).

awareness_range_t(false, _, false).
awareness_range_t(true, Term, true) :-
    day_number(Term, Number),
    Number #< 99991229.
awareness_range_t(true, Term, false) :-
    day_number(Term, Number),
    Number #> 99991228.

day_number(Date, Number) :-
    arg(1, Date, Year),
    arg(2, Date, Month),
    arg(3, Date, DayOfMonth),
    Number #= Year * 10000 + Month * 100 + DayOfMonth.

argument_problem(true, _, []).
argument_problem(false, Name, [wrong_type(Name)]).

period_argument_problems(Aware, AwarenessHour, Problems) :-
    awareness_date_t(Aware, DateValid),
    clock_hour_t(AwarenessHour, HourValid),
    argument_problem(DateValid, awareness_date, DateProblems),
    argument_problem(HourValid, awareness_hour, HourProblems),
    append(DateProblems, HourProblems, Problems).

period_calendar_days(Days) :-
    implements(eu_reg_1971_1182_art_3_3),
    Days #= 72 // 24.

calendar_days_after(Date, Days, LaterDate) :-
    implements(eu_reg_1971_1182_art_3_4),
    timedelta(Days, 0, Shift),
    date_add(Date, Shift, LaterDate).

book_period_end(Aware, AwarenessHour, period_end(EndDay, EndHour)) :-
    implements(eu_reg_1971_1182_art_3_1),
    period_calendar_days(Days),
    calendar_days_after(Aware, Days, EndDay),
    book_end_hour(AwarenessHour, EndHour).

book_end_hour(AwarenessHour, EndHour) :-
    implements(eu_reg_1971_1182_art_3_2),
    EndHour #= AwarenessHour + 1.

authority_notification_deadline(Aware, Deadline, Hours) :-
    implements(eu_reg_2016_679_art_33_1),
    Hours #= 72,
    awareness_date_t(Aware, DateValid),
    deadline_answer(DateValid, Aware, Deadline).

deadline_answer(false, _, input_problems([wrong_type(awareness_date)])).
deadline_answer(true, Aware, Deadline) :-
    implements(eu_reg_1971_1182_art_3_2_a),
    period_calendar_days(Days),
    calendar_days_after(Aware, Days, Deadline).

authority_notification_period_end(Aware, AwarenessHour, PeriodEnd) :-
    period_argument_problems(Aware, AwarenessHour, Problems),
    period_end_answer(Problems, Aware, AwarenessHour, PeriodEnd).

period_end_answer([Problem|Problems], _, _, input_problems([Problem|Problems])).
period_end_answer([], Aware, AwarenessHour, PeriodEnd) :-
    implements(eu_reg_1971_1182_art_3_2_a),
    book_period_end(Aware, AwarenessHour, PeriodEnd).

notification_period_end_other_reading(Aware, AwarenessHour, drafters_reading(start_of_hour), PeriodEnd) :-
    period_argument_problems(Aware, AwarenessHour, Problems),
    other_reading_answer(Problems, Aware, AwarenessHour, PeriodEnd).

other_reading_answer([Problem|Problems], _, _, input_problems([Problem|Problems])).
other_reading_answer([], Aware, AwarenessHour, PeriodEnd) :-
    other_reading_period_end(AwarenessHour, Aware, PeriodEnd).

other_reading_period_end(0, Aware, period_end(EndDay, EndHour)) :-
    implements(eu_reg_2016_679_art_33_1),
    period_calendar_days(Days),
    EarlierDays #= Days - 1,
    calendar_days_after(Aware, EarlierDays, EndDay),
    EndHour #= 24.
other_reading_period_end(AwarenessHour, Aware, period_end(EndDay, AwarenessHour)) :-
    implements(eu_reg_2016_679_art_33_1),
    AwarenessHour #> 0,
    period_calendar_days(Days),
    calendar_days_after(Aware, Days, EndDay).

notification_timing(Aware, AwarenessHour, SentDate, SentHour, Result) :-
    timing_argument_problems(Aware, AwarenessHour, SentDate, SentHour, Problems),
    timing_answer(Problems, Aware, AwarenessHour, SentDate, SentHour, Result).

timing_argument_problems(Aware, AwarenessHour, SentDate, SentHour, Problems) :-
    period_argument_problems(Aware, AwarenessHour, PeriodProblems),
    calendar_day_t(SentDate, SentDateValid),
    clock_hour_t(SentHour, SentHourValid),
    argument_problem(SentDateValid, sent_date, SentDateProblems),
    argument_problem(SentHourValid, sent_hour, SentHourProblems),
    append([PeriodProblems, SentDateProblems, SentHourProblems], Problems).

timing_answer([Problem|Problems], _, _, _, _, input_problems([Problem|Problems])).
timing_answer([], Aware, AwarenessHour, SentDate, SentHour, Result) :-
    day_number(Aware, AwareNumber),
    day_number(SentDate, SentNumber),
    compare(DayOrder, SentNumber, AwareNumber),
    send_order_answer(DayOrder, Aware, AwarenessHour, SentNumber, SentHour, Result).

send_order_answer(<, _, _, _, _, input_problems([contradictory_inputs([awareness_date, sent_date])])).
send_order_answer(=, Aware, AwarenessHour, SentNumber, SentHour, Result) :-
    compare(HourOrder, SentHour, AwarenessHour),
    same_day_answer(HourOrder, Aware, AwarenessHour, SentNumber, SentHour, Result).
send_order_answer(>, Aware, AwarenessHour, SentNumber, SentHour, Result) :-
    timing_position_of(Aware, AwarenessHour, SentNumber, SentHour, Result).

same_day_answer(<, _, _, _, _, input_problems([contradictory_inputs([awareness_hour, sent_hour])])).
same_day_answer(=, Aware, AwarenessHour, SentNumber, SentHour, Result) :-
    timing_position_of(Aware, AwarenessHour, SentNumber, SentHour, Result).
same_day_answer(>, Aware, AwarenessHour, SentNumber, SentHour, Result) :-
    timing_position_of(Aware, AwarenessHour, SentNumber, SentHour, Result).

timing_position_of(Aware, AwarenessHour, SentNumber, SentHour, Result) :-
    implements(eu_reg_2016_679_art_33_1),
    book_period_end(Aware, AwarenessHour, period_end(EndDay, _EndHour)),
    day_number(EndDay, EndNumber),
    compare(DayOrder, SentNumber, EndNumber),
    position_by_day(DayOrder, AwarenessHour, SentHour, Result).

position_by_day(<, _, _, timing_position(within_period, same_on_other_reading)) :-
    implements(eu_reg_1971_1182_art_3_2_a).
position_by_day(>, _, _, timing_position(after_period, same_on_other_reading)) :-
    implements(eu_reg_1971_1182_art_3_2_a).
position_by_day(=, AwarenessHour, SentHour, Result) :-
    implements(eu_reg_1971_1182_art_3_2_a),
    compare(HourOrder, SentHour, AwarenessHour),
    boundary_position(HourOrder, Result).

boundary_position(<, timing_position(within_period, same_on_other_reading)) :-
    implements(eu_reg_1971_1182_art_3_2_a).
boundary_position(=, timing_position(within_period, after_period_on_other_reading)) :-
    implements(eu_reg_1971_1182_art_3_2_a).
boundary_position(>, timing_position(after_period, same_on_other_reading)) :-
    implements(eu_reg_1971_1182_art_3_2_a).

breach_key(Profile, State) :-
    profile_state(Profile, personal_data_breach_occurred, State).

apply_breach_key(absent, _, Result, Result).
apply_breach_key(true, _, Result, Result).
apply_breach_key(unsure, DefaultPairs, Result, Transformed) :-
    unsure_breach_key(Result, DefaultPairs, Transformed).

unsure_breach_key(missing(Keys), _, missing(Keys)).
unsure_breach_key(refer(_, _, _), DefaultPairs, Referral) :-
    implements(eu_reg_2016_679_art_4_12),
    breach_key_referral(DefaultPairs, Referral).
unsure_breach_key(final(_), DefaultPairs, Referral) :-
    implements(eu_reg_2016_679_art_4_12),
    breach_key_referral(DefaultPairs, Referral).

breach_key_referral(DefaultPairs, refer(personal_data_breach_occurred, cite(eu_reg_2016_679_art_4_12), [inputs_relied_on([personal_data_breach_occurred - unsure|DefaultPairs])])).

status_result(missing(Keys), indeterminate(Keys)).
status_result(refer(Key, Citation, Context), needs_legal_review(open_textured(Key, Citation), Context)).
status_result(final(Answer), Answer).

breach_notification_verdict(Profile, HoursElapsed, Verdict, Cites) :-
    gdpr_arts33_34_breach_notification_input_problems(Profile, ProfileProblems),
    non_negative_integer_t(HoursElapsed, HoursValid),
    argument_problem(HoursValid, hours_elapsed, HoursProblems),
    append(ProfileProblems, HoursProblems, Problems),
    verdict_answer(Problems, Profile, HoursElapsed, Verdict, Cites).

verdict_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
verdict_answer([], Profile, HoursElapsed, Verdict, Cites) :-
    breach_key(Profile, BreachKey),
    verdict_for_breach_key(BreachKey, Profile, HoursElapsed, Verdict, Cites).

verdict_for_breach_key(false, _, _, not_a_personal_data_breach, [cite(eu_reg_2016_679_art_4_12)]) :-
    implements(eu_reg_2016_679_art_4_12).
verdict_for_breach_key(BreachKey, Profile, HoursElapsed, Verdict, Cites) :-
    breach_key_open(BreachKey),
    verdict_core(Profile, HoursElapsed, Core),
    apply_breach_key(BreachKey, [], Core, Result),
    verdict_result(Result, Verdict, Cites).

verdict_result(missing(Keys), indeterminate(Keys), []).
verdict_result(refer(Key, Citation, Context), needs_legal_review(open_textured(Key, Citation), Context), []).
verdict_result(final(Verdict), Verdict, [cite(eu_reg_2016_679_art_33_1)]).

risk_referral(refer(breach_unlikely_to_result_in_risk, cite(eu_reg_2016_679_art_33_1), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])])).

verdict_core(Profile, HoursElapsed, Core) :-
    profile_state(Profile, breach_unlikely_to_result_in_risk, Risk),
    verdict_by_risk(Risk, Profile, HoursElapsed, Core).

verdict_by_risk(absent, _, _, missing([breach_unlikely_to_result_in_risk])).
verdict_by_risk(true, _, _, final(ineligible)) :-
    implements(eu_reg_2016_679_art_33_1).
verdict_by_risk(Risk, Profile, HoursElapsed, Core) :-
    implements(eu_reg_2016_679_art_33_1),
    duty_risk(Risk),
    within_period_hours_t(HoursElapsed, Within),
    verdict_by_timing(Within, Risk, Profile, HoursElapsed, Core).

within_period_hours_t(HoursElapsed, true) :-
    implements(eu_reg_1971_1182_art_3_2_a),
    HoursElapsed #< 73.
within_period_hours_t(HoursElapsed, false) :-
    implements(eu_reg_1971_1182_art_3_2_a),
    HoursElapsed #> 72.

verdict_by_timing(true, Risk, Profile, HoursElapsed, Core) :-
    profile_state(Profile, notification_made_without_undue_delay, UndueDelay),
    within_period_verdict(UndueDelay, Risk, HoursElapsed, Core).
verdict_by_timing(false, Risk, Profile, HoursElapsed, Core) :-
    profile_state(Profile, notification_accompanied_by_reasons_for_delay, Reasons),
    late_verdict(Reasons, Risk, Profile, HoursElapsed, Core).

within_period_verdict(absent, _, _, missing([notification_made_without_undue_delay])).
within_period_verdict(UndueDelay, unsure, _, Referral) :-
    implements(eu_reg_2016_679_art_33_1),
    judgement_value(UndueDelay),
    risk_referral(Referral).
within_period_verdict(unsure, false, HoursElapsed, refer(notification_made_without_undue_delay, cite(eu_reg_2016_679_art_33_1), [inputs_relied_on([hours_elapsed - HoursElapsed, breach_unlikely_to_result_in_risk - false, notification_made_without_undue_delay - unsure])])) :-
    implements(eu_reg_2016_679_art_33_1).
within_period_verdict(true, false, _, final(eligible)) :-
    implements(eu_reg_2016_679_art_33_1).
within_period_verdict(false, false, _, final(notification_requirement_not_met(without_undue_delay))) :-
    implements(eu_reg_2016_679_art_33_1).

late_verdict(absent, _, _, _, missing([notification_accompanied_by_reasons_for_delay])).
late_verdict(false, unsure, _, _, Referral) :-
    implements(eu_reg_2016_679_art_33_1),
    risk_referral(Referral).
late_verdict(false, false, _, _, final(notification_requirement_not_met(reasons_for_delay))) :-
    implements(eu_reg_2016_679_art_33_1).
late_verdict(true, Risk, Profile, HoursElapsed, Core) :-
    implements(eu_reg_2016_679_art_33_1),
    profile_state(Profile, delay_justified_by_reasons, Justified),
    justified_verdict(Justified, Risk, HoursElapsed, Core).

justified_verdict(absent, _, _, missing([delay_justified_by_reasons])).
justified_verdict(Justified, unsure, _, Referral) :-
    implements(eu_reg_2016_679_art_33_1),
    judgement_value(Justified),
    risk_referral(Referral).
justified_verdict(true, false, _, final(eligible)) :-
    implements(eu_reg_2016_679_art_33_1).
justified_verdict(Justified, false, HoursElapsed, refer(delay_justified_by_reasons, cite(eu_reg_2016_679_art_33_1), [inputs_relied_on([hours_elapsed - HoursElapsed, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - Justified])])) :-
    implements(eu_reg_2016_679_art_33_1),
    delay_not_justified(Justified).

notification_obligation(Profile, Obligation) :-
    gdpr_arts33_34_breach_notification_input_problems(Profile, Problems),
    obligation_answer(Problems, Profile, Obligation).

obligation_answer([Problem|Problems], _, input_problems([Problem|Problems])).
obligation_answer([], Profile, Obligation) :-
    breach_key(Profile, BreachKey),
    obligation_for_breach_key(BreachKey, Profile, Obligation).

obligation_for_breach_key(false, _, not_a_personal_data_breach) :-
    implements(eu_reg_2016_679_art_4_12).
obligation_for_breach_key(BreachKey, Profile, Obligation) :-
    breach_key_open(BreachKey),
    obligation_core(Profile, Core, DefaultPairs),
    apply_breach_key(BreachKey, DefaultPairs, Core, Result),
    status_result(Result, Obligation).

obligation_core(Profile, Core, DefaultPairs) :-
    profile_state(Profile, party_role, Role),
    obligation_by_role(Role, Profile, Core, DefaultPairs).

obligation_by_role(absent, _, missing([party_role]), []).
obligation_by_role(processor, _, final([Duty]), []) :-
    implements(eu_reg_2016_679_art_33_2),
    processor_duty(Duty).
obligation_by_role(controller, Profile, Core, DefaultPairs) :-
    implements(eu_reg_2016_679_art_33_1),
    profile_state(Profile, breach_unlikely_to_result_in_risk, Risk),
    profile_state(Profile, supervisory_authority_decision_on_communication, AuthorityState),
    authority_reading(AuthorityState, Authority, DefaultPairs),
    controller_obligation(Risk, Authority, DefaultPairs, Profile, Core).

authority_reading(absent, no_decision, [supervisory_authority_decision_on_communication - no_decision]) :-
    implements(eu_reg_2016_679_art_34_4).
authority_reading(Decision, Decision, []) :-
    authority_value(Decision).

default_tail([], []).
default_tail([Pair], [inputs_relied_on([Pair])]).

final_obligation_list(Risk, Article34Term, DefaultPairs, [Article33Term, Documentation, Article34Term|Tail]) :-
    implements(eu_reg_2016_679_art_33_5),
    article_33_1_term(Risk, Article33Term),
    documentation_duty(Documentation),
    default_tail(DefaultPairs, Tail).

controller_risk_referral(DefaultPairs, refer(breach_unlikely_to_result_in_risk, cite(eu_reg_2016_679_art_33_1), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure|DefaultPairs])])).

controller_obligation(absent, _, _, _, missing([breach_unlikely_to_result_in_risk])).
controller_obligation(Risk, Authority, DefaultPairs, Profile, Core) :-
    judgement_value(Risk),
    authority_kind(Authority, Kind),
    controller_by_authority(Kind, Risk, Authority, DefaultPairs, Profile, Core).

controller_by_authority(decision, Risk, Authority, DefaultPairs, _, Core) :-
    implements(eu_reg_2016_679_art_34_4),
    authority_decision_term(Authority, Article34Term),
    decided_obligation(Risk, Article34Term, DefaultPairs, Core).
controller_by_authority(none, true, _, DefaultPairs, _, final(List)) :-
    implements(eu_reg_2016_679_art_34_1),
    no_communication_term(Article34Term),
    final_obligation_list(true, Article34Term, DefaultPairs, List).
controller_by_authority(none, Risk, _, DefaultPairs, Profile, Core) :-
    implements(eu_reg_2016_679_art_34_1),
    duty_risk(Risk),
    profile_state(Profile, breach_likely_to_result_in_high_risk, HighRisk),
    high_risk_obligation(HighRisk, Risk, DefaultPairs, Profile, Core).

decided_obligation(unsure, _, DefaultPairs, Referral) :-
    implements(eu_reg_2016_679_art_33_1),
    controller_risk_referral(DefaultPairs, Referral).
decided_obligation(Risk, Article34Term, DefaultPairs, final(List)) :-
    implements(eu_reg_2016_679_art_34_4),
    settled_risk(Risk),
    final_obligation_list(Risk, Article34Term, DefaultPairs, List).

high_risk_obligation(absent, _, _, _, missing([breach_likely_to_result_in_high_risk])).
high_risk_obligation(false, unsure, DefaultPairs, _, Referral) :-
    implements(eu_reg_2016_679_art_33_1),
    controller_risk_referral(DefaultPairs, Referral).
high_risk_obligation(false, false, DefaultPairs, _, final(List)) :-
    implements(eu_reg_2016_679_art_34_1),
    no_communication_term(Article34Term),
    final_obligation_list(false, Article34Term, DefaultPairs, List).
high_risk_obligation(HighRisk, Risk, DefaultPairs, Profile, Core) :-
    implements(eu_reg_2016_679_art_34_3),
    high_risk_possible(HighRisk),
    profile_state(Profile, appropriate_protection_measures_applied_to_affected_data, PointA),
    profile_state(Profile, subsequent_measures_ensure_high_risk_no_longer_likely, PointB),
    profile_state(Profile, communication_would_involve_disproportionate_effort, PointC),
    exemption_outcome(PointA, PointB, PointC, Outcome),
    exemption_obligation(Outcome, Risk, HighRisk, DefaultPairs, Core).

exemption_outcome(true, _, _, decided(no_communication_required(cite(eu_reg_2016_679_art_34_3_a)))) :-
    implements(eu_reg_2016_679_art_34_3_a).
exemption_outcome(PointA, true, _, decided(no_communication_required(cite(eu_reg_2016_679_art_34_3_b)))) :-
    implements(eu_reg_2016_679_art_34_3_b),
    not_true(PointA).
exemption_outcome(absent, PointB, _, missing([appropriate_protection_measures_applied_to_affected_data])) :-
    implements(eu_reg_2016_679_art_34_3),
    not_true(PointB).
exemption_outcome(PointA, absent, _, missing([subsequent_measures_ensure_high_risk_no_longer_likely])) :-
    implements(eu_reg_2016_679_art_34_3),
    present_not_true(PointA).
exemption_outcome(PointA, PointB, absent, missing([communication_would_involve_disproportionate_effort])) :-
    implements(eu_reg_2016_679_art_34_3),
    present_not_true(PointA),
    present_not_true(PointB).
exemption_outcome(unsure, PointB, PointC, unsure_exemption(appropriate_protection_measures_applied_to_affected_data, cite(eu_reg_2016_679_art_34_3_a), [appropriate_protection_measures_applied_to_affected_data - unsure])) :-
    implements(eu_reg_2016_679_art_34_3_a),
    present_not_true(PointB),
    judgement_value(PointC).
exemption_outcome(false, unsure, PointC, unsure_exemption(subsequent_measures_ensure_high_risk_no_longer_likely, cite(eu_reg_2016_679_art_34_3_b), [appropriate_protection_measures_applied_to_affected_data - false, subsequent_measures_ensure_high_risk_no_longer_likely - unsure])) :-
    implements(eu_reg_2016_679_art_34_3_b),
    judgement_value(PointC).
exemption_outcome(false, false, unsure, unsure_exemption(communication_would_involve_disproportionate_effort, cite(eu_reg_2016_679_art_34_3_c), [appropriate_protection_measures_applied_to_affected_data - false, subsequent_measures_ensure_high_risk_no_longer_likely - false, communication_would_involve_disproportionate_effort - unsure])) :-
    implements(eu_reg_2016_679_art_34_3_c).
exemption_outcome(false, false, true, plain(public_communication_or_similar_measure(cite(eu_reg_2016_679_art_34_3_c)))) :-
    implements(eu_reg_2016_679_art_34_3_c).
exemption_outcome(false, false, false, plain(communicate_to_data_subject(cite(eu_reg_2016_679_art_34_1)))) :-
    implements(eu_reg_2016_679_art_34_1).

exemption_obligation(missing(Keys), _, _, _, missing(Keys)).
exemption_obligation(decided(Article34Term), Risk, HighRisk, DefaultPairs, Core) :-
    step_five(Risk, HighRisk, decided(Article34Term), DefaultPairs, Core).
exemption_obligation(plain(Article34Term), Risk, HighRisk, DefaultPairs, Core) :-
    step_five(Risk, HighRisk, plain(Article34Term), DefaultPairs, Core).
exemption_obligation(unsure_exemption(Key, Citation, ExemptionPairs), Risk, HighRisk, DefaultPairs, Core) :-
    step_five(Risk, HighRisk, unsure_exemption(Key, Citation, ExemptionPairs), DefaultPairs, Core).

step_five(unsure, _, _, DefaultPairs, Referral) :-
    implements(eu_reg_2016_679_art_33_1),
    controller_risk_referral(DefaultPairs, Referral).
step_five(false, unsure, _, DefaultPairs, refer(breach_likely_to_result_in_high_risk, cite(eu_reg_2016_679_art_34_1), [inputs_relied_on([breach_unlikely_to_result_in_risk - false, breach_likely_to_result_in_high_risk - unsure|DefaultPairs])])) :-
    implements(eu_reg_2016_679_art_34_1).
step_five(false, true, decided(Article34Term), DefaultPairs, final(List)) :-
    implements(eu_reg_2016_679_art_34_3),
    final_obligation_list(false, Article34Term, DefaultPairs, List).
step_five(false, true, plain(Article34Term), DefaultPairs, final(List)) :-
    implements(eu_reg_2016_679_art_34_1),
    final_obligation_list(false, Article34Term, DefaultPairs, List).
step_five(false, true, unsure_exemption(Key, Citation, ExemptionPairs), DefaultPairs, refer(Key, Citation, [inputs_relied_on(Pairs)])) :-
    implements(eu_reg_2016_679_art_34_3),
    append([[breach_unlikely_to_result_in_risk - false, breach_likely_to_result_in_high_risk - true], DefaultPairs, ExemptionPairs], Pairs).

reporting_obligation(Profile, Obligation) :-
    gdpr_arts33_34_breach_notification_input_problems(Profile, Problems),
    reporting_answer(Problems, Profile, Obligation).

reporting_answer([Problem|Problems], _, input_problems([Problem|Problems])).
reporting_answer([], Profile, Obligation) :-
    breach_key(Profile, BreachKey),
    reporting_for_breach_key(BreachKey, Profile, Obligation).

reporting_for_breach_key(false, _, not_a_personal_data_breach) :-
    implements(eu_reg_2016_679_art_4_12).
reporting_for_breach_key(BreachKey, Profile, Obligation) :-
    breach_key_open(BreachKey),
    reporting_core(Profile, Core),
    apply_breach_key(BreachKey, [], Core, Result),
    status_result(Result, Obligation).

reporting_core(Profile, Core) :-
    profile_state(Profile, party_role, Role),
    reporting_by_role(Role, Profile, Core).

reporting_by_role(absent, _, missing([party_role])).
reporting_by_role(processor, _, final([Duty])) :-
    implements(eu_reg_2016_679_art_33_2),
    processor_duty(Duty).
reporting_by_role(controller, Profile, Core) :-
    implements(eu_reg_2016_679_art_33_1),
    profile_state(Profile, breach_unlikely_to_result_in_risk, Risk),
    reporting_by_risk(Risk, Core).

reporting_by_risk(absent, missing([breach_unlikely_to_result_in_risk])).
reporting_by_risk(unsure, Referral) :-
    implements(eu_reg_2016_679_art_33_1),
    controller_risk_referral([], Referral).
reporting_by_risk(Risk, final([Article33Term, Documentation])) :-
    implements(eu_reg_2016_679_art_33_5),
    settled_risk(Risk),
    article_33_1_term(Risk, Article33Term),
    documentation_duty(Documentation).

authority_notification_content_check(Profile, Result) :-
    gdpr_arts33_34_breach_notification_input_problems(Profile, Problems),
    authority_content_answer(Problems, Profile, Result).

authority_content_answer([Problem|Problems], _, input_problems([Problem|Problems])).
authority_content_answer([], Profile, Result) :-
    breach_key(Profile, BreachKey),
    authority_content_for_breach_key(BreachKey, Profile, Result).

authority_content_for_breach_key(false, _, not_a_personal_data_breach) :-
    implements(eu_reg_2016_679_art_4_12).
authority_content_for_breach_key(BreachKey, Profile, Result) :-
    breach_key_open(BreachKey),
    authority_content_core(Profile, Core),
    apply_breach_key(BreachKey, [], Core, Transformed),
    status_result(Transformed, Result).

simple_item_flags(absent, true, false).
simple_item_flags(false, true, true).
simple_item_flags(true, false, false).

qualified_item_flags(true, _, false, false).
qualified_item_flags(absent, false, false, false).
qualified_item_flags(absent, Judgement, true, false) :-
    judgement_not_false(Judgement).
qualified_item_flags(false, false, false, false).
qualified_item_flags(false, true, true, true).
qualified_item_flags(false, Judgement, true, false) :-
    judgement_open(Judgement).

crisp_needed_t(false, false).
crisp_needed_t(Judgement, true) :-
    judgement_not_false(Judgement).

judgement_needed_t(false, true).
judgement_needed_t(Crisp, false) :-
    crisp_not_false(Crisp).

phases_needed_t(AlreadyCount, _, true) :-
    AlreadyCount #>= 1.
phases_needed_t(0, CouldCount, true) :-
    CouldCount #>= 2.
phases_needed_t(0, CouldCount, false) :-
    CouldCount #< 2.

waiting_t(Crisp, Judgement, Truth) :-
    state_is_t(Crisp, false, CrispFalse),
    state_is_t(Judgement, unsure, JudgementUnsure),
    truth_and(CrispFalse, JudgementUnsure, Truth).

qualified_missing_t(Crisp, Judgement, Truth) :-
    state_is_t(Crisp, false, CrispFalse),
    state_is_t(Judgement, true, JudgementTrue),
    truth_and(CrispFalse, JudgementTrue, Truth).

contact_point_missing_t(State, Truth) :-
    implements(eu_reg_2016_679_art_33_3_b),
    state_is_t(State, false, Truth).

likely_consequences_missing_t(State, Truth) :-
    implements(eu_reg_2016_679_art_33_3_c),
    state_is_t(State, false, Truth).

single_item_t(Count, Truth) :-
    compare(Order, Count, 1),
    order_equal(Order, Truth).

authority_content_core(Profile, Core) :-
    implements(eu_reg_2016_679_art_33_3),
    maplist(profile_state(Profile), [notification_describes_nature_of_breach, notification_gives_categories_and_approximate_numbers, categories_and_approximate_numbers_possible, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures_taken_or_proposed, notification_describes_mitigation_measures, mitigation_measures_appropriate, information_not_possible_to_provide_at_the_same_time], [NatureState, CategoriesState, PossibleState, ContactState, ConsequencesState, MeasuresState, MitigationState, AppropriateState, PhasesState]),
    Content = content(NatureState, CategoriesState, PossibleState, ContactState, ConsequencesState, MeasuresState, MitigationState, AppropriateState, PhasesState),
    item_counts(Content, CouldCount, AlreadyCount),
    phases_needed_t(AlreadyCount, CouldCount, PhasesNeeded),
    crisp_needed_t(PossibleState, CategoriesNeeded),
    judgement_needed_t(CategoriesState, PossibleNeeded),
    crisp_needed_t(AppropriateState, MitigationNeeded),
    judgement_needed_t(MitigationState, AppropriateNeeded),
    optional_entry(CategoriesNeeded, notification_gives_categories_and_approximate_numbers - CategoriesState, CategoriesEntry),
    optional_entry(PossibleNeeded, categories_and_approximate_numbers_possible - PossibleState, PossibleEntry),
    optional_entry(MitigationNeeded, notification_describes_mitigation_measures - MitigationState, MitigationEntry),
    optional_entry(AppropriateNeeded, mitigation_measures_appropriate - AppropriateState, AppropriateEntry),
    optional_entry(PhasesNeeded, information_not_possible_to_provide_at_the_same_time - PhasesState, PhasesEntry),
    append([[notification_describes_nature_of_breach - NatureState], CategoriesEntry, PossibleEntry, [notification_gives_contact_point - ContactState, notification_describes_likely_consequences - ConsequencesState, notification_describes_measures_taken_or_proposed - MeasuresState], MitigationEntry, AppropriateEntry, PhasesEntry], Entries),
    absent_keys(Entries, Missing),
    authority_after_missing(Missing, Content, CouldCount, Core).

item_counts(content(NatureState, CategoriesState, PossibleState, ContactState, ConsequencesState, MeasuresState, MitigationState, AppropriateState, _), CouldCount, AlreadyCount) :-
    simple_item_flags(NatureState, NatureCould, NatureAlready),
    qualified_item_flags(CategoriesState, PossibleState, CategoriesCould, CategoriesAlready),
    simple_item_flags(ContactState, ContactCould, ContactAlready),
    simple_item_flags(ConsequencesState, ConsequencesCould, ConsequencesAlready),
    simple_item_flags(MeasuresState, MeasuresCould, MeasuresAlready),
    qualified_item_flags(MitigationState, AppropriateState, MitigationCould, MitigationAlready),
    count_true([NatureCould, CategoriesCould, ContactCould, ConsequencesCould, MeasuresCould, MitigationCould], CouldCount),
    count_true([NatureAlready, CategoriesAlready, ContactAlready, ConsequencesAlready, MeasuresAlready, MitigationAlready], AlreadyCount).

authority_after_missing([Key|Keys], _, _, missing([Key|Keys])).
authority_after_missing([], Content, CouldCount, Core) :-
    phases_waiting_t(Content, CouldCount, Waiting),
    authority_step_two(Waiting, Content, Core).

phases_waiting_t(content(_, CategoriesState, PossibleState, _, _, _, MitigationState, AppropriateState, PhasesState), CouldCount, Truth) :-
    state_is_t(PhasesState, absent, PhasesAbsent),
    single_item_t(CouldCount, SingleItem),
    waiting_t(CategoriesState, PossibleState, CategoriesWaiting),
    waiting_t(MitigationState, AppropriateState, MitigationWaiting),
    truth_or(CategoriesWaiting, MitigationWaiting, ItemWaiting),
    truth_and(PhasesAbsent, SingleItem, PhasesAbsentSingle),
    truth_and(PhasesAbsentSingle, ItemWaiting, Truth).

authority_step_two(true, _, missing([information_not_possible_to_provide_at_the_same_time])) :-
    implements(eu_reg_2016_679_art_33_4).
authority_step_two(false, Content, Core) :-
    Content = content(_, CategoriesState, PossibleState, _, _, _, MitigationState, AppropriateState, _),
    waiting_t(CategoriesState, PossibleState, PossibleRefers),
    waiting_t(MitigationState, AppropriateState, AppropriateRefers),
    authority_step_three(PossibleRefers, AppropriateRefers, Content, Core).

authority_step_three(true, _, _, refer(categories_and_approximate_numbers_possible, cite(eu_reg_2016_679_art_33_3_a), [inputs_relied_on([categories_and_approximate_numbers_possible - unsure])])) :-
    implements(eu_reg_2016_679_art_33_3_a).
authority_step_three(false, true, content(_, CategoriesState, PossibleState, _, _, _, _, _, _), refer(mitigation_measures_appropriate, cite(eu_reg_2016_679_art_33_3_d), [inputs_relied_on(Pairs)])) :-
    implements(eu_reg_2016_679_art_33_3_d),
    read_pair(CategoriesState, categories_and_approximate_numbers_possible, PossibleState, CategoriesPairs),
    append(CategoriesPairs, [mitigation_measures_appropriate - unsure], Pairs).
authority_step_three(false, false, Content, Core) :-
    implements(eu_reg_2016_679_art_33_3),
    authority_items(Content, Items),
    authority_step_five(Items, Content, Core).

authority_items(content(NatureState, CategoriesState, PossibleState, ContactState, ConsequencesState, MeasuresState, MitigationState, AppropriateState, _), Items) :-
    implements(eu_reg_2016_679_art_33_3),
    state_is_t(NatureState, false, NatureMissing),
    qualified_missing_t(CategoriesState, PossibleState, CategoriesMissing),
    contact_point_missing_t(ContactState, ContactMissing),
    likely_consequences_missing_t(ConsequencesState, ConsequencesMissing),
    state_is_t(MeasuresState, false, MeasuresMissing),
    qualified_missing_t(MitigationState, AppropriateState, MitigationMissing),
    item_if(NatureMissing, nature_of_breach, NatureItems),
    item_if(CategoriesMissing, categories_and_approximate_numbers, CategoriesItems),
    item_if(ContactMissing, contact_point, ContactItems),
    item_if(ConsequencesMissing, likely_consequences, ConsequencesItems),
    item_if(MeasuresMissing, measures_taken_or_proposed, MeasuresItems),
    item_if(MitigationMissing, mitigation_measures, MitigationItems),
    append([NatureItems, CategoriesItems, ContactItems, ConsequencesItems, MeasuresItems, MitigationItems], Items).

authority_step_five([], _, final(all_requirements_met)).
authority_step_five([Item|Items], content(_, CategoriesState, PossibleState, _, _, _, MitigationState, AppropriateState, PhasesState), Core) :-
    implements(eu_reg_2016_679_art_33_4),
    phases_outcome(PhasesState, [Item|Items], CategoriesState, PossibleState, MitigationState, AppropriateState, Core).

phases_outcome(unsure, _, CategoriesState, PossibleState, MitigationState, AppropriateState, refer(information_not_possible_to_provide_at_the_same_time, cite(eu_reg_2016_679_art_33_4), [inputs_relied_on(Pairs)])) :-
    implements(eu_reg_2016_679_art_33_4),
    read_pair(CategoriesState, categories_and_approximate_numbers_possible, PossibleState, CategoriesPairs),
    read_pair(MitigationState, mitigation_measures_appropriate, AppropriateState, MitigationPairs),
    append([CategoriesPairs, MitigationPairs, [information_not_possible_to_provide_at_the_same_time - unsure]], Pairs).
phases_outcome(true, Items, _, _, _, _, final(information_to_follow_in_phases(Items))) :-
    implements(eu_reg_2016_679_art_33_4).
phases_outcome(false, Items, _, _, _, _, final(requirements_not_met(Items))) :-
    implements(eu_reg_2016_679_art_33_3).

data_subject_communication_check(Profile, Result) :-
    gdpr_arts33_34_breach_notification_input_problems(Profile, Problems),
    subject_content_answer(Problems, Profile, Result).

subject_content_answer([Problem|Problems], _, input_problems([Problem|Problems])).
subject_content_answer([], Profile, Result) :-
    breach_key(Profile, BreachKey),
    subject_content_for_breach_key(BreachKey, Profile, Result).

subject_content_for_breach_key(false, _, not_a_personal_data_breach) :-
    implements(eu_reg_2016_679_art_4_12).
subject_content_for_breach_key(BreachKey, Profile, Result) :-
    breach_key_open(BreachKey),
    subject_content_core(Profile, Core),
    apply_breach_key(BreachKey, [], Core, Transformed),
    status_result(Transformed, Result).

subject_content_core(Profile, Core) :-
    implements(eu_reg_2016_679_art_34_2),
    maplist(profile_state(Profile), [mitigation_measures_appropriate, communication_made_without_undue_delay, communication_describes_nature_in_clear_and_plain_language, communication_gives_contact_point, communication_describes_likely_consequences, communication_describes_measures_taken_or_proposed, communication_describes_mitigation_measures], [AppropriateState, DelayState, LanguageState, ContactState, ConsequencesState, MeasuresState, MitigationState]),
    judgement_needed_t(MitigationState, AppropriateNeeded),
    crisp_needed_t(AppropriateState, MitigationNeeded),
    optional_entry(AppropriateNeeded, mitigation_measures_appropriate - AppropriateState, AppropriateEntry),
    optional_entry(MitigationNeeded, communication_describes_mitigation_measures - MitigationState, MitigationEntry),
    append([AppropriateEntry, [communication_made_without_undue_delay - DelayState, communication_describes_nature_in_clear_and_plain_language - LanguageState, communication_gives_contact_point - ContactState, communication_describes_likely_consequences - ConsequencesState, communication_describes_measures_taken_or_proposed - MeasuresState], MitigationEntry], Entries),
    absent_keys(Entries, Missing),
    Communication = communication(AppropriateState, DelayState, LanguageState, ContactState, ConsequencesState, MeasuresState, MitigationState),
    subject_after_missing(Missing, Communication, Core).

subject_after_missing([Key|Keys], _, missing([Key|Keys])).
subject_after_missing([], Communication, Core) :-
    Communication = communication(AppropriateState, DelayState, LanguageState, _, _, _, MitigationState),
    waiting_t(MitigationState, AppropriateState, AppropriateRefers),
    state_is_t(DelayState, unsure, DelayRefers),
    state_is_t(LanguageState, unsure, LanguageRefers),
    subject_step_two(AppropriateRefers, DelayRefers, LanguageRefers, Communication, Core).

subject_step_two(true, _, _, _, refer(mitigation_measures_appropriate, cite(eu_reg_2016_679_art_33_3_d), [inputs_relied_on([mitigation_measures_appropriate - unsure])])) :-
    implements(eu_reg_2016_679_art_33_3_d).
subject_step_two(false, true, _, communication(AppropriateState, _, _, _, _, _, MitigationState), refer(communication_made_without_undue_delay, cite(eu_reg_2016_679_art_34_1), [inputs_relied_on(Pairs)])) :-
    implements(eu_reg_2016_679_art_34_1),
    read_pair(MitigationState, mitigation_measures_appropriate, AppropriateState, AppropriatePairs),
    append(AppropriatePairs, [communication_made_without_undue_delay - unsure], Pairs).
subject_step_two(false, false, true, communication(AppropriateState, DelayState, _, _, _, _, MitigationState), refer(communication_describes_nature_in_clear_and_plain_language, cite(eu_reg_2016_679_art_34_2), [inputs_relied_on(Pairs)])) :-
    implements(eu_reg_2016_679_art_34_2),
    read_pair(MitigationState, mitigation_measures_appropriate, AppropriateState, AppropriatePairs),
    append(AppropriatePairs, [communication_made_without_undue_delay - DelayState, communication_describes_nature_in_clear_and_plain_language - unsure], Pairs).
subject_step_two(false, false, false, Communication, final(Result)) :-
    implements(eu_reg_2016_679_art_34_2),
    subject_items(Communication, Items),
    items_result(Items, Result).

subject_items(communication(AppropriateState, DelayState, LanguageState, ContactState, ConsequencesState, MeasuresState, MitigationState), Items) :-
    implements(eu_reg_2016_679_art_34_2),
    state_is_t(DelayState, false, DelayMissing),
    state_is_t(LanguageState, false, LanguageMissing),
    contact_point_missing_t(ContactState, ContactMissing),
    likely_consequences_missing_t(ConsequencesState, ConsequencesMissing),
    state_is_t(MeasuresState, false, MeasuresMissing),
    qualified_missing_t(MitigationState, AppropriateState, MitigationMissing),
    item_if(DelayMissing, without_undue_delay, DelayItems),
    item_if(LanguageMissing, nature_of_breach_in_clear_and_plain_language, LanguageItems),
    item_if(ContactMissing, contact_point, ContactItems),
    item_if(ConsequencesMissing, likely_consequences, ConsequencesItems),
    item_if(MeasuresMissing, measures_taken_or_proposed, MeasuresItems),
    item_if(MitigationMissing, mitigation_measures, MitigationItems),
    append([DelayItems, LanguageItems, ContactItems, ConsequencesItems, MeasuresItems, MitigationItems], Items).

items_result([], all_requirements_met).
items_result([Item|Items], requirements_not_met([Item|Items])).

decide_breach_notification_verdict(case(Profile, HoursElapsed), breach_notification_verdict_verdict(Verdict, Cites)) :-
    breach_notification_verdict(Profile, HoursElapsed, Verdict, Cites).

breach_notification_verdict_status(Case, Status) :-
    decide_breach_notification_verdict(Case, breach_notification_verdict_verdict(Status, _Cites)).

breach_notification_verdict_checklist(Case, [item(article_33_1_notification, ItemStatus, Cites)]) :-
    decide_breach_notification_verdict(Case, breach_notification_verdict_verdict(Verdict, Cites)),
    checklist_status(Verdict, ItemStatus).

checklist_status(eligible, met).
checklist_status(ineligible, unmet(no_notification_duty)).
checklist_status(not_a_personal_data_breach, unmet(not_a_personal_data_breach)).
checklist_status(notification_requirement_not_met(Requirement), unmet(Requirement)).
checklist_status(indeterminate(Keys), unknown(Keys)).
checklist_status(needs_legal_review(open_textured(Key, _), _), unknown([Key])).
checklist_status(input_problems(Problems), unmet(input_problems(Problems))).

breach_notification_verdict_decision_resolvable(Case) :-
    decide_breach_notification_verdict(Case, _Verdict).

test(a_timely_notification_without_undue_delay_is_eligible) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 72, eligible, [cite(eu_reg_2016_679_art_33_1)]).
test(the_verdict_has_exactly_one_solution) :-
    findall(Verdict - Cites, breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 72, Verdict, Cites), Answers),
    length(Answers, 1).
test(an_unduly_delayed_notification_within_the_period_fails_the_requirement) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, false)], 10, notification_requirement_not_met(without_undue_delay), [cite(eu_reg_2016_679_art_33_1)]).
test(a_late_notification_with_justified_reasons_is_eligible) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_accompanied_by_reasons_for_delay, true), attribute(delay_justified_by_reasons, true)], 73, eligible, [cite(eu_reg_2016_679_art_33_1)]).
test(a_late_notification_without_reasons_fails_the_requirement) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_accompanied_by_reasons_for_delay, false)], 73, notification_requirement_not_met(reasons_for_delay), [cite(eu_reg_2016_679_art_33_1)]).
test(a_late_notification_with_unjustified_reasons_is_referred) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_accompanied_by_reasons_for_delay, true), attribute(delay_justified_by_reasons, false)], 80, Verdict, []),
    Verdict = needs_legal_review(open_textured(delay_justified_by_reasons, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on([hours_elapsed - 80, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - false])]).
test(a_breach_unlikely_to_result_in_risk_is_ineligible) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, true)], 500, ineligible, [cite(eu_reg_2016_679_art_33_1)]).
test(no_personal_data_breach_gives_the_atom) :-
    breach_notification_verdict([attribute(personal_data_breach_occurred, false)], 10, not_a_personal_data_breach, [cite(eu_reg_2016_679_art_4_12)]).
test(an_unsure_breach_key_is_referred) :-
    breach_notification_verdict([attribute(personal_data_breach_occurred, unsure), attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 10, Verdict, []),
    Verdict = needs_legal_review(open_textured(personal_data_breach_occurred, cite(eu_reg_2016_679_art_4_12)), [inputs_relied_on([personal_data_breach_occurred - unsure])]).
test(a_missing_risk_judgement_is_asked_for) :-
    breach_notification_verdict([], 10, indeterminate([breach_unlikely_to_result_in_risk]), []).
test(a_negative_hours_elapsed_is_wrong_type) :-
    breach_notification_verdict([], -1, input_problems([wrong_type(hours_elapsed)]), []).
test(a_defaulted_controller_list_shows_the_default) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, false)], Obligation),
    Obligation = [notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), no_communication_required(cite(eu_reg_2016_679_art_34_1)), inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])].
test(the_order_example_lists_the_public_communication) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, true), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(appropriate_protection_measures_applied_to_affected_data, false), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, false), attribute(communication_would_involve_disproportionate_effort, true)], Obligation),
    Obligation = [notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), public_communication_or_similar_measure(cite(eu_reg_2016_679_art_34_3_c))].
test(the_obligation_has_exactly_one_solution) :-
    findall(Obligation, notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true)], Obligation), Answers),
    length(Answers, 1).
test(a_processor_notifies_the_controller) :-
    notification_obligation([attribute(party_role, processor)], [notify_controller(cite(eu_reg_2016_679_art_33_2))]).
test(an_absent_role_is_asked_for) :-
    notification_obligation([attribute(breach_unlikely_to_result_in_risk, true)], indeterminate([party_role])).
test(an_unsure_risk_refers_with_the_default_pair) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, unsure), attribute(breach_likely_to_result_in_high_risk, false)], Obligation),
    Obligation = needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure, supervisory_authority_decision_on_communication - no_decision])]).
test(a_required_communication_governs) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true), attribute(supervisory_authority_decision_on_communication, required_communication)], [no_notification_required(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), communicate_to_data_subject(cite(eu_reg_2016_679_art_34_4))]).
test(the_reporting_part_for_a_controller) :-
    reporting_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false)], [notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5))]).
test(the_reporting_part_ignores_the_high_risk_key) :-
    reporting_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true)], [no_notification_required(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5))]).
test(the_deadline_crosses_a_month_end) :-
    authority_notification_deadline(date(2025, 10, 31), Deadline, 72),
    Deadline = date(2025, 11, 3).
test(the_deadline_crosses_a_leap_day) :-
    authority_notification_deadline(date(2032, 2, 27), Deadline, 72),
    Deadline = date(2032, 3, 1).
test(the_last_days_of_9999_are_refused) :-
    authority_notification_deadline(date(9999, 12, 29), input_problems([wrong_type(awareness_date)]), 72).
test(the_period_ends_at_the_end_of_the_day) :-
    authority_notification_period_end(date(2025, 12, 30), 23, PeriodEnd),
    PeriodEnd = period_end(date(2026, 1, 2), 24).
test(a_bad_hour_is_wrong_type) :-
    authority_notification_period_end(date(2025, 12, 30), 24, input_problems([wrong_type(awareness_hour)])).
test(the_other_reading_ends_one_hour_earlier) :-
    notification_period_end_other_reading(date(2025, 10, 31), 10, drafters_reading(start_of_hour), PeriodEnd),
    PeriodEnd = period_end(date(2025, 11, 3), 10).
test(the_other_reading_for_hour_zero) :-
    notification_period_end_other_reading(date(2025, 10, 31), 0, drafters_reading(start_of_hour), PeriodEnd),
    PeriodEnd = period_end(date(2025, 11, 2), 24).
test(a_send_in_the_boundary_hour) :-
    notification_timing(date(2026, 1, 10), 10, date(2026, 1, 13), 10, timing_position(within_period, after_period_on_other_reading)).
test(a_send_after_the_boundary_hour) :-
    notification_timing(date(2026, 1, 10), 10, date(2026, 1, 13), 11, timing_position(after_period, same_on_other_reading)).
test(a_send_in_the_hour_of_awareness_is_within) :-
    notification_timing(date(2026, 1, 10), 10, date(2026, 1, 10), 10, timing_position(within_period, same_on_other_reading)).
test(a_send_before_the_awareness_is_contradictory) :-
    notification_timing(date(2026, 1, 10), 10, date(2026, 1, 10), 9, input_problems([contradictory_inputs([awareness_hour, sent_hour])])).
test(a_send_on_an_earlier_day_is_contradictory) :-
    notification_timing(date(2026, 1, 10), 10, date(2026, 1, 9), 23, input_problems([contradictory_inputs([awareness_date, sent_date])])).
test(a_complete_notification_meets_every_requirement) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true)], all_requirements_met).
test(a_missing_item_may_follow_in_phases) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, true)], information_to_follow_in_phases([nature_of_breach])).
test(a_missing_item_asks_for_the_phases_key) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true)], indeterminate([information_not_possible_to_provide_at_the_same_time])).
test(a_complete_communication_meets_every_requirement) :-
    data_subject_communication_check([attribute(communication_made_without_undue_delay, true), attribute(communication_describes_nature_in_clear_and_plain_language, true), attribute(communication_gives_contact_point, true), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, true)], all_requirements_met).
test(a_late_communication_fails_its_requirement) :-
    data_subject_communication_check([attribute(communication_made_without_undue_delay, false), attribute(communication_describes_nature_in_clear_and_plain_language, true), attribute(communication_gives_contact_point, true), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, true)], requirements_not_met([without_undue_delay])).
test(a_malformed_profile_is_refused_by_the_content_check) :-
    data_subject_communication_check(profile, input_problems([wrong_type(profile)])).
test(the_facade_decides_a_case) :-
    breach_notification_verdict_status(case([attribute(breach_unlikely_to_result_in_risk, true)], 1), ineligible).

test(a_timely_notification_is_not_ineligible, fail) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 72, ineligible, _).
