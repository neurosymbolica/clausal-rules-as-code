% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [personal_data_breach_notification_status/3, breach_notification_verdict/4, authority_notification_content_check/3, subscriber_or_user_notification_check/3, authority_notification_period_end/3, notification_period_end_other_reading/4, notification_position/3, authority_and_individual_notification_due/0, authority_notification_due/0, not_applicable/0, eligible/0, ineligible/0, all_requirements_met/0, without_undue_delay/0, reasons_for_delay/0, within_72_hours_where_feasible/0, nature_of_breach/0, consequences_of_breach/0, measures_taken_or_proposed/0, contact_point/0, mitigation_measures_recommendations/0, start_of_hour/0, within_72_hours/0, after_72_hours/0, decide_uk_pecr_breach_notification/2, uk_pecr_breach_notification_status/2, uk_pecr_breach_notification_checklist/2, uk_pecr_breach_notification_decision_resolvable/1, uk_pecr_breach_notification_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [(=)/3]).
:- use_module(library(error), [must_be/2]).
:- use_module(library(clpz)).
:- use_module(library(reif), [if_/3, memberd_t/3]).
:- use_module(clausal_datetime, [timedelta/3, date_add/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__uk_uk_pecr_breach_notification_kernel, [uk_pecr_breach_notification_input_problems/2]).
:- use_module(m__uk_uk_pecr_breach_notification_citations, [implements/1]).

statutory_period(authority_notification, notification_period_hours, cite(uk_si_2003_2426_reg_5a_2)).
statutory_period(authority_notification, notification_period_hours, cite(uk_reg_611_2013_art_2_2)).

uk_pecr_breach_notification_status_values([authority_and_individual_notification_due, authority_notification_due, not_applicable]).

authority_content_row(notification_describes_nature_of_breach, nature_of_breach, cite(uk_si_2003_2426_reg_5a_4_a)).
authority_content_row(notification_describes_consequences_of_breach, consequences_of_breach, cite(uk_si_2003_2426_reg_5a_4_b)).
authority_content_row(notification_describes_measures_taken_or_proposed, measures_taken_or_proposed, cite(uk_si_2003_2426_reg_5a_4_c)).

subscriber_content_row(communication_made_without_undue_delay, without_undue_delay, cite(uk_si_2003_2426_reg_5a_3)).
subscriber_content_row(communication_describes_nature_of_breach, nature_of_breach, cite(uk_si_2003_2426_reg_5a_5_a)).
subscriber_content_row(communication_gives_contact_point, contact_point, cite(uk_si_2003_2426_reg_5a_5_b)).
subscriber_content_row(communication_recommends_mitigation_measures, mitigation_measures_recommendations, cite(uk_si_2003_2426_reg_5a_5_c)).

referral_citation(breach_provider_of_public_electronic_communications_service, cite(uk_si_2003_2426_reg_5a_1)).
referral_citation(personal_data_breach_occurred, cite(uk_si_2003_2426_reg_2_1)).
referral_citation(breach_likely_to_adversely_affect_subscriber_or_user, cite(uk_si_2003_2426_reg_5a_3)).
referral_citation(notification_made_without_undue_delay, cite(uk_si_2003_2426_reg_5a_2)).
referral_citation(delay_justified_by_reasons, cite(uk_si_2003_2426_reg_5a_2)).
referral_citation(communication_made_without_undue_delay, cite(uk_si_2003_2426_reg_5a_3)).

authority_and_individual_notification_due.

authority_notification_due.

not_applicable.

eligible.

ineligible.

all_requirements_met.

without_undue_delay.

reasons_for_delay.

within_72_hours_where_feasible.

nature_of_breach.

consequences_of_breach.

measures_taken_or_proposed.

contact_point.

mitigation_measures_recommendations.

start_of_hour.

within_72_hours.

after_72_hours.

query_keys(status, [breach_provider_of_public_electronic_communications_service, personal_data_breach_occurred, authority_required_individual_notification, breach_likely_to_adversely_affect_subscriber_or_user, protection_measures_demonstrated_to_authority]).
query_keys(verdict(_Hours), [breach_provider_of_public_electronic_communications_service, personal_data_breach_occurred, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, delay_justified_by_reasons]).
query_keys(authority_content, [notification_describes_nature_of_breach, notification_describes_consequences_of_breach, notification_describes_measures_taken_or_proposed]).
query_keys(subscriber_content, [communication_made_without_undue_delay, communication_describes_nature_of_breach, communication_gives_contact_point, communication_recommends_mitigation_measures]).

query_pair_prefix(status, []).
query_pair_prefix(verdict(Hours), [hours_elapsed - Hours]).
query_pair_prefix(authority_content, []).
query_pair_prefix(subscriber_content, []).

personal_data_breach_notification_status(Profile, Result, Citations) :-
    uk_pecr_breach_notification_input_problems(Profile, Problems),
    profile_answer(Problems, status, Profile, Result, Citations).

breach_notification_verdict(Profile, Hours, Verdict, Cites) :-
    uk_pecr_breach_notification_input_problems(Profile, ProfileProblems),
    hours_problems(Hours, HoursProblems),
    append(ProfileProblems, HoursProblems, Problems),
    profile_answer(Problems, verdict(Hours), Profile, Verdict, Cites).

authority_notification_content_check(Profile, Result, Citations) :-
    uk_pecr_breach_notification_input_problems(Profile, Problems),
    profile_answer(Problems, authority_content, Profile, Result, Citations).

subscriber_or_user_notification_check(Profile, Result, Citations) :-
    uk_pecr_breach_notification_input_problems(Profile, Problems),
    profile_answer(Problems, subscriber_content, Profile, Result, Citations).

profile_answer([], Query, Profile, Result, Citations) :-
    resolve(Query, Profile, Result, Citations).
profile_answer([Problem|Problems], _Query, _Profile, input_problems([Problem|Problems]), []).

resolve(Query, Profile, Result, Citations) :-
    query_keys(Query, ProfileKeys),
    key_states(ProfileKeys, Profile, States),
    findall(Answer, completion_answer(Query, States, Answer), Answers),
    sort(Answers, DistinctAnswers),
    settled_or_open(DistinctAnswers, Query, States, Profile, Result, Citations).

completion_answer(Query, States, Answer) :-
    completion(States, Completion),
    admissible(Completion),
    complete_answer(Query, Completion, Answer).

key_states([], _Profile, []).
key_states([ProfileKey|ProfileKeys], Profile, [ProfileKey - State|States]) :-
    key_state(Profile, ProfileKey, State),
    key_states(ProfileKeys, Profile, States).

key_state(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).
key_state(Profile, ProfileKey, State) :-
    profile_get(Profile, ProfileKey, Value),
    value_state(Value, State).

value_state(true, given(true)).
value_state(false, given(false)).
value_state(unsure, unsure).

completion([], []).
completion([ProfileKey - State|States], [ProfileKey - Value|Values]) :-
    state_value(State, Value),
    completion(States, Values).

state_value(given(Value), Value).
state_value(absent, true).
state_value(absent, false).
state_value(unsure, true).
state_value(unsure, false).

admissible(Completion) :-
    contradictory_t(Completion, false).

contradictory_t(Completion, Truth) :-
    implements(uk_si_2003_2426_reg_5a_3a),
    memberd_t(delay_justified_by_reasons - true, Completion, JustifiedTrue),
    memberd_t(notification_accompanied_by_reasons_for_delay - false, Completion, ReasonsFalse),
    both_true(JustifiedTrue, ReasonsFalse, Truth).

both_true(true, Truth, Truth).
both_true(false, _Other, false).

settled_or_open([answer(Result, Citations)], _Query, _States, _Profile, Result, Citations).
settled_or_open([_First, _Second|_Others], Query, States, Profile, Result, []) :-
    open_answer(Query, States, Profile, Result).

open_answer(Query, States, Profile, Result) :-
    findall(ProfileKey, member(ProfileKey - absent, States), AbsentKeys),
    first_key_that_matters(AbsentKeys, Query, States, Found),
    missing_or_referral(Found, Query, States, Profile, Result).

missing_or_referral(found(ProfileKey), _Query, _States, _Profile, indeterminate([ProfileKey])).
missing_or_referral(none, Query, States, Profile, needs_legal_review(open_textured(ProfileKey, Citation), [inputs_relied_on(Pairs)])) :-
    findall(UnsureKey, member(UnsureKey - unsure, States), UnsureKeys),
    first_key_that_matters(UnsureKeys, Query, States, found(ProfileKey)),
    referral_citation(ProfileKey, Citation),
    relied_pairs(Query, Profile, Pairs).

first_key_that_matters([], _Query, _States, none).
first_key_that_matters([ProfileKey|ProfileKeys], Query, States, Found) :-
    key_matters_t(Query, States, ProfileKey, Matters),
    first_key_step(Matters, ProfileKey, ProfileKeys, Query, States, Found).

first_key_step(true, ProfileKey, _ProfileKeys, _Query, _States, found(ProfileKey)).
first_key_step(false, _ProfileKey, ProfileKeys, Query, States, Found) :-
    first_key_that_matters(ProfileKeys, Query, States, Found).

key_matters_t(Query, States, ProfileKey, Truth) :-
    findall(Differs, pair_differs(Query, States, ProfileKey, Differs), DifferenceTruths),
    memberd_t(true, DifferenceTruths, Truth).

pair_differs(Query, States, ProfileKey, Differs) :-
    replace_pair_value(States, ProfileKey, given(true), StatesTrue),
    completion(StatesTrue, CompletionTrue),
    replace_pair_value(CompletionTrue, ProfileKey, false, CompletionFalse),
    admissible(CompletionTrue),
    admissible(CompletionFalse),
    complete_answer(Query, CompletionTrue, AnswerTrue),
    complete_answer(Query, CompletionFalse, AnswerFalse),
    answers_differ_t(AnswerTrue, AnswerFalse, Differs).

replace_pair_value([], _ProfileKey, _NewValue, []).
replace_pair_value([CurrentKey - OldValue|Pairs], ProfileKey, NewValue, [CurrentKey - ChosenValue|ChosenPairs]) :-
    if_(CurrentKey = ProfileKey, ChosenValue = NewValue, ChosenValue = OldValue),
    replace_pair_value(Pairs, ProfileKey, NewValue, ChosenPairs).

answers_differ_t(First, Second, false) :-
    First == Second.
answers_differ_t(First, Second, true) :-
    First \== Second.

relied_pairs(Query, Profile, Pairs) :-
    query_keys(Query, ProfileKeys),
    query_pair_prefix(Query, Prefix),
    findall(ProfileKey - Value, present_value(Profile, ProfileKeys, ProfileKey, Value), PresentPairs),
    append(Prefix, PresentPairs, Pairs).

present_value(Profile, ProfileKeys, ProfileKey, Value) :-
    member(ProfileKey, ProfileKeys),
    profile_get(Profile, ProfileKey, Value).

complete_answer(status, Completion, Answer) :-
    status_answer(Completion, Answer).
complete_answer(verdict(Hours), Completion, Answer) :-
    verdict_answer(Completion, Hours, Answer).
complete_answer(authority_content, Completion, Answer) :-
    authority_content_answer(Completion, Answer).
complete_answer(subscriber_content, Completion, Answer) :-
    subscriber_content_answer(Completion, Answer).

service_provider_t(Completion, Value) :-
    implements(uk_si_2003_2426_reg_5a_1),
    implements(uk_si_2003_2426_reg_5_1),
    member(breach_provider_of_public_electronic_communications_service - Value, Completion).

personal_data_breach_t(Completion, Value) :-
    implements(uk_si_2003_2426_reg_2_1_personal_data_breach),
    member(personal_data_breach_occurred - Value, Completion).

duty_arises_t(Completion, Truth) :-
    implements(uk_si_2003_2426_reg_5a_2),
    implements(uk_si_2003_2426_reg_2_1_commission),
    service_provider_t(Completion, Provider),
    personal_data_breach_t(Completion, Breach),
    both_true(Provider, Breach, Truth).

status_answer(Completion, answer(not_applicable, [cite(uk_si_2003_2426_reg_5a_2)])) :-
    implements(uk_si_2003_2426_reg_5a_2),
    duty_arises_t(Completion, false).
status_answer(Completion, answer(authority_and_individual_notification_due, [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3)])) :-
    implements(uk_si_2003_2426_reg_5a_3),
    duty_arises_t(Completion, true),
    individual_notification_due_t(Completion, true).
status_answer(Completion, answer(authority_notification_due, [cite(uk_si_2003_2426_reg_5a_2)])) :-
    implements(uk_reg_611_2013_art_2_1),
    duty_arises_t(Completion, true),
    individual_notification_due_t(Completion, false).

individual_notification_due_t(Completion, true) :-
    implements(uk_si_2003_2426_reg_5a_7),
    member(authority_required_individual_notification - true, Completion).
individual_notification_due_t(Completion, IsDue) :-
    implements(uk_si_2003_2426_reg_5a_3),
    implements(uk_si_2003_2426_reg_2_1_subscriber),
    implements(uk_si_2003_2426_reg_2_1_user),
    member(authority_required_individual_notification - false, Completion),
    member(breach_likely_to_adversely_affect_subscriber_or_user - Likely, Completion),
    likely_effect_due(Likely, Completion, IsDue).

likely_effect_due(false, _Completion, false) :-
    implements(uk_si_2003_2426_reg_5a_3).
likely_effect_due(true, Completion, IsDue) :-
    implements(uk_si_2003_2426_reg_5a_6),
    implements(uk_si_2003_2426_reg_5a_6_a),
    implements(uk_si_2003_2426_reg_5a_6_b),
    member(protection_measures_demonstrated_to_authority - Protected, Completion),
    protection_exception(Protected, IsDue).

protection_exception(true, false).
protection_exception(false, true).

verdict_answer(Completion, _Hours, answer(ineligible, [cite(uk_si_2003_2426_reg_5a_2)])) :-
    implements(uk_si_2003_2426_reg_5a_2),
    duty_arises_t(Completion, false).
verdict_answer(Completion, Hours, Answer) :-
    implements(uk_si_2003_2426_reg_5a_2),
    duty_arises_t(Completion, true),
    timing_answer(Completion, Hours, Answer).

timing_answer(Completion, Hours, answer(eligible, [cite(uk_si_2003_2426_reg_5a_2)])) :-
    implements(uk_si_2003_2426_reg_5a_2),
    Hours #< 73,
    member(notification_made_without_undue_delay - true, Completion).
timing_answer(Completion, Hours, answer(notification_requirement_not_met(without_undue_delay), [cite(uk_si_2003_2426_reg_5a_2)])) :-
    implements(uk_si_2003_2426_reg_5a_2),
    Hours #< 73,
    member(notification_made_without_undue_delay - false, Completion).
timing_answer(Completion, Hours, answer(notification_requirement_not_met(reasons_for_delay), [cite(uk_si_2003_2426_reg_5a_3a)])) :-
    implements(uk_si_2003_2426_reg_5a_3a),
    Hours #> 72,
    member(notification_accompanied_by_reasons_for_delay - false, Completion).
timing_answer(Completion, Hours, answer(eligible, [cite(uk_si_2003_2426_reg_5a_2)])) :-
    implements(uk_si_2003_2426_reg_5a_2),
    Hours #> 72,
    member(notification_accompanied_by_reasons_for_delay - true, Completion),
    member(delay_justified_by_reasons - true, Completion).
timing_answer(Completion, Hours, answer(notification_requirement_not_met(within_72_hours_where_feasible), [cite(uk_si_2003_2426_reg_5a_2)])) :-
    implements(uk_si_2003_2426_reg_5a_2),
    Hours #> 72,
    member(notification_accompanied_by_reasons_for_delay - true, Completion),
    member(delay_justified_by_reasons - false, Completion).

authority_content_answer(Completion, answer(Result, [cite(uk_si_2003_2426_reg_5a_4)])) :-
    implements(uk_si_2003_2426_reg_5a_4),
    implements(uk_reg_611_2013_art_2_3),
    findall(ProfileKey - ItemName, authority_content_row(ProfileKey, ItemName, _Citation), RequirementRows),
    unmet_items(RequirementRows, Completion, ItemNames),
    items_result(ItemNames, Result).

subscriber_content_answer(Completion, answer(Result, [cite(uk_si_2003_2426_reg_5a_3), cite(uk_si_2003_2426_reg_5a_5)])) :-
    implements(uk_si_2003_2426_reg_5a_5),
    findall(ProfileKey - ItemName, subscriber_content_row(ProfileKey, ItemName, _Citation), RequirementRows),
    unmet_items(RequirementRows, Completion, ItemNames),
    items_result(ItemNames, Result).

unmet_items([], _Completion, []).
unmet_items([ProfileKey - ItemName|RequirementRows], Completion, ItemNames) :-
    member(ProfileKey - Value, Completion),
    item_gap(Value, ItemName, ItemGap),
    unmet_items(RequirementRows, Completion, LaterItemNames),
    append(ItemGap, LaterItemNames, ItemNames).

item_gap(true, _ItemName, []).
item_gap(false, ItemName, [ItemName]).

items_result([], all_requirements_met).
items_result([ItemName|ItemNames], requirements_not_met([ItemName|ItemNames])).

hours_problems(Hours, Problems) :-
    non_negative_integer_t(Hours, WellFormed),
    hours_problem_list(WellFormed, Problems).

hours_problem_list(true, []).
hours_problem_list(false, [wrong_type(hours_elapsed)]).

non_negative_integer_t(Number, false) :-
    var(Number).
non_negative_integer_t(Number, Truth) :-
    nonvar(Number),
    catch(integer_sign_t(Number, Truth), _Error, Truth = false).

integer_sign_t(Number, Truth) :-
    must_be(integer, Number),
    sign_truth(Number, Truth).

sign_truth(Number, true) :-
    Number #>= 0.
sign_truth(Number, false) :-
    Number #< 0.

period_argument_problems(Aware, AwarenessHour, Problems) :-
    awareness_date_t(Aware, DateWellFormed),
    awareness_hour_t(AwarenessHour, HourWellFormed),
    argument_problem_list(DateWellFormed, HourWellFormed, Problems).

argument_problem_list(true, true, []).
argument_problem_list(true, false, [wrong_type(awareness_hour)]).
argument_problem_list(false, true, [wrong_type(awareness_date)]).
argument_problem_list(false, false, [wrong_type(awareness_date), wrong_type(awareness_hour)]).

awareness_hour_t(AwarenessHour, false) :-
    var(AwarenessHour).
awareness_hour_t(AwarenessHour, Truth) :-
    nonvar(AwarenessHour),
    catch(clock_hour_t(AwarenessHour, Truth), _Error, Truth = false).

clock_hour_t(AwarenessHour, Truth) :-
    must_be(integer, AwarenessHour),
    clock_hour_range_t(AwarenessHour, Truth).

clock_hour_range_t(AwarenessHour, false) :-
    AwarenessHour #< 0.
clock_hour_range_t(AwarenessHour, false) :-
    AwarenessHour #>= 24.
clock_hour_range_t(AwarenessHour, true) :-
    AwarenessHour #>= 0,
    AwarenessHour #< 24.

awareness_date_t(Aware, false) :-
    var(Aware).
awareness_date_t(Aware, Truth) :-
    nonvar(Aware),
    catch(awareness_date_check(Aware, Truth), _Error, Truth = false).

awareness_date_check(Aware, false) :-
    term_variables(Aware, [_|_]).
awareness_date_check(Aware, Truth) :-
    term_variables(Aware, []),
    date_shape_t(Aware, Truth).

date_shape_t(Aware, Truth) :-
    Aware = date(CalendarYear, Month, MonthDay),
    must_be(integer, CalendarYear),
    must_be(integer, Month),
    must_be(integer, MonthDay),
    calendar_day_t(CalendarYear, Month, MonthDay, Truth).
date_shape_t(Aware, false) :-
    Aware \= date(_, _, _).

calendar_day_t(CalendarYear, _Month, _MonthDay, false) :-
    CalendarYear #< 1.
calendar_day_t(CalendarYear, _Month, _MonthDay, false) :-
    CalendarYear #> 9999.
calendar_day_t(CalendarYear, Month, _MonthDay, false) :-
    CalendarYear #>= 1,
    CalendarYear #< 10000,
    Month #< 1.
calendar_day_t(CalendarYear, Month, _MonthDay, false) :-
    CalendarYear #>= 1,
    CalendarYear #< 10000,
    Month #> 12.
calendar_day_t(CalendarYear, Month, MonthDay, Truth) :-
    CalendarYear #>= 1,
    CalendarYear #< 10000,
    Month #>= 1,
    Month #< 13,
    month_length(CalendarYear, Month, LastDay),
    day_of_month_t(CalendarYear, Month, MonthDay, LastDay, Truth).

day_of_month_t(_CalendarYear, _Month, MonthDay, _LastDay, false) :-
    MonthDay #< 1.
day_of_month_t(_CalendarYear, _Month, MonthDay, LastDay, false) :-
    MonthDay #> LastDay.
day_of_month_t(CalendarYear, Month, MonthDay, LastDay, Truth) :-
    MonthDay #>= 1,
    MonthDay #=< LastDay,
    range_end_t(CalendarYear, Month, MonthDay, Truth).

range_end_t(9999, 12, MonthDay, false) :-
    MonthDay #>= 29.
range_end_t(9999, 12, MonthDay, true) :-
    MonthDay #< 29.
range_end_t(9999, Month, _MonthDay, true) :-
    Month #< 12.
range_end_t(CalendarYear, _Month, _MonthDay, true) :-
    CalendarYear #< 9999.

month_length(CalendarYear, 2, LastDay) :-
    leap_year_t(CalendarYear, IsLeap),
    february_length(IsLeap, LastDay).
month_length(_CalendarYear, Month, 31) :-
    member(Month, [1, 3, 5, 7, 8, 10, 12]).
month_length(_CalendarYear, Month, 30) :-
    member(Month, [4, 6, 9, 11]).

february_length(true, 29).
february_length(false, 28).

leap_year_t(CalendarYear, true) :-
    CalendarYear mod 400 #= 0.
leap_year_t(CalendarYear, false) :-
    CalendarYear mod 100 #= 0,
    CalendarYear mod 400 #\= 0.
leap_year_t(CalendarYear, true) :-
    CalendarYear mod 4 #= 0,
    CalendarYear mod 100 #\= 0.
leap_year_t(CalendarYear, false) :-
    CalendarYear mod 4 #\= 0.

period_calendar_days(DayCount) :-
    implements(eu_reg_1971_1182_art_3_3),
    implements(eu_reg_1971_1182_art_3_4),
    DayCount #= 72 // 24.

end_of_awareness_hour(AwarenessHour, EndHour) :-
    implements(eu_reg_1971_1182_art_3_1),
    implements(eu_reg_1971_1182_art_3_2),
    implements(eu_reg_1971_1182_art_3_2_a),
    EndHour #= AwarenessHour + 1.

days_after(Aware, DayCount, LaterDay) :-
    timedelta(DayCount, 0, Shift),
    date_add(Aware, Shift, LaterDay).

authority_notification_period_end(Aware, AwarenessHour, PeriodEnd) :-
    period_argument_problems(Aware, AwarenessHour, Problems),
    own_period_end(Problems, Aware, AwarenessHour, PeriodEnd).

own_period_end([], Aware, AwarenessHour, period_end(EndDay, EndHour)) :-
    implements(uk_si_2003_2426_reg_5a_2),
    implements(uk_reg_611_2013_art_2_2),
    period_calendar_days(DayCount),
    days_after(Aware, DayCount, EndDay),
    end_of_awareness_hour(AwarenessHour, EndHour).
own_period_end([Problem|Problems], _Aware, _AwarenessHour, input_problems([Problem|Problems])).

notification_period_end_other_reading(Aware, AwarenessHour, drafters_reading(start_of_hour), PeriodEnd) :-
    period_argument_problems(Aware, AwarenessHour, Problems),
    other_period_end(Problems, Aware, AwarenessHour, PeriodEnd).

other_period_end([], Aware, AwarenessHour, period_end(EndDay, AwarenessHour)) :-
    implements(uk_si_2003_2426_reg_5a_2),
    AwarenessHour #>= 1,
    period_calendar_days(DayCount),
    days_after(Aware, DayCount, EndDay).
other_period_end([], Aware, 0, period_end(EndDay, EndHour)) :-
    implements(uk_si_2003_2426_reg_5a_2),
    period_calendar_days(DayCount),
    EarlierDayCount #= DayCount - 1,
    days_after(Aware, EarlierDayCount, EndDay),
    EndHour #= 24.
other_period_end([Problem|Problems], _Aware, _AwarenessHour, input_problems([Problem|Problems])).

notification_position(Hours, Position, Citations) :-
    hours_problems(Hours, Problems),
    position_answer(Problems, Hours, Position, Citations).

position_answer([], Hours, within_72_hours, [cite(uk_si_2003_2426_reg_5a_2)]) :-
    implements(uk_si_2003_2426_reg_5a_2),
    Hours #< 73.
position_answer([], Hours, after_72_hours, [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3a)]) :-
    implements(uk_si_2003_2426_reg_5a_3a),
    Hours #> 72.
position_answer([Problem|Problems], _Hours, input_problems([Problem|Problems]), []).

decide_uk_pecr_breach_notification(Profile, uk_pecr_breach_notification_verdict(Status, Citations)) :-
    personal_data_breach_notification_status(Profile, Status, Citations).

uk_pecr_breach_notification_status(Profile, Status) :-
    decide_uk_pecr_breach_notification(Profile, uk_pecr_breach_notification_verdict(Status, _Citations)).

uk_pecr_breach_notification_checklist(Profile, Items) :-
    uk_pecr_breach_notification_input_problems(Profile, []),
    findall(item(ProfileKey, Status, Citation), checklist_row(Profile, ProfileKey, Status, Citation), Items).

checklist_row(Profile, ProfileKey, Status, Citation) :-
    implements(uk_si_2003_2426_reg_5a_4),
    authority_content_row(ProfileKey, ItemName, Citation),
    key_state(Profile, ProfileKey, State),
    checklist_status(State, ProfileKey, ItemName, Status).
checklist_row(Profile, ProfileKey, Status, Citation) :-
    implements(uk_si_2003_2426_reg_5a_5),
    subscriber_content_row(ProfileKey, ItemName, Citation),
    key_state(Profile, ProfileKey, State),
    checklist_status(State, ProfileKey, ItemName, Status).

checklist_status(given(true), _ProfileKey, _ItemName, met).
checklist_status(given(false), _ProfileKey, ItemName, unmet(ItemName)).
checklist_status(absent, ProfileKey, _ItemName, unknown([ProfileKey])).
checklist_status(unsure, ProfileKey, _ItemName, unknown([ProfileKey])).

uk_pecr_breach_notification_decision_resolvable(Profile) :-
    decide_uk_pecr_breach_notification(Profile, _Verdict).

test(the_period_row_carries_its_citation) :-
    statutory_period(authority_notification, notification_period_hours, cite(uk_si_2003_2426_reg_5a_2)).
test(status_likely_effect_without_protection_owes_both) :-
    personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, false), attribute(breach_likely_to_adversely_affect_subscriber_or_user, true), attribute(protection_measures_demonstrated_to_authority, false)], authority_and_individual_notification_due, [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3)]).
test(status_protection_demonstrated_owes_the_commission_only) :-
    personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, false), attribute(breach_likely_to_adversely_affect_subscriber_or_user, true), attribute(protection_measures_demonstrated_to_authority, true)], authority_notification_due, [cite(uk_si_2003_2426_reg_5a_2)]).
test(status_commission_requirement_settles_both) :-
    personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, true)], authority_and_individual_notification_due, _).
test(status_not_a_provider_is_settled_not_applicable) :-
    personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, false)], not_applicable, [cite(uk_si_2003_2426_reg_5a_2)]).
test(status_names_the_first_missing_key) :-
    personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true)], indeterminate([authority_required_individual_notification]), []).
test(status_refers_an_unsure_provider) :-
    personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, unsure), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, false), attribute(breach_likely_to_adversely_affect_subscriber_or_user, false), attribute(protection_measures_demonstrated_to_authority, false)], needs_legal_review(open_textured(breach_provider_of_public_electronic_communications_service, cite(uk_si_2003_2426_reg_5a_1)), [inputs_relied_on([breach_provider_of_public_electronic_communications_service - unsure, personal_data_breach_occurred - true, authority_required_individual_notification - false, breach_likely_to_adversely_affect_subscriber_or_user - false, protection_measures_demonstrated_to_authority - false])]), []).
test(status_has_exactly_one_answer) :-
    findall(Result - Citations, personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, true)], Result, Citations), Answers),
    length(Answers, 1).
test(status_refuses_a_bad_profile) :-
    personal_data_breach_notification_status(profile, input_problems([wrong_type(profile)]), []).
test(verdict_seventy_two_hours_without_undue_delay_is_eligible) :-
    breach_notification_verdict([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_made_without_undue_delay, true)], 72, eligible, [cite(uk_si_2003_2426_reg_5a_2)]).
test(verdict_seventy_three_hours_without_reasons) :-
    breach_notification_verdict([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_accompanied_by_reasons_for_delay, false)], 73, notification_requirement_not_met(reasons_for_delay), [cite(uk_si_2003_2426_reg_5a_3a)]).
test(verdict_unjustified_reasons) :-
    breach_notification_verdict([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_accompanied_by_reasons_for_delay, true), attribute(delay_justified_by_reasons, false)], 90, notification_requirement_not_met(within_72_hours_where_feasible), [cite(uk_si_2003_2426_reg_5a_2)]).
test(verdict_justified_reasons_settle_absent_reasons) :-
    breach_notification_verdict([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(delay_justified_by_reasons, true)], 80, eligible, [cite(uk_si_2003_2426_reg_5a_2)]).
test(verdict_late_names_the_reasons_key) :-
    breach_notification_verdict([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true)], 80, indeterminate([notification_accompanied_by_reasons_for_delay]), []).
test(verdict_refers_unsure_undue_delay) :-
    breach_notification_verdict([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_made_without_undue_delay, unsure)], 10, needs_legal_review(open_textured(notification_made_without_undue_delay, cite(uk_si_2003_2426_reg_5a_2)), [inputs_relied_on([hours_elapsed - 10, breach_provider_of_public_electronic_communications_service - true, personal_data_breach_occurred - true, notification_made_without_undue_delay - unsure])]), []).
test(verdict_no_breach_is_ineligible) :-
    breach_notification_verdict([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, false)], 100, ineligible, [cite(uk_si_2003_2426_reg_5a_2)]).
test(verdict_refuses_a_negative_hour_count) :-
    breach_notification_verdict([], -1, input_problems([wrong_type(hours_elapsed)]), []).
test(verdict_refuses_a_fraction_term_hour_count) :-
    breach_notification_verdict([], 144/2, input_problems([wrong_type(hours_elapsed)]), []).
test(verdict_lists_profile_problems_first) :-
    breach_notification_verdict(profile, Hours, input_problems([wrong_type(profile), wrong_type(hours_elapsed)]), []),
    var(Hours).
test(verdict_has_exactly_one_answer) :-
    findall(Verdict - Cites, breach_notification_verdict([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(delay_justified_by_reasons, true)], 80, Verdict, Cites), Answers),
    length(Answers, 1).
test(content_lists_missing_items_in_order) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, true), attribute(notification_describes_consequences_of_breach, false), attribute(notification_describes_measures_taken_or_proposed, false)], requirements_not_met([consequences_of_breach, measures_taken_or_proposed]), [cite(uk_si_2003_2426_reg_5a_4)]).
test(content_empty_profile_names_the_first_key) :-
    authority_notification_content_check([], indeterminate([notification_describes_nature_of_breach]), []).
test(subscriber_all_met) :-
    subscriber_or_user_notification_check([attribute(communication_made_without_undue_delay, true), attribute(communication_describes_nature_of_breach, true), attribute(communication_gives_contact_point, true), attribute(communication_recommends_mitigation_measures, true)], all_requirements_met, [cite(uk_si_2003_2426_reg_5a_3), cite(uk_si_2003_2426_reg_5a_5)]).
test(subscriber_refers_unsure_timing) :-
    subscriber_or_user_notification_check([attribute(communication_made_without_undue_delay, unsure), attribute(communication_describes_nature_of_breach, true), attribute(communication_gives_contact_point, true), attribute(communication_recommends_mitigation_measures, true)], needs_legal_review(open_textured(communication_made_without_undue_delay, cite(uk_si_2003_2426_reg_5a_3)), [inputs_relied_on([communication_made_without_undue_delay - unsure, communication_describes_nature_of_breach - true, communication_gives_contact_point - true, communication_recommends_mitigation_measures - true])]), []).
test(own_end_is_the_end_of_the_hour_three_days_later) :-
    authority_notification_period_end(date(2026, 12, 1), 10, period_end(date(2026, 12, 4), 11)).
test(own_end_crosses_a_leap_day) :-
    authority_notification_period_end(date(2028, 2, 27), 23, period_end(date(2028, 3, 1), 24)).
test(own_end_on_the_last_real_day) :-
    authority_notification_period_end(date(9999, 12, 28), 5, period_end(date(9999, 12, 31), 6)).
test(own_end_refuses_the_last_three_days) :-
    authority_notification_period_end(date(9999, 12, 29), 5, input_problems([wrong_type(awareness_date)])).
test(own_end_refuses_both_arguments) :-
    authority_notification_period_end(date(2026, 2, 30), 24, input_problems([wrong_type(awareness_date), wrong_type(awareness_hour)])).
test(own_end_refuses_a_non_leap_february_twenty_ninth) :-
    authority_notification_period_end(date(2100, 2, 29), 0, input_problems([wrong_type(awareness_date)])).
test(own_end_refuses_year_zero) :-
    authority_notification_period_end(date(0, 1, 1), 0, input_problems([wrong_type(awareness_date)])).
test(own_end_accepts_a_leap_century) :-
    authority_notification_period_end(date(2000, 2, 29), 0, period_end(date(2000, 3, 3), 1)).
test(own_end_has_exactly_one_answer) :-
    findall(PeriodEnd, authority_notification_period_end(date(2026, 12, 1), 10, PeriodEnd), Answers),
    length(Answers, 1).
test(other_reading_is_one_hour_earlier) :-
    notification_period_end_other_reading(date(2026, 12, 1), 10, drafters_reading(start_of_hour), period_end(date(2026, 12, 4), 10)).
test(other_reading_hour_zero_ends_the_second_day) :-
    notification_period_end_other_reading(date(2026, 12, 31), 0, drafters_reading(start_of_hour), period_end(date(2027, 1, 2), 24)).
test(other_reading_refuses_the_last_three_days_at_hour_zero) :-
    notification_period_end_other_reading(date(9999, 12, 30), 0, drafters_reading(start_of_hour), input_problems([wrong_type(awareness_date)])).
test(other_reading_refuses_an_unbound_hour) :-
    notification_period_end_other_reading(date(2026, 12, 1), _Hour, drafters_reading(start_of_hour), input_problems([wrong_type(awareness_hour)])).
test(position_seventy_two_is_within) :-
    notification_position(72, within_72_hours, [cite(uk_si_2003_2426_reg_5a_2)]).
test(position_seventy_three_is_after) :-
    notification_position(73, after_72_hours, [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3a)]).
test(position_has_no_upper_bound) :-
    notification_position(100001, after_72_hours, _).
test(position_refuses_an_atom) :-
    notification_position(soon, input_problems([wrong_type(hours_elapsed)]), []).
test(position_has_exactly_one_answer) :-
    findall(Position - Citations, notification_position(0, Position, Citations), Answers),
    Answers == [within_72_hours - [cite(uk_si_2003_2426_reg_5a_2)]].
test(checklist_reads_each_requirement) :-
    uk_pecr_breach_notification_checklist([attribute(notification_describes_nature_of_breach, false)], [item(notification_describes_nature_of_breach, unmet(nature_of_breach), cite(uk_si_2003_2426_reg_5a_4_a))|_]).
test(facade_projects_the_status) :-
    uk_pecr_breach_notification_status([attribute(personal_data_breach_occurred, false)], not_applicable).

test(status_protection_demonstrated_is_not_both, fail) :-
    personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, false), attribute(breach_likely_to_adversely_affect_subscriber_or_user, true), attribute(protection_measures_demonstrated_to_authority, true)], authority_and_individual_notification_due, _).
test(verdict_seventy_three_hours_without_reasons_is_not_eligible, fail) :-
    breach_notification_verdict([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_accompanied_by_reasons_for_delay, false)], 73, eligible, _).
test(content_one_false_item_settles_with_absent_keys, fail) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false)], all_requirements_met, _).
test(position_seventy_three_is_not_within, fail) :-
    notification_position(73, within_72_hours, _).
