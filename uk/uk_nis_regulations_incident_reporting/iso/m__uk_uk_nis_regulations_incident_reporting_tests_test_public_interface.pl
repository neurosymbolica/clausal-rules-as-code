% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_nis_regulations_incident_reporting_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_uk_nis_regulations_incident_reporting, [decide_uk_nis_regulations_incident_reporting/2, uk_nis_regulations_incident_reporting_status/2, uk_nis_regulations_incident_reporting_checklist/2, uk_nis_regulations_incident_reporting_decision_resolvable/1, uk_nis_regulations_incident_reporting_status_values/1, incident_significance/3, incident_reporting_steps/2, reporting_step_timeliness/4, incident_notification_content_check/3, incident_notification_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_fixtures, [uk_nis_regulations_incident_reporting_subject/1, uk_nis_regulations_incident_reporting_profile_for/2, uk_nis_regulations_incident_reporting_assess/2]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_kernel, [uk_nis_regulations_incident_reporting_input_problems/2]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_queries, [uk_nis_regulations_incident_reporting_what_if/4, uk_nis_regulations_incident_reporting_deadline/4]).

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

subject_status(Subject, Status) :-
    uk_nis_regulations_incident_reporting_subject(Subject),
    uk_nis_regulations_incident_reporting_assess(Subject, uk_nis_regulations_incident_reporting_verdict(Status, _Citations)).

profile_of(Subject, Profile) :-
    uk_nis_regulations_incident_reporting_profile_for(Subject, Profile).

unscored_provenance([]).
unscored_provenance([provenance(_Clause, _Citations)]).

test(every_subject_resolves_to_its_expected_status) :-
    findall(Subject - Status, subject_status(Subject, Status), Pairs),
    findall(Subject - Status, expected_status(Subject, Status), ExpectedPairs),
    clausal_msort(Pairs, SortedPairs),
    clausal_msort(ExpectedPairs, SortedExpectedPairs),
    SortedPairs == SortedExpectedPairs.
test(every_subject_has_one_verdict_and_a_checklist) :-
    findall(Subject, uk_nis_regulations_incident_reporting_subject(Subject), Subjects),
    maplist(one_verdict_with_checklist, Subjects).
test(final_statuses_are_in_the_status_vocabulary) :-
    uk_nis_regulations_incident_reporting_status_values(StatusValues),
    subject_status(operator_significant_incident, DueStatus),
    subject_status(operator_insignificant_incident, NotDueStatus),
    member(DueStatus, StatusValues),
    member(NotDueStatus, StatusValues).
test(operator_significant_is_due) :-
    uk_nis_regulations_incident_reporting_assess(operator_significant_incident, Verdict),
    Verdict == uk_nis_regulations_incident_reporting_verdict(notification_due, [cite(uk_si_2018_506_reg_11_3_b_i)]).
test(operator_insignificant_is_not_due) :-
    profile_of(operator_insignificant_incident, Profile),
    uk_nis_regulations_incident_reporting_status(Profile, notification_not_due).
test(operator_significance_cites_both_paragraphs) :-
    profile_of(operator_significant_incident, Profile),
    findall(Status - Citations, incident_significance(Profile, Status, Citations), Answers),
    Answers == [significant - [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_2)]].
test(operator_insignificance_is_not_significant) :-
    profile_of(operator_insignificant_incident, Profile),
    incident_significance(Profile, not_significant, [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_2)]).
test(operator_steps_name_the_competent_authority) :-
    profile_of(operator_significant_incident, Profile),
    findall(Steps, incident_reporting_steps(Profile, Steps), Answers),
    Answers == [[step_due(incident_notification, designated_competent_authority, hours_after_awareness(72), cite(uk_si_2018_506_reg_11_3_b_i))]].
test(operator_insignificant_owes_no_step) :-
    profile_of(operator_insignificant_incident, Profile),
    findall(Steps, incident_reporting_steps(Profile, Steps), Answers),
    Answers == [[]].
test(a_referral_context_holds_its_pairs_and_at_most_a_provenance) :-
    profile_of(operator_impact_unsure, Profile),
    incident_significance(Profile, needs_legal_review(Reason, [inputs_relied_on(Pairs)|OptionalTail]), []),
    Reason == open_textured(significant_impact_on_continuity_of_essential_service, cite(uk_si_2018_506_reg_11_1)),
    Pairs == [significant_impact_on_continuity_of_essential_service - unsure],
    unscored_provenance(OptionalTail).
test(a_provenance_element_carries_its_clause_and_citations) :-
    Context = [inputs_relied_on([substantial_impact_on_provision_of_digital_service - unsure]), provenance(provider_steps, [cite(uk_si_2018_506_reg_12_3)])],
    Context = [inputs_relied_on(Pairs)|OptionalTail],
    unscored_provenance(OptionalTail),
    OptionalTail = [provenance(Clause, Citations)],
    Clause == provider_steps,
    Citations == [cite(uk_si_2018_506_reg_12_3)],
    Pairs == [substantial_impact_on_provision_of_digital_service - unsure].
test(provider_with_information_notifies_the_information_commission) :-
    profile_of(provider_substantial_with_information, Profile),
    incident_reporting_steps(Profile, Steps),
    Steps == [step_due(incident_notification, information_commission, hours_after_awareness(72), cite(uk_si_2018_506_reg_12_6_a))].
test(provider_without_information_owes_nothing) :-
    profile_of(provider_without_information, Profile),
    incident_reporting_steps(Profile, []),
    uk_nis_regulations_incident_reporting_status(Profile, notification_not_due).
test(provider_significance_cites_regulation_12) :-
    profile_of(provider_substantial_with_information, Profile),
    incident_significance(Profile, significant, Citations),
    clausal_msort(Citations, SortedCitations),
    SortedCitations == [cite(uk_si_2018_506_reg_12_3), cite(uk_si_2018_506_reg_12_7)].
test(provider_unsure_with_information_refers) :-
    profile_of(provider_unsure_with_information, Profile),
    incident_reporting_steps(Profile, Steps),
    Steps == needs_legal_review(open_textured(substantial_impact_on_provision_of_digital_service, cite(uk_si_2018_506_reg_12_3)), [inputs_relied_on([substantial_impact_on_provision_of_digital_service - unsure])]).
test(provider_unsure_information_absent_names_the_information_key) :-
    profile_of(provider_unsure_information_absent, Profile),
    findall(Steps, incident_reporting_steps(Profile, Steps), Answers),
    Answers == [indeterminate([digital_service_provider_has_information_to_assess_impact])].
test(class_absent_needs_the_class) :-
    profile_of(class_absent_needs_class, Profile),
    incident_reporting_steps(Profile, indeterminate([entity_class])).
test(class_absent_nothing_due_for_either_class) :-
    profile_of(class_absent_nothing_due, Profile),
    findall(Steps, incident_reporting_steps(Profile, Steps), Answers),
    Answers == [[]].
test(class_absent_significance_names_the_class) :-
    profile_of(class_absent_nothing_due, Profile),
    incident_significance(Profile, indeterminate([entity_class]), []).
test(at_seventy_two_hours_on_time) :-
    profile_of(notification_complete_operator, Profile),
    findall(Result, reporting_step_timeliness(Profile, incident_notification, 72, Result), Answers),
    Answers == [on_time].
test(at_seventy_three_hours_late) :-
    profile_of(notification_complete_operator, Profile),
    findall(Result, reporting_step_timeliness(Profile, incident_notification, 73, Result), Answers),
    Answers == [late(hour_limit)].
test(delayed_operator_within_the_limit_is_late) :-
    profile_of(operator_delayed_notification, Profile),
    reporting_step_timeliness(Profile, incident_notification, 72, late(without_undue_delay)).
test(provider_prompt_notification_on_time) :-
    profile_of(notification_complete_provider, Profile),
    reporting_step_timeliness(Profile, incident_notification, 0, on_time).
test(timeliness_argument_problems) :-
    profile_of(notification_complete_provider, Profile),
    reporting_step_timeliness(Profile, other_step, -1, Result),
    Result == input_problems([wrong_type(step), wrong_type(hours_elapsed)]).
test(operator_complete_notification_meets_requirements) :-
    profile_of(notification_complete_operator, Profile),
    findall(Result - Citations, incident_notification_content_check(Profile, Result, Citations), [all_requirements_met - Citations]),
    clausal_msort(Citations, SortedCitations),
    SortedCitations == [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_3_a), cite(uk_si_2018_506_reg_11_3_b_ii), cite(uk_si_2018_506_reg_11_4)].
test(operator_missing_writing_is_named) :-
    profile_of(notification_missing_writing_operator, Profile),
    incident_notification_content_check(Profile, Result, [_FirstCitation|_OtherCitations]),
    Result == requirements_not_met([in_writing]).
test(provider_complete_notification_meets_requirements) :-
    profile_of(notification_complete_provider, Profile),
    incident_notification_content_check(Profile, all_requirements_met, Citations),
    clausal_msort(Citations, SortedCitations),
    SortedCitations == [cite(uk_si_2018_506_reg_12_3), cite(uk_si_2018_506_reg_12_5), cite(uk_si_2018_506_reg_12_6_b)].
test(provider_missing_items_in_list_order) :-
    profile_of(notification_missing_items_provider, Profile),
    incident_notification_content_check(Profile, Result, _),
    Result == requirements_not_met([in_writing, duration_of_incident]).
test(own_end_is_three_days_on_at_the_next_hour) :-
    findall(PeriodEnd, incident_notification_period_end(date(2026, 12, 1), 10, PeriodEnd), Answers),
    Answers = [period_end(date(2026, 12, 4), 11)].
test(own_end_at_hour_twenty_three_is_end_of_day) :-
    incident_notification_period_end(date(2026, 12, 30), 23, period_end(date(2027, 1, 2), 24)).
test(own_end_last_accepted_day) :-
    incident_notification_period_end(date(9999, 12, 28), 23, period_end(date(9999, 12, 31), 24)).
test(own_end_first_refused_day) :-
    incident_notification_period_end(date(9999, 12, 29), 0, PeriodEnd),
    PeriodEnd == input_problems([wrong_type(awareness_date)]).
test(own_end_hour_twenty_four_refused) :-
    incident_notification_period_end(date(2026, 12, 1), 24, PeriodEnd),
    PeriodEnd == input_problems([wrong_type(awareness_hour)]).
test(other_reading_one_hour_earlier) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(2026, 12, 1), 10, Reading, PeriodEnd), Answers),
    Answers = [drafters_reading(start_of_hour) - period_end(date(2026, 12, 4), 10)].
test(other_reading_hour_zero_ends_the_second_day) :-
    notification_period_end_other_reading(date(2026, 12, 1), 0, drafters_reading(start_of_hour), period_end(date(2026, 12, 3), 24)).
test(other_reading_keeps_its_label_on_bad_input) :-
    notification_period_end_other_reading(date(9999, 12, 30), 5, Reading, PeriodEnd),
    Reading == drafters_reading(start_of_hour),
    PeriodEnd == input_problems([wrong_type(awareness_date)]).
test(fixture_profiles_are_well_formed) :-
    profile_of(notification_complete_provider, Profile),
    uk_nis_regulations_incident_reporting_input_problems(Profile, []).
test(malformed_fixture_has_an_unknown_key) :-
    profile_of(malformed_profile, Profile),
    uk_nis_regulations_incident_reporting_input_problems(Profile, [unknown_key(unknown_flag)]).
test(a_wrong_class_value_is_wrong_type) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(entity_class, other)], [wrong_type(entity_class)]).
test(what_if_significance_true_makes_the_operator_due) :-
    profile_of(operator_insignificant_incident, Profile),
    findall(Status, uk_nis_regulations_incident_reporting_what_if(Profile, significant_impact_on_continuity_of_essential_service, true, Status), Statuses),
    Statuses == [notification_due].
test(what_if_information_false_makes_the_provider_not_due) :-
    profile_of(provider_substantial_with_information, Profile),
    uk_nis_regulations_incident_reporting_what_if(Profile, digital_service_provider_has_information_to_assess_impact, false, notification_not_due).
test(deadline_for_a_due_provider) :-
    profile_of(provider_substantial_with_information, Profile),
    findall(Deadline, uk_nis_regulations_incident_reporting_deadline(Profile, date(2026, 12, 1), 10, Deadline), Answers),
    Answers == [notification_deadline(incident_notification, information_commission, period_end(date(2026, 12, 4), 11), if_missed(late(hour_limit)), cite(uk_si_2018_506_reg_12_6_a))].
test(deadline_none_when_not_due) :-
    profile_of(provider_without_information, Profile),
    uk_nis_regulations_incident_reporting_deadline(Profile, date(2026, 12, 1), 10, no_notification_due).
test(deadline_passes_a_missing_key_through) :-
    profile_of(class_absent_needs_class, Profile),
    uk_nis_regulations_incident_reporting_deadline(Profile, date(2026, 12, 1), 10, indeterminate([entity_class])).

one_verdict_with_checklist(Subject) :-
    profile_of(Subject, Profile),
    findall(Verdict, decide_uk_nis_regulations_incident_reporting(Profile, Verdict), Verdicts),
    length(Verdicts, 1),
    uk_nis_regulations_incident_reporting_decision_resolvable(Profile),
    uk_nis_regulations_incident_reporting_checklist(Profile, [_FirstItem|_OtherItems]).

test(operator_insignificant_is_never_due, fail) :-
    profile_of(operator_insignificant_incident, Profile),
    uk_nis_regulations_incident_reporting_status(Profile, notification_due).
test(operator_insignificance_is_never_significant, fail) :-
    profile_of(operator_insignificant_incident, Profile),
    incident_significance(Profile, significant, _).
test(a_provenance_tail_is_never_two_elements, fail) :-
    unscored_provenance([provenance(first_clause, []), provenance(second_clause, [])]).
test(provider_without_information_is_never_due, fail) :-
    profile_of(provider_without_information, Profile),
    uk_nis_regulations_incident_reporting_status(Profile, notification_due).
test(at_seventy_two_hours_never_hour_limit_late, fail) :-
    profile_of(notification_complete_operator, Profile),
    reporting_step_timeliness(Profile, incident_notification, 72, late(hour_limit)).
test(delayed_operator_is_never_on_time, fail) :-
    profile_of(operator_delayed_notification, Profile),
    reporting_step_timeliness(Profile, incident_notification, 10, on_time).
test(operator_missing_writing_does_not_meet_requirements, fail) :-
    profile_of(notification_missing_writing_operator, Profile),
    incident_notification_content_check(Profile, all_requirements_met, _).

cp_test_names([every_subject_resolves_to_its_expected_status, every_subject_has_one_verdict_and_a_checklist, final_statuses_are_in_the_status_vocabulary, operator_significant_is_due, operator_insignificant_is_not_due, operator_significance_cites_both_paragraphs, operator_insignificance_is_not_significant, operator_steps_name_the_competent_authority, operator_insignificant_owes_no_step, a_referral_context_holds_its_pairs_and_at_most_a_provenance, a_provenance_element_carries_its_clause_and_citations, provider_with_information_notifies_the_information_commission, provider_without_information_owes_nothing, provider_significance_cites_regulation_12, provider_unsure_with_information_refers, provider_unsure_information_absent_names_the_information_key, class_absent_needs_the_class, class_absent_nothing_due_for_either_class, class_absent_significance_names_the_class, at_seventy_two_hours_on_time, at_seventy_three_hours_late, delayed_operator_within_the_limit_is_late, provider_prompt_notification_on_time, timeliness_argument_problems, operator_complete_notification_meets_requirements, operator_missing_writing_is_named, provider_complete_notification_meets_requirements, provider_missing_items_in_list_order, own_end_is_three_days_on_at_the_next_hour, own_end_at_hour_twenty_three_is_end_of_day, own_end_last_accepted_day, own_end_first_refused_day, own_end_hour_twenty_four_refused, other_reading_one_hour_earlier, other_reading_hour_zero_ends_the_second_day, other_reading_keeps_its_label_on_bad_input, fixture_profiles_are_well_formed, malformed_fixture_has_an_unknown_key, a_wrong_class_value_is_wrong_type, what_if_significance_true_makes_the_operator_due, what_if_information_false_makes_the_provider_not_due, deadline_for_a_due_provider, deadline_none_when_not_due, deadline_passes_a_missing_key_through]).
cp_test_fail_names([operator_insignificant_is_never_due, operator_insignificance_is_never_significant, a_provenance_tail_is_never_two_elements, provider_without_information_is_never_due, at_seventy_two_hours_never_hour_limit_late, delayed_operator_is_never_on_time, operator_missing_writing_does_not_meet_requirements]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
