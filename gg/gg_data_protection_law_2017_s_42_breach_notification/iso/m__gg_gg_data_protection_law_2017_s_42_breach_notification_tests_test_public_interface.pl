% SPDX-License-Identifier: EUPL-1.2
:- module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [subtract/3, clausal_msort/2]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_gg_data_protection_law_2017_s_42_breach_notification, [decide_gg_data_protection_law_2017_s_42_breach_notification/2, gg_data_protection_law_2017_s_42_breach_notification_status/2, gg_data_protection_law_2017_s_42_breach_notification_checklist/2, gg_data_protection_law_2017_s_42_breach_notification_decision_resolvable/1, gg_data_protection_law_2017_s_42_breach_notification_status_values/1, gg_breach_notifications_due/3, gg_breach_authority_notice_time_and_form/3, gg_breach_authority_notice_content/3, gg_breach_authority_notice_period_end/3, notification_period_end_other_reading/4, notification_position/3, reporting_obligation/3]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_fixtures, [gg_data_protection_law_2017_s_42_breach_notification_subject/1, gg_data_protection_law_2017_s_42_breach_notification_profile_for/2, gg_data_protection_law_2017_s_42_breach_notification_assess/2]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_queries, [gg_data_protection_law_2017_s_42_breach_notification_what_if/4]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_kernel, [gg_data_protection_law_2017_s_42_breach_notification_input_problems/2]).

single_status(Subject, Status) :-
    findall(FoundStatus, gg_data_protection_law_2017_s_42_breach_notification_assess(Subject, gg_data_protection_law_2017_s_42_breach_notification_verdict(FoundStatus, _)), Statuses),
    Statuses == [Status].

fixture_profile(Subject, Profile) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile).

cited_item(item(_, _, cite(_))).

test(the_registry_holds_every_subject_once) :-
    findall(Subject, gg_data_protection_law_2017_s_42_breach_notification_subject(Subject), Subjects),
    length(Subjects, 17),
    sort(Subjects, Sorted),
    length(Sorted, 17).
test(every_subject_resolves_to_a_declared_status) :-
    gg_data_protection_law_2017_s_42_breach_notification_status_values(StatusValues),
    findall(Status, (gg_data_protection_law_2017_s_42_breach_notification_subject(Subject), gg_data_protection_law_2017_s_42_breach_notification_assess(Subject, gg_data_protection_law_2017_s_42_breach_notification_verdict(Status, _))), Statuses),
    length(Statuses, 17),
    subtract(Statuses, StatusValues, Undeclared),
    Undeclared == [].
test(processor_aware_of_breach_is_required) :-
    single_status(processor_aware_of_breach, required).
test(processor_no_breach_is_not_required) :-
    single_status(processor_no_breach, not_required).
test(shared_key_confirms_breach_is_required) :-
    single_status(shared_key_confirms_breach, required).
test(shared_key_denies_breach_is_not_a_personal_data_breach) :-
    single_status(shared_key_denies_breach, not_a_personal_data_breach).
test(shared_key_unsure_breach_needs_legal_review) :-
    single_status(shared_key_unsure_breach, needs_legal_review).
test(controller_unlikely_any_risk_is_required) :-
    single_status(controller_unlikely_any_risk, required).
test(controller_role_typed_unsure_has_input_problems) :-
    single_status(controller_role_typed_unsure, input_problems).
test(controller_some_risk_not_high_is_required) :-
    single_status(controller_some_risk_not_high, required).
test(controller_high_risk_not_stated_is_indeterminate) :-
    single_status(controller_high_risk_not_stated, indeterminate).
test(controller_high_risk_no_exception_is_required) :-
    single_status(controller_high_risk_no_exception, required).
test(controller_high_risk_encrypted_is_required) :-
    single_status(controller_high_risk_encrypted, required).
test(controller_high_risk_disproportionate_effort_is_required) :-
    single_status(controller_high_risk_disproportionate_effort, required).
test(controller_breach_unsure_needs_legal_review) :-
    single_status(controller_breach_unsure, needs_legal_review).
test(notice_at_72_hours_is_required) :-
    single_status(notice_at_72_hours, required).
test(notice_at_73_hours_practicable_is_required) :-
    single_status(notice_at_73_hours_practicable, required).
test(notice_at_73_hours_not_practicable_is_required) :-
    single_status(notice_at_73_hours_not_practicable, required).
test(notice_without_contact_point_is_required) :-
    single_status(notice_without_contact_point, required).
test(processor_duty_list_and_citations) :-
    fixture_profile(processor_aware_of_breach, Profile),
    gg_breach_notifications_due(Profile, duties_due([processor_notifies_controller]), Citations),
    clausal_msort(Citations, Sorted),
    Sorted == [cite(gg_dp_law_2017_s_42_p_1), cite(gg_dp_law_2017_s_42_p_1_a), cite(gg_dp_law_2017_s_42_p_1_b)].
test(no_breach_is_none_required_with_s_43_citation) :-
    fixture_profile(processor_no_breach, Profile),
    gg_breach_notifications_due(Profile, none_required, Citations),
    member(cite(gg_dp_law_2017_s_43_p_1), Citations).
test(unlikely_risk_keeps_the_record_only) :-
    fixture_profile(controller_unlikely_any_risk, Profile),
    gg_breach_notifications_due(Profile, duties_due([controller_keeps_written_record]), _).
test(some_risk_notifies_the_authority_and_keeps_the_record) :-
    fixture_profile(controller_some_risk_not_high, Profile),
    gg_breach_notifications_due(Profile, duties_due([controller_notifies_authority, controller_keeps_written_record]), _).
test(high_risk_without_exception_notifies_the_data_subject) :-
    fixture_profile(controller_high_risk_no_exception, Profile),
    gg_breach_notifications_due(Profile, duties_due([controller_notifies_authority, controller_keeps_written_record, controller_notifies_data_subject]), _).
test(encrypted_high_risk_notifies_the_authority_and_keeps_the_record) :-
    fixture_profile(controller_high_risk_encrypted, Profile),
    gg_breach_notifications_due(Profile, duties_due([controller_notifies_authority, controller_keeps_written_record]), _).
test(disproportionate_effort_publishes_a_notice) :-
    fixture_profile(controller_high_risk_disproportionate_effort, Profile),
    gg_breach_notifications_due(Profile, duties_due([controller_notifies_authority, controller_keeps_written_record, controller_publishes_notice_or_equivalent_step]), Citations),
    member(cite(gg_dp_law_2017_s_43_p_5), Citations).
test(high_risk_not_stated_names_that_key) :-
    fixture_profile(controller_high_risk_not_stated, Profile),
    gg_breach_notifications_due(Profile, indeterminate([breach_likely_to_pose_high_risk_to_significant_interests]), []).
test(shared_key_false_answers_not_a_personal_data_breach) :-
    fixture_profile(shared_key_denies_breach, Profile),
    gg_breach_notifications_due(Profile, not_a_personal_data_breach, [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)]).
test(shared_key_unsure_is_referred_on_the_shared_key) :-
    fixture_profile(shared_key_unsure_breach, Profile),
    gg_breach_notifications_due(Profile, needs_legal_review(open_textured(personal_data_breach_occurred, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach_occurred - unsure])]), []).
test(unsure_breach_is_referred_on_the_breach) :-
    fixture_profile(controller_breach_unsure, Profile),
    gg_breach_notifications_due(Profile, needs_legal_review(open_textured(personal_data_breach, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach - unsure])]), []).
test(typed_unsure_role_is_an_input_problem) :-
    fixture_profile(controller_role_typed_unsure, Profile),
    gg_breach_notifications_due(Profile, input_problems([wrong_type(party_role)]), []).
test(reporting_is_settled_while_high_risk_is_open) :-
    fixture_profile(controller_high_risk_not_stated, Profile),
    reporting_obligation(Profile, duties_due([controller_notifies_authority, controller_keeps_written_record]), _).
test(reporting_never_lists_the_data_subject_duty) :-
    fixture_profile(controller_high_risk_no_exception, Profile),
    reporting_obligation(Profile, duties_due([controller_notifies_authority, controller_keeps_written_record]), _).
test(reporting_none_required_has_no_s_43_citation) :-
    fixture_profile(processor_no_breach, Profile),
    reporting_obligation(Profile, none_required, Citations),
    clausal_msort(Citations, Sorted),
    Sorted == [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach), cite(gg_dp_law_2017_s_42_p_1), cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6)].
test(reporting_has_one_answer) :-
    fixture_profile(controller_unlikely_any_risk, Profile),
    findall(Obligation, reporting_obligation(Profile, Obligation, _), Obligations),
    Obligations == [duties_due([controller_keeps_written_record])].
test(notice_at_72_hours_meets_the_requirements) :-
    fixture_profile(notice_at_72_hours, Profile),
    gg_breach_authority_notice_time_and_form(Profile, notice_requirements_met(within_72_hours), Citations),
    clausal_msort(Citations, Sorted),
    Sorted == [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_2_a), cite(gg_dp_law_2017_s_42_p_2_b)].
test(notice_at_73_hours_practicable_fails_the_limit) :-
    fixture_profile(notice_at_73_hours_practicable, Profile),
    gg_breach_authority_notice_time_and_form(Profile, notice_requirements_not_met([later_than_72_hours_although_practicable]), _).
test(notice_at_73_hours_not_practicable_meets_the_requirements) :-
    fixture_profile(notice_at_73_hours_not_practicable, Profile),
    gg_breach_authority_notice_time_and_form(Profile, notice_requirements_met(later_than_72_hours_not_practicable), _).
test(content_at_72_hours_is_complete_without_reasons) :-
    fixture_profile(notice_at_72_hours, Profile),
    gg_breach_authority_notice_content(Profile, complete, _).
test(content_at_73_hours_without_reasons_misses_item_e) :-
    fixture_profile(notice_at_73_hours_practicable, Profile),
    gg_breach_authority_notice_content(Profile, missing_item(item_e_reasons_for_delay), Citations),
    clausal_msort(Citations, Sorted),
    Sorted == [cite(gg_dp_law_2017_s_42_p_3), cite(gg_dp_law_2017_s_42_p_3_e)].
test(content_at_73_hours_with_reasons_is_complete) :-
    fixture_profile(notice_at_73_hours_not_practicable, Profile),
    gg_breach_authority_notice_content(Profile, complete, _).
test(content_without_contact_point_misses_item_b) :-
    fixture_profile(notice_without_contact_point, Profile),
    gg_breach_authority_notice_content(Profile, missing_item(item_b_contact_point), _).
test(position_zero_is_within) :-
    notification_position(0, within_72_hours, [cite(gg_dp_law_2017_s_42_p_2_b)]).
test(position_72_is_within) :-
    notification_position(72, within_72_hours, [cite(gg_dp_law_2017_s_42_p_2_b)]).
test(position_73_is_after_and_cites_the_reasons_rule) :-
    notification_position(73, after_72_hours, Citations),
    clausal_msort(Citations, Sorted),
    Sorted == [cite(gg_dp_law_2017_s_42_p_2_b), cite(gg_dp_law_2017_s_42_p_3_e)].
test(position_upper_end_is_after) :-
    notification_position(100000, after_72_hours, _).
test(position_above_upper_end_is_wrong_type) :-
    notification_position(100001, input_problems([wrong_type(hours_elapsed)]), []).
test(position_negative_is_wrong_type) :-
    notification_position(-1, input_problems([wrong_type(hours_elapsed)]), []).
test(position_has_one_answer) :-
    findall(Position, notification_position(72, Position, _), Positions),
    Positions == [within_72_hours].
test(own_end_is_the_next_full_hour_three_days_on) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 1), 10, period_end(date(2026, 12, 4), 11)).
test(own_end_of_the_last_hour_is_hour_24) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 1), 23, period_end(date(2026, 12, 4), 24)).
test(own_end_crosses_a_leap_day) :-
    gg_breach_authority_notice_period_end(date(2024, 2, 28), 5, period_end(date(2024, 3, 2), 6)).
test(own_end_on_the_last_countable_day) :-
    gg_breach_authority_notice_period_end(date(9999, 12, 28), 23, period_end(date(9999, 12, 31), 24)).
test(own_end_refuses_the_last_days_of_9999) :-
    gg_breach_authority_notice_period_end(date(9999, 12, 29), 0, input_problems([wrong_type(awareness_date)])).
test(own_end_refuses_a_day_that_does_not_exist) :-
    gg_breach_authority_notice_period_end(date(2026, 2, 29), 5, input_problems([wrong_type(awareness_date)])).
test(own_end_refuses_hour_24) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 1), 24, input_problems([wrong_type(awareness_hour)])).
test(other_reading_is_one_hour_earlier) :-
    notification_period_end_other_reading(date(2026, 12, 1), 10, drafters_reading(start_of_hour), period_end(date(2026, 12, 4), 10)).
test(other_reading_hour_zero_is_end_of_the_second_day) :-
    notification_period_end_other_reading(date(2026, 12, 1), 0, drafters_reading(start_of_hour), period_end(date(2026, 12, 3), 24)).
test(other_reading_labels_a_refusal_too) :-
    notification_period_end_other_reading(date(9999, 12, 30), 5, drafters_reading(start_of_hour), input_problems([wrong_type(awareness_date)])).
test(period_end_has_one_answer) :-
    findall(PeriodEnd, gg_breach_authority_notice_period_end(date(2026, 12, 30), 5, PeriodEnd), PeriodEnds),
    PeriodEnds == [period_end(date(2027, 1, 2), 6)].
test(checklist_is_non_empty_and_cited_for_every_subject) :-
    findall(Items, (gg_data_protection_law_2017_s_42_breach_notification_subject(Subject), fixture_profile(Subject, Profile), gg_data_protection_law_2017_s_42_breach_notification_checklist(Profile, Items)), Checklists),
    length(Checklists, 17),
    maplist(non_empty_cited_checklist, Checklists).
test(checklist_marks_the_processor_duty_met) :-
    fixture_profile(processor_aware_of_breach, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_checklist(Profile, [item(processor_notifies_controller, met, cite(gg_dp_law_2017_s_42_p_1))|_]).
test(checklist_marks_the_data_subject_duty_not_due_when_encrypted) :-
    fixture_profile(controller_high_risk_encrypted, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_checklist(Profile, Items),
    member(item(controller_notifies_data_subject, unmet(not_due), cite(gg_dp_law_2017_s_43_p_1)), Items).
test(checklist_names_the_missing_key_as_unknown) :-
    fixture_profile(controller_high_risk_not_stated, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_checklist(Profile, Items),
    member(item(controller_notifies_authority, unknown([breach_likely_to_pose_high_risk_to_significant_interests]), _), Items).
test(verdict_carries_the_query_a_citations) :-
    fixture_profile(controller_unlikely_any_risk, Profile),
    decide_gg_data_protection_law_2017_s_42_breach_notification(Profile, gg_data_protection_law_2017_s_42_breach_notification_verdict(required, Citations)),
    clausal_msort(Citations, Sorted),
    Sorted == [cite(gg_dp_law_2017_s_42_p_5), cite(gg_dp_law_2017_s_42_p_6)].
test(status_agrees_with_the_fixture_assessment) :-
    fixture_profile(controller_some_risk_not_high, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_status(Profile, required).
test(every_fixture_is_resolvable) :-
    findall(Subject, (gg_data_protection_law_2017_s_42_breach_notification_subject(Subject), fixture_profile(Subject, Profile), gg_data_protection_law_2017_s_42_breach_notification_decision_resolvable(Profile)), Subjects),
    length(Subjects, 17).
test(what_if_a_breach_flips_the_near_miss) :-
    fixture_profile(processor_no_breach, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_what_if(Profile, personal_data_breach, true, required).
test(what_if_the_shared_key_is_false) :-
    fixture_profile(shared_key_confirms_breach, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_what_if(Profile, personal_data_breach_occurred, false, not_a_personal_data_breach).
test(provenance_is_an_unscored_context_item) :-
    Context = [inputs_relied_on([personal_data_breach - unsure]), provenance(step_4a, [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)])],
    Context = [_, provenance(Clause, Citations)],
    Clause == step_4a,
    Citations == [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)].
test(a_well_formed_fixture_has_no_problem) :-
    fixture_profile(notice_at_73_hours_not_practicable, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_input_problems(Profile, []).
test(problems_come_in_contract_order_then_unknown_keys) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(colour, red), attribute(hours_from_awareness_to_notification, 100001), attribute(party_role, unsure), attribute(party_role, controller)], [duplicate_key(party_role), wrong_type(hours_from_awareness_to_notification), unknown_key(colour)]).
test(a_non_list_profile_is_wrong_type) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems(not_a_profile, [wrong_type(profile)]).

test(processor_no_breach_is_not_required_negative, fail) :-
    single_status(processor_no_breach, required).
test(shared_key_denies_breach_is_not_required_negative, fail) :-
    single_status(shared_key_denies_breach, required).
test(controller_role_typed_unsure_is_not_required_negative, fail) :-
    single_status(controller_role_typed_unsure, required).
test(controller_high_risk_not_stated_is_not_required_negative, fail) :-
    single_status(controller_high_risk_not_stated, required).
test(encrypted_high_risk_does_not_notify_the_data_subject, fail) :-
    fixture_profile(controller_high_risk_encrypted, Profile),
    gg_breach_notifications_due(Profile, duties_due([controller_notifies_authority, controller_keeps_written_record, controller_notifies_data_subject]), _).
test(notice_at_73_hours_practicable_is_not_met_within, fail) :-
    fixture_profile(notice_at_73_hours_practicable, Profile),
    gg_breach_authority_notice_time_and_form(Profile, notice_requirements_met(_), _).
test(content_without_contact_point_is_not_complete, fail) :-
    fixture_profile(notice_without_contact_point, Profile),
    gg_breach_authority_notice_content(Profile, complete, _).
test(position_73_is_not_within, fail) :-
    notification_position(73, within_72_hours, _).

non_empty_cited_checklist([Item|Items]) :-
    maplist(cited_item, [Item|Items]).

cp_test_names([the_registry_holds_every_subject_once, every_subject_resolves_to_a_declared_status, processor_aware_of_breach_is_required, processor_no_breach_is_not_required, shared_key_confirms_breach_is_required, shared_key_denies_breach_is_not_a_personal_data_breach, shared_key_unsure_breach_needs_legal_review, controller_unlikely_any_risk_is_required, controller_role_typed_unsure_has_input_problems, controller_some_risk_not_high_is_required, controller_high_risk_not_stated_is_indeterminate, controller_high_risk_no_exception_is_required, controller_high_risk_encrypted_is_required, controller_high_risk_disproportionate_effort_is_required, controller_breach_unsure_needs_legal_review, notice_at_72_hours_is_required, notice_at_73_hours_practicable_is_required, notice_at_73_hours_not_practicable_is_required, notice_without_contact_point_is_required, processor_duty_list_and_citations, no_breach_is_none_required_with_s_43_citation, unlikely_risk_keeps_the_record_only, some_risk_notifies_the_authority_and_keeps_the_record, high_risk_without_exception_notifies_the_data_subject, encrypted_high_risk_notifies_the_authority_and_keeps_the_record, disproportionate_effort_publishes_a_notice, high_risk_not_stated_names_that_key, shared_key_false_answers_not_a_personal_data_breach, shared_key_unsure_is_referred_on_the_shared_key, unsure_breach_is_referred_on_the_breach, typed_unsure_role_is_an_input_problem, reporting_is_settled_while_high_risk_is_open, reporting_never_lists_the_data_subject_duty, reporting_none_required_has_no_s_43_citation, reporting_has_one_answer, notice_at_72_hours_meets_the_requirements, notice_at_73_hours_practicable_fails_the_limit, notice_at_73_hours_not_practicable_meets_the_requirements, content_at_72_hours_is_complete_without_reasons, content_at_73_hours_without_reasons_misses_item_e, content_at_73_hours_with_reasons_is_complete, content_without_contact_point_misses_item_b, position_zero_is_within, position_72_is_within, position_73_is_after_and_cites_the_reasons_rule, position_upper_end_is_after, position_above_upper_end_is_wrong_type, position_negative_is_wrong_type, position_has_one_answer, own_end_is_the_next_full_hour_three_days_on, own_end_of_the_last_hour_is_hour_24, own_end_crosses_a_leap_day, own_end_on_the_last_countable_day, own_end_refuses_the_last_days_of_9999, own_end_refuses_a_day_that_does_not_exist, own_end_refuses_hour_24, other_reading_is_one_hour_earlier, other_reading_hour_zero_is_end_of_the_second_day, other_reading_labels_a_refusal_too, period_end_has_one_answer, checklist_is_non_empty_and_cited_for_every_subject, checklist_marks_the_processor_duty_met, checklist_marks_the_data_subject_duty_not_due_when_encrypted, checklist_names_the_missing_key_as_unknown, verdict_carries_the_query_a_citations, status_agrees_with_the_fixture_assessment, every_fixture_is_resolvable, what_if_a_breach_flips_the_near_miss, what_if_the_shared_key_is_false, provenance_is_an_unscored_context_item, a_well_formed_fixture_has_no_problem, problems_come_in_contract_order_then_unknown_keys, a_non_list_profile_is_wrong_type]).
cp_test_fail_names([processor_no_breach_is_not_required_negative, shared_key_denies_breach_is_not_required_negative, controller_role_typed_unsure_is_not_required_negative, controller_high_risk_not_stated_is_not_required_negative, encrypted_high_risk_does_not_notify_the_data_subject, notice_at_73_hours_practicable_is_not_met_within, content_without_contact_point_is_not_complete, position_73_is_not_within]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
