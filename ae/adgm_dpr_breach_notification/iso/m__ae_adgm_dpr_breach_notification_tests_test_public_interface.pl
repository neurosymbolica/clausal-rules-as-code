% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_adgm_dpr_breach_notification_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__ae_adgm_dpr_breach_notification_adgm_dpr_breach_notification, [decide_adgm_dpr_breach_notification/2, adgm_dpr_breach_notification_status/2, adgm_dpr_breach_notification_checklist/2, adgm_dpr_breach_notification_decision_resolvable/1, adgm_dpr_breach_notification_status_values/1]).
:- use_module(m__ae_adgm_dpr_breach_notification_fixtures, [adgm_dpr_breach_notification_subject/1, adgm_dpr_breach_notification_profile_for/2, adgm_dpr_breach_notification_assess/2]).
:- use_module(m__ae_adgm_dpr_breach_notification_adgm_dpr_breach_notification, [adgm_breach_notifications_due/3, adgm_breach_commissioner_timing/3, adgm_breach_notice_content/3, adgm_breach_commissioner_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__ae_adgm_dpr_breach_notification_kernel, [adgm_dpr_breach_notification_input_problems/2]).
:- use_module(m__ae_adgm_dpr_breach_notification_queries, [adgm_dpr_breach_notification_what_if/4, adgm_dpr_breach_notification_profile_keys/1]).

expected_status(processor_in_scope, notification_duties_due).
expected_status(processor_breach_unsure, referred_to_lawyer).
expected_status(no_breach_in_scope, no_duty).
expected_status(no_breach_scope_unsure, referred_to_lawyer).
expected_status(outside_material_scope, outside_regulations).
expected_status(outside_personal_household, outside_regulations).
expected_status(outside_establishment, outside_regulations).
expected_status(establishment_key_absent, information_missing).
expected_status(controller_risk_unlikely, notification_duties_due).
expected_status(controller_risk_absent, information_missing).
expected_status(controller_risk_unsure, referred_to_lawyer).
expected_status(controller_no_high_risk, notification_duties_due).
expected_status(controller_high_risk_communicates, notification_duties_due).
expected_status(controller_high_risk_public_communication, notification_duties_due).
expected_status(controller_high_risk_encrypted, notification_duties_due).
expected_status(controller_high_risk_effort_unsure, referred_to_lawyer).
expected_status(timing_within_72_hours, notification_duties_due).
expected_status(timing_73_hours_no_reasons, notification_duties_due).
expected_status(timing_73_hours_with_reasons, notification_duties_due).
expected_status(timing_73_hours_although_feasible, notification_duties_due).
expected_status(content_missing_item_d, notification_duties_due).
expected_status(hours_at_added_maximum, notification_duties_due).
expected_status(hours_above_added_maximum, malformed_profile).
expected_status(unknown_key_profile, malformed_profile).

expected_checklist_length(malformed_profile, 0).
expected_checklist_length(Status, 10) :-
    dif(Status, malformed_profile).

observed_statuses(Subject, Statuses) :-
    findall(Status, adgm_dpr_breach_notification_assess(Subject, adgm_dpr_breach_notification_verdict(Status, _)), Statuses).

subject_answers(Subject, Answers) :-
    adgm_dpr_breach_notification_profile_for(Subject, Profile),
    findall(Result - Citations, adgm_breach_notifications_due(Profile, Result, Citations), Answers).

subject_timing(Subject, Answers) :-
    adgm_dpr_breach_notification_profile_for(Subject, Profile),
    findall(Result - Citations, adgm_breach_commissioner_timing(Profile, Result, Citations), Answers).

subject_content(Subject, Answers) :-
    adgm_dpr_breach_notification_profile_for(Subject, Profile),
    findall(Result - Citations, adgm_breach_notice_content(Profile, Result, Citations), Answers).

cited_item(item(_, _, cite(Key))) :-
    atom(Key).

test(every_subject_has_an_expected_status) :-
    findall(Subject, adgm_dpr_breach_notification_subject(Subject), Subjects),
    findall(Subject, expected_status(Subject, _), ExpectedSubjects),
    clausal_msort(Subjects, SortedSubjects),
    clausal_msort(ExpectedSubjects, SortedExpectedSubjects),
    SortedSubjects == SortedExpectedSubjects.
test(each_subject_resolves_to_exactly_its_expected_status) :-
    findall(Subject - Statuses, (adgm_dpr_breach_notification_subject(Subject), observed_statuses(Subject, Statuses)), Observed),
    findall(Subject - [Status], expected_status(Subject, Status), Expected),
    clausal_msort(Observed, SortedObserved),
    clausal_msort(Expected, SortedExpected),
    SortedObserved == SortedExpected.
test(every_expected_status_is_a_status_value) :-
    adgm_dpr_breach_notification_status_values(StatusValues),
    findall(Status, expected_status(_, Status), Statuses),
    sort(Statuses, DistinctStatuses),
    maplist(status_in_values(StatusValues), DistinctStatuses).
test(every_subject_is_resolvable) :-
    findall(Subject, (adgm_dpr_breach_notification_subject(Subject), adgm_dpr_breach_notification_profile_for(Subject, Profile), adgm_dpr_breach_notification_decision_resolvable(Profile)), ResolvedSubjects),
    findall(Subject, adgm_dpr_breach_notification_subject(Subject), Subjects),
    clausal_msort(ResolvedSubjects, SortedResolved),
    clausal_msort(Subjects, SortedSubjects),
    SortedResolved == SortedSubjects.
test(each_checklist_has_its_expected_length) :-
    findall(Subject - Length, (adgm_dpr_breach_notification_subject(Subject), adgm_dpr_breach_notification_profile_for(Subject, Profile), adgm_dpr_breach_notification_checklist(Profile, Items), length(Items, Length)), Observed),
    findall(Subject - Length, (expected_status(Subject, Status), expected_checklist_length(Status, Length)), Expected),
    clausal_msort(Observed, SortedObserved),
    clausal_msort(Expected, SortedExpected),
    SortedObserved == SortedExpected.
test(the_checklist_cites_every_item) :-
    adgm_dpr_breach_notification_profile_for(controller_high_risk_communicates, Profile),
    adgm_dpr_breach_notification_checklist(Profile, [FirstItem|OtherItems]),
    maplist(cited_item, [FirstItem|OtherItems]).
test(the_checklist_names_the_high_risk_ground_with_its_section) :-
    adgm_dpr_breach_notification_profile_for(controller_high_risk_communicates, Profile),
    adgm_dpr_breach_notification_checklist(Profile, Items),
    member(item(breach_likely_to_result_in_high_risk, met, cite(adgm_dpr_2021_s_33_1)), Items).
test(the_checklist_marks_an_absent_ground_unknown) :-
    adgm_dpr_breach_notification_profile_for(controller_risk_absent, Profile),
    adgm_dpr_breach_notification_checklist(Profile, Items),
    member(item(breach_unlikely_to_result_in_risk, unknown([breach_unlikely_to_result_in_risk]), cite(adgm_dpr_2021_s_32_1)), Items).
test(the_processor_verdict_cites_section_32_2) :-
    adgm_dpr_breach_notification_profile_for(processor_in_scope, Profile),
    findall(Verdict, decide_adgm_dpr_breach_notification(Profile, Verdict), Verdicts),
    Verdicts == [adgm_dpr_breach_notification_verdict(notification_duties_due, [cite(adgm_dpr_2021_s_32_2)])].
test(the_outside_verdict_cites_section_2_1) :-
    adgm_dpr_breach_notification_profile_for(outside_material_scope, Profile),
    decide_adgm_dpr_breach_notification(Profile, adgm_dpr_breach_notification_verdict(outside_regulations, [cite(adgm_dpr_2021_s_2_1)])).
test(the_status_projection_agrees) :-
    adgm_dpr_breach_notification_profile_for(no_breach_in_scope, Profile),
    adgm_dpr_breach_notification_status(Profile, no_duty).
test(a_processor_in_scope_notifies_the_controller) :-
    subject_answers(processor_in_scope, Answers),
    Answers == [duties_due([processor_notifies_controller]) - [cite(adgm_dpr_2021_s_32_2)]].
test(an_unsure_breach_for_a_processor_is_referred) :-
    subject_answers(processor_breach_unsure, Answers),
    Answers == [needs_legal_review(open_textured(personal_data_breach, cite(adgm_dpr_2021_s_62_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach - unsure])]) - []].
test(no_breach_in_scope_needs_nothing) :-
    subject_answers(no_breach_in_scope, Answers),
    Answers == [none_required - [cite(adgm_dpr_2021_s_62_1_def_personaldatabreach), cite(adgm_dpr_2021_s_32_1), cite(adgm_dpr_2021_s_32_2), cite(adgm_dpr_2021_s_33_1)]].
test(no_breach_with_an_unsure_scope_key_is_referred) :-
    subject_answers(no_breach_scope_unsure, Answers),
    Answers == [needs_legal_review(open_textured(processing_within_material_scope, cite(adgm_dpr_2021_s_2_1)), [inputs_relied_on([processing_within_material_scope - unsure])]) - []].
test(outside_material_scope_is_not_governed_here) :-
    subject_answers(outside_material_scope, Answers),
    Answers == [needs_legal_review(not_governed_here([cite(adgm_dpr_2021_s_2_1)]), [inputs_relied_on([processing_within_material_scope - false])]) - []].
test(personal_or_household_processing_is_not_governed_here) :-
    subject_answers(outside_personal_household, Answers),
    Answers == [needs_legal_review(not_governed_here([cite(adgm_dpr_2021_s_2_2), cite(adgm_dpr_2021_s_2_2_a), cite(adgm_dpr_2021_s_2_2_b)]), [inputs_relied_on([processing_for_personal_household_or_criminal_law_purposes - true])]) - []].
test(no_adgm_establishment_is_not_governed_here) :-
    subject_answers(outside_establishment, Answers),
    Answers == [needs_legal_review(not_governed_here([cite(adgm_dpr_2021_s_3_1)]), [inputs_relied_on([processing_in_context_of_adgm_establishment - false])]) - []].
test(an_absent_establishment_key_is_asked_for) :-
    subject_answers(establishment_key_absent, Answers),
    Answers == [indeterminate([processing_in_context_of_adgm_establishment]) - []].
test(an_unlikely_risk_leaves_documentation_only) :-
    subject_answers(controller_risk_unlikely, Answers),
    Answers == [duties_due([controller_documents_breach]) - [cite(adgm_dpr_2021_s_32_1), cite(adgm_dpr_2021_s_32_5)]].
test(an_absent_risk_judgement_is_asked_for) :-
    subject_answers(controller_risk_absent, Answers),
    Answers == [indeterminate([breach_unlikely_to_result_in_risk]) - []].
test(an_unsure_risk_judgement_is_referred) :-
    subject_answers(controller_risk_unsure, Answers),
    Answers == [needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(adgm_dpr_2021_s_32_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]) - []].
test(no_high_risk_gives_two_duties) :-
    subject_answers(controller_no_high_risk, Answers),
    Answers == [duties_due([controller_notifies_commissioner, controller_documents_breach]) - [cite(adgm_dpr_2021_s_32_1), cite(adgm_dpr_2021_s_32_5)]].
test(a_high_risk_gives_the_communication_to_the_data_subject) :-
    subject_answers(controller_high_risk_communicates, Answers),
    Answers == [duties_due([controller_notifies_commissioner, controller_documents_breach, controller_communicates_to_data_subject]) - [cite(adgm_dpr_2021_s_32_1), cite(adgm_dpr_2021_s_32_5), cite(adgm_dpr_2021_s_33_1)]].
test(disproportionate_effort_gives_a_public_communication) :-
    subject_answers(controller_high_risk_public_communication, Answers),
    Answers == [duties_due([controller_notifies_commissioner, controller_documents_breach, public_communication_instead]) - [cite(adgm_dpr_2021_s_32_1), cite(adgm_dpr_2021_s_32_5), cite(adgm_dpr_2021_s_33_1), cite(adgm_dpr_2021_s_33_3), cite(adgm_dpr_2021_s_33_3_c)]].
test(encryption_removes_the_communication) :-
    subject_answers(controller_high_risk_encrypted, Answers),
    Answers == [duties_due([controller_notifies_commissioner, controller_documents_breach]) - [cite(adgm_dpr_2021_s_32_1), cite(adgm_dpr_2021_s_32_5)]].
test(an_unsure_effort_judgement_is_referred) :-
    subject_answers(controller_high_risk_effort_unsure, Answers),
    Answers == [needs_legal_review(open_textured(communication_involves_disproportionate_effort, cite(adgm_dpr_2021_s_33_3_c)), [inputs_relied_on([communication_involves_disproportionate_effort - unsure])]) - []].
test(a_provenance_item_may_follow_the_inputs_relied_on) :-
    adgm_dpr_breach_notification_profile_for(controller_high_risk_effort_unsure, Profile),
    adgm_breach_notifications_due(Profile, needs_legal_review(Reason, [InputsRelied]), []),
    Reason = open_textured(_, Citation),
    Context = [InputsRelied, provenance(step_6m, [Citation])],
    Context = [inputs_relied_on([communication_involves_disproportionate_effort - unsure]), provenance(step_6m, [cite(adgm_dpr_2021_s_33_3_c)])].
test(at_72_hours_the_timing_is_met) :-
    subject_timing(timing_within_72_hours, Answers),
    Answers == [timing_met(within_72_hours) - [cite(adgm_dpr_2021_s_32_1)]].
test(at_73_hours_without_reasons_the_timing_is_not_met) :-
    subject_timing(timing_73_hours_no_reasons, Answers),
    Answers == [timing_not_met([no_reasons_for_delay]) - [cite(adgm_dpr_2021_s_32_1)]].
test(at_73_hours_with_reasons_where_not_feasible_the_timing_is_met) :-
    subject_timing(timing_73_hours_with_reasons, Answers),
    Answers == [timing_met(later_than_72_hours_with_reasons) - [cite(adgm_dpr_2021_s_32_1)]].
test(reasons_do_not_cure_a_feasible_72_hours) :-
    subject_timing(timing_73_hours_although_feasible, Answers),
    Answers == [timing_not_met([later_than_72_hours_although_feasible]) - [cite(adgm_dpr_2021_s_32_1)]].
test(every_failure_is_named_in_order) :-
    adgm_breach_commissioner_timing([attribute(notified_without_undue_delay, false), attribute(hours_from_awareness_to_notification, 80), attribute(notification_within_72_hours_feasible, true), attribute(notification_accompanied_by_reasons_for_delay, false)], timing_not_met([undue_delay, later_than_72_hours_although_feasible, no_reasons_for_delay]), [cite(adgm_dpr_2021_s_32_1)]).
test(undue_delay_settles_without_the_hours) :-
    adgm_breach_commissioner_timing([attribute(notified_without_undue_delay, false), attribute(notification_within_72_hours_feasible, false), attribute(notification_accompanied_by_reasons_for_delay, true)], timing_not_met([undue_delay]), [cite(adgm_dpr_2021_s_32_1)]).
test(the_hours_are_asked_for_otherwise) :-
    adgm_breach_commissioner_timing([attribute(notified_without_undue_delay, true)], indeterminate([hours_from_awareness_to_notification]), []).
test(an_unsure_delay_within_72_hours_is_referred) :-
    adgm_breach_commissioner_timing([attribute(notified_without_undue_delay, unsure), attribute(hours_from_awareness_to_notification, 10)], needs_legal_review(open_textured(notified_without_undue_delay, cite(adgm_dpr_2021_s_32_1)), [inputs_relied_on([notified_without_undue_delay - unsure])]), []).
test(an_unsure_feasibility_after_72_hours_is_referred) :-
    adgm_breach_commissioner_timing([attribute(notified_without_undue_delay, true), attribute(hours_from_awareness_to_notification, 90), attribute(notification_within_72_hours_feasible, unsure), attribute(notification_accompanied_by_reasons_for_delay, true)], needs_legal_review(open_textured(notification_within_72_hours_feasible, cite(adgm_dpr_2021_s_32_1)), [inputs_relied_on([notification_within_72_hours_feasible - unsure])]), []).
test(all_four_items_are_complete) :-
    subject_content(timing_within_72_hours, Answers),
    Answers == [complete - [cite(adgm_dpr_2021_s_32_3), cite(adgm_dpr_2021_s_32_3_a), cite(adgm_dpr_2021_s_32_3_b), cite(adgm_dpr_2021_s_32_3_c), cite(adgm_dpr_2021_s_32_3_d), cite(adgm_dpr_2021_s_32_4)]].
test(a_missing_item_d_is_named) :-
    subject_content(content_missing_item_d, Answers),
    Answers == [missing_item(item_d_measures_taken_or_proposed) - [cite(adgm_dpr_2021_s_32_3), cite(adgm_dpr_2021_s_32_3_d)]].
test(an_absent_first_item_is_asked_for) :-
    adgm_breach_notice_content([attribute(notification_gives_contact_point, false)], indeterminate([notification_describes_nature_of_breach]), []).
test(the_mark_is_the_end_of_the_hour_three_days_on) :-
    findall(PeriodEnd, adgm_breach_commissioner_period_end(date(2026, 12, 1), 10, PeriodEnd), PeriodEnds),
    PeriodEnds == [period_end(date(2026, 12, 4), 11)].
test(the_mark_for_the_first_hour) :-
    adgm_breach_commissioner_period_end(date(2026, 12, 1), 0, period_end(date(2026, 12, 4), 1)).
test(the_mark_for_the_last_hour_is_hour_24) :-
    adgm_breach_commissioner_period_end(date(2026, 12, 1), 23, period_end(date(2026, 12, 4), 24)).
test(the_mark_crosses_a_leap_day) :-
    adgm_breach_commissioner_period_end(date(2024, 2, 27), 5, period_end(date(2024, 3, 1), 6)).
test(the_mark_in_a_common_year) :-
    adgm_breach_commissioner_period_end(date(2023, 2, 27), 5, period_end(date(2023, 3, 2), 6)).
test(the_mark_crosses_a_year_end) :-
    adgm_breach_commissioner_period_end(date(2025, 12, 30), 8, period_end(date(2026, 1, 2), 9)).
test(the_last_representable_day_gives_a_mark) :-
    adgm_breach_commissioner_period_end(date(9999, 12, 28), 23, period_end(date(9999, 12, 31), 24)).
test(the_first_refused_day_gives_no_mark) :-
    findall(PeriodEnd, adgm_breach_commissioner_period_end(date(9999, 12, 29), 0, PeriodEnd), PeriodEnds),
    PeriodEnds == [input_problems([wrong_type(awareness_date)])].
test(a_non_day_and_hour_24_are_both_named_in_order) :-
    adgm_breach_commissioner_period_end(date(2025, 2, 29), 24, input_problems([wrong_type(awareness_date), wrong_type(awareness_hour)])).
test(hour_23_is_in_type_and_hour_24_is_not) :-
    adgm_breach_commissioner_period_end(date(2026, 12, 1), 23, period_end(_, _)),
    adgm_breach_commissioner_period_end(date(2026, 12, 1), 24, input_problems([wrong_type(awareness_hour)])).
test(unbound_arguments_give_one_refusal) :-
    findall(PeriodEnd, adgm_breach_commissioner_period_end(_, _, PeriodEnd), PeriodEnds),
    PeriodEnds == [input_problems([wrong_type(awareness_date), wrong_type(awareness_hour)])].
test(the_other_reading_starts_the_hour) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(2026, 12, 1), 10, Reading, PeriodEnd), Answers),
    Answers == [drafters_reading(start_of_hour) - period_end(date(2026, 12, 4), 10)].
test(the_other_reading_at_midnight_ends_the_second_day) :-
    notification_period_end_other_reading(date(2026, 12, 1), 0, drafters_reading(start_of_hour), period_end(date(2026, 12, 3), 24)).
test(the_other_reading_on_the_first_day_of_year_one) :-
    notification_period_end_other_reading(date(1, 1, 1), 0, drafters_reading(start_of_hour), period_end(date(1, 1, 3), 24)).
test(the_other_reading_refuses_the_range_end_at_hour_0) :-
    notification_period_end_other_reading(date(9999, 12, 29), 0, drafters_reading(start_of_hour), input_problems([wrong_type(awareness_date)])).
test(a_well_formed_fixture_has_no_problem) :-
    adgm_dpr_breach_notification_profile_for(hours_at_added_maximum, Profile),
    adgm_dpr_breach_notification_input_problems(Profile, []).
test(hours_above_the_added_maximum_is_wrong_type) :-
    adgm_dpr_breach_notification_profile_for(hours_above_added_maximum, Profile),
    adgm_dpr_breach_notification_input_problems(Profile, [wrong_type(hours_from_awareness_to_notification)]).
test(an_unknown_key_is_an_input_problem_of_every_query) :-
    adgm_dpr_breach_notification_profile_for(unknown_key_profile, Profile),
    adgm_breach_notifications_due(Profile, input_problems([unknown_key(favourite_colour)]), []),
    adgm_breach_commissioner_timing(Profile, input_problems([unknown_key(favourite_colour)]), []),
    adgm_breach_notice_content(Profile, input_problems([unknown_key(favourite_colour)]), []).
test(an_unbound_profile_is_not_an_attribute_list) :-
    findall(Problems, adgm_dpr_breach_notification_input_problems(_, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_partial_list_is_not_an_attribute_list) :-
    adgm_dpr_breach_notification_input_problems([attribute(actor_role, controller)|_], [wrong_type(profile)]).
test(a_repeated_key_is_a_duplicate_only) :-
    adgm_dpr_breach_notification_input_problems([attribute(actor_role, controller), attribute(actor_role, unsure)], [duplicate_key(actor_role)]).
test(an_unknown_key_value_is_never_checked) :-
    adgm_dpr_breach_notification_input_problems([attribute(favourite_colour, _)], [unknown_key(favourite_colour)]).
test(two_unbound_keys_are_two_unknown_keys) :-
    adgm_dpr_breach_notification_input_problems([attribute(FirstKey, true), attribute(SecondKey, true)], [unknown_key(ReportedFirst), unknown_key(ReportedSecond)]),
    ReportedFirst == FirstKey,
    ReportedSecond == SecondKey.
test(an_unbound_contract_value_is_wrong_type) :-
    adgm_dpr_breach_notification_input_problems([attribute(personal_data_breach, _)], [wrong_type(personal_data_breach)]).
test(what_if_unsure_effort_refers_the_matter) :-
    adgm_dpr_breach_notification_profile_for(controller_high_risk_communicates, Profile),
    adgm_dpr_breach_notification_what_if(Profile, communication_involves_disproportionate_effort, unsure, referred_to_lawyer).
test(what_if_no_establishment_takes_the_matter_outside) :-
    adgm_dpr_breach_notification_profile_for(processor_in_scope, Profile),
    adgm_dpr_breach_notification_what_if(Profile, processing_in_context_of_adgm_establishment, false, outside_regulations).
test(the_key_schema_holds_the_eighteen_keys) :-
    adgm_dpr_breach_notification_profile_keys(Keys),
    length(Keys, 18).

status_in_values(StatusValues, Status) :-
    member(Status, StatusValues).

test(an_unsure_breach_for_a_processor_is_not_a_duty, fail) :-
    adgm_dpr_breach_notification_profile_for(processor_breach_unsure, Profile),
    adgm_breach_notifications_due(Profile, duties_due(_), _).
test(no_breach_in_scope_is_not_a_duty, fail) :-
    adgm_dpr_breach_notification_profile_for(no_breach_in_scope, Profile),
    adgm_breach_notifications_due(Profile, duties_due(_), _).
test(no_breach_with_an_unsure_scope_key_is_not_none_required, fail) :-
    adgm_dpr_breach_notification_profile_for(no_breach_scope_unsure, Profile),
    adgm_breach_notifications_due(Profile, none_required, _).
test(an_absent_establishment_key_is_not_outside, fail) :-
    adgm_dpr_breach_notification_profile_for(establishment_key_absent, Profile),
    adgm_breach_notifications_due(Profile, needs_legal_review(_, _), _).
test(disproportionate_effort_is_not_the_individual_communication, fail) :-
    adgm_dpr_breach_notification_profile_for(controller_high_risk_public_communication, Profile),
    adgm_breach_notifications_due(Profile, duties_due([controller_notifies_commissioner, controller_documents_breach, controller_communicates_to_data_subject]), _).
test(a_stated_referral_carries_no_provenance_item, fail) :-
    adgm_dpr_breach_notification_profile_for(controller_high_risk_effort_unsure, Profile),
    adgm_breach_notifications_due(Profile, needs_legal_review(_, [_, provenance(_, _)]), _).
test(a_stated_not_governed_here_carries_no_provenance_item, fail) :-
    adgm_dpr_breach_notification_profile_for(outside_establishment, Profile),
    adgm_breach_notifications_due(Profile, needs_legal_review(_, [_, provenance(_, _)]), _).
test(at_73_hours_without_reasons_the_timing_is_not_within, fail) :-
    adgm_dpr_breach_notification_profile_for(timing_73_hours_no_reasons, Profile),
    adgm_breach_commissioner_timing(Profile, timing_met(_), _).
test(a_missing_item_d_is_not_complete, fail) :-
    adgm_dpr_breach_notification_profile_for(content_missing_item_d, Profile),
    adgm_breach_notice_content(Profile, complete, _).
test(the_first_refused_day_is_not_a_mark, fail) :-
    adgm_breach_commissioner_period_end(date(9999, 12, 29), 0, period_end(_, _)).
test(the_other_reading_is_never_the_bare_atom, fail) :-
    notification_period_end_other_reading(date(2026, 12, 1), 10, start_of_hour, _).

cp_test_names([every_subject_has_an_expected_status, each_subject_resolves_to_exactly_its_expected_status, every_expected_status_is_a_status_value, every_subject_is_resolvable, each_checklist_has_its_expected_length, the_checklist_cites_every_item, the_checklist_names_the_high_risk_ground_with_its_section, the_checklist_marks_an_absent_ground_unknown, the_processor_verdict_cites_section_32_2, the_outside_verdict_cites_section_2_1, the_status_projection_agrees, a_processor_in_scope_notifies_the_controller, an_unsure_breach_for_a_processor_is_referred, no_breach_in_scope_needs_nothing, no_breach_with_an_unsure_scope_key_is_referred, outside_material_scope_is_not_governed_here, personal_or_household_processing_is_not_governed_here, no_adgm_establishment_is_not_governed_here, an_absent_establishment_key_is_asked_for, an_unlikely_risk_leaves_documentation_only, an_absent_risk_judgement_is_asked_for, an_unsure_risk_judgement_is_referred, no_high_risk_gives_two_duties, a_high_risk_gives_the_communication_to_the_data_subject, disproportionate_effort_gives_a_public_communication, encryption_removes_the_communication, an_unsure_effort_judgement_is_referred, a_provenance_item_may_follow_the_inputs_relied_on, at_72_hours_the_timing_is_met, at_73_hours_without_reasons_the_timing_is_not_met, at_73_hours_with_reasons_where_not_feasible_the_timing_is_met, reasons_do_not_cure_a_feasible_72_hours, every_failure_is_named_in_order, undue_delay_settles_without_the_hours, the_hours_are_asked_for_otherwise, an_unsure_delay_within_72_hours_is_referred, an_unsure_feasibility_after_72_hours_is_referred, all_four_items_are_complete, a_missing_item_d_is_named, an_absent_first_item_is_asked_for, the_mark_is_the_end_of_the_hour_three_days_on, the_mark_for_the_first_hour, the_mark_for_the_last_hour_is_hour_24, the_mark_crosses_a_leap_day, the_mark_in_a_common_year, the_mark_crosses_a_year_end, the_last_representable_day_gives_a_mark, the_first_refused_day_gives_no_mark, a_non_day_and_hour_24_are_both_named_in_order, hour_23_is_in_type_and_hour_24_is_not, unbound_arguments_give_one_refusal, the_other_reading_starts_the_hour, the_other_reading_at_midnight_ends_the_second_day, the_other_reading_on_the_first_day_of_year_one, the_other_reading_refuses_the_range_end_at_hour_0, a_well_formed_fixture_has_no_problem, hours_above_the_added_maximum_is_wrong_type, an_unknown_key_is_an_input_problem_of_every_query, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, a_repeated_key_is_a_duplicate_only, an_unknown_key_value_is_never_checked, two_unbound_keys_are_two_unknown_keys, an_unbound_contract_value_is_wrong_type, what_if_unsure_effort_refers_the_matter, what_if_no_establishment_takes_the_matter_outside, the_key_schema_holds_the_eighteen_keys]).
cp_test_fail_names([an_unsure_breach_for_a_processor_is_not_a_duty, no_breach_in_scope_is_not_a_duty, no_breach_with_an_unsure_scope_key_is_not_none_required, an_absent_establishment_key_is_not_outside, disproportionate_effort_is_not_the_individual_communication, a_stated_referral_carries_no_provenance_item, a_stated_not_governed_here_carries_no_provenance_item, at_73_hours_without_reasons_the_timing_is_not_within, a_missing_item_d_is_not_complete, the_first_refused_day_is_not_a_mark, the_other_reading_is_never_the_bare_atom]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
