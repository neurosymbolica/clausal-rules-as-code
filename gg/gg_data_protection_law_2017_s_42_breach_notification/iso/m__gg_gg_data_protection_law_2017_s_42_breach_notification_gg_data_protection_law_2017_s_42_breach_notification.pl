% SPDX-License-Identifier: EUPL-1.2
:- module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_gg_data_protection_law_2017_s_42_breach_notification, [decide_gg_data_protection_law_2017_s_42_breach_notification/2, gg_data_protection_law_2017_s_42_breach_notification_status/2, gg_data_protection_law_2017_s_42_breach_notification_checklist/2, gg_data_protection_law_2017_s_42_breach_notification_decision_resolvable/1, gg_data_protection_law_2017_s_42_breach_notification_status_values/1, gg_breach_notifications_due/3, gg_breach_authority_notice_time_and_form/3, gg_breach_authority_notice_content/3, gg_breach_authority_notice_period_end/3, notification_period_end_other_reading/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(clausal_datetime, [timedelta/3, date_add/3]).
:- use_module(formalize_lib, [profile_has/2, profile_get/3, profile_lacks/2]).
:- use_module(deadline_lib, [month_last_day/3]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_kernel, [gg_data_protection_law_2017_s_42_breach_notification_input_problems/2]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_citations, [implements/1]).

gg_data_protection_law_2017_s_42_breach_notification_status_values([notification_duties_arise, no_notification_duty, not_a_personal_data_breach, facts_missing, referred_to_lawyer, input_rejected]).

duty_provision(processor_notifies_controller, cite(gg_dp_law_2017_s_42_p_1)).
duty_provision(controller_notifies_authority, cite(gg_dp_law_2017_s_42_p_2)).
duty_provision(controller_keeps_written_record, cite(gg_dp_law_2017_s_42_p_6)).
duty_provision(controller_notifies_data_subject, cite(gg_dp_law_2017_s_43_p_1)).
duty_provision(controller_publishes_notice_or_equivalent_step, cite(gg_dp_law_2017_s_43_p_5)).

content_item(notification_describes_nature_of_breach, item_a_nature_of_breach, cite(gg_dp_law_2017_s_42_p_3_a)).
content_item(notification_gives_contact_point, item_b_contact_point, cite(gg_dp_law_2017_s_42_p_3_b)).
content_item(notification_describes_likely_consequences, item_c_likely_consequences, cite(gg_dp_law_2017_s_42_p_3_c)).
content_item(notification_describes_measures_taken_or_proposed, item_d_measures_taken_or_proposed, cite(gg_dp_law_2017_s_42_p_3_d)).

key_state(Profile, Key, Value) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).
key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).

not_true(State) :-
    member(State, [absent, false, unsure]).

first_ranked(Routes, Result, Citations) :-
    clausal_msort(Routes, [_ - answer(Result, Citations)|_]).

gg_breach_notifications_due(Profile, Result, Citations) :-
    profile_query(notifications_due, Profile, Result, Citations).

gg_breach_authority_notice_time_and_form(Profile, Result, Citations) :-
    profile_query(time_and_form, Profile, Result, Citations).

gg_breach_authority_notice_content(Profile, Result, Citations) :-
    profile_query(content, Profile, Result, Citations).

profile_query(Query, Profile, Result, Citations) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems(Profile, Problems),
    checked_query(Problems, Query, Profile, Result, Citations).

checked_query([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
checked_query([], Query, Profile, Result, Citations) :-
    key_state(Profile, personal_data_breach_occurred, SharedBreach),
    shared_breach_answer(SharedBreach, Query, Profile, Result, Citations).

shared_breach_answer(false, _, _, not_a_personal_data_breach, [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)]) :-
    implements(gg_dp_law_2017_s_111_p_1_def_personaldatabreach).
shared_breach_answer(absent, Query, Profile, Result, Citations) :-
    query_ladder(Query, Profile, Result, Citations).
shared_breach_answer(true, Query, Profile, Result, Citations) :-
    query_ladder(Query, Profile, Result, Citations).
shared_breach_answer(unsure, Query, Profile, Result, Citations) :-
    query_ladder(Query, Profile, LadderResult, _),
    shared_unsure_answer(LadderResult, Result, Citations).

shared_unsure_answer(indeterminate(MissingKeys), indeterminate(MissingKeys), []).
shared_unsure_answer(LadderResult, needs_legal_review(open_textured(personal_data_breach_occurred, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach_occurred - unsure])]), []) :-
    implements(gg_dp_law_2017_s_111_p_1_def_personaldatabreach),
    ladder_result_settled(LadderResult).

ladder_result_settled(none_required).
ladder_result_settled(duties_due(_)).
ladder_result_settled(needs_legal_review(_, _)).
ladder_result_settled(notice_requirements_met(_)).
ladder_result_settled(notice_requirements_not_met(_)).
ladder_result_settled(complete).
ladder_result_settled(missing_item(_)).

query_ladder(notifications_due, Profile, Result, Citations) :-
    notifications_due_ladder(Profile, Result, Citations).
query_ladder(time_and_form, Profile, Result, Citations) :-
    time_and_form_ladder(Profile, Result, Citations).
query_ladder(content, Profile, Result, Citations) :-
    content_ladder(Profile, Result, Citations).

notifications_due_ladder(Profile, Result, Citations) :-
    read_breach_states(Profile, States),
    findall(RouteRank - answer(RouteResult, RouteCitations), notifications_route(States, RouteRank, RouteResult, RouteCitations), Routes),
    first_ranked(Routes, Result, Citations).

read_breach_states(Profile, breach_states(Breach, Role, UnlikelyRisk, HighRisk, Protection, Subsequent, Effort)) :-
    key_state(Profile, personal_data_breach, Breach),
    key_state(Profile, party_role, Role),
    key_state(Profile, breach_unlikely_to_result_in_any_risk_to_significant_interests, UnlikelyRisk),
    key_state(Profile, breach_likely_to_pose_high_risk_to_significant_interests, HighRisk),
    key_state(Profile, appropriate_protection_measures_applied_to_affected_data, Protection),
    key_state(Profile, subsequent_measures_ensure_high_risk_no_longer_likely, Subsequent),
    key_state(Profile, communication_would_involve_disproportionate_effort, Effort).

high_risk_matters(Effort, _, _) :-
    implements(gg_dp_law_2017_s_43_p_3),
    member(Effort, [absent, true, unsure]).
high_risk_matters(false, Protection, Subsequent) :-
    implements(gg_dp_law_2017_s_43_p_3),
    not_true(Protection),
    not_true(Subsequent).

notifications_route(breach_states(false, _, _, _, _, _, _), 1, none_required, [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach), cite(gg_dp_law_2017_s_42_p_1), cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6), cite(gg_dp_law_2017_s_43_p_1)]) :-
    implements(gg_dp_law_2017_s_111_p_1_def_personaldatabreach),
    implements(gg_dp_law_2017_s_111_p_1_def_personaldata).
notifications_route(breach_states(absent, _, _, _, _, _, _), 2, indeterminate([personal_data_breach]), []) :-
    implements(gg_dp_law_2017_s_111_p_1_def_personaldatabreach).
notifications_route(breach_states(_, absent, _, _, _, _, _), 3, indeterminate([party_role]), []) :-
    implements(gg_dp_law_2017_s_111_p_1_def_controller).
notifications_route(breach_states(unsure, processor, _, _, _, _, _), 4, needs_legal_review(open_textured(personal_data_breach, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach - unsure])]), []) :-
    implements(gg_dp_law_2017_s_111_p_1_def_personaldatabreach).
notifications_route(breach_states(_, processor, _, _, _, _, _), 5, duties_due([processor_notifies_controller]), [cite(gg_dp_law_2017_s_42_p_1), cite(gg_dp_law_2017_s_42_p_1_a), cite(gg_dp_law_2017_s_42_p_1_b)]) :-
    implements(gg_dp_law_2017_s_42_p_1),
    implements(gg_dp_law_2017_s_111_p_1_def_processor).
notifications_route(breach_states(_, controller, absent, _, _, _, _), 6, indeterminate([breach_unlikely_to_result_in_any_risk_to_significant_interests]), []) :-
    implements(gg_dp_law_2017_s_42_p_5).
notifications_route(breach_states(unsure, controller, true, _, _, _, _), 7, needs_legal_review(open_textured(personal_data_breach, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach - unsure])]), []) :-
    implements(gg_dp_law_2017_s_111_p_1_def_personaldatabreach).
notifications_route(breach_states(_, controller, true, _, _, _, _), 8, duties_due([controller_keeps_written_record]), [cite(gg_dp_law_2017_s_42_p_6), cite(gg_dp_law_2017_s_42_p_5)]) :-
    implements(gg_dp_law_2017_s_42_p_6),
    implements(gg_dp_law_2017_s_111_p_1_def_significantinterests),
    implements(gg_dp_law_2017_s_111_p_1_def_datasubject).
notifications_route(breach_states(_, controller, _, absent, Protection, Subsequent, Effort), 9, indeterminate([breach_likely_to_pose_high_risk_to_significant_interests]), []) :-
    implements(gg_dp_law_2017_s_43_p_1),
    implements(gg_dp_law_2017_s_111_p_1_def_highrisk),
    high_risk_matters(Effort, Protection, Subsequent).
notifications_route(breach_states(_, controller, _, HighRisk, _, _, absent), 10, indeterminate([communication_would_involve_disproportionate_effort]), []) :-
    implements(gg_dp_law_2017_s_43_p_3_c),
    member(HighRisk, [true, unsure]).
notifications_route(breach_states(_, controller, _, HighRisk, absent, Subsequent, Effort), 11, indeterminate([appropriate_protection_measures_applied_to_affected_data]), []) :-
    implements(gg_dp_law_2017_s_43_p_3_a),
    member(HighRisk, [true, unsure]),
    not_true(Effort),
    not_true(Subsequent).
notifications_route(breach_states(_, controller, _, HighRisk, Protection, absent, Effort), 12, indeterminate([subsequent_measures_ensure_high_risk_no_longer_likely]), []) :-
    implements(gg_dp_law_2017_s_43_p_3_b),
    member(HighRisk, [true, unsure]),
    not_true(Effort),
    not_true(Protection).
notifications_route(breach_states(unsure, controller, _, _, _, _, _), 13, needs_legal_review(open_textured(personal_data_breach, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach - unsure])]), []) :-
    implements(gg_dp_law_2017_s_111_p_1_def_personaldatabreach).
notifications_route(breach_states(_, controller, unsure, _, _, _, _), 14, needs_legal_review(open_textured(breach_unlikely_to_result_in_any_risk_to_significant_interests, cite(gg_dp_law_2017_s_42_p_5)), [inputs_relied_on([breach_unlikely_to_result_in_any_risk_to_significant_interests - unsure])]), []) :-
    implements(gg_dp_law_2017_s_42_p_5).
notifications_route(breach_states(_, controller, _, unsure, Protection, Subsequent, Effort), 15, needs_legal_review(open_textured(breach_likely_to_pose_high_risk_to_significant_interests, cite(gg_dp_law_2017_s_43_p_1)), [inputs_relied_on([breach_likely_to_pose_high_risk_to_significant_interests - unsure])]), []) :-
    implements(gg_dp_law_2017_s_43_p_1),
    high_risk_matters(Effort, Protection, Subsequent).
notifications_route(breach_states(_, controller, _, true, unsure, Subsequent, Effort), 16, needs_legal_review(open_textured(appropriate_protection_measures_applied_to_affected_data, cite(gg_dp_law_2017_s_43_p_3_a)), [inputs_relied_on([appropriate_protection_measures_applied_to_affected_data - unsure])]), []) :-
    implements(gg_dp_law_2017_s_43_p_3_a),
    not_true(Effort),
    not_true(Subsequent).
notifications_route(breach_states(_, controller, _, true, false, unsure, Effort), 17, needs_legal_review(open_textured(subsequent_measures_ensure_high_risk_no_longer_likely, cite(gg_dp_law_2017_s_43_p_3_b)), [inputs_relied_on([subsequent_measures_ensure_high_risk_no_longer_likely - unsure])]), []) :-
    implements(gg_dp_law_2017_s_43_p_3_b),
    not_true(Effort).
notifications_route(breach_states(_, controller, _, true, _, _, unsure), 18, needs_legal_review(open_textured(communication_would_involve_disproportionate_effort, cite(gg_dp_law_2017_s_43_p_3_c)), [inputs_relied_on([communication_would_involve_disproportionate_effort - unsure])]), []) :-
    implements(gg_dp_law_2017_s_43_p_3_c).
notifications_route(breach_states(_, controller, _, true, _, _, true), 19, duties_due([controller_notifies_authority, controller_keeps_written_record, controller_publishes_notice_or_equivalent_step]), [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6), cite(gg_dp_law_2017_s_43_p_3), cite(gg_dp_law_2017_s_43_p_3_c), cite(gg_dp_law_2017_s_43_p_5)]) :-
    implements(gg_dp_law_2017_s_43_p_5).
notifications_route(breach_states(_, controller, _, true, false, false, false), 20, duties_due([controller_notifies_authority, controller_keeps_written_record, controller_notifies_data_subject]), [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6), cite(gg_dp_law_2017_s_43_p_1)]) :-
    implements(gg_dp_law_2017_s_43_p_1).
notifications_route(breach_states(_, controller, _, _, _, _, _), 21, duties_due([controller_notifies_authority, controller_keeps_written_record]), [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6)]) :-
    implements(gg_dp_law_2017_s_42_p_2),
    implements(gg_dp_law_2017_s_111_p_1_def_theauthority).

time_and_form_ladder(Profile, Result, Citations) :-
    read_notice_states(Profile, States),
    findall(RouteRank - answer(RouteResult, RouteCitations), notice_route(States, RouteRank, RouteResult, RouteCitations), Routes),
    first_ranked(Routes, Result, Citations).

read_notice_states(Profile, notice_states(Writing, Speed, HoursBand, Feasible)) :-
    key_state(Profile, notification_given_in_writing, Writing),
    key_state(Profile, notification_made_as_soon_as_practicable, Speed),
    key_state(Profile, hours_from_awareness_to_notification, Hours),
    notice_hours_band(Hours, HoursBand),
    key_state(Profile, notification_within_72_hours_practicable, Feasible).

notice_hours_band(absent, absent).
notice_hours_band(Hours, within) :-
    implements(gg_dp_law_2017_s_42_p_2_b),
    integer(Hours),
    Hours #< 73.
notice_hours_band(Hours, later) :-
    implements(gg_dp_law_2017_s_42_p_2_b),
    integer(Hours),
    Hours #> 72.

timing_failures(Writing, Speed, LaterFailures, Failures) :-
    writing_failure(Writing, WritingFailures),
    speed_failure(Speed, SpeedFailures),
    append(SpeedFailures, LaterFailures, RemainingFailures),
    append(WritingFailures, RemainingFailures, Failures).

writing_failure(true, []) :-
    implements(gg_dp_law_2017_s_42_p_2).
writing_failure(false, [not_in_writing]) :-
    implements(gg_dp_law_2017_s_42_p_2).

speed_failure(true, []) :-
    implements(gg_dp_law_2017_s_42_p_2_a).
speed_failure(false, [not_as_soon_as_practicable]) :-
    implements(gg_dp_law_2017_s_42_p_2_a).

later_failure(false, []) :-
    implements(gg_dp_law_2017_s_42_p_2_b).
later_failure(true, [later_than_72_hours_although_practicable]) :-
    implements(gg_dp_law_2017_s_42_p_2_b).

notice_route(notice_states(absent, _, _, _), 1, indeterminate([notification_given_in_writing]), []) :-
    implements(gg_dp_law_2017_s_42_p_2).
notice_route(notice_states(_, absent, _, _), 2, indeterminate([notification_made_as_soon_as_practicable]), []) :-
    implements(gg_dp_law_2017_s_42_p_2_a).
notice_route(notice_states(false, unsure, absent, false), 3, needs_legal_review(open_textured(notification_made_as_soon_as_practicable, cite(gg_dp_law_2017_s_42_p_2_a)), [inputs_relied_on([notification_made_as_soon_as_practicable - unsure])]), []) :-
    implements(gg_dp_law_2017_s_42_p_2_a).
notice_route(notice_states(Writing, Speed, absent, false), 4, notice_requirements_not_met([FirstFailure|OtherFailures]), [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_2_a), cite(gg_dp_law_2017_s_42_p_2_b)]) :-
    implements(gg_dp_law_2017_s_42_p_2_b),
    timing_failures(Writing, Speed, [], [FirstFailure|OtherFailures]).
notice_route(notice_states(_, _, absent, _), 5, indeterminate([hours_from_awareness_to_notification]), []) :-
    implements(gg_dp_law_2017_s_42_p_2_b).
notice_route(notice_states(_, unsure, within, _), 6, needs_legal_review(open_textured(notification_made_as_soon_as_practicable, cite(gg_dp_law_2017_s_42_p_2_a)), [inputs_relied_on([notification_made_as_soon_as_practicable - unsure])]), []) :-
    implements(gg_dp_law_2017_s_42_p_2_a).
notice_route(notice_states(true, true, within, _), 7, notice_requirements_met(within_72_hours), [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_2_a), cite(gg_dp_law_2017_s_42_p_2_b)]) :-
    implements(gg_dp_law_2017_s_42_p_2_b).
notice_route(notice_states(Writing, Speed, within, _), 8, notice_requirements_not_met([FirstFailure|OtherFailures]), [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_2_a), cite(gg_dp_law_2017_s_42_p_2_b)]) :-
    implements(gg_dp_law_2017_s_42_p_2),
    timing_failures(Writing, Speed, [], [FirstFailure|OtherFailures]).
notice_route(notice_states(_, _, later, absent), 9, indeterminate([notification_within_72_hours_practicable]), []) :-
    implements(gg_dp_law_2017_s_42_p_2_b).
notice_route(notice_states(_, unsure, later, _), 10, needs_legal_review(open_textured(notification_made_as_soon_as_practicable, cite(gg_dp_law_2017_s_42_p_2_a)), [inputs_relied_on([notification_made_as_soon_as_practicable - unsure])]), []) :-
    implements(gg_dp_law_2017_s_42_p_2_a).
notice_route(notice_states(_, _, later, unsure), 11, needs_legal_review(open_textured(notification_within_72_hours_practicable, cite(gg_dp_law_2017_s_42_p_2_b)), [inputs_relied_on([notification_within_72_hours_practicable - unsure])]), []) :-
    implements(gg_dp_law_2017_s_42_p_2_b).
notice_route(notice_states(true, true, later, false), 12, notice_requirements_met(later_than_72_hours_not_practicable), [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_2_a), cite(gg_dp_law_2017_s_42_p_2_b)]) :-
    implements(gg_dp_law_2017_s_42_p_2_b).
notice_route(notice_states(Writing, Speed, later, Feasible), 13, notice_requirements_not_met([FirstFailure|OtherFailures]), [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_2_a), cite(gg_dp_law_2017_s_42_p_2_b)]) :-
    implements(gg_dp_law_2017_s_42_p_2_b),
    later_failure(Feasible, LaterFailures),
    timing_failures(Writing, Speed, LaterFailures, [FirstFailure|OtherFailures]).

content_ladder(Profile, Result, Citations) :-
    implements(gg_dp_law_2017_s_111_p_1_def_dataprotectionofficer),
    findall(item_row(ItemKey, ItemAtom, ItemCitation), content_item(ItemKey, ItemAtom, ItemCitation), ContentRows),
    maplist(item_state(Profile), ContentRows, ItemStates),
    first_open_item(ItemStates, Outcome),
    key_state(Profile, notification_explains_reasons_for_delay, Explanation),
    key_state(Profile, hours_from_awareness_to_notification, Hours),
    delay_hours_band(Hours, HoursBand),
    content_answer(Outcome, Explanation, HoursBand, Result, Citations).

item_state(Profile, item_row(ItemKey, ItemAtom, ItemCitation), item_state(ItemKey, ItemAtom, ItemCitation, State)) :-
    key_state(Profile, ItemKey, State).

first_open_item([], all_included).
first_open_item([item_state(_, _, _, true)|ItemStates], Outcome) :-
    first_open_item(ItemStates, Outcome).
first_open_item([item_state(_, ItemAtom, ItemCitation, false)|_], missing(ItemAtom, ItemCitation)) :-
    implements(gg_dp_law_2017_s_42_p_3).
first_open_item([item_state(ItemKey, _, _, absent)|_], absent(ItemKey)).

delay_hours_band(absent, absent).
delay_hours_band(Hours, within) :-
    implements(gg_dp_law_2017_s_42_p_3_e),
    integer(Hours),
    Hours #< 73.
delay_hours_band(Hours, later) :-
    implements(gg_dp_law_2017_s_42_p_3_e),
    integer(Hours),
    Hours #> 72.

content_answer(missing(ItemAtom, ItemCitation), _, _, missing_item(ItemAtom), [cite(gg_dp_law_2017_s_42_p_3), ItemCitation]) :-
    implements(gg_dp_law_2017_s_42_p_3).
content_answer(absent(ItemKey), _, _, indeterminate([ItemKey]), []).
content_answer(all_included, Explanation, HoursBand, Result, Citations) :-
    delay_explanation_answer(Explanation, HoursBand, Result, Citations).

delay_explanation_answer(true, _, complete, [cite(gg_dp_law_2017_s_42_p_3), cite(gg_dp_law_2017_s_42_p_3_a), cite(gg_dp_law_2017_s_42_p_3_b), cite(gg_dp_law_2017_s_42_p_3_c), cite(gg_dp_law_2017_s_42_p_3_d), cite(gg_dp_law_2017_s_42_p_3_e), cite(gg_dp_law_2017_s_42_p_4)]) :-
    implements(gg_dp_law_2017_s_42_p_3_e).
delay_explanation_answer(Explanation, absent, indeterminate([hours_from_awareness_to_notification]), []) :-
    implements(gg_dp_law_2017_s_42_p_3_e),
    member(Explanation, [false, absent]).
delay_explanation_answer(Explanation, within, complete, [cite(gg_dp_law_2017_s_42_p_3), cite(gg_dp_law_2017_s_42_p_3_a), cite(gg_dp_law_2017_s_42_p_3_b), cite(gg_dp_law_2017_s_42_p_3_c), cite(gg_dp_law_2017_s_42_p_3_d), cite(gg_dp_law_2017_s_42_p_3_e), cite(gg_dp_law_2017_s_42_p_4)]) :-
    implements(gg_dp_law_2017_s_42_p_3_e),
    member(Explanation, [false, absent]).
delay_explanation_answer(absent, later, indeterminate([notification_explains_reasons_for_delay]), []) :-
    implements(gg_dp_law_2017_s_42_p_3_e).
delay_explanation_answer(false, later, missing_item(item_e_reasons_for_delay), [cite(gg_dp_law_2017_s_42_p_3), cite(gg_dp_law_2017_s_42_p_3_e)]) :-
    implements(gg_dp_law_2017_s_42_p_3_e).

gg_breach_authority_notice_period_end(AwarenessDate, AwarenessHour, PeriodEnd) :-
    period_argument_problems(AwarenessDate, AwarenessHour, Problems),
    own_period_end(Problems, AwarenessDate, AwarenessHour, PeriodEnd).

notification_period_end_other_reading(AwarenessDate, AwarenessHour, drafters_reading(start_of_hour), PeriodEnd) :-
    period_argument_problems(AwarenessDate, AwarenessHour, Problems),
    other_period_end(Problems, AwarenessDate, AwarenessHour, PeriodEnd).

period_argument_problems(AwarenessDate, AwarenessHour, Problems) :-
    findall(in_type, awareness_date_in_type(AwarenessDate), DateWitnesses),
    sort(DateWitnesses, DateFound),
    date_argument_problems(DateFound, DateProblems),
    findall(in_type, awareness_hour_in_type(AwarenessHour), HourWitnesses),
    sort(HourWitnesses, HourFound),
    hour_argument_problems(HourFound, HourProblems),
    append(DateProblems, HourProblems, Problems).

date_argument_problems([], [wrong_type(awareness_date)]).
date_argument_problems([in_type], []).

hour_argument_problems([], [wrong_type(awareness_hour)]).
hour_argument_problems([in_type], []).

awareness_date_in_type(AwarenessDate) :-
    ground(AwarenessDate),
    AwarenessDate = date(Year, Month, Day),
    integer(Year),
    integer(Month),
    integer(Day),
    Year #>= 1,
    Year #< 10000,
    Month #>= 1,
    Month #< 13,
    Day #>= 1,
    month_last_day(Year, Month, LastDay),
    Day #=< LastDay,
    third_day_representable(Year, Month, Day).

third_day_representable(Year, _, _) :-
    Year #< 9999.
third_day_representable(9999, Month, _) :-
    Month #< 12.
third_day_representable(9999, 12, Day) :-
    Day #< 29.

awareness_hour_in_type(AwarenessHour) :-
    integer(AwarenessHour),
    AwarenessHour #>= 0,
    AwarenessHour #< 24.

hour_of_awareness_not_counted(AwarenessHour, StartHour) :-
    implements(eu_reg_1971_1182_art_3_1),
    implements(eu_reg_1971_1182_art_3_2),
    implements(eu_reg_1971_1182_art_3_2_a),
    StartHour #= AwarenessHour + 1.

period_calendar_days(PeriodDays) :-
    implements(gg_dp_law_2017_s_42_p_2_b),
    implements(eu_reg_1971_1182_art_3_3),
    implements(eu_reg_1971_1182_art_3_4),
    PeriodDays #= 72 // 24.

calendar_days_after(StartDate, Days, LaterDate) :-
    timedelta(Days, 0, Shift),
    date_add(StartDate, Shift, LaterDate).

own_period_end([Problem|Problems], _, _, input_problems([Problem|Problems])).
own_period_end([], AwarenessDate, AwarenessHour, period_end(EndDay, EndHour)) :-
    implements(gg_dp_law_2017_s_42_p_2_b),
    hour_of_awareness_not_counted(AwarenessHour, EndHour),
    period_calendar_days(PeriodDays),
    calendar_days_after(AwarenessDate, PeriodDays, EndDay).

other_period_end([Problem|Problems], _, _, input_problems([Problem|Problems])).
other_period_end([], AwarenessDate, AwarenessHour, period_end(EndDay, AwarenessHour)) :-
    implements(gg_dp_law_2017_s_42_p_2_b),
    AwarenessHour #>= 1,
    period_calendar_days(PeriodDays),
    calendar_days_after(AwarenessDate, PeriodDays, EndDay).
other_period_end([], AwarenessDate, 0, period_end(EndDay, EndHour)) :-
    implements(gg_dp_law_2017_s_42_p_2_b),
    EndHour #= 24,
    period_calendar_days(PeriodDays),
    PreviousDays #= PeriodDays - 1,
    calendar_days_after(AwarenessDate, PreviousDays, EndDay).

decide_gg_data_protection_law_2017_s_42_breach_notification(Profile, gg_data_protection_law_2017_s_42_breach_notification_verdict(Result, Citations)) :-
    gg_breach_notifications_due(Profile, Result, Citations).

gg_data_protection_law_2017_s_42_breach_notification_status(Profile, Status) :-
    decide_gg_data_protection_law_2017_s_42_breach_notification(Profile, gg_data_protection_law_2017_s_42_breach_notification_verdict(Result, _)),
    result_status(Result, Status).

result_status(duties_due(_), notification_duties_arise).
result_status(none_required, no_notification_duty).
result_status(not_a_personal_data_breach, not_a_personal_data_breach).
result_status(indeterminate(_), facts_missing).
result_status(needs_legal_review(_, _), referred_to_lawyer).
result_status(input_problems(_), input_rejected).

gg_data_protection_law_2017_s_42_breach_notification_checklist(Profile, Items) :-
    decide_gg_data_protection_law_2017_s_42_breach_notification(Profile, gg_data_protection_law_2017_s_42_breach_notification_verdict(Result, _)),
    findall(duty_row(Duty, Citation), duty_provision(Duty, Citation), DutyRows),
    maplist(duty_item(Result), DutyRows, Items).

duty_item(Result, duty_row(Duty, Citation), item(Duty, Status, Citation)) :-
    duty_item_status(Result, Duty, Status).

duty_item_status(duties_due(Duties), Duty, Status) :-
    memberd_t(Duty, Duties, IsDue),
    due_status(IsDue, Status).
duty_item_status(none_required, _, unmet(no_personal_data_breach)).
duty_item_status(not_a_personal_data_breach, _, unmet(not_a_personal_data_breach)).
duty_item_status(indeterminate(MissingKeys), _, unknown(MissingKeys)).
duty_item_status(needs_legal_review(open_textured(ReferredKey, _), _), _, unknown([ReferredKey])).
duty_item_status(input_problems(Problems), _, unmet(input_problems(Problems))).

due_status(true, met).
due_status(false, unmet(not_due)).

gg_data_protection_law_2017_s_42_breach_notification_decision_resolvable(Profile) :-
    decide_gg_data_protection_law_2017_s_42_breach_notification(Profile, _).

test(a_processor_notifies_the_controller) :-
    gg_breach_notifications_due([attribute(personal_data_breach, true), attribute(party_role, processor)], duties_due([processor_notifies_controller]), _).
test(an_empty_profile_asks_for_the_breach) :-
    gg_breach_notifications_due([], indeterminate([personal_data_breach]), []).
test(no_breach_needs_no_duty) :-
    gg_breach_notifications_due([attribute(personal_data_breach, false)], none_required, _).
test(the_shared_key_false_decides_first) :-
    gg_breach_notifications_due([attribute(personal_data_breach_occurred, false), attribute(party_role, controller)], not_a_personal_data_breach, [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)]).
test(the_shared_key_unsure_names_a_missing_key_first) :-
    gg_breach_notifications_due([attribute(personal_data_breach_occurred, unsure)], indeterminate([personal_data_breach]), []).
test(the_shared_key_unsure_is_referred) :-
    gg_breach_notifications_due([attribute(personal_data_breach_occurred, unsure), attribute(personal_data_breach, true), attribute(party_role, processor)], needs_legal_review(open_textured(personal_data_breach_occurred, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach_occurred - unsure])]), []).
test(unlikely_risk_keeps_only_the_record) :-
    gg_breach_notifications_due([attribute(personal_data_breach, true), attribute(party_role, controller), attribute(breach_unlikely_to_result_in_any_risk_to_significant_interests, true)], duties_due([controller_keeps_written_record]), _).
test(disproportionate_effort_gives_the_published_notice) :-
    gg_breach_notifications_due([attribute(personal_data_breach, true), attribute(party_role, controller), attribute(breach_unlikely_to_result_in_any_risk_to_significant_interests, false), attribute(breach_likely_to_pose_high_risk_to_significant_interests, true), attribute(communication_would_involve_disproportionate_effort, true), attribute(appropriate_protection_measures_applied_to_affected_data, true)], duties_due([controller_notifies_authority, controller_keeps_written_record, controller_publishes_notice_or_equivalent_step]), _).
test(high_risk_without_exception_notifies_the_data_subject) :-
    gg_breach_notifications_due([attribute(personal_data_breach, true), attribute(party_role, controller), attribute(breach_unlikely_to_result_in_any_risk_to_significant_interests, false), attribute(breach_likely_to_pose_high_risk_to_significant_interests, true), attribute(communication_would_involve_disproportionate_effort, false), attribute(appropriate_protection_measures_applied_to_affected_data, false), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, false)], duties_due([controller_notifies_authority, controller_keeps_written_record, controller_notifies_data_subject]), _).
test(idle_high_risk_is_not_asked_for) :-
    gg_breach_notifications_due([attribute(personal_data_breach, true), attribute(party_role, controller), attribute(breach_unlikely_to_result_in_any_risk_to_significant_interests, false), attribute(communication_would_involve_disproportionate_effort, false), attribute(appropriate_protection_measures_applied_to_affected_data, true)], duties_due([controller_notifies_authority, controller_keeps_written_record]), _).
test(high_risk_asks_for_effort_first) :-
    gg_breach_notifications_due([attribute(personal_data_breach, true), attribute(party_role, controller), attribute(breach_unlikely_to_result_in_any_risk_to_significant_interests, false), attribute(breach_likely_to_pose_high_risk_to_significant_interests, true)], indeterminate([communication_would_involve_disproportionate_effort]), []).
test(a_bad_profile_gives_its_problems) :-
    gg_breach_notifications_due([attribute(colour, 1)], input_problems([unknown_key(colour)]), []).
test(the_notifications_query_has_one_answer) :-
    findall(Result - Citations, gg_breach_notifications_due([attribute(personal_data_breach, unsure), attribute(party_role, controller), attribute(breach_unlikely_to_result_in_any_risk_to_significant_interests, unsure)], Result, Citations), Answers),
    length(Answers, 1).
test(a_notice_within_72_hours_meets_the_requirements) :-
    gg_breach_authority_notice_time_and_form([attribute(notification_given_in_writing, true), attribute(notification_made_as_soon_as_practicable, true), attribute(hours_from_awareness_to_notification, 72)], notice_requirements_met(within_72_hours), [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_2_a), cite(gg_dp_law_2017_s_42_p_2_b)]).
test(a_late_notice_not_practicable_meets_the_requirements) :-
    gg_breach_authority_notice_time_and_form([attribute(notification_given_in_writing, true), attribute(notification_made_as_soon_as_practicable, true), attribute(hours_from_awareness_to_notification, 73), attribute(notification_within_72_hours_practicable, false)], notice_requirements_met(later_than_72_hours_not_practicable), _).
test(a_late_notice_that_was_practicable_fails) :-
    gg_breach_authority_notice_time_and_form([attribute(notification_given_in_writing, false), attribute(notification_made_as_soon_as_practicable, true), attribute(hours_from_awareness_to_notification, 73), attribute(notification_within_72_hours_practicable, true)], notice_requirements_not_met([not_in_writing, later_than_72_hours_although_practicable]), _).
test(missing_hours_need_not_be_asked_when_not_practicable) :-
    gg_breach_authority_notice_time_and_form([attribute(notification_given_in_writing, false), attribute(notification_made_as_soon_as_practicable, true), attribute(notification_within_72_hours_practicable, false)], notice_requirements_not_met([not_in_writing]), _).
test(missing_hours_are_asked_for) :-
    gg_breach_authority_notice_time_and_form([attribute(notification_given_in_writing, true), attribute(notification_made_as_soon_as_practicable, true)], indeterminate([hours_from_awareness_to_notification]), []).
test(a_complete_notice_within_72_hours) :-
    gg_breach_authority_notice_content([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(hours_from_awareness_to_notification, 10)], complete, _).
test(a_late_notice_without_reasons_misses_item_e) :-
    gg_breach_authority_notice_content([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(hours_from_awareness_to_notification, 73), attribute(notification_explains_reasons_for_delay, false)], missing_item(item_e_reasons_for_delay), [cite(gg_dp_law_2017_s_42_p_3), cite(gg_dp_law_2017_s_42_p_3_e)]).
test(the_first_missing_item_is_named) :-
    gg_breach_authority_notice_content([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_contact_point, false), attribute(notification_describes_likely_consequences, false)], missing_item(item_b_contact_point), [cite(gg_dp_law_2017_s_42_p_3), cite(gg_dp_law_2017_s_42_p_3_b)]).
test(the_own_end_closes_the_hour_of_awareness) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 1), 10, period_end(date(2026, 12, 4), 11)).
test(the_own_end_of_the_last_hour_is_hour_24) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 1), 23, period_end(date(2026, 12, 4), 24)).
test(the_own_end_crosses_a_year_end) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 31), 5, period_end(date(2027, 1, 3), 6)).
test(the_own_end_crosses_a_leap_day) :-
    gg_breach_authority_notice_period_end(date(2028, 2, 27), 0, period_end(date(2028, 3, 1), 1)).
test(the_other_reading_starts_at_the_hour) :-
    notification_period_end_other_reading(date(2026, 12, 1), 10, drafters_reading(start_of_hour), period_end(date(2026, 12, 4), 10)).
test(the_other_reading_of_hour_zero_is_hour_24_of_the_day_before) :-
    notification_period_end_other_reading(date(2026, 12, 1), 0, drafters_reading(start_of_hour), period_end(date(2026, 12, 3), 24)).
test(both_bad_arguments_are_named_in_order) :-
    gg_breach_authority_notice_period_end(date(2026, 2, 29), 24, input_problems([wrong_type(awareness_date), wrong_type(awareness_hour)])).
test(the_last_days_of_9999_are_refused) :-
    notification_period_end_other_reading(date(9999, 12, 29), 5, drafters_reading(start_of_hour), input_problems([wrong_type(awareness_date)])).
test(an_unbound_hour_is_refused) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 1), _, input_problems([wrong_type(awareness_hour)])).
test(the_period_end_has_one_answer) :-
    findall(PeriodEnd, gg_breach_authority_notice_period_end(date(2026, 12, 1), 10, PeriodEnd), Answers),
    length(Answers, 1).
test(the_status_of_a_processor_duty) :-
    gg_data_protection_law_2017_s_42_breach_notification_status([attribute(personal_data_breach, true), attribute(party_role, processor)], notification_duties_arise).
test(the_checklist_cites_each_duty) :-
    gg_data_protection_law_2017_s_42_breach_notification_checklist([attribute(personal_data_breach, true), attribute(party_role, processor)], Items),
    member(item(processor_notifies_controller, met, cite(gg_dp_law_2017_s_42_p_1)), Items),
    member(item(controller_notifies_authority, unmet(not_due), cite(gg_dp_law_2017_s_42_p_2)), Items).

test(a_processor_has_no_record_duty, fail) :-
    gg_breach_notifications_due([attribute(personal_data_breach, true), attribute(party_role, processor)], duties_due([controller_keeps_written_record]), _).
test(the_first_missing_item_is_not_a_later_one, fail) :-
    gg_breach_authority_notice_content([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_contact_point, false), attribute(notification_describes_likely_consequences, false)], missing_item(item_c_likely_consequences), _).
