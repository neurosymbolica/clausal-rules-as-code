% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_arts33_34_breach_notification_breach_notification_verdict, [breach_notification_verdict/4, notification_obligation/2, authority_notification_deadline/3, authority_notification_period_end/3, authority_notification_content_check/2, data_subject_communication_check/2, no_notification_required/1, notify_supervisory_authority/1, communicate_to_data_subject/1, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, provenance/2, input_problems/1, wrong_type/1, duplicate_key/1, contradictory_inputs/1, notify_controller/1, document_breach/1, no_communication_required/1, public_communication_or_similar_measure/1, notification_requirement_not_met/1, period_end/2, requirements_not_met/1, information_to_follow_in_phases/1, decide_breach_notification_verdict/2, breach_notification_verdict_status/2, breach_notification_verdict_checklist/2, breach_notification_verdict_decision_resolvable/1, breach_notification_verdict_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [(=)/3]).
:- use_module(library(error), [must_be/2]).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(library(clpz)).
:- use_module(clausal_datetime, [timedelta/3, date_add/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(deadline_lib, [month_last_day/3]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_kernel, [gdpr_arts33_34_breach_notification_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_citations, [implements/1]).

breach_notification_verdict_status_values([eligible, ineligible]).

period_hours_value(Hours, cite(eu_reg_2016_679_art_33_1)) :-
    Hours #= 72.

period_days_value(Days, cite(eu_reg_1971_1182_art_3_2_a)) :-
    Days #= 3.

end_hour_offset_value(Offset, cite(eu_reg_1971_1182_art_3_1)) :-
    Offset #= 1.

key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, Value) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

present_judgement(true).
present_judgement(false).
present_judgement(unsure).

truth_and(true, Truth, Truth).
truth_and(false, _, false).

truth_or(true, _, true).
truth_or(false, Truth, Truth).

flag_problem(true, _, Problems, Problems).
flag_problem(false, Problem, Problems, [Problem|Problems]).

integer_t(Value, Truth) :-
    catch(integer_truth(Value, Truth), _, Truth = false).

integer_truth(Value, true) :-
    must_be(integer, Value).

within_t(Value, Low, High, true) :-
    Value #>= Low,
    Value #=< High.
within_t(Value, Low, _, false) :-
    Value #< Low.
within_t(Value, _, High, false) :-
    Value #> High.

hours_elapsed_t(HoursElapsed, Truth) :-
    integer_t(HoursElapsed, IsInteger),
    non_negative_t(IsInteger, HoursElapsed, Truth).

non_negative_t(false, _, false).
non_negative_t(true, HoursElapsed, true) :-
    HoursElapsed #>= 0.
non_negative_t(true, HoursElapsed, false) :-
    HoursElapsed #< 0.

awareness_hour_t(AwarenessHour, Truth) :-
    integer_t(AwarenessHour, IsInteger),
    clock_hour_t(IsInteger, AwarenessHour, Truth).

clock_hour_t(false, _, false).
clock_hour_t(true, AwarenessHour, Truth) :-
    LastHour #= 23,
    within_t(AwarenessHour, 0, LastHour, Truth).

calendar_day_t(Aware, false) :-
    var(Aware).
calendar_day_t(Aware, Truth) :-
    nonvar(Aware),
    functor(Aware, Name, Arity),
    =(Name/Arity, date/3, IsDateTerm),
    date_term_t(IsDateTerm, Aware, Truth).

date_term_t(false, _, false).
date_term_t(true, date(Year, Month, Day), Truth) :-
    integer_t(Year, YearIsInteger),
    integer_t(Month, MonthIsInteger),
    integer_t(Day, DayIsInteger),
    truth_and(YearIsInteger, MonthIsInteger, YearMonthIntegers),
    truth_and(YearMonthIntegers, DayIsInteger, AllIntegers),
    date_parts_t(AllIntegers, Year, Month, Day, Truth).

date_parts_t(false, _, _, _, false).
date_parts_t(true, Year, Month, Day, Truth) :-
    FirstYear #= 1,
    LastYear #= 9999,
    within_t(Year, FirstYear, LastYear, YearInRange),
    within_t(Month, 1, 12, MonthInRange),
    truth_and(YearInRange, MonthInRange, YearMonthInRange),
    day_in_month_t(YearMonthInRange, Year, Month, Day, DayInMonth),
    range_end_t(DayInMonth, Year, Month, Day, Truth).

day_in_month_t(false, _, _, _, false).
day_in_month_t(true, Year, Month, Day, Truth) :-
    month_last_day(Year, Month, LastDay),
    within_t(Day, 1, LastDay, Truth).

range_end_t(false, _, _, _, false).
range_end_t(true, Year, Month, Day, Truth) :-
    before_range_end_t(Year, Month, Day, Truth).

before_range_end_t(Year, _, _, true) :-
    Year #< 9999.
before_range_end_t(Year, Month, _, true) :-
    Year #= 9999,
    Month #< 12.
before_range_end_t(Year, Month, Day, true) :-
    Year #= 9999,
    Month #= 12,
    Day #< 29.
before_range_end_t(Year, Month, Day, false) :-
    Year #= 9999,
    Month #= 12,
    Day #> 28.

period_last_day(Aware, date(Year, Month, Day)) :-
    implements(eu_reg_1971_1182_art_3_2_a),
    implements(eu_reg_1971_1182_art_3_3),
    implements(eu_reg_1971_1182_art_3_4),
    period_days_value(Days, _),
    timedelta(Days, 0, PeriodLength),
    date_add(Aware, PeriodLength, date(Year, Month, Day)).

period_end_hour(AwarenessHour, EndHour) :-
    implements(eu_reg_1971_1182_art_3_1),
    implements(eu_reg_1971_1182_art_3_2),
    end_hour_offset_value(Offset, _),
    EndHour #= AwarenessHour + Offset.

period_position(HoursElapsed, within_period) :-
    implements(eu_reg_1971_1182_art_3_2_a),
    period_hours_value(Limit, _),
    HoursElapsed #=< Limit.
period_position(HoursElapsed, after_period) :-
    implements(eu_reg_1971_1182_art_3_2_a),
    period_hours_value(Limit, _),
    HoursElapsed #> Limit.

authority_notification_deadline(Aware, Deadline, Hours) :-
    implements(eu_reg_2016_679_art_33_1),
    period_hours_value(Hours, _),
    calendar_day_t(Aware, IsCalendarDay),
    deadline_for(IsCalendarDay, Aware, Deadline).

deadline_for(false, _, input_problems([wrong_type(awareness_date)])).
deadline_for(true, Aware, Deadline) :-
    implements(eu_reg_2016_679_art_33_1),
    period_last_day(Aware, Deadline).

authority_notification_period_end(Aware, AwarenessHour, PeriodEnd) :-
    calendar_day_t(Aware, IsCalendarDay),
    awareness_hour_t(AwarenessHour, IsClockHour),
    flag_problem(IsClockHour, wrong_type(awareness_hour), [], HourProblems),
    flag_problem(IsCalendarDay, wrong_type(awareness_date), HourProblems, Problems),
    period_end_for(Problems, Aware, AwarenessHour, PeriodEnd).

period_end_for([Problem|Problems], _, _, input_problems([Problem|Problems])).
period_end_for([], Aware, AwarenessHour, period_end(LastDay, EndHour)) :-
    implements(eu_reg_2016_679_art_33_1),
    period_last_day(Aware, LastDay),
    period_end_hour(AwarenessHour, EndHour).

breach_notification_verdict(Profile, HoursElapsed, Verdict, Cites) :-
    verdict_problems(Profile, HoursElapsed, Problems),
    verdict_for(Problems, Profile, HoursElapsed, Verdict, Cites).

verdict_problems(Profile, HoursElapsed, Problems) :-
    gdpr_arts33_34_breach_notification_input_problems(Profile, ProfileProblems),
    hours_elapsed_t(HoursElapsed, IsHoursElapsed),
    flag_problem(IsHoursElapsed, wrong_type(hours_elapsed), [], ArgumentProblems),
    append(ProfileProblems, ArgumentProblems, Problems).

verdict_for([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
verdict_for([], Profile, HoursElapsed, Verdict, Cites) :-
    key_state(Profile, breach_unlikely_to_result_in_risk, UnlikelyRisk),
    verdict_on_risk(UnlikelyRisk, Profile, HoursElapsed, Verdict),
    verdict_cites(Verdict, Cites).

verdict_cites(eligible, [cite(eu_reg_2016_679_art_33_1)]).
verdict_cites(ineligible, [cite(eu_reg_2016_679_art_33_1)]).
verdict_cites(notification_requirement_not_met(_), [cite(eu_reg_2016_679_art_33_1)]).
verdict_cites(indeterminate(_), []).
verdict_cites(needs_legal_review(_, _), []).

risk_not_ruled_out(false).
risk_not_ruled_out(unsure).

verdict_on_risk(absent, _, _, indeterminate([breach_unlikely_to_result_in_risk])).
verdict_on_risk(true, _, _, ineligible) :-
    implements(eu_reg_2016_679_art_33_1).
verdict_on_risk(UnlikelyRisk, Profile, HoursElapsed, Verdict) :-
    implements(eu_reg_2016_679_art_33_1),
    risk_not_ruled_out(UnlikelyRisk),
    period_position(HoursElapsed, Position),
    timing_verdict(Position, UnlikelyRisk, Profile, HoursElapsed, Verdict).

timing_verdict(within_period, UnlikelyRisk, Profile, HoursElapsed, Verdict) :-
    implements(eu_reg_2016_679_art_33_1),
    key_state(Profile, notification_made_without_undue_delay, WithoutDelay),
    within_period_verdict(WithoutDelay, UnlikelyRisk, HoursElapsed, Verdict).
timing_verdict(after_period, UnlikelyRisk, Profile, HoursElapsed, Verdict) :-
    implements(eu_reg_2016_679_art_33_1),
    key_state(Profile, notification_accompanied_by_reasons_for_delay, Reasons),
    after_period_verdict(Reasons, UnlikelyRisk, Profile, HoursElapsed, Verdict).

within_period_verdict(absent, _, _, indeterminate([notification_made_without_undue_delay])).
within_period_verdict(WithoutDelay, unsure, _, Review) :-
    present_judgement(WithoutDelay),
    risk_review([breach_unlikely_to_result_in_risk - unsure], Review).
within_period_verdict(true, false, _, eligible) :-
    implements(eu_reg_2016_679_art_33_1).
within_period_verdict(false, false, _, notification_requirement_not_met(without_undue_delay)) :-
    implements(eu_reg_2016_679_art_33_1).
within_period_verdict(unsure, false, HoursElapsed, needs_legal_review(open_textured(notification_made_without_undue_delay, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on([hours_elapsed - HoursElapsed, breach_unlikely_to_result_in_risk - false, notification_made_without_undue_delay - unsure])])) :-
    implements(eu_reg_2016_679_art_33_1).

after_period_verdict(absent, _, _, _, indeterminate([notification_accompanied_by_reasons_for_delay])).
after_period_verdict(false, unsure, _, _, Review) :-
    risk_review([breach_unlikely_to_result_in_risk - unsure], Review).
after_period_verdict(false, false, _, _, notification_requirement_not_met(reasons_for_delay)) :-
    implements(eu_reg_2016_679_art_33_1).
after_period_verdict(true, UnlikelyRisk, Profile, HoursElapsed, Verdict) :-
    implements(eu_reg_2016_679_art_33_1),
    key_state(Profile, delay_justified_by_reasons, Justified),
    justified_delay_verdict(Justified, UnlikelyRisk, HoursElapsed, Verdict).

justified_delay_verdict(absent, _, _, indeterminate([delay_justified_by_reasons])).
justified_delay_verdict(Justified, unsure, _, Review) :-
    present_judgement(Justified),
    risk_review([breach_unlikely_to_result_in_risk - unsure], Review).
justified_delay_verdict(true, false, _, eligible) :-
    implements(eu_reg_2016_679_art_33_1).
justified_delay_verdict(Justified, false, HoursElapsed, needs_legal_review(open_textured(delay_justified_by_reasons, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on([hours_elapsed - HoursElapsed, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - Justified])])) :-
    implements(eu_reg_2016_679_art_33_1),
    doubtful_reasons(Justified).

doubtful_reasons(false).
doubtful_reasons(unsure).

risk_review(Pairs, needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on(Pairs)])) :-
    implements(eu_reg_2016_679_art_33_1).

notification_obligation(Profile, Obligation) :-
    gdpr_arts33_34_breach_notification_input_problems(Profile, Problems),
    obligation_for(Problems, Profile, Obligation).

obligation_for([Problem|Problems], _, input_problems([Problem|Problems])).
obligation_for([], Profile, Obligation) :-
    key_state(Profile, party_role, PartyRole),
    obligation_for_role(PartyRole, Profile, Obligation).

obligation_for_role(absent, _, indeterminate([party_role])).
obligation_for_role(processor, _, [notify_controller(cite(eu_reg_2016_679_art_33_2))]) :-
    implements(eu_reg_2016_679_art_33_2).
obligation_for_role(controller, Profile, Obligation) :-
    implements(eu_reg_2016_679_art_33_1),
    key_state(Profile, breach_unlikely_to_result_in_risk, UnlikelyRisk),
    key_state(Profile, supervisory_authority_decision_on_communication, AuthorityState),
    authority_reading(AuthorityState, Authority, Reading),
    controller_obligation(UnlikelyRisk, Authority, Reading, Profile, Obligation).

authority_reading(absent, no_decision, defaulted) :-
    implements(eu_reg_2016_679_art_34_4).
authority_reading(Decision, Decision, stated) :-
    implements(eu_reg_2016_679_art_34_4),
    authority_value(Decision).

authority_value(no_decision).
authority_value(required_communication).
authority_value(decided_point_a_condition_met).
authority_value(decided_point_b_condition_met).
authority_value(decided_point_c_condition_met).

authority_decision_term(required_communication, communicate_to_data_subject(cite(eu_reg_2016_679_art_34_4))) :-
    implements(eu_reg_2016_679_art_34_4).
authority_decision_term(decided_point_a_condition_met, no_communication_required(cite(eu_reg_2016_679_art_34_4))) :-
    implements(eu_reg_2016_679_art_34_4).
authority_decision_term(decided_point_b_condition_met, no_communication_required(cite(eu_reg_2016_679_art_34_4))) :-
    implements(eu_reg_2016_679_art_34_4).
authority_decision_term(decided_point_c_condition_met, public_communication_or_similar_measure(cite(eu_reg_2016_679_art_34_4))) :-
    implements(eu_reg_2016_679_art_34_4).

controller_obligation(absent, _, _, _, indeterminate([breach_unlikely_to_result_in_risk])).
controller_obligation(UnlikelyRisk, Decision, stated, _, Obligation) :-
    implements(eu_reg_2016_679_art_34_4),
    authority_decision_term(Decision, Term),
    decided_risk_answer(UnlikelyRisk, Term, Obligation).
controller_obligation(true, no_decision, Reading, _, List) :-
    implements(eu_reg_2016_679_art_34_1),
    final_obligation_list(true, no_communication_required(cite(eu_reg_2016_679_art_34_1)), Reading, List).
controller_obligation(UnlikelyRisk, no_decision, Reading, Profile, Obligation) :-
    implements(eu_reg_2016_679_art_34_1),
    risk_not_ruled_out(UnlikelyRisk),
    key_state(Profile, breach_likely_to_result_in_high_risk, HighRisk),
    high_risk_obligation(HighRisk, UnlikelyRisk, Reading, Profile, Obligation).

decided_risk_answer(unsure, _, Review) :-
    obligation_review(breach_unlikely_to_result_in_risk, eu_reg_2016_679_art_33_1, [breach_unlikely_to_result_in_risk - unsure], [], stated, Review).
decided_risk_answer(UnlikelyRisk, Term, List) :-
    settled_risk(UnlikelyRisk),
    final_obligation_list(UnlikelyRisk, Term, stated, List).

settled_risk(true).
settled_risk(false).

high_risk_possible(true).
high_risk_possible(unsure).

high_risk_obligation(absent, _, _, _, indeterminate([breach_likely_to_result_in_high_risk])).
high_risk_obligation(false, false, Reading, _, List) :-
    implements(eu_reg_2016_679_art_34_1),
    final_obligation_list(false, no_communication_required(cite(eu_reg_2016_679_art_34_1)), Reading, List).
high_risk_obligation(false, unsure, Reading, _, Review) :-
    obligation_review(breach_unlikely_to_result_in_risk, eu_reg_2016_679_art_33_1, [breach_unlikely_to_result_in_risk - unsure], [], Reading, Review).
high_risk_obligation(HighRisk, UnlikelyRisk, Reading, Profile, Obligation) :-
    implements(eu_reg_2016_679_art_34_3),
    high_risk_possible(HighRisk),
    key_state(Profile, appropriate_protection_measures_applied_to_affected_data, ProtectionMeasures),
    key_state(Profile, subsequent_measures_ensure_high_risk_no_longer_likely, SubsequentMeasures),
    key_state(Profile, communication_would_involve_disproportionate_effort, DisproportionateEffort),
    exemption_outcome(ProtectionMeasures, SubsequentMeasures, DisproportionateEffort, Outcome),
    exemption_obligation(Outcome, UnlikelyRisk, HighRisk, Reading, Obligation).

not_true_state(absent).
not_true_state(false).
not_true_state(unsure).

unsettled_state(false).
unsettled_state(unsure).

exemption_outcome(true, _, _, term(no_communication_required(cite(eu_reg_2016_679_art_34_3_a)))) :-
    implements(eu_reg_2016_679_art_34_3_a).
exemption_outcome(ProtectionMeasures, true, _, term(no_communication_required(cite(eu_reg_2016_679_art_34_3_b)))) :-
    implements(eu_reg_2016_679_art_34_3_b),
    not_true_state(ProtectionMeasures).
exemption_outcome(absent, SubsequentMeasures, _, missing(appropriate_protection_measures_applied_to_affected_data)) :-
    implements(eu_reg_2016_679_art_34_3_a),
    not_true_state(SubsequentMeasures).
exemption_outcome(ProtectionMeasures, absent, _, missing(subsequent_measures_ensure_high_risk_no_longer_likely)) :-
    implements(eu_reg_2016_679_art_34_3_b),
    unsettled_state(ProtectionMeasures).
exemption_outcome(ProtectionMeasures, SubsequentMeasures, absent, missing(communication_would_involve_disproportionate_effort)) :-
    implements(eu_reg_2016_679_art_34_3_c),
    unsettled_state(ProtectionMeasures),
    unsettled_state(SubsequentMeasures).
exemption_outcome(unsure, SubsequentMeasures, DisproportionateEffort, unsure(appropriate_protection_measures_applied_to_affected_data, eu_reg_2016_679_art_34_3_a, [appropriate_protection_measures_applied_to_affected_data - unsure])) :-
    implements(eu_reg_2016_679_art_34_3_a),
    unsettled_state(SubsequentMeasures),
    present_judgement(DisproportionateEffort).
exemption_outcome(false, unsure, DisproportionateEffort, unsure(subsequent_measures_ensure_high_risk_no_longer_likely, eu_reg_2016_679_art_34_3_b, [appropriate_protection_measures_applied_to_affected_data - false, subsequent_measures_ensure_high_risk_no_longer_likely - unsure])) :-
    implements(eu_reg_2016_679_art_34_3_b),
    present_judgement(DisproportionateEffort).
exemption_outcome(false, false, unsure, unsure(communication_would_involve_disproportionate_effort, eu_reg_2016_679_art_34_3_c, [appropriate_protection_measures_applied_to_affected_data - false, subsequent_measures_ensure_high_risk_no_longer_likely - false, communication_would_involve_disproportionate_effort - unsure])) :-
    implements(eu_reg_2016_679_art_34_3_c).
exemption_outcome(false, false, true, term(public_communication_or_similar_measure(cite(eu_reg_2016_679_art_34_3_c)))) :-
    implements(eu_reg_2016_679_art_34_3_c).
exemption_outcome(false, false, false, term(communicate_to_data_subject(cite(eu_reg_2016_679_art_34_1)))) :-
    implements(eu_reg_2016_679_art_34_1).

outcome_present(term(_)).
outcome_present(unsure(_, _, _)).

exemption_obligation(missing(Key), _, _, _, indeterminate([Key])).
exemption_obligation(Outcome, unsure, _, Reading, Review) :-
    outcome_present(Outcome),
    obligation_review(breach_unlikely_to_result_in_risk, eu_reg_2016_679_art_33_1, [breach_unlikely_to_result_in_risk - unsure], [], Reading, Review).
exemption_obligation(Outcome, false, unsure, Reading, Review) :-
    outcome_present(Outcome),
    obligation_review(breach_likely_to_result_in_high_risk, eu_reg_2016_679_art_34_1, [breach_unlikely_to_result_in_risk - false, breach_likely_to_result_in_high_risk - unsure], [], Reading, Review).
exemption_obligation(term(Term), false, true, Reading, List) :-
    implements(eu_reg_2016_679_art_34_1),
    final_obligation_list(false, Term, Reading, List).
exemption_obligation(unsure(Key, CitationKey, ExemptionPairs), false, true, Reading, Review) :-
    obligation_review(Key, CitationKey, [breach_unlikely_to_result_in_risk - false, breach_likely_to_result_in_high_risk - true], ExemptionPairs, Reading, Review).

obligation_review(Key, CitationKey, RiskPairs, ExemptionPairs, Reading, needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)])) :-
    pairs_with_default(Reading, RiskPairs, ExemptionPairs, Pairs).

pairs_with_default(stated, RiskPairs, ExemptionPairs, Pairs) :-
    append(RiskPairs, ExemptionPairs, Pairs).
pairs_with_default(defaulted, RiskPairs, ExemptionPairs, Pairs) :-
    append(RiskPairs, [supervisory_authority_decision_on_communication - no_decision|ExemptionPairs], Pairs).

final_obligation_list(UnlikelyRisk, ArticleThirtyFourTerm, Reading, [ArticleThirtyThreeTerm, document_breach(cite(eu_reg_2016_679_art_33_5)), ArticleThirtyFourTerm|Tail]) :-
    implements(eu_reg_2016_679_art_33_5),
    article_thirty_three_term(UnlikelyRisk, ArticleThirtyThreeTerm),
    default_tail(Reading, Tail).

article_thirty_three_term(true, no_notification_required(cite(eu_reg_2016_679_art_33_1))) :-
    implements(eu_reg_2016_679_art_33_1).
article_thirty_three_term(false, notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1))) :-
    implements(eu_reg_2016_679_art_33_1).

default_tail(defaulted, [inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])]).
default_tail(stated, []).

crisp_item_status(absent, possible).
crisp_item_status(false, included).
crisp_item_status(true, excluded).

open_crisp_state(absent).
open_crisp_state(false).

pending_judgement(absent).
pending_judgement(unsure).

not_false_judgement(absent).
not_false_judgement(true).
not_false_judgement(unsure).

judged_item_status(true, _, excluded).
judged_item_status(CrispState, false, excluded) :-
    open_crisp_state(CrispState).
judged_item_status(false, true, included).
judged_item_status(false, JudgementState, possible) :-
    pending_judgement(JudgementState).
judged_item_status(absent, JudgementState, possible) :-
    not_false_judgement(JudgementState).

needed_unless_false(false, false).
needed_unless_false(absent, true).
needed_unless_false(true, true).
needed_unless_false(unsure, true).

needed_when_false(false, true).
needed_when_false(absent, false).
needed_when_false(true, false).

missing_if_needed(false, _, _, []).
missing_if_needed(true, absent, Key, [Key]).
missing_if_needed(true, State, _, []) :-
    present_judgement(State).

waiting_t(CrispState, JudgementState, Truth) :-
    =(CrispState, false, CrispFalse),
    =(JudgementState, unsure, JudgementUnsure),
    truth_and(CrispFalse, JudgementUnsure, Truth).

read_pair(false, Key, State, [Key - State]).
read_pair(true, _, _, []).
read_pair(absent, _, _, []).

included_items([], []).
included_items([Item - Status|Rest], Items) :-
    included_items(Rest, LaterItems),
    add_included(Status, Item, LaterItems, Items).

add_included(included, Item, Items, [Item|Items]).
add_included(possible, _, Items, Items).
add_included(excluded, _, Items, Items).

status_counts([], 0, 0).
status_counts([_ - Status|Rest], Included, Possible) :-
    status_counts(Rest, LaterIncluded, LaterPossible),
    status_increment(Status, LaterIncluded, LaterPossible, Included, Possible).

status_increment(included, LaterIncluded, LaterPossible, Included, Possible) :-
    Included #= LaterIncluded + 1,
    Possible #= LaterPossible + 1.
status_increment(possible, LaterIncluded, LaterPossible, LaterIncluded, Possible) :-
    Possible #= LaterPossible + 1.
status_increment(excluded, LaterIncluded, LaterPossible, LaterIncluded, LaterPossible).

authority_notification_content_check(Profile, Result) :-
    gdpr_arts33_34_breach_notification_input_problems(Profile, Problems),
    notification_content_for(Problems, Profile, Result).

notification_content_for([Problem|Problems], _, input_problems([Problem|Problems])).
notification_content_for([], Profile, Result) :-
    implements(eu_reg_2016_679_art_33_3),
    key_state(Profile, notification_describes_nature_of_breach, Nature),
    key_state(Profile, notification_gives_categories_and_approximate_numbers, Categories),
    key_state(Profile, categories_and_approximate_numbers_possible, Possible),
    key_state(Profile, notification_gives_contact_point, Contact),
    key_state(Profile, notification_describes_likely_consequences, Consequences),
    key_state(Profile, notification_describes_measures_taken_or_proposed, Measures),
    key_state(Profile, notification_describes_mitigation_measures, Mitigation),
    key_state(Profile, mitigation_measures_appropriate, Appropriate),
    key_state(Profile, information_not_possible_to_provide_at_the_same_time, Phases),
    Content = notification_content(Nature, Categories, Possible, Contact, Consequences, Measures, Mitigation, Appropriate, Phases),
    notification_item_statuses(Content, Statuses),
    notification_missing_keys(Content, Statuses, Missing),
    notification_after_missing(Missing, Content, Statuses, Result).

notification_item_statuses(notification_content(Nature, Categories, Possible, Contact, Consequences, Measures, Mitigation, Appropriate, _), [nature_of_breach - NatureStatus, categories_and_approximate_numbers - CategoriesStatus, contact_point - ContactStatus, likely_consequences - ConsequencesStatus, measures_taken_or_proposed - MeasuresStatus, mitigation_measures - MitigationStatus]) :-
    implements(eu_reg_2016_679_art_33_3_a),
    implements(eu_reg_2016_679_art_33_3_b),
    implements(eu_reg_2016_679_art_33_3_c),
    implements(eu_reg_2016_679_art_33_3_d),
    crisp_item_status(Nature, NatureStatus),
    judged_item_status(Categories, Possible, CategoriesStatus),
    crisp_item_status(Contact, ContactStatus),
    crisp_item_status(Consequences, ConsequencesStatus),
    crisp_item_status(Measures, MeasuresStatus),
    judged_item_status(Mitigation, Appropriate, MitigationStatus).

notification_missing_keys(notification_content(Nature, Categories, Possible, Contact, Consequences, Measures, Mitigation, Appropriate, Phases), Statuses, Missing) :-
    implements(eu_reg_2016_679_art_33_4),
    needed_unless_false(Possible, CategoriesNeeded),
    needed_when_false(Categories, PossibleNeeded),
    needed_unless_false(Appropriate, MitigationNeeded),
    needed_when_false(Mitigation, AppropriateNeeded),
    phases_needed(Statuses, PhasesNeeded),
    missing_if_needed(true, Nature, notification_describes_nature_of_breach, MissingNature),
    missing_if_needed(CategoriesNeeded, Categories, notification_gives_categories_and_approximate_numbers, MissingCategories),
    missing_if_needed(PossibleNeeded, Possible, categories_and_approximate_numbers_possible, MissingPossible),
    missing_if_needed(true, Contact, notification_gives_contact_point, MissingContact),
    missing_if_needed(true, Consequences, notification_describes_likely_consequences, MissingConsequences),
    missing_if_needed(true, Measures, notification_describes_measures_taken_or_proposed, MissingMeasures),
    missing_if_needed(MitigationNeeded, Mitigation, notification_describes_mitigation_measures, MissingMitigation),
    missing_if_needed(AppropriateNeeded, Appropriate, mitigation_measures_appropriate, MissingAppropriate),
    missing_if_needed(PhasesNeeded, Phases, information_not_possible_to_provide_at_the_same_time, MissingPhases),
    append([MissingNature, MissingCategories, MissingPossible, MissingContact, MissingConsequences, MissingMeasures, MissingMitigation, MissingAppropriate, MissingPhases], Missing).

phases_needed(Statuses, Needed) :-
    implements(eu_reg_2016_679_art_33_4),
    status_counts(Statuses, Included, Possible),
    phases_needed_by_count(Included, Possible, Needed).

phases_needed_by_count(Included, _, true) :-
    Included #>= 1.
phases_needed_by_count(Included, Possible, true) :-
    Included #= 0,
    Possible #>= 2.
phases_needed_by_count(Included, Possible, false) :-
    Included #= 0,
    Possible #< 2.

notification_after_missing([Key|Keys], _, _, indeterminate([Key|Keys])).
notification_after_missing([], Content, Statuses, Result) :-
    Content = notification_content(_, Categories, Possible, _, _, _, Mitigation, Appropriate, Phases),
    waiting_t(Categories, Possible, CategoriesWaits),
    waiting_t(Mitigation, Appropriate, MitigationWaits),
    truth_or(CategoriesWaits, MitigationWaits, SomeItemWaits),
    phases_wait(Phases, SomeItemWaits, CategoriesWaits, MitigationWaits, Content, Statuses, Result).

phases_wait(absent, true, _, _, _, _, indeterminate([information_not_possible_to_provide_at_the_same_time])) :-
    implements(eu_reg_2016_679_art_33_4).
phases_wait(absent, false, CategoriesWaits, MitigationWaits, Content, Statuses, Result) :-
    notification_referral(CategoriesWaits, MitigationWaits, Content, Statuses, Result).
phases_wait(Phases, _, CategoriesWaits, MitigationWaits, Content, Statuses, Result) :-
    present_judgement(Phases),
    notification_referral(CategoriesWaits, MitigationWaits, Content, Statuses, Result).

notification_referral(true, _, _, _, needs_legal_review(open_textured(categories_and_approximate_numbers_possible, cite(eu_reg_2016_679_art_33_3_a)), [inputs_relied_on([categories_and_approximate_numbers_possible - unsure])])) :-
    implements(eu_reg_2016_679_art_33_3_a).
notification_referral(false, true, Content, _, needs_legal_review(open_textured(mitigation_measures_appropriate, cite(eu_reg_2016_679_art_33_3_d)), [inputs_relied_on(Pairs)])) :-
    implements(eu_reg_2016_679_art_33_3_d),
    Content = notification_content(_, Categories, Possible, _, _, _, _, _, _),
    read_pair(Categories, categories_and_approximate_numbers_possible, Possible, PossiblePairs),
    append(PossiblePairs, [mitigation_measures_appropriate - unsure], Pairs).
notification_referral(false, false, Content, Statuses, Result) :-
    implements(eu_reg_2016_679_art_33_3),
    included_items(Statuses, Items),
    notification_items_result(Items, Content, Result).

notification_items_result([], _, all_requirements_met) :-
    implements(eu_reg_2016_679_art_33_3).
notification_items_result([Item|Items], Content, Result) :-
    implements(eu_reg_2016_679_art_33_4),
    Content = notification_content(_, _, _, _, _, _, _, _, Phases),
    phases_result(Phases, [Item|Items], Content, Result).

phases_result(true, Items, _, information_to_follow_in_phases(Items)) :-
    implements(eu_reg_2016_679_art_33_4).
phases_result(false, Items, _, requirements_not_met(Items)) :-
    implements(eu_reg_2016_679_art_33_3).
phases_result(unsure, _, Content, needs_legal_review(open_textured(information_not_possible_to_provide_at_the_same_time, cite(eu_reg_2016_679_art_33_4)), [inputs_relied_on(Pairs)])) :-
    implements(eu_reg_2016_679_art_33_4),
    Content = notification_content(_, Categories, Possible, _, _, _, Mitigation, Appropriate, _),
    read_pair(Categories, categories_and_approximate_numbers_possible, Possible, PossiblePairs),
    read_pair(Mitigation, mitigation_measures_appropriate, Appropriate, AppropriatePairs),
    append([PossiblePairs, AppropriatePairs, [information_not_possible_to_provide_at_the_same_time - unsure]], Pairs).

data_subject_communication_check(Profile, Result) :-
    gdpr_arts33_34_breach_notification_input_problems(Profile, Problems),
    communication_content_for(Problems, Profile, Result).

communication_content_for([Problem|Problems], _, input_problems([Problem|Problems])).
communication_content_for([], Profile, Result) :-
    implements(eu_reg_2016_679_art_34_2),
    key_state(Profile, mitigation_measures_appropriate, Appropriate),
    key_state(Profile, communication_made_without_undue_delay, WithoutDelay),
    key_state(Profile, communication_describes_nature_in_clear_and_plain_language, ClearLanguage),
    key_state(Profile, communication_gives_contact_point, Contact),
    key_state(Profile, communication_describes_likely_consequences, Consequences),
    key_state(Profile, communication_describes_measures_taken_or_proposed, Measures),
    key_state(Profile, communication_describes_mitigation_measures, Mitigation),
    needed_unless_false(Appropriate, MitigationNeeded),
    needed_when_false(Mitigation, AppropriateNeeded),
    missing_if_needed(AppropriateNeeded, Appropriate, mitigation_measures_appropriate, MissingAppropriate),
    missing_if_needed(true, WithoutDelay, communication_made_without_undue_delay, MissingDelay),
    missing_if_needed(true, ClearLanguage, communication_describes_nature_in_clear_and_plain_language, MissingLanguage),
    missing_if_needed(true, Contact, communication_gives_contact_point, MissingContact),
    missing_if_needed(true, Consequences, communication_describes_likely_consequences, MissingConsequences),
    missing_if_needed(true, Measures, communication_describes_measures_taken_or_proposed, MissingMeasures),
    missing_if_needed(MitigationNeeded, Mitigation, communication_describes_mitigation_measures, MissingMitigation),
    append([MissingAppropriate, MissingDelay, MissingLanguage, MissingContact, MissingConsequences, MissingMeasures, MissingMitigation], Missing),
    Content = communication_content(Appropriate, WithoutDelay, ClearLanguage, Contact, Consequences, Measures, Mitigation),
    communication_after_missing(Missing, Content, Result).

communication_after_missing([Key|Keys], _, indeterminate([Key|Keys])).
communication_after_missing([], Content, Result) :-
    Content = communication_content(Appropriate, WithoutDelay, ClearLanguage, _, _, _, Mitigation),
    waiting_t(Mitigation, Appropriate, AppropriateRefers),
    =(WithoutDelay, unsure, DelayRefers),
    =(ClearLanguage, unsure, LanguageRefers),
    communication_referral(AppropriateRefers, DelayRefers, LanguageRefers, Content, Result).

communication_referral(true, _, _, _, needs_legal_review(open_textured(mitigation_measures_appropriate, cite(eu_reg_2016_679_art_33_3_d)), [inputs_relied_on([mitigation_measures_appropriate - unsure])])) :-
    implements(eu_reg_2016_679_art_33_3_d).
communication_referral(false, true, _, Content, needs_legal_review(open_textured(communication_made_without_undue_delay, cite(eu_reg_2016_679_art_34_1)), [inputs_relied_on(Pairs)])) :-
    implements(eu_reg_2016_679_art_34_1),
    Content = communication_content(Appropriate, _, _, _, _, _, Mitigation),
    read_pair(Mitigation, mitigation_measures_appropriate, Appropriate, AppropriatePairs),
    append(AppropriatePairs, [communication_made_without_undue_delay - unsure], Pairs).
communication_referral(false, false, true, Content, needs_legal_review(open_textured(communication_describes_nature_in_clear_and_plain_language, cite(eu_reg_2016_679_art_34_2)), [inputs_relied_on(Pairs)])) :-
    implements(eu_reg_2016_679_art_34_2),
    Content = communication_content(Appropriate, WithoutDelay, _, _, _, _, Mitigation),
    read_pair(Mitigation, mitigation_measures_appropriate, Appropriate, AppropriatePairs),
    append(AppropriatePairs, [communication_made_without_undue_delay - WithoutDelay, communication_describes_nature_in_clear_and_plain_language - unsure], Pairs).
communication_referral(false, false, false, Content, Result) :-
    implements(eu_reg_2016_679_art_34_2),
    communication_item_statuses(Content, Statuses),
    included_items(Statuses, Items),
    communication_items_result(Items, Result).

communication_item_statuses(communication_content(Appropriate, WithoutDelay, ClearLanguage, Contact, Consequences, Measures, Mitigation), [without_undue_delay - DelayStatus, nature_of_breach_in_clear_and_plain_language - LanguageStatus, contact_point - ContactStatus, likely_consequences - ConsequencesStatus, measures_taken_or_proposed - MeasuresStatus, mitigation_measures - MitigationStatus]) :-
    implements(eu_reg_2016_679_art_34_1),
    implements(eu_reg_2016_679_art_34_2),
    implements(eu_reg_2016_679_art_33_3_b),
    implements(eu_reg_2016_679_art_33_3_c),
    implements(eu_reg_2016_679_art_33_3_d),
    crisp_item_status(WithoutDelay, DelayStatus),
    crisp_item_status(ClearLanguage, LanguageStatus),
    crisp_item_status(Contact, ContactStatus),
    crisp_item_status(Consequences, ConsequencesStatus),
    crisp_item_status(Measures, MeasuresStatus),
    judged_item_status(Mitigation, Appropriate, MitigationStatus).

communication_items_result([], all_requirements_met) :-
    implements(eu_reg_2016_679_art_34_2).
communication_items_result([Item|Items], requirements_not_met([Item|Items])) :-
    implements(eu_reg_2016_679_art_34_2).

no_notification_required(cite(CitationKey)) :-
    atom(CitationKey).

notify_supervisory_authority(cite(CitationKey)) :-
    atom(CitationKey).

notify_controller(cite(CitationKey)) :-
    atom(CitationKey).

document_breach(cite(CitationKey)) :-
    atom(CitationKey).

communicate_to_data_subject(cite(CitationKey)) :-
    atom(CitationKey).

no_communication_required(cite(CitationKey)) :-
    atom(CitationKey).

public_communication_or_similar_measure(cite(CitationKey)) :-
    atom(CitationKey).

indeterminate([MissingKey|MissingKeys]) :-
    atom(MissingKey),
    clausal_is_list(MissingKeys).

needs_legal_review(open_textured(Key, cite(CitationKey)), Context) :-
    atom(Key),
    atom(CitationKey),
    clausal_is_list(Context).

open_textured(Key, cite(CitationKey)) :-
    atom(Key),
    atom(CitationKey).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

provenance(Clause, Citations) :-
    atom(Clause),
    clausal_is_list(Citations).

input_problems([_Problem|Problems]) :-
    clausal_is_list(Problems).

wrong_type(Key) :-
    atom(Key).

duplicate_key(Key) :-
    atom(Key).

contradictory_inputs([FirstKey, SecondKey]) :-
    atom(FirstKey),
    atom(SecondKey).

notification_requirement_not_met(without_undue_delay).
notification_requirement_not_met(reasons_for_delay).

period_end(date(Year, Month, Day), EndHour) :-
    integer(Year),
    integer(Month),
    integer(Day),
    integer(EndHour).

requirements_not_met([Item|Items]) :-
    atom(Item),
    clausal_is_list(Items).

information_to_follow_in_phases([Item|Items]) :-
    atom(Item),
    clausal_is_list(Items).

decide_breach_notification_verdict(notification(Profile, HoursElapsed), breach_notification_verdict_verdict(Status, Citations)) :-
    breach_notification_verdict(Profile, HoursElapsed, Status, Citations).

breach_notification_verdict_status(Subject, Status) :-
    decide_breach_notification_verdict(Subject, breach_notification_verdict_verdict(Status, _Citations)).

breach_notification_verdict_checklist(notification(Profile, HoursElapsed), Items) :-
    verdict_problems(Profile, HoursElapsed, Problems),
    checklist_for(Problems, Profile, HoursElapsed, Items).

checklist_for([Problem|Problems], _, _, [item(input_check, unmet(input_problems([Problem|Problems])), cite(eu_reg_2016_679_art_33_1))]).
checklist_for([], Profile, HoursElapsed, [item(notification_duty_arises, DutyStatus, cite(eu_reg_2016_679_art_33_1)), item(notification_period, PeriodStatus, cite(eu_reg_2016_679_art_33_1))]) :-
    implements(eu_reg_2016_679_art_33_1),
    key_state(Profile, breach_unlikely_to_result_in_risk, UnlikelyRisk),
    duty_item_status(UnlikelyRisk, DutyStatus),
    period_position(HoursElapsed, Position),
    period_item_status(Position, PeriodStatus).

duty_item_status(absent, unknown([breach_unlikely_to_result_in_risk])).
duty_item_status(unsure, unknown([breach_unlikely_to_result_in_risk])).
duty_item_status(false, met) :-
    implements(eu_reg_2016_679_art_33_1).
duty_item_status(true, unmet(breach_unlikely_to_result_in_risk)) :-
    implements(eu_reg_2016_679_art_33_1).

period_item_status(within_period, met) :-
    implements(eu_reg_2016_679_art_33_1).
period_item_status(after_period, unmet(notified_after_the_period)) :-
    implements(eu_reg_2016_679_art_33_1).

breach_notification_verdict_decision_resolvable(Subject) :-
    decide_breach_notification_verdict(Subject, _Verdict).

test(deadline_crosses_a_month_end) :-
    authority_notification_deadline(date(2025, 10, 31), Deadline, Hours),
    Deadline = date(2025, 11, 3),
    Hours == 72.
test(deadline_reaches_a_leap_day) :-
    authority_notification_deadline(date(2032, 2, 26), date(2032, 2, 29), 72).
test(deadline_crosses_a_leap_day) :-
    authority_notification_deadline(date(2032, 2, 27), date(2032, 3, 1), 72).
test(deadline_crosses_a_year_end) :-
    authority_notification_deadline(date(2025, 12, 30), date(2026, 1, 2), 72).
test(deadline_refuses_a_day_that_does_not_exist) :-
    authority_notification_deadline(date(2025, 2, 30), input_problems([wrong_type(awareness_date)]), 72).
test(deadline_refuses_the_end_of_the_range) :-
    authority_notification_deadline(date(9999, 12, 29), input_problems([wrong_type(awareness_date)]), 72).
test(deadline_keeps_the_last_day_of_the_range) :-
    authority_notification_deadline(date(9999, 12, 28), date(9999, 12, 31), 72).
test(deadline_refuses_an_unbound_date) :-
    authority_notification_deadline(_, input_problems([wrong_type(awareness_date)]), 72).
test(deadline_has_one_solution) :-
    findall(Deadline - Hours, authority_notification_deadline(date(2025, 10, 31), Deadline, Hours), Answers),
    length(Answers, 1).
test(period_end_is_the_full_hour_after_awareness) :-
    authority_notification_period_end(date(2025, 10, 31), 10, period_end(date(2025, 11, 3), 11)).
test(period_end_at_the_end_of_a_day) :-
    authority_notification_period_end(date(2025, 12, 30), 23, period_end(date(2026, 1, 2), 24)).
test(period_end_names_both_arguments_at_fault) :-
    authority_notification_period_end(date(2025, 13, 1), 24, PeriodEnd),
    PeriodEnd == input_problems([wrong_type(awareness_date), wrong_type(awareness_hour)]).
test(period_end_refuses_a_bad_hour_only) :-
    authority_notification_period_end(date(2025, 1, 1), -1, input_problems([wrong_type(awareness_hour)])).
test(unlikely_risk_is_ineligible_whatever_the_hours) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, true)], 500, ineligible, [cite(eu_reg_2016_679_art_33_1)]).
test(an_absent_risk_judgement_is_named) :-
    breach_notification_verdict([], 10, indeterminate([breach_unlikely_to_result_in_risk]), []).
test(in_time_and_without_undue_delay_is_eligible) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 72, eligible, [cite(eu_reg_2016_679_art_33_1)]).
test(in_time_but_unduly_delayed) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, false)], 72, notification_requirement_not_met(without_undue_delay), [cite(eu_reg_2016_679_art_33_1)]).
test(late_without_reasons) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_accompanied_by_reasons_for_delay, false)], 73, notification_requirement_not_met(reasons_for_delay), [cite(eu_reg_2016_679_art_33_1)]).
test(late_with_reasons_judged_unjustified_refers) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_accompanied_by_reasons_for_delay, true), attribute(delay_justified_by_reasons, false)], 73, Verdict, Cites),
    Verdict == needs_legal_review(open_textured(delay_justified_by_reasons, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on([hours_elapsed - 73, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - false])]),
    Cites == [].
test(late_with_justified_reasons_is_eligible) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_accompanied_by_reasons_for_delay, true), attribute(delay_justified_by_reasons, true)], 100, eligible, _).
test(a_missing_key_comes_before_an_unsure_risk) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, unsure)], 10, indeterminate([notification_made_without_undue_delay]), []).
test(an_unsure_risk_refers_on_the_risk) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, unsure), attribute(notification_made_without_undue_delay, true)], 10, Verdict, []),
    Verdict == needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]).
test(a_negative_hour_count_is_refused) :-
    breach_notification_verdict([], -1, input_problems([wrong_type(hours_elapsed)]), []).
test(profile_problems_come_before_argument_problems) :-
    breach_notification_verdict(not_a_profile, -1, Verdict, []),
    Verdict == input_problems([wrong_type(profile), wrong_type(hours_elapsed)]).
test(the_verdict_has_one_solution) :-
    findall(Verdict - Cites, breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 5, Verdict, Cites), Answers),
    length(Answers, 1).
test(the_processor_notifies_the_controller) :-
    notification_obligation([attribute(party_role, processor)], [notify_controller(cite(eu_reg_2016_679_art_33_2))]).
test(an_absent_party_role_is_named) :-
    notification_obligation([], indeterminate([party_role])).
test(the_order_example_with_a_present_decision) :-
    notification_obligation([attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, true), attribute(party_role, controller), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(appropriate_protection_measures_applied_to_affected_data, false), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, false), attribute(communication_would_involve_disproportionate_effort, true)], Obligation),
    Obligation == [notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), public_communication_or_similar_measure(cite(eu_reg_2016_679_art_34_3_c))].
test(a_defaulted_answer_shows_the_default) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true)], Obligation),
    Obligation == [no_notification_required(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), no_communication_required(cite(eu_reg_2016_679_art_34_1)), inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])].
test(an_absent_high_risk_judgement_is_named) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false)], indeterminate([breach_likely_to_result_in_high_risk])).
test(an_unsure_risk_referral_carries_the_default_pair) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, unsure), attribute(breach_likely_to_result_in_high_risk, false)], Obligation),
    Obligation == needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure, supervisory_authority_decision_on_communication - no_decision])]).
test(a_requirement_of_the_authority_governs) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true), attribute(supervisory_authority_decision_on_communication, required_communication)], Obligation),
    Obligation == [no_notification_required(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), communicate_to_data_subject(cite(eu_reg_2016_679_art_34_4))].
test(an_absent_exemption_key_comes_before_an_unsure_one) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, true), attribute(appropriate_protection_measures_applied_to_affected_data, unsure)], indeterminate([subsequent_measures_ensure_high_risk_no_longer_likely])).
test(a_true_point_b_decides_beside_an_absent_point_a) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, true), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, true)], Obligation),
    Obligation == [notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), no_communication_required(cite(eu_reg_2016_679_art_34_3_b))].
test(an_unsure_point_c_refers_with_the_default_pair) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, true), attribute(appropriate_protection_measures_applied_to_affected_data, false), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, false), attribute(communication_would_involve_disproportionate_effort, unsure)], Obligation),
    Obligation == needs_legal_review(open_textured(communication_would_involve_disproportionate_effort, cite(eu_reg_2016_679_art_34_3_c)), [inputs_relied_on([breach_unlikely_to_result_in_risk - false, breach_likely_to_result_in_high_risk - true, supervisory_authority_decision_on_communication - no_decision, appropriate_protection_measures_applied_to_affected_data - false, subsequent_measures_ensure_high_risk_no_longer_likely - false, communication_would_involve_disproportionate_effort - unsure])]).
test(a_wrong_decision_value_is_never_defaulted) :-
    notification_obligation([attribute(party_role, controller), attribute(supervisory_authority_decision_on_communication, unsure)], input_problems([wrong_type(supervisory_authority_decision_on_communication)])).
test(the_obligation_has_one_solution) :-
    findall(Obligation, notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, false)], Obligation), Answers),
    length(Answers, 1).
test(a_complete_notification_meets_every_requirement) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true)], all_requirements_met).
test(a_missing_item_may_follow_in_phases) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, true)], information_to_follow_in_phases([nature_of_breach])).
test(a_missing_item_not_in_phases_is_not_met) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, false)], requirements_not_met([nature_of_breach])).
test(an_empty_notification_names_every_needed_key) :-
    authority_notification_content_check([], Result),
    Result == indeterminate([notification_describes_nature_of_breach, notification_gives_categories_and_approximate_numbers, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures_taken_or_proposed, notification_describes_mitigation_measures, information_not_possible_to_provide_at_the_same_time]).
test(the_phases_key_waits_beside_an_unsure_judgement) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_categories_and_approximate_numbers, false), attribute(categories_and_approximate_numbers_possible, unsure), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true)], indeterminate([information_not_possible_to_provide_at_the_same_time])).
test(an_unsure_possibility_refers) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_categories_and_approximate_numbers, false), attribute(categories_and_approximate_numbers_possible, unsure), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, true)], Result),
    Result == needs_legal_review(open_textured(categories_and_approximate_numbers_possible, cite(eu_reg_2016_679_art_33_3_a)), [inputs_relied_on([categories_and_approximate_numbers_possible - unsure])]).
test(a_complete_communication_meets_every_requirement) :-
    data_subject_communication_check([attribute(communication_made_without_undue_delay, true), attribute(communication_describes_nature_in_clear_and_plain_language, true), attribute(communication_gives_contact_point, true), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, true)], all_requirements_met).
test(a_delayed_communication_is_not_met) :-
    data_subject_communication_check([attribute(communication_made_without_undue_delay, false), attribute(communication_describes_nature_in_clear_and_plain_language, true), attribute(communication_gives_contact_point, true), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, true)], requirements_not_met([without_undue_delay])).
test(an_unsure_delay_of_the_communication_refers) :-
    data_subject_communication_check([attribute(communication_made_without_undue_delay, unsure), attribute(communication_describes_nature_in_clear_and_plain_language, true), attribute(communication_gives_contact_point, true), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, true)], Result),
    Result == needs_legal_review(open_textured(communication_made_without_undue_delay, cite(eu_reg_2016_679_art_34_1)), [inputs_relied_on([communication_made_without_undue_delay - unsure])]).
test(an_empty_communication_names_every_needed_key) :-
    data_subject_communication_check([], Result),
    Result == indeterminate([communication_made_without_undue_delay, communication_describes_nature_in_clear_and_plain_language, communication_gives_contact_point, communication_describes_likely_consequences, communication_describes_measures_taken_or_proposed, communication_describes_mitigation_measures]).
test(the_facade_scores_the_notification) :-
    decide_breach_notification_verdict(notification([attribute(breach_unlikely_to_result_in_risk, true)], 5), breach_notification_verdict_verdict(ineligible, [cite(eu_reg_2016_679_art_33_1)])).
test(the_status_projection) :-
    breach_notification_verdict_status(notification([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 5), eligible).
test(the_checklist_has_one_row_per_ground) :-
    breach_notification_verdict_checklist(notification([attribute(breach_unlikely_to_result_in_risk, false)], 80), Items),
    Items == [item(notification_duty_arises, met, cite(eu_reg_2016_679_art_33_1)), item(notification_period, unmet(notified_after_the_period), cite(eu_reg_2016_679_art_33_1))].

test(unlikely_risk_is_not_eligible, fail) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, true)], 500, eligible, _).
test(late_is_never_ineligible, fail) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_accompanied_by_reasons_for_delay, true), attribute(delay_justified_by_reasons, false)], 73, ineligible, _).
