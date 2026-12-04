% SPDX-License-Identifier: EUPL-1.2
:- module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_gg_data_protection_law_2017_s_42_breach_notification, [decide_gg_data_protection_law_2017_s_42_breach_notification/2, gg_data_protection_law_2017_s_42_breach_notification_status/2, gg_data_protection_law_2017_s_42_breach_notification_checklist/2, gg_data_protection_law_2017_s_42_breach_notification_decision_resolvable/1, gg_data_protection_law_2017_s_42_breach_notification_status_values/1]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_fixtures, [gg_data_protection_law_2017_s_42_breach_notification_subject/1, gg_data_protection_law_2017_s_42_breach_notification_profile_for/2, gg_data_protection_law_2017_s_42_breach_notification_assess/2]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_gg_data_protection_law_2017_s_42_breach_notification, [gg_breach_notifications_due/3, gg_breach_authority_notice_time_and_form/3, gg_breach_authority_notice_content/3, gg_breach_authority_notice_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_kernel, [gg_data_protection_law_2017_s_42_breach_notification_input_problems/2]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_queries, [gg_data_protection_law_2017_s_42_breach_notification_what_if/4]).

subject_status(Subject, Status) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_status(Profile, Status).

subject_result(Subject, Result) :-
    gg_data_protection_law_2017_s_42_breach_notification_assess(Subject, gg_data_protection_law_2017_s_42_breach_notification_verdict(Result, _)).

subject_has_one_known_status(Subject) :-
    gg_data_protection_law_2017_s_42_breach_notification_status_values(StatusValues),
    findall(Status, subject_status(Subject, Status), [Status]),
    member(Status, StatusValues).

subject_has_one_verdict(Subject) :-
    findall(Verdict, gg_data_protection_law_2017_s_42_breach_notification_assess(Subject, Verdict), Verdicts),
    length(Verdicts, 1).

subject_has_a_cited_checklist(Subject) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_decision_resolvable(Profile),
    gg_data_protection_law_2017_s_42_breach_notification_checklist(Profile, [FirstItem|OtherItems]),
    maplist(item_is_cited, [FirstItem|OtherItems]).

item_is_cited(item(_, _, cite(Key))) :-
    atom(Key).

same_citations(Citations, Expected) :-
    clausal_msort(Citations, Sorted),
    clausal_msort(Expected, Sorted).

test(every_subject_has_one_known_status) :-
    findall(Subject, gg_data_protection_law_2017_s_42_breach_notification_subject(Subject), Subjects),
    length(Subjects, 20),
    maplist(subject_has_one_known_status, Subjects).
test(every_subject_has_exactly_one_verdict) :-
    findall(Subject, gg_data_protection_law_2017_s_42_breach_notification_subject(Subject), Subjects),
    maplist(subject_has_one_verdict, Subjects).
test(every_subject_has_a_cited_checklist) :-
    findall(Subject, gg_data_protection_law_2017_s_42_breach_notification_subject(Subject), Subjects),
    maplist(subject_has_a_cited_checklist, Subjects).
test(processor_aware_of_breach_has_duties) :-
    subject_status(processor_aware_of_breach, notification_duties_arise).
test(processor_aware_of_breach_notifies_the_controller) :-
    gg_data_protection_law_2017_s_42_breach_notification_assess(processor_aware_of_breach, gg_data_protection_law_2017_s_42_breach_notification_verdict(duties_due([processor_notifies_controller]), Citations)),
    same_citations(Citations, [cite(gg_dp_law_2017_s_42_p_1), cite(gg_dp_law_2017_s_42_p_1_a), cite(gg_dp_law_2017_s_42_p_1_b)]).
test(processor_checklist_marks_its_duty_met) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(processor_aware_of_breach, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_checklist(Profile, Items),
    member(item(processor_notifies_controller, met, cite(gg_dp_law_2017_s_42_p_1)), Items),
    member(item(controller_keeps_written_record, unmet(not_due), cite(gg_dp_law_2017_s_42_p_6)), Items).
test(processor_no_breach_has_no_duty) :-
    subject_status(processor_no_breach, no_notification_duty).
test(processor_no_breach_is_none_required) :-
    subject_result(processor_no_breach, none_required).
test(shared_key_false_is_not_a_breach) :-
    gg_data_protection_law_2017_s_42_breach_notification_assess(shared_key_says_no_breach, gg_data_protection_law_2017_s_42_breach_notification_verdict(not_a_personal_data_breach, [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)])).
test(shared_key_false_status) :-
    subject_status(shared_key_says_no_breach, not_a_personal_data_breach).
test(shared_key_true_changes_no_answer) :-
    subject_result(shared_key_says_breach, duties_due([processor_notifies_controller])).
test(shared_key_unsure_with_complete_facts_is_referred) :-
    subject_result(shared_key_unsure_facts_complete, needs_legal_review(open_textured(personal_data_breach_occurred, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach_occurred - unsure])])).
test(shared_key_unsure_with_complete_facts_status) :-
    subject_status(shared_key_unsure_facts_complete, referred_to_lawyer).
test(shared_key_unsure_names_the_missing_fact_first) :-
    subject_result(shared_key_unsure_fact_missing, indeterminate([breach_unlikely_to_result_in_any_risk_to_significant_interests])).
test(shared_key_unsure_with_missing_fact_status) :-
    subject_status(shared_key_unsure_fact_missing, facts_missing).
test(unlikely_any_risk_keeps_only_the_record) :-
    gg_data_protection_law_2017_s_42_breach_notification_assess(controller_unlikely_any_risk, gg_data_protection_law_2017_s_42_breach_notification_verdict(duties_due([controller_keeps_written_record]), Citations)),
    same_citations(Citations, [cite(gg_dp_law_2017_s_42_p_6), cite(gg_dp_law_2017_s_42_p_5)]).
test(some_risk_notifies_the_authority) :-
    gg_data_protection_law_2017_s_42_breach_notification_assess(controller_some_risk_no_high_risk, gg_data_protection_law_2017_s_42_breach_notification_verdict(duties_due([controller_notifies_authority, controller_keeps_written_record]), Citations)),
    same_citations(Citations, [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6)]).
test(high_risk_without_exception_notifies_the_data_subject) :-
    gg_data_protection_law_2017_s_42_breach_notification_assess(controller_high_risk_no_exception, gg_data_protection_law_2017_s_42_breach_notification_verdict(duties_due([controller_notifies_authority, controller_keeps_written_record, controller_notifies_data_subject]), Citations)),
    same_citations(Citations, [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6), cite(gg_dp_law_2017_s_43_p_1)]).
test(high_risk_with_protected_data_does_not_notify_the_data_subject) :-
    subject_result(controller_high_risk_protected_data, duties_due([controller_notifies_authority, controller_keeps_written_record])).
test(disproportionate_effort_gives_the_published_notice) :-
    gg_data_protection_law_2017_s_42_breach_notification_assess(controller_high_risk_disproportionate_effort, gg_data_protection_law_2017_s_42_breach_notification_verdict(duties_due([controller_notifies_authority, controller_keeps_written_record, controller_publishes_notice_or_equivalent_step]), Citations)),
    same_citations(Citations, [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6), cite(gg_dp_law_2017_s_43_p_3), cite(gg_dp_law_2017_s_43_p_3_c), cite(gg_dp_law_2017_s_43_p_5)]).
test(disproportionate_effort_checklist_marks_the_published_notice) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_high_risk_disproportionate_effort, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_checklist(Profile, Items),
    member(item(controller_publishes_notice_or_equivalent_step, met, cite(gg_dp_law_2017_s_43_p_5)), Items),
    member(item(controller_notifies_data_subject, unmet(not_due), cite(gg_dp_law_2017_s_43_p_1)), Items).
test(risk_unclear_is_referred_on_section_42_5) :-
    gg_data_protection_law_2017_s_42_breach_notification_assess(controller_risk_unclear, gg_data_protection_law_2017_s_42_breach_notification_verdict(needs_legal_review(open_textured(breach_unlikely_to_result_in_any_risk_to_significant_interests, cite(gg_dp_law_2017_s_42_p_5)), [inputs_relied_on([breach_unlikely_to_result_in_any_risk_to_significant_interests - unsure])]), [])).
test(risk_unclear_status) :-
    subject_status(controller_risk_unclear, referred_to_lawyer).
test(risk_not_stated_is_asked_for) :-
    gg_data_protection_law_2017_s_42_breach_notification_assess(controller_risk_not_stated, gg_data_protection_law_2017_s_42_breach_notification_verdict(indeterminate([breach_unlikely_to_result_in_any_risk_to_significant_interests]), [])).
test(risk_not_stated_status) :-
    subject_status(controller_risk_not_stated, facts_missing).
test(risk_not_stated_checklist_names_the_key) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_risk_not_stated, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_checklist(Profile, Items),
    member(item(controller_notifies_authority, unknown([breach_unlikely_to_result_in_any_risk_to_significant_interests]), cite(gg_dp_law_2017_s_42_p_2)), Items).
test(a_referral_context_holds_only_inputs_relied_on) :-
    subject_result(controller_risk_unclear, needs_legal_review(_, Context)),
    Context == [inputs_relied_on([breach_unlikely_to_result_in_any_risk_to_significant_interests - unsure])].
test(the_optional_provenance_item_destructures) :-
    Result = needs_legal_review(open_textured(breach_unlikely_to_result_in_any_risk_to_significant_interests, cite(gg_dp_law_2017_s_42_p_5)), [inputs_relied_on([breach_unlikely_to_result_in_any_risk_to_significant_interests - unsure]), provenance(step_5i, [cite(gg_dp_law_2017_s_42_p_5)])]),
    Result = needs_legal_review(_, [inputs_relied_on(Pairs), provenance(Clause, Citations)]),
    Pairs == [breach_unlikely_to_result_in_any_risk_to_significant_interests - unsure],
    Clause == step_5i,
    Citations == [cite(gg_dp_law_2017_s_42_p_5)].
test(unknown_key_is_rejected) :-
    gg_data_protection_law_2017_s_42_breach_notification_assess(profile_with_unknown_key, gg_data_protection_law_2017_s_42_breach_notification_verdict(input_problems([unknown_key(breach_severity)]), [])).
test(unknown_key_status) :-
    subject_status(profile_with_unknown_key, input_rejected).
test(a_duplicate_key_is_named_by_the_input_check) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(personal_data_breach, true), attribute(party_role, controller), attribute(party_role, processor)], [duplicate_key(party_role)]).
test(a_duplicate_key_is_not_also_wrong_type) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(party_role, banana), attribute(party_role, banana)], Problems),
    Problems == [duplicate_key(party_role)].
test(a_duplicate_key_rejects_the_duties_query) :-
    gg_breach_notifications_due([attribute(personal_data_breach, true), attribute(party_role, controller), attribute(party_role, processor)], input_problems([duplicate_key(party_role)]), []).
test(a_duplicate_key_rejects_the_time_query) :-
    gg_breach_authority_notice_time_and_form([attribute(notification_given_in_writing, true), attribute(notification_given_in_writing, true)], input_problems([duplicate_key(notification_given_in_writing)]), []).
test(a_single_key_is_not_a_duplicate) :-
    gg_breach_notifications_due([attribute(personal_data_breach, true), attribute(party_role, processor)], duties_due([processor_notifies_controller]), _).
test(hours_at_upper_bound_are_accepted) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_hours_at_upper_bound, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_input_problems(Profile, []),
    subject_status(notice_hours_at_upper_bound, notification_duties_arise).
test(hours_above_upper_bound_are_rejected) :-
    subject_result(notice_hours_above_upper_bound, input_problems([wrong_type(hours_from_awareness_to_notification)])),
    subject_status(notice_hours_above_upper_bound, input_rejected).
test(notice_at_72_hours_meets_the_requirements) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_72_hours, Profile),
    gg_breach_authority_notice_time_and_form(Profile, notice_requirements_met(within_72_hours), Citations),
    same_citations(Citations, [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_2_a), cite(gg_dp_law_2017_s_42_p_2_b)]).
test(notice_at_73_hours_practicable_fails_the_limit) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_73_hours_practicable, Profile),
    gg_breach_authority_notice_time_and_form(Profile, notice_requirements_not_met([later_than_72_hours_although_practicable]), _).
test(notice_at_73_hours_not_practicable_meets_the_requirements) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_73_hours_not_practicable, Profile),
    gg_breach_authority_notice_time_and_form(Profile, notice_requirements_met(later_than_72_hours_not_practicable), _).
test(notice_at_upper_bound_hours_not_practicable_meets_the_requirements) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_hours_at_upper_bound, Profile),
    gg_breach_authority_notice_time_and_form(Profile, notice_requirements_met(later_than_72_hours_not_practicable), _).
test(shared_key_false_answers_the_time_query) :-
    gg_breach_authority_notice_time_and_form([attribute(personal_data_breach_occurred, false), attribute(notification_given_in_writing, true)], not_a_personal_data_breach, [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)]).
test(the_time_query_has_one_answer) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_72_hours, Profile),
    findall(Result - Citations, gg_breach_authority_notice_time_and_form(Profile, Result, Citations), Answers),
    length(Answers, 1).
test(notice_at_72_hours_needs_no_reasons) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_72_hours, Profile),
    gg_breach_authority_notice_content(Profile, complete, Citations),
    same_citations(Citations, [cite(gg_dp_law_2017_s_42_p_3), cite(gg_dp_law_2017_s_42_p_3_a), cite(gg_dp_law_2017_s_42_p_3_b), cite(gg_dp_law_2017_s_42_p_3_c), cite(gg_dp_law_2017_s_42_p_3_d), cite(gg_dp_law_2017_s_42_p_3_e), cite(gg_dp_law_2017_s_42_p_4)]).
test(notice_at_73_hours_without_reasons_misses_item_e) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_73_hours_practicable, Profile),
    gg_breach_authority_notice_content(Profile, missing_item(item_e_reasons_for_delay), Citations),
    same_citations(Citations, [cite(gg_dp_law_2017_s_42_p_3), cite(gg_dp_law_2017_s_42_p_3_e)]).
test(notice_at_73_hours_with_reasons_is_complete) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_73_hours_not_practicable, Profile),
    gg_breach_authority_notice_content(Profile, complete, _).
test(notice_missing_contact_point_names_item_b) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_missing_contact_point, Profile),
    gg_breach_authority_notice_content(Profile, missing_item(item_b_contact_point), Citations),
    same_citations(Citations, [cite(gg_dp_law_2017_s_42_p_3), cite(gg_dp_law_2017_s_42_p_3_b)]).
test(the_content_query_has_one_answer) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_73_hours_practicable, Profile),
    findall(Result - Citations, gg_breach_authority_notice_content(Profile, Result, Citations), Answers),
    length(Answers, 1).
test(own_end_across_a_month_end) :-
    gg_breach_authority_notice_period_end(date(2027, 2, 28), 10, period_end(date(2027, 3, 3), 11)).
test(own_end_across_a_leap_day) :-
    gg_breach_authority_notice_period_end(date(2028, 2, 29), 10, period_end(date(2028, 3, 3), 11)).
test(own_end_of_the_last_hour_is_hour_24) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 31), 23, period_end(date(2027, 1, 3), 24)).
test(own_end_of_the_first_hour) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 31), 0, period_end(date(2027, 1, 3), 1)).
test(other_reading_is_one_hour_earlier) :-
    notification_period_end_other_reading(date(2027, 2, 28), 10, drafters_reading(start_of_hour), period_end(date(2027, 3, 3), 10)).
test(other_reading_of_hour_zero_ends_the_second_day) :-
    notification_period_end_other_reading(date(2026, 12, 31), 0, drafters_reading(start_of_hour), period_end(date(2027, 1, 2), 24)).
test(hour_23_is_in_type) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 1), 23, period_end(_, 24)).
test(hour_24_is_refused) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 1), 24, input_problems([wrong_type(awareness_hour)])).
test(a_day_that_does_not_exist_is_refused) :-
    gg_breach_authority_notice_period_end(date(2027, 2, 29), 10, input_problems([wrong_type(awareness_date)])).
test(the_28th_of_december_9999_is_in_type) :-
    gg_breach_authority_notice_period_end(date(9999, 12, 28), 5, period_end(date(9999, 12, 31), 6)).
test(the_29th_of_december_9999_is_refused) :-
    gg_breach_authority_notice_period_end(date(9999, 12, 29), 5, input_problems([wrong_type(awareness_date)])).
test(the_other_reading_refuses_the_29th_of_december_9999_at_hour_0) :-
    notification_period_end_other_reading(date(9999, 12, 29), 0, drafters_reading(start_of_hour), input_problems([wrong_type(awareness_date)])).
test(the_period_end_has_one_answer) :-
    findall(PeriodEnd, gg_breach_authority_notice_period_end(date(2026, 12, 1), 10, PeriodEnd), Answers),
    length(Answers, 1).
test(the_other_reading_has_one_answer) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(2026, 12, 1), 10, Reading, PeriodEnd), Answers),
    length(Answers, 1).
test(what_if_the_processor_were_a_controller) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(processor_aware_of_breach, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_what_if(Profile, party_role, controller, facts_missing).
test(what_if_the_risk_were_unlikely) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_risk_not_stated, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_what_if(Profile, breach_unlikely_to_result_in_any_risk_to_significant_interests, true, notification_duties_arise).
test(what_if_there_were_no_breach) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_high_risk_no_exception, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_what_if(Profile, personal_data_breach_occurred, false, not_a_personal_data_breach).

test(processor_no_breach_has_no_duties, fail) :-
    subject_status(processor_no_breach, notification_duties_arise).
test(shared_key_true_is_not_the_no_breach_answer, fail) :-
    subject_status(shared_key_says_breach, not_a_personal_data_breach).
test(shared_key_unsure_with_missing_fact_is_not_referred, fail) :-
    subject_status(shared_key_unsure_fact_missing, referred_to_lawyer).
test(unlikely_any_risk_does_not_notify_the_authority, fail) :-
    subject_result(controller_unlikely_any_risk, duties_due([controller_notifies_authority, controller_keeps_written_record])).
test(high_risk_with_protected_data_is_not_the_data_subject_list, fail) :-
    subject_result(controller_high_risk_protected_data, duties_due([controller_notifies_authority, controller_keeps_written_record, controller_notifies_data_subject])).
test(risk_not_stated_is_not_referred, fail) :-
    subject_status(controller_risk_not_stated, referred_to_lawyer).
test(a_referral_context_carries_no_provenance_item, fail) :-
    subject_result(controller_risk_unclear, needs_legal_review(_, Context)),
    member(provenance(_, _), Context).
test(a_duplicate_key_gets_no_duties, fail) :-
    gg_breach_notifications_due([attribute(personal_data_breach, true), attribute(party_role, processor), attribute(party_role, processor)], duties_due(_), _).
test(hours_above_upper_bound_get_no_duties, fail) :-
    subject_status(notice_hours_above_upper_bound, notification_duties_arise).
test(notice_at_73_hours_practicable_is_not_within_72_hours, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_73_hours_practicable, Profile),
    gg_breach_authority_notice_time_and_form(Profile, notice_requirements_met(_), _).
test(notice_at_73_hours_without_reasons_is_not_complete, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_73_hours_practicable, Profile),
    gg_breach_authority_notice_content(Profile, complete, _).
test(notice_missing_contact_point_is_not_complete, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_missing_contact_point, Profile),
    gg_breach_authority_notice_content(Profile, complete, _).

cp_test_names([every_subject_has_one_known_status, every_subject_has_exactly_one_verdict, every_subject_has_a_cited_checklist, processor_aware_of_breach_has_duties, processor_aware_of_breach_notifies_the_controller, processor_checklist_marks_its_duty_met, processor_no_breach_has_no_duty, processor_no_breach_is_none_required, shared_key_false_is_not_a_breach, shared_key_false_status, shared_key_true_changes_no_answer, shared_key_unsure_with_complete_facts_is_referred, shared_key_unsure_with_complete_facts_status, shared_key_unsure_names_the_missing_fact_first, shared_key_unsure_with_missing_fact_status, unlikely_any_risk_keeps_only_the_record, some_risk_notifies_the_authority, high_risk_without_exception_notifies_the_data_subject, high_risk_with_protected_data_does_not_notify_the_data_subject, disproportionate_effort_gives_the_published_notice, disproportionate_effort_checklist_marks_the_published_notice, risk_unclear_is_referred_on_section_42_5, risk_unclear_status, risk_not_stated_is_asked_for, risk_not_stated_status, risk_not_stated_checklist_names_the_key, a_referral_context_holds_only_inputs_relied_on, the_optional_provenance_item_destructures, unknown_key_is_rejected, unknown_key_status, a_duplicate_key_is_named_by_the_input_check, a_duplicate_key_is_not_also_wrong_type, a_duplicate_key_rejects_the_duties_query, a_duplicate_key_rejects_the_time_query, a_single_key_is_not_a_duplicate, hours_at_upper_bound_are_accepted, hours_above_upper_bound_are_rejected, notice_at_72_hours_meets_the_requirements, notice_at_73_hours_practicable_fails_the_limit, notice_at_73_hours_not_practicable_meets_the_requirements, notice_at_upper_bound_hours_not_practicable_meets_the_requirements, shared_key_false_answers_the_time_query, the_time_query_has_one_answer, notice_at_72_hours_needs_no_reasons, notice_at_73_hours_without_reasons_misses_item_e, notice_at_73_hours_with_reasons_is_complete, notice_missing_contact_point_names_item_b, the_content_query_has_one_answer, own_end_across_a_month_end, own_end_across_a_leap_day, own_end_of_the_last_hour_is_hour_24, own_end_of_the_first_hour, other_reading_is_one_hour_earlier, other_reading_of_hour_zero_ends_the_second_day, hour_23_is_in_type, hour_24_is_refused, a_day_that_does_not_exist_is_refused, the_28th_of_december_9999_is_in_type, the_29th_of_december_9999_is_refused, the_other_reading_refuses_the_29th_of_december_9999_at_hour_0, the_period_end_has_one_answer, the_other_reading_has_one_answer, what_if_the_processor_were_a_controller, what_if_the_risk_were_unlikely, what_if_there_were_no_breach]).
cp_test_fail_names([processor_no_breach_has_no_duties, shared_key_true_is_not_the_no_breach_answer, shared_key_unsure_with_missing_fact_is_not_referred, unlikely_any_risk_does_not_notify_the_authority, high_risk_with_protected_data_is_not_the_data_subject_list, risk_not_stated_is_not_referred, a_referral_context_carries_no_provenance_item, a_duplicate_key_gets_no_duties, hours_above_upper_bound_get_no_duties, notice_at_73_hours_practicable_is_not_within_72_hours, notice_at_73_hours_without_reasons_is_not_complete, notice_missing_contact_point_is_not_complete]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
