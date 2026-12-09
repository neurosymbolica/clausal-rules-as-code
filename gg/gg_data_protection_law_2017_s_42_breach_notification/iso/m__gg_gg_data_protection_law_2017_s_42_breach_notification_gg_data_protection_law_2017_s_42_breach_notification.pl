% SPDX-License-Identifier: EUPL-1.2
:- module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_gg_data_protection_law_2017_s_42_breach_notification, [decide_gg_data_protection_law_2017_s_42_breach_notification/2, gg_data_protection_law_2017_s_42_breach_notification_status/2, gg_data_protection_law_2017_s_42_breach_notification_checklist/2, gg_data_protection_law_2017_s_42_breach_notification_decision_resolvable/1, gg_data_protection_law_2017_s_42_breach_notification_status_values/1, gg_breach_notifications_due/3, gg_breach_authority_notice_time_and_form/3, gg_breach_authority_notice_content/3, gg_breach_authority_notice_period_end/3, notification_period_end_other_reading/4, notification_position/3, reporting_obligation/3, none_required/0, not_a_personal_data_breach/0, processor_notifies_controller/0, controller_notifies_authority/0, controller_keeps_written_record/0, controller_notifies_data_subject/0, controller_publishes_notice_or_equivalent_step/0, within_72_hours/0, later_than_72_hours_not_practicable/0, not_in_writing/0, not_as_soon_as_practicable/0, later_than_72_hours_although_practicable/0, after_72_hours/0, complete/0, item_a_nature_of_breach/0, item_b_contact_point/0, item_c_likely_consequences/0, item_d_measures_taken_or_proposed/0, item_e_reasons_for_delay/0, start_of_hour/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(clausal_datetime, [timedelta/3, date_add/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(deadline_lib, [month_last_day/3]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_kernel, [gg_data_protection_law_2017_s_42_breach_notification_input_problems/2]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_citations, [implements/1]).

statutory_period(notice_period_hours, cite(gg_dp_law_2017_s_42_p_2_b)).
statutory_period(notice_period_hours, cite(gg_dp_law_2017_s_42_p_3_e)).

last_countable_awareness_date(date(9999, 12, 28)).

duty_row(processor_notifies_controller, cite(gg_dp_law_2017_s_42_p_1)).
duty_row(controller_notifies_authority, cite(gg_dp_law_2017_s_42_p_2)).
duty_row(controller_keeps_written_record, cite(gg_dp_law_2017_s_42_p_6)).
duty_row(controller_notifies_data_subject, cite(gg_dp_law_2017_s_43_p_1)).
duty_row(controller_publishes_notice_or_equivalent_step, cite(gg_dp_law_2017_s_43_p_5)).

referral_row(personal_data_breach_occurred, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)).
referral_row(personal_data_breach, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)).
referral_row(breach_unlikely_to_result_in_any_risk_to_significant_interests, cite(gg_dp_law_2017_s_42_p_5)).
referral_row(breach_likely_to_pose_high_risk_to_significant_interests, cite(gg_dp_law_2017_s_43_p_1)).
referral_row(appropriate_protection_measures_applied_to_affected_data, cite(gg_dp_law_2017_s_43_p_3_a)).
referral_row(subsequent_measures_ensure_high_risk_no_longer_likely, cite(gg_dp_law_2017_s_43_p_3_b)).
referral_row(communication_would_involve_disproportionate_effort, cite(gg_dp_law_2017_s_43_p_3_c)).
referral_row(notification_made_as_soon_as_practicable, cite(gg_dp_law_2017_s_42_p_2_a)).
referral_row(notification_within_72_hours_practicable, cite(gg_dp_law_2017_s_42_p_2_b)).

none_required.

not_a_personal_data_breach.

processor_notifies_controller.

controller_notifies_authority.

controller_keeps_written_record.

controller_notifies_data_subject.

controller_publishes_notice_or_equivalent_step.

within_72_hours.

later_than_72_hours_not_practicable.

not_in_writing.

not_as_soon_as_practicable.

later_than_72_hours_although_practicable.

after_72_hours.

complete.

item_a_nature_of_breach.

item_b_contact_point.

item_c_likely_consequences.

item_d_measures_taken_or_proposed.

item_e_reasons_for_delay.

start_of_hour.

ladder_step(notifications_due, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach), [breach - [false]], final(none_required, [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach), cite(gg_dp_law_2017_s_42_p_1), cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6), cite(gg_dp_law_2017_s_43_p_1)])).
ladder_step(notifications_due, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach), [breach - [absent]], missing(personal_data_breach)).
ladder_step(notifications_due, cite(gg_dp_law_2017_s_111_p_1_def_controller), [role - [absent]], missing(party_role)).
ladder_step(notifications_due, cite(gg_dp_law_2017_s_42_p_1), [role - [processor], breach - [unsure]], refer(personal_data_breach)).
ladder_step(notifications_due, cite(gg_dp_law_2017_s_42_p_1), [role - [processor]], final(duties_due([processor_notifies_controller]), [cite(gg_dp_law_2017_s_42_p_1), cite(gg_dp_law_2017_s_42_p_1_a), cite(gg_dp_law_2017_s_42_p_1_b)])).
ladder_step(notifications_due, cite(gg_dp_law_2017_s_42_p_5), [unlikely_risk - [absent]], missing(breach_unlikely_to_result_in_any_risk_to_significant_interests)).
ladder_step(notifications_due, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach), [unlikely_risk - [true], breach - [unsure]], refer(personal_data_breach)).
ladder_step(notifications_due, cite(gg_dp_law_2017_s_42_p_5), [unlikely_risk - [true]], final(duties_due([controller_keeps_written_record]), [cite(gg_dp_law_2017_s_42_p_6), cite(gg_dp_law_2017_s_42_p_5)])).
ladder_step(notifications_due, cite(gg_dp_law_2017_s_43_p_1), [high_risk - [absent], high_risk_idle - [false]], missing(breach_likely_to_pose_high_risk_to_significant_interests)).
ladder_step(notifications_due, cite(gg_dp_law_2017_s_43_p_3_c), [high_risk - [true, unsure], disproportionate_effort - [absent]], missing(communication_would_involve_disproportionate_effort)).
ladder_step(notifications_due, cite(gg_dp_law_2017_s_43_p_3_a), [high_risk - [true, unsure], disproportionate_effort - [absent, false, unsure], protection_measures - [absent], subsequent_measures - [absent, false, unsure]], missing(appropriate_protection_measures_applied_to_affected_data)).
ladder_step(notifications_due, cite(gg_dp_law_2017_s_43_p_3_b), [high_risk - [true, unsure], disproportionate_effort - [absent, false, unsure], subsequent_measures - [absent], protection_measures - [absent, false, unsure]], missing(subsequent_measures_ensure_high_risk_no_longer_likely)).
ladder_step(notifications_due, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach), [breach - [unsure]], refer(personal_data_breach)).
ladder_step(notifications_due, cite(gg_dp_law_2017_s_42_p_5), [unlikely_risk - [unsure]], refer(breach_unlikely_to_result_in_any_risk_to_significant_interests)).
ladder_step(notifications_due, cite(gg_dp_law_2017_s_43_p_1), [high_risk - [unsure], high_risk_idle - [false]], refer(breach_likely_to_pose_high_risk_to_significant_interests)).
ladder_step(notifications_due, cite(gg_dp_law_2017_s_43_p_3_a), [high_risk - [true], disproportionate_effort - [absent, false, unsure], protection_measures - [unsure], subsequent_measures - [absent, false, unsure]], refer(appropriate_protection_measures_applied_to_affected_data)).
ladder_step(notifications_due, cite(gg_dp_law_2017_s_43_p_3_b), [high_risk - [true], disproportionate_effort - [absent, false, unsure], protection_measures - [false], subsequent_measures - [unsure]], refer(subsequent_measures_ensure_high_risk_no_longer_likely)).
ladder_step(notifications_due, cite(gg_dp_law_2017_s_43_p_3_c), [high_risk - [true], disproportionate_effort - [unsure]], refer(communication_would_involve_disproportionate_effort)).
ladder_step(notifications_due, cite(gg_dp_law_2017_s_43_p_5), [high_risk - [true], disproportionate_effort - [true]], final(duties_due([controller_notifies_authority, controller_keeps_written_record, controller_publishes_notice_or_equivalent_step]), [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6), cite(gg_dp_law_2017_s_43_p_3), cite(gg_dp_law_2017_s_43_p_3_c), cite(gg_dp_law_2017_s_43_p_5)])).
ladder_step(notifications_due, cite(gg_dp_law_2017_s_43_p_1), [high_risk - [true], disproportionate_effort - [false], protection_measures - [false], subsequent_measures - [false]], final(duties_due([controller_notifies_authority, controller_keeps_written_record, controller_notifies_data_subject]), [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6), cite(gg_dp_law_2017_s_43_p_1)])).
ladder_step(notifications_due, cite(gg_dp_law_2017_s_42_p_2), [], final(duties_due([controller_notifies_authority, controller_keeps_written_record]), [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6)])).
ladder_step(notice_time_and_form, cite(gg_dp_law_2017_s_42_p_2), [writing - [absent]], missing(notification_given_in_writing)).
ladder_step(notice_time_and_form, cite(gg_dp_law_2017_s_42_p_2_a), [as_soon_as_practicable - [absent]], missing(notification_made_as_soon_as_practicable)).
ladder_step(notice_time_and_form, cite(gg_dp_law_2017_s_42_p_2_a), [hours - [absent], practicable_within_period - [false], writing - [false], as_soon_as_practicable - [unsure]], refer(notification_made_as_soon_as_practicable)).
ladder_step(notice_time_and_form, cite(gg_dp_law_2017_s_42_p_2), [hours - [absent], practicable_within_period - [false], writing - [false]], not_met_failures([cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_2_a), cite(gg_dp_law_2017_s_42_p_2_b)])).
ladder_step(notice_time_and_form, cite(gg_dp_law_2017_s_42_p_2_a), [hours - [absent], practicable_within_period - [false], as_soon_as_practicable - [false]], not_met_failures([cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_2_a), cite(gg_dp_law_2017_s_42_p_2_b)])).
ladder_step(notice_time_and_form, cite(gg_dp_law_2017_s_42_p_2_b), [hours - [absent]], missing(hours_from_awareness_to_notification)).
ladder_step(notice_time_and_form, cite(gg_dp_law_2017_s_42_p_2_a), [hours - [within], as_soon_as_practicable - [unsure]], refer(notification_made_as_soon_as_practicable)).
ladder_step(notice_time_and_form, cite(gg_dp_law_2017_s_42_p_2), [hours - [within], writing - [true], as_soon_as_practicable - [true]], final(notice_requirements_met(within_72_hours), [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_2_a), cite(gg_dp_law_2017_s_42_p_2_b)])).
ladder_step(notice_time_and_form, cite(gg_dp_law_2017_s_42_p_2), [hours - [within]], not_met_failures([cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_2_a), cite(gg_dp_law_2017_s_42_p_2_b)])).
ladder_step(notice_time_and_form, cite(gg_dp_law_2017_s_42_p_2_b), [hours - [later], practicable_within_period - [absent]], missing(notification_within_72_hours_practicable)).
ladder_step(notice_time_and_form, cite(gg_dp_law_2017_s_42_p_2_a), [hours - [later], as_soon_as_practicable - [unsure]], refer(notification_made_as_soon_as_practicable)).
ladder_step(notice_time_and_form, cite(gg_dp_law_2017_s_42_p_2_b), [hours - [later], practicable_within_period - [unsure]], refer(notification_within_72_hours_practicable)).
ladder_step(notice_time_and_form, cite(gg_dp_law_2017_s_42_p_2_b), [hours - [later], writing - [true], as_soon_as_practicable - [true], practicable_within_period - [false]], final(notice_requirements_met(later_than_72_hours_not_practicable), [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_2_a), cite(gg_dp_law_2017_s_42_p_2_b)])).
ladder_step(notice_time_and_form, cite(gg_dp_law_2017_s_42_p_2_b), [hours - [later]], not_met_failures([cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_2_a), cite(gg_dp_law_2017_s_42_p_2_b)])).
ladder_step(notice_content, cite(gg_dp_law_2017_s_42_p_3_a), [nature - [false]], final(missing_item(item_a_nature_of_breach), [cite(gg_dp_law_2017_s_42_p_3), cite(gg_dp_law_2017_s_42_p_3_a)])).
ladder_step(notice_content, cite(gg_dp_law_2017_s_42_p_3_a), [nature - [absent]], missing(notification_describes_nature_of_breach)).
ladder_step(notice_content, cite(gg_dp_law_2017_s_42_p_3_b), [contact_point - [false]], final(missing_item(item_b_contact_point), [cite(gg_dp_law_2017_s_42_p_3), cite(gg_dp_law_2017_s_42_p_3_b)])).
ladder_step(notice_content, cite(gg_dp_law_2017_s_42_p_3_b), [contact_point - [absent]], missing(notification_gives_contact_point)).
ladder_step(notice_content, cite(gg_dp_law_2017_s_42_p_3_c), [likely_consequences - [false]], final(missing_item(item_c_likely_consequences), [cite(gg_dp_law_2017_s_42_p_3), cite(gg_dp_law_2017_s_42_p_3_c)])).
ladder_step(notice_content, cite(gg_dp_law_2017_s_42_p_3_c), [likely_consequences - [absent]], missing(notification_describes_likely_consequences)).
ladder_step(notice_content, cite(gg_dp_law_2017_s_42_p_3_d), [measures - [false]], final(missing_item(item_d_measures_taken_or_proposed), [cite(gg_dp_law_2017_s_42_p_3), cite(gg_dp_law_2017_s_42_p_3_d)])).
ladder_step(notice_content, cite(gg_dp_law_2017_s_42_p_3_d), [measures - [absent]], missing(notification_describes_measures_taken_or_proposed)).
ladder_step(notice_content, cite(gg_dp_law_2017_s_42_p_3_e), [reasons_for_delay - [true]], final(complete, [cite(gg_dp_law_2017_s_42_p_3), cite(gg_dp_law_2017_s_42_p_3_a), cite(gg_dp_law_2017_s_42_p_3_b), cite(gg_dp_law_2017_s_42_p_3_c), cite(gg_dp_law_2017_s_42_p_3_d), cite(gg_dp_law_2017_s_42_p_3_e), cite(gg_dp_law_2017_s_42_p_4)])).
ladder_step(notice_content, cite(gg_dp_law_2017_s_42_p_3_e), [hours - [absent]], missing(hours_from_awareness_to_notification)).
ladder_step(notice_content, cite(gg_dp_law_2017_s_42_p_3_e), [hours - [within]], final(complete, [cite(gg_dp_law_2017_s_42_p_3), cite(gg_dp_law_2017_s_42_p_3_a), cite(gg_dp_law_2017_s_42_p_3_b), cite(gg_dp_law_2017_s_42_p_3_c), cite(gg_dp_law_2017_s_42_p_3_d), cite(gg_dp_law_2017_s_42_p_3_e), cite(gg_dp_law_2017_s_42_p_4)])).
ladder_step(notice_content, cite(gg_dp_law_2017_s_42_p_3_e), [reasons_for_delay - [absent]], missing(notification_explains_reasons_for_delay)).
ladder_step(notice_content, cite(gg_dp_law_2017_s_42_p_3_e), [], final(missing_item(item_e_reasons_for_delay), [cite(gg_dp_law_2017_s_42_p_3), cite(gg_dp_law_2017_s_42_p_3_e)])).
ladder_step(reporting, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach), [breach - [false]], final(none_required, [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach), cite(gg_dp_law_2017_s_42_p_1), cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6)])).
ladder_step(reporting, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach), [breach - [absent]], missing(personal_data_breach)).
ladder_step(reporting, cite(gg_dp_law_2017_s_111_p_1_def_processor), [role - [absent]], missing(party_role)).
ladder_step(reporting, cite(gg_dp_law_2017_s_42_p_1), [role - [processor], breach - [unsure]], refer(personal_data_breach)).
ladder_step(reporting, cite(gg_dp_law_2017_s_42_p_1), [role - [processor]], final(duties_due([processor_notifies_controller]), [cite(gg_dp_law_2017_s_42_p_1), cite(gg_dp_law_2017_s_42_p_1_a), cite(gg_dp_law_2017_s_42_p_1_b)])).
ladder_step(reporting, cite(gg_dp_law_2017_s_42_p_5), [unlikely_risk - [absent]], missing(breach_unlikely_to_result_in_any_risk_to_significant_interests)).
ladder_step(reporting, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach), [breach - [unsure]], refer(personal_data_breach)).
ladder_step(reporting, cite(gg_dp_law_2017_s_42_p_5), [unlikely_risk - [unsure]], refer(breach_unlikely_to_result_in_any_risk_to_significant_interests)).
ladder_step(reporting, cite(gg_dp_law_2017_s_42_p_5), [unlikely_risk - [true]], final(duties_due([controller_keeps_written_record]), [cite(gg_dp_law_2017_s_42_p_6), cite(gg_dp_law_2017_s_42_p_5)])).
ladder_step(reporting, cite(gg_dp_law_2017_s_42_p_2), [], final(duties_due([controller_notifies_authority, controller_keeps_written_record]), [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6)])).

gg_breach_notifications_due(Profile, Result, Citations) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems(Profile, Problems),
    checked_answer(Problems, notifications_ladder, Profile, Result, Citations).

gg_breach_authority_notice_time_and_form(Profile, Result, Citations) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems(Profile, Problems),
    checked_answer(Problems, time_and_form_ladder, Profile, Result, Citations).

gg_breach_authority_notice_content(Profile, Result, Citations) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems(Profile, Problems),
    checked_answer(Problems, content_ladder, Profile, Result, Citations).

reporting_obligation(Profile, Obligation, Citations) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems(Profile, Problems),
    checked_answer(Problems, reporting_ladder, Profile, Obligation, Citations).

checked_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
checked_answer([], Ladder, Profile, Result, Citations) :-
    key_value(Profile, personal_data_breach_occurred, SharedBreach),
    shared_breach_answer(SharedBreach, Ladder, Profile, Result, Citations).

shared_breach_answer(false, _, _, not_a_personal_data_breach, [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)]) :-
    implements(gg_dp_law_2017_s_111_p_1_def_personaldatabreach).
shared_breach_answer(absent, Ladder, Profile, Result, Citations) :-
    call(Ladder, Profile, Result, Citations).
shared_breach_answer(true, Ladder, Profile, Result, Citations) :-
    call(Ladder, Profile, Result, Citations).
shared_breach_answer(unsure, Ladder, Profile, Result, []) :-
    call(Ladder, Profile, LadderResult, _LadderCitations),
    outcome_kind(LadderResult, OutcomeKind),
    unsure_shared_answer(OutcomeKind, LadderResult, Result).

unsure_shared_answer(missing_key, LadderResult, LadderResult).
unsure_shared_answer(settled_or_referred, _, needs_legal_review(open_textured(personal_data_breach_occurred, Citation), [inputs_relied_on([personal_data_breach_occurred - unsure])])) :-
    implements(gg_dp_law_2017_s_111_p_1_def_personaldatabreach),
    referral_row(personal_data_breach_occurred, Citation).

outcome_kind(indeterminate(_), missing_key).
outcome_kind(needs_legal_review(_, _), settled_or_referred).
outcome_kind(none_required, settled_or_referred).
outcome_kind(duties_due(_), settled_or_referred).
outcome_kind(notice_requirements_met(_), settled_or_referred).
outcome_kind(notice_requirements_not_met(_), settled_or_referred).
outcome_kind(complete, settled_or_referred).
outcome_kind(missing_item(_), settled_or_referred).

notifications_ladder(Profile, Result, Citations) :-
    implements(gg_dp_law_2017_s_43_p_1),
    key_value(Profile, personal_data_breach, Breach),
    key_value(Profile, party_role, PartyRole),
    key_value(Profile, breach_unlikely_to_result_in_any_risk_to_significant_interests, UnlikelyRisk),
    key_value(Profile, breach_likely_to_pose_high_risk_to_significant_interests, HighRisk),
    key_value(Profile, appropriate_protection_measures_applied_to_affected_data, ProtectionMeasures),
    key_value(Profile, subsequent_measures_ensure_high_risk_no_longer_likely, SubsequentMeasures),
    key_value(Profile, communication_would_involve_disproportionate_effort, DisproportionateEffort),
    high_risk_idle(DisproportionateEffort, ProtectionMeasures, SubsequentMeasures, HighRiskIdle),
    ladder_answer(notifications_due, [breach - Breach, role - PartyRole, unlikely_risk - UnlikelyRisk, high_risk - HighRisk, protection_measures - ProtectionMeasures, subsequent_measures - SubsequentMeasures, disproportionate_effort - DisproportionateEffort, high_risk_idle - HighRiskIdle], Result, Citations).

time_and_form_ladder(Profile, Result, Citations) :-
    implements(gg_dp_law_2017_s_42_p_2),
    key_value(Profile, notification_given_in_writing, Writing),
    key_value(Profile, notification_made_as_soon_as_practicable, AsSoonAsPracticable),
    key_value(Profile, hours_from_awareness_to_notification, HoursCount),
    key_value(Profile, notification_within_72_hours_practicable, PracticableWithinPeriod),
    hours_band(HoursCount, HoursBand),
    ladder_answer(notice_time_and_form, [writing - Writing, as_soon_as_practicable - AsSoonAsPracticable, hours - HoursBand, practicable_within_period - PracticableWithinPeriod], Result, Citations).

content_ladder(Profile, Result, Citations) :-
    implements(gg_dp_law_2017_s_42_p_3),
    key_value(Profile, notification_describes_nature_of_breach, Nature),
    key_value(Profile, notification_gives_contact_point, ContactPoint),
    key_value(Profile, notification_describes_likely_consequences, LikelyConsequences),
    key_value(Profile, notification_describes_measures_taken_or_proposed, Measures),
    key_value(Profile, notification_explains_reasons_for_delay, ReasonsForDelay),
    key_value(Profile, hours_from_awareness_to_notification, HoursCount),
    hours_band(HoursCount, HoursBand),
    ladder_answer(notice_content, [nature - Nature, contact_point - ContactPoint, likely_consequences - LikelyConsequences, measures - Measures, reasons_for_delay - ReasonsForDelay, hours - HoursBand], Result, Citations).

reporting_ladder(Profile, Result, Citations) :-
    implements(gg_dp_law_2017_s_42_p_2),
    key_value(Profile, personal_data_breach, Breach),
    key_value(Profile, party_role, PartyRole),
    key_value(Profile, breach_unlikely_to_result_in_any_risk_to_significant_interests, UnlikelyRisk),
    ladder_answer(reporting, [breach - Breach, role - PartyRole, unlikely_risk - UnlikelyRisk], Result, Citations).

key_value(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).
key_value(Profile, ProfileKey, KeyValue) :-
    profile_has(Profile, ProfileKey),
    profile_get(Profile, ProfileKey, KeyValue).

hours_band(absent, absent).
hours_band(HoursCount, within) :-
    implements(gg_dp_law_2017_s_42_p_2_b),
    integer(HoursCount),
    HoursCount #< 73.
hours_band(HoursCount, later) :-
    implements(gg_dp_law_2017_s_42_p_3_e),
    integer(HoursCount),
    HoursCount #> 72.

high_risk_idle(DisproportionateEffort, ProtectionMeasures, SubsequentMeasures, HighRiskIdle) :-
    implements(gg_dp_law_2017_s_43_p_3),
    memberd_t(DisproportionateEffort, [false], EffortRuledOut),
    memberd_t(ProtectionMeasures, [true], ProtectionMet),
    memberd_t(SubsequentMeasures, [true], SubsequentMet),
    either_true(ProtectionMet, SubsequentMet, ExceptionMet),
    both_true(EffortRuledOut, ExceptionMet, HighRiskIdle).

either_true(true, _, true).
either_true(false, Truth, Truth).

both_true(true, Truth, Truth).
both_true(false, _, false).

ladder_answer(Ladder, Values, Result, Citations) :-
    findall(step(StepConditions, StepOutcome), ladder_step(Ladder, _StepCitation, StepConditions, StepOutcome), Steps),
    first_step(Steps, Values, Outcome),
    resolve_outcome(Outcome, Values, Result, Citations).

first_step([step(Conditions, Outcome)|Steps], Values, Chosen) :-
    conditions_hold_t(Conditions, Values, Holds),
    chosen_step(Holds, Outcome, Steps, Values, Chosen).

chosen_step(true, Outcome, _, _, Outcome).
chosen_step(false, _, Steps, Values, Chosen) :-
    first_step(Steps, Values, Chosen).

conditions_hold_t([], _, true).
conditions_hold_t([ValueName - AllowedValues|Conditions], Values, Truth) :-
    member(ValueName - ActualValue, Values),
    memberd_t(ActualValue, AllowedValues, HoldsHere),
    remaining_conditions_t(HoldsHere, Conditions, Values, Truth).

remaining_conditions_t(false, _, _, false).
remaining_conditions_t(true, Conditions, Values, Truth) :-
    conditions_hold_t(Conditions, Values, Truth).

resolve_outcome(final(Result, Citations), _, Result, Citations).
resolve_outcome(missing(ProfileKey), _, indeterminate([ProfileKey]), []).
resolve_outcome(refer(ProfileKey), _, needs_legal_review(open_textured(ProfileKey, Citation), [inputs_relied_on([ProfileKey - unsure])]), []) :-
    referral_row(ProfileKey, Citation).
resolve_outcome(not_met_failures(Citations), Values, notice_requirements_not_met(Failures), Citations) :-
    notice_failures(Values, Failures).

notice_failures(Values, Failures) :-
    implements(gg_dp_law_2017_s_42_p_2),
    member(writing - Writing, Values),
    member(as_soon_as_practicable - AsSoonAsPracticable, Values),
    member(hours - HoursBand, Values),
    member(practicable_within_period - PracticableWithinPeriod, Values),
    writing_failure(Writing, WritingFailures),
    promptness_failure(AsSoonAsPracticable, PromptnessFailures),
    delay_failure(HoursBand, PracticableWithinPeriod, DelayFailures),
    append([WritingFailures, PromptnessFailures, DelayFailures], Failures).

writing_failure(false, [not_in_writing]).
writing_failure(true, []).

promptness_failure(false, [not_as_soon_as_practicable]).
promptness_failure(true, []).

delay_failure(later, true, [later_than_72_hours_although_practicable]).
delay_failure(later, false, []).
delay_failure(within, _, []).
delay_failure(absent, _, []).

gg_breach_authority_notice_period_end(AwarenessDate, AwarenessHour, PeriodEnd) :-
    period_argument_problems(AwarenessDate, AwarenessHour, Problems),
    own_period_end(Problems, AwarenessDate, AwarenessHour, PeriodEnd).

own_period_end([], AwarenessDate, AwarenessHour, PeriodEnd) :-
    implements(gg_dp_law_2017_s_42_p_2_b),
    implements(eu_reg_1971_1182_art_3_1),
    OffsetHours #= AwarenessHour + 1 + 72,
    period_end_at(AwarenessDate, OffsetHours, PeriodEnd).
own_period_end([Problem|Problems], _, _, input_problems([Problem|Problems])).

notification_period_end_other_reading(AwarenessDate, AwarenessHour, drafters_reading(start_of_hour), PeriodEnd) :-
    period_argument_problems(AwarenessDate, AwarenessHour, Problems),
    other_period_end(Problems, AwarenessDate, AwarenessHour, PeriodEnd).

other_period_end([], AwarenessDate, AwarenessHour, PeriodEnd) :-
    implements(gg_dp_law_2017_s_42_p_2_b),
    OffsetHours #= AwarenessHour + 72,
    period_end_at(AwarenessDate, OffsetHours, PeriodEnd).
other_period_end([Problem|Problems], _, _, input_problems([Problem|Problems])).

period_end_at(AwarenessDate, OffsetHours, period_end(EndDay, EndHour)) :-
    implements(eu_reg_1971_1182_art_3_2),
    implements(eu_reg_1971_1182_art_3_2_a),
    implements(eu_reg_1971_1182_art_3_3),
    implements(eu_reg_1971_1182_art_3_4),
    DayOffset #= (OffsetHours - 1) // 24,
    EndHour #= OffsetHours - DayOffset * 24,
    timedelta(DayOffset, 0, DayShift),
    date_add(AwarenessDate, DayShift, EndDay).

period_argument_problems(AwarenessDate, AwarenessHour, Problems) :-
    awareness_date_t(AwarenessDate, DateInType),
    awareness_hour_t(AwarenessHour, HourInType),
    date_problem(DateInType, DateProblems),
    hour_problem(HourInType, HourProblems),
    append(DateProblems, HourProblems, Problems).

date_problem(true, []).
date_problem(false, [wrong_type(awareness_date)]).

hour_problem(true, []).
hour_problem(false, [wrong_type(awareness_hour)]).

awareness_date_t(AwarenessDate, false) :-
    var(AwarenessDate).
awareness_date_t(AwarenessDate, Truth) :-
    nonvar(AwarenessDate),
    functor(AwarenessDate, FunctorName, FunctorArity),
    memberd_t(FunctorName/FunctorArity, [date/3], IsDateShape),
    date_shape_t(IsDateShape, AwarenessDate, Truth).

date_shape_t(false, _, false).
date_shape_t(true, AwarenessDate, Truth) :-
    AwarenessDate = date(CalendarYear, Month, DayOfMonth),
    integer_t(CalendarYear, YearIsInteger),
    integer_t(Month, MonthIsInteger),
    integer_t(DayOfMonth, DayIsInteger),
    both_true(YearIsInteger, MonthIsInteger, YearMonthIntegers),
    both_true(YearMonthIntegers, DayIsInteger, AllIntegers),
    year_month_t(AllIntegers, CalendarYear, Month, YearMonthInRange),
    calendar_day_t(YearMonthInRange, AwarenessDate, CalendarYear, Month, DayOfMonth, Truth).

year_month_t(false, _, _, false).
year_month_t(true, CalendarYear, Month, Truth) :-
    InRange #<==> CalendarYear #>= 1 #/\ CalendarYear #=< 9999 #/\ Month #>= 1 #/\ Month #=< 12,
    reified_truth(InRange, Truth).

calendar_day_t(false, _, _, _, _, false).
calendar_day_t(true, AwarenessDate, CalendarYear, Month, DayOfMonth, Truth) :-
    month_last_day(CalendarYear, Month, LastDay),
    DayValid #<==> DayOfMonth #>= 1 #/\ DayOfMonth #=< LastDay,
    reified_truth(DayValid, DayInMonth),
    countable_date_t(DayInMonth, AwarenessDate, Truth).

countable_date_t(false, _, false).
countable_date_t(true, AwarenessDate, Truth) :-
    last_countable_awareness_date(LastDate),
    compare(Order, AwarenessDate, LastDate),
    order_truth(Order, Truth).

order_truth(<, true).
order_truth(=, true).
order_truth(>, false).

awareness_hour_t(AwarenessHour, Truth) :-
    integer_t(AwarenessHour, IsInteger),
    hour_range_t(IsInteger, AwarenessHour, Truth).

hour_range_t(false, _, false).
hour_range_t(true, AwarenessHour, Truth) :-
    InRange #<==> AwarenessHour #>= 0 #/\ AwarenessHour #=< 23,
    reified_truth(InRange, Truth).

reified_truth(1, true).
reified_truth(0, false).

integer_t(Term, false) :-
    var(Term).
integer_t(Term, true) :-
    integer(Term).
integer_t(Term, false) :-
    float(Term).
integer_t(Term, false) :-
    atom(Term).
integer_t(Term, false) :-
    compound(Term).

notification_position(HoursElapsed, Position, Citations) :-
    hours_elapsed_t(HoursElapsed, InType),
    position_answer(InType, HoursElapsed, Position, Citations).

position_answer(false, _, input_problems([wrong_type(hours_elapsed)]), []).
position_answer(true, HoursElapsed, within_72_hours, [cite(gg_dp_law_2017_s_42_p_2_b)]) :-
    implements(gg_dp_law_2017_s_42_p_2_b),
    HoursElapsed #< 73.
position_answer(true, HoursElapsed, after_72_hours, [cite(gg_dp_law_2017_s_42_p_2_b), cite(gg_dp_law_2017_s_42_p_3_e)]) :-
    implements(gg_dp_law_2017_s_42_p_3_e),
    HoursElapsed #> 72.

hours_elapsed_t(HoursElapsed, Truth) :-
    integer_t(HoursElapsed, IsInteger),
    hours_elapsed_range_t(IsInteger, HoursElapsed, Truth).

hours_elapsed_range_t(false, _, false).
hours_elapsed_range_t(true, HoursElapsed, Truth) :-
    InRange #<==> HoursElapsed #>= 0 #/\ HoursElapsed #=< 100000,
    reified_truth(InRange, Truth).

gg_data_protection_law_2017_s_42_breach_notification_status_values([required, not_required, not_a_personal_data_breach, indeterminate, needs_legal_review, input_problems]).

decide_gg_data_protection_law_2017_s_42_breach_notification(Profile, gg_data_protection_law_2017_s_42_breach_notification_verdict(Status, Citations)) :-
    gg_breach_notifications_due(Profile, Result, Citations),
    result_status(Result, Status).

result_status(duties_due(_), required).
result_status(none_required, not_required).
result_status(not_a_personal_data_breach, not_a_personal_data_breach).
result_status(indeterminate(_), indeterminate).
result_status(needs_legal_review(_, _), needs_legal_review).
result_status(input_problems(_), input_problems).

gg_data_protection_law_2017_s_42_breach_notification_status(Profile, Status) :-
    decide_gg_data_protection_law_2017_s_42_breach_notification(Profile, gg_data_protection_law_2017_s_42_breach_notification_verdict(Status, _Citations)).

gg_data_protection_law_2017_s_42_breach_notification_checklist(Profile, Items) :-
    gg_breach_notifications_due(Profile, Result, _Citations),
    findall(DutyAtom - DutyCitation, duty_row(DutyAtom, DutyCitation), DutyRows),
    maplist(duty_item(Result), DutyRows, Items).

duty_item(Result, DutyAtom - DutyCitation, item(DutyAtom, Status, DutyCitation)) :-
    duty_status(Result, DutyAtom, Status).

duty_status(duties_due(Duties), DutyAtom, Status) :-
    memberd_t(DutyAtom, Duties, IsDue),
    due_status(IsDue, Status).
duty_status(none_required, _, unmet(none_required)).
duty_status(not_a_personal_data_breach, _, unmet(not_a_personal_data_breach)).
duty_status(indeterminate(MissingKeys), _, unknown(MissingKeys)).
duty_status(needs_legal_review(open_textured(ProfileKey, _), _), _, unknown([ProfileKey])).
duty_status(input_problems(Problems), _, unmet(input_problems(Problems))).

due_status(true, met).
due_status(false, unmet(not_due)).

gg_data_protection_law_2017_s_42_breach_notification_decision_resolvable(Profile) :-
    decide_gg_data_protection_law_2017_s_42_breach_notification(Profile, _Verdict).

test(processor_must_notify_the_controller) :-
    gg_breach_notifications_due([attribute(personal_data_breach, true), attribute(party_role, processor)], duties_due([processor_notifies_controller]), _).
test(processor_answer_is_unique) :-
    findall(Result - Citations, gg_breach_notifications_due([attribute(personal_data_breach, true), attribute(party_role, processor)], Result, Citations), Answers),
    length(Answers, 1).
test(controller_unlikely_risk_keeps_record_only) :-
    gg_breach_notifications_due([attribute(personal_data_breach, true), attribute(party_role, controller), attribute(breach_unlikely_to_result_in_any_risk_to_significant_interests, true)], duties_due([controller_keeps_written_record]), [cite(gg_dp_law_2017_s_42_p_6), cite(gg_dp_law_2017_s_42_p_5)]).
test(controller_high_risk_no_exception_notifies_subject) :-
    gg_breach_notifications_due([attribute(personal_data_breach, true), attribute(party_role, controller), attribute(breach_unlikely_to_result_in_any_risk_to_significant_interests, false), attribute(breach_likely_to_pose_high_risk_to_significant_interests, true), attribute(communication_would_involve_disproportionate_effort, false), attribute(appropriate_protection_measures_applied_to_affected_data, false), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, false)], duties_due([controller_notifies_authority, controller_keeps_written_record, controller_notifies_data_subject]), _).
test(controller_high_risk_disproportionate_effort_publishes) :-
    gg_breach_notifications_due([attribute(personal_data_breach, true), attribute(party_role, controller), attribute(breach_unlikely_to_result_in_any_risk_to_significant_interests, false), attribute(breach_likely_to_pose_high_risk_to_significant_interests, true), attribute(communication_would_involve_disproportionate_effort, true)], duties_due([controller_notifies_authority, controller_keeps_written_record, controller_publishes_notice_or_equivalent_step]), _).
test(idle_high_risk_is_not_asked) :-
    gg_breach_notifications_due([attribute(personal_data_breach, true), attribute(party_role, controller), attribute(breach_unlikely_to_result_in_any_risk_to_significant_interests, false), attribute(communication_would_involve_disproportionate_effort, false), attribute(appropriate_protection_measures_applied_to_affected_data, true)], duties_due([controller_notifies_authority, controller_keeps_written_record]), _).
test(empty_profile_asks_for_the_breach) :-
    gg_breach_notifications_due([], indeterminate([personal_data_breach]), []).
test(no_breach_is_none_required) :-
    gg_breach_notifications_due([attribute(personal_data_breach, false)], none_required, _).
test(shared_key_false_decides_first) :-
    gg_breach_notifications_due([attribute(personal_data_breach_occurred, false)], not_a_personal_data_breach, [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)]).
test(shared_key_unsure_names_missing_key_first) :-
    gg_breach_notifications_due([attribute(personal_data_breach_occurred, unsure)], indeterminate([personal_data_breach]), []).
test(shared_key_unsure_refers_when_nothing_missing) :-
    reporting_obligation([attribute(personal_data_breach_occurred, unsure), attribute(personal_data_breach, true), attribute(party_role, processor)], needs_legal_review(open_textured(personal_data_breach_occurred, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach_occurred - unsure])]), []).
test(unsure_breach_for_processor_is_referred) :-
    gg_breach_notifications_due([attribute(personal_data_breach, unsure), attribute(party_role, processor)], needs_legal_review(open_textured(personal_data_breach, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach - unsure])]), []).
test(unknown_key_is_an_input_problem) :-
    gg_breach_notifications_due([attribute(colour, red)], input_problems([unknown_key(colour)]), []).
test(reporting_is_settled_without_high_risk) :-
    reporting_obligation([attribute(personal_data_breach, true), attribute(party_role, controller), attribute(breach_unlikely_to_result_in_any_risk_to_significant_interests, false)], duties_due([controller_notifies_authority, controller_keeps_written_record]), [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6)]).
test(notifications_still_asks_for_high_risk) :-
    gg_breach_notifications_due([attribute(personal_data_breach, true), attribute(party_role, controller), attribute(breach_unlikely_to_result_in_any_risk_to_significant_interests, false)], indeterminate([breach_likely_to_pose_high_risk_to_significant_interests]), []).
test(notice_within_72_hours_met) :-
    gg_breach_authority_notice_time_and_form([attribute(notification_given_in_writing, true), attribute(notification_made_as_soon_as_practicable, true), attribute(hours_from_awareness_to_notification, 72)], notice_requirements_met(within_72_hours), _).
test(notice_later_not_practicable_met) :-
    gg_breach_authority_notice_time_and_form([attribute(notification_given_in_writing, true), attribute(notification_made_as_soon_as_practicable, true), attribute(hours_from_awareness_to_notification, 73), attribute(notification_within_72_hours_practicable, false)], notice_requirements_met(later_than_72_hours_not_practicable), _).
test(notice_failures_in_fixed_order) :-
    gg_breach_authority_notice_time_and_form([attribute(notification_given_in_writing, false), attribute(notification_made_as_soon_as_practicable, true), attribute(hours_from_awareness_to_notification, 80), attribute(notification_within_72_hours_practicable, true)], notice_requirements_not_met([not_in_writing, later_than_72_hours_although_practicable]), _).
test(notice_without_hours_settled_by_failures) :-
    gg_breach_authority_notice_time_and_form([attribute(notification_given_in_writing, false), attribute(notification_made_as_soon_as_practicable, false), attribute(notification_within_72_hours_practicable, false)], notice_requirements_not_met([not_in_writing, not_as_soon_as_practicable]), _).
test(content_late_without_reasons_misses_item_e) :-
    gg_breach_authority_notice_content([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_explains_reasons_for_delay, false), attribute(hours_from_awareness_to_notification, 80)], missing_item(item_e_reasons_for_delay), [cite(gg_dp_law_2017_s_42_p_3), cite(gg_dp_law_2017_s_42_p_3_e)]).
test(content_first_missing_item_named) :-
    gg_breach_authority_notice_content([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_contact_point, false), attribute(notification_describes_likely_consequences, false)], missing_item(item_b_contact_point), _).
test(content_within_72_hours_is_complete) :-
    gg_breach_authority_notice_content([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(hours_from_awareness_to_notification, 10)], complete, _).
test(own_end_is_the_next_full_hour_three_days_on) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 1), 10, period_end(date(2026, 12, 4), 11)).
test(own_end_last_hour_is_hour_24) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 1), 23, period_end(date(2026, 12, 4), 24)).
test(own_end_crosses_the_year_end) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 30), 5, period_end(date(2027, 1, 2), 6)).
test(other_reading_is_one_hour_earlier) :-
    notification_period_end_other_reading(date(2026, 12, 1), 10, drafters_reading(start_of_hour), period_end(date(2026, 12, 4), 10)).
test(other_reading_hour_zero_is_end_of_second_day) :-
    notification_period_end_other_reading(date(2026, 12, 1), 0, drafters_reading(start_of_hour), period_end(date(2026, 12, 3), 24)).
test(bad_period_arguments_both_named) :-
    gg_breach_authority_notice_period_end(yesterday, 24, input_problems([wrong_type(awareness_date), wrong_type(awareness_hour)])).
test(last_days_of_9999_are_refused) :-
    notification_period_end_other_reading(date(9999, 12, 29), 5, drafters_reading(start_of_hour), input_problems([wrong_type(awareness_date)])).
test(position_at_72_is_within) :-
    notification_position(72, within_72_hours, [cite(gg_dp_law_2017_s_42_p_2_b)]).
test(position_at_73_is_after) :-
    notification_position(73, after_72_hours, _).
test(position_atom_is_wrong_type) :-
    notification_position(seventy_two, input_problems([wrong_type(hours_elapsed)]), []).
test(verdict_status_required) :-
    gg_data_protection_law_2017_s_42_breach_notification_status([attribute(personal_data_breach, true), attribute(party_role, processor)], required).
test(checklist_marks_the_due_duty_met) :-
    gg_data_protection_law_2017_s_42_breach_notification_checklist([attribute(personal_data_breach, true), attribute(party_role, processor)], [item(processor_notifies_controller, met, cite(gg_dp_law_2017_s_42_p_1))|_]).

test(no_breach_is_not_duties_due, fail) :-
    gg_breach_notifications_due([attribute(personal_data_breach, false)], duties_due(_), _).
test(position_at_73_is_not_within, fail) :-
    notification_position(73, within_72_hours, _).
