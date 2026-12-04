% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_reporting_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_incident_reporting_dora_incident_reporting, [decide_dora_incident_reporting/2, dora_incident_reporting_status/2, dora_incident_reporting_checklist/2, dora_incident_reporting_decision_resolvable/1, dora_incident_reporting_status_values/1]).
:- use_module(m__eu_dora_incident_reporting_fixtures, [dora_incident_reporting_subject/1, dora_incident_reporting_profile_for/2, dora_incident_reporting_assess/2]).
:- use_module(m__eu_dora_incident_reporting_dora_incident_reporting, [major_ict_incident_status/3, dora_reporting_steps/2, client_information_status/3, initial_notification_timeliness/5, intermediate_report_timeliness/3]).
:- use_module(m__eu_dora_incident_reporting_queries, [dora_incident_reporting_what_if/4]).
:- use_module(m__eu_dora_incident_reporting_kernel, [dora_incident_reporting_input_problems/2]).

expected_status(major_by_malicious_access, major).
expected_status(not_major_no_critical_services, not_major).
expected_status(major_by_two_thresholds, major).
expected_status(malicious_access_not_met_one_other_threshold, not_major).
expected_status(major_by_recorded_classification_with_contrary_critical_services, major).
expected_status(recorded_not_major_with_contrary_critical_services, not_major).
expected_status(indeterminate_names_data_losses_malicious_access, indeterminate([data_losses_malicious_access_threshold_met])).
expected_status(referral_on_critical_services, needs_legal_review(open_textured(critical_services_affected, cite(eu_reg_2024_1772_art_6)), [inputs_relied_on([critical_services_affected - unsure, data_losses_malicious_access_threshold_met - true])])).
expected_status(clients_impact_absent_named_first, indeterminate([critical_services_affected])).
expected_status(clients_inform, major).
expected_status(clients_no_impact, major).
expected_status(bad_profile_duplicate_and_unknown, input_problems([duplicate_key(critical_services_affected), unknown_key(colour)])).
expected_status(weekend_extension_refused, indeterminate([critical_services_affected])).

subject_has_expected_status(Subject) :-
    expected_status(Subject, Expected),
    findall(Status, dora_incident_reporting_assess(Subject, dora_incident_reporting_verdict(Status, _)), Statuses),
    Statuses == [Expected].

subject_has_checklist(Subject) :-
    dora_incident_reporting_profile_for(Subject, Profile),
    dora_incident_reporting_checklist(Profile, [_FirstItem|_OtherItems]).

subject_is_resolvable(Subject) :-
    dora_incident_reporting_profile_for(Subject, Profile),
    dora_incident_reporting_decision_resolvable(Profile).

test(every_subject_has_an_expected_status) :-
    findall(Subject, dora_incident_reporting_subject(Subject), Subjects),
    findall(Expected, expected_status(Expected, _), ExpectedSubjects),
    clausal_msort(Subjects, SortedSubjects),
    clausal_msort(ExpectedSubjects, SortedExpected),
    SortedSubjects == SortedExpected.
test(every_subject_resolves_to_its_expected_status) :-
    findall(Subject, dora_incident_reporting_subject(Subject), Subjects),
    maplist(subject_has_expected_status, Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, dora_incident_reporting_subject(Subject), Subjects),
    maplist(subject_has_checklist, Subjects).
test(every_subject_is_resolvable) :-
    findall(Subject, dora_incident_reporting_subject(Subject), Subjects),
    maplist(subject_is_resolvable, Subjects).
test(final_statuses_are_in_the_status_vocabulary) :-
    dora_incident_reporting_status_values(StatusValues),
    StatusValues == [major, not_major],
    dora_incident_reporting_profile_for(major_by_two_thresholds, Profile),
    dora_incident_reporting_status(Profile, Status),
    member(Status, StatusValues).
test(malicious_access_is_major_with_its_citation) :-
    dora_incident_reporting_profile_for(major_by_malicious_access, Profile),
    findall(Status - Citations, major_ict_incident_status(Profile, Status, Citations), Answers),
    Answers == [major - [cite(eu_reg_2024_1772_art_8_1)]].
test(no_critical_services_is_not_major) :-
    dora_incident_reporting_profile_for(not_major_no_critical_services, Profile),
    findall(Status - Citations, major_ict_incident_status(Profile, Status, Citations), Answers),
    Answers == [not_major - [cite(eu_reg_2024_1772_art_8_1)]].
test(exactly_two_other_thresholds_is_major) :-
    dora_incident_reporting_profile_for(major_by_two_thresholds, Profile),
    major_ict_incident_status(Profile, major, [cite(eu_reg_2024_1772_art_8_1)]).
test(one_other_threshold_is_not_major) :-
    dora_incident_reporting_profile_for(malicious_access_not_met_one_other_threshold, Profile),
    major_ict_incident_status(Profile, not_major, [cite(eu_reg_2024_1772_art_8_1)]).
test(recorded_major_overrides_contrary_critical_services) :-
    dora_incident_reporting_profile_for(major_by_recorded_classification_with_contrary_critical_services, Profile),
    findall(Status - Citations, major_ict_incident_status(Profile, Status, Citations), Answers),
    Answers == [major - [cite(eu_reg_2024_1772_art_8_1), cite(eu_reg_2022_2554_art_18_1)]].
test(recorded_not_major_changes_nothing) :-
    dora_incident_reporting_profile_for(recorded_not_major_with_contrary_critical_services, Profile),
    findall(Status - Citations, major_ict_incident_status(Profile, Status, Citations), Answers),
    Answers == [not_major - [cite(eu_reg_2024_1772_art_8_1)]].
test(unsure_critical_services_names_absent_malicious_access) :-
    dora_incident_reporting_profile_for(indeterminate_names_data_losses_malicious_access, Profile),
    findall(Status - Citations, major_ict_incident_status(Profile, Status, Citations), Answers),
    Answers == [indeterminate([data_losses_malicious_access_threshold_met]) - []].
test(unsure_critical_services_with_threshold_met_refers) :-
    dora_incident_reporting_profile_for(referral_on_critical_services, Profile),
    findall(Status, major_ict_incident_status(Profile, Status, []), Answers),
    Answers == [needs_legal_review(open_textured(critical_services_affected, cite(eu_reg_2024_1772_art_6)), [inputs_relied_on([critical_services_affected - unsure, data_losses_malicious_access_threshold_met - true])])].
test(referral_context_takes_a_provenance_item_after_inputs_relied_on) :-
    dora_incident_reporting_profile_for(referral_on_critical_services, Profile),
    major_ict_incident_status(Profile, needs_legal_review(Reason, [InputsItem]), []),
    Reason == open_textured(critical_services_affected, cite(eu_reg_2024_1772_art_6)),
    Extended = [InputsItem, provenance(major_ict_incident_status, [cite(eu_reg_2024_1772_art_8_1)])],
    Extended = [inputs_relied_on(Pairs), provenance(Clause, Citations)],
    Pairs == [critical_services_affected - unsure, data_losses_malicious_access_threshold_met - true],
    Clause == major_ict_incident_status,
    Citations == [cite(eu_reg_2024_1772_art_8_1)].
test(bad_profile_gives_input_problems) :-
    dora_incident_reporting_profile_for(bad_profile_duplicate_and_unknown, Profile),
    major_ict_incident_status(Profile, input_problems([duplicate_key(critical_services_affected), unknown_key(colour)]), []).
test(input_check_on_a_good_profile_is_empty) :-
    dora_incident_reporting_profile_for(major_by_malicious_access, Profile),
    findall(Problems, dora_incident_reporting_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(major_incident_has_the_four_reports_in_order) :-
    dora_incident_reporting_profile_for(major_by_malicious_access, Profile),
    findall(Steps, dora_reporting_steps(Profile, Steps), Answers),
    Answers == [[step_due(initial_notification, hours_after_classification_and_awareness(4, 24), cite(eu_reg_2025_301_art_5_1_a)), step_due(intermediate_report, hours_after_initial_notification(72), cite(eu_reg_2025_301_art_5_1_b)), step_due(updated_intermediate_report, when_regular_activities_recovered, cite(eu_reg_2025_301_art_5_1_b)), step_due(final_report, months_after_latest_intermediate_report(1), cite(eu_reg_2025_301_art_5_1_c))]].
test(recorded_major_has_four_reports) :-
    dora_incident_reporting_profile_for(major_by_recorded_classification_with_contrary_critical_services, Profile),
    dora_reporting_steps(Profile, Steps),
    length(Steps, 4).
test(not_major_has_no_reports) :-
    dora_incident_reporting_profile_for(not_major_no_critical_services, Profile),
    findall(Steps, dora_reporting_steps(Profile, Steps), Answers),
    Answers == [[]].
test(referral_passes_through_the_reports) :-
    dora_incident_reporting_profile_for(referral_on_critical_services, Profile),
    dora_reporting_steps(Profile, Steps),
    Steps == needs_legal_review(open_textured(critical_services_affected, cite(eu_reg_2024_1772_art_6)), [inputs_relied_on([critical_services_affected - unsure, data_losses_malicious_access_threshold_met - true])]).
test(missing_key_passes_through_the_reports) :-
    dora_incident_reporting_profile_for(indeterminate_names_data_losses_malicious_access, Profile),
    dora_reporting_steps(Profile, indeterminate([data_losses_malicious_access_threshold_met])).
test(major_with_client_impact_informs_clients) :-
    dora_incident_reporting_profile_for(clients_inform, Profile),
    findall(Status - Citations, client_information_status(Profile, Status, Citations), Answers),
    Answers == [inform_clients - [cite(eu_reg_2022_2554_art_19_3)]].
test(major_without_client_impact_has_no_duty) :-
    dora_incident_reporting_profile_for(clients_no_impact, Profile),
    findall(Status - Citations, client_information_status(Profile, Status, Citations), Answers),
    Answers == [no_client_information_duty - [cite(eu_reg_2022_2554_art_19_3)]].
test(absent_client_impact_is_named_first) :-
    dora_incident_reporting_profile_for(clients_impact_absent_named_first, Profile),
    findall(Status, client_information_status(Profile, Status, []), Answers),
    Answers == [indeterminate([impact_on_financial_interests_of_clients])].
test(not_major_has_no_client_duty) :-
    dora_incident_reporting_profile_for(not_major_no_critical_services, Profile),
    client_information_status(Profile, no_client_information_duty, [cite(eu_reg_2022_2554_art_19_3)]).
test(initial_notification_at_both_limits_is_on_time) :-
    dora_incident_reporting_profile_for(weekend_extension_refused, Profile),
    findall(Result, initial_notification_timeliness(Profile, 20, 4, 24, Result), Answers),
    Answers == [on_time].
test(initial_notification_one_hour_past_classification_limit_is_late) :-
    dora_incident_reporting_profile_for(weekend_extension_refused, Profile),
    findall(Result, initial_notification_timeliness(Profile, 20, 5, 25, Result), Answers),
    Answers == [late(hour_limit)].
test(initial_notification_one_hour_past_awareness_limit_is_late) :-
    dora_incident_reporting_profile_for(weekend_extension_refused, Profile),
    initial_notification_timeliness(Profile, 20, 4, 25, late(hour_limit)).
test(late_classification_lifts_the_awareness_limit) :-
    dora_incident_reporting_profile_for(weekend_extension_refused, Profile),
    initial_notification_timeliness(Profile, 25, 4, 29, on_time).
test(classification_at_twenty_four_hours_keeps_the_awareness_limit) :-
    dora_incident_reporting_profile_for(weekend_extension_refused, Profile),
    initial_notification_timeliness(Profile, 24, 4, 28, late(hour_limit)).
test(initial_notification_weekend_rule_absent_is_asked) :-
    initial_notification_timeliness([], 2, 5, 7, indeterminate([initial_notification_weekend_extension])).
test(initial_notification_saved_by_the_weekend_rule) :-
    initial_notification_timeliness([attribute(initial_notification_weekend_extension, true)], 2, 5, 7, on_time).
test(initial_notification_bad_count) :-
    initial_notification_timeliness([], 2, -1, 7, input_problems([wrong_type(hours_to_submission)])).
test(intermediate_report_at_seventy_two_hours_is_on_time) :-
    dora_incident_reporting_profile_for(weekend_extension_refused, Profile),
    findall(Result, intermediate_report_timeliness(Profile, 72, Result), Answers),
    Answers == [on_time].
test(intermediate_report_at_seventy_three_hours_is_late) :-
    dora_incident_reporting_profile_for(weekend_extension_refused, Profile),
    findall(Result, intermediate_report_timeliness(Profile, 73, Result), Answers),
    Answers == [late(hour_limit)].
test(intermediate_report_weekend_rule_absent_is_asked) :-
    intermediate_report_timeliness([attribute(initial_notification_weekend_extension, true)], 73, indeterminate([intermediate_report_weekend_extension])).
test(intermediate_report_saved_by_the_weekend_rule) :-
    intermediate_report_timeliness([attribute(intermediate_report_weekend_extension, true)], 73, on_time).
test(facade_verdict_carries_the_citations) :-
    dora_incident_reporting_profile_for(major_by_two_thresholds, Profile),
    decide_dora_incident_reporting(Profile, dora_incident_reporting_verdict(major, [cite(eu_reg_2024_1772_art_8_1)])).
test(checklist_of_a_major_incident_is_cited) :-
    dora_incident_reporting_profile_for(major_by_malicious_access, Profile),
    dora_incident_reporting_checklist(Profile, Items),
    member(item(critical_services, met, cite(eu_reg_2024_1772_art_6)), Items),
    member(item(malicious_access_threshold, met, cite(eu_reg_2024_1772_art_9_5_b)), Items).
test(what_if_one_more_threshold_turns_major) :-
    dora_incident_reporting_profile_for(malicious_access_not_met_one_other_threshold, Profile),
    findall(NewStatus, dora_incident_reporting_what_if(Profile, duration_and_service_downtime_threshold_met, true, NewStatus), Answers),
    Answers == [major].
test(what_if_critical_services_false_turns_not_major) :-
    dora_incident_reporting_profile_for(major_by_malicious_access, Profile),
    dora_incident_reporting_what_if(Profile, critical_services_affected, false, not_major).

test(no_critical_services_is_not_major_twin, fail) :-
    dora_incident_reporting_profile_for(not_major_no_critical_services, Profile),
    major_ict_incident_status(Profile, major, _).
test(one_other_threshold_is_not_major_twin, fail) :-
    dora_incident_reporting_profile_for(malicious_access_not_met_one_other_threshold, Profile),
    major_ict_incident_status(Profile, major, _).
test(referral_context_holds_no_provenance_item, fail) :-
    dora_incident_reporting_profile_for(referral_on_critical_services, Profile),
    major_ict_incident_status(Profile, needs_legal_review(_, Context), []),
    member(provenance(_, _), Context).
test(major_without_client_impact_has_no_duty_twin, fail) :-
    dora_incident_reporting_profile_for(clients_no_impact, Profile),
    client_information_status(Profile, inform_clients, _).
test(initial_notification_one_hour_past_awareness_limit_is_late_twin, fail) :-
    dora_incident_reporting_profile_for(weekend_extension_refused, Profile),
    initial_notification_timeliness(Profile, 20, 4, 25, on_time).
test(intermediate_report_at_seventy_three_hours_is_late_twin, fail) :-
    dora_incident_reporting_profile_for(weekend_extension_refused, Profile),
    intermediate_report_timeliness(Profile, 73, on_time).

cp_test_names([every_subject_has_an_expected_status, every_subject_resolves_to_its_expected_status, every_subject_has_a_non_empty_checklist, every_subject_is_resolvable, final_statuses_are_in_the_status_vocabulary, malicious_access_is_major_with_its_citation, no_critical_services_is_not_major, exactly_two_other_thresholds_is_major, one_other_threshold_is_not_major, recorded_major_overrides_contrary_critical_services, recorded_not_major_changes_nothing, unsure_critical_services_names_absent_malicious_access, unsure_critical_services_with_threshold_met_refers, referral_context_takes_a_provenance_item_after_inputs_relied_on, bad_profile_gives_input_problems, input_check_on_a_good_profile_is_empty, major_incident_has_the_four_reports_in_order, recorded_major_has_four_reports, not_major_has_no_reports, referral_passes_through_the_reports, missing_key_passes_through_the_reports, major_with_client_impact_informs_clients, major_without_client_impact_has_no_duty, absent_client_impact_is_named_first, not_major_has_no_client_duty, initial_notification_at_both_limits_is_on_time, initial_notification_one_hour_past_classification_limit_is_late, initial_notification_one_hour_past_awareness_limit_is_late, late_classification_lifts_the_awareness_limit, classification_at_twenty_four_hours_keeps_the_awareness_limit, initial_notification_weekend_rule_absent_is_asked, initial_notification_saved_by_the_weekend_rule, initial_notification_bad_count, intermediate_report_at_seventy_two_hours_is_on_time, intermediate_report_at_seventy_three_hours_is_late, intermediate_report_weekend_rule_absent_is_asked, intermediate_report_saved_by_the_weekend_rule, facade_verdict_carries_the_citations, checklist_of_a_major_incident_is_cited, what_if_one_more_threshold_turns_major, what_if_critical_services_false_turns_not_major]).
cp_test_fail_names([no_critical_services_is_not_major_twin, one_other_threshold_is_not_major_twin, referral_context_holds_no_provenance_item, major_without_client_impact_has_no_duty_twin, initial_notification_one_hour_past_awareness_limit_is_late_twin, intermediate_report_at_seventy_three_hours_is_late_twin]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
