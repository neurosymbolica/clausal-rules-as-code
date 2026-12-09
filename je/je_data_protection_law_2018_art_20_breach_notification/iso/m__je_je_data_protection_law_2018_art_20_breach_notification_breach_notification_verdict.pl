% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [breach_notification_verdict/4, notification_obligation/2, authority_notification_content_check/2, data_subject_communication_check/2, authority_notification_period_end/3, notification_period_end_other_reading/4, notification_position/3, no_notification_required/1, notify_supervisory_authority/1, notify_controller/1, document_breach/1, communicate_to_data_subject/1, no_communication_required/1, public_communication_or_similar_measure/1, notification_requirement_not_met/1, period_end/2, drafters_reading/1, requirements_not_met/1, information_to_follow_in_phases/1, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, provenance/2, input_problems/1, wrong_type/1, duplicate_key/1, contradictory_inputs/1, decide_breach_notification_verdict/2, breach_notification_verdict_status/2, breach_notification_verdict_checklist/2, breach_notification_verdict_decision_resolvable/1, breach_notification_verdict_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(clausal_hof, [include/3]).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(clausal_datetime, [date_add/3, timedelta/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_kernel, [je_data_protection_law_2018_art_20_breach_notification_input_problems/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_citations, [implements/1]).

breach_notification_verdict_status_values([eligible, ineligible, not_a_personal_data_breach]).

referral_citation(personal_data_breach_occurred, cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)).
referral_citation(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)).
referral_citation(breach_likely_to_result_in_high_risk, cite(je_dp_law_2018_art_20_p_6)).
referral_citation(delay_justified_by_reasons, cite(je_dp_law_2018_art_20_p_2)).
referral_citation(notification_made_without_undue_delay, cite(je_dp_law_2018_art_20_p_1)).
referral_citation(proportionate_protection_measures_applied_to_affected_data, cite(je_dp_law_2018_art_20_p_7_a)).
referral_citation(subsequent_measures_ensure_high_risk_no_longer_likely, cite(je_dp_law_2018_art_20_p_7_b)).
referral_citation(communication_would_involve_disproportionate_effort, cite(je_dp_law_2018_art_20_p_7_c)).
referral_citation(categories_and_approximate_numbers_possible, cite(je_dp_law_2018_art_20_p_3_a)).
referral_citation(mitigation_measures_appropriate, cite(je_dp_law_2018_art_20_p_3_d)).
referral_citation(information_not_possible_to_provide_at_the_same_time, cite(je_dp_law_2018_art_20_p_4)).
referral_citation(communication_made_without_undue_delay, cite(je_dp_law_2018_art_20_p_6_a)).
referral_citation(communication_describes_nature_in_clear_and_plain_language, cite(je_dp_law_2018_art_20_p_6_b)).

authority_decision_term(required_communication, communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_8))).
authority_decision_term(decided_point_a_condition_met, no_communication_required(cite(je_dp_law_2018_art_20_p_8))).
authority_decision_term(decided_point_b_condition_met, no_communication_required(cite(je_dp_law_2018_art_20_p_8))).
authority_decision_term(decided_point_c_condition_met, public_communication_or_similar_measure(cite(je_dp_law_2018_art_20_p_8))).

position_citations(within_72_hours, [cite(je_dp_law_2018_art_20_p_1)]).
position_citations(after_72_hours, [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]).

month_days(1, 31).
month_days(3, 31).
month_days(4, 30).
month_days(5, 31).
month_days(6, 30).
month_days(7, 31).
month_days(8, 31).
month_days(9, 30).
month_days(10, 31).
month_days(11, 30).
month_days(12, 31).

february_length(true, 29).
february_length(false, 28).

no_notification_required(cite(je_dp_law_2018_art_20_p_1)).

notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)).

notify_controller(cite(je_dp_law_2018_art_22_p_1_g)).

document_breach(cite(je_dp_law_2018_art_20_p_5)).

communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_6)).
communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_8)).

no_communication_required(cite(je_dp_law_2018_art_20_p_6)).
no_communication_required(cite(je_dp_law_2018_art_20_p_7)).
no_communication_required(cite(je_dp_law_2018_art_20_p_8)).

public_communication_or_similar_measure(cite(je_dp_law_2018_art_20_p_7_c)).
public_communication_or_similar_measure(cite(je_dp_law_2018_art_20_p_8)).

notification_requirement_not_met(in_writing).
notification_requirement_not_met(without_undue_delay).
notification_requirement_not_met(reasons_for_delay).

drafters_reading(start_of_hour).

period_end(EndDay, EndHour) :-
    nonvar(EndDay),
    EndDay = date(_, _, _),
    integer(EndHour),
    EndHour #>= 1,
    EndHour #< 25.

requirements_not_met([_|_]).

information_to_follow_in_phases([_|_]).

indeterminate([KeyName]) :-
    atom(KeyName).

needs_legal_review(open_textured(KeyName, cite(CitationKey)), Context) :-
    atom(KeyName),
    atom(CitationKey),
    clausal_is_list(Context).

open_textured(KeyName, cite(CitationKey)) :-
    atom(KeyName),
    atom(CitationKey).

inputs_relied_on(PairList) :-
    clausal_is_list(PairList).

provenance(ClauseName, Citations) :-
    atom(ClauseName),
    clausal_is_list(Citations).

input_problems([_|_]).

wrong_type(KeyName) :-
    atom(KeyName).

duplicate_key(KeyName) :-
    atom(KeyName).

contradictory_inputs([FirstKey, SecondKey]) :-
    atom(FirstKey),
    atom(SecondKey).

key_state(Profile, KeyName, absent) :-
    profile_lacks(Profile, KeyName).
key_state(Profile, KeyName, Value) :-
    profile_get(Profile, KeyName, Value).

truth_and(true, Truth, Truth).
truth_and(false, _, false).

truth_or(true, _, true).
truth_or(false, Truth, Truth).

kept_truth([], false).
kept_truth([_], true).

in_range_t(Number, LowBound, HighBound, true) :-
    Number #>= LowBound,
    Number #=< HighBound.
in_range_t(Number, LowBound, _, false) :-
    Number #< LowBound.
in_range_t(Number, _, HighBound, false) :-
    Number #> HighBound.

absent_t(absent, true).
absent_t(State, false) :-
    dif(State, absent).

unless_false_t(false, false).
unless_false_t(State, true) :-
    dif(State, false).

when_false_t(false, true).
when_false_t(State, false) :-
    dif(State, false).

at_least_two_t(Count, true) :-
    Count #>= 2.
at_least_two_t(Count, false) :-
    Count #< 2.

exactly_one_t(Count, true) :-
    Count #= 1.
exactly_one_t(Count, false) :-
    Count #< 1.
exactly_one_t(Count, false) :-
    Count #> 1.

any_item_t([], false).
any_item_t([_|_], true).

kept_items([], []).
kept_items([true - ItemName|Remaining], [ItemName|Items]) :-
    kept_items(Remaining, Items).
kept_items([false - _|Remaining], Items) :-
    kept_items(Remaining, Items).

first_absent([], none).
first_absent([_ - _ - false|Remaining], Absent) :-
    first_absent(Remaining, Absent).
first_absent([KeyName - absent - true|_], missing(KeyName)).
first_absent([_ - State - true|Remaining], Absent) :-
    dif(State, absent),
    first_absent(Remaining, Absent).

first_unsure([], _, none).
first_unsure([KeyName - unsure|_], Before, unsure(KeyName, Prefix)) :-
    append(Before, [KeyName - unsure], Prefix).
first_unsure([KeyName - Value|Remaining], Before, Unsure) :-
    dif(Value, unsure),
    append(Before, [KeyName - Value], Seen),
    first_unsure(Remaining, Seen, Unsure).

referral_answer(unsure(KeyName, Prefix), needs_legal_review(open_textured(KeyName, Citation), [inputs_relied_on(Prefix)])) :-
    referral_citation(KeyName, Citation).

non_negative_integer_t(Term, Truth) :-
    include(integer, [Term], KeptTerms),
    integer_kept_t(KeptTerms, Truth).

integer_kept_t([], false).
integer_kept_t([Number], Truth) :-
    non_negative_t(Number, Truth).

non_negative_t(Number, true) :-
    Number #>= 0.
non_negative_t(Number, false) :-
    Number #< 0.

hours_problems(HoursElapsed, Problems) :-
    non_negative_integer_t(HoursElapsed, Valid),
    problem_if_invalid(Valid, wrong_type(hours_elapsed), Problems).

problem_if_invalid(true, _, []).
problem_if_invalid(false, Problem, [Problem]).

awareness_problems(Aware, AwarenessHour, Problems) :-
    awareness_date_t(Aware, DateValid),
    awareness_hour_t(AwarenessHour, HourValid),
    problem_if_invalid(DateValid, wrong_type(awareness_date), DateProblems),
    problem_if_invalid(HourValid, wrong_type(awareness_hour), HourProblems),
    append(DateProblems, HourProblems, Problems).

awareness_hour_t(AwarenessHour, Truth) :-
    include(integer, [AwarenessHour], KeptTerms),
    hour_kept_t(KeptTerms, Truth).

hour_kept_t([], false).
hour_kept_t([Number], Truth) :-
    LastHour #= 23,
    in_range_t(Number, 0, LastHour, Truth).

date_shape(Term) :-
    nonvar(Term),
    Term = date(_, _, _).

awareness_date_t(Aware, Truth) :-
    include(date_shape, [Aware], KeptTerms),
    date_kept_t(KeptTerms, Truth).

date_kept_t([], false).
date_kept_t([date(YearValue, MonthValue, DayValue)], Truth) :-
    include(integer, [YearValue, MonthValue, DayValue], Integers),
    length(Integers, Count),
    date_parts_t(Count, YearValue, MonthValue, DayValue, Truth).

date_parts_t(3, YearValue, MonthValue, DayValue, Truth) :-
    calendar_t(YearValue, MonthValue, DayValue, Truth).
date_parts_t(Count, _, _, _, false) :-
    Count #< 3.

calendar_t(YearValue, MonthValue, DayValue, Truth) :-
    FirstYear #= 1,
    LastYear #= 9999,
    LastMonth #= 12,
    in_range_t(YearValue, FirstYear, LastYear, YearValid),
    in_range_t(MonthValue, 1, LastMonth, MonthValid),
    truth_and(YearValid, MonthValid, Valid),
    calendar_day_t(Valid, YearValue, MonthValue, DayValue, Truth).

calendar_day_t(false, _, _, _, false).
calendar_day_t(true, YearValue, MonthValue, DayValue, Truth) :-
    month_length(YearValue, MonthValue, Length),
    in_range_t(DayValue, 1, Length, DayValid),
    range_end_t(YearValue, MonthValue, DayValue, EndValid),
    truth_and(DayValid, EndValid, Truth).

range_end_t(YearValue, _, _, true) :-
    YearValue #< 9999.
range_end_t(YearValue, MonthValue, _, true) :-
    YearValue #= 9999,
    MonthValue #< 12.
range_end_t(YearValue, MonthValue, DayValue, Truth) :-
    YearValue #= 9999,
    MonthValue #= 12,
    month_length(YearValue, MonthValue, Length),
    PeriodDays #= 72 // 24,
    LastDay #= Length - PeriodDays,
    in_range_t(DayValue, 1, LastDay, Truth).

month_length(YearValue, 2, Length) :-
    leap_t(YearValue, Leap),
    february_length(Leap, Length).
month_length(_, MonthValue, Length) :-
    month_days(MonthValue, Length).

leap_t(YearValue, true) :-
    0 #= YearValue mod 400.
leap_t(YearValue, false) :-
    YearValue mod 400 #> 0,
    0 #= YearValue mod 100.
leap_t(YearValue, true) :-
    YearValue mod 100 #> 0,
    0 #= YearValue mod 4.
leap_t(YearValue, false) :-
    YearValue mod 4 #> 0.

hours_position(HoursElapsed, within_72_hours) :-
    implements(je_dp_law_2018_art_20_p_1),
    HoursElapsed #< 73.
hours_position(HoursElapsed, after_72_hours) :-
    implements(je_dp_law_2018_art_20_p_2),
    HoursElapsed #> 72.

profile_answer(Inner, Profile, Answer) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems(Profile, Problems),
    profile_answer_after_check(Problems, Inner, Profile, Answer).

profile_answer_after_check([Problem|Problems], _, _, input_problems([Problem|Problems])).
profile_answer_after_check([], Inner, Profile, Answer) :-
    key_state(Profile, personal_data_breach_occurred, Breach),
    breach_key_answer(Breach, Inner, Profile, Answer).

breach_key_answer(false, _, _, not_a_personal_data_breach) :-
    implements(je_dp_law_2018_art_1_p_1_def_personaldatabreach).
breach_key_answer(absent, Inner, Profile, Answer) :-
    call(Inner, Profile, Answer).
breach_key_answer(true, Inner, Profile, Answer) :-
    call(Inner, Profile, Answer).
breach_key_answer(unsure, Inner, Profile, Answer) :-
    implements(je_dp_law_2018_art_1_p_1_def_personaldatabreach),
    call(Inner, Profile, InnerAnswer),
    unsure_breach_answer(InnerAnswer, Answer).

unsure_breach_answer(indeterminate(Keys), indeterminate(Keys)).
unsure_breach_answer(InnerAnswer, needs_legal_review(open_textured(personal_data_breach_occurred, cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach_occurred - unsure])])) :-
    implements(je_dp_law_2018_art_1_p_1_def_personaldatabreach),
    InnerAnswer \= indeterminate(_).

notification_obligation(Profile, Obligation) :-
    profile_answer(obligation_as_breach, Profile, Obligation).

obligation_as_breach(Profile, Obligation) :-
    key_state(Profile, party_role, Role),
    obligation_for_role(Role, Profile, Obligation).

obligation_for_role(absent, _, indeterminate([party_role])) :-
    implements(je_dp_law_2018_art_22_p_1).
obligation_for_role(processor, _, [notify_controller(cite(je_dp_law_2018_art_22_p_1_g))]) :-
    implements(je_dp_law_2018_art_22_p_1_g).
obligation_for_role(controller, Profile, Obligation) :-
    implements(je_dp_law_2018_art_20_p_1),
    key_state(Profile, breach_unlikely_to_result_in_risk, Unlikely),
    key_state(Profile, supervisory_authority_decision_on_communication, Decision),
    controller_obligation(Unlikely, Decision, Profile, Obligation).

controller_obligation(absent, _, _, indeterminate([breach_unlikely_to_result_in_risk])) :-
    implements(je_dp_law_2018_art_20_p_1).
controller_obligation(Unlikely, absent, _, indeterminate([supervisory_authority_decision_on_communication])) :-
    implements(je_dp_law_2018_art_20_p_8),
    dif(Unlikely, absent).
controller_obligation(Unlikely, Decision, Profile, Obligation) :-
    implements(je_dp_law_2018_art_20_p_6),
    dif(Unlikely, absent),
    dif(Decision, absent),
    communication_outcome(Unlikely, Decision, Profile, Outcome),
    controller_answer(Outcome, Unlikely, Obligation).

communication_outcome(Unlikely, Decision, _, settled(ResultTerm, [breach_unlikely_to_result_in_risk - Unlikely])) :-
    implements(je_dp_law_2018_art_20_p_8),
    authority_decision_term(Decision, ResultTerm).
communication_outcome(true, no_decision, _, settled(no_communication_required(cite(je_dp_law_2018_art_20_p_6)), [breach_unlikely_to_result_in_risk - true])) :-
    implements(je_dp_law_2018_art_20_p_6).
communication_outcome(Unlikely, no_decision, Profile, Outcome) :-
    implements(je_dp_law_2018_art_20_p_6),
    memberd_t(Unlikely, [false, unsure], true),
    key_state(Profile, breach_likely_to_result_in_high_risk, HighRisk),
    high_risk_outcome(HighRisk, Unlikely, Profile, Outcome).

high_risk_outcome(absent, _, _, missing(breach_likely_to_result_in_high_risk)) :-
    implements(je_dp_law_2018_art_20_p_6).
high_risk_outcome(false, Unlikely, _, settled(no_communication_required(cite(je_dp_law_2018_art_20_p_6)), [breach_unlikely_to_result_in_risk - Unlikely, breach_likely_to_result_in_high_risk - false])) :-
    implements(je_dp_law_2018_art_20_p_6).
high_risk_outcome(HighRisk, Unlikely, Profile, Outcome) :-
    implements(je_dp_law_2018_art_20_p_7),
    memberd_t(HighRisk, [true, unsure], true),
    key_state(Profile, proportionate_protection_measures_applied_to_affected_data, Protection),
    key_state(Profile, subsequent_measures_ensure_high_risk_no_longer_likely, Subsequent),
    key_state(Profile, communication_would_involve_disproportionate_effort, Effort),
    article_20_7_outcome(Protection, Subsequent, Effort, Conditions),
    conditions_outcome(Conditions, [breach_unlikely_to_result_in_risk - Unlikely, breach_likely_to_result_in_high_risk - HighRisk], Outcome).

article_20_7_outcome(true, _, _, decided) :-
    implements(je_dp_law_2018_art_20_p_7_a).
article_20_7_outcome(Protection, true, _, decided) :-
    implements(je_dp_law_2018_art_20_p_7_b),
    dif(Protection, true).
article_20_7_outcome(absent, Subsequent, _, missing(proportionate_protection_measures_applied_to_affected_data)) :-
    implements(je_dp_law_2018_art_20_p_7_a),
    dif(Subsequent, true).
article_20_7_outcome(Protection, absent, _, missing(subsequent_measures_ensure_high_risk_no_longer_likely)) :-
    implements(je_dp_law_2018_art_20_p_7_b),
    memberd_t(Protection, [false, unsure], true).
article_20_7_outcome(Protection, Subsequent, absent, missing(communication_would_involve_disproportionate_effort)) :-
    implements(je_dp_law_2018_art_20_p_7_c),
    memberd_t(Protection, [false, unsure], true),
    memberd_t(Subsequent, [false, unsure], true).
article_20_7_outcome(Protection, Subsequent, Effort, read(ResultTerm, [proportionate_protection_measures_applied_to_affected_data - Protection, subsequent_measures_ensure_high_risk_no_longer_likely - Subsequent, communication_would_involve_disproportionate_effort - Effort])) :-
    implements(je_dp_law_2018_art_20_p_7),
    memberd_t(Protection, [false, unsure], true),
    memberd_t(Subsequent, [false, unsure], true),
    memberd_t(Effort, [true, false, unsure], true),
    condition_term(Protection, Subsequent, Effort, ResultTerm).

condition_term(false, false, true, public_communication_or_similar_measure(cite(je_dp_law_2018_art_20_p_7_c))) :-
    implements(je_dp_law_2018_art_20_p_7_c).
condition_term(false, false, false, communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_6))) :-
    implements(je_dp_law_2018_art_20_p_6).
condition_term(Protection, Subsequent, Effort, none) :-
    memberd_t(unsure, [Protection, Subsequent, Effort], true).

conditions_outcome(decided, PairList, settled(no_communication_required(cite(je_dp_law_2018_art_20_p_7)), PairList)) :-
    implements(je_dp_law_2018_art_20_p_7).
conditions_outcome(missing(KeyName), _, missing(KeyName)).
conditions_outcome(read(ResultTerm, ConditionPairs), PairList, settled(ResultTerm, AllPairs)) :-
    append(PairList, ConditionPairs, AllPairs).

controller_answer(missing(KeyName), _, indeterminate([KeyName])).
controller_answer(settled(ResultTerm, PairList), Unlikely, Obligation) :-
    first_unsure(PairList, [], Unsure),
    settled_answer(Unsure, ResultTerm, Unlikely, Obligation).

settled_answer(unsure(KeyName, Prefix), _, _, Referral) :-
    referral_answer(unsure(KeyName, Prefix), Referral).
settled_answer(none, ResultTerm, Unlikely, [NotificationTerm, document_breach(cite(je_dp_law_2018_art_20_p_5)), ResultTerm]) :-
    implements(je_dp_law_2018_art_20_p_5),
    notification_term(Unlikely, NotificationTerm).

notification_term(true, no_notification_required(cite(je_dp_law_2018_art_20_p_1))) :-
    implements(je_dp_law_2018_art_20_p_1).
notification_term(false, notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1))) :-
    implements(je_dp_law_2018_art_20_p_1),
    notified_body_is_the_authority.

notified_body_is_the_authority :-
    implements(je_dp_law_2018_art_1_p_1_def_authority),
    authority_established_by_the_authority_law.

authority_established_by_the_authority_law :-
    implements(je_dp_law_2018_art_1_p_1_def_authoritylaw),
    term_name_is_not_a_gdpr_supervisory_authority.

term_name_is_not_a_gdpr_supervisory_authority :-
    implements(je_dp_law_2018_art_1_p_1_def_supervisoryauthority).

breach_notification_verdict(Profile, HoursElapsed, Verdict, Cites) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems(Profile, ProfileProblems),
    hours_problems(HoursElapsed, HoursProblems),
    append(ProfileProblems, HoursProblems, Problems),
    verdict_after_check(Problems, Profile, HoursElapsed, Verdict, Cites).

verdict_after_check([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
verdict_after_check([], Profile, HoursElapsed, Verdict, Cites) :-
    key_state(Profile, personal_data_breach_occurred, Breach),
    verdict_for_breach(Breach, Profile, HoursElapsed, Verdict, Cites).

verdict_for_breach(false, _, _, not_a_personal_data_breach, [cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)]) :-
    implements(je_dp_law_2018_art_1_p_1_def_personaldatabreach).
verdict_for_breach(absent, Profile, HoursElapsed, Verdict, Cites) :-
    verdict_as_breach(Profile, HoursElapsed, Verdict, Cites).
verdict_for_breach(true, Profile, HoursElapsed, Verdict, Cites) :-
    verdict_as_breach(Profile, HoursElapsed, Verdict, Cites).
verdict_for_breach(unsure, Profile, HoursElapsed, Verdict, Cites) :-
    implements(je_dp_law_2018_art_1_p_1_def_personaldatabreach),
    verdict_as_breach(Profile, HoursElapsed, InnerVerdict, InnerCites),
    unsure_breach_verdict(InnerVerdict, InnerCites, Verdict, Cites).

unsure_breach_verdict(indeterminate(Keys), Cites, indeterminate(Keys), Cites).
unsure_breach_verdict(InnerVerdict, _, needs_legal_review(open_textured(personal_data_breach_occurred, cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach_occurred - unsure])]), []) :-
    implements(je_dp_law_2018_art_1_p_1_def_personaldatabreach),
    InnerVerdict \= indeterminate(_).

verdict_as_breach(Profile, HoursElapsed, Verdict, Cites) :-
    key_state(Profile, breach_unlikely_to_result_in_risk, Unlikely),
    verdict_for_risk(Unlikely, Profile, HoursElapsed, Verdict, Cites).

verdict_for_risk(absent, _, _, indeterminate([breach_unlikely_to_result_in_risk]), []) :-
    implements(je_dp_law_2018_art_20_p_1).
verdict_for_risk(true, _, _, ineligible, [cite(je_dp_law_2018_art_20_p_1)]) :-
    implements(je_dp_law_2018_art_20_p_1).
verdict_for_risk(Unlikely, Profile, HoursElapsed, Verdict, Cites) :-
    implements(je_dp_law_2018_art_20_p_1),
    memberd_t(Unlikely, [false, unsure], true),
    key_state(Profile, notification_made_in_writing, Writing),
    verdict_for_form(Writing, Unlikely, Profile, HoursElapsed, Verdict, Cites).

verdict_for_form(absent, _, _, _, indeterminate([notification_made_in_writing]), []) :-
    implements(je_dp_law_2018_art_20_p_1).
verdict_for_form(false, unsure, _, _, needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]), []) :-
    implements(je_dp_law_2018_art_20_p_1).
verdict_for_form(false, false, _, _, notification_requirement_not_met(in_writing), [cite(je_dp_law_2018_art_20_p_1)]) :-
    implements(je_dp_law_2018_art_20_p_1).
verdict_for_form(true, Unlikely, Profile, HoursElapsed, Verdict, Cites) :-
    implements(je_dp_law_2018_art_20_p_1),
    hours_position(HoursElapsed, Position),
    verdict_for_timing(Position, Unlikely, Profile, HoursElapsed, Verdict, Cites).

verdict_for_timing(within_72_hours, Unlikely, Profile, HoursElapsed, Verdict, Cites) :-
    implements(je_dp_law_2018_art_20_p_1),
    key_state(Profile, notification_made_without_undue_delay, Undue),
    verdict_within(Undue, Unlikely, HoursElapsed, Verdict, Cites).
verdict_for_timing(after_72_hours, Unlikely, Profile, HoursElapsed, Verdict, Cites) :-
    implements(je_dp_law_2018_art_20_p_2),
    key_state(Profile, notification_accompanied_by_reasons_for_delay, Reasons),
    verdict_after(Reasons, Unlikely, Profile, HoursElapsed, Verdict, Cites).

verdict_within(absent, _, _, indeterminate([notification_made_without_undue_delay]), []) :-
    implements(je_dp_law_2018_art_20_p_1).
verdict_within(Undue, unsure, _, needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]), []) :-
    implements(je_dp_law_2018_art_20_p_1),
    dif(Undue, absent).
verdict_within(true, false, _, eligible, [cite(je_dp_law_2018_art_20_p_1)]) :-
    implements(je_dp_law_2018_art_20_p_1).
verdict_within(false, false, _, notification_requirement_not_met(without_undue_delay), [cite(je_dp_law_2018_art_20_p_1)]) :-
    implements(je_dp_law_2018_art_20_p_1).
verdict_within(unsure, false, HoursElapsed, needs_legal_review(open_textured(notification_made_without_undue_delay, cite(je_dp_law_2018_art_20_p_1)), [inputs_relied_on([hours_elapsed - HoursElapsed, breach_unlikely_to_result_in_risk - false, notification_made_without_undue_delay - unsure])]), []) :-
    implements(je_dp_law_2018_art_20_p_1).

verdict_after(absent, _, _, _, indeterminate([notification_accompanied_by_reasons_for_delay]), []) :-
    implements(je_dp_law_2018_art_20_p_2).
verdict_after(false, unsure, _, _, needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]), []) :-
    implements(je_dp_law_2018_art_20_p_1).
verdict_after(false, false, _, _, notification_requirement_not_met(reasons_for_delay), [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]) :-
    implements(je_dp_law_2018_art_20_p_2).
verdict_after(true, Unlikely, Profile, HoursElapsed, Verdict, Cites) :-
    implements(je_dp_law_2018_art_20_p_2),
    key_state(Profile, delay_justified_by_reasons, Justified),
    verdict_reasons(Justified, Unlikely, HoursElapsed, Verdict, Cites).

verdict_reasons(absent, _, _, indeterminate([delay_justified_by_reasons]), []) :-
    implements(je_dp_law_2018_art_20_p_2).
verdict_reasons(Justified, unsure, _, needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]), []) :-
    implements(je_dp_law_2018_art_20_p_1),
    dif(Justified, absent).
verdict_reasons(true, false, _, eligible, [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]) :-
    implements(je_dp_law_2018_art_20_p_2).
verdict_reasons(Justified, false, HoursElapsed, needs_legal_review(open_textured(delay_justified_by_reasons, cite(je_dp_law_2018_art_20_p_2)), [inputs_relied_on([hours_elapsed - HoursElapsed, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - Justified])]), []) :-
    implements(je_dp_law_2018_art_20_p_2),
    memberd_t(Justified, [false, unsure], true).

authority_notification_content_check(Profile, Result) :-
    profile_answer(notification_content_as_breach, Profile, Result).

crisp_could_t(true, false).
crisp_could_t(State, true) :-
    dif(State, true).

judged_could_t(true, _, false).
judged_could_t(Crisp, false, false) :-
    dif(Crisp, true).
judged_could_t(Crisp, Judgement, true) :-
    dif(Crisp, true),
    dif(Judgement, false).

crisp_included_t(false, true).
crisp_included_t(State, false) :-
    dif(State, false).

judged_included_t(false, true, true).
judged_included_t(Crisp, Judgement, false) :-
    dif(Crisp - Judgement, false - true).

pending_t(false, unsure, true).
pending_t(Crisp, Judgement, false) :-
    dif(Crisp - Judgement, false - unsure).

carried_pair(false, KeyName, Value, [KeyName - Value]).
carried_pair(Crisp, _, _, []) :-
    dif(Crisp, false).

contact_point_item(Contact, ContactCould, ContactIncluded) :-
    implements(je_dp_law_2018_art_20_p_3_b),
    crisp_could_t(Contact, ContactCould),
    crisp_included_t(Contact, ContactIncluded).

likely_consequences_item(Consequences, ConsequencesCould, ConsequencesIncluded) :-
    implements(je_dp_law_2018_art_20_p_3_c),
    crisp_could_t(Consequences, ConsequencesCould),
    crisp_included_t(Consequences, ConsequencesIncluded).

notification_content_as_breach(Profile, Result) :-
    implements(je_dp_law_2018_art_20_p_3),
    key_state(Profile, notification_describes_nature_of_breach, Nature),
    key_state(Profile, notification_gives_categories_and_approximate_numbers, Categories),
    key_state(Profile, categories_and_approximate_numbers_possible, Possible),
    key_state(Profile, notification_gives_contact_point, Contact),
    key_state(Profile, notification_describes_likely_consequences, Consequences),
    key_state(Profile, notification_describes_measures_taken_or_proposed, Measures),
    key_state(Profile, notification_describes_mitigation_measures, Mitigation),
    key_state(Profile, mitigation_measures_appropriate, Appropriate),
    key_state(Profile, information_not_possible_to_provide_at_the_same_time, Phases),
    crisp_could_t(Nature, NatureCould),
    judged_could_t(Categories, Possible, CategoriesCould),
    contact_point_item(Contact, ContactCould, ContactIncluded),
    likely_consequences_item(Consequences, ConsequencesCould, ConsequencesIncluded),
    crisp_could_t(Measures, MeasuresCould),
    judged_could_t(Mitigation, Appropriate, MitigationCould),
    include(==(true), [NatureCould, CategoriesCould, ContactCould, ConsequencesCould, MeasuresCould, MitigationCould], CouldTruths),
    length(CouldTruths, CouldCount),
    crisp_included_t(Nature, NatureIncluded),
    judged_included_t(Categories, Possible, CategoriesIncluded),
    crisp_included_t(Measures, MeasuresIncluded),
    judged_included_t(Mitigation, Appropriate, MitigationIncluded),
    kept_items([NatureIncluded - nature_of_breach, CategoriesIncluded - categories_and_approximate_numbers, ContactIncluded - contact_point, ConsequencesIncluded - likely_consequences, MeasuresIncluded - measures_taken_or_proposed, MitigationIncluded - mitigation_measures], Items),
    any_item_t(Items, AnyIncluded),
    at_least_two_t(CouldCount, SeveralCould),
    truth_or(AnyIncluded, SeveralCould, PhasesNeeded),
    unless_false_t(Possible, CategoriesNeeded),
    when_false_t(Categories, PossibleNeeded),
    unless_false_t(Appropriate, MitigationNeeded),
    when_false_t(Mitigation, AppropriateNeeded),
    first_absent([notification_describes_nature_of_breach - Nature - true, notification_gives_categories_and_approximate_numbers - Categories - CategoriesNeeded, categories_and_approximate_numbers_possible - Possible - PossibleNeeded, notification_gives_contact_point - Contact - true, notification_describes_likely_consequences - Consequences - true, notification_describes_measures_taken_or_proposed - Measures - true, notification_describes_mitigation_measures - Mitigation - MitigationNeeded, mitigation_measures_appropriate - Appropriate - AppropriateNeeded, information_not_possible_to_provide_at_the_same_time - Phases - PhasesNeeded], Absent),
    carried_pair(Categories, categories_and_approximate_numbers_possible, Possible, PossiblePairs),
    carried_pair(Mitigation, mitigation_measures_appropriate, Appropriate, AppropriatePairs),
    append(PossiblePairs, AppropriatePairs, JudgementPairs),
    pending_t(Categories, Possible, CategoriesPending),
    pending_t(Mitigation, Appropriate, MitigationPending),
    truth_or(CategoriesPending, MitigationPending, SomePending),
    exactly_one_t(CouldCount, OneCould),
    absent_t(Phases, PhasesAbsent),
    truth_and(PhasesAbsent, OneCould, PhasesAbsentOneCould),
    truth_and(PhasesAbsentOneCould, SomePending, PhasesWait),
    notification_step(Absent, PhasesWait, JudgementPairs, Items, Phases, Result).

notification_step(missing(KeyName), _, _, _, _, indeterminate([KeyName])).
notification_step(none, true, _, _, _, indeterminate([information_not_possible_to_provide_at_the_same_time])) :-
    implements(je_dp_law_2018_art_20_p_4).
notification_step(none, false, JudgementPairs, Items, Phases, Result) :-
    first_unsure(JudgementPairs, [], Unsure),
    notification_judged(Unsure, JudgementPairs, Items, Phases, Result).

notification_judged(unsure(KeyName, Prefix), _, _, _, Referral) :-
    implements(je_dp_law_2018_art_20_p_3_a),
    referral_answer(unsure(KeyName, Prefix), Referral).
notification_judged(none, _, [], _, all_requirements_met) :-
    implements(je_dp_law_2018_art_20_p_3).
notification_judged(none, JudgementPairs, [ItemName|Items], Phases, Result) :-
    implements(je_dp_law_2018_art_20_p_4),
    phases_answer(Phases, JudgementPairs, [ItemName|Items], Result).

phases_answer(unsure, JudgementPairs, _, Referral) :-
    implements(je_dp_law_2018_art_20_p_4),
    append(JudgementPairs, [information_not_possible_to_provide_at_the_same_time - unsure], Prefix),
    referral_answer(unsure(information_not_possible_to_provide_at_the_same_time, Prefix), Referral).
phases_answer(true, _, Items, information_to_follow_in_phases(Items)) :-
    implements(je_dp_law_2018_art_20_p_4).
phases_answer(false, _, Items, requirements_not_met(Items)) :-
    implements(je_dp_law_2018_art_20_p_3).

data_subject_communication_check(Profile, Result) :-
    profile_answer(communication_content_as_breach, Profile, Result).

communication_content_as_breach(Profile, Result) :-
    implements(je_dp_law_2018_art_20_p_6_c),
    key_state(Profile, mitigation_measures_appropriate, Appropriate),
    key_state(Profile, communication_made_without_undue_delay, Delay),
    key_state(Profile, communication_describes_nature_in_clear_and_plain_language, Plain),
    key_state(Profile, communication_gives_contact_point, Contact),
    key_state(Profile, communication_describes_likely_consequences, Consequences),
    key_state(Profile, communication_describes_measures_taken_or_proposed, Measures),
    key_state(Profile, communication_describes_mitigation_measures, Mitigation),
    when_false_t(Mitigation, AppropriateNeeded),
    unless_false_t(Appropriate, MitigationNeeded),
    first_absent([mitigation_measures_appropriate - Appropriate - AppropriateNeeded, communication_made_without_undue_delay - Delay - true, communication_describes_nature_in_clear_and_plain_language - Plain - true, communication_gives_contact_point - Contact - true, communication_describes_likely_consequences - Consequences - true, communication_describes_measures_taken_or_proposed - Measures - true, communication_describes_mitigation_measures - Mitigation - MitigationNeeded], Absent),
    communication_step(Absent, statements(Appropriate, Delay, Plain, Contact, Consequences, Measures, Mitigation), Result).

communication_step(missing(KeyName), _, indeterminate([KeyName])).
communication_step(none, Statements, Result) :-
    Statements = statements(Appropriate, Delay, Plain, _, _, _, Mitigation),
    carried_pair(Mitigation, mitigation_measures_appropriate, Appropriate, AppropriatePairs),
    append(AppropriatePairs, [communication_made_without_undue_delay - Delay, communication_describes_nature_in_clear_and_plain_language - Plain], JudgementPairs),
    first_unsure(JudgementPairs, [], Unsure),
    communication_judged(Unsure, Statements, Result).

communication_judged(unsure(KeyName, Prefix), _, Referral) :-
    implements(je_dp_law_2018_art_20_p_6),
    referral_answer(unsure(KeyName, Prefix), Referral).
communication_judged(none, statements(Appropriate, Delay, Plain, Contact, Consequences, Measures, Mitigation), Result) :-
    implements(je_dp_law_2018_art_20_p_6),
    crisp_included_t(Delay, DelayIncluded),
    crisp_included_t(Plain, PlainIncluded),
    crisp_included_t(Contact, ContactIncluded),
    crisp_included_t(Consequences, ConsequencesIncluded),
    crisp_included_t(Measures, MeasuresIncluded),
    judged_included_t(Mitigation, Appropriate, MitigationIncluded),
    kept_items([DelayIncluded - without_undue_delay, PlainIncluded - nature_of_breach_in_clear_and_plain_language, ContactIncluded - contact_point, ConsequencesIncluded - likely_consequences, MeasuresIncluded - measures_taken_or_proposed, MitigationIncluded - mitigation_measures], Items),
    communication_result(Items, Result).

communication_result([], all_requirements_met) :-
    implements(je_dp_law_2018_art_20_p_6).
communication_result([ItemName|Items], requirements_not_met([ItemName|Items])) :-
    implements(je_dp_law_2018_art_20_p_6).

authority_notification_period_end(Aware, AwarenessHour, PeriodEnd) :-
    awareness_problems(Aware, AwarenessHour, Problems),
    own_period_end(Problems, Aware, AwarenessHour, PeriodEnd).

own_period_end([Problem|Problems], _, _, input_problems([Problem|Problems])).
own_period_end([], Aware, AwarenessHour, period_end(EndDay, EndHour)) :-
    implements(je_dp_law_2018_art_20_p_1),
    end_of_hour_end(Aware, AwarenessHour, EndDay, EndHour).

end_of_hour_end(Aware, AwarenessHour, EndDay, EndHour) :-
    implements(eu_reg_1971_1182_art_3_1),
    hours_period_in_days(PeriodDays),
    period_counted_over_every_day(Aware, PeriodDays, CountedDay),
    no_shift_for_a_period_in_hours(CountedDay, EndDay),
    end_with_expiry_of_last_hour(AwarenessHour, EndHour).

hours_period_in_days(PeriodDays) :-
    implements(eu_reg_1971_1182_art_3_2),
    PeriodDays #= 72 // 24.

period_counted_over_every_day(Aware, PeriodDays, CountedDay) :-
    implements(eu_reg_1971_1182_art_3_3),
    timedelta(PeriodDays, 0, NotificationPeriod),
    date_add(Aware, NotificationPeriod, CountedDay).

no_shift_for_a_period_in_hours(CountedDay, CountedDay) :-
    implements(eu_reg_1971_1182_art_3_4).

end_with_expiry_of_last_hour(AwarenessHour, EndHour) :-
    implements(eu_reg_1971_1182_art_3_2_a),
    EndHour #= AwarenessHour + 1.

notification_period_end_other_reading(Aware, AwarenessHour, drafters_reading(start_of_hour), PeriodEnd) :-
    awareness_problems(Aware, AwarenessHour, Problems),
    other_period_end(Problems, Aware, AwarenessHour, PeriodEnd).

other_period_end([Problem|Problems], _, _, input_problems([Problem|Problems])).
other_period_end([], Aware, AwarenessHour, period_end(EndDay, EndHour)) :-
    implements(je_dp_law_2018_art_20_p_1),
    start_of_hour_end(AwarenessHour, Aware, EndDay, EndHour).

start_of_hour_end(0, Aware, EndDay, EndHour) :-
    implements(je_dp_law_2018_art_20_p_1),
    PeriodDays #= 72 // 24 - 1,
    timedelta(PeriodDays, 0, ShortenedPeriod),
    date_add(Aware, ShortenedPeriod, EndDay),
    EndHour #= 24.
start_of_hour_end(AwarenessHour, Aware, EndDay, AwarenessHour) :-
    implements(je_dp_law_2018_art_20_p_1),
    AwarenessHour #>= 1,
    PeriodDays #= 72 // 24,
    timedelta(PeriodDays, 0, NotificationPeriod),
    date_add(Aware, NotificationPeriod, EndDay).

notification_position(HoursElapsed, Position, Cites) :-
    non_negative_integer_t(HoursElapsed, Valid),
    position_for(Valid, HoursElapsed, Position, Cites).

position_for(false, _, input_problems([wrong_type(hours_elapsed)]), []).
position_for(true, HoursElapsed, Position, Cites) :-
    implements(je_dp_law_2018_art_20_p_1),
    hours_position(HoursElapsed, Position),
    position_citations(Position, Cites).

decide_breach_notification_verdict(case(Profile, HoursElapsed), breach_notification_verdict_verdict(Verdict, Cites)) :-
    breach_notification_verdict(Profile, HoursElapsed, Verdict, Cites).

breach_notification_verdict_status(Case, Status) :-
    decide_breach_notification_verdict(Case, breach_notification_verdict_verdict(Status, _Citations)).

breach_notification_verdict_decision_resolvable(Case) :-
    decide_breach_notification_verdict(Case, _Verdict).

breach_notification_verdict_checklist(case(Profile, HoursElapsed), Items) :-
    breach_notification_verdict(Profile, HoursElapsed, Verdict, _),
    checklist_for(Verdict, Profile, HoursElapsed, Items).

checklist_for(input_problems(Problems), _, _, [item(input_check, unmet(input_problems(Problems)), cite(je_dp_law_2018_art_20_p_1))]).
checklist_for(Verdict, Profile, HoursElapsed, [BreachRow, DutyRow, WritingRow, TimingRow]) :-
    Verdict \= input_problems(_),
    breach_row(Profile, BreachRow),
    duty_row(Profile, DutyRow),
    writing_row(Profile, WritingRow),
    timing_row(Profile, HoursElapsed, TimingRow).

breach_row(Profile, item(personal_data_breach, Status, cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach))) :-
    implements(je_dp_law_2018_art_1_p_1_def_personaldatabreach),
    key_state(Profile, personal_data_breach_occurred, Breach),
    breach_status(Breach, Status).

breach_status(absent, met).
breach_status(true, met).
breach_status(false, unmet(not_a_personal_data_breach)).
breach_status(unsure, unknown([personal_data_breach_occurred])).

duty_row(Profile, item(notification_duty, Status, cite(je_dp_law_2018_art_20_p_1))) :-
    implements(je_dp_law_2018_art_20_p_1),
    key_state(Profile, breach_unlikely_to_result_in_risk, Unlikely),
    duty_status(Unlikely, Status).

duty_status(false, met).
duty_status(true, unmet(breach_unlikely_to_result_in_risk)).
duty_status(unsure, unknown([breach_unlikely_to_result_in_risk])).
duty_status(absent, unknown([breach_unlikely_to_result_in_risk])).

writing_row(Profile, item(in_writing, Status, cite(je_dp_law_2018_art_20_p_1))) :-
    implements(je_dp_law_2018_art_20_p_1),
    key_state(Profile, notification_made_in_writing, Writing),
    writing_status(Writing, Status).

writing_status(true, met).
writing_status(false, unmet(in_writing)).
writing_status(absent, unknown([notification_made_in_writing])).

timing_row(Profile, HoursElapsed, item(timing, Status, Citation)) :-
    implements(je_dp_law_2018_art_20_p_1),
    hours_position(HoursElapsed, Position),
    timing_citation(Position, Citation),
    timing_status(Position, Profile, Status).

timing_citation(within_72_hours, cite(je_dp_law_2018_art_20_p_1)).
timing_citation(after_72_hours, cite(je_dp_law_2018_art_20_p_2)).

timing_status(within_72_hours, Profile, Status) :-
    key_state(Profile, notification_made_without_undue_delay, Undue),
    within_status(Undue, Status).
timing_status(after_72_hours, Profile, Status) :-
    key_state(Profile, notification_accompanied_by_reasons_for_delay, Reasons),
    key_state(Profile, delay_justified_by_reasons, Justified),
    after_status(Reasons, Justified, Status).

within_status(true, met).
within_status(false, unmet(without_undue_delay)).
within_status(unsure, unknown([notification_made_without_undue_delay])).
within_status(absent, unknown([notification_made_without_undue_delay])).

after_status(absent, _, unknown([notification_accompanied_by_reasons_for_delay])).
after_status(false, _, unmet(reasons_for_delay)).
after_status(true, true, met).
after_status(true, Justified, unknown([delay_justified_by_reasons])) :-
    memberd_t(Justified, [false, unsure, absent], true).

test(a_processor_notifies_the_controller) :-
    findall(Obligation, notification_obligation([attribute(party_role, processor)], Obligation), Obligations),
    Obligations == [[notify_controller(cite(je_dp_law_2018_art_22_p_1_g))]].
test(an_absent_role_is_asked_first) :-
    findall(Obligation, notification_obligation([attribute(breach_unlikely_to_result_in_risk, false)], Obligation), Obligations),
    Obligations == [indeterminate([party_role])].
test(a_false_breach_key_gives_no_duty) :-
    findall(Obligation, notification_obligation([attribute(personal_data_breach_occurred, false), attribute(party_role, controller)], Obligation), Obligations),
    Obligations == [not_a_personal_data_breach].
test(a_high_risk_controller_owes_three_duties) :-
    findall(Obligation, notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, true), attribute(proportionate_protection_measures_applied_to_affected_data, false), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, false), attribute(communication_would_involve_disproportionate_effort, false)], Obligation), Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_6))]].
test(a_true_point_b_decides_beside_an_unsure_point_a) :-
    findall(Obligation, notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, true), attribute(proportionate_protection_measures_applied_to_affected_data, unsure), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, true)], Obligation), Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_7))]].
test(an_unsure_risk_refers_on_the_risk) :-
    findall(Obligation, notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, unsure), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, false)], Obligation), Obligations),
    Obligations == [needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])])].
test(an_absent_authority_decision_is_named) :-
    findall(Obligation, notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true)], Obligation), Obligations),
    Obligations == [indeterminate([supervisory_authority_decision_on_communication])].
test(a_timely_written_notification_is_eligible) :-
    findall(Verdict - Cites, breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_made_without_undue_delay, true)], 72, Verdict, Cites), Answers),
    Answers == [eligible - [cite(je_dp_law_2018_art_20_p_1)]].
test(unjustified_reasons_after_72_hours_refer) :-
    findall(Verdict - Cites, breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_accompanied_by_reasons_for_delay, true), attribute(delay_justified_by_reasons, false)], 73, Verdict, Cites), Answers),
    Answers == [needs_legal_review(open_textured(delay_justified_by_reasons, cite(je_dp_law_2018_art_20_p_2)), [inputs_relied_on([hours_elapsed - 73, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - false])]) - []].
test(a_notification_not_in_writing_names_the_form) :-
    findall(Verdict - Cites, breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, false)], 100, Verdict, Cites), Answers),
    Answers == [notification_requirement_not_met(in_writing) - [cite(je_dp_law_2018_art_20_p_1)]].
test(an_unlikely_risk_is_ineligible) :-
    findall(Verdict - Cites, breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, true)], 500, Verdict, Cites), Answers),
    Answers == [ineligible - [cite(je_dp_law_2018_art_20_p_1)]].
test(negative_hours_are_wrong_type) :-
    findall(Verdict - Cites, breach_notification_verdict([], -1, Verdict, Cites), Answers),
    Answers == [input_problems([wrong_type(hours_elapsed)]) - []].
test(an_unsure_breach_key_refers_on_it) :-
    findall(Verdict - Cites, breach_notification_verdict([attribute(personal_data_breach_occurred, unsure), attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_made_without_undue_delay, true)], 10, Verdict, Cites), Answers),
    Answers == [needs_legal_review(open_textured(personal_data_breach_occurred, cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach_occurred - unsure])]) - []].
test(a_complete_notification_meets_every_requirement) :-
    findall(Result, authority_notification_content_check([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true)], Result), Results),
    Results == [all_requirements_met].
test(a_missing_nature_is_listed) :-
    findall(Result, authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, false)], Result), Results),
    Results == [requirements_not_met([nature_of_breach])].
test(a_missing_contact_point_is_listed) :-
    findall(Result, authority_notification_content_check([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, false), attribute(notification_describes_likely_consequences, false), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, false)], Result), Results),
    Results == [requirements_not_met([contact_point, likely_consequences])].
test(the_phases_key_is_asked_when_an_item_is_missing) :-
    findall(Result, authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true)], Result), Results),
    Results == [indeterminate([information_not_possible_to_provide_at_the_same_time])].
test(a_complete_communication_meets_every_requirement) :-
    findall(Result, data_subject_communication_check([attribute(communication_made_without_undue_delay, true), attribute(communication_describes_nature_in_clear_and_plain_language, true), attribute(communication_gives_contact_point, true), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, true)], Result), Results),
    Results == [all_requirements_met].
test(an_unduly_delayed_communication_is_listed) :-
    findall(Result, data_subject_communication_check([attribute(communication_made_without_undue_delay, false), attribute(communication_describes_nature_in_clear_and_plain_language, true), attribute(communication_gives_contact_point, true), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, true)], Result), Results),
    Results == [requirements_not_met([without_undue_delay])].
test(the_mitigation_judgement_is_asked_first_in_root_order) :-
    findall(Result, data_subject_communication_check([attribute(communication_describes_mitigation_measures, false)], Result), Results),
    Results == [indeterminate([mitigation_measures_appropriate])].
test(the_own_end_crosses_a_month_end) :-
    findall(PeriodEnd, authority_notification_period_end(date(2025, 10, 31), 10, PeriodEnd), PeriodEnds),
    PeriodEnds = [period_end(date(2025, 11, 3), 11)].
test(the_own_end_of_hour_23_is_hour_24) :-
    findall(PeriodEnd, authority_notification_period_end(date(2025, 12, 30), 23, PeriodEnd), PeriodEnds),
    PeriodEnds = [period_end(date(2026, 1, 2), 24)].
test(the_other_reading_of_hour_0_in_a_leap_year) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(2032, 2, 27), 0, Reading, PeriodEnd), Answers),
    Answers = [drafters_reading(start_of_hour) - period_end(date(2032, 2, 29), 24)].
test(the_other_reading_is_one_hour_earlier) :-
    findall(PeriodEnd, notification_period_end_other_reading(date(2025, 12, 30), 23, _, PeriodEnd), PeriodEnds),
    PeriodEnds = [period_end(date(2026, 1, 2), 23)].
test(the_last_days_of_9999_are_refused) :-
    findall(PeriodEnd, authority_notification_period_end(date(9999, 12, 31), 5, PeriodEnd), PeriodEnds),
    PeriodEnds == [input_problems([wrong_type(awareness_date)])].
test(hour_24_is_wrong_type) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(2025, 1, 1), 24, Reading, PeriodEnd), Answers),
    Answers == [drafters_reading(start_of_hour) - input_problems([wrong_type(awareness_hour)])].
test(seventy_two_hours_are_within) :-
    findall(Position - Cites, notification_position(72, Position, Cites), Answers),
    Answers == [within_72_hours - [cite(je_dp_law_2018_art_20_p_1)]].
test(seventy_three_hours_are_after) :-
    findall(Position - Cites, notification_position(73, Position, Cites), Answers),
    Answers == [after_72_hours - [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]].
test(a_position_of_an_atom_is_wrong_type) :-
    findall(Position - Cites, notification_position(many, Position, Cites), Answers),
    Answers == [input_problems([wrong_type(hours_elapsed)]) - []].
test(the_facade_projects_the_status) :-
    breach_notification_verdict_status(case([attribute(breach_unlikely_to_result_in_risk, true)], 3), ineligible).
test(the_checklist_has_four_rows) :-
    breach_notification_verdict_checklist(case([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_made_without_undue_delay, true)], 5), Items),
    length(Items, 4).

test(a_timely_written_notification_is_not_ineligible, fail) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_made_without_undue_delay, true)], 72, ineligible, _).
test(seventy_two_hours_are_not_after, fail) :-
    notification_position(72, after_72_hours, _).
