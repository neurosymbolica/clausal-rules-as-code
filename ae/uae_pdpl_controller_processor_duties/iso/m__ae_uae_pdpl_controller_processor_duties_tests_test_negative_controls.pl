% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_controller_processor_duties_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_controller_processor_duties_uae_pdpl_controller_processor_duties, [pdpl_dpo_required/3, pdpl_dpia_required/3, pdpl_dpia_content/3, pdpl_controller_record_content/3, pdpl_processor_record_content/3, pdpl_security_measures/3, uae_pdpl_controller_processor_duties_status/2, uae_pdpl_controller_processor_duties_status_values/1]).
:- use_module(m__ae_uae_pdpl_controller_processor_duties_fixtures, [uae_pdpl_controller_processor_duties_profile_for/2]).

answer_of(Subject, Query, Result) :-
    uae_pdpl_controller_processor_duties_profile_for(Subject, Profile),
    call(Query, Profile, Result, _Citations).

test(the_status_table_has_a_near_miss_atom) :-
    uae_pdpl_controller_processor_duties_status_values(StatusValues),
    StatusValues = [_, _|_].
test(the_baseline_profile_yields_exactly_one_status) :-
    uae_pdpl_controller_processor_duties_profile_for(todo_baseline_subject, Profile),
    findall(Status, uae_pdpl_controller_processor_duties_status(Profile, Status), [_]).
test(officer_positive_case_a) :-
    answer_of(officer_case_a_high_risk, pdpl_dpo_required, officer_required).
test(officer_near_miss_no_case) :-
    answer_of(officer_no_case_holds, pdpl_dpo_required, officer_not_required).
test(officer_unsure_is_referred) :-
    answer_of(officer_case_b_unsure, pdpl_dpo_required, needs_legal_review(open_textured(processing_involves_systematic_and_comprehensive_assessment_of_sensitive_personal_data, cite(uae_pdpl_art_10_1_b)), _)).
test(officer_unstated_is_indeterminate) :-
    answer_of(officer_case_b_unstated, pdpl_dpo_required, indeterminate([processing_involves_systematic_and_comprehensive_assessment_of_sensitive_personal_data])).
test(assessment_positive_modern_technologies) :-
    answer_of(impact_assessment_modern_technologies, pdpl_dpia_required, assessment_required).
test(assessment_near_miss_no_case) :-
    answer_of(officer_no_case_holds, pdpl_dpia_required, assessment_not_required).
test(assessment_personal_aspects_unsure_is_referred) :-
    answer_of(impact_assessment_personal_aspects_unsure, pdpl_dpia_required, needs_legal_review(open_textured(processing_includes_systematic_automated_assessment_of_personal_aspects_with_legal_or_serious_effects, cite(uae_pdpl_art_21_2_a)), _)).
test(content_positive_complete) :-
    answer_of(assessment_content_all_items_given, pdpl_dpia_content, assessment_content_complete).
test(content_near_miss_lacks_item_d) :-
    answer_of(assessment_content_lacks_item_d, pdpl_dpia_content, assessment_missing_item(item_d_measures_to_reduce_risks)).
test(content_near_miss_lacks_item_a) :-
    answer_of(assessment_content_lacks_item_a, pdpl_dpia_content, assessment_missing_item(item_a_explanation_of_processing_operations_and_purpose)).
test(controller_record_positive_without_officer) :-
    answer_of(records_complete_without_officer, pdpl_controller_record_content, record_complete).
test(controller_record_near_miss_officer_appointed) :-
    answer_of(records_officer_appointed_but_data_absent, pdpl_controller_record_content, record_missing_item(record_item_data_protection_officer_data)).
test(controller_record_near_miss_cross_border) :-
    answer_of(records_lack_cross_border_data, pdpl_controller_record_content, record_missing_item(record_item_cross_border_movement_and_processing_data)).
test(controller_record_appointment_unstated_is_open) :-
    answer_of(records_officer_appointment_unstated, pdpl_controller_record_content, indeterminate([data_protection_officer_appointed])).
test(processor_record_positive_complete) :-
    answer_of(records_complete_with_officer, pdpl_processor_record_content, record_complete).
test(processor_record_near_miss_lacks_processor_data) :-
    answer_of(processor_record_lacks_processor_data, pdpl_processor_record_content, record_missing_item(record_item_processor_data)).
test(processor_record_without_officer_is_complete) :-
    answer_of(records_complete_without_officer, pdpl_processor_record_content, record_complete).
test(security_positive_met) :-
    answer_of(security_all_measures_with_standard, pdpl_security_measures, security_measures_met).
test(security_near_miss_lacks_testing) :-
    answer_of(security_lacks_testing_measure, pdpl_security_measures, security_missing_measure(measure_d_testing_and_evaluation_of_effectiveness)).
test(security_near_miss_standard_not_reached) :-
    answer_of(security_standard_judged_not_reached, pdpl_security_measures, security_standard_not_met).
test(security_near_miss_standard_unsure_is_referred) :-
    answer_of(security_standard_unsure_all_measures, pdpl_security_measures, needs_legal_review(open_textured(security_measures_ensure_highest_standard_suitable_for_risks, cite(uae_pdpl_art_20_1)), _)).
test(security_retrieval_unstated_is_open) :-
    answer_of(security_retrieval_measure_unstated, pdpl_security_measures, indeterminate([security_measures_ensure_timely_retrieval_and_access_after_failure])).
test(input_positive_wrong_type) :-
    answer_of(input_crisp_key_given_unsure, pdpl_controller_record_content, input_problems([wrong_type(record_gives_controller_data)])).
test(input_near_miss_true_value_is_not_a_problem) :-
    pdpl_controller_record_content([attribute(record_gives_controller_data, true)], indeterminate([data_protection_officer_appointed]), []).

test(the_baseline_profile_yields_no_other_table_status, fail) :-
    uae_pdpl_controller_processor_duties_profile_for(todo_baseline_subject, Profile),
    findall(Status, uae_pdpl_controller_processor_duties_status(Profile, Status), [BaselineStatus]),
    uae_pdpl_controller_processor_duties_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    uae_pdpl_controller_processor_duties_status(Profile, Other).
test(officer_near_miss_is_not_required, fail) :-
    answer_of(officer_no_case_holds, pdpl_dpo_required, officer_required).
test(officer_positive_is_not_not_required, fail) :-
    answer_of(officer_case_a_high_risk, pdpl_dpo_required, officer_not_required).
test(officer_unstated_is_not_referred, fail) :-
    answer_of(officer_case_b_unstated, pdpl_dpo_required, needs_legal_review(_, _)).
test(officer_unsure_is_not_settled_not_required, fail) :-
    answer_of(officer_case_b_unsure, pdpl_dpo_required, officer_not_required).
test(assessment_near_miss_is_not_required, fail) :-
    answer_of(officer_no_case_holds, pdpl_dpia_required, assessment_required).
test(assessment_personal_aspects_unsure_is_not_settled, fail) :-
    answer_of(impact_assessment_personal_aspects_unsure, pdpl_dpia_required, assessment_not_required).
test(content_near_miss_is_not_complete, fail) :-
    answer_of(assessment_content_lacks_item_d, pdpl_dpia_content, assessment_content_complete).
test(content_item_a_lacking_does_not_name_item_d, fail) :-
    answer_of(assessment_content_lacks_item_a, pdpl_dpia_content, assessment_missing_item(item_d_measures_to_reduce_risks)).
test(controller_record_near_miss_is_not_complete, fail) :-
    answer_of(records_officer_appointed_but_data_absent, pdpl_controller_record_content, record_complete).
test(controller_record_appointment_unstated_is_not_complete, fail) :-
    answer_of(records_officer_appointment_unstated, pdpl_controller_record_content, record_complete).
test(processor_record_near_miss_is_not_complete, fail) :-
    answer_of(processor_record_lacks_processor_data, pdpl_processor_record_content, record_complete).
test(security_near_miss_is_not_met, fail) :-
    answer_of(security_lacks_testing_measure, pdpl_security_measures, security_measures_met).
test(security_standard_not_reached_is_not_met, fail) :-
    answer_of(security_standard_judged_not_reached, pdpl_security_measures, security_measures_met).
test(security_standard_unsure_is_not_met, fail) :-
    answer_of(security_standard_unsure_all_measures, pdpl_security_measures, security_measures_met).
test(security_retrieval_unstated_is_not_met, fail) :-
    answer_of(security_retrieval_measure_unstated, pdpl_security_measures, security_measures_met).
test(input_near_miss_gives_no_input_problems, fail) :-
    pdpl_controller_record_content([attribute(record_gives_controller_data, true)], input_problems(_), _).

cp_test_names([the_status_table_has_a_near_miss_atom, the_baseline_profile_yields_exactly_one_status, officer_positive_case_a, officer_near_miss_no_case, officer_unsure_is_referred, officer_unstated_is_indeterminate, assessment_positive_modern_technologies, assessment_near_miss_no_case, assessment_personal_aspects_unsure_is_referred, content_positive_complete, content_near_miss_lacks_item_d, content_near_miss_lacks_item_a, controller_record_positive_without_officer, controller_record_near_miss_officer_appointed, controller_record_near_miss_cross_border, controller_record_appointment_unstated_is_open, processor_record_positive_complete, processor_record_near_miss_lacks_processor_data, processor_record_without_officer_is_complete, security_positive_met, security_near_miss_lacks_testing, security_near_miss_standard_not_reached, security_near_miss_standard_unsure_is_referred, security_retrieval_unstated_is_open, input_positive_wrong_type, input_near_miss_true_value_is_not_a_problem]).
cp_test_fail_names([the_baseline_profile_yields_no_other_table_status, officer_near_miss_is_not_required, officer_positive_is_not_not_required, officer_unstated_is_not_referred, officer_unsure_is_not_settled_not_required, assessment_near_miss_is_not_required, assessment_personal_aspects_unsure_is_not_settled, content_near_miss_is_not_complete, content_item_a_lacking_does_not_name_item_d, controller_record_near_miss_is_not_complete, controller_record_appointment_unstated_is_not_complete, processor_record_near_miss_is_not_complete, security_near_miss_is_not_met, security_standard_not_reached_is_not_met, security_standard_unsure_is_not_met, security_retrieval_unstated_is_not_met, input_near_miss_gives_no_input_problems]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
