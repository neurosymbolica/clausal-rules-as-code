% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_breach_intimation_dpdp_breach_intimation, [data_principal_intimation/3, board_intimation/3, board_report_period_end/2, intimation_contents/2, decide_dpdp_breach_intimation/2, dpdp_breach_intimation_status/2, dpdp_breach_intimation_checklist/2, dpdp_breach_intimation_decision_resolvable/1, dpdp_breach_intimation_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(clausal_datetime, [timedelta/3, date_add/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__ind_dpdp_breach_intimation_kernel, [dpdp_breach_intimation_input_problems/2, dpdp_breach_intimation_real_day_t/2, dpdp_breach_intimation_contract_key/2]).
:- use_module(m__ind_dpdp_breach_intimation_citations, [implements/1]).

rule_seven_commencement(date(2027, 5, 13), cite(in_dpdp_rules_2025_r_1_4)).

board_report_period_hours(72, cite(in_dpdp_rules_2025_r_7_2_b)).

intimation_content_list(data_principal, [content_item(breach_description_nature_extent_timing, cite(in_dpdp_rules_2025_r_7_1_a)), content_item(likely_consequences_for_data_principal, cite(in_dpdp_rules_2025_r_7_1_b)), content_item(mitigation_measures_implemented_or_being_implemented, cite(in_dpdp_rules_2025_r_7_1_c)), content_item(safety_measures_data_principal_may_take, cite(in_dpdp_rules_2025_r_7_1_d)), content_item(business_contact_for_queries, cite(in_dpdp_rules_2025_r_7_1_e))]).
intimation_content_list(board_initial, [content_item(breach_description_nature_extent_timing_location_likely_impact, cite(in_dpdp_rules_2025_r_7_2_a))]).
intimation_content_list(board_report, [content_item(updated_detailed_description, cite(in_dpdp_rules_2025_r_7_2_b_i)), content_item(facts_events_circumstances_and_reasons, cite(in_dpdp_rules_2025_r_7_2_b_ii)), content_item(mitigation_measures_implemented_or_proposed, cite(in_dpdp_rules_2025_r_7_2_b_iii)), content_item(findings_on_person_who_caused_breach, cite(in_dpdp_rules_2025_r_7_2_b_iv)), content_item(remedial_measures_to_prevent_recurrence, cite(in_dpdp_rules_2025_r_7_2_b_v)), content_item(report_on_data_principal_intimations, cite(in_dpdp_rules_2025_r_7_2_b_vi))]).

deferred_unit(definition_of_the_board, cite(in_dpdp_act_2023_s_2_c)).
deferred_unit(definition_of_data_principal, cite(in_dpdp_act_2023_s_2_j)).
deferred_unit(reasonable_security_safeguards, cite(in_dpdp_act_2023_s_8_5)).
deferred_unit(title_and_commencement_of_other_rules, cite(in_dpdp_rules_2025_r_1_1)).
deferred_unit(title_and_commencement_of_other_rules, cite(in_dpdp_rules_2025_r_1_2)).
deferred_unit(title_and_commencement_of_other_rules, cite(in_dpdp_rules_2025_r_1_3)).
deferred_unit(sub_rule_lead_text, cite(in_dpdp_rules_2025_r_7_2)).

dpdp_breach_intimation_status_values([intimation_required, intimation_required_manner_not_prescribed, intimation_not_required, intimation_not_in_force]).

key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, given(Value)) :-
    profile_get(Profile, Key, Value).

judgement_pairs(Profile, Pairs) :-
    findall(Key - Value, (dpdp_breach_intimation_contract_key(Key, judgement), profile_get(Profile, Key, Value)), Pairs).

open_judgement(absent).
open_judgement(given(true)).
open_judgement(given(unsure)).

rule_seven_period(AwareDate, before_rule_seven) :-
    implements(in_dpdp_rules_2025_r_1_4),
    rule_seven_commencement(StartDate, _),
    AwareDate @< StartDate.
rule_seven_period(AwareDate, rule_seven_in_force) :-
    implements(in_dpdp_rules_2025_r_1_4),
    rule_seven_commencement(StartDate, _),
    AwareDate @>= StartDate.

common_ladder(Profile, Outcome) :-
    key_state(Profile, section_8_6_in_force_when_aware, ForceState),
    force_step(ForceState, Profile, Outcome).

force_step(absent, _, settled(indeterminate([section_8_6_in_force_when_aware]), [])) :-
    implements(in_dpdp_act_2023_s_8_6).
force_step(given(false), _, settled(not_in_force, [cite(in_dpdp_act_2023_s_8_6)])) :-
    implements(in_dpdp_act_2023_s_8_6).
force_step(given(true), Profile, Outcome) :-
    implements(in_dpdp_act_2023_s_8_6),
    key_state(Profile, acts_as_data_fiduciary, FiduciaryState),
    key_state(Profile, is_personal_data_breach, BreachState),
    key_state(Profile, became_aware_date, AwareState),
    fiduciary_false_step(FiduciaryState, BreachState, AwareState, Outcome).

fiduciary_false_step(given(false), _, _, settled(not_required, [cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_act_2023_s_2_i)])) :-
    implements(in_dpdp_act_2023_s_2_i).
fiduciary_false_step(FiduciaryState, BreachState, AwareState, Outcome) :-
    implements(in_dpdp_act_2023_s_2_i),
    open_judgement(FiduciaryState),
    breach_false_step(BreachState, FiduciaryState, AwareState, Outcome).

breach_false_step(given(false), _, _, settled(not_required, [cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_act_2023_s_2_u)])) :-
    implements(in_dpdp_act_2023_s_2_u).
breach_false_step(BreachState, FiduciaryState, AwareState, Outcome) :-
    implements(in_dpdp_act_2023_s_2_u),
    open_judgement(BreachState),
    missing_fiduciary_step(FiduciaryState, BreachState, AwareState, Outcome).

missing_fiduciary_step(absent, _, _, settled(indeterminate([acts_as_data_fiduciary]), [])).
missing_fiduciary_step(given(FiduciaryValue), BreachState, AwareState, Outcome) :-
    missing_breach_step(BreachState, FiduciaryValue, AwareState, Outcome).

missing_breach_step(absent, _, _, settled(indeterminate([is_personal_data_breach]), [])).
missing_breach_step(given(BreachValue), FiduciaryValue, AwareState, Outcome) :-
    missing_aware_step(AwareState, FiduciaryValue, BreachValue, Outcome).

missing_aware_step(absent, _, _, settled(indeterminate([became_aware_date]), [])).
missing_aware_step(given(AwareDate), FiduciaryValue, BreachValue, proceed(AwareDate, FiduciaryValue, BreachValue)).

referral_step(unsure, _, Profile, referred(needs_legal_review(open_textured(acts_as_data_fiduciary, cite(in_dpdp_act_2023_s_2_i)), [inputs_relied_on(Pairs)]))) :-
    implements(in_dpdp_act_2023_s_2_i),
    judgement_pairs(Profile, Pairs).
referral_step(true, unsure, Profile, referred(needs_legal_review(open_textured(is_personal_data_breach, cite(in_dpdp_act_2023_s_2_u)), [inputs_relied_on(Pairs)]))) :-
    implements(in_dpdp_act_2023_s_2_u),
    judgement_pairs(Profile, Pairs).
referral_step(true, true, _, both_hold) :-
    implements(in_dpdp_act_2023_s_8_6).

data_principal_intimation(Profile, input_problems([Problem|Problems]), []) :-
    dpdp_breach_intimation_input_problems(Profile, [Problem|Problems]).
data_principal_intimation(Profile, Result, Citations) :-
    dpdp_breach_intimation_input_problems(Profile, []),
    common_ladder(Profile, Outcome),
    principal_outcome(Outcome, Profile, Result, Citations).

principal_outcome(settled(Result, Citations), _, Result, Citations).
principal_outcome(proceed(AwareDate, FiduciaryValue, BreachValue), Profile, Result, Citations) :-
    rule_seven_period(AwareDate, Period),
    referral_step(FiduciaryValue, BreachValue, Profile, Referral),
    principal_referral(Referral, Period, Result, Citations).

principal_referral(referred(Result), _, Result, []).
principal_referral(both_hold, Period, Result, Citations) :-
    principal_final(Period, Result, Citations).

principal_final(before_rule_seven, required_manner_not_prescribed, [cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_1_4)]) :-
    implements(in_dpdp_rules_2025_r_1_4).
principal_final(rule_seven_in_force, required, [cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_7_1)]) :-
    implements(in_dpdp_rules_2025_r_7_1).

board_intimation(Profile, input_problems([Problem|Problems]), []) :-
    dpdp_breach_intimation_input_problems(Profile, [Problem|Problems]).
board_intimation(Profile, Result, Citations) :-
    dpdp_breach_intimation_input_problems(Profile, []),
    common_ladder(Profile, Outcome),
    board_outcome(Outcome, Profile, Result, Citations).

board_outcome(settled(Result, Citations), _, Result, Citations).
board_outcome(proceed(AwareDate, FiduciaryValue, BreachValue), Profile, Result, Citations) :-
    rule_seven_period(AwareDate, Period),
    key_state(Profile, board_allowed_longer_period, LongerState),
    longer_missing_step(Period, LongerState, FiduciaryValue, BreachValue, Profile, Result, Citations).

longer_missing_step(rule_seven_in_force, absent, _, _, _, indeterminate([board_allowed_longer_period]), []) :-
    implements(in_dpdp_rules_2025_r_7_2_b).
longer_missing_step(rule_seven_in_force, given(Longer), FiduciaryValue, BreachValue, Profile, Result, Citations) :-
    implements(in_dpdp_rules_2025_r_7_2_b),
    referral_step(FiduciaryValue, BreachValue, Profile, Referral),
    board_referral(Referral, rule_seven_in_force, given(Longer), Result, Citations).
longer_missing_step(before_rule_seven, LongerState, FiduciaryValue, BreachValue, Profile, Result, Citations) :-
    implements(in_dpdp_rules_2025_r_1_4),
    referral_step(FiduciaryValue, BreachValue, Profile, Referral),
    board_referral(Referral, before_rule_seven, LongerState, Result, Citations).

board_referral(referred(Result), _, _, Result, []).
board_referral(both_hold, Period, LongerState, Result, Citations) :-
    board_final(Period, LongerState, Result, Citations).

board_final(before_rule_seven, _, required_manner_not_prescribed, [cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_1_4)]) :-
    implements(in_dpdp_rules_2025_r_1_4).
board_final(rule_seven_in_force, given(true), required_report_within_longer_period_allowed, [cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_7_2_a), cite(in_dpdp_rules_2025_r_7_2_b)]) :-
    implements(in_dpdp_rules_2025_r_7_2_b).
board_final(rule_seven_in_force, given(false), required_report_within_seventy_two_hours, [cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_7_2_a), cite(in_dpdp_rules_2025_r_7_2_b)]) :-
    implements(in_dpdp_rules_2025_r_7_2_b).

board_report_period_end(AwareDate, EndDate) :-
    dpdp_breach_intimation_real_day_t(AwareDate, IsRealDay),
    period_end_for(IsRealDay, AwareDate, EndDate).

period_end_for(false, _, input_problems([wrong_type(aware_date)])) :-
    implements(in_dpdp_rules_2025_r_7_2_b).
period_end_for(true, AwareDate, EndDate) :-
    implements(in_dpdp_rules_2025_r_7_2_b),
    board_report_period_hours(PeriodHours, _),
    PeriodDays #= PeriodHours // 24,
    timedelta(PeriodDays, 0, ReportPeriod),
    date_add(AwareDate, ReportPeriod, EndDate).

intimation_contents(data_principal, Items) :-
    implements(in_dpdp_rules_2025_r_7_1),
    intimation_content_list(data_principal, Items).
intimation_contents(board_initial, Items) :-
    implements(in_dpdp_rules_2025_r_7_2_a),
    intimation_content_list(board_initial, Items).
intimation_contents(board_report, Items) :-
    implements(in_dpdp_rules_2025_r_7_2_b),
    intimation_content_list(board_report, Items).

decide_dpdp_breach_intimation(Profile, dpdp_breach_intimation_verdict(Status, Citations)) :-
    data_principal_intimation(Profile, PrincipalResult, PrincipalCitations),
    board_intimation(Profile, BoardResult, BoardCitations),
    verdict_from(BoardResult, PrincipalResult, PrincipalCitations, BoardCitations, Status, Citations).

verdict_from(indeterminate(Keys), _, _, _, indeterminate(Keys), []).
verdict_from(needs_legal_review(Reason, Context), _, _, _, needs_legal_review(Reason, Context), []).
verdict_from(input_problems(Problems), _, _, _, input_problems(Problems), []).
verdict_from(BoardResult, PrincipalResult, PrincipalCitations, BoardCitations, Status, Citations) :-
    implements(in_dpdp_act_2023_s_8_6),
    joint_status(PrincipalResult, BoardResult, Status),
    append(PrincipalCitations, BoardCitations, AllCitations),
    sort(AllCitations, Citations).

joint_status(required, required_report_within_seventy_two_hours, intimation_required).
joint_status(required, required_report_within_longer_period_allowed, intimation_required).
joint_status(required_manner_not_prescribed, required_manner_not_prescribed, intimation_required_manner_not_prescribed).
joint_status(not_required, not_required, intimation_not_required).
joint_status(not_in_force, not_in_force, intimation_not_in_force).

dpdp_breach_intimation_status(Profile, Status) :-
    decide_dpdp_breach_intimation(Profile, dpdp_breach_intimation_verdict(Status, _)).

dpdp_breach_intimation_decision_resolvable(Profile) :-
    decide_dpdp_breach_intimation(Profile, dpdp_breach_intimation_verdict(Status, _)),
    dpdp_breach_intimation_status_values(Values),
    member(Status, Values).

dpdp_breach_intimation_checklist(Profile, Items) :-
    dpdp_breach_intimation_input_problems(Profile, Problems),
    checklist_for(Problems, Profile, Items).

checklist_for([Problem|Problems], _, [item(well_formed_profile, unmet(input_problems([Problem|Problems])), cite(in_dpdp_act_2023_s_8_6))]).
checklist_for([], Profile, [item(section_8_6_in_force, ForceStatus, cite(in_dpdp_act_2023_s_8_6)), item(acts_as_data_fiduciary, FiduciaryStatus, cite(in_dpdp_act_2023_s_2_i)), item(is_personal_data_breach, BreachStatus, cite(in_dpdp_act_2023_s_2_u)), item(rule_seven_in_force, RuleSevenStatus, cite(in_dpdp_rules_2025_r_1_4))]) :-
    key_state(Profile, section_8_6_in_force_when_aware, ForceState),
    key_state(Profile, acts_as_data_fiduciary, FiduciaryState),
    key_state(Profile, is_personal_data_breach, BreachState),
    key_state(Profile, became_aware_date, AwareState),
    force_row_status(ForceState, ForceStatus),
    judgement_row_status(FiduciaryState, acts_as_data_fiduciary, not_data_fiduciary, FiduciaryStatus),
    judgement_row_status(BreachState, is_personal_data_breach, not_personal_data_breach, BreachStatus),
    aware_row_status(AwareState, RuleSevenStatus).

force_row_status(given(true), met) :-
    implements(in_dpdp_act_2023_s_8_6).
force_row_status(given(false), unmet(section_8_6_not_in_force)) :-
    implements(in_dpdp_act_2023_s_8_6).
force_row_status(absent, unknown([section_8_6_in_force_when_aware])).

judgement_row_status(given(true), _, _, met).
judgement_row_status(given(false), _, Reason, unmet(Reason)).
judgement_row_status(given(unsure), Key, _, unknown([Key])).
judgement_row_status(absent, Key, _, unknown([Key])).

aware_row_status(absent, unknown([became_aware_date])).
aware_row_status(given(AwareDate), Status) :-
    rule_seven_period(AwareDate, Period),
    period_row_status(Period, Status).

period_row_status(rule_seven_in_force, met).
period_row_status(before_rule_seven, unmet(rule_seven_not_yet_in_force)).

test_profile(AwareDate, Fiduciary, Breach, Longer, [attribute(section_8_6_in_force_when_aware, true), attribute(became_aware_date, AwareDate), attribute(acts_as_data_fiduciary, Fiduciary), attribute(is_personal_data_breach, Breach), attribute(board_allowed_longer_period, Longer)]).

test(every_deferred_unit_is_recorded) :-
    findall(Key, deferred_unit(_, cite(Key)), Keys),
    Keys == [in_dpdp_act_2023_s_2_c, in_dpdp_act_2023_s_2_j, in_dpdp_act_2023_s_8_5, in_dpdp_rules_2025_r_1_1, in_dpdp_rules_2025_r_1_2, in_dpdp_rules_2025_r_1_3, in_dpdp_rules_2025_r_7_2],
    implements(in_dpdp_act_2023_s_2_c),
    implements(in_dpdp_act_2023_s_2_j),
    implements(in_dpdp_act_2023_s_8_5),
    implements(in_dpdp_rules_2025_r_1_1),
    implements(in_dpdp_rules_2025_r_1_2),
    implements(in_dpdp_rules_2025_r_1_3),
    implements(in_dpdp_rules_2025_r_7_2).
test(principal_required_on_the_first_day_of_rule_seven) :-
    test_profile(date(2027, 5, 13), true, true, false, Profile),
    findall(Result - Citations, data_principal_intimation(Profile, Result, Citations), Answers),
    Answers == [required - [cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_7_1)]].
test(principal_manner_not_prescribed_the_day_before) :-
    test_profile(date(2027, 5, 12), true, true, false, Profile),
    findall(Result, data_principal_intimation(Profile, Result, _), Results),
    Results == [required_manner_not_prescribed].
test(board_seventy_two_hours) :-
    test_profile(date(2027, 6, 1), true, true, false, Profile),
    findall(Result, board_intimation(Profile, Result, _), Results),
    Results == [required_report_within_seventy_two_hours].
test(board_longer_period_allowed) :-
    test_profile(date(2027, 6, 1), true, true, true, Profile),
    board_intimation(Profile, required_report_within_longer_period_allowed, _).
test(board_names_the_longer_period_when_rule_seven_is_in_force) :-
    Profile = [attribute(section_8_6_in_force_when_aware, true), attribute(became_aware_date, date(2027, 6, 1)), attribute(acts_as_data_fiduciary, unsure), attribute(is_personal_data_breach, true)],
    findall(Result - Citations, board_intimation(Profile, Result, Citations), Answers),
    Answers == [indeterminate([board_allowed_longer_period]) - []].
test(board_refers_before_rule_seven_without_the_longer_period) :-
    Profile = [attribute(section_8_6_in_force_when_aware, true), attribute(became_aware_date, date(2026, 12, 1)), attribute(acts_as_data_fiduciary, unsure), attribute(is_personal_data_breach, true)],
    findall(Result - Citations, board_intimation(Profile, Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(acts_as_data_fiduciary, cite(in_dpdp_act_2023_s_2_i)), [inputs_relied_on([acts_as_data_fiduciary - unsure, is_personal_data_breach - true])]) - []].
test(principal_names_the_fiduciary_key_first) :-
    Profile = [attribute(section_8_6_in_force_when_aware, true)],
    findall(Result, data_principal_intimation(Profile, Result, _), Results),
    Results == [indeterminate([acts_as_data_fiduciary])].
test(a_breach_judged_false_settles_with_the_fiduciary_absent) :-
    Profile = [attribute(section_8_6_in_force_when_aware, true), attribute(is_personal_data_breach, false)],
    findall(Result - Citations, data_principal_intimation(Profile, Result, Citations), Answers),
    Answers == [not_required - [cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_act_2023_s_2_u)]].
test(section_not_in_force_wins) :-
    Profile = [attribute(section_8_6_in_force_when_aware, false), attribute(acts_as_data_fiduciary, false)],
    board_intimation(Profile, not_in_force, [cite(in_dpdp_act_2023_s_8_6)]).
test(an_unknown_key_is_an_input_problem) :-
    findall(Result - Citations, data_principal_intimation([attribute(severity, high)], Result, Citations), Answers),
    Answers == [input_problems([unknown_key(severity)]) - []].
test(period_end_crosses_the_year) :-
    board_report_period_end(date(2027, 12, 30), date(2028, 1, 2)).
test(period_end_counts_the_leap_day) :-
    board_report_period_end(date(2028, 2, 27), date(2028, 3, 1)).
test(period_end_of_a_false_day) :-
    findall(End, board_report_period_end(date(2027, 2, 29), End), Ends),
    Ends == [input_problems([wrong_type(aware_date)])].
test(board_report_has_six_items_once) :-
    findall(Items, intimation_contents(board_report, Items), [Items]),
    length(Items, 6).
test(verdict_required_carries_the_union) :-
    test_profile(date(2027, 6, 1), true, true, false, Profile),
    findall(Verdict, decide_dpdp_breach_intimation(Profile, Verdict), Verdicts),
    Verdicts == [dpdp_breach_intimation_verdict(intimation_required, [cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_7_1), cite(in_dpdp_rules_2025_r_7_2_a), cite(in_dpdp_rules_2025_r_7_2_b)])].
test(verdict_passes_the_board_status_through) :-
    Profile = [attribute(section_8_6_in_force_when_aware, true), attribute(became_aware_date, date(2027, 6, 1)), attribute(acts_as_data_fiduciary, true), attribute(is_personal_data_breach, true)],
    dpdp_breach_intimation_status(Profile, indeterminate([board_allowed_longer_period])).
test(checklist_rows_carry_citations) :-
    test_profile(date(2027, 5, 12), unsure, true, false, Profile),
    dpdp_breach_intimation_checklist(Profile, Items),
    Items == [item(section_8_6_in_force, met, cite(in_dpdp_act_2023_s_8_6)), item(acts_as_data_fiduciary, unknown([acts_as_data_fiduciary]), cite(in_dpdp_act_2023_s_2_i)), item(is_personal_data_breach, met, cite(in_dpdp_act_2023_s_2_u)), item(rule_seven_in_force, unmet(rule_seven_not_yet_in_force), cite(in_dpdp_rules_2025_r_1_4))].

test(principal_the_day_before_is_not_required, fail) :-
    test_profile(date(2027, 5, 12), true, true, false, Profile),
    data_principal_intimation(Profile, required, _).
