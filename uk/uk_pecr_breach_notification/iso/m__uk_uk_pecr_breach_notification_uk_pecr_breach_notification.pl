% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [decide_uk_pecr_breach_notification/2, uk_pecr_breach_notification_status/2, uk_pecr_breach_notification_checklist/2, uk_pecr_breach_notification_decision_resolvable/1, uk_pecr_breach_notification_status_values/1, personal_data_breach_notification_status/3, breach_notification_verdict/4, authority_notification_content_check/3, subscriber_or_user_notification_check/3, authority_notification_period_end/3, notification_period_end_other_reading/4, authority_and_individual_notification_due/0, authority_notification_due/0, not_applicable/0, eligible/0, ineligible/0, all_requirements_met/0, without_undue_delay/0, reasons_for_delay/0, within_72_hours_where_feasible/0, nature_of_breach/0, consequences_of_breach/0, measures_taken_or_proposed/0, contact_point/0, mitigation_measures_recommendations/0, start_of_hour/0, notification_requirement_not_met/1, requirements_not_met/1, period_end/2, drafters_reading/1, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, input_problems/1, contradictory_inputs/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_values/2]).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(library(clpz)).
:- use_module(clausal_datetime, [timedelta/3, date_add/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__uk_uk_pecr_breach_notification_kernel, [uk_pecr_breach_notification_input_problems/2]).
:- use_module(m__uk_uk_pecr_breach_notification_citations, [implements/1]).

uk_pecr_breach_notification_status_values([authority_and_individual_notification_due, authority_notification_due, not_applicable]).

authority_content_requirement(nature_of_breach, notification_describes_nature_of_breach, cite(uk_si_2003_2426_reg_5a_4_a)).
authority_content_requirement(consequences_of_breach, notification_describes_consequences_of_breach, cite(uk_si_2003_2426_reg_5a_4_b)).
authority_content_requirement(measures_taken_or_proposed, notification_describes_measures_taken_or_proposed, cite(uk_si_2003_2426_reg_5a_4_c)).

subscriber_requirement(without_undue_delay, communication_made_without_undue_delay, cite(uk_si_2003_2426_reg_5a_3)).
subscriber_requirement(nature_of_breach, communication_describes_nature_of_breach, cite(uk_si_2003_2426_reg_5a_5_a)).
subscriber_requirement(contact_point, communication_gives_contact_point, cite(uk_si_2003_2426_reg_5a_5_b)).
subscriber_requirement(mitigation_measures_recommendations, communication_recommends_mitigation_measures, cite(uk_si_2003_2426_reg_5a_5_c)).

referral_citation(breach_provider_of_public_electronic_communications_service, cite(uk_si_2003_2426_reg_5a_1)).
referral_citation(personal_data_breach_occurred, cite(uk_si_2003_2426_reg_2_1)).
referral_citation(breach_likely_to_adversely_affect_subscriber_or_user, cite(uk_si_2003_2426_reg_5a_3)).
referral_citation(notification_made_without_undue_delay, cite(uk_si_2003_2426_reg_5a_2)).
referral_citation(delay_justified_by_reasons, cite(uk_si_2003_2426_reg_5a_2)).
referral_citation(communication_made_without_undue_delay, cite(uk_si_2003_2426_reg_5a_3)).

checklist_ground(service_provider, breach_provider_of_public_electronic_communications_service, cite(uk_si_2003_2426_reg_5a_1)).
checklist_ground(personal_data_breach, personal_data_breach_occurred, cite(uk_si_2003_2426_reg_2_1)).
checklist_ground(commission_requirement, authority_required_individual_notification, cite(uk_si_2003_2426_reg_5a_7)).
checklist_ground(likely_adverse_effect, breach_likely_to_adversely_affect_subscriber_or_user, cite(uk_si_2003_2426_reg_5a_3)).
checklist_ground(protection_measures, protection_measures_demonstrated_to_authority, cite(uk_si_2003_2426_reg_5a_6)).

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

notification_requirement_not_met(without_undue_delay).
notification_requirement_not_met(reasons_for_delay).
notification_requirement_not_met(within_72_hours_where_feasible).

requirements_not_met([_|_]).

period_end(date(_, _, _), _).

drafters_reading(start_of_hour).

indeterminate([_]).

needs_legal_review(open_textured(_, cite(_)), [_|_]).

open_textured(_, cite(_)).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

input_problems([_|_]).

contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay]).

personal_data_breach_notification_status(Profile, Result, Citations) :-
    profile_query(status_query, Profile, Result, Citations).

breach_notification_verdict(Profile, HoursElapsed, Verdict, Cites) :-
    profile_query(verdict_query(HoursElapsed), Profile, Verdict, Cites).

authority_notification_content_check(Profile, Result, Citations) :-
    profile_query(authority_content_query, Profile, Result, Citations).

subscriber_or_user_notification_check(Profile, Result, Citations) :-
    profile_query(subscriber_query, Profile, Result, Citations).

query_keys(status_query, [breach_provider_of_public_electronic_communications_service, personal_data_breach_occurred, authority_required_individual_notification, breach_likely_to_adversely_affect_subscriber_or_user, protection_measures_demonstrated_to_authority]).
query_keys(verdict_query(_), [breach_provider_of_public_electronic_communications_service, personal_data_breach_occurred, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, delay_justified_by_reasons]).
query_keys(authority_content_query, [notification_describes_nature_of_breach, notification_describes_consequences_of_breach, notification_describes_measures_taken_or_proposed]).
query_keys(subscriber_query, [communication_made_without_undue_delay, communication_describes_nature_of_breach, communication_gives_contact_point, communication_recommends_mitigation_measures]).

query_problems(Query, Profile, Problems) :-
    uk_pecr_breach_notification_input_problems(Profile, ProfileProblems),
    query_argument_problems(Query, ArgumentProblems),
    append(ProfileProblems, ArgumentProblems, Problems).

query_argument_problems(status_query, []).
query_argument_problems(verdict_query(HoursElapsed), Problems) :-
    hours_problems(HoursElapsed, Problems).
query_argument_problems(authority_content_query, []).
query_argument_problems(subscriber_query, []).

hours_problems(HoursElapsed, Problems) :-
    integer_t(HoursElapsed, IsInteger),
    hours_integer_problems(IsInteger, HoursElapsed, Problems).

hours_integer_problems(false, _, [wrong_type(hours_elapsed)]).
hours_integer_problems(true, HoursElapsed, []) :-
    HoursElapsed #>= 0.
hours_integer_problems(true, HoursElapsed, [wrong_type(hours_elapsed)]) :-
    HoursElapsed #< 0.

integer_t(Value, Truth) :-
    findall(Value, integer(Value), Found),
    found_truth(Found, Truth).

found_truth([], false).
found_truth([_|_], true).

profile_query(Query, Profile, Result, Citations) :-
    query_problems(Query, Profile, Problems),
    checked_answer(Problems, Query, Profile, Result, Citations).

checkded_placeholder_never_called :-
    fail.

checked_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
checked_answer([], Query, Profile, Result, Citations) :-
    query_keys(Query, Keys),
    key_states(Keys, Profile, States),
    findall(Values - Answer, admissible_answer(Query, States, Values, Answer), CompletionRows),
    pairs_values(CompletionRows, Answers),
    sort(Answers, DistinctAnswers),
    settled_answer(DistinctAnswers, Query, States, CompletionRows, Result, Citations).

settled_answer([answer(Result, Citations)], _, _, _, Result, Citations).
settled_answer([_, _|_], Query, States, CompletionRows, Result, []) :-
    first_mattering(absent, States, CompletionRows, Found),
    open_result(Found, Query, States, CompletionRows, Result).

open_result(found(Key), _, _, _, indeterminate([Key])).
open_result(none, Query, States, CompletionRows, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)])) :-
    first_mattering(unsure, States, CompletionRows, found(Key)),
    referral_citation(Key, Citation),
    relied_pairs(Query, States, Pairs).

key_states([], _, []).
key_states([Key|Keys], Profile, [Key - State|States]) :-
    key_state(Profile, Key, State),
    key_states(Keys, Profile, States).

key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, State) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value),
    value_state(Value, State).

value_state(true, given(true)).
value_state(false, given(false)).
value_state(unsure, unsure).

state_kind(absent, absent).
state_kind(unsure, unsure).
state_kind(given(_), given).

completion_domain(absent, [true, false]).
completion_domain(unsure, [true, false]).
completion_domain(given(Value), [Value]).

completion([], []).
completion([Key - State|States], [Key - Value|Values]) :-
    completion_domain(State, Domain),
    member(Value, Domain),
    completion(States, Values).

admissible_answer(Query, States, Values, Answer) :-
    completion(States, Values),
    admissible(Values),
    query_outcome(Query, Values, Answer).

admissible(Values) :-
    completion_value(Values, delay_justified_by_reasons, Justified),
    completion_value(Values, notification_accompanied_by_reasons_for_delay, ReasonsGiven),
    admissible_pair(Justified, ReasonsGiven).

admissible_pair(none, _).
admissible_pair(false, _).
admissible_pair(true, true).
admissible_pair(true, none).

completion_value([], _, none).
completion_value([Key - Value|_], Key, Value).
completion_value([OtherKey - _|Values], Key, Value) :-
    dif(OtherKey, Key),
    completion_value(Values, Key, Value).

first_mattering(_, [], _, none).
first_mattering(Kind, [Key - State|States], CompletionRows, Found) :-
    state_kind(State, StateKind),
    kind_match_t(StateKind, Kind, IsKind),
    candidate_mattering(IsKind, Kind, Key, States, CompletionRows, Found).

kind_match_t(Kind, Kind, true).
kind_match_t(StateKind, Kind, false) :-
    dif(StateKind, Kind).

candidate_mattering(false, Kind, _, States, CompletionRows, Found) :-
    first_mattering(Kind, States, CompletionRows, Found).
candidate_mattering(true, Kind, Key, States, CompletionRows, Found) :-
    key_matters_t(Key, CompletionRows, Matters),
    mattering_outcome(Matters, Kind, Key, States, CompletionRows, Found).

mattering_outcome(true, _, Key, _, _, found(Key)).
mattering_outcome(false, Kind, _, States, CompletionRows, Found) :-
    first_mattering(Kind, States, CompletionRows, Found).

key_matters_t(Key, CompletionRows, Truth) :-
    findall(Key, differing_neighbour(Key, CompletionRows), Witnesses),
    found_truth(Witnesses, Truth).

differing_neighbour(Key, CompletionRows) :-
    member(Values - Answer, CompletionRows),
    flipped(Values, Key, Neighbour),
    member(Neighbour - NeighbourAnswer, CompletionRows),
    dif(Answer, NeighbourAnswer).

flipped([Key - Value|Values], Key, [Key - Other|Values]) :-
    other_boolean(Value, Other).
flipped([OtherKey - OtherValue|Values], Key, [OtherKey - OtherValue|Flipped]) :-
    dif(OtherKey, Key),
    flipped(Values, Key, Flipped).

other_boolean(true, false).
other_boolean(false, true).

relied_pairs(Query, States, Pairs) :-
    argument_pairs(Query, ArgumentPairs),
    state_pairs(States, StatePairs),
    append(ArgumentPairs, StatePairs, Pairs).

argument_pairs(status_query, []).
argument_pairs(verdict_query(HoursElapsed), [hours_elapsed - HoursElapsed]).
argument_pairs(authority_content_query, []).
argument_pairs(subscriber_query, []).

state_pairs([], []).
state_pairs([Key - State|States], Pairs) :-
    state_pair(State, Key, Pairs, LaterPairs),
    state_pairs(States, LaterPairs).

state_pair(absent, _, Pairs, Pairs).
state_pair(unsure, Key, [Key - unsure|Pairs], Pairs).
state_pair(given(Value), Key, [Key - Value|Pairs], Pairs).

query_outcome(status_query, Values, answer(Result, Citations)) :-
    status_outcome(Values, Result, Citations).
query_outcome(verdict_query(HoursElapsed), Values, answer(Verdict, Cites)) :-
    verdict_outcome(HoursElapsed, Values, Verdict, Cites).
query_outcome(authority_content_query, Values, answer(Result, Citations)) :-
    authority_content_outcome(Values, Result, Citations).
query_outcome(subscriber_query, Values, answer(Result, Citations)) :-
    subscriber_outcome(Values, Result, Citations).

status_outcome(Values, not_applicable, [cite(uk_si_2003_2426_reg_5a_2)]) :-
    implements(uk_si_2003_2426_reg_5a_1),
    implements(uk_si_2003_2426_reg_5_1),
    completion_value(Values, breach_provider_of_public_electronic_communications_service, false).
status_outcome(Values, not_applicable, [cite(uk_si_2003_2426_reg_5a_2)]) :-
    implements(uk_si_2003_2426_reg_2_1),
    completion_value(Values, breach_provider_of_public_electronic_communications_service, true),
    completion_value(Values, personal_data_breach_occurred, false).
status_outcome(Values, authority_and_individual_notification_due, [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3)]) :-
    implements(uk_si_2003_2426_reg_5a_3),
    duty_to_notify_arises(Values),
    individual_notification_due(Values, true).
status_outcome(Values, authority_notification_due, [cite(uk_si_2003_2426_reg_5a_2)]) :-
    implements(uk_reg_611_2013_art_2_1),
    duty_to_notify_arises(Values),
    individual_notification_due(Values, false).

duty_to_notify_arises(Values) :-
    implements(uk_si_2003_2426_reg_5a_2),
    implements(uk_si_2003_2426_reg_5_1),
    completion_value(Values, breach_provider_of_public_electronic_communications_service, true),
    completion_value(Values, personal_data_breach_occurred, true).

individual_notification_due(Values, true) :-
    implements(uk_si_2003_2426_reg_5a_7),
    completion_value(Values, authority_required_individual_notification, true).
individual_notification_due(Values, true) :-
    implements(uk_si_2003_2426_reg_5a_3),
    completion_value(Values, authority_required_individual_notification, false),
    completion_value(Values, breach_likely_to_adversely_affect_subscriber_or_user, true),
    completion_value(Values, protection_measures_demonstrated_to_authority, false).
individual_notification_due(Values, false) :-
    implements(uk_si_2003_2426_reg_5a_6),
    implements(uk_si_2003_2426_reg_5a_6_a),
    implements(uk_si_2003_2426_reg_5a_6_b),
    completion_value(Values, authority_required_individual_notification, false),
    completion_value(Values, breach_likely_to_adversely_affect_subscriber_or_user, true),
    completion_value(Values, protection_measures_demonstrated_to_authority, true).
individual_notification_due(Values, false) :-
    implements(uk_si_2003_2426_reg_5a_3),
    completion_value(Values, authority_required_individual_notification, false),
    completion_value(Values, breach_likely_to_adversely_affect_subscriber_or_user, false).

verdict_outcome(_, Values, ineligible, [cite(uk_si_2003_2426_reg_5a_2)]) :-
    implements(uk_si_2003_2426_reg_5a_1),
    implements(uk_si_2003_2426_reg_5_1),
    completion_value(Values, breach_provider_of_public_electronic_communications_service, false).
verdict_outcome(_, Values, ineligible, [cite(uk_si_2003_2426_reg_5a_2)]) :-
    implements(uk_si_2003_2426_reg_2_1),
    completion_value(Values, breach_provider_of_public_electronic_communications_service, true),
    completion_value(Values, personal_data_breach_occurred, false).
verdict_outcome(HoursElapsed, Values, eligible, [cite(uk_si_2003_2426_reg_5a_2)]) :-
    implements(uk_si_2003_2426_reg_5a_2),
    duty_to_notify_arises(Values),
    HoursElapsed #< 73,
    completion_value(Values, notification_made_without_undue_delay, true).
verdict_outcome(HoursElapsed, Values, notification_requirement_not_met(without_undue_delay), [cite(uk_si_2003_2426_reg_5a_2)]) :-
    implements(uk_si_2003_2426_reg_5a_2),
    duty_to_notify_arises(Values),
    HoursElapsed #< 73,
    completion_value(Values, notification_made_without_undue_delay, false).
verdict_outcome(HoursElapsed, Values, notification_requirement_not_met(reasons_for_delay), [cite(uk_si_2003_2426_reg_5a_3a)]) :-
    implements(uk_si_2003_2426_reg_5a_3a),
    duty_to_notify_arises(Values),
    HoursElapsed #> 72,
    completion_value(Values, notification_accompanied_by_reasons_for_delay, false).
verdict_outcome(HoursElapsed, Values, eligible, [cite(uk_si_2003_2426_reg_5a_2)]) :-
    implements(uk_si_2003_2426_reg_5a_2),
    duty_to_notify_arises(Values),
    HoursElapsed #> 72,
    completion_value(Values, notification_accompanied_by_reasons_for_delay, true),
    completion_value(Values, delay_justified_by_reasons, true).
verdict_outcome(HoursElapsed, Values, notification_requirement_not_met(within_72_hours_where_feasible), [cite(uk_si_2003_2426_reg_5a_2)]) :-
    implements(uk_si_2003_2426_reg_5a_2),
    duty_to_notify_arises(Values),
    HoursElapsed #> 72,
    completion_value(Values, notification_accompanied_by_reasons_for_delay, true),
    completion_value(Values, delay_justified_by_reasons, false).

authority_content_outcome(Values, all_requirements_met, [cite(uk_si_2003_2426_reg_5a_4)]) :-
    implements(uk_si_2003_2426_reg_5a_4),
    implements(uk_reg_611_2013_art_2_3),
    missing_authority_items(Values, []).
authority_content_outcome(Values, requirements_not_met([Item|Items]), [cite(uk_si_2003_2426_reg_5a_4)]) :-
    implements(uk_si_2003_2426_reg_5a_4),
    implements(uk_reg_611_2013_art_2_3),
    missing_authority_items(Values, [Item|Items]).

missing_authority_items(Values, Items) :-
    implements(uk_si_2003_2426_reg_5a_4),
    findall(Item, missing_authority_item(Values, Item), Items).

missing_authority_item(Values, Item) :-
    authority_content_requirement(Item, Key, _),
    completion_value(Values, Key, false).

subscriber_outcome(Values, all_requirements_met, [cite(uk_si_2003_2426_reg_5a_3), cite(uk_si_2003_2426_reg_5a_5)]) :-
    implements(uk_si_2003_2426_reg_5a_5),
    missing_subscriber_items(Values, []).
subscriber_outcome(Values, requirements_not_met([Item|Items]), [cite(uk_si_2003_2426_reg_5a_3), cite(uk_si_2003_2426_reg_5a_5)]) :-
    implements(uk_si_2003_2426_reg_5a_5),
    missing_subscriber_items(Values, [Item|Items]).

missing_subscriber_items(Values, Items) :-
    implements(uk_si_2003_2426_reg_5a_5),
    findall(Item, missing_subscriber_item(Values, Item), Items).

missing_subscriber_item(Values, Item) :-
    subscriber_requirement(Item, Key, _),
    completion_value(Values, Key, false).

authority_notification_period_end(Aware, AwarenessHour, PeriodEnd) :-
    period_argument_problems(Aware, AwarenessHour, Problems),
    own_period_end(Problems, Aware, AwarenessHour, PeriodEnd).

own_period_end([Problem|Problems], _, _, input_problems([Problem|Problems])).
own_period_end([], Aware, AwarenessHour, period_end(EndDay, EndHour)) :-
    implements(uk_reg_611_2013_art_2_2),
    period_calendar_days(PeriodDays),
    calendar_days_after(Aware, PeriodDays, EndDay),
    end_of_awareness_hour(AwarenessHour, EndHour).

notification_period_end_other_reading(Aware, AwarenessHour, drafters_reading(start_of_hour), PeriodEnd) :-
    period_argument_problems(Aware, AwarenessHour, Problems),
    other_period_end(Problems, Aware, AwarenessHour, PeriodEnd).

other_period_end([Problem|Problems], _, _, input_problems([Problem|Problems])).
other_period_end([], Aware, AwarenessHour, period_end(EndDay, AwarenessHour)) :-
    implements(uk_si_2003_2426_reg_5a_2),
    AwarenessHour #>= 1,
    period_calendar_days(PeriodDays),
    calendar_days_after(Aware, PeriodDays, EndDay).
other_period_end([], Aware, 0, period_end(EndDay, 24)) :-
    implements(uk_si_2003_2426_reg_5a_2),
    period_calendar_days(PeriodDays),
    EarlierDays #= PeriodDays - 1,
    calendar_days_after(Aware, EarlierDays, EndDay).

period_calendar_days(PeriodDays) :-
    implements(eu_reg_1971_1182_art_3_2),
    implements(eu_reg_1971_1182_art_3_2_a),
    PeriodDays #= 72 // 24.

end_of_awareness_hour(AwarenessHour, EndHour) :-
    implements(eu_reg_1971_1182_art_3_1),
    EndHour #= AwarenessHour + 1.

calendar_days_after(Aware, Days, EndDay) :-
    implements(eu_reg_1971_1182_art_3_3),
    implements(eu_reg_1971_1182_art_3_4),
    timedelta(Days, 0, PeriodShift),
    date_add(Aware, PeriodShift, date(EndYear, EndMonth, EndDayOfMonth)),
    EndDay = date(EndYear, EndMonth, EndDayOfMonth).

period_argument_problems(Aware, AwarenessHour, Problems) :-
    awareness_date_t(Aware, DateValid),
    awareness_hour_t(AwarenessHour, HourValid),
    argument_problem(HourValid, wrong_type(awareness_hour), [], HourProblems),
    argument_problem(DateValid, wrong_type(awareness_date), HourProblems, Problems).

argument_problem(true, _, Problems, Problems).
argument_problem(false, Problem, Problems, [Problem|Problems]).

awareness_hour_t(AwarenessHour, Truth) :-
    integer_t(AwarenessHour, IsInteger),
    hour_range_t(IsInteger, AwarenessHour, Truth).

hour_range_t(false, _, false).
hour_range_t(true, AwarenessHour, Truth) :-
    in_range_t(AwarenessHour, 0, 23, Truth).

awareness_date_t(Aware, false) :-
    var(Aware).
awareness_date_t(Aware, Truth) :-
    nonvar(Aware),
    functor(Aware, Name, Arity),
    date_functor_t(Name, Arity, IsDate),
    date_arguments_t(IsDate, Aware, Truth).

date_functor_t(date, 3, true).
date_functor_t(Name, Arity, false) :-
    dif(Name - Arity, date - 3).

date_arguments_t(false, _, false).
date_arguments_t(true, Aware, Truth) :-
    arg(1, Aware, Year),
    arg(2, Aware, Month),
    arg(3, Aware, Day),
    integer_t(Year, YearInteger),
    integer_t(Month, MonthInteger),
    integer_t(Day, DayInteger),
    truth_and(YearInteger, MonthInteger, YearMonthIntegers),
    truth_and(YearMonthIntegers, DayInteger, AllIntegers),
    calendar_day_t(AllIntegers, Year, Month, Day, Truth).

calendar_day_t(false, _, _, _, false).
calendar_day_t(true, Year, Month, Day, Truth) :-
    in_range_t(Year, 1, 9999, YearInRange),
    in_range_t(Month, 1, 12, MonthInRange),
    truth_and(YearInRange, MonthInRange, YearMonthInRange),
    day_in_month_t(YearMonthInRange, Year, Month, Day, Truth).

day_in_month_t(false, _, _, _, false).
day_in_month_t(true, Year, Month, Day, Truth) :-
    gregorian_month_length(Year, Month, LastDay),
    in_range_t(Day, 1, LastDay, DayInRange),
    within_date_range_t(DayInRange, Year, Month, Day, Truth).

within_date_range_t(false, _, _, _, false).
within_date_range_t(true, Year, Month, Day, true) :-
    Year * 10000 + Month * 100 + Day #=< 99991228.
within_date_range_t(true, Year, Month, Day, false) :-
    Year * 10000 + Month * 100 + Day #> 99991228.

gregorian_month_length(Year, 2, 29) :-
    leap_year_t(Year, true).
gregorian_month_length(Year, 2, 28) :-
    leap_year_t(Year, false).
gregorian_month_length(_, Month, Days) :-
    fixed_month_length(Month, Days).

fixed_month_length(1, 31).
fixed_month_length(3, 31).
fixed_month_length(4, 30).
fixed_month_length(5, 31).
fixed_month_length(6, 30).
fixed_month_length(7, 31).
fixed_month_length(8, 31).
fixed_month_length(9, 30).
fixed_month_length(10, 31).
fixed_month_length(11, 30).
fixed_month_length(12, 31).

leap_year_t(Year, true) :-
    Year mod 4 #= 0,
    Year mod 100 #\= 0.
leap_year_t(Year, true) :-
    Year mod 400 #= 0.
leap_year_t(Year, false) :-
    Year mod 4 #\= 0.
leap_year_t(Year, false) :-
    Year mod 100 #= 0,
    Year mod 400 #\= 0.

in_range_t(Value, Lowest, Highest, true) :-
    Value #>= Lowest,
    Value #=< Highest.
in_range_t(Value, Lowest, _, false) :-
    Value #< Lowest.
in_range_t(Value, _, Highest, false) :-
    Value #> Highest.

truth_and(true, Truth, Truth).
truth_and(false, _, false).

decide_uk_pecr_breach_notification(Profile, uk_pecr_breach_notification_verdict(Status, Citations)) :-
    personal_data_breach_notification_status(Profile, Status, Citations).

uk_pecr_breach_notification_status(Profile, Status) :-
    decide_uk_pecr_breach_notification(Profile, uk_pecr_breach_notification_verdict(Status, _Citations)).

uk_pecr_breach_notification_checklist(Profile, Items) :-
    uk_pecr_breach_notification_input_problems(Profile, Problems),
    checklist_for(Problems, Profile, Items).

checklist_for([Problem|Problems], _, [item(input_check, input_problems([Problem|Problems]), cite(uk_si_2003_2426_reg_5a_2))]).
checklist_for([], Profile, Items) :-
    findall(Item, checklist_item(Profile, Item), Items).

checklist_item(Profile, item(Ground, Status, Citation)) :-
    checklist_ground(Ground, Key, Citation),
    key_state(Profile, Key, State),
    ground_status(State, Key, Status).

ground_status(given(true), _, met).
ground_status(given(false), Key, unmet(not_established(Key))).
ground_status(absent, Key, unknown([Key])).
ground_status(unsure, Key, unknown([Key])).

uk_pecr_breach_notification_decision_resolvable(Profile) :-
    decide_uk_pecr_breach_notification(Profile, _Verdict).

test(status_both_notifications_due) :-
    findall(Result - Citations, personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, false), attribute(breach_likely_to_adversely_affect_subscriber_or_user, true), attribute(protection_measures_demonstrated_to_authority, false)], Result, Citations), Answers),
    Answers == [authority_and_individual_notification_due - [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3)]].
test(status_protection_demonstrated_gives_authority_only) :-
    personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, false), attribute(breach_likely_to_adversely_affect_subscriber_or_user, true), attribute(protection_measures_demonstrated_to_authority, true)], authority_notification_due, [cite(uk_si_2003_2426_reg_5a_2)]).
test(status_not_a_provider_is_settled) :-
    findall(Result - Citations, personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, false)], Result, Citations), Answers),
    Answers == [not_applicable - [cite(uk_si_2003_2426_reg_5a_2)]].
test(status_empty_profile_asks_for_the_provider) :-
    findall(Result - Citations, personal_data_breach_notification_status([], Result, Citations), Answers),
    Answers == [indeterminate([breach_provider_of_public_electronic_communications_service]) - []].
test(status_unsure_provider_refers) :-
    findall(Result, personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, unsure), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, true)], Result, []), Answers),
    Answers == [needs_legal_review(open_textured(breach_provider_of_public_electronic_communications_service, cite(uk_si_2003_2426_reg_5a_1)), [inputs_relied_on([breach_provider_of_public_electronic_communications_service - unsure, personal_data_breach_occurred - true, authority_required_individual_notification - true])])].
test(status_not_a_list_is_refused) :-
    personal_data_breach_notification_status(not_a_profile, input_problems([wrong_type(profile)]), []).
test(verdict_exactly_72_hours_is_in_time) :-
    findall(Verdict - Cites, breach_notification_verdict([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_made_without_undue_delay, true)], 72, Verdict, Cites), Answers),
    Answers == [eligible - [cite(uk_si_2003_2426_reg_5a_2)]].
test(verdict_73_hours_without_reasons) :-
    findall(Verdict - Cites, breach_notification_verdict([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_accompanied_by_reasons_for_delay, false)], 73, Verdict, Cites), Answers),
    Answers == [notification_requirement_not_met(reasons_for_delay) - [cite(uk_si_2003_2426_reg_5a_3a)]].
test(verdict_justified_delay_settles_absent_reasons) :-
    breach_notification_verdict([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(delay_justified_by_reasons, true)], 80, eligible, [cite(uk_si_2003_2426_reg_5a_2)]).
test(verdict_contradictory_pair_is_refused) :-
    breach_notification_verdict([attribute(delay_justified_by_reasons, true), attribute(notification_accompanied_by_reasons_for_delay, false)], 80, input_problems([contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])]), []).
test(verdict_negative_hours_are_refused) :-
    breach_notification_verdict([], -1, input_problems([wrong_type(hours_elapsed)]), []).
test(verdict_unsure_undue_delay_refers_with_hours) :-
    breach_notification_verdict([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_made_without_undue_delay, unsure)], 10, needs_legal_review(open_textured(notification_made_without_undue_delay, cite(uk_si_2003_2426_reg_5a_2)), [inputs_relied_on([hours_elapsed - 10, breach_provider_of_public_electronic_communications_service - true, personal_data_breach_occurred - true, notification_made_without_undue_delay - unsure])]), []).
test(content_check_lists_missing_nature) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_describes_consequences_of_breach, true), attribute(notification_describes_measures_taken_or_proposed, true)], requirements_not_met([nature_of_breach]), [cite(uk_si_2003_2426_reg_5a_4)]).
test(subscriber_check_all_met) :-
    subscriber_or_user_notification_check([attribute(communication_made_without_undue_delay, true), attribute(communication_describes_nature_of_breach, true), attribute(communication_gives_contact_point, true), attribute(communication_recommends_mitigation_measures, true)], all_requirements_met, [cite(uk_si_2003_2426_reg_5a_3), cite(uk_si_2003_2426_reg_5a_5)]).
test(subscriber_check_asks_for_timing_first) :-
    subscriber_or_user_notification_check([], indeterminate([communication_made_without_undue_delay]), []).
test(own_end_is_end_of_the_hour_three_days_later) :-
    findall(PeriodEnd, authority_notification_period_end(date(2026, 12, 1), 10, PeriodEnd), Ends),
    Ends == [period_end(date(2026, 12, 4), 11)].
test(own_end_across_the_year_end) :-
    authority_notification_period_end(date(2026, 12, 30), 23, period_end(date(2027, 1, 2), 24)).
test(own_end_last_day_of_the_range) :-
    authority_notification_period_end(date(9999, 12, 28), 5, period_end(date(9999, 12, 31), 6)).
test(own_end_past_the_range_is_refused) :-
    authority_notification_period_end(date(9999, 12, 29), 5, input_problems([wrong_type(awareness_date)])).
test(own_end_hour_24_is_refused) :-
    authority_notification_period_end(date(2026, 12, 1), 24, input_problems([wrong_type(awareness_hour)])).
test(own_end_no_29_february_2027) :-
    authority_notification_period_end(date(2027, 2, 29), 30, input_problems([wrong_type(awareness_date), wrong_type(awareness_hour)])).
test(other_reading_one_hour_earlier) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(2026, 12, 1), 10, Reading, PeriodEnd), Answers),
    Answers == [drafters_reading(start_of_hour) - period_end(date(2026, 12, 4), 10)].
test(other_reading_hour_zero_ends_the_second_day) :-
    notification_period_end_other_reading(date(2028, 2, 27), 0, drafters_reading(start_of_hour), period_end(date(2028, 2, 29), 24)).
test(other_reading_refuses_end_of_range_at_hour_zero) :-
    notification_period_end_other_reading(date(9999, 12, 30), 0, drafters_reading(start_of_hour), input_problems([wrong_type(awareness_date)])).
test(facade_status_projection) :-
    uk_pecr_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, false)], not_applicable).
test(result_atoms_are_defined) :-
    eligible,
    not_applicable,
    start_of_hour.

test(status_protection_demonstrated_is_not_both, fail) :-
    personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, false), attribute(breach_likely_to_adversely_affect_subscriber_or_user, true), attribute(protection_measures_demonstrated_to_authority, true)], authority_and_individual_notification_due, _).
test(verdict_73_hours_without_reasons_is_not_eligible, fail) :-
    breach_notification_verdict([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_accompanied_by_reasons_for_delay, false)], 73, eligible, _).
test(content_check_missing_nature_is_not_all_met, fail) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_describes_consequences_of_breach, true), attribute(notification_describes_measures_taken_or_proposed, true)], all_requirements_met, _).
