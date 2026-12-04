% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_controller_processor_duties_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_controller_processor_duties_uae_pdpl_controller_processor_duties, [pdpl_dpo_required/3, pdpl_dpia_required/3, pdpl_dpia_content/3, pdpl_controller_record_content/3, pdpl_processor_record_content/3, pdpl_security_measures/3, decide_uae_pdpl_controller_processor_duties/2, uae_pdpl_controller_processor_duties_status/2, uae_pdpl_controller_processor_duties_checklist/2]).
:- use_module(m__ae_uae_pdpl_controller_processor_duties_fixtures, [uae_pdpl_controller_processor_duties_profile_for/2]).

answers_for(Subject, Query, Answers) :-
    uae_pdpl_controller_processor_duties_profile_for(Subject, Profile),
    findall(Result - Citations, call(Query, Profile, Result, Citations), Answers).

statuses_for(Subject, Statuses) :-
    uae_pdpl_controller_processor_duties_profile_for(Subject, Profile),
    findall(Status, uae_pdpl_controller_processor_duties_status(Profile, Status), Statuses).

test(the_baseline_profile_yields_exactly_one_status) :-
    uae_pdpl_controller_processor_duties_profile_for(todo_baseline_subject, Profile),
    findall(Status, uae_pdpl_controller_processor_duties_status(Profile, Status), Statuses),
    Statuses = [_].
test(the_verdict_carries_a_citation) :-
    uae_pdpl_controller_processor_duties_profile_for(todo_baseline_subject, Profile),
    decide_uae_pdpl_controller_processor_duties(Profile, uae_pdpl_controller_processor_duties_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(officer_case_a_reads_out_officer_required) :-
    answers_for(officer_case_a_high_risk, pdpl_dpo_required, Answers),
    Answers == [officer_required - [cite(uae_pdpl_art_10_1), cite(uae_pdpl_art_10_3)]].
test(officer_case_b_unsure_reads_out_a_referral) :-
    answers_for(officer_case_b_unsure, pdpl_dpo_required, Answers),
    Answers == [needs_legal_review(open_textured(processing_involves_systematic_and_comprehensive_assessment_of_sensitive_personal_data, cite(uae_pdpl_art_10_1_b)), [inputs_relied_on([processing_would_cause_high_level_risk_through_new_technologies_or_volume_of_data - false, processing_involves_systematic_and_comprehensive_assessment_of_sensitive_personal_data - unsure, processing_on_large_volume_of_sensitive_personal_data - false])]) - []].
test(officer_case_b_unstated_names_the_key) :-
    answers_for(officer_case_b_unstated, pdpl_dpo_required, Answers),
    Answers == [indeterminate([processing_involves_systematic_and_comprehensive_assessment_of_sensitive_personal_data]) - []].
test(large_volume_alone_requires_both_officer_and_assessment) :-
    answers_for(impact_assessment_large_volume_alone, pdpl_dpia_required, AssessmentAnswers),
    AssessmentAnswers == [assessment_required - [cite(uae_pdpl_art_21_1), cite(uae_pdpl_art_21_2)]],
    answers_for(impact_assessment_large_volume_alone, pdpl_dpo_required, OfficerAnswers),
    OfficerAnswers == [officer_required - [cite(uae_pdpl_art_10_1), cite(uae_pdpl_art_10_3)]].
test(personal_aspects_unsure_is_referred_with_root_order_pairs) :-
    answers_for(impact_assessment_personal_aspects_unsure, pdpl_dpia_required, Answers),
    Answers == [needs_legal_review(open_textured(processing_includes_systematic_automated_assessment_of_personal_aspects_with_legal_or_serious_effects, cite(uae_pdpl_art_21_2_a)), [inputs_relied_on([processing_on_large_volume_of_sensitive_personal_data - false, processing_uses_modern_technologies_posing_high_risk_to_privacy_and_confidentiality - false, processing_includes_systematic_automated_assessment_of_personal_aspects_with_legal_or_serious_effects - unsure])]) - []].
test(personal_aspects_unstated_names_the_key) :-
    answers_for(impact_assessment_personal_aspects_unstated, pdpl_dpia_required, Answers),
    Answers == [indeterminate([processing_includes_systematic_automated_assessment_of_personal_aspects_with_legal_or_serious_effects]) - []].
test(content_lacking_item_a_names_item_a) :-
    answers_for(assessment_content_lacks_item_a, pdpl_dpia_content, Answers),
    Answers == [assessment_missing_item(item_a_explanation_of_processing_operations_and_purpose) - [cite(uae_pdpl_art_21_3), cite(uae_pdpl_art_21_3_a)]].
test(content_with_item_c_unstated_names_it_before_failing_item_d) :-
    answers_for(assessment_content_item_c_unstated, pdpl_dpia_content, Answers),
    Answers == [indeterminate([assessment_evaluates_risks_to_privacy_and_confidentiality]) - []].
test(controller_record_names_the_officer_appointment_key_first) :-
    answers_for(records_officer_appointment_unstated, pdpl_controller_record_content, Answers),
    Answers == [indeterminate([data_protection_officer_appointed]) - []].
test(controller_record_lacks_cross_border_data) :-
    answers_for(records_lack_cross_border_data, pdpl_controller_record_content, Answers),
    Answers == [record_missing_item(record_item_cross_border_movement_and_processing_data) - [cite(uae_pdpl_art_7_4)]].
test(processor_record_lacks_cross_border_data) :-
    answers_for(records_lack_cross_border_data, pdpl_processor_record_content, Answers),
    Answers == [record_missing_item(record_item_cross_border_movement_and_processing_data) - [cite(uae_pdpl_art_8_7)]].
test(controller_record_lacks_officer_data_when_appointed) :-
    answers_for(records_officer_appointed_but_data_absent, pdpl_controller_record_content, Answers),
    Answers == [record_missing_item(record_item_data_protection_officer_data) - [cite(uae_pdpl_art_7_4)]].
test(processor_record_complete_with_officer) :-
    answers_for(records_complete_with_officer, pdpl_processor_record_content, Answers),
    Answers == [record_complete - [cite(uae_pdpl_art_8_7)]].
test(security_lacking_testing_names_measure_d) :-
    answers_for(security_lacks_testing_measure, pdpl_security_measures, Answers),
    Answers == [security_missing_measure(measure_d_testing_and_evaluation_of_effectiveness) - [cite(uae_pdpl_art_20_1), cite(uae_pdpl_art_20_1_d)]].
test(security_unsure_with_a_missing_measure_lists_the_given_pairs) :-
    answers_for(security_standard_unsure_measure_missing, pdpl_security_measures, Answers),
    Answers == [needs_legal_review(open_textured(security_measures_ensure_highest_standard_suitable_for_risks, cite(uae_pdpl_art_20_1)), [inputs_relied_on([security_measures_ensure_highest_standard_suitable_for_risks - unsure, security_measures_include_encryption_and_pseudonymisation - true, security_measures_ensure_continuous_confidentiality_safety_accuracy_and_flexibility - false, security_measures_ensure_timely_retrieval_and_access_after_failure - true])]) - []].
test(security_unsure_with_all_measures_lists_all_five_pairs) :-
    answers_for(security_standard_unsure_all_measures, pdpl_security_measures, Answers),
    Answers == [needs_legal_review(open_textured(security_measures_ensure_highest_standard_suitable_for_risks, cite(uae_pdpl_art_20_1)), [inputs_relied_on([security_measures_ensure_highest_standard_suitable_for_risks - unsure, security_measures_include_encryption_and_pseudonymisation - true, security_measures_ensure_continuous_confidentiality_safety_accuracy_and_flexibility - true, security_measures_ensure_timely_retrieval_and_access_after_failure - true, security_measures_ensure_testing_and_evaluation_of_effectiveness - true])]) - []].
test(security_retrieval_unstated_names_measure_c_key) :-
    answers_for(security_retrieval_measure_unstated, pdpl_security_measures, Answers),
    Answers == [indeterminate([security_measures_ensure_timely_retrieval_and_access_after_failure]) - []].
test(statuses_read_out_per_route) :-
    statuses_for(officer_case_a_high_risk, CompliantStatuses),
    CompliantStatuses == [duties_compliant],
    statuses_for(assessment_content_lacks_item_d, FailingStatuses),
    FailingStatuses == [duties_non_compliant],
    statuses_for(officer_case_b_unstated, OpenStatuses),
    OpenStatuses == [duties_indeterminate],
    statuses_for(officer_case_b_unsure, ReferredStatuses),
    ReferredStatuses == [duties_referred_to_legal_review],
    statuses_for(input_not_an_attribute_list, InvalidStatuses),
    InvalidStatuses == [duties_input_invalid].
test(the_checklist_row_carries_its_answer_and_governing_citation) :-
    uae_pdpl_controller_processor_duties_profile_for(officer_case_a_high_risk, Profile),
    uae_pdpl_controller_processor_duties_checklist(Profile, Checklist),
    length(Checklist, 6),
    member(item(pdpl_dpo_required, answer(officer_required, [cite(uae_pdpl_art_10_1), cite(uae_pdpl_art_10_3)]), [cite(uae_pdpl_art_10_1)]), Checklist).
test(an_invalid_profile_checklist_reports_the_problems_on_every_row) :-
    uae_pdpl_controller_processor_duties_profile_for(input_not_an_attribute_list, Profile),
    uae_pdpl_controller_processor_duties_checklist(Profile, Checklist),
    member(item(pdpl_security_measures, answer(input_problems([wrong_type(profile)]), []), [cite(uae_pdpl_art_20_1)]), Checklist).

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, officer_case_a_reads_out_officer_required, officer_case_b_unsure_reads_out_a_referral, officer_case_b_unstated_names_the_key, large_volume_alone_requires_both_officer_and_assessment, personal_aspects_unsure_is_referred_with_root_order_pairs, personal_aspects_unstated_names_the_key, content_lacking_item_a_names_item_a, content_with_item_c_unstated_names_it_before_failing_item_d, controller_record_names_the_officer_appointment_key_first, controller_record_lacks_cross_border_data, processor_record_lacks_cross_border_data, controller_record_lacks_officer_data_when_appointed, processor_record_complete_with_officer, security_lacking_testing_names_measure_d, security_unsure_with_a_missing_measure_lists_the_given_pairs, security_unsure_with_all_measures_lists_all_five_pairs, security_retrieval_unstated_names_measure_c_key, statuses_read_out_per_route, the_checklist_row_carries_its_answer_and_governing_citation, an_invalid_profile_checklist_reports_the_problems_on_every_row]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
