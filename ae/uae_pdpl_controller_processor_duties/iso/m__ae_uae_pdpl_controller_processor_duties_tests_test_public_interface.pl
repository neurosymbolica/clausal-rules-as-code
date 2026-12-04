% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_controller_processor_duties_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__ae_uae_pdpl_controller_processor_duties_kernel, [uae_pdpl_controller_processor_duties_input_problems/2]).
:- use_module(m__ae_uae_pdpl_controller_processor_duties_queries, [uae_pdpl_controller_processor_duties_what_if/4]).
:- use_module(m__ae_uae_pdpl_controller_processor_duties_uae_pdpl_controller_processor_duties, [decide_uae_pdpl_controller_processor_duties/2, uae_pdpl_controller_processor_duties_status/2, uae_pdpl_controller_processor_duties_checklist/2, uae_pdpl_controller_processor_duties_decision_resolvable/1, uae_pdpl_controller_processor_duties_status_values/1]).
:- use_module(m__ae_uae_pdpl_controller_processor_duties_fixtures, [uae_pdpl_controller_processor_duties_subject/1, uae_pdpl_controller_processor_duties_profile_for/2, uae_pdpl_controller_processor_duties_assess/2]).
:- use_module(m__ae_uae_pdpl_controller_processor_duties_uae_pdpl_controller_processor_duties, [pdpl_dpo_required/3, pdpl_dpia_required/3, pdpl_dpia_content/3, pdpl_controller_record_content/3, pdpl_processor_record_content/3, pdpl_security_measures/3]).

expected_status(officer_case_a_high_risk, duties_compliant).
expected_status(officer_no_case_holds, duties_compliant).
expected_status(officer_case_b_unsure, duties_referred_to_legal_review).
expected_status(officer_case_b_unstated, duties_indeterminate).
expected_status(impact_assessment_large_volume_alone, duties_compliant).
expected_status(impact_assessment_modern_technologies, duties_compliant).
expected_status(impact_assessment_personal_aspects_unsure, duties_referred_to_legal_review).
expected_status(impact_assessment_personal_aspects_unstated, duties_indeterminate).
expected_status(assessment_content_all_items_given, duties_compliant).
expected_status(assessment_content_lacks_item_d, duties_non_compliant).
expected_status(assessment_content_lacks_item_a, duties_non_compliant).
expected_status(assessment_content_item_c_unstated, duties_indeterminate).
expected_status(records_complete_with_officer, duties_compliant).
expected_status(records_complete_without_officer, duties_compliant).
expected_status(records_officer_appointed_but_data_absent, duties_non_compliant).
expected_status(processor_record_lacks_processor_data, duties_non_compliant).
expected_status(records_lack_cross_border_data, duties_non_compliant).
expected_status(records_officer_appointment_unstated, duties_indeterminate).
expected_status(security_all_measures_with_standard, duties_compliant).
expected_status(security_lacks_testing_measure, duties_non_compliant).
expected_status(security_standard_judged_not_reached, duties_non_compliant).
expected_status(security_standard_unsure_all_measures, duties_referred_to_legal_review).
expected_status(security_standard_unsure_measure_missing, duties_referred_to_legal_review).
expected_status(security_retrieval_measure_unstated, duties_indeterminate).
expected_status(input_crisp_key_given_unsure, duties_input_invalid).
expected_status(input_duplicate_and_unknown_key, duties_input_invalid).
expected_status(input_not_an_attribute_list, duties_input_invalid).
expected_status(empty_profile, duties_indeterminate).

expected_answer(officer_case_a_high_risk, pdpl_dpo_required, officer_required, [cite(uae_pdpl_art_10_1), cite(uae_pdpl_art_10_3)]).
expected_answer(officer_case_a_high_risk, pdpl_dpia_required, assessment_not_required, [cite(uae_pdpl_art_21_1), cite(uae_pdpl_art_21_2), cite(uae_pdpl_art_21_2_a), cite(uae_pdpl_art_21_2_b)]).
expected_answer(officer_no_case_holds, pdpl_dpo_required, officer_not_required, [cite(uae_pdpl_art_10_1), cite(uae_pdpl_art_10_1_a), cite(uae_pdpl_art_10_1_b), cite(uae_pdpl_art_10_1_c)]).
expected_answer(officer_no_case_holds, pdpl_dpia_required, assessment_not_required, [cite(uae_pdpl_art_21_1), cite(uae_pdpl_art_21_2), cite(uae_pdpl_art_21_2_a), cite(uae_pdpl_art_21_2_b)]).
expected_answer(officer_case_b_unsure, pdpl_dpo_required, needs_legal_review(open_textured(processing_involves_systematic_and_comprehensive_assessment_of_sensitive_personal_data, cite(uae_pdpl_art_10_1_b)), [inputs_relied_on([processing_would_cause_high_level_risk_through_new_technologies_or_volume_of_data - false, processing_involves_systematic_and_comprehensive_assessment_of_sensitive_personal_data - unsure, processing_on_large_volume_of_sensitive_personal_data - false])]), []).
expected_answer(officer_case_b_unstated, pdpl_dpo_required, indeterminate([processing_involves_systematic_and_comprehensive_assessment_of_sensitive_personal_data]), []).
expected_answer(impact_assessment_large_volume_alone, pdpl_dpo_required, officer_required, [cite(uae_pdpl_art_10_1), cite(uae_pdpl_art_10_3)]).
expected_answer(impact_assessment_large_volume_alone, pdpl_dpia_required, assessment_required, [cite(uae_pdpl_art_21_1), cite(uae_pdpl_art_21_2)]).
expected_answer(impact_assessment_modern_technologies, pdpl_dpia_required, assessment_required, [cite(uae_pdpl_art_21_1), cite(uae_pdpl_art_21_2)]).
expected_answer(impact_assessment_modern_technologies, pdpl_dpo_required, officer_not_required, [cite(uae_pdpl_art_10_1), cite(uae_pdpl_art_10_1_a), cite(uae_pdpl_art_10_1_b), cite(uae_pdpl_art_10_1_c)]).
expected_answer(impact_assessment_personal_aspects_unsure, pdpl_dpia_required, needs_legal_review(open_textured(processing_includes_systematic_automated_assessment_of_personal_aspects_with_legal_or_serious_effects, cite(uae_pdpl_art_21_2_a)), [inputs_relied_on([processing_on_large_volume_of_sensitive_personal_data - false, processing_uses_modern_technologies_posing_high_risk_to_privacy_and_confidentiality - false, processing_includes_systematic_automated_assessment_of_personal_aspects_with_legal_or_serious_effects - unsure])]), []).
expected_answer(impact_assessment_personal_aspects_unstated, pdpl_dpia_required, indeterminate([processing_includes_systematic_automated_assessment_of_personal_aspects_with_legal_or_serious_effects]), []).
expected_answer(impact_assessment_personal_aspects_unstated, pdpl_dpo_required, officer_not_required, [cite(uae_pdpl_art_10_1), cite(uae_pdpl_art_10_1_a), cite(uae_pdpl_art_10_1_b), cite(uae_pdpl_art_10_1_c)]).
expected_answer(assessment_content_all_items_given, pdpl_dpia_content, assessment_content_complete, [cite(uae_pdpl_art_21_3), cite(uae_pdpl_art_21_3_a), cite(uae_pdpl_art_21_3_b), cite(uae_pdpl_art_21_3_c), cite(uae_pdpl_art_21_3_d)]).
expected_answer(assessment_content_lacks_item_d, pdpl_dpia_content, assessment_missing_item(item_d_measures_to_reduce_risks), [cite(uae_pdpl_art_21_3), cite(uae_pdpl_art_21_3_d)]).
expected_answer(assessment_content_lacks_item_a, pdpl_dpia_content, assessment_missing_item(item_a_explanation_of_processing_operations_and_purpose), [cite(uae_pdpl_art_21_3), cite(uae_pdpl_art_21_3_a)]).
expected_answer(assessment_content_item_c_unstated, pdpl_dpia_content, indeterminate([assessment_evaluates_risks_to_privacy_and_confidentiality]), []).
expected_answer(records_complete_with_officer, pdpl_controller_record_content, record_complete, [cite(uae_pdpl_art_7_4)]).
expected_answer(records_complete_with_officer, pdpl_processor_record_content, record_complete, [cite(uae_pdpl_art_8_7)]).
expected_answer(records_complete_without_officer, pdpl_controller_record_content, record_complete, [cite(uae_pdpl_art_7_4)]).
expected_answer(records_complete_without_officer, pdpl_processor_record_content, record_complete, [cite(uae_pdpl_art_8_7)]).
expected_answer(records_officer_appointed_but_data_absent, pdpl_controller_record_content, record_missing_item(record_item_data_protection_officer_data), [cite(uae_pdpl_art_7_4)]).
expected_answer(records_officer_appointed_but_data_absent, pdpl_processor_record_content, record_missing_item(record_item_data_protection_officer_data), [cite(uae_pdpl_art_8_7)]).
expected_answer(processor_record_lacks_processor_data, pdpl_processor_record_content, record_missing_item(record_item_processor_data), [cite(uae_pdpl_art_8_7)]).
expected_answer(processor_record_lacks_processor_data, pdpl_controller_record_content, record_complete, [cite(uae_pdpl_art_7_4)]).
expected_answer(records_lack_cross_border_data, pdpl_controller_record_content, record_missing_item(record_item_cross_border_movement_and_processing_data), [cite(uae_pdpl_art_7_4)]).
expected_answer(records_lack_cross_border_data, pdpl_processor_record_content, record_missing_item(record_item_cross_border_movement_and_processing_data), [cite(uae_pdpl_art_8_7)]).
expected_answer(records_officer_appointment_unstated, pdpl_controller_record_content, indeterminate([data_protection_officer_appointed]), []).
expected_answer(records_officer_appointment_unstated, pdpl_processor_record_content, indeterminate([data_protection_officer_appointed]), []).
expected_answer(security_all_measures_with_standard, pdpl_security_measures, security_measures_met, [cite(uae_pdpl_art_20_1), cite(uae_pdpl_art_20_1_a), cite(uae_pdpl_art_20_1_b), cite(uae_pdpl_art_20_1_c), cite(uae_pdpl_art_20_1_d)]).
expected_answer(security_lacks_testing_measure, pdpl_security_measures, security_missing_measure(measure_d_testing_and_evaluation_of_effectiveness), [cite(uae_pdpl_art_20_1), cite(uae_pdpl_art_20_1_d)]).
expected_answer(security_standard_judged_not_reached, pdpl_security_measures, security_standard_not_met, [cite(uae_pdpl_art_20_1)]).
expected_answer(security_standard_unsure_all_measures, pdpl_security_measures, needs_legal_review(open_textured(security_measures_ensure_highest_standard_suitable_for_risks, cite(uae_pdpl_art_20_1)), [inputs_relied_on([security_measures_ensure_highest_standard_suitable_for_risks - unsure, security_measures_include_encryption_and_pseudonymisation - true, security_measures_ensure_continuous_confidentiality_safety_accuracy_and_flexibility - true, security_measures_ensure_timely_retrieval_and_access_after_failure - true, security_measures_ensure_testing_and_evaluation_of_effectiveness - true])]), []).
expected_answer(security_standard_unsure_measure_missing, pdpl_security_measures, needs_legal_review(open_textured(security_measures_ensure_highest_standard_suitable_for_risks, cite(uae_pdpl_art_20_1)), [inputs_relied_on([security_measures_ensure_highest_standard_suitable_for_risks - unsure, security_measures_include_encryption_and_pseudonymisation - true, security_measures_ensure_continuous_confidentiality_safety_accuracy_and_flexibility - false, security_measures_ensure_timely_retrieval_and_access_after_failure - true])]), []).
expected_answer(security_retrieval_measure_unstated, pdpl_security_measures, indeterminate([security_measures_ensure_timely_retrieval_and_access_after_failure]), []).
expected_answer(input_crisp_key_given_unsure, pdpl_dpo_required, input_problems([wrong_type(record_gives_controller_data)]), []).
expected_answer(input_crisp_key_given_unsure, pdpl_security_measures, input_problems([wrong_type(record_gives_controller_data)]), []).
expected_answer(input_duplicate_and_unknown_key, pdpl_dpo_required, input_problems([duplicate_key(processing_would_cause_high_level_risk_through_new_technologies_or_volume_of_data), unknown_key(stray_key)]), []).
expected_answer(input_not_an_attribute_list, pdpl_controller_record_content, input_problems([wrong_type(profile)]), []).
expected_answer(empty_profile, pdpl_dpo_required, indeterminate([processing_would_cause_high_level_risk_through_new_technologies_or_volume_of_data]), []).
expected_answer(empty_profile, pdpl_dpia_required, indeterminate([processing_uses_modern_technologies_posing_high_risk_to_privacy_and_confidentiality]), []).
expected_answer(empty_profile, pdpl_dpia_content, indeterminate([assessment_explains_processing_operations_and_purpose]), []).
expected_answer(empty_profile, pdpl_controller_record_content, indeterminate([record_gives_controller_data]), []).
expected_answer(empty_profile, pdpl_security_measures, indeterminate([security_measures_ensure_highest_standard_suitable_for_risks]), []).

query_names([pdpl_dpo_required, pdpl_dpia_required, pdpl_dpia_content, pdpl_controller_record_content, pdpl_processor_record_content, pdpl_security_measures]).

resolves_to_expected_status(Subject) :-
    expected_status(Subject, Expected),
    uae_pdpl_controller_processor_duties_profile_for(Subject, Profile),
    findall(Status, uae_pdpl_controller_processor_duties_status(Profile, Status), Statuses),
    Statuses == [Expected].

gives_expected_answer(answer(Subject, Query, ExpectedResult, ExpectedCitations)) :-
    uae_pdpl_controller_processor_duties_profile_for(Subject, Profile),
    findall(Result - Citations, call(Query, Profile, Result, Citations), Answers),
    Answers = [OnlyResult - OnlyCitations],
    OnlyResult == ExpectedResult,
    clausal_msort(OnlyCitations, SortedCitations),
    clausal_msort(ExpectedCitations, SortedExpected),
    SortedCitations == SortedExpected.

answers_once_for_every_query(Subject) :-
    uae_pdpl_controller_processor_duties_profile_for(Subject, Profile),
    query_names(Queries),
    maplist(answers_once(Profile), Queries).

answers_once(Profile, Query) :-
    findall(Result - Citations, call(Query, Profile, Result, Citations), Answers),
    length(Answers, 1).

checklist_is_cited(Subject) :-
    uae_pdpl_controller_processor_duties_profile_for(Subject, Profile),
    uae_pdpl_controller_processor_duties_checklist(Profile, Checklist),
    length(Checklist, 6),
    maplist(row_is_cited, Checklist).

row_is_cited(item(_, _, [cite(_)|_])).

profile_of(Subject, Profile) :-
    uae_pdpl_controller_processor_duties_profile_for(Subject, Profile).

record_keys([record_gives_controller_data, record_gives_processor_data, data_protection_officer_appointed, record_gives_data_protection_officer_data, record_describes_categories_of_personal_data, record_gives_persons_authorised_to_access, record_gives_processing_times_limits_and_scope, record_gives_erasure_modification_and_processing_mechanism, record_gives_purpose_of_processing, record_gives_cross_border_movement_and_processing_data, record_gives_information_security_and_processing_measures]).

assessment_keys([assessment_explains_processing_operations_and_purpose, assessment_evaluates_necessity_and_suitability_for_purpose, assessment_evaluates_risks_to_privacy_and_confidentiality, assessment_gives_measures_to_reduce_risks]).

security_keys([security_measures_ensure_highest_standard_suitable_for_risks, security_measures_include_encryption_and_pseudonymisation, security_measures_ensure_continuous_confidentiality_safety_accuracy_and_flexibility, security_measures_ensure_timely_retrieval_and_access_after_failure, security_measures_ensure_testing_and_evaluation_of_effectiveness]).

one_false_profile(Keys, FailingKey, Profile) :-
    maplist(one_false_attribute(FailingKey), Keys, Profile).

one_false_attribute(FailingKey, Key, attribute(Key, false)) :-
    Key == FailingKey.
one_false_attribute(FailingKey, Key, attribute(Key, true)) :-
    Key \== FailingKey.

record_gap(FailingKey, Item) :-
    record_keys(Keys),
    one_false_profile(Keys, FailingKey, Profile),
    findall(Result - Citations, pdpl_controller_record_content(Profile, Result, Citations), ControllerAnswers),
    ControllerAnswers == [record_missing_item(Item) - [cite(uae_pdpl_art_7_4)]],
    findall(Result - Citations, pdpl_processor_record_content(Profile, Result, Citations), ProcessorAnswers),
    ProcessorAnswers == [record_missing_item(Item) - [cite(uae_pdpl_art_8_7)]].

assessment_gap(FailingKey, Item, ItemCitation) :-
    assessment_keys(Keys),
    one_false_profile(Keys, FailingKey, Profile),
    findall(Result - Citations, pdpl_dpia_content(Profile, Result, Citations), Answers),
    Answers == [assessment_missing_item(Item) - [cite(uae_pdpl_art_21_3), ItemCitation]].

security_gap(FailingKey, Item, ItemCitation) :-
    security_keys(Keys),
    one_false_profile(Keys, FailingKey, Profile),
    findall(Result - Citations, pdpl_security_measures(Profile, Result, Citations), Answers),
    Answers == [security_missing_measure(Item) - [cite(uae_pdpl_art_20_1), ItemCitation]].

test(every_subject_has_an_expected_status) :-
    findall(Subject, uae_pdpl_controller_processor_duties_subject(Subject), Subjects),
    findall(Subject, expected_status(Subject, _), ExpectedSubjects),
    Subjects == ExpectedSubjects.
test(every_subject_resolves_to_its_expected_status) :-
    findall(Subject, uae_pdpl_controller_processor_duties_subject(Subject), Subjects),
    maplist(resolves_to_expected_status, Subjects).
test(every_expected_status_is_a_status_value) :-
    uae_pdpl_controller_processor_duties_status_values(StatusValues),
    findall(Status, expected_status(_, Status), Statuses),
    sort(Statuses, DistinctStatuses),
    DistinctStatuses == [duties_compliant, duties_indeterminate, duties_input_invalid, duties_non_compliant, duties_referred_to_legal_review],
    maplist(status_value_listed(StatusValues), DistinctStatuses).
test(every_expected_query_answer_holds) :-
    findall(answer(Subject, Query, Result, Citations), expected_answer(Subject, Query, Result, Citations), Expectations),
    maplist(gives_expected_answer, Expectations).
test(every_query_answers_exactly_once_for_every_subject) :-
    findall(Subject, uae_pdpl_controller_processor_duties_subject(Subject), Subjects),
    maplist(answers_once_for_every_query, Subjects).
test(every_subject_has_a_six_row_cited_checklist) :-
    findall(Subject, uae_pdpl_controller_processor_duties_subject(Subject), Subjects),
    maplist(checklist_is_cited, Subjects).
test(every_subject_decides_once) :-
    findall(Subject, uae_pdpl_controller_processor_duties_subject(Subject), Subjects),
    maplist(decides_once, Subjects).
test(officer_case_a_is_officer_required) :-
    profile_of(officer_case_a_high_risk, Profile),
    pdpl_dpo_required(Profile, officer_required, _).
test(officer_near_miss_is_officer_not_required) :-
    profile_of(officer_no_case_holds, Profile),
    pdpl_dpo_required(Profile, officer_not_required, _).
test(modern_technologies_is_assessment_required) :-
    profile_of(impact_assessment_modern_technologies, Profile),
    pdpl_dpia_required(Profile, assessment_required, _).
test(large_volume_drives_both_officer_and_assessment) :-
    profile_of(impact_assessment_large_volume_alone, Profile),
    pdpl_dpo_required(Profile, officer_required, _),
    pdpl_dpia_required(Profile, assessment_required, _).
test(content_complete_subject_is_complete) :-
    profile_of(assessment_content_all_items_given, Profile),
    pdpl_dpia_content(Profile, assessment_content_complete, _).
test(record_without_officer_is_complete) :-
    profile_of(records_complete_without_officer, Profile),
    pdpl_controller_record_content(Profile, record_complete, [cite(uae_pdpl_art_7_4)]).
test(security_met_subject_is_met) :-
    profile_of(security_all_measures_with_standard, Profile),
    pdpl_security_measures(Profile, security_measures_met, _).
test(assessment_lacking_item_b_names_item_b) :-
    assessment_gap(assessment_evaluates_necessity_and_suitability_for_purpose, item_b_necessity_and_suitability_of_processing, cite(uae_pdpl_art_21_3_b)).
test(assessment_lacking_item_c_names_item_c) :-
    assessment_gap(assessment_evaluates_risks_to_privacy_and_confidentiality, item_c_risks_to_privacy_and_confidentiality, cite(uae_pdpl_art_21_3_c)).
test(assessment_all_items_true_is_complete) :-
    assessment_keys(Keys),
    one_false_profile(Keys, none, Profile),
    findall(Result, pdpl_dpia_content(Profile, Result, _), Results),
    Results == [assessment_content_complete].
test(record_lacking_categories_names_categories) :-
    record_gap(record_describes_categories_of_personal_data, record_item_categories_of_personal_data).
test(record_lacking_persons_names_persons) :-
    record_gap(record_gives_persons_authorised_to_access, record_item_persons_authorised_to_access).
test(record_lacking_times_names_times) :-
    record_gap(record_gives_processing_times_limits_and_scope, record_item_processing_times_limits_and_scope).
test(record_lacking_erasure_mechanism_names_mechanism) :-
    record_gap(record_gives_erasure_modification_and_processing_mechanism, record_item_erasure_modification_and_processing_mechanism).
test(record_lacking_purpose_names_purpose) :-
    record_gap(record_gives_purpose_of_processing, record_item_purpose_of_processing).
test(record_lacking_security_measures_names_security_measures) :-
    record_gap(record_gives_information_security_and_processing_measures, record_item_information_security_and_processing_measures).
test(record_lacking_controller_data_names_controller_data) :-
    record_gap(record_gives_controller_data, record_item_controller_data).
test(record_all_contents_true_is_complete_for_both_roles) :-
    record_keys(Keys),
    one_false_profile(Keys, none, Profile),
    findall(Result, pdpl_controller_record_content(Profile, Result, _), ControllerResults),
    ControllerResults == [record_complete],
    findall(Result, pdpl_processor_record_content(Profile, Result, _), ProcessorResults),
    ProcessorResults == [record_complete].
test(security_lacking_measure_a_names_measure_a) :-
    security_gap(security_measures_include_encryption_and_pseudonymisation, measure_a_encryption_and_pseudonymisation, cite(uae_pdpl_art_20_1_a)).
test(security_lacking_measure_b_names_measure_b) :-
    security_gap(security_measures_ensure_continuous_confidentiality_safety_accuracy_and_flexibility, measure_b_continuous_confidentiality_safety_accuracy_and_flexibility, cite(uae_pdpl_art_20_1_b)).
test(security_lacking_measure_c_names_measure_c) :-
    security_gap(security_measures_ensure_timely_retrieval_and_access_after_failure, measure_c_timely_retrieval_and_access_after_failure, cite(uae_pdpl_art_20_1_c)).
test(security_all_true_is_met) :-
    security_keys(Keys),
    one_false_profile(Keys, none, Profile),
    findall(Result, pdpl_security_measures(Profile, Result, _), Results),
    Results == [security_measures_met].
test(a_referral_context_holds_inputs_relied_on_and_not_provenance) :-
    profile_of(officer_case_b_unsure, Profile),
    pdpl_dpo_required(Profile, needs_legal_review(_, Context), []),
    Context = [ContextItem],
    ContextItem = inputs_relied_on(_),
    dif(ContextItem, provenance(_, _)).
test(a_well_formed_fixture_has_no_problem) :-
    profile_of(records_complete_with_officer, Profile),
    uae_pdpl_controller_processor_duties_input_problems(Profile, Problems),
    Problems == [].
test(an_unbound_key_is_an_unknown_key_as_given) :-
    uae_pdpl_controller_processor_duties_input_problems([attribute(Key, true)], Problems),
    Problems = [unknown_key(Reported)],
    Reported == Key.
test(two_distinct_unbound_keys_are_two_unknown_keys) :-
    uae_pdpl_controller_processor_duties_input_problems([attribute(FirstKey, true), attribute(SecondKey, false)], Problems),
    Problems == [unknown_key(FirstKey), unknown_key(SecondKey)].
test(the_same_unbound_key_twice_is_one_unknown_key) :-
    uae_pdpl_controller_processor_duties_input_problems([attribute(Key, true), attribute(Key, false)], Problems),
    Problems == [unknown_key(Key)].
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    uae_pdpl_controller_processor_duties_input_problems([attribute(security_measures_ensure_highest_standard_suitable_for_risks, _Value)], Problems),
    Problems == [wrong_type(security_measures_ensure_highest_standard_suitable_for_risks)].
test(a_partial_list_is_wrong_type_profile) :-
    uae_pdpl_controller_processor_duties_input_problems([attribute(record_gives_controller_data, true)|_], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_wrong_type_profile) :-
    uae_pdpl_controller_processor_duties_input_problems(_Profile, Problems),
    Problems == [wrong_type(profile)].
test(an_unknown_key_value_is_never_checked) :-
    uae_pdpl_controller_processor_duties_input_problems([attribute(stray_key, _Value), attribute(stray_key, 42)], Problems),
    Problems == [unknown_key(stray_key)].
test(what_if_supplying_the_testing_measure_makes_security_compliant) :-
    profile_of(security_lacks_testing_measure, Profile),
    findall(Status, uae_pdpl_controller_processor_duties_what_if(Profile, security_measures_ensure_testing_and_evaluation_of_effectiveness, true, Status), Statuses),
    Statuses == [duties_compliant].
test(what_if_dropping_item_d_makes_content_non_compliant) :-
    profile_of(assessment_content_all_items_given, Profile),
    uae_pdpl_controller_processor_duties_what_if(Profile, assessment_gives_measures_to_reduce_risks, false, duties_non_compliant).
test(decide_status_and_checklist_agree) :-
    profile_of(records_lack_cross_border_data, Profile),
    decide_uae_pdpl_controller_processor_duties(Profile, uae_pdpl_controller_processor_duties_verdict(Status, Checklist)),
    Status == duties_non_compliant,
    uae_pdpl_controller_processor_duties_checklist(Profile, Checklist),
    uae_pdpl_controller_processor_duties_decision_resolvable(Profile),
    member(item(pdpl_controller_record_content, answer(record_missing_item(record_item_cross_border_movement_and_processing_data), [cite(uae_pdpl_art_7_4)]), [cite(uae_pdpl_art_7_4)]), Checklist).
test(an_unasked_query_is_a_cited_not_asked_row) :-
    profile_of(security_all_measures_with_standard, Profile),
    uae_pdpl_controller_processor_duties_checklist(Profile, Checklist),
    member(item(pdpl_dpia_content, not_asked, [cite(uae_pdpl_art_21_3)]), Checklist).

status_value_listed(StatusValues, Status) :-
    member(Status, StatusValues).

decides_once(Subject) :-
    findall(Verdict, uae_pdpl_controller_processor_duties_assess(Subject, Verdict), Verdicts),
    length(Verdicts, 1).

test(officer_near_miss_is_not_officer_required, fail) :-
    profile_of(officer_no_case_holds, Profile),
    pdpl_dpo_required(Profile, officer_required, _).
test(assessment_near_miss_is_not_assessment_required, fail) :-
    profile_of(officer_no_case_holds, Profile),
    pdpl_dpia_required(Profile, assessment_required, _).
test(content_near_miss_is_not_complete, fail) :-
    profile_of(assessment_content_lacks_item_d, Profile),
    pdpl_dpia_content(Profile, assessment_content_complete, _).
test(record_with_appointed_officer_and_no_data_is_not_complete, fail) :-
    profile_of(records_officer_appointed_but_data_absent, Profile),
    pdpl_controller_record_content(Profile, record_complete, _).
test(security_unsure_all_taken_is_not_met, fail) :-
    profile_of(security_standard_unsure_all_measures, Profile),
    pdpl_security_measures(Profile, security_measures_met, _).
test(security_standard_not_met_is_not_a_missing_measure, fail) :-
    profile_of(security_standard_judged_not_reached, Profile),
    pdpl_security_measures(Profile, security_missing_measure(_), _).
test(record_all_contents_true_is_not_missing_an_item, fail) :-
    record_keys(Keys),
    one_false_profile(Keys, none, Profile),
    pdpl_controller_record_content(Profile, record_missing_item(_), _).
test(no_referral_context_holds_provenance, fail) :-
    member(Subject, [officer_case_b_unsure, impact_assessment_personal_aspects_unsure, security_standard_unsure_all_measures, security_standard_unsure_measure_missing]),
    profile_of(Subject, Profile),
    query_names(Queries),
    member(Query, Queries),
    call(Query, Profile, needs_legal_review(_, Context), _),
    member(provenance(_, _), Context).
test(what_if_dropping_item_d_is_not_compliant, fail) :-
    profile_of(assessment_content_all_items_given, Profile),
    uae_pdpl_controller_processor_duties_what_if(Profile, assessment_gives_measures_to_reduce_risks, false, duties_compliant).

cp_test_names([every_subject_has_an_expected_status, every_subject_resolves_to_its_expected_status, every_expected_status_is_a_status_value, every_expected_query_answer_holds, every_query_answers_exactly_once_for_every_subject, every_subject_has_a_six_row_cited_checklist, every_subject_decides_once, officer_case_a_is_officer_required, officer_near_miss_is_officer_not_required, modern_technologies_is_assessment_required, large_volume_drives_both_officer_and_assessment, content_complete_subject_is_complete, record_without_officer_is_complete, security_met_subject_is_met, assessment_lacking_item_b_names_item_b, assessment_lacking_item_c_names_item_c, assessment_all_items_true_is_complete, record_lacking_categories_names_categories, record_lacking_persons_names_persons, record_lacking_times_names_times, record_lacking_erasure_mechanism_names_mechanism, record_lacking_purpose_names_purpose, record_lacking_security_measures_names_security_measures, record_lacking_controller_data_names_controller_data, record_all_contents_true_is_complete_for_both_roles, security_lacking_measure_a_names_measure_a, security_lacking_measure_b_names_measure_b, security_lacking_measure_c_names_measure_c, security_all_true_is_met, a_referral_context_holds_inputs_relied_on_and_not_provenance, a_well_formed_fixture_has_no_problem, an_unbound_key_is_an_unknown_key_as_given, two_distinct_unbound_keys_are_two_unknown_keys, the_same_unbound_key_twice_is_one_unknown_key, an_unbound_value_of_a_contract_key_is_wrong_type, a_partial_list_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, an_unknown_key_value_is_never_checked, what_if_supplying_the_testing_measure_makes_security_compliant, what_if_dropping_item_d_makes_content_non_compliant, decide_status_and_checklist_agree, an_unasked_query_is_a_cited_not_asked_row]).
cp_test_fail_names([officer_near_miss_is_not_officer_required, assessment_near_miss_is_not_assessment_required, content_near_miss_is_not_complete, record_with_appointed_officer_and_no_data_is_not_complete, security_unsure_all_taken_is_not_met, security_standard_not_met_is_not_a_missing_measure, record_all_contents_true_is_not_missing_an_item, no_referral_context_holds_provenance, what_if_dropping_item_d_is_not_compliant]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
