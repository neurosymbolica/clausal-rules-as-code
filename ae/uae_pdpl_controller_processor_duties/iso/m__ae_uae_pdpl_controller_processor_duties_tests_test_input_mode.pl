% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_controller_processor_duties_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_controller_processor_duties_uae_pdpl_controller_processor_duties, [pdpl_dpo_required/3, pdpl_dpia_required/3, pdpl_dpia_content/3, pdpl_controller_record_content/3, pdpl_processor_record_content/3, pdpl_security_measures/3, uae_pdpl_controller_processor_duties_status/2, uae_pdpl_controller_processor_duties_status_values/1]).
:- use_module(m__ae_uae_pdpl_controller_processor_duties_kernel, [uae_pdpl_controller_processor_duties_input_problems/2]).
:- use_module(m__ae_uae_pdpl_controller_processor_duties_fixtures, [uae_pdpl_controller_processor_duties_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    uae_pdpl_controller_processor_duties_profile_for(todo_baseline_subject, Profile),
    findall(Status, uae_pdpl_controller_processor_duties_status(Profile, Status), [BaselineStatus]),
    uae_pdpl_controller_processor_duties_status(Profile, BaselineStatus).
test(the_baseline_is_compliant_bound) :-
    uae_pdpl_controller_processor_duties_profile_for(todo_baseline_subject, Profile),
    uae_pdpl_controller_processor_duties_status(Profile, duties_compliant).
test(officer_required_holds_bound) :-
    uae_pdpl_controller_processor_duties_profile_for(officer_case_a_high_risk, Profile),
    pdpl_dpo_required(Profile, officer_required, [cite(uae_pdpl_art_10_1), cite(uae_pdpl_art_10_3)]).
test(officer_not_required_holds_bound) :-
    uae_pdpl_controller_processor_duties_profile_for(officer_no_case_holds, Profile),
    pdpl_dpo_required(Profile, officer_not_required, [cite(uae_pdpl_art_10_1), cite(uae_pdpl_art_10_1_a), cite(uae_pdpl_art_10_1_b), cite(uae_pdpl_art_10_1_c)]).
test(assessment_required_holds_bound) :-
    uae_pdpl_controller_processor_duties_profile_for(impact_assessment_modern_technologies, Profile),
    pdpl_dpia_required(Profile, assessment_required, [cite(uae_pdpl_art_21_1), cite(uae_pdpl_art_21_2)]).
test(assessment_not_required_holds_bound) :-
    uae_pdpl_controller_processor_duties_profile_for(officer_no_case_holds, Profile),
    pdpl_dpia_required(Profile, assessment_not_required, [cite(uae_pdpl_art_21_1), cite(uae_pdpl_art_21_2), cite(uae_pdpl_art_21_2_a), cite(uae_pdpl_art_21_2_b)]).
test(assessment_content_complete_holds_bound) :-
    uae_pdpl_controller_processor_duties_profile_for(assessment_content_all_items_given, Profile),
    pdpl_dpia_content(Profile, assessment_content_complete, [cite(uae_pdpl_art_21_3), cite(uae_pdpl_art_21_3_a), cite(uae_pdpl_art_21_3_b), cite(uae_pdpl_art_21_3_c), cite(uae_pdpl_art_21_3_d)]).
test(assessment_missing_item_d_holds_bound) :-
    uae_pdpl_controller_processor_duties_profile_for(assessment_content_lacks_item_d, Profile),
    pdpl_dpia_content(Profile, assessment_missing_item(item_d_measures_to_reduce_risks), [cite(uae_pdpl_art_21_3), cite(uae_pdpl_art_21_3_d)]).
test(controller_record_complete_holds_bound) :-
    uae_pdpl_controller_processor_duties_profile_for(records_complete_without_officer, Profile),
    pdpl_controller_record_content(Profile, record_complete, [cite(uae_pdpl_art_7_4)]).
test(processor_record_missing_processor_data_holds_bound) :-
    uae_pdpl_controller_processor_duties_profile_for(processor_record_lacks_processor_data, Profile),
    pdpl_processor_record_content(Profile, record_missing_item(record_item_processor_data), [cite(uae_pdpl_art_8_7)]).
test(security_measures_met_holds_bound) :-
    uae_pdpl_controller_processor_duties_profile_for(security_all_measures_with_standard, Profile),
    pdpl_security_measures(Profile, security_measures_met, [cite(uae_pdpl_art_20_1), cite(uae_pdpl_art_20_1_a), cite(uae_pdpl_art_20_1_b), cite(uae_pdpl_art_20_1_c), cite(uae_pdpl_art_20_1_d)]).
test(security_standard_not_met_holds_bound) :-
    uae_pdpl_controller_processor_duties_profile_for(security_standard_judged_not_reached, Profile),
    pdpl_security_measures(Profile, security_standard_not_met, [cite(uae_pdpl_art_20_1)]).
test(a_crisp_key_given_unsure_is_wrong_type_in_every_query) :-
    uae_pdpl_controller_processor_duties_profile_for(input_crisp_key_given_unsure, Profile),
    pdpl_dpo_required(Profile, input_problems([wrong_type(record_gives_controller_data)]), []),
    pdpl_dpia_required(Profile, input_problems([wrong_type(record_gives_controller_data)]), []),
    pdpl_dpia_content(Profile, input_problems([wrong_type(record_gives_controller_data)]), []),
    pdpl_controller_record_content(Profile, input_problems([wrong_type(record_gives_controller_data)]), []),
    pdpl_processor_record_content(Profile, input_problems([wrong_type(record_gives_controller_data)]), []),
    pdpl_security_measures(Profile, input_problems([wrong_type(record_gives_controller_data)]), []).
test(a_duplicate_comes_before_an_unknown_key) :-
    uae_pdpl_controller_processor_duties_profile_for(input_duplicate_and_unknown_key, Profile),
    pdpl_dpo_required(Profile, input_problems([duplicate_key(processing_would_cause_high_level_risk_through_new_technologies_or_volume_of_data), unknown_key(stray_key)]), []).
test(a_list_of_non_attributes_is_wrong_type_profile) :-
    uae_pdpl_controller_processor_duties_profile_for(input_not_an_attribute_list, Profile),
    pdpl_security_measures(Profile, input_problems([wrong_type(profile)]), []).
test(an_unbound_profile_is_wrong_type_profile) :-
    findall(Result - Citations, pdpl_dpo_required(_UnboundProfile, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(profile)]) - []].
test(a_partial_list_is_wrong_type_profile) :-
    uae_pdpl_controller_processor_duties_input_problems([attribute(record_gives_controller_data, true)|_Tail], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    uae_pdpl_controller_processor_duties_input_problems([attribute(record_gives_controller_data, _UnboundValue)], Problems),
    Problems == [wrong_type(record_gives_controller_data)].
test(an_unbound_key_is_unknown_as_given) :-
    uae_pdpl_controller_processor_duties_input_problems([attribute(UnboundKey, true)], Problems),
    Problems = [unknown_key(ReportedKey)],
    ReportedKey == UnboundKey.
test(a_number_key_is_unknown) :-
    uae_pdpl_controller_processor_duties_input_problems([attribute(7, true)], Problems),
    Problems == [unknown_key(7)].
test(an_unknown_key_value_is_never_checked) :-
    uae_pdpl_controller_processor_duties_input_problems([attribute(stray_key, _AnyValue), attribute(stray_key, 3)], Problems),
    Problems == [unknown_key(stray_key)].

test(every_other_bound_status_is_rejected, fail) :-
    uae_pdpl_controller_processor_duties_profile_for(todo_baseline_subject, Profile),
    findall(Status, uae_pdpl_controller_processor_duties_status(Profile, Status), [BaselineStatus]),
    uae_pdpl_controller_processor_duties_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    uae_pdpl_controller_processor_duties_status(Profile, Other).
test(officer_not_required_is_rejected_bound_on_case_a, fail) :-
    uae_pdpl_controller_processor_duties_profile_for(officer_case_a_high_risk, Profile),
    pdpl_dpo_required(Profile, officer_not_required, _).
test(security_measures_met_is_rejected_when_standard_not_reached, fail) :-
    uae_pdpl_controller_processor_duties_profile_for(security_standard_judged_not_reached, Profile),
    pdpl_security_measures(Profile, security_measures_met, _).

cp_test_names([status_holds_with_the_verdict_bound, the_baseline_is_compliant_bound, officer_required_holds_bound, officer_not_required_holds_bound, assessment_required_holds_bound, assessment_not_required_holds_bound, assessment_content_complete_holds_bound, assessment_missing_item_d_holds_bound, controller_record_complete_holds_bound, processor_record_missing_processor_data_holds_bound, security_measures_met_holds_bound, security_standard_not_met_holds_bound, a_crisp_key_given_unsure_is_wrong_type_in_every_query, a_duplicate_comes_before_an_unknown_key, a_list_of_non_attributes_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, a_partial_list_is_wrong_type_profile, an_unbound_value_of_a_contract_key_is_wrong_type, an_unbound_key_is_unknown_as_given, a_number_key_is_unknown, an_unknown_key_value_is_never_checked]).
cp_test_fail_names([every_other_bound_status_is_rejected, officer_not_required_is_rejected_bound_on_case_a, security_measures_met_is_rejected_when_standard_not_reached]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
