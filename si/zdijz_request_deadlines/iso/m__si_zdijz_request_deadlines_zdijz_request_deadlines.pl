% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_zdijz_request_deadlines_zdijz_request_deadlines, [request_period_end/3, extension_resolution_deadline/3, extension_limit_end/3, extension_check/3, deemed_refusal_date/3, appeal_window/3, supplement_period_minimum/3, working_day_offset/3, decide_zdijz_request_deadlines/2, zdijz_request_deadlines_status/2, zdijz_request_deadlines_checklist/2, zdijz_request_deadlines_decision_resolvable/1, zdijz_request_deadlines_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__si_zdijz_request_deadlines_kernel, [zdijz_request_deadlines_input_problems/2, zdijz_request_deadlines_date_order/3, zdijz_request_deadlines_next_day/2, zdijz_request_deadlines_previous_day/2, zdijz_request_deadlines_day_of_week/2, zdijz_request_deadlines_add_calendar_days/3]).
:- use_module(m__si_zdijz_request_deadlines_citations, [implements/1, zdijz_request_deadlines_class_citations/2, zdijz_request_deadlines_working_day_citations/1, zdijz_request_deadlines_day_citations/1, zdijz_request_deadlines_extension_citations/1, zdijz_request_deadlines_supplement_citation/1, zdijz_request_deadlines_refusal_citations/2, zdijz_request_deadlines_appeal_citations/1, zdijz_request_deadlines_transition_citations/1, zdijz_request_deadlines_silence_citations/2]).

response_period_working_days(public_body, 20, cite(si_zdijz_npb14_art_23)).
response_period_working_days(controlled_company, 20, cite(si_zdijz_npb14_art_26a_3)).

resolution_period_working_days(15, cite(si_zdijz_npb14_art_24_2)).

maximum_extension_working_days(30, cite(si_zdijz_npb14_art_24_1)).

supplement_minimum_working_days(3, cite(si_zdijz_npb14_art_18_1)).

authority_appeal_days(21, cite(si_zup_npb14_art_235_1)).

former_authority_appeal_days(15, cite(si_zup_i_art_64_1)).

company_appeal_days(15, cite(si_zdijz_npb14_art_26a_2)).

zup_i_in_force_date(date(2026, 2, 7), cite(si_zup_i_art_87)).

zup_i_transition_first_service_date(date(2026, 1, 23), cite(si_zup_i_art_80_2)).

zdijz_request_deadlines_status_values([ends, window, deemed_refused, window_not_computed, refusal_day_not_computed, not_in_scope, no_extension, exceeds_limit, resolution_late, not_served, within_limit, not_deemed_refused, no_refusal, no_supplement_requested, indeterminate, needs_legal_review, input_problems]).

request_period_end(Profile, Result, Citations) :-
    run_query(request_period_end, Profile, Result, Citations).

extension_resolution_deadline(Profile, Result, Citations) :-
    run_query(extension_resolution_deadline, Profile, Result, Citations).

extension_limit_end(Profile, Result, Citations) :-
    run_query(extension_limit_end, Profile, Result, Citations).

extension_check(Profile, Result, Citations) :-
    run_query(extension_check, Profile, Result, Citations).

deemed_refusal_date(Profile, Result, Citations) :-
    run_query(deemed_refusal_date, Profile, Result, Citations).

appeal_window(Profile, Result, Citations) :-
    run_query(appeal_window, Profile, Result, Citations).

supplement_period_minimum(Profile, Result, Citations) :-
    run_query(supplement_period_minimum, Profile, Result, Citations).

working_day_offset(Profile, Result, Citations) :-
    run_query(working_day_offset, Profile, Result, Citations).

run_query(Query, Profile, Result, Citations) :-
    zdijz_request_deadlines_input_problems(Profile, Problems),
    checked_query(Problems, Query, Profile, answer(Result, RawCitations)),
    sort(RawCitations, Citations).

checked_query([Problem|Problems], _, _, answer(input_problems([Problem|Problems]), [])).
checked_query([], Query, Profile, Answer) :-
    query_steps(Query, Profile, Answer).

query_steps(working_day_offset, Profile, Answer) :-
    offset_steps(Profile, Answer).
query_steps(Query, Profile, Answer) :-
    classed_query(Query),
    profile_value(Profile, authority_class, ClassLookup),
    class_step(ClassLookup, Query, Profile, Answer).

classed_query(request_period_end).
classed_query(extension_resolution_deadline).
classed_query(extension_limit_end).
classed_query(extension_check).
classed_query(deemed_refusal_date).
classed_query(appeal_window).
classed_query(supplement_period_minimum).

profile_value(Profile, Key, present(Value)) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).
profile_value(Profile, Key, absent) :-
    profile_lacks(Profile, Key).

next_step(stop(Answer), _, _, _, Answer).
next_step(try(Key), Query, Profile, _, Answer) :-
    try_key(Query, Profile, Key, Answer).
next_step(go(Value), _, _, Continuation, Answer) :-
    call(Continuation, Value, Answer).

key_values(supplement_requested, [true, false]).
key_values(extension_adopted, [true, false]).
key_values(answer, [access_given, written_refusal, none]).

try_key(Query, Profile, Key, Answer) :-
    key_values(Key, Values),
    findall(Result - Citations, (member(Value, Values), run_query(Query, [attribute(Key, Value)|Profile], Result, Citations)), Answers),
    sort(Answers, DistinctAnswers),
    tried_answer(DistinctAnswers, Key, Answer).

tried_answer([Result - Citations], _, answer(Result, Citations)).
tried_answer([_, _|_], Key, answer(indeterminate([Key]), [])).

class_step(absent, _, _, answer(indeterminate([authority_class]), [])).
class_step(present(mixed_body), _, _, answer(not_in_scope, [cite(si_zdijz_npb14_art_1a_8)])) :-
    implements(si_zdijz_npb14_art_1a_8).
class_step(present(public_body), Query, Profile, Answer) :-
    implements(si_zdijz_npb14_art_1_1),
    zup_applies(public_body),
    classed_steps(Query, public_body, Profile, Answer).
class_step(present(controlled_company), Query, Profile, Answer) :-
    implements(si_zdijz_npb14_art_1a_1),
    authority_provisions_apply(controlled_company),
    zup_applies(controlled_company),
    classed_steps(Query, controlled_company, Profile, Answer).

zup_applies(public_body) :-
    implements(si_zdijz_npb14_art_15_2).
zup_applies(controlled_company) :-
    implements(si_zdijz_npb14_art_26a_1).

authority_provisions_apply(controlled_company) :-
    implements(si_zdijz_npb14_art_1a_7).

start_step(Profile, Outcome) :-
    implements(si_zdijz_npb14_art_18_1),
    profile_value(Profile, supplement_requested, Lookup),
    start_from(Lookup, Profile, Outcome).

start_from(absent, _, try(supplement_requested)).
start_from(present(true), Profile, Outcome) :-
    implements(si_zdijz_npb14_art_23),
    profile_value(Profile, supplemented_date, DateLookup),
    start_date(DateLookup, supplemented_date, Outcome).
start_from(present(false), Profile, Outcome) :-
    implements(si_zdijz_npb14_art_23),
    profile_value(Profile, received_date, DateLookup),
    start_date(DateLookup, received_date, Outcome).

start_date(absent, Key, stop(answer(indeterminate([Key]), []))).
start_date(present(Date), _, go(Date)).

calendar_step(Profile, Computation, Outcome) :-
    profile_value(Profile, work_free_days_years, YearsLookup),
    calendar_years(YearsLookup, Profile, Computation, Outcome).

calendar_years(absent, _, _, stop(answer(indeterminate([work_free_days_years]), []))).
calendar_years(present(Years), Profile, Computation, Outcome) :-
    profile_value(Profile, work_free_days, WorkFreeLookup),
    profile_value(Profile, authority_closed_days, ClosedLookup),
    list_or_empty(WorkFreeLookup, WorkFreeDays),
    list_or_empty(ClosedLookup, ClosedDays),
    compute(Computation, calendar(WorkFreeDays, Years, ClosedDays), Computed),
    calendar_result(Computed, WorkFreeLookup, ClosedLookup, Computation, Outcome).

list_or_empty(absent, []).
list_or_empty(present(List), List).

calendar_result(stopped(Problem), _, _, _, stop(answer(input_problems([Problem]), []))).
calendar_result(stepped(_), absent, _, _, stop(answer(indeterminate([work_free_days]), []))).
calendar_result(stepped(Date), present(_), ClosedLookup, Computation, Outcome) :-
    applies_end(Computation, AppliesEnd),
    closed_days_result(AppliesEnd, ClosedLookup, Date, Outcome).

applies_end(period_working(_, _), true).
applies_end(period_days(_, _), true).
applies_end(count_forward(_, _), false).
applies_end(count_backward(_, _), false).

closed_days_result(false, _, Date, go(Date)).
closed_days_result(true, present(_), Date, go(Date)).
closed_days_result(true, absent, _, stop(answer(indeterminate([authority_closed_days]), []))).

compute(period_working(Start, Days), Calendar, Outcome) :-
    implements(si_zup_npb14_art_100_2),
    walk(forward, Start, Days, Calendar, Counted),
    then_end(Counted, Calendar, Outcome).
compute(period_days(Anchor, Days), Calendar, Outcome) :-
    implements(si_zup_npb14_art_101_1),
    zdijz_request_deadlines_add_calendar_days(Anchor, Days, Added),
    then_end(Added, Calendar, Outcome).
compute(count_forward(Start, Days), Calendar, Outcome) :-
    walk(forward, Start, Days, Calendar, Outcome).
compute(count_backward(Start, Days), Calendar, Outcome) :-
    walk(backward, Start, Days, Calendar, Outcome).

then_end(stopped(Problem), _, stopped(Problem)).
then_end(stepped(Date), Calendar, Outcome) :-
    period_end(Date, Calendar, Outcome).

walk(Direction, From, Remaining, Calendar, Outcome) :-
    step_day(Direction, From, Step),
    walk_step(Step, Direction, Remaining, Calendar, Outcome).

step_day(forward, Date, Step) :-
    zdijz_request_deadlines_next_day(Date, Step).
step_day(backward, Date, Step) :-
    zdijz_request_deadlines_previous_day(Date, Step).

walk_step(stopped(Problem), _, _, _, stopped(Problem)).
walk_step(stepped(Date), Direction, Remaining, Calendar, Outcome) :-
    listed_check(Date, Calendar, Listed),
    walk_visit(Listed, Date, Direction, Remaining, Calendar, Outcome).

walk_visit(not_listed(Year), _, _, _, _, stopped(work_free_days_do_not_cover(Year))).
walk_visit(listed, Date, Direction, Remaining, Calendar, Outcome) :-
    working_day_t(Date, Calendar, Working),
    walk_working(Working, Date, Direction, Remaining, Calendar, Outcome).

walk_working(false, Date, Direction, Remaining, Calendar, Outcome) :-
    walk(Direction, Date, Remaining, Calendar, Outcome).
walk_working(true, Date, _, 1, _, stepped(Date)).
walk_working(true, Date, Direction, Remaining, Calendar, Outcome) :-
    Remaining #> 1,
    Fewer #= Remaining - 1,
    walk(Direction, Date, Fewer, Calendar, Outcome).

listed_check(date(Year, _, _), calendar(_, Years, _), Listed) :-
    memberd_t(Year, Years, IsListed),
    listed_result(IsListed, Year, Listed).

listed_result(true, _, listed).
listed_result(false, Year, not_listed(Year)).

working_day_t(Date, calendar(WorkFreeDays, _, _), Working) :-
    implements(si_zdijz_npb14_art_23),
    zdijz_request_deadlines_day_of_week(Date, DayName),
    weekday_t(DayName, IsWeekday),
    weekday_working_t(IsWeekday, Date, WorkFreeDays, Working).

weekday_working_t(false, _, _, false).
weekday_working_t(true, Date, WorkFreeDays, Working) :-
    date_in_list_t(Date, WorkFreeDays, IsWorkFree),
    truth_not(IsWorkFree, Working).

weekday_t(monday, true).
weekday_t(tuesday, true).
weekday_t(wednesday, true).
weekday_t(thursday, true).
weekday_t(friday, true).
weekday_t(saturday, false).
weekday_t(sunday, false).

sunday_t(monday, false).
sunday_t(tuesday, false).
sunday_t(wednesday, false).
sunday_t(thursday, false).
sunday_t(friday, false).
sunday_t(saturday, false).
sunday_t(sunday, true).

open_day_t(Date, Calendar, Open) :-
    implements(si_zup_npb14_art_101_2),
    working_day_t(Date, Calendar, Working),
    calendar_closed_days(Calendar, ClosedDays),
    date_in_list_t(Date, ClosedDays, IsClosed),
    truth_not(IsClosed, NotClosed),
    truth_and(Working, NotClosed, Open).

calendar_closed_days(calendar(_, _, ClosedDays), ClosedDays).

period_end(Date, Calendar, Outcome) :-
    implements(si_zup_npb14_art_101_2),
    listed_check(Date, Calendar, Listed),
    end_visit(Listed, Date, Calendar, Outcome).

end_visit(not_listed(Year), _, _, stopped(work_free_days_do_not_cover(Year))).
end_visit(listed, Date, Calendar, Outcome) :-
    end_moves_t(Date, Calendar, Moves),
    end_move(Moves, Date, Calendar, Outcome).

end_moves_t(Date, calendar(WorkFreeDays, _, ClosedDays), Moves) :-
    implements(si_zup_npb14_art_101_2),
    zdijz_request_deadlines_day_of_week(Date, DayName),
    sunday_t(DayName, IsSunday),
    date_in_list_t(Date, WorkFreeDays, IsWorkFree),
    date_in_list_t(Date, ClosedDays, IsClosed),
    truth_or(IsSunday, IsWorkFree, SundayOrWorkFree),
    truth_or(SundayOrWorkFree, IsClosed, Moves).

end_move(false, Date, _, stepped(Date)).
end_move(true, Date, Calendar, Outcome) :-
    next_open_day(Date, Calendar, Outcome).

next_open_day(Date, Calendar, Outcome) :-
    zdijz_request_deadlines_next_day(Date, Step),
    open_step(Step, Calendar, Outcome).

open_step(stopped(Problem), _, stopped(Problem)).
open_step(stepped(Next), Calendar, Outcome) :-
    listed_check(Next, Calendar, Listed),
    open_visit(Listed, Next, Calendar, Outcome).

open_visit(not_listed(Year), _, _, stopped(work_free_days_do_not_cover(Year))).
open_visit(listed, Next, Calendar, Outcome) :-
    open_day_t(Next, Calendar, Open),
    open_found(Open, Next, Calendar, Outcome).

open_found(true, Next, _, stepped(Next)).
open_found(false, Next, Calendar, Outcome) :-
    next_open_day(Next, Calendar, Outcome).

date_in_list_t(_, [], false).
date_in_list_t(Date, [Listed|Others], Truth) :-
    zdijz_request_deadlines_date_order(Date, Listed, Order),
    date_in_rest_t(Order, Date, Others, Truth).

date_in_rest_t(same, _, _, true).
date_in_rest_t(before, Date, Others, Truth) :-
    date_in_list_t(Date, Others, Truth).
date_in_rest_t(after, Date, Others, Truth) :-
    date_in_list_t(Date, Others, Truth).

date_after_t(FirstDate, SecondDate, Truth) :-
    zdijz_request_deadlines_date_order(FirstDate, SecondDate, Order),
    after_order_t(Order, Truth).

after_order_t(after, true).
after_order_t(same, false).
after_order_t(before, false).

date_before_t(FirstDate, SecondDate, Truth) :-
    zdijz_request_deadlines_date_order(FirstDate, SecondDate, Order),
    before_order_t(Order, Truth).

before_order_t(before, true).
before_order_t(same, false).
before_order_t(after, false).

greater_t(First, Second, true) :-
    First #> Second.
greater_t(First, Second, false) :-
    First #=< Second.

truth_and(true, Truth, Truth).
truth_and(false, _, false).

truth_or(true, _, true).
truth_or(false, Truth, Truth).

truth_not(true, false).
truth_not(false, true).

counted_citations(Class, Specific, Citations) :-
    zdijz_request_deadlines_class_citations(Class, ClassCitations),
    zdijz_request_deadlines_working_day_citations(WorkingDayCitations),
    zdijz_request_deadlines_supplement_citation(SupplementCitation),
    append([ClassCitations, Specific, WorkingDayCitations, [SupplementCitation]], Citations).

class_extension_citations(Class, Citations) :-
    zdijz_request_deadlines_class_citations(Class, ClassCitations),
    zdijz_request_deadlines_extension_citations(ExtensionCitations),
    append(ClassCitations, ExtensionCitations, Citations).

check_citations(Class, Citations) :-
    response_period_working_days(Class, _, PeriodCitation),
    zdijz_request_deadlines_extension_citations(ExtensionCitations),
    counted_citations(Class, [PeriodCitation|ExtensionCitations], Citations).

extension_citations_when(false, []).
extension_citations_when(true, Citations) :-
    zdijz_request_deadlines_extension_citations(Citations).

transition_citations_when(false, []).
transition_citations_when(true, Citations) :-
    zdijz_request_deadlines_transition_citations(Citations).

refusal_citations(Class, Extended, Citations) :-
    zdijz_request_deadlines_refusal_citations(Class, BaseCitations),
    extension_citations_when(Extended, ExtensionCitations),
    append(BaseCitations, ExtensionCitations, Citations).

classed_steps(request_period_end, Class, Profile, Answer) :-
    start_step(Profile, StartOutcome),
    next_step(StartOutcome, request_period_end, Profile, request_period_end_from(Class, Profile), Answer).
classed_steps(extension_resolution_deadline, Class, Profile, Answer) :-
    start_step(Profile, StartOutcome),
    next_step(StartOutcome, extension_resolution_deadline, Profile, resolution_deadline_from(Class, Profile), Answer).
classed_steps(extension_limit_end, Class, Profile, Answer) :-
    start_step(Profile, StartOutcome),
    next_step(StartOutcome, extension_limit_end, Profile, extension_limit_from(Class, Profile), Answer).
classed_steps(extension_check, Class, Profile, Answer) :-
    profile_value(Profile, extension_adopted, Lookup),
    extension_adopted_step(Lookup, Class, Profile, Answer).
classed_steps(deemed_refusal_date, Class, Profile, Answer) :-
    start_step(Profile, StartOutcome),
    next_step(StartOutcome, deemed_refusal_date, Profile, refusal_from_start(Class, Profile), Answer).
classed_steps(appeal_window, Class, Profile, Answer) :-
    profile_value(Profile, answer, Lookup),
    appeal_answer_step(Lookup, Class, Profile, Answer).
classed_steps(supplement_period_minimum, Class, Profile, Answer) :-
    profile_value(Profile, supplement_requested, Lookup),
    supplement_step(Lookup, Class, Profile, Answer).

request_period_end_from(Class, Profile, Start, Answer) :-
    implements(si_zdijz_npb14_art_23),
    response_period_working_days(Class, Days, _),
    calendar_step(Profile, period_working(Start, Days), EndOutcome),
    next_step(EndOutcome, request_period_end, Profile, request_period_end_answer(Class), Answer).

request_period_end_answer(Class, End, answer(ends(End), Citations)) :-
    response_period_working_days(Class, _, PeriodCitation),
    counted_citations(Class, [PeriodCitation], Citations).

resolution_deadline_from(Class, Profile, Start, Answer) :-
    implements(si_zdijz_npb14_art_24_2),
    resolution_period_working_days(Days, _),
    calendar_step(Profile, period_working(Start, Days), EndOutcome),
    next_step(EndOutcome, extension_resolution_deadline, Profile, resolution_deadline_answer(Class), Answer).

resolution_deadline_answer(Class, End, answer(ends(End), Citations)) :-
    resolution_period_working_days(_, ResolutionCitation),
    counted_citations(Class, [ResolutionCitation], Citations).

extension_limit_from(Class, Profile, Start, Answer) :-
    implements(si_zdijz_npb14_art_24_1),
    response_period_working_days(Class, ResponseDays, _),
    maximum_extension_working_days(ExtensionDays, _),
    TotalDays #= ResponseDays + ExtensionDays,
    calendar_step(Profile, period_working(Start, TotalDays), EndOutcome),
    next_step(EndOutcome, extension_limit_end, Profile, extension_limit_answer(Class), Answer).

extension_limit_answer(Class, End, answer(ends(End), Citations)) :-
    response_period_working_days(Class, _, PeriodCitation),
    maximum_extension_working_days(_, ExtensionCitation),
    counted_citations(Class, [PeriodCitation, ExtensionCitation], Citations).

extension_adopted_step(absent, _, Profile, Answer) :-
    try_key(extension_check, Profile, extension_adopted, Answer).
extension_adopted_step(present(false), Class, _, answer(no_extension, Citations)) :-
    implements(si_zdijz_npb14_art_24_2),
    class_extension_citations(Class, Citations).
extension_adopted_step(present(true), Class, Profile, Answer) :-
    implements(si_zdijz_npb14_art_24_1),
    profile_value(Profile, extension_working_days, DaysLookup),
    extension_days_step(DaysLookup, Class, Profile, Answer).

extension_days_step(absent, _, _, answer(indeterminate([extension_working_days]), [])).
extension_days_step(present(Days), Class, _, answer(exceeds_limit, Citations)) :-
    implements(si_zdijz_npb14_art_24_1),
    maximum_extension_working_days(Maximum, _),
    Days #> Maximum,
    class_extension_citations(Class, Citations).
extension_days_step(present(Days), Class, Profile, Answer) :-
    implements(si_zdijz_npb14_art_24_1),
    maximum_extension_working_days(Maximum, _),
    Days #=< Maximum,
    start_step(Profile, StartOutcome),
    next_step(StartOutcome, extension_check, Profile, extension_check_from(Class, Profile), Answer).

extension_check_from(Class, Profile, Start, Answer) :-
    implements(si_zdijz_npb14_art_24_2),
    resolution_period_working_days(Days, _),
    calendar_step(Profile, period_working(Start, Days), DeadlineOutcome),
    next_step(DeadlineOutcome, extension_check, Profile, resolution_date_step(Class, Profile, Start), Answer).

resolution_date_step(Class, Profile, Start, ResolutionDeadline, Answer) :-
    profile_value(Profile, extension_resolution_date, Lookup),
    resolution_lookup_step(Lookup, Class, Profile, Start, ResolutionDeadline, Answer).

resolution_lookup_step(absent, _, _, _, _, answer(indeterminate([extension_resolution_date]), [])).
resolution_lookup_step(present(ResolutionDate), Class, Profile, Start, ResolutionDeadline, Answer) :-
    implements(si_zdijz_npb14_art_24_2),
    date_after_t(ResolutionDate, ResolutionDeadline, Late),
    resolution_late_step(Late, Class, Profile, Start, Answer).

resolution_late_step(true, Class, _, _, answer(resolution_late, Citations)) :-
    check_citations(Class, Citations).
resolution_late_step(false, Class, Profile, Start, Answer) :-
    implements(si_zdijz_npb14_art_23),
    response_period_working_days(Class, Days, _),
    calendar_step(Profile, period_working(Start, Days), EndOutcome),
    next_step(EndOutcome, extension_check, Profile, service_step(Class, Profile), Answer).

service_step(Class, Profile, UnextendedEnd, Answer) :-
    profile_value(Profile, extension_served_date, Lookup),
    service_lookup_step(Lookup, Class, UnextendedEnd, Answer).

service_lookup_step(absent, _, _, answer(indeterminate([extension_served_date]), [])).
service_lookup_step(present(ServedDate), Class, UnextendedEnd, Answer) :-
    implements(si_zdijz_npb14_art_24_2),
    date_after_t(ServedDate, UnextendedEnd, Unserved),
    service_result(Unserved, Class, Answer).

service_result(true, Class, answer(not_served, Citations)) :-
    check_citations(Class, Citations).
service_result(false, Class, answer(within_limit, Citations)) :-
    check_citations(Class, Citations).

refusal_from_start(Class, Profile, Start, Answer) :-
    implements(si_zdijz_npb14_art_22_8),
    response_period_working_days(Class, Days, _),
    calendar_step(Profile, period_working(Start, Days), EndOutcome),
    next_step(EndOutcome, deemed_refusal_date, Profile, refusal_answer_step(Class, Profile, Start), Answer).

refusal_answer_step(Class, Profile, Start, UnextendedEnd, Answer) :-
    profile_value(Profile, answer, Lookup),
    refusal_answer_lookup(Lookup, Class, Profile, Start, UnextendedEnd, Answer).

refusal_answer_lookup(absent, _, Profile, _, _, Answer) :-
    try_key(deemed_refusal_date, Profile, answer, Answer).
refusal_answer_lookup(present(none), Class, Profile, Start, UnextendedEnd, Answer) :-
    implements(si_zdijz_npb14_art_22_8),
    effective_end(Class, Profile, Start, UnextendedEnd, EndOutcome),
    next_step(EndOutcome, deemed_refusal_date, Profile, refusal_after_end(Class, unanswered), Answer).
refusal_answer_lookup(present(Given), Class, Profile, Start, UnextendedEnd, Answer) :-
    answered_kind(Given),
    profile_value(Profile, answer_date, DateLookup),
    refusal_answer_date_step(DateLookup, Given, Class, Profile, Start, UnextendedEnd, Answer).

answered_kind(access_given).
answered_kind(written_refusal).

refusal_answer_date_step(absent, _, _, _, _, _, answer(indeterminate([answer_date]), [])).
refusal_answer_date_step(present(AnswerDate), Given, Class, Profile, Start, UnextendedEnd, Answer) :-
    implements(si_zdijz_npb14_art_22_2),
    implements(si_zdijz_npb14_art_22_8),
    date_after_t(AnswerDate, UnextendedEnd, After),
    early_answer_step(After, AnswerDate, Given, Class, Profile, Start, UnextendedEnd, Answer).

early_answer_step(false, _, _, Class, _, _, _, answer(not_deemed_refused, Citations)) :-
    refusal_citations(Class, false, Citations).
early_answer_step(true, AnswerDate, Given, Class, Profile, Start, UnextendedEnd, Answer) :-
    effective_end(Class, Profile, Start, UnextendedEnd, EndOutcome),
    next_step(EndOutcome, deemed_refusal_date, Profile, refusal_after_end(Class, answered(Given, AnswerDate)), Answer).

refusal_after_end(Class, answered(Given, AnswerDate), end(End, Extended), Answer) :-
    implements(si_zdijz_npb14_art_22_8),
    date_after_t(AnswerDate, End, After),
    late_answer_step(After, Class, Given, End, Extended, Answer).
refusal_after_end(Class, unanswered, end(End, Extended), Answer) :-
    refused_day(Class, End, Extended, Answer).

late_answer_step(false, Class, _, _, Extended, answer(not_deemed_refused, Citations)) :-
    refusal_citations(Class, Extended, Citations).
late_answer_step(true, controlled_company, written_refusal, _, _, answer(refusal_day_not_computed(letter_sending_date_not_in_profile), Citations)) :-
    implements(si_zdijz_npb14_art_26a_4),
    implements(si_zdijz_npb14_art_26a_3),
    refusal_citations(controlled_company, false, Citations).
late_answer_step(true, controlled_company, access_given, End, Extended, Answer) :-
    refused_day(controlled_company, End, Extended, Answer).
late_answer_step(true, public_body, _, End, Extended, Answer) :-
    refused_day(public_body, End, Extended, Answer).

refused_day(Class, End, Extended, Answer) :-
    implements(si_zdijz_npb14_art_22_8),
    zdijz_request_deadlines_next_day(End, Step),
    refused_day_step(Step, Class, Extended, Answer).

refused_day_step(stopped(Problem), _, _, answer(input_problems([Problem]), [])).
refused_day_step(stepped(Day), Class, Extended, answer(deemed_refused(Day), Citations)) :-
    refusal_citations(Class, Extended, Citations).

effective_end(Class, Profile, Start, UnextendedEnd, Outcome) :-
    profile_value(Profile, extension_adopted, Lookup),
    effective_end_adopted(Lookup, Class, Profile, Start, UnextendedEnd, Outcome).

effective_end_adopted(absent, _, _, _, _, try(extension_adopted)).
effective_end_adopted(present(false), _, _, _, UnextendedEnd, go(end(UnextendedEnd, false))).
effective_end_adopted(present(true), Class, Profile, Start, UnextendedEnd, Outcome) :-
    implements(si_zdijz_npb14_art_24_1),
    profile_value(Profile, extension_working_days, DaysLookup),
    profile_value(Profile, extension_resolution_date, ResolutionLookup),
    profile_value(Profile, extension_served_date, ServedLookup),
    extension_inputs(DaysLookup, ResolutionLookup, ServedLookup, Inputs),
    extension_validity_step(Inputs, Class, Profile, Start, UnextendedEnd, Outcome).

extension_inputs(absent, _, _, missing(extension_working_days)).
extension_inputs(present(_), absent, _, missing(extension_resolution_date)).
extension_inputs(present(_), present(_), absent, missing(extension_served_date)).
extension_inputs(present(Days), present(ResolutionDate), present(ServedDate), recorded(Days, ResolutionDate, ServedDate)).

extension_validity_step(missing(Key), _, _, _, _, stop(answer(indeterminate([Key]), []))).
extension_validity_step(recorded(Days, ResolutionDate, ServedDate), Class, Profile, Start, UnextendedEnd, Outcome) :-
    implements(si_zdijz_npb14_art_24_2),
    resolution_period_working_days(ResolutionDays, _),
    calendar_step(Profile, period_working(Start, ResolutionDays), DeadlineOutcome),
    extension_deadline_step(DeadlineOutcome, recorded(Days, ResolutionDate, ServedDate), Class, Profile, Start, UnextendedEnd, Outcome).

extension_deadline_step(stop(Answer), _, _, _, _, _, stop(Answer)).
extension_deadline_step(go(ResolutionDeadline), recorded(Days, ResolutionDate, ServedDate), Class, Profile, Start, UnextendedEnd, Outcome) :-
    extension_failures(Days, ResolutionDate, ServedDate, ResolutionDeadline, UnextendedEnd, Failures),
    extension_failures_step(Failures, Days, Class, Profile, Start, Outcome).

extension_failures(Days, ResolutionDate, ServedDate, ResolutionDeadline, UnextendedEnd, Failures) :-
    implements(si_zdijz_npb14_art_24_1),
    maximum_extension_working_days(Maximum, _),
    greater_t(Days, Maximum, TooLong),
    date_after_t(ResolutionDate, ResolutionDeadline, Late),
    date_after_t(ServedDate, UnextendedEnd, Unserved),
    failure_when(TooLong, exceeds_limit, FirstFailures),
    failure_when(Late, resolution_late, SecondFailures),
    failure_when(Unserved, not_served, ThirdFailures),
    append([FirstFailures, SecondFailures, ThirdFailures], Failures).

failure_when(true, Failure, [Failure]).
failure_when(false, _, []).

extension_failures_step([Failure|Failures], _, _, Profile, _, stop(answer(needs_legal_review(extension_validity([Failure|Failures]), [inputs_relied_on(Pairs)]), []))) :-
    implements(si_zdijz_npb14_art_24_1),
    referral_pairs(Profile, Pairs).
extension_failures_step([], Days, Class, Profile, Start, Outcome) :-
    implements(si_zdijz_npb14_art_24_1),
    response_period_working_days(Class, ResponseDays, _),
    TotalDays #= ResponseDays + Days,
    calendar_step(Profile, period_working(Start, TotalDays), EndOutcome),
    extended_end(EndOutcome, Outcome).

extended_end(stop(Answer), stop(Answer)).
extended_end(go(End), go(end(End, true))).

referral_pairs(Profile, Pairs) :-
    profile_get(Profile, supplement_requested, SupplementRequested),
    profile_get(Profile, extension_adopted, ExtensionAdopted),
    profile_get(Profile, answer, AnswerKind),
    supplement_pair_keys(SupplementRequested, StartKeys),
    extension_pair_keys(ExtensionAdopted, ExtensionKeys),
    answer_pair_keys(AnswerKind, AnswerKeys),
    append([[authority_class], StartKeys, [extension_adopted], ExtensionKeys, AnswerKeys, [work_free_days, work_free_days_years, authority_closed_days]], Keys),
    maplist(key_pair(Profile), Keys, Pairs).

supplement_pair_keys(false, [received_date, supplement_requested]).
supplement_pair_keys(true, [supplement_requested, supplemented_date]).

extension_pair_keys(false, []).
extension_pair_keys(true, [extension_resolution_date, extension_served_date, extension_working_days]).

answer_pair_keys(none, [answer]).
answer_pair_keys(access_given, [answer, answer_date]).
answer_pair_keys(written_refusal, [answer, answer_date]).

key_pair(Profile, Key, Key - Value) :-
    profile_get(Profile, Key, Value).

appeal_answer_step(absent, _, Profile, Answer) :-
    try_key(appeal_window, Profile, answer, Answer).
appeal_answer_step(present(access_given), public_body, _, answer(no_refusal, Citations)) :-
    implements(si_zdijz_npb14_art_27_1),
    zdijz_request_deadlines_class_citations(public_body, ClassCitations),
    append(ClassCitations, [cite(si_zdijz_npb14_art_27_1)], Citations).
appeal_answer_step(present(access_given), controlled_company, _, answer(no_refusal, Citations)) :-
    implements(si_zdijz_npb14_art_26a_2),
    zdijz_request_deadlines_class_citations(controlled_company, ClassCitations),
    append(ClassCitations, [cite(si_zdijz_npb14_art_26a_2)], Citations).
appeal_answer_step(present(written_refusal), Class, Profile, Answer) :-
    profile_value(Profile, answer_date, DateLookup),
    appeal_decision_step(DateLookup, Class, Profile, Answer).
appeal_answer_step(present(none), Class, Profile, Answer) :-
    implements(si_zup_npb14_art_222_5),
    start_step(Profile, StartOutcome),
    next_step(StartOutcome, appeal_window, Profile, silence_from_start(Class, Profile), Answer).

appeal_decision_step(absent, _, _, answer(indeterminate([answer_date]), [])).
appeal_decision_step(present(Received), controlled_company, Profile, Answer) :-
    implements(si_zdijz_npb14_art_26a_2),
    company_appeal_days(Days, _),
    calendar_step(Profile, period_days(Received, Days), EndOutcome),
    next_step(EndOutcome, appeal_window, Profile, company_window(Received), Answer).
appeal_decision_step(present(Served), public_body, Profile, Answer) :-
    implements(si_zup_i_art_80_2),
    zup_i_transition_first_service_date(FirstDate, _),
    date_before_t(Served, FirstDate, Before),
    authority_decision_step(Before, Served, Profile, Answer).

company_window(Opens, Ends, answer(window(opens(Opens), ends(Ends)), Citations)) :-
    zdijz_request_deadlines_class_citations(controlled_company, ClassCitations),
    zdijz_request_deadlines_day_citations(DayCitations),
    append([ClassCitations, [cite(si_zdijz_npb14_art_26a_2)], DayCitations], Citations).

authority_decision_step(false, Served, Profile, Answer) :-
    implements(si_zup_npb14_art_235_2),
    implements(si_zup_npb14_art_235_1),
    appeal_procedure_under_general_procedure,
    authority_appeal_days(Days, _),
    zup_i_in_force_date(InForce, _),
    date_before_t(Served, InForce, InTransition),
    calendar_step(Profile, period_days(Served, Days), EndOutcome),
    next_step(EndOutcome, appeal_window, Profile, authority_window(Served, InTransition), Answer).
authority_decision_step(true, Served, Profile, Answer) :-
    implements(si_zup_i_art_80_2),
    former_authority_appeal_days(FormerDays, _),
    calendar_step(Profile, period_days(Served, FormerDays), FormerOutcome),
    next_step(FormerOutcome, appeal_window, Profile, former_end_step(Served, Profile), Answer).

appeal_procedure_under_general_procedure :-
    implements(si_zdijz_npb14_art_27_4).

former_end_step(Served, Profile, FormerEnd, Answer) :-
    implements(si_zup_i_art_80_2),
    zup_i_in_force_date(InForce, _),
    date_before_t(FormerEnd, InForce, Expired),
    former_end_result(Expired, Served, Profile, Answer).

former_end_result(true, _, _, answer(window_not_computed(served_before_zup_i), [cite(si_zup_i_art_80_2), cite(si_zup_i_art_87)])) :-
    implements(si_zup_i_art_87).
former_end_result(false, Served, Profile, Answer) :-
    implements(si_zup_i_art_80_2),
    authority_appeal_days(Days, _),
    calendar_step(Profile, period_days(Served, Days), EndOutcome),
    next_step(EndOutcome, appeal_window, Profile, authority_window(Served, true), Answer).

authority_window(Opens, InTransition, Ends, answer(window(opens(Opens), ends(Ends)), Citations)) :-
    zdijz_request_deadlines_appeal_citations(AppealCitations),
    transition_citations_when(InTransition, TransitionCitations),
    append(AppealCitations, TransitionCitations, Citations).

silence_from_start(Class, Profile, Start, Answer) :-
    implements(si_zdijz_npb14_art_22_8),
    response_period_working_days(Class, Days, _),
    calendar_step(Profile, period_working(Start, Days), EndOutcome),
    next_step(EndOutcome, appeal_window, Profile, silence_from_unextended_end(Class, Profile, Start), Answer).

silence_from_unextended_end(Class, Profile, Start, UnextendedEnd, Answer) :-
    effective_end(Class, Profile, Start, UnextendedEnd, EndOutcome),
    next_step(EndOutcome, appeal_window, Profile, silence_window(Class, Profile), Answer).

silence_window(Class, Profile, end(End, Extended), Answer) :-
    implements(si_zup_npb14_art_222_5),
    zdijz_request_deadlines_next_day(End, Step),
    silence_window_step(Step, Class, Profile, Extended, Answer).

silence_window_step(stopped(Problem), _, _, _, answer(input_problems([Problem]), [])).
silence_window_step(stepped(Opens), Class, Profile, Extended, answer(window(opens(Opens), needs_legal_review(silence_appeal_end, [inputs_relied_on(Pairs)])), Citations)) :-
    implements(si_zup_npb14_art_222_5),
    referral_pairs(Profile, Pairs),
    zdijz_request_deadlines_silence_citations(Class, SilenceCitations),
    extension_citations_when(Extended, ExtensionCitations),
    append(SilenceCitations, ExtensionCitations, Citations).

supplement_step(absent, _, Profile, Answer) :-
    try_key(supplement_period_minimum, Profile, supplement_requested, Answer).
supplement_step(present(false), Class, _, answer(no_supplement_requested, Citations)) :-
    implements(si_zdijz_npb14_art_18_1),
    zdijz_request_deadlines_class_citations(Class, ClassCitations),
    append(ClassCitations, [cite(si_zdijz_npb14_art_18_1)], Citations).
supplement_step(present(true), Class, Profile, Answer) :-
    profile_value(Profile, supplement_requested_date, DateLookup),
    supplement_date_step(DateLookup, Class, Profile, Answer).

supplement_date_step(absent, _, _, answer(indeterminate([supplement_requested_date]), [])).
supplement_date_step(present(Called), Class, Profile, Answer) :-
    implements(si_zdijz_npb14_art_18_1),
    supplement_minimum_working_days(Days, _),
    calendar_step(Profile, period_working(Called, Days), EndOutcome),
    next_step(EndOutcome, supplement_period_minimum, Profile, supplement_answer(Class), Answer).

supplement_answer(Class, End, answer(ends(End), Citations)) :-
    supplement_minimum_working_days(_, SupplementCitation),
    zdijz_request_deadlines_class_citations(Class, ClassCitations),
    zdijz_request_deadlines_working_day_citations(WorkingDayCitations),
    append([ClassCitations, [SupplementCitation], WorkingDayCitations], Citations).

offset_steps(Profile, Answer) :-
    profile_value(Profile, offset_from, FromLookup),
    profile_value(Profile, offset_working_days, CountLookup),
    offset_inputs(FromLookup, CountLookup, Profile, Answer).

offset_inputs(absent, _, _, answer(indeterminate([offset_from]), [])).
offset_inputs(present(_), absent, _, answer(indeterminate([offset_working_days]), [])).
offset_inputs(present(From), present(Count), Profile, Answer) :-
    compare(Order, Count, 0),
    offset_count(Order, From, Count, Profile, Answer).

offset_count('=', From, _, _, answer(ends(From), [])).
offset_count('>', From, Count, Profile, Answer) :-
    calendar_step(Profile, count_forward(From, Count), Outcome),
    next_step(Outcome, working_day_offset, Profile, offset_answer, Answer).
offset_count('<', From, Count, Profile, Answer) :-
    BackwardCount #= 0 - Count,
    calendar_step(Profile, count_backward(From, BackwardCount), Outcome),
    next_step(Outcome, working_day_offset, Profile, offset_answer, Answer).

offset_answer(End, answer(ends(End), [])).

decide_zdijz_request_deadlines(Profile, zdijz_request_deadlines_verdict(Result, Citations)) :-
    request_period_end(Profile, Result, Citations).

zdijz_request_deadlines_status(Profile, Status) :-
    decide_zdijz_request_deadlines(Profile, zdijz_request_deadlines_verdict(Status, _Citations)).

checklist_queries([request_period_end, extension_resolution_deadline, extension_limit_end, extension_check, deemed_refusal_date, appeal_window, supplement_period_minimum, working_day_offset]).

zdijz_request_deadlines_checklist(Profile, Items) :-
    checklist_queries(Queries),
    maplist(checklist_item(Profile), Queries, Items).

checklist_item(Profile, Query, item(Query, Result, Citations)) :-
    run_query(Query, Profile, Result, Citations).

zdijz_request_deadlines_decision_resolvable(Profile) :-
    decide_zdijz_request_deadlines(Profile, _Verdict).

base_profile([attribute(authority_class, public_body), attribute(received_date, date(2026, 3, 2)), attribute(supplement_requested, false), attribute(work_free_days, []), attribute(work_free_days_years, [2026]), attribute(authority_closed_days, [])]).

test(the_response_period_ends_on_the_twentieth_working_day) :-
    base_profile(Profile),
    request_period_end(Profile, ends(date(2026, 3, 30)), Citations),
    member(cite(si_zdijz_npb14_art_23), Citations),
    member(cite(si_zdijz_npb14_art_18_1), Citations).
test(the_response_period_has_exactly_one_answer) :-
    base_profile(Profile),
    findall(Result - Citations, request_period_end(Profile, Result, Citations), Answers),
    length(Answers, 1).
test(a_missing_class_is_named) :-
    request_period_end([attribute(received_date, date(2026, 3, 2))], indeterminate([authority_class]), []).
test(a_mixed_body_is_not_in_scope) :-
    request_period_end([attribute(authority_class, mixed_body)], not_in_scope, [cite(si_zdijz_npb14_art_1a_8)]).
test(a_badly_formed_profile_is_refused_first) :-
    request_period_end([attribute(authority_class, unknown_body)], input_problems([wrong_type(authority_class)]), []).
test(missing_years_are_named) :-
    request_period_end([attribute(authority_class, public_body), attribute(received_date, date(2026, 3, 2)), attribute(supplement_requested, false)], indeterminate([work_free_days_years]), []).
test(an_uncovered_year_is_a_problem) :-
    request_period_end([attribute(authority_class, public_body), attribute(received_date, date(2026, 3, 2)), attribute(supplement_requested, false), attribute(work_free_days_years, [2025])], input_problems([work_free_days_do_not_cover(2026)]), []).
test(an_absent_supplement_answer_that_does_not_matter_is_not_named) :-
    request_period_end([attribute(authority_class, public_body), attribute(received_date, date(2026, 3, 6)), attribute(supplemented_date, date(2026, 3, 7)), attribute(work_free_days, []), attribute(work_free_days_years, [2026]), attribute(authority_closed_days, [])], ends(date(2026, 4, 3)), _).
test(the_resolution_deadline_is_the_fifteenth_working_day) :-
    base_profile(Profile),
    extension_resolution_deadline(Profile, ends(date(2026, 3, 23)), _).
test(an_extension_over_thirty_days_exceeds_the_limit) :-
    extension_check([attribute(authority_class, public_body), attribute(extension_adopted, true), attribute(extension_working_days, 31)], exceeds_limit, _).
test(a_timely_extension_is_within_the_limit) :-
    base_profile(Base),
    extension_check([attribute(extension_adopted, true), attribute(extension_working_days, 10), attribute(extension_resolution_date, date(2026, 3, 5)), attribute(extension_served_date, date(2026, 3, 5))|Base], within_limit, _).
test(no_extension_recorded) :-
    extension_check([attribute(authority_class, public_body), attribute(extension_adopted, false)], no_extension, _).
test(silence_is_refused_the_day_after_the_period) :-
    base_profile(Base),
    deemed_refusal_date([attribute(answer, none), attribute(extension_adopted, false)|Base], deemed_refused(date(2026, 3, 31)), _).
test(an_early_answer_is_not_a_refusal) :-
    base_profile(Base),
    deemed_refusal_date([attribute(answer, access_given), attribute(answer_date, date(2026, 3, 20))|Base], not_deemed_refused, _).
test(an_extension_too_long_goes_to_a_lawyer) :-
    base_profile(Base),
    deemed_refusal_date([attribute(answer, none), attribute(extension_adopted, true), attribute(extension_working_days, 31), attribute(extension_resolution_date, date(2026, 3, 5)), attribute(extension_served_date, date(2026, 3, 5))|Base], needs_legal_review(extension_validity([exceeds_limit]), [inputs_relied_on(Pairs)]), []),
    Pairs = [authority_class - public_body, received_date - date(2026, 3, 2), supplement_requested - false, extension_adopted - true, extension_resolution_date - date(2026, 3, 5), extension_served_date - date(2026, 3, 5), extension_working_days - 31, answer - none, work_free_days - [], work_free_days_years - [2026], authority_closed_days - []].
test(a_company_letter_window_is_fifteen_days) :-
    appeal_window([attribute(authority_class, controlled_company), attribute(answer, written_refusal), attribute(answer_date, date(2026, 3, 2)), attribute(work_free_days, []), attribute(work_free_days_years, [2026]), attribute(authority_closed_days, [])], window(opens(date(2026, 3, 2)), ends(date(2026, 3, 17))), _).
test(a_decision_whose_old_period_ran_out_before_zup_i) :-
    appeal_window([attribute(authority_class, public_body), attribute(answer, written_refusal), attribute(answer_date, date(2026, 1, 10)), attribute(work_free_days, []), attribute(work_free_days_years, [2026]), attribute(authority_closed_days, [])], window_not_computed(served_before_zup_i), _).
test(access_given_is_no_refusal) :-
    appeal_window([attribute(authority_class, public_body), attribute(answer, access_given)], no_refusal, _).
test(silence_opens_a_window_whose_end_goes_to_a_lawyer) :-
    base_profile(Base),
    appeal_window([attribute(answer, none), attribute(extension_adopted, false)|Base], window(opens(date(2026, 3, 31)), needs_legal_review(silence_appeal_end, [inputs_relied_on(_)])), _).
test(no_supplement_requested) :-
    supplement_period_minimum([attribute(authority_class, public_body), attribute(supplement_requested, false)], no_supplement_requested, _).
test(an_offset_of_zero_is_the_day_itself) :-
    working_day_offset([attribute(offset_from, date(2026, 3, 7)), attribute(offset_working_days, 0)], ends(date(2026, 3, 7)), []).
test(an_offset_backward_skips_the_weekend) :-
    working_day_offset([attribute(offset_from, date(2026, 3, 2)), attribute(offset_working_days, -1), attribute(work_free_days, []), attribute(work_free_days_years, [2026])], ends(date(2026, 2, 27)), []).
test(the_checklist_has_one_row_per_query) :-
    base_profile(Profile),
    zdijz_request_deadlines_checklist(Profile, Items),
    length(Items, 8).

test(the_response_period_is_not_the_nineteenth_working_day, fail) :-
    base_profile(Profile),
    request_period_end(Profile, ends(date(2026, 3, 27)), _).
