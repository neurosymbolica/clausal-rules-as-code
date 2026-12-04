% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_nis_regulations_incident_reporting_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_uk_nis_regulations_incident_reporting, [decide_uk_nis_regulations_incident_reporting/2, uk_nis_regulations_incident_reporting_status/2, incident_reporting_steps/2, reporting_step_timeliness/4, incident_notification_content_check/3, incident_notification_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_fixtures, [uk_nis_regulations_incident_reporting_profile_for/2]).

expected_status(operator_significant_incident, notification_due).
expected_status(operator_insignificant_incident, notification_not_due).
expected_status(operator_impact_unsure, needs_legal_review(open_textured(significant_impact_on_continuity_of_essential_service, cite(uk_si_2018_506_reg_11_1)), [inputs_relied_on([significant_impact_on_continuity_of_essential_service - unsure])])).
expected_status(operator_impact_absent, indeterminate([significant_impact_on_continuity_of_essential_service])).
expected_status(provider_substantial_with_information, notification_due).
expected_status(provider_without_information, notification_not_due).
expected_status(provider_unsure_with_information, needs_legal_review(open_textured(substantial_impact_on_provision_of_digital_service, cite(uk_si_2018_506_reg_12_3)), [inputs_relied_on([substantial_impact_on_provision_of_digital_service - unsure])])).
expected_status(provider_unsure_information_absent, indeterminate([digital_service_provider_has_information_to_assess_impact])).
expected_status(class_absent_needs_class, indeterminate([entity_class])).
expected_status(class_absent_nothing_due, notification_not_due).
expected_status(notification_complete_operator, notification_due).
expected_status(notification_missing_writing_operator, notification_due).
expected_status(operator_delayed_notification, notification_due).
expected_status(notification_complete_provider, notification_due).
expected_status(notification_missing_items_provider, notification_due).
expected_status(malformed_profile, input_problems([unknown_key(unknown_flag)])).

subject_status_matches(Subject) :-
    expected_status(Subject, Expected),
    uk_nis_regulations_incident_reporting_profile_for(Subject, Profile),
    findall(Status, uk_nis_regulations_incident_reporting_status(Profile, Status), Statuses),
    Statuses == [Expected].

test(every_subject_yields_exactly_its_one_status) :-
    findall(Subject, subject_status_matches(Subject), Matching),
    length(Matching, 16).
test(the_due_verdict_carries_its_citation) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_substantial_with_information, Profile),
    findall(Verdict, decide_uk_nis_regulations_incident_reporting(Profile, Verdict), Verdicts),
    Verdicts == [uk_nis_regulations_incident_reporting_verdict(notification_due, [cite(uk_si_2018_506_reg_12_6_a)])].
test(operator_unsure_steps_refer) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_impact_unsure, Profile),
    findall(Steps, incident_reporting_steps(Profile, Steps), Answers),
    Answers == [needs_legal_review(open_textured(significant_impact_on_continuity_of_essential_service, cite(uk_si_2018_506_reg_11_1)), [inputs_relied_on([significant_impact_on_continuity_of_essential_service - unsure])])].
test(classless_with_information_false_owes_nothing) :-
    findall(Steps, incident_reporting_steps([attribute(significant_impact_on_continuity_of_essential_service, false), attribute(substantial_impact_on_provision_of_digital_service, unsure), attribute(digital_service_provider_has_information_to_assess_impact, false)], Steps), Answers),
    Answers == [[]].
test(seventy_two_hours_is_on_time) :-
    uk_nis_regulations_incident_reporting_profile_for(notification_complete_operator, Profile),
    findall(Result, reporting_step_timeliness(Profile, incident_notification, 72, Result), Answers),
    Answers == [on_time].
test(seventy_three_hours_is_late) :-
    uk_nis_regulations_incident_reporting_profile_for(notification_complete_operator, Profile),
    findall(Result, reporting_step_timeliness(Profile, incident_notification, 73, Result), Answers),
    Answers == [late(hour_limit)].
test(zero_hours_is_on_time) :-
    uk_nis_regulations_incident_reporting_profile_for(notification_complete_provider, Profile),
    findall(Result, reporting_step_timeliness(Profile, incident_notification, 0, Result), Answers),
    Answers == [on_time].
test(no_upper_bound_on_hours) :-
    findall(Result, reporting_step_timeliness([], incident_notification, 1000000, Result), Answers),
    Answers == [late(hour_limit)].
test(classless_both_delayed_is_late) :-
    findall(Result, reporting_step_timeliness([attribute(operator_notification_without_undue_delay, false), attribute(provider_notification_without_undue_delay, false)], incident_notification, 72, Result), Answers),
    Answers == [late(without_undue_delay)].
test(classless_one_absent_names_the_class) :-
    findall(Result, reporting_step_timeliness([attribute(operator_notification_without_undue_delay, true)], incident_notification, 5, Result), Answers),
    Answers == [indeterminate([entity_class])].
test(provider_absent_delay_key_is_named) :-
    findall(Result, reporting_step_timeliness([attribute(entity_class, relevant_digital_service_provider), attribute(operator_notification_without_undue_delay, true)], incident_notification, 10, Result), Answers),
    Answers == [indeterminate([provider_notification_without_undue_delay])].
test(operator_delay_unsure_refers) :-
    findall(Result, reporting_step_timeliness([attribute(entity_class, operator_of_essential_services), attribute(operator_notification_without_undue_delay, unsure)], incident_notification, 10, Result), Answers),
    Answers == [needs_legal_review(open_textured(operator_notification_without_undue_delay, cite(uk_si_2018_506_reg_11_3_b_i)), [inputs_relied_on([operator_notification_without_undue_delay - unsure])])].
test(provider_missing_items_in_list_order) :-
    uk_nis_regulations_incident_reporting_profile_for(notification_missing_items_provider, Profile),
    findall(Result - Citations, incident_notification_content_check(Profile, Result, Citations), Answers),
    Answers == [requirements_not_met([in_writing, duration_of_incident]) - [cite(uk_si_2018_506_reg_12_3), cite(uk_si_2018_506_reg_12_5), cite(uk_si_2018_506_reg_12_6_b)]].
test(operator_does_not_read_the_provider_item) :-
    findall(Result - Citations, incident_notification_content_check([attribute(entity_class, operator_of_essential_services), attribute(notification_made_in_writing, true), attribute(notification_gives_name_and_services, true), attribute(notification_gives_time_incident_occurred, true), attribute(notification_gives_duration_of_incident, true), attribute(notification_gives_nature_and_impact_of_incident, true), attribute(notification_gives_cross_border_impact_information, true), attribute(notification_gives_other_helpful_information, true), attribute(notification_in_form_and_manner_determined_by_competent_authority, true), attribute(notification_sufficient_to_determine_cross_border_significance, false)], Result, Citations), Answers),
    Answers == [all_requirements_met - [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_3_a), cite(uk_si_2018_506_reg_11_3_b_ii), cite(uk_si_2018_506_reg_11_4)]].
test(provider_unsure_refers_with_seven_pairs) :-
    findall(Result - Citations, incident_notification_content_check([attribute(entity_class, relevant_digital_service_provider), attribute(notification_made_in_writing, true), attribute(notification_gives_name_and_services, true), attribute(notification_gives_time_incident_occurred, true), attribute(notification_gives_duration_of_incident, false), attribute(notification_gives_nature_and_impact_of_incident, unsure), attribute(notification_gives_cross_border_impact_information, true), attribute(notification_gives_other_helpful_information, true), attribute(notification_sufficient_to_determine_cross_border_significance, unsure)], Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(notification_gives_nature_and_impact_of_incident, cite(uk_si_2018_506_reg_12_5_d)), [inputs_relied_on([notification_gives_name_and_services - true, notification_gives_time_incident_occurred - true, notification_gives_duration_of_incident - false, notification_gives_nature_and_impact_of_incident - unsure, notification_gives_cross_border_impact_information - true, notification_gives_other_helpful_information - true, notification_sufficient_to_determine_cross_border_significance - unsure])]) - []].
test(provider_absent_key_named_past_an_unsure_one) :-
    findall(Result - Citations, incident_notification_content_check([attribute(entity_class, relevant_digital_service_provider), attribute(notification_made_in_writing, true), attribute(notification_gives_name_and_services, unsure), attribute(notification_gives_time_incident_occurred, true), attribute(notification_gives_duration_of_incident, true), attribute(notification_gives_nature_and_impact_of_incident, true), attribute(notification_gives_cross_border_impact_information, true), attribute(notification_gives_other_helpful_information, true)], Result, Citations), Answers),
    Answers == [indeterminate([notification_sufficient_to_determine_cross_border_significance]) - []].
test(own_end_across_the_year_end_at_hour_23) :-
    findall(PeriodEnd, incident_notification_period_end(date(2026, 12, 31), 23, PeriodEnd), Answers),
    Answers == [period_end(date(2027, 1, 3), 24)].
test(other_end_across_the_year_end_at_hour_23) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(2026, 12, 31), 23, Reading, PeriodEnd), Answers),
    Answers == [drafters_reading(start_of_hour) - period_end(date(2027, 1, 3), 23)].
test(own_end_at_hour_zero) :-
    findall(PeriodEnd, incident_notification_period_end(date(2026, 12, 30), 0, PeriodEnd), Answers),
    Answers == [period_end(date(2027, 1, 2), 1)].
test(other_end_at_hour_zero_is_the_end_of_the_second_day) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(2026, 12, 30), 0, Reading, PeriodEnd), Answers),
    Answers == [drafters_reading(start_of_hour) - period_end(date(2027, 1, 1), 24)].
test(own_end_across_a_common_february) :-
    findall(PeriodEnd, incident_notification_period_end(date(2027, 2, 27), 10, PeriodEnd), Answers),
    Answers == [period_end(date(2027, 3, 2), 11)].
test(own_end_on_the_last_computable_day) :-
    findall(PeriodEnd, incident_notification_period_end(date(9999, 12, 28), 23, PeriodEnd), Answers),
    Answers == [period_end(date(9999, 12, 31), 24)].
test(other_reading_refuses_30_december_9999) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(9999, 12, 30), 5, Reading, PeriodEnd), Answers),
    Answers == [drafters_reading(start_of_hour) - input_problems([wrong_type(awareness_date)])].

cp_test_names([every_subject_yields_exactly_its_one_status, the_due_verdict_carries_its_citation, operator_unsure_steps_refer, classless_with_information_false_owes_nothing, seventy_two_hours_is_on_time, seventy_three_hours_is_late, zero_hours_is_on_time, no_upper_bound_on_hours, classless_both_delayed_is_late, classless_one_absent_names_the_class, provider_absent_delay_key_is_named, operator_delay_unsure_refers, provider_missing_items_in_list_order, operator_does_not_read_the_provider_item, provider_unsure_refers_with_seven_pairs, provider_absent_key_named_past_an_unsure_one, own_end_across_the_year_end_at_hour_23, other_end_across_the_year_end_at_hour_23, own_end_at_hour_zero, other_end_at_hour_zero_is_the_end_of_the_second_day, own_end_across_a_common_february, own_end_on_the_last_computable_day, other_reading_refuses_30_december_9999]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
