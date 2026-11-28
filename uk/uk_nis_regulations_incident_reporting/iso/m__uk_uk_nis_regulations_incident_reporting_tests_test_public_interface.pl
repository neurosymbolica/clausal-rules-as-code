% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_nis_regulations_incident_reporting_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_uk_nis_regulations_incident_reporting, [decide_uk_nis_regulations_incident_reporting/2, uk_nis_regulations_incident_reporting_status/2, uk_nis_regulations_incident_reporting_checklist/2, uk_nis_regulations_incident_reporting_decision_resolvable/1, uk_nis_regulations_incident_reporting_status_values/1, incident_significance/3, incident_reporting_steps/2, reporting_step_timeliness/4]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_fixtures, [uk_nis_regulations_incident_reporting_subject/1, uk_nis_regulations_incident_reporting_profile_for/2, uk_nis_regulations_incident_reporting_assess/2]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_kernel, [uk_nis_regulations_incident_reporting_input_problems/2]).

expected_status(operator_significant, significant).
expected_status(operator_not_significant, not_significant).
expected_status(operator_impact_unsure, needs_legal_review(open_textured(significant_impact_on_continuity_of_essential_service, cite(uk_si_2018_506_reg_11_1)), [inputs_relied_on([significant_impact_on_continuity_of_essential_service - unsure])])).
expected_status(operator_impact_absent, indeterminate([significant_impact_on_continuity_of_essential_service])).
expected_status(provider_substantial_with_information, significant).
expected_status(provider_substantial_without_information, significant).
expected_status(provider_not_substantial, not_significant).
expected_status(provider_unsure_information_absent, needs_legal_review(open_textured(substantial_impact_on_provision_of_digital_service, cite(uk_si_2018_506_reg_12_3)), [inputs_relied_on([substantial_impact_on_provision_of_digital_service - unsure])])).
expected_status(provider_unsure_with_information, needs_legal_review(open_textured(substantial_impact_on_provision_of_digital_service, cite(uk_si_2018_506_reg_12_3)), [inputs_relied_on([substantial_impact_on_provision_of_digital_service - unsure])])).
expected_status(class_absent_no_duty, indeterminate([entity_class])).
expected_status(class_absent_duty_possible, indeterminate([entity_class])).
expected_status(class_absent_delay_agreeing, indeterminate([entity_class])).
expected_status(duplicate_key_profile, input_problems([duplicate_key(entity_class)])).
expected_status(wrong_type_profile, input_problems([wrong_type(digital_service_provider_has_information_to_assess_impact)])).
expected_status(unknown_key_profile, input_problems([unknown_key(colour)])).

expected_steps(operator_significant, [step_due(incident_notification, designated_competent_authority, hours_after_awareness(72), cite(uk_si_2018_506_reg_11_3_b_i))]).
expected_steps(operator_not_significant, []).
expected_steps(operator_impact_unsure, needs_legal_review(open_textured(significant_impact_on_continuity_of_essential_service, cite(uk_si_2018_506_reg_11_1)), [inputs_relied_on([significant_impact_on_continuity_of_essential_service - unsure])])).
expected_steps(operator_impact_absent, indeterminate([significant_impact_on_continuity_of_essential_service])).
expected_steps(provider_substantial_with_information, [step_due(incident_notification, information_commission, hours_after_awareness(72), cite(uk_si_2018_506_reg_12_6_a))]).
expected_steps(provider_substantial_without_information, []).
expected_steps(provider_not_substantial, []).
expected_steps(provider_unsure_information_absent, indeterminate([digital_service_provider_has_information_to_assess_impact])).
expected_steps(provider_unsure_with_information, needs_legal_review(open_textured(substantial_impact_on_provision_of_digital_service, cite(uk_si_2018_506_reg_12_3)), [inputs_relied_on([substantial_impact_on_provision_of_digital_service - unsure])])).
expected_steps(class_absent_no_duty, []).
expected_steps(class_absent_duty_possible, indeterminate([entity_class])).
expected_steps(class_absent_delay_agreeing, indeterminate([entity_class])).
expected_steps(duplicate_key_profile, input_problems([duplicate_key(entity_class)])).
expected_steps(wrong_type_profile, input_problems([wrong_type(digital_service_provider_has_information_to_assess_impact)])).
expected_steps(unknown_key_profile, input_problems([unknown_key(colour)])).

expected_timeliness(operator_significant, 0, on_time).
expected_timeliness(operator_significant, 72, on_time).
expected_timeliness(operator_significant, 73, late(hour_limit)).
expected_timeliness(provider_substantial_with_information, 72, on_time).
expected_timeliness(provider_substantial_with_information, 73, late(hour_limit)).
expected_timeliness(provider_substantial_without_information, 1, late(without_undue_delay)).
expected_timeliness(provider_unsure_information_absent, 1, needs_legal_review(open_textured(provider_notification_without_undue_delay, cite(uk_si_2018_506_reg_12_6_a)), [inputs_relied_on([provider_notification_without_undue_delay - unsure])])).
expected_timeliness(operator_impact_absent, 10, indeterminate([operator_notification_without_undue_delay])).
expected_timeliness(class_absent_delay_agreeing, 72, on_time).
expected_timeliness(class_absent_delay_agreeing, 73, late(hour_limit)).
expected_timeliness(class_absent_duty_possible, 10, indeterminate([entity_class])).
expected_timeliness(duplicate_key_profile, 10, input_problems([duplicate_key(entity_class)])).

subject_status_is_expected(Subject) :-
    expected_status(Subject, Expected),
    findall(Verdict, uk_nis_regulations_incident_reporting_assess(Subject, Verdict), Verdicts),
    Verdicts = [uk_nis_regulations_incident_reporting_verdict(Status, _Citations)],
    Status == Expected.

subject_steps_are_expected(Subject) :-
    expected_steps(Subject, Expected),
    uk_nis_regulations_incident_reporting_profile_for(Subject, Profile),
    findall(Steps, incident_reporting_steps(Profile, Steps), Answers),
    Answers == [Expected].

timeliness_row_holds(Subject - HoursElapsed - Expected) :-
    uk_nis_regulations_incident_reporting_profile_for(Subject, Profile),
    findall(Result, reporting_step_timeliness(Profile, incident_notification, HoursElapsed, Result), Answers),
    Answers == [Expected].

subject_is_resolvable_with_a_checklist(Subject) :-
    uk_nis_regulations_incident_reporting_profile_for(Subject, Profile),
    uk_nis_regulations_incident_reporting_decision_resolvable(Profile),
    uk_nis_regulations_incident_reporting_checklist(Profile, [_FirstItem|_OtherItems]).

test(every_subject_has_an_expected_status_and_steps) :-
    findall(Subject, uk_nis_regulations_incident_reporting_subject(Subject), Subjects),
    findall(Subject, expected_status(Subject, _), StatusSubjects),
    findall(Subject, expected_steps(Subject, _), StepsSubjects),
    clausal_msort(Subjects, Sorted),
    clausal_msort(StatusSubjects, SortedStatus),
    clausal_msort(StepsSubjects, SortedSteps),
    Sorted == SortedStatus,
    Sorted == SortedSteps.
test(every_subject_resolves_to_its_expected_status_once) :-
    findall(Subject, uk_nis_regulations_incident_reporting_subject(Subject), Subjects),
    maplist(subject_status_is_expected, Subjects).
test(operator_significant_is_significant_with_both_citations) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    findall(Status - Citations, incident_significance(Profile, Status, Citations), Answers),
    Answers == [significant - [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_2)]].
test(operator_near_miss_is_not_significant) :-
    uk_nis_regulations_incident_reporting_assess(operator_not_significant, uk_nis_regulations_incident_reporting_verdict(not_significant, [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_2)])).
test(provider_substantial_cites_regulation_twelve) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_substantial_with_information, Profile),
    incident_significance(Profile, significant, Citations),
    Citations == [cite(uk_si_2018_506_reg_12_3), cite(uk_si_2018_506_reg_12_7)].
test(provider_near_miss_is_not_significant) :-
    uk_nis_regulations_incident_reporting_status([attribute(entity_class, relevant_digital_service_provider), attribute(substantial_impact_on_provision_of_digital_service, false)], not_significant).
test(a_non_final_status_has_no_citations) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_impact_unsure, Profile),
    incident_significance(Profile, _Status, Citations),
    Citations == [].
test(an_input_problem_has_no_citations) :-
    uk_nis_regulations_incident_reporting_profile_for(unknown_key_profile, Profile),
    incident_significance(Profile, input_problems([unknown_key(colour)]), Citations),
    Citations == [].
test(the_final_statuses_are_the_status_values) :-
    uk_nis_regulations_incident_reporting_status_values(Values),
    Values == [significant, not_significant].
test(every_subject_resolves_to_its_expected_steps_once) :-
    findall(Subject, uk_nis_regulations_incident_reporting_subject(Subject), Subjects),
    maplist(subject_steps_are_expected, Subjects).
test(the_provider_with_information_owes_the_information_commission) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_substantial_with_information, Profile),
    incident_reporting_steps(Profile, [step_due(incident_notification, information_commission, hours_after_awareness(72), cite(uk_si_2018_506_reg_12_6_a))]).
test(the_provider_without_information_owes_nothing) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_substantial_without_information, Profile),
    incident_reporting_steps(Profile, []).
test(the_operator_notifies_the_designated_competent_authority) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    incident_reporting_steps(Profile, [step_due(incident_notification, designated_competent_authority, hours_after_awareness(72), cite(uk_si_2018_506_reg_11_3_b_i))]).
test(class_absent_no_duty_is_empty_and_its_near_miss_asks_for_the_class) :-
    uk_nis_regulations_incident_reporting_profile_for(class_absent_no_duty, NoDutyProfile),
    uk_nis_regulations_incident_reporting_profile_for(class_absent_duty_possible, PossibleProfile),
    incident_reporting_steps(NoDutyProfile, []),
    incident_reporting_steps(PossibleProfile, indeterminate([entity_class])).
test(every_timeliness_row_holds_once) :-
    findall(Subject - HoursElapsed - Expected, expected_timeliness(Subject, HoursElapsed, Expected), Rows),
    maplist(timeliness_row_holds, Rows).
test(seventy_two_hours_is_on_time) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    reporting_step_timeliness(Profile, incident_notification, 72, on_time).
test(seventy_three_hours_is_late_by_the_hour_limit) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    reporting_step_timeliness(Profile, incident_notification, 73, late(hour_limit)).
test(a_wrong_step_is_a_wrong_type) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    findall(Result, reporting_step_timeliness(Profile, incident_report, 10, Result), Answers),
    Answers == [input_problems([wrong_type(step)])].
test(a_negative_hour_count_is_a_wrong_type) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    findall(Result, reporting_step_timeliness(Profile, incident_notification, -1, Result), Answers),
    Answers == [input_problems([wrong_type(hours_elapsed)])].
test(a_clean_fixture_has_no_input_problem) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_substantial_with_information, Profile),
    findall(Problems, uk_nis_regulations_incident_reporting_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(the_wrong_type_fixture_names_the_crisp_key) :-
    uk_nis_regulations_incident_reporting_profile_for(wrong_type_profile, Profile),
    uk_nis_regulations_incident_reporting_input_problems(Profile, [wrong_type(digital_service_provider_has_information_to_assess_impact)]).
test(the_duplicate_fixture_names_the_duplicate_key) :-
    uk_nis_regulations_incident_reporting_profile_for(duplicate_key_profile, Profile),
    uk_nis_regulations_incident_reporting_input_problems(Profile, [duplicate_key(entity_class)]).
test(a_non_list_profile_is_a_wrong_type) :-
    uk_nis_regulations_incident_reporting_input_problems(not_a_profile, [wrong_type(profile)]).
test(provenance_is_data_in_a_referral_context) :-
    Context = [inputs_relied_on([substantial_impact_on_provision_of_digital_service - unsure]), provenance(provider_steps, [cite(uk_si_2018_506_reg_12_3)])],
    Context = [_Pairs, provenance(Clause, Citations)],
    Clause == provider_steps,
    Citations == [cite(uk_si_2018_506_reg_12_3)].
test(every_subject_is_resolvable_with_a_non_empty_checklist) :-
    findall(Subject, uk_nis_regulations_incident_reporting_subject(Subject), Subjects),
    maplist(subject_is_resolvable_with_a_checklist, Subjects).
test(the_checklist_carries_the_impact_test_and_the_step) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    uk_nis_regulations_incident_reporting_checklist(Profile, Items),
    Items == [item(impact_test, significant, [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_2)]), item(notification_step, [step_due(incident_notification, designated_competent_authority, hours_after_awareness(72), cite(uk_si_2018_506_reg_11_3_b_i))], [])].
test(the_verdict_matches_the_status_projection) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_not_substantial, Profile),
    decide_uk_nis_regulations_incident_reporting(Profile, uk_nis_regulations_incident_reporting_verdict(Status, _Citations)),
    uk_nis_regulations_incident_reporting_status(Profile, Projected),
    Status == Projected.

test(operator_near_miss_is_not_significant_status, fail) :-
    uk_nis_regulations_incident_reporting_assess(operator_not_significant, uk_nis_regulations_incident_reporting_verdict(significant, _)).
test(operator_significant_is_not_not_significant, fail) :-
    uk_nis_regulations_incident_reporting_assess(operator_significant, uk_nis_regulations_incident_reporting_verdict(not_significant, _)).
test(provider_near_miss_is_not_significant_status, fail) :-
    uk_nis_regulations_incident_reporting_assess(provider_not_substantial, uk_nis_regulations_incident_reporting_verdict(significant, _)).
test(the_provider_without_information_owes_no_step, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(provider_substantial_without_information, Profile),
    incident_reporting_steps(Profile, [_|_]).
test(the_operator_does_not_notify_the_information_commission, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    incident_reporting_steps(Profile, [step_due(_, information_commission, _, _)]).
test(seventy_three_hours_is_not_on_time, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    reporting_step_timeliness(Profile, incident_notification, 73, on_time).
test(seventy_two_hours_is_not_late, fail) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    reporting_step_timeliness(Profile, incident_notification, 72, late(_)).

cp_test_names([every_subject_has_an_expected_status_and_steps, every_subject_resolves_to_its_expected_status_once, operator_significant_is_significant_with_both_citations, operator_near_miss_is_not_significant, provider_substantial_cites_regulation_twelve, provider_near_miss_is_not_significant, a_non_final_status_has_no_citations, an_input_problem_has_no_citations, the_final_statuses_are_the_status_values, every_subject_resolves_to_its_expected_steps_once, the_provider_with_information_owes_the_information_commission, the_provider_without_information_owes_nothing, the_operator_notifies_the_designated_competent_authority, class_absent_no_duty_is_empty_and_its_near_miss_asks_for_the_class, every_timeliness_row_holds_once, seventy_two_hours_is_on_time, seventy_three_hours_is_late_by_the_hour_limit, a_wrong_step_is_a_wrong_type, a_negative_hour_count_is_a_wrong_type, a_clean_fixture_has_no_input_problem, the_wrong_type_fixture_names_the_crisp_key, the_duplicate_fixture_names_the_duplicate_key, a_non_list_profile_is_a_wrong_type, provenance_is_data_in_a_referral_context, every_subject_is_resolvable_with_a_non_empty_checklist, the_checklist_carries_the_impact_test_and_the_step, the_verdict_matches_the_status_projection]).
cp_test_fail_names([operator_near_miss_is_not_significant_status, operator_significant_is_not_not_significant, provider_near_miss_is_not_significant_status, the_provider_without_information_owes_no_step, the_operator_does_not_notify_the_information_commission, seventy_three_hours_is_not_on_time, seventy_two_hours_is_not_late]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
