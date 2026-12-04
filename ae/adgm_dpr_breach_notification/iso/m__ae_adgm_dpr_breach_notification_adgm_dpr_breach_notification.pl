% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_adgm_dpr_breach_notification_adgm_dpr_breach_notification, [adgm_breach_notifications_due/3, adgm_breach_commissioner_timing/3, adgm_breach_notice_content/3, adgm_breach_commissioner_period_end/3, notification_period_end_other_reading/4, decide_adgm_dpr_breach_notification/2, adgm_dpr_breach_notification_status/2, adgm_dpr_breach_notification_checklist/2, adgm_dpr_breach_notification_decision_resolvable/1, adgm_dpr_breach_notification_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_aggregate, [aggregate_all/3]).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(clausal_datetime, [timedelta/3, date_add/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__ae_adgm_dpr_breach_notification_kernel, [adgm_dpr_breach_notification_input_problems/2]).
:- use_module(m__ae_adgm_dpr_breach_notification_citations, [implements/1]).

statutory_period(commissioner_notification_hours, cite(adgm_dpr_2021_s_32_1)).

deferred_row(processor_for_controller_outside_adgm, cite(adgm_dpr_2021_s_3_2)).
deferred_row(natural_persons_whatever_nationality, cite(adgm_dpr_2021_s_3_3)).
deferred_row(al_reem_island_period_expired, cite(adgm_dpr_2021_s_3_4)).
deferred_row(content_of_communication_to_data_subject, cite(adgm_dpr_2021_s_33_2)).
deferred_row(commissioner_requirement_or_decision, cite(adgm_dpr_2021_s_33_4)).
deferred_row(contact_point_read_inside_item_b, cite(adgm_dpr_2021_s_62_1_def_dataprotectionofficer)).

adgm_dpr_breach_notification_status_values([notification_duties_due, no_duty, outside_regulations, referred_to_lawyer, information_missing, malformed_profile]).

referral_citation(processing_within_material_scope, cite(adgm_dpr_2021_s_2_1)).
referral_citation(processing_for_personal_household_or_criminal_law_purposes, cite(adgm_dpr_2021_s_2_2)).
referral_citation(processing_in_context_of_adgm_establishment, cite(adgm_dpr_2021_s_3_1)).
referral_citation(personal_data_breach, cite(adgm_dpr_2021_s_62_1_def_personaldatabreach)).
referral_citation(breach_unlikely_to_result_in_risk, cite(adgm_dpr_2021_s_32_1)).
referral_citation(breach_likely_to_result_in_high_risk, cite(adgm_dpr_2021_s_33_1)).
referral_citation(protection_measures_applied_to_affected_data, cite(adgm_dpr_2021_s_33_3_a)).
referral_citation(subsequent_measures_make_high_risk_unlikely, cite(adgm_dpr_2021_s_33_3_b)).
referral_citation(communication_involves_disproportionate_effort, cite(adgm_dpr_2021_s_33_3_c)).
referral_citation(notified_without_undue_delay, cite(adgm_dpr_2021_s_32_1)).
referral_citation(notification_within_72_hours_feasible, cite(adgm_dpr_2021_s_32_1)).

scope_exclusion(processing_within_material_scope, [cite(adgm_dpr_2021_s_2_1)]).
scope_exclusion(processing_for_personal_household_or_criminal_law_purposes, [cite(adgm_dpr_2021_s_2_2), cite(adgm_dpr_2021_s_2_2_a), cite(adgm_dpr_2021_s_2_2_b)]).
scope_exclusion(processing_in_context_of_adgm_establishment, [cite(adgm_dpr_2021_s_3_1)]).

notice_items([notice_item(notification_describes_nature_of_breach, item_a_nature_of_breach, cite(adgm_dpr_2021_s_32_3_a)), notice_item(notification_gives_contact_point, item_b_contact_point, cite(adgm_dpr_2021_s_32_3_b)), notice_item(notification_describes_likely_consequences, item_c_likely_consequences, cite(adgm_dpr_2021_s_32_3_c)), notice_item(notification_describes_measures, item_d_measures_taken_or_proposed, cite(adgm_dpr_2021_s_32_3_d))]).

checklist_rows([checklist_row(processing_within_material_scope, cite(adgm_dpr_2021_s_2_1)), checklist_row(processing_for_personal_household_or_criminal_law_purposes, cite(adgm_dpr_2021_s_2_2)), checklist_row(processing_in_context_of_adgm_establishment, cite(adgm_dpr_2021_s_3_1)), checklist_row(personal_data_breach, cite(adgm_dpr_2021_s_62_1_def_personaldatabreach)), checklist_row(actor_role, cite(adgm_dpr_2021_s_32_2)), checklist_row(breach_unlikely_to_result_in_risk, cite(adgm_dpr_2021_s_32_1)), checklist_row(breach_likely_to_result_in_high_risk, cite(adgm_dpr_2021_s_33_1)), checklist_row(protection_measures_applied_to_affected_data, cite(adgm_dpr_2021_s_33_3_a)), checklist_row(subsequent_measures_make_high_risk_unlikely, cite(adgm_dpr_2021_s_33_3_b)), checklist_row(communication_involves_disproportionate_effort, cite(adgm_dpr_2021_s_33_3_c))]).

key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, given(Value)) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

referral(Key, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on([Key - unsure])])) :-
    referral_citation(Key, Citation).

note_unsure(none, Key, unsure_key(Key)).
note_unsure(unsure_key(Earlier), _, unsure_key(Earlier)).

truth_and(true, Truth, Truth).
truth_and(false, _, false).

truth_or(true, _, true).
truth_or(false, Truth, Truth).

state_true(absent, false).
state_true(given(true), true).
state_true(given(false), false).
state_true(given(unsure), false).

state_is_t(absent, _, false).
state_is_t(given(Value), Wanted, Truth) :-
    memberd_t(Value, [Wanted], Truth).

decided_value(true).
decided_value(false).

adgm_breach_notifications_due(Profile, input_problems([Problem|Problems]), []) :-
    adgm_dpr_breach_notification_input_problems(Profile, [Problem|Problems]).
adgm_breach_notifications_due(Profile, Result, Citations) :-
    adgm_dpr_breach_notification_input_problems(Profile, []),
    key_state(Profile, processing_within_material_scope, MaterialState),
    key_state(Profile, processing_for_personal_household_or_criminal_law_purposes, ExclusionState),
    key_state(Profile, processing_in_context_of_adgm_establishment, EstablishmentState),
    scope_walk([scope_entry(processing_within_material_scope, MaterialState), scope_entry(processing_for_personal_household_or_criminal_law_purposes, ExclusionState), scope_entry(processing_in_context_of_adgm_establishment, EstablishmentState)], none, ScopeOutcome),
    duties_after_scope(ScopeOutcome, Profile, Result, Citations).

scope_class(_, unsure, unsure).
scope_class(processing_within_material_scope, true, in) :-
    implements(adgm_dpr_2021_s_2_1),
    implements(adgm_dpr_2021_s_2),
    implements(adgm_dpr_2021_s_62_1_def_processing).
scope_class(processing_within_material_scope, false, out) :-
    implements(adgm_dpr_2021_s_2_1).
scope_class(processing_for_personal_household_or_criminal_law_purposes, false, in) :-
    implements(adgm_dpr_2021_s_2_2).
scope_class(processing_for_personal_household_or_criminal_law_purposes, true, out) :-
    implements(adgm_dpr_2021_s_2_2).
scope_class(processing_in_context_of_adgm_establishment, true, in) :-
    implements(adgm_dpr_2021_s_3_1),
    implements(adgm_dpr_2021_s_3),
    implements(adgm_dpr_2021_s_64_2).
scope_class(processing_in_context_of_adgm_establishment, false, out) :-
    implements(adgm_dpr_2021_s_3_1).

scope_walk([], FirstUnsure, passed(FirstUnsure)).
scope_walk([scope_entry(Key, absent)|_], _, missing(Key)).
scope_walk([scope_entry(Key, given(Value))|Rest], FirstUnsure, Outcome) :-
    scope_class(Key, Value, Class),
    scope_class_step(Class, Key, Value, Rest, FirstUnsure, Outcome).

scope_class_step(out, Key, Value, _, none, outside(Key, Value)).
scope_class_step(out, _, _, _, unsure_key(Earlier), refer(Earlier)).
scope_class_step(in, _, _, Rest, FirstUnsure, Outcome) :-
    scope_walk(Rest, FirstUnsure, Outcome).
scope_class_step(unsure, Key, _, Rest, FirstUnsure, Outcome) :-
    note_unsure(FirstUnsure, Key, NextUnsure),
    scope_walk(Rest, NextUnsure, Outcome).

duties_after_scope(missing(Key), _, indeterminate([Key]), []).
duties_after_scope(outside(Key, Value), _, needs_legal_review(not_governed_here(Citations), [inputs_relied_on([Key - Value])]), []) :-
    implements(adgm_dpr_2021_s_2_1),
    scope_exclusion(Key, Citations).
duties_after_scope(refer(Key), _, Result, []) :-
    referral(Key, Result).
duties_after_scope(passed(ScopeUnsure), Profile, Result, Citations) :-
    key_state(Profile, personal_data_breach, BreachState),
    breach_step(BreachState, ScopeUnsure, Profile, Result, Citations).

breach_step(given(false), none, _, none_required, [cite(adgm_dpr_2021_s_62_1_def_personaldatabreach), cite(adgm_dpr_2021_s_32_1), cite(adgm_dpr_2021_s_32_2), cite(adgm_dpr_2021_s_33_1)]) :-
    implements(adgm_dpr_2021_s_62_1_def_personaldatabreach).
breach_step(given(false), unsure_key(Key), _, Result, []) :-
    referral(Key, Result).
breach_step(absent, _, _, indeterminate([personal_data_breach]), []).
breach_step(given(true), ScopeUnsure, Profile, Result, Citations) :-
    implements(adgm_dpr_2021_s_62_1_def_personaldatabreach),
    implements(adgm_dpr_2021_s_62_1_def_personaldata),
    role_step(Profile, ScopeUnsure, Result, Citations).
breach_step(given(unsure), ScopeUnsure, Profile, Result, Citations) :-
    note_unsure(ScopeUnsure, personal_data_breach, EarlyUnsure),
    role_step(Profile, EarlyUnsure, Result, Citations).

role_step(Profile, EarlyUnsure, Result, Citations) :-
    key_state(Profile, actor_role, RoleState),
    role_route(RoleState, EarlyUnsure, Profile, Result, Citations).

role_route(absent, _, _, indeterminate([actor_role]), []).
role_route(given(processor), none, _, duties_due([processor_notifies_controller]), [cite(adgm_dpr_2021_s_32_2)]) :-
    implements(adgm_dpr_2021_s_32_2),
    implements(adgm_dpr_2021_s_62_1_def_processor).
role_route(given(processor), unsure_key(Key), _, Result, []) :-
    referral(Key, Result).
role_route(given(controller), EarlyUnsure, Profile, Result, Citations) :-
    implements(adgm_dpr_2021_s_62_1_def_controller),
    implements(adgm_dpr_2021_s_32),
    key_state(Profile, breach_unlikely_to_result_in_risk, RiskState),
    risk_route(RiskState, EarlyUnsure, Profile, Result, Citations).

risk_route(absent, _, _, indeterminate([breach_unlikely_to_result_in_risk]), []).
risk_route(given(true), unsure_key(Key), _, Result, []) :-
    referral(Key, Result).
risk_route(given(true), none, _, duties_due([controller_documents_breach]), [cite(adgm_dpr_2021_s_32_1), cite(adgm_dpr_2021_s_32_5)]) :-
    implements(adgm_dpr_2021_s_32_1),
    implements(adgm_dpr_2021_s_32_5).
risk_route(given(false), EarlyUnsure, Profile, Result, Citations) :-
    implements(adgm_dpr_2021_s_62_1_def_datasubject),
    implements(adgm_dpr_2021_s_62_1_def_commissionerofdataprotection),
    high_risk_ladder(false, EarlyUnsure, Profile, Result, Citations).
risk_route(given(unsure), EarlyUnsure, Profile, Result, Citations) :-
    high_risk_ladder(unsure, EarlyUnsure, Profile, Result, Citations).

high_risk_ladder(RiskValue, EarlyUnsure, Profile, Result, Citations) :-
    key_state(Profile, breach_likely_to_result_in_high_risk, HighRiskState),
    key_state(Profile, protection_measures_applied_to_affected_data, ProtectionState),
    key_state(Profile, subsequent_measures_make_high_risk_unlikely, SubsequentState),
    key_state(Profile, communication_involves_disproportionate_effort, EffortState),
    high_risk_class(HighRiskState, HighRiskClass),
    exception_met(ProtectionState, SubsequentState, ExceptionMet),
    missing_step(HighRiskClass, ExceptionMet, ProtectionState, SubsequentState, EffortState, Missing),
    after_missing(Missing, RiskValue, EarlyUnsure, ladder_states(HighRiskState, ProtectionState, SubsequentState, EffortState, ExceptionMet), Result, Citations).

high_risk_class(absent, absent).
high_risk_class(given(true), open).
high_risk_class(given(unsure), open).
high_risk_class(given(false), closed).

exception_met(ProtectionState, SubsequentState, ExceptionMet) :-
    implements(adgm_dpr_2021_s_33_3),
    state_true(ProtectionState, ProtectionTrue),
    state_true(SubsequentState, SubsequentTrue),
    truth_or(ProtectionTrue, SubsequentTrue, ExceptionMet).

missing_step(absent, false, _, _, _, missing(breach_likely_to_result_in_high_risk)).
missing_step(absent, true, _, _, _, none).
missing_step(closed, _, _, _, _, none).
missing_step(open, _, ProtectionState, SubsequentState, EffortState, Missing) :-
    open_missing(ProtectionState, SubsequentState, EffortState, Missing).

open_missing(absent, SubsequentState, _, Missing) :-
    state_true(SubsequentState, SubsequentTrue),
    protection_absent_missing(SubsequentTrue, Missing).
open_missing(given(true), _, _, none).
open_missing(given(false), SubsequentState, EffortState, Missing) :-
    subsequent_missing(SubsequentState, EffortState, Missing).
open_missing(given(unsure), SubsequentState, EffortState, Missing) :-
    subsequent_missing(SubsequentState, EffortState, Missing).

protection_absent_missing(false, missing(protection_measures_applied_to_affected_data)).
protection_absent_missing(true, none).

subsequent_missing(absent, _, missing(subsequent_measures_make_high_risk_unlikely)).
subsequent_missing(given(true), _, none).
subsequent_missing(given(false), EffortState, Missing) :-
    effort_missing(EffortState, Missing).
subsequent_missing(given(unsure), EffortState, Missing) :-
    effort_missing(EffortState, Missing).

effort_missing(absent, missing(communication_involves_disproportionate_effort)).
effort_missing(given(_), none).

after_missing(missing(Key), _, _, _, indeterminate([Key]), []).
after_missing(none, RiskValue, EarlyUnsure, States, Result, Citations) :-
    referral_step(EarlyUnsure, RiskValue, States, Result, Citations).

referral_step(unsure_key(Key), _, _, Result, []) :-
    referral(Key, Result).
referral_step(none, unsure, _, Result, []) :-
    referral(breach_unlikely_to_result_in_risk, Result).
referral_step(none, false, ladder_states(HighRiskState, ProtectionState, SubsequentState, EffortState, ExceptionMet), Result, Citations) :-
    final_route(ExceptionMet, HighRiskState, ProtectionState, SubsequentState, EffortState, Result, Citations).

final_route(true, _, _, _, _, duties_due([controller_notifies_commissioner, controller_documents_breach]), [cite(adgm_dpr_2021_s_32_1), cite(adgm_dpr_2021_s_32_5)]) :-
    implements(adgm_dpr_2021_s_33_3).
final_route(false, HighRiskState, ProtectionState, SubsequentState, EffortState, Result, Citations) :-
    high_risk_route(HighRiskState, ProtectionState, SubsequentState, EffortState, Result, Citations).

high_risk_route(given(false), _, _, _, duties_due([controller_notifies_commissioner, controller_documents_breach]), [cite(adgm_dpr_2021_s_32_1), cite(adgm_dpr_2021_s_32_5)]) :-
    implements(adgm_dpr_2021_s_33_1).
high_risk_route(given(unsure), _, _, _, Result, []) :-
    referral(breach_likely_to_result_in_high_risk, Result).
high_risk_route(given(true), ProtectionState, SubsequentState, EffortState, Result, Citations) :-
    implements(adgm_dpr_2021_s_33_1),
    implements(adgm_dpr_2021_s_33),
    measures_route(ProtectionState, SubsequentState, EffortState, Result, Citations).

measures_route(given(unsure), _, _, Result, []) :-
    referral(protection_measures_applied_to_affected_data, Result).
measures_route(given(false), given(unsure), _, Result, []) :-
    referral(subsequent_measures_make_high_risk_unlikely, Result).
measures_route(given(false), given(false), given(unsure), Result, []) :-
    referral(communication_involves_disproportionate_effort, Result).
measures_route(given(false), given(false), given(true), duties_due([controller_notifies_commissioner, controller_documents_breach, public_communication_instead]), [cite(adgm_dpr_2021_s_32_1), cite(adgm_dpr_2021_s_32_5), cite(adgm_dpr_2021_s_33_1), cite(adgm_dpr_2021_s_33_3), cite(adgm_dpr_2021_s_33_3_c)]) :-
    implements(adgm_dpr_2021_s_33_3_c).
measures_route(given(false), given(false), given(false), duties_due([controller_notifies_commissioner, controller_documents_breach, controller_communicates_to_data_subject]), [cite(adgm_dpr_2021_s_32_1), cite(adgm_dpr_2021_s_32_5), cite(adgm_dpr_2021_s_33_1)]) :-
    implements(adgm_dpr_2021_s_33_1).

adgm_breach_commissioner_timing(Profile, input_problems([Problem|Problems]), []) :-
    adgm_dpr_breach_notification_input_problems(Profile, [Problem|Problems]).
adgm_breach_commissioner_timing(Profile, Result, Citations) :-
    adgm_dpr_breach_notification_input_problems(Profile, []),
    key_state(Profile, notified_without_undue_delay, DelayState),
    key_state(Profile, hours_from_awareness_to_notification, HoursState),
    key_state(Profile, notification_within_72_hours_feasible, FeasibleState),
    key_state(Profile, notification_accompanied_by_reasons_for_delay, ReasonsState),
    timing_route(DelayState, HoursState, FeasibleState, ReasonsState, Result, Citations).

timing_route(absent, _, _, _, indeterminate([notified_without_undue_delay]), []).
timing_route(given(DelayValue), absent, FeasibleState, ReasonsState, Result, Citations) :-
    memberd_t(DelayValue, [false], DelayFalse),
    state_is_t(FeasibleState, false, FeasibleFalse),
    state_is_t(ReasonsState, true, ReasonsTrue),
    truth_and(DelayFalse, FeasibleFalse, FirstTwo),
    truth_and(FirstTwo, ReasonsTrue, SettledWithoutHours),
    hours_absent_route(SettledWithoutHours, Result, Citations).
timing_route(given(DelayValue), given(Hours), FeasibleState, ReasonsState, Result, Citations) :-
    hours_band(Hours, Band),
    band_route(Band, DelayValue, FeasibleState, ReasonsState, Result, Citations).

hours_absent_route(true, timing_not_met([undue_delay]), [cite(adgm_dpr_2021_s_32_1)]) :-
    implements(adgm_dpr_2021_s_32_1).
hours_absent_route(false, indeterminate([hours_from_awareness_to_notification]), []).

hours_band(Hours, within_band) :-
    implements(adgm_dpr_2021_s_32_1),
    Hours #< 73.
hours_band(Hours, later_band) :-
    implements(adgm_dpr_2021_s_32_1),
    Hours #> 72.

band_route(within_band, unsure, _, _, Result, []) :-
    referral(notified_without_undue_delay, Result).
band_route(within_band, true, _, _, timing_met(within_72_hours), [cite(adgm_dpr_2021_s_32_1)]) :-
    implements(adgm_dpr_2021_s_32_1).
band_route(within_band, false, _, _, timing_not_met([undue_delay]), [cite(adgm_dpr_2021_s_32_1)]) :-
    implements(adgm_dpr_2021_s_32_1).
band_route(later_band, _, absent, _, indeterminate([notification_within_72_hours_feasible]), []).
band_route(later_band, _, given(_), absent, indeterminate([notification_accompanied_by_reasons_for_delay]), []).
band_route(later_band, DelayValue, given(FeasibleValue), given(ReasonsValue), Result, Citations) :-
    late_route(DelayValue, FeasibleValue, ReasonsValue, Result, Citations).

late_route(unsure, _, _, Result, []) :-
    referral(notified_without_undue_delay, Result).
late_route(DelayValue, unsure, _, Result, []) :-
    decided_value(DelayValue),
    referral(notification_within_72_hours_feasible, Result).
late_route(DelayValue, FeasibleValue, ReasonsValue, Result, [cite(adgm_dpr_2021_s_32_1)]) :-
    implements(adgm_dpr_2021_s_32_1),
    decided_value(DelayValue),
    decided_value(FeasibleValue),
    undue_delay_failures(DelayValue, DelayFailures),
    feasible_failures(FeasibleValue, FeasibleFailures),
    reasons_failures(ReasonsValue, ReasonsFailures),
    append([DelayFailures, FeasibleFailures, ReasonsFailures], Failures),
    late_outcome(Failures, Result).

undue_delay_failures(true, []).
undue_delay_failures(false, [undue_delay]).

feasible_failures(true, [later_than_72_hours_although_feasible]).
feasible_failures(false, []).

reasons_failures(true, []).
reasons_failures(false, [no_reasons_for_delay]).

late_outcome([], timing_met(later_than_72_hours_with_reasons)).
late_outcome([Failure|Failures], timing_not_met([Failure|Failures])).

adgm_breach_notice_content(Profile, input_problems([Problem|Problems]), []) :-
    adgm_dpr_breach_notification_input_problems(Profile, [Problem|Problems]).
adgm_breach_notice_content(Profile, Result, Citations) :-
    adgm_dpr_breach_notification_input_problems(Profile, []),
    notice_items(Items),
    content_walk(Items, Profile, Result, Citations).

content_walk([], _, complete, [cite(adgm_dpr_2021_s_32_3), cite(adgm_dpr_2021_s_32_3_a), cite(adgm_dpr_2021_s_32_3_b), cite(adgm_dpr_2021_s_32_3_c), cite(adgm_dpr_2021_s_32_3_d), cite(adgm_dpr_2021_s_32_4)]) :-
    implements(adgm_dpr_2021_s_32_4).
content_walk([notice_item(Key, ItemAtom, Citation)|Rest], Profile, Result, Citations) :-
    key_state(Profile, Key, State),
    content_step(State, Key, ItemAtom, Citation, Rest, Profile, Result, Citations).

content_step(given(true), _, _, _, Rest, Profile, Result, Citations) :-
    implements(adgm_dpr_2021_s_32_3),
    content_walk(Rest, Profile, Result, Citations).
content_step(given(false), _, ItemAtom, Citation, _, _, missing_item(ItemAtom), [cite(adgm_dpr_2021_s_32_3), Citation]) :-
    implements(adgm_dpr_2021_s_32_3).
content_step(absent, Key, _, _, _, _, indeterminate([Key]), []).

adgm_breach_commissioner_period_end(Aware, AwarenessHour, input_problems([Problem|Problems])) :-
    period_problems(Aware, AwarenessHour, [Problem|Problems]).
adgm_breach_commissioner_period_end(Aware, AwarenessHour, PeriodEnd) :-
    period_problems(Aware, AwarenessHour, []),
    end_of_hour_mark(Aware, AwarenessHour, PeriodEnd).

notification_period_end_other_reading(Aware, AwarenessHour, drafters_reading(start_of_hour), input_problems([Problem|Problems])) :-
    period_problems(Aware, AwarenessHour, [Problem|Problems]).
notification_period_end_other_reading(Aware, AwarenessHour, drafters_reading(start_of_hour), PeriodEnd) :-
    period_problems(Aware, AwarenessHour, []),
    start_of_hour_end(Aware, AwarenessHour, PeriodEnd).

end_of_hour_mark(Aware, AwarenessHour, period_end(EndDay, EndHour)) :-
    implements(adgm_dpr_2021_s_32_1),
    PeriodDays #= 72 // 24,
    timedelta(PeriodDays, 0, NotificationPeriod),
    date_add(Aware, NotificationPeriod, EndDay),
    EndHour #= AwarenessHour + 1.

start_of_hour_end(Aware, AwarenessHour, period_end(EndDay, AwarenessHour)) :-
    implements(adgm_dpr_2021_s_32_1),
    AwarenessHour #>= 1,
    PeriodDays #= 72 // 24,
    timedelta(PeriodDays, 0, NotificationPeriod),
    date_add(Aware, NotificationPeriod, EndDay).
start_of_hour_end(Aware, 0, period_end(EndDay, EndHour)) :-
    implements(adgm_dpr_2021_s_32_1),
    PeriodDays #= 72 // 24 - 1,
    timedelta(PeriodDays, 0, ShortenedPeriod),
    date_add(Aware, ShortenedPeriod, EndDay),
    EndHour #= 24.

period_problems(Aware, AwarenessHour, Problems) :-
    awareness_date_t(Aware, DateInType),
    awareness_hour_t(AwarenessHour, HourInType),
    argument_problems(DateInType, HourInType, Problems).

argument_problems(true, true, []).
argument_problems(false, true, [wrong_type(awareness_date)]).
argument_problems(true, false, [wrong_type(awareness_hour)]).
argument_problems(false, false, [wrong_type(awareness_date), wrong_type(awareness_hour)]).

integer_t(Term, Truth) :-
    aggregate_all(count, integer(Term), Count),
    count_truth(Count, Truth).

count_truth(0, false).
count_truth(1, true).

awareness_hour_t(AwarenessHour, Truth) :-
    integer_t(AwarenessHour, IsInteger),
    hour_range_t(IsInteger, AwarenessHour, Truth).

hour_range_t(false, _, false).
hour_range_t(true, AwarenessHour, true) :-
    AwarenessHour #>= 0,
    AwarenessHour #< 24.
hour_range_t(true, AwarenessHour, false) :-
    AwarenessHour #< 0.
hour_range_t(true, AwarenessHour, false) :-
    AwarenessHour #> 23.

awareness_date_t(Aware, false) :-
    var(Aware).
awareness_date_t(Aware, Truth) :-
    nonvar(Aware),
    Aware = date(Year, Month, Day),
    integer_t(Year, YearInteger),
    integer_t(Month, MonthInteger),
    integer_t(Day, DayInteger),
    truth_and(YearInteger, MonthInteger, YearMonthInteger),
    truth_and(YearMonthInteger, DayInteger, AllIntegers),
    date_fields_t(AllIntegers, Year, Month, Day, Truth).
awareness_date_t(Aware, false) :-
    nonvar(Aware),
    Aware \= date(_, _, _).

date_fields_t(false, _, _, _, false).
date_fields_t(true, Year, Month, Day, Truth) :-
    year_t(Year, YearInRange),
    month_t(Month, MonthInRange),
    truth_and(YearInRange, MonthInRange, YearMonthInRange),
    day_t(YearMonthInRange, Year, Month, Day, Truth).

year_t(Year, true) :-
    Year #>= 1,
    Year #< 10000.
year_t(Year, false) :-
    Year #< 1.
year_t(Year, false) :-
    Year #> 9999.

month_t(Month, true) :-
    Month #>= 1,
    Month #< 13.
month_t(Month, false) :-
    Month #< 1.
month_t(Month, false) :-
    Month #> 12.

day_t(false, _, _, _, false).
day_t(true, Year, Month, Day, Truth) :-
    days_in_month(Year, Month, LastDay),
    day_range_t(Day, LastDay, RealDay),
    representable_t(RealDay, Year, Month, Day, Truth).

day_range_t(Day, LastDay, true) :-
    Day #>= 1,
    Day #=< LastDay.
day_range_t(Day, _, false) :-
    Day #< 1.
day_range_t(Day, LastDay, false) :-
    Day #> LastDay.

representable_t(false, _, _, _, false).
representable_t(true, Year, _, _, true) :-
    Year #< 9999.
representable_t(true, 9999, Month, _, true) :-
    Month #< 12.
representable_t(true, 9999, 12, Day, true) :-
    Day #< 29.
representable_t(true, 9999, 12, Day, false) :-
    Day #>= 29.

days_in_month(Year, 2, 29) :-
    leap_year_t(Year, true).
days_in_month(Year, 2, 28) :-
    leap_year_t(Year, false).
days_in_month(_, Month, 31) :-
    member(Month, [1, 3, 5, 7, 8, 10, 12]).
days_in_month(_, Month, 30) :-
    member(Month, [4, 6, 9, 11]).

leap_year_t(Year, true) :-
    Year mod 400 #= 0.
leap_year_t(Year, false) :-
    Year mod 400 #\= 0,
    Year mod 100 #= 0.
leap_year_t(Year, true) :-
    Year mod 100 #\= 0,
    Year mod 4 #= 0.
leap_year_t(Year, false) :-
    Year mod 4 #\= 0.

decide_adgm_dpr_breach_notification(Profile, adgm_dpr_breach_notification_verdict(notification_duties_due, Citations)) :-
    adgm_breach_notifications_due(Profile, duties_due(_), Citations).
decide_adgm_dpr_breach_notification(Profile, adgm_dpr_breach_notification_verdict(no_duty, Citations)) :-
    adgm_breach_notifications_due(Profile, none_required, Citations).
decide_adgm_dpr_breach_notification(Profile, adgm_dpr_breach_notification_verdict(outside_regulations, Citations)) :-
    adgm_breach_notifications_due(Profile, needs_legal_review(not_governed_here(Citations), _), _).
decide_adgm_dpr_breach_notification(Profile, adgm_dpr_breach_notification_verdict(referred_to_lawyer, [Citation])) :-
    adgm_breach_notifications_due(Profile, needs_legal_review(open_textured(_, Citation), _), _).
decide_adgm_dpr_breach_notification(Profile, adgm_dpr_breach_notification_verdict(information_missing, Citations)) :-
    adgm_breach_notifications_due(Profile, indeterminate(_), Citations).
decide_adgm_dpr_breach_notification(Profile, adgm_dpr_breach_notification_verdict(malformed_profile, Citations)) :-
    adgm_breach_notifications_due(Profile, input_problems(_), Citations).

adgm_dpr_breach_notification_status(Profile, Status) :-
    decide_adgm_dpr_breach_notification(Profile, adgm_dpr_breach_notification_verdict(Status, _Citations)).

adgm_dpr_breach_notification_checklist(Profile, Items) :-
    adgm_dpr_breach_notification_input_problems(Profile, []),
    checklist_rows(Rows),
    maplist(checklist_item(Profile), Rows, Items).
adgm_dpr_breach_notification_checklist(Profile, []) :-
    adgm_dpr_breach_notification_input_problems(Profile, [_|_]).

checklist_item(Profile, checklist_row(Key, Citation), item(Key, Status, Citation)) :-
    key_state(Profile, Key, State),
    condition_status(State, Key, Status).

condition_status(absent, Key, unknown([Key])).
condition_status(given(true), _, met).
condition_status(given(false), Key, unmet(Key)).
condition_status(given(unsure), Key, unknown([Key])).
condition_status(given(controller), _, met).
condition_status(given(processor), _, met).

adgm_dpr_breach_notification_decision_resolvable(Profile) :-
    decide_adgm_dpr_breach_notification(Profile, _Verdict).

in_scope_profile([attribute(processing_within_material_scope, true), attribute(processing_for_personal_household_or_criminal_law_purposes, false), attribute(processing_in_context_of_adgm_establishment, true), attribute(personal_data_breach, true)]).

test(the_period_row_carries_its_citation) :-
    statutory_period(commissioner_notification_hours, cite(adgm_dpr_2021_s_32_1)).
test(every_deferred_row_is_recorded) :-
    findall(Key, deferred_row(_, cite(Key)), Keys),
    Keys == [adgm_dpr_2021_s_3_2, adgm_dpr_2021_s_3_3, adgm_dpr_2021_s_3_4, adgm_dpr_2021_s_33_2, adgm_dpr_2021_s_33_4, adgm_dpr_2021_s_62_1_def_dataprotectionofficer],
    implements(adgm_dpr_2021_s_3_2),
    implements(adgm_dpr_2021_s_3_3),
    implements(adgm_dpr_2021_s_3_4),
    implements(adgm_dpr_2021_s_33_2),
    implements(adgm_dpr_2021_s_33_4),
    implements(adgm_dpr_2021_s_62_1_def_dataprotectionofficer).
test(a_processor_notifies_the_controller) :-
    in_scope_profile(Base),
    append(Base, [attribute(actor_role, processor)], Profile),
    findall(Result - Citations, adgm_breach_notifications_due(Profile, Result, Citations), Answers),
    Answers == [duties_due([processor_notifies_controller]) - [cite(adgm_dpr_2021_s_32_2)]].
test(no_establishment_is_not_governed_here) :-
    adgm_breach_notifications_due([attribute(processing_within_material_scope, true), attribute(processing_for_personal_household_or_criminal_law_purposes, false), attribute(processing_in_context_of_adgm_establishment, false)], Result, []),
    Result == needs_legal_review(not_governed_here([cite(adgm_dpr_2021_s_3_1)]), [inputs_relied_on([processing_in_context_of_adgm_establishment - false])]).
test(an_earlier_absent_scope_key_is_asked_first) :-
    adgm_breach_notifications_due([attribute(processing_in_context_of_adgm_establishment, false)], indeterminate([processing_within_material_scope]), []).
test(an_unsure_scope_key_before_an_out_value_is_referred) :-
    adgm_breach_notifications_due([attribute(processing_within_material_scope, unsure), attribute(processing_for_personal_household_or_criminal_law_purposes, true)], Result, []),
    Result == needs_legal_review(open_textured(processing_within_material_scope, cite(adgm_dpr_2021_s_2_1)), [inputs_relied_on([processing_within_material_scope - unsure])]).
test(no_breach_needs_nothing) :-
    adgm_breach_notifications_due([attribute(processing_within_material_scope, true), attribute(processing_for_personal_household_or_criminal_law_purposes, false), attribute(processing_in_context_of_adgm_establishment, true), attribute(personal_data_breach, false)], none_required, _).
test(an_unlikely_risk_leaves_documentation) :-
    in_scope_profile(Base),
    append(Base, [attribute(actor_role, controller), attribute(breach_unlikely_to_result_in_risk, true)], Profile),
    adgm_breach_notifications_due(Profile, duties_due([controller_documents_breach]), [cite(adgm_dpr_2021_s_32_1), cite(adgm_dpr_2021_s_32_5)]).
test(disproportionate_effort_gives_a_public_communication) :-
    in_scope_profile(Base),
    append(Base, [attribute(actor_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, true), attribute(protection_measures_applied_to_affected_data, false), attribute(subsequent_measures_make_high_risk_unlikely, false), attribute(communication_involves_disproportionate_effort, true)], Profile),
    findall(Result, adgm_breach_notifications_due(Profile, Result, _), Results),
    Results == [duties_due([controller_notifies_commissioner, controller_documents_breach, public_communication_instead])].
test(a_high_risk_gives_the_communication) :-
    in_scope_profile(Base),
    append(Base, [attribute(actor_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, true), attribute(protection_measures_applied_to_affected_data, false), attribute(subsequent_measures_make_high_risk_unlikely, false), attribute(communication_involves_disproportionate_effort, false)], Profile),
    adgm_breach_notifications_due(Profile, duties_due([controller_notifies_commissioner, controller_documents_breach, controller_communicates_to_data_subject]), _).
test(the_protection_condition_is_asked_first) :-
    in_scope_profile(Base),
    append(Base, [attribute(actor_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, true)], Profile),
    adgm_breach_notifications_due(Profile, indeterminate([protection_measures_applied_to_affected_data]), []).
test(the_effort_condition_is_asked_last) :-
    in_scope_profile(Base),
    append(Base, [attribute(actor_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, true), attribute(protection_measures_applied_to_affected_data, false), attribute(subsequent_measures_make_high_risk_unlikely, false)], Profile),
    adgm_breach_notifications_due(Profile, indeterminate([communication_involves_disproportionate_effort]), []).
test(encryption_settles_without_high_risk) :-
    in_scope_profile(Base),
    append(Base, [attribute(actor_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(protection_measures_applied_to_affected_data, true)], Profile),
    adgm_breach_notifications_due(Profile, duties_due([controller_notifies_commissioner, controller_documents_breach]), _).
test(an_unsure_breach_is_referred_for_a_processor) :-
    adgm_breach_notifications_due([attribute(processing_within_material_scope, true), attribute(processing_for_personal_household_or_criminal_law_purposes, false), attribute(processing_in_context_of_adgm_establishment, true), attribute(personal_data_breach, unsure), attribute(actor_role, processor)], needs_legal_review(open_textured(personal_data_breach, cite(adgm_dpr_2021_s_62_1_def_personaldatabreach)), _), []).
test(a_missing_high_risk_comes_before_a_referral) :-
    adgm_breach_notifications_due([attribute(processing_within_material_scope, unsure), attribute(processing_for_personal_household_or_criminal_law_purposes, false), attribute(processing_in_context_of_adgm_establishment, true), attribute(personal_data_breach, true), attribute(actor_role, controller), attribute(breach_unlikely_to_result_in_risk, false)], indeterminate([breach_likely_to_result_in_high_risk]), []).
test(an_unknown_key_is_an_input_problem) :-
    adgm_breach_notifications_due([attribute(colour, blue)], input_problems([unknown_key(colour)]), []).
test(within_72_hours_is_met) :-
    findall(Result, adgm_breach_commissioner_timing([attribute(notified_without_undue_delay, true), attribute(hours_from_awareness_to_notification, 72)], Result, [cite(adgm_dpr_2021_s_32_1)]), Results),
    Results == [timing_met(within_72_hours)].
test(later_with_reasons_where_not_feasible_is_met) :-
    adgm_breach_commissioner_timing([attribute(notified_without_undue_delay, true), attribute(hours_from_awareness_to_notification, 73), attribute(notification_within_72_hours_feasible, false), attribute(notification_accompanied_by_reasons_for_delay, true)], timing_met(later_than_72_hours_with_reasons), _).
test(every_failure_is_named_in_order) :-
    adgm_breach_commissioner_timing([attribute(notified_without_undue_delay, false), attribute(hours_from_awareness_to_notification, 80), attribute(notification_within_72_hours_feasible, true), attribute(notification_accompanied_by_reasons_for_delay, false)], timing_not_met([undue_delay, later_than_72_hours_although_feasible, no_reasons_for_delay]), _).
test(undue_delay_settles_without_hours) :-
    adgm_breach_commissioner_timing([attribute(notified_without_undue_delay, false), attribute(notification_within_72_hours_feasible, false), attribute(notification_accompanied_by_reasons_for_delay, true)], timing_not_met([undue_delay]), [cite(adgm_dpr_2021_s_32_1)]).
test(the_hours_are_asked_for) :-
    adgm_breach_commissioner_timing([attribute(notified_without_undue_delay, true)], indeterminate([hours_from_awareness_to_notification]), []).
test(all_four_items_is_complete) :-
    adgm_breach_notice_content([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures, true)], complete, _).
test(the_first_missing_item_is_named) :-
    adgm_breach_notice_content([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_contact_point, false)], missing_item(item_b_contact_point), [cite(adgm_dpr_2021_s_32_3), cite(adgm_dpr_2021_s_32_3_b)]).
test(an_absent_earlier_item_is_asked_first) :-
    adgm_breach_notice_content([attribute(notification_gives_contact_point, false)], indeterminate([notification_describes_nature_of_breach]), []).
test(the_mark_is_the_end_of_the_hour_three_days_on) :-
    findall(PeriodEnd, adgm_breach_commissioner_period_end(date(2026, 12, 1), 10, PeriodEnd), PeriodEnds),
    PeriodEnds == [period_end(date(2026, 12, 4), 11)].
test(the_mark_crosses_a_leap_day) :-
    adgm_breach_commissioner_period_end(date(2024, 2, 27), 23, period_end(date(2024, 3, 1), 24)).
test(the_other_reading_starts_the_hour) :-
    notification_period_end_other_reading(date(2026, 12, 1), 10, drafters_reading(start_of_hour), period_end(date(2026, 12, 4), 10)).
test(the_other_reading_at_midnight_ends_the_second_day) :-
    notification_period_end_other_reading(date(2026, 12, 1), 0, drafters_reading(start_of_hour), period_end(date(2026, 12, 3), 24)).
test(the_last_representable_day_gives_a_mark) :-
    adgm_breach_commissioner_period_end(date(9999, 12, 28), 0, period_end(date(9999, 12, 31), 1)).
test(the_end_of_the_range_is_refused) :-
    notification_period_end_other_reading(date(9999, 12, 29), 0, drafters_reading(start_of_hour), input_problems([wrong_type(awareness_date)])).
test(both_bad_arguments_are_named_in_order) :-
    adgm_breach_commissioner_period_end(not_a_day, 24, input_problems([wrong_type(awareness_date), wrong_type(awareness_hour)])).
test(an_unbound_hour_is_wrong_type) :-
    adgm_breach_commissioner_period_end(date(2026, 12, 1), _, input_problems([wrong_type(awareness_hour)])).
test(the_facade_reports_duties) :-
    in_scope_profile(Base),
    append(Base, [attribute(actor_role, processor)], Profile),
    adgm_dpr_breach_notification_status(Profile, notification_duties_due).
test(the_checklist_cites_every_row) :-
    in_scope_profile(Profile),
    adgm_dpr_breach_notification_checklist(Profile, Items),
    length(Items, 10).

test(no_breach_is_not_a_duty, fail) :-
    adgm_breach_notifications_due([attribute(processing_within_material_scope, true), attribute(processing_for_personal_household_or_criminal_law_purposes, false), attribute(processing_in_context_of_adgm_establishment, true), attribute(personal_data_breach, false)], duties_due(_), _).
