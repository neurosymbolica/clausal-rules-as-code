% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_nis_regulations_incident_reporting_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_uk_nis_regulations_incident_reporting, [decide_uk_nis_regulations_incident_reporting/2, uk_nis_regulations_incident_reporting_checklist/2, incident_significance/3, incident_reporting_steps/2, reporting_step_timeliness/4]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_fixtures, [uk_nis_regulations_incident_reporting_profile_for/2]).

significance_answers(Subject, Answers) :-
    uk_nis_regulations_incident_reporting_profile_for(Subject, Profile),
    findall(Status - Citations, incident_significance(Profile, Status, Citations), Answers).

steps_answers(Subject, Answers) :-
    uk_nis_regulations_incident_reporting_profile_for(Subject, Profile),
    findall(Steps, incident_reporting_steps(Profile, Steps), Answers).

timeliness_answers(Subject, HoursElapsed, Answers) :-
    uk_nis_regulations_incident_reporting_profile_for(Subject, Profile),
    findall(Result, reporting_step_timeliness(Profile, incident_notification, HoursElapsed, Result), Answers).

test(operator_significant_reads_out) :-
    significance_answers(operator_significant, Answers),
    Answers == [significant - [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_2)]].
test(operator_not_significant_reads_out) :-
    significance_answers(operator_not_significant, Answers),
    Answers == [not_significant - [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_2)]].
test(operator_unsure_reads_out_a_referral) :-
    significance_answers(operator_impact_unsure, Answers),
    Answers == [needs_legal_review(open_textured(significant_impact_on_continuity_of_essential_service, cite(uk_si_2018_506_reg_11_1)), [inputs_relied_on([significant_impact_on_continuity_of_essential_service - unsure])]) - []].
test(operator_absent_reads_out_the_missing_key) :-
    significance_answers(operator_impact_absent, Answers),
    Answers == [indeterminate([significant_impact_on_continuity_of_essential_service]) - []].
test(provider_substantial_reads_out) :-
    significance_answers(provider_substantial_with_information, Answers),
    Answers == [significant - [cite(uk_si_2018_506_reg_12_3), cite(uk_si_2018_506_reg_12_7)]].
test(provider_without_information_is_still_significant) :-
    significance_answers(provider_substantial_without_information, Answers),
    Answers == [significant - [cite(uk_si_2018_506_reg_12_3), cite(uk_si_2018_506_reg_12_7)]].
test(provider_not_substantial_reads_out) :-
    significance_answers(provider_not_substantial, Answers),
    Answers == [not_significant - [cite(uk_si_2018_506_reg_12_3), cite(uk_si_2018_506_reg_12_7)]].
test(provider_unsure_reads_out_a_referral) :-
    significance_answers(provider_unsure_information_absent, Answers),
    Answers == [needs_legal_review(open_textured(substantial_impact_on_provision_of_digital_service, cite(uk_si_2018_506_reg_12_3)), [inputs_relied_on([substantial_impact_on_provision_of_digital_service - unsure])]) - []].
test(absent_class_reads_out_the_class) :-
    significance_answers(class_absent_no_duty, Answers),
    Answers == [indeterminate([entity_class]) - []].
test(duplicate_key_reads_out) :-
    significance_answers(duplicate_key_profile, Answers),
    Answers == [input_problems([duplicate_key(entity_class)]) - []].
test(wrong_type_reads_out) :-
    significance_answers(wrong_type_profile, Answers),
    Answers == [input_problems([wrong_type(digital_service_provider_has_information_to_assess_impact)]) - []].
test(unknown_key_reads_out) :-
    significance_answers(unknown_key_profile, Answers),
    Answers == [input_problems([unknown_key(colour)]) - []].
test(operator_step_reads_out) :-
    steps_answers(operator_significant, Answers),
    Answers == [[step_due(incident_notification, designated_competent_authority, hours_after_awareness(72), cite(uk_si_2018_506_reg_11_3_b_i))]].
test(operator_no_step_reads_out) :-
    steps_answers(operator_not_significant, Answers),
    Answers == [[]].
test(operator_unsure_step_reads_out_a_referral) :-
    steps_answers(operator_impact_unsure, Answers),
    Answers == [needs_legal_review(open_textured(significant_impact_on_continuity_of_essential_service, cite(uk_si_2018_506_reg_11_1)), [inputs_relied_on([significant_impact_on_continuity_of_essential_service - unsure])])].
test(operator_absent_step_reads_out) :-
    steps_answers(operator_impact_absent, Answers),
    Answers == [indeterminate([significant_impact_on_continuity_of_essential_service])].
test(provider_step_reads_out) :-
    steps_answers(provider_substantial_with_information, Answers),
    Answers == [[step_due(incident_notification, information_commission, hours_after_awareness(72), cite(uk_si_2018_506_reg_12_6_a))]].
test(provider_without_information_reads_out_no_step) :-
    steps_answers(provider_substantial_without_information, Answers),
    Answers == [[]].
test(provider_not_substantial_reads_out_no_step) :-
    steps_answers(provider_not_substantial, Answers),
    Answers == [[]].
test(provider_unsure_information_absent_names_information) :-
    steps_answers(provider_unsure_information_absent, Answers),
    Answers == [indeterminate([digital_service_provider_has_information_to_assess_impact])].
test(provider_unsure_with_information_refers) :-
    steps_answers(provider_unsure_with_information, Answers),
    Answers == [needs_legal_review(open_textured(substantial_impact_on_provision_of_digital_service, cite(uk_si_2018_506_reg_12_3)), [inputs_relied_on([substantial_impact_on_provision_of_digital_service - unsure])])].
test(absent_class_no_duty_reads_out_no_step) :-
    steps_answers(class_absent_no_duty, Answers),
    Answers == [[]].
test(absent_class_duty_possible_asks_for_class) :-
    steps_answers(class_absent_duty_possible, Answers),
    Answers == [indeterminate([entity_class])].
test(absent_class_impacts_absent_asks_for_class) :-
    steps_answers(class_absent_delay_agreeing, Answers),
    Answers == [indeterminate([entity_class])].
test(duplicate_key_steps_read_out) :-
    steps_answers(duplicate_key_profile, Answers),
    Answers == [input_problems([duplicate_key(entity_class)])].
test(zero_hours_is_on_time) :-
    timeliness_answers(operator_significant, 0, Answers),
    Answers == [on_time].
test(seventy_two_hours_is_on_time) :-
    timeliness_answers(operator_significant, 72, Answers),
    Answers == [on_time].
test(seventy_three_hours_is_late_by_the_hour_limit) :-
    timeliness_answers(operator_significant, 73, Answers),
    Answers == [late(hour_limit)].
test(provider_undue_delay_is_late) :-
    timeliness_answers(provider_substantial_without_information, 10, Answers),
    Answers == [late(without_undue_delay)].
test(provider_unsure_delay_refers) :-
    timeliness_answers(provider_unsure_information_absent, 10, Answers),
    Answers == [needs_legal_review(open_textured(provider_notification_without_undue_delay, cite(uk_si_2018_506_reg_12_6_a)), [inputs_relied_on([provider_notification_without_undue_delay - unsure])])].
test(operator_absent_delay_is_named) :-
    timeliness_answers(operator_impact_unsure, 10, Answers),
    Answers == [indeterminate([operator_notification_without_undue_delay])].
test(absent_class_agreeing_delay_is_on_time) :-
    timeliness_answers(class_absent_delay_agreeing, 10, Answers),
    Answers == [on_time].
test(absent_class_absent_delay_asks_for_class) :-
    timeliness_answers(class_absent_no_duty, 10, Answers),
    Answers == [indeterminate([entity_class])].
test(unknown_key_timeliness_reads_out) :-
    timeliness_answers(unknown_key_profile, 10, Answers),
    Answers == [input_problems([unknown_key(colour)])].
test(profile_problems_come_before_argument_problems) :-
    timeliness_answers(wrong_type_profile, -3, Answers),
    Answers == [input_problems([wrong_type(digital_service_provider_has_information_to_assess_impact), wrong_type(hours_elapsed)])].
test(a_wrong_step_reads_out) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    findall(Result, reporting_step_timeliness(Profile, notification, 10, Result), Answers),
    Answers == [input_problems([wrong_type(step)])].
test(the_verdict_carries_a_citation) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    decide_uk_nis_regulations_incident_reporting(Profile, uk_nis_regulations_incident_reporting_verdict(significant, [_FirstCitation|_OtherCitations])).
test(the_checklist_reads_out_both_rows) :-
    uk_nis_regulations_incident_reporting_profile_for(operator_significant, Profile),
    findall(Items, uk_nis_regulations_incident_reporting_checklist(Profile, Items), Answers),
    Answers == [[item(impact_test, significant, [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_2)]), item(notification_step, [step_due(incident_notification, designated_competent_authority, hours_after_awareness(72), cite(uk_si_2018_506_reg_11_3_b_i))], [])]].

cp_test_names([operator_significant_reads_out, operator_not_significant_reads_out, operator_unsure_reads_out_a_referral, operator_absent_reads_out_the_missing_key, provider_substantial_reads_out, provider_without_information_is_still_significant, provider_not_substantial_reads_out, provider_unsure_reads_out_a_referral, absent_class_reads_out_the_class, duplicate_key_reads_out, wrong_type_reads_out, unknown_key_reads_out, operator_step_reads_out, operator_no_step_reads_out, operator_unsure_step_reads_out_a_referral, operator_absent_step_reads_out, provider_step_reads_out, provider_without_information_reads_out_no_step, provider_not_substantial_reads_out_no_step, provider_unsure_information_absent_names_information, provider_unsure_with_information_refers, absent_class_no_duty_reads_out_no_step, absent_class_duty_possible_asks_for_class, absent_class_impacts_absent_asks_for_class, duplicate_key_steps_read_out, zero_hours_is_on_time, seventy_two_hours_is_on_time, seventy_three_hours_is_late_by_the_hour_limit, provider_undue_delay_is_late, provider_unsure_delay_refers, operator_absent_delay_is_named, absent_class_agreeing_delay_is_on_time, absent_class_absent_delay_asks_for_class, unknown_key_timeliness_reads_out, profile_problems_come_before_argument_problems, a_wrong_step_reads_out, the_verdict_carries_a_citation, the_checklist_reads_out_both_rows]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
