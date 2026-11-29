% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_ai_office_enforcement_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_ai_office_enforcement_ai_office_enforcement, [decide_ai_office_enforcement/2, ai_office_enforcement_status/2, ai_office_enforcement_checklist/2, ai_office_enforcement_decision_resolvable/1, ai_office_enforcement_status_values/1, information_request_content/4, inspection_information/4, inspection_power/4, investigation_step/4, commitments_decision/4, commitment_proceedings_reopening/4, non_compliance_procedure/4, measures_description_duty/4, fine_tier/4, periodic_penalty_payment/4, limitation_period_start/4, file_access/4, decision_publication/4]).
:- use_module(m__eu_ai_act_ai_office_enforcement_fixtures, [ai_office_enforcement_subject/1, ai_office_enforcement_profile_for/2, ai_office_enforcement_assess/2]).

expected(todo_baseline_subject, access_under_the_terms_of_a_negotiated_disclosure, [cite(eu_reg_2024_1689_art_75d_2)]).
expected(simple_request_complete_copy_sent, request_meets_article_75a_3, [cite(eu_reg_2024_1689_art_75a_3)]).
expected(simple_request_complete_copy_not_sent, request_content_complete_and_copy_still_to_be_sent, [cite(eu_reg_2024_1689_art_75a_3)]).
expected(simple_request_missing_voluntary_notice, request_does_not_state_what_article_75a_3_requires, [cite(eu_reg_2024_1689_art_75a_3)]).
expected(request_by_decision_complete_copy_sent, request_meets_article_75a_3, [cite(eu_reg_2024_1689_art_75a_3)]).
expected(request_by_decision_missing_review, request_does_not_state_what_article_75a_3_requires, [cite(eu_reg_2024_1689_art_75a_3)]).
expected(inspection_information_complete, inspection_information_duties_met, [cite(eu_reg_2024_1689_art_75a_4)]).
expected(inspection_authority_not_informed, prior_information_of_the_market_surveillance_authority_missing, [cite(eu_reg_2024_1689_art_75a_4)]).
expected(inspection_provider_not_told_the_fines, provider_not_informed_as_article_75a_4_requires, [cite(eu_reg_2024_1689_art_75a_4)]).
expected(enter_premises_in_the_union, officials_may_enter, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_a)]).
expected(enter_premises_outside_union, no_power_to_enter_under_article_75a_4_a, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_a)]).
expected(examine_relevant_material, officials_may_examine, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_b)]).
expected(examine_irrelevant_material, no_power_to_examine_under_article_75a_4_b, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_b)]).
expected(copies_any_profile, officials_may_take_or_obtain_copies_or_extracts, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_c)]).
expected(ask_person_subject_to_the_inspection, officials_may_ask_for_explanations_and_record_the_answers, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_d)]).
expected(ask_person_outside_the_inspection, no_power_to_ask_under_article_75a_4_d, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_d)]).
expected(seal_within_necessity, officials_may_seal, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_e)]).
expected(seal_beyond_necessity, no_power_to_seal_under_article_75a_4_e, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_e)]).
expected(unsure_sealing, needs_legal_review(open_textured(sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection, cite(eu_reg_2024_1689_art_75a_4_e)), [inputs_relied_on([sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection - unsure])]), []).
expected(investigation_started_not_notified, operator_to_be_notified_of_the_investigation, [cite(eu_reg_2024_1689_art_75a_2)]).
expected(investigation_started_notified, notification_duty_under_article_75a_2_met, [cite(eu_reg_2024_1689_art_75a_2)]).
expected(reasonable_grounds_no_investigation, may_adopt_a_decision_to_start_an_investigation, [cite(eu_reg_2024_1689_art_75a_2)]).
expected(no_grounds_no_investigation, no_investigation_decision_under_article_75a_2, [cite(eu_reg_2024_1689_art_75a_2)]).
expected(unsure_grounds_no_investigation, needs_legal_review(open_textured(reasonable_grounds_to_suspect_non_compliance, cite(eu_reg_2024_1689_art_75a_2)), [inputs_relied_on([reasonable_grounds_to_suspect_non_compliance - unsure])]), []).
expected(empty_investigation_profile, indeterminate([investigation_started]), []).
expected(no_commitments_offered, no_commitments_to_decide_on, [cite(eu_reg_2024_1689_art_75b)]).
expected(commitments_considered_unable, commitments_to_be_rejected_in_a_reasoned_decision, [cite(eu_reg_2024_1689_art_75b)]).
expected(commitments_considered_able, commitments_may_be_made_binding_by_decision, [cite(eu_reg_2024_1689_art_75b)]).
expected(no_binding_commitment_decision, no_commitment_decision_to_reopen, [cite(eu_reg_2024_1689_art_75b)]).
expected(reopen_on_misleading_information, may_reopen_the_proceedings, [cite(eu_reg_2024_1689_art_75b), cite(eu_reg_2024_1689_art_75b_a), cite(eu_reg_2024_1689_art_75b_b), cite(eu_reg_2024_1689_art_75b_c)]).
expected(no_reopening_ground, no_ground_to_reopen_under_article_75b, [cite(eu_reg_2024_1689_art_75b), cite(eu_reg_2024_1689_art_75b_a), cite(eu_reg_2024_1689_art_75b_b), cite(eu_reg_2024_1689_art_75b_c)]).
expected(no_grounds_finding, proceeding_to_be_closed_by_decision, [cite(eu_reg_2024_1689_art_75c_9)]).
expected(finding_without_preliminary_findings, preliminary_findings_to_be_communicated_first, [cite(eu_reg_2024_1689_art_75c_2)]).
expected(preliminary_findings_without_measures, preliminary_findings_to_explain_the_measures, [cite(eu_reg_2024_1689_art_75c_2)]).
expected(preliminary_findings_with_measures, non_compliance_decision_to_be_adopted, [cite(eu_reg_2024_1689_art_75c_1), cite(eu_reg_2024_1689_art_75c_2)]).
expected(decision_orders_no_measures, no_measures_ordered_in_the_decision, [cite(eu_reg_2024_1689_art_75c_3)]).
expected(measures_already_implemented, description_of_the_measures_taken_now_due, [cite(eu_reg_2024_1689_art_75c_3)]).
expected(measures_not_yet_implemented, description_due_upon_implementation_of_the_measures, [cite(eu_reg_2024_1689_art_75c_3)]).
expected(misleading_reply, subject_to_administrative_fines_as_referred_to_in_article_99_5, [cite(eu_reg_2024_1689_art_75c_4)]).
expected(binding_commitment_failure, subject_to_administrative_fines_as_referred_to_in_article_99_4, [cite(eu_reg_2024_1689_art_75c_4), cite(eu_reg_2024_1689_art_75c_4_a), cite(eu_reg_2024_1689_art_75c_4_b), cite(eu_reg_2024_1689_art_75c_4_c)]).
expected(simple_request_reply_compelled, no_periodic_penalty_payment_under_article_75c_5, [cite(eu_reg_2024_1689_art_75c_5), cite(eu_reg_2024_1689_art_75c_5_a), cite(eu_reg_2024_1689_art_75c_5_b), cite(eu_reg_2024_1689_art_75c_5_c), cite(eu_reg_2024_1689_art_75c_5_d), cite(eu_reg_2024_1689_art_75c_5_e), cite(eu_reg_2024_1689_art_75c_5_f), cite(eu_reg_2024_1689_art_75c_5_g)]).
expected(request_by_decision_reply_compelled, periodic_penalty_payment_may_be_imposed, [cite(eu_reg_2024_1689_art_75c_5), cite(eu_reg_2024_1689_art_75c_5_a), cite(eu_reg_2024_1689_art_75c_5_b), cite(eu_reg_2024_1689_art_75c_5_c), cite(eu_reg_2024_1689_art_75c_5_d), cite(eu_reg_2024_1689_art_75c_5_e), cite(eu_reg_2024_1689_art_75c_5_f), cite(eu_reg_2024_1689_art_75c_5_g)]).
expected(single_infringement, five_years_from_the_day_the_infringement_is_committed, [cite(eu_reg_2024_1689_art_75c_8)]).
expected(continuing_infringement, five_years_from_the_day_the_infringement_ceases, [cite(eu_reg_2024_1689_art_75c_8)]).
expected(decision_enforcement, five_years_from_the_day_the_decision_becomes_final, [cite(eu_reg_2024_1689_art_75c_8)]).
expected(correspondence_item, not_covered_by_the_right_of_access_to_the_file, [cite(eu_reg_2024_1689_art_75d_2)]).
expected(other_file_item, access_under_the_terms_of_a_negotiated_disclosure, [cite(eu_reg_2024_1689_art_75d_2)]).
expected(investigation_decision_publication, no_publication_duty_under_article_75d_4, [cite(eu_reg_2024_1689_art_75d_4)]).
expected(complete_publication_of_a_non_compliance_decision, publication_states_what_article_75d_4_requires, [cite(eu_reg_2024_1689_art_75d_4)]).
expected(publication_without_names_of_a_commitment_decision, publication_does_not_state_what_article_75d_4_requires, [cite(eu_reg_2024_1689_art_75d_4)]).
expected(before_application_date, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113)]).
expected(on_application_date, access_under_the_terms_of_a_negotiated_disclosure, [cite(eu_reg_2024_1689_art_75d_2)]).
expected(impossible_assessment_date, input_problems([wrong_type(assessment_date)]), []).
expected(unknown_profile_key, input_problems([unknown_key(foo)]), []).

all_subjects(Subjects) :-
    findall(Subject, ai_office_enforcement_subject(Subject), Subjects).

result_of(Subject, Result) :-
    ai_office_enforcement_assess(Subject, ai_office_enforcement_verdict(_, Result, _)).

subject_resolves(Subject) :-
    expected(Subject, ExpectedResult, ExpectedCitations),
    ai_office_enforcement_assess(Subject, ai_office_enforcement_verdict(_, Result, Citations)),
    Result == ExpectedResult,
    sort(Citations, SortedCitations),
    sort(ExpectedCitations, SortedCitations).

one_verdict(Subject) :-
    findall(Verdict, ai_office_enforcement_assess(Subject, Verdict), Verdicts),
    length(Verdicts, 1).

checklist_heads_with_the_verdict(Subject) :-
    ai_office_enforcement_profile_for(Subject, Request),
    ai_office_enforcement_checklist(Request, [item(verdict, Result, _)|_]),
    ai_office_enforcement_status(Request, Result).

resolvable(Subject) :-
    ai_office_enforcement_profile_for(Subject, Request),
    ai_office_enforcement_decision_resolvable(Request).

answer_shape(Subject) :-
    ai_office_enforcement_assess(Subject, ai_office_enforcement_verdict(_, Result, [_|_])),
    atom(Result),
    ai_office_enforcement_status_values(StatusValues),
    member(Result, StatusValues).
answer_shape(Subject) :-
    ai_office_enforcement_assess(Subject, ai_office_enforcement_verdict(_, Result, [])),
    compound(Result).

same_set(Actual, Expected) :-
    sort(Actual, Sorted),
    sort(Expected, Sorted).

assessment_day(date(2026, 9, 1)).

test(every_subject_has_an_expectation) :-
    all_subjects(Subjects),
    sort(Subjects, SortedSubjects),
    findall(Subject, expected(Subject, _, _), ExpectedSubjects),
    sort(ExpectedSubjects, SortedSubjects).
test(every_subject_resolves_to_its_expected_answer) :-
    all_subjects(Subjects),
    maplist(subject_resolves, Subjects).
test(every_subject_has_exactly_one_verdict) :-
    all_subjects(Subjects),
    maplist(one_verdict, Subjects).
test(every_checklist_is_non_empty_and_heads_with_the_verdict) :-
    all_subjects(Subjects),
    maplist(checklist_heads_with_the_verdict, Subjects).
test(every_subject_is_resolvable) :-
    all_subjects(Subjects),
    maplist(resolvable, Subjects).
test(every_answer_has_its_shape) :-
    all_subjects(Subjects),
    maplist(answer_shape, Subjects).
test(the_checklist_cites_the_provision_of_each_key) :-
    ai_office_enforcement_profile_for(binding_commitment_failure, Request),
    ai_office_enforcement_checklist(Request, [_, item(conduct_to_be_fined, value(failure_to_comply_with_a_binding_commitment), cite(eu_reg_2024_1689_art_75c_4))]).
test(complete_simple_request_meets_article_75a_3) :-
    result_of(simple_request_complete_copy_sent, request_meets_article_75a_3).
test(copy_not_sent_awaits_its_copy) :-
    result_of(simple_request_complete_copy_not_sent, request_content_complete_and_copy_still_to_be_sent).
test(request_by_decision_missing_review_is_incomplete) :-
    result_of(request_by_decision_missing_review, request_does_not_state_what_article_75a_3_requires).
test(inspection_information_duties_met) :-
    result_of(inspection_information_complete, inspection_information_duties_met).
test(authority_not_informed_is_missing) :-
    result_of(inspection_authority_not_informed, prior_information_of_the_market_surveillance_authority_missing).
test(officials_may_enter_in_the_union) :-
    result_of(enter_premises_in_the_union, officials_may_enter).
test(officials_may_examine_relevant_material) :-
    result_of(examine_relevant_material, officials_may_examine).
test(officials_may_ask_a_person_subject_to_the_inspection) :-
    result_of(ask_person_subject_to_the_inspection, officials_may_ask_for_explanations_and_record_the_answers).
test(officials_may_seal_within_necessity) :-
    result_of(seal_within_necessity, officials_may_seal).
test(started_investigation_is_to_be_notified) :-
    result_of(investigation_started_not_notified, operator_to_be_notified_of_the_investigation).
test(reasonable_grounds_permit_an_investigation) :-
    result_of(reasonable_grounds_no_investigation, may_adopt_a_decision_to_start_an_investigation).
test(unable_commitments_are_to_be_rejected) :-
    result_of(commitments_considered_unable, commitments_to_be_rejected_in_a_reasoned_decision).
test(misleading_information_permits_reopening) :-
    result_of(reopen_on_misleading_information, may_reopen_the_proceedings).
test(explained_preliminary_findings_lead_to_the_decision) :-
    result_of(preliminary_findings_with_measures, non_compliance_decision_to_be_adopted).
test(implemented_measures_are_now_to_be_described) :-
    result_of(measures_already_implemented, description_of_the_measures_taken_now_due).
test(misleading_reply_is_article_99_5) :-
    result_of(misleading_reply, subject_to_administrative_fines_as_referred_to_in_article_99_5).
test(request_by_decision_reply_may_be_compelled) :-
    result_of(request_by_decision_reply_compelled, periodic_penalty_payment_may_be_imposed).
test(continuing_infringement_runs_from_cessation) :-
    result_of(continuing_infringement, five_years_from_the_day_the_infringement_ceases).
test(other_file_item_is_open_under_negotiated_disclosure) :-
    result_of(other_file_item, access_under_the_terms_of_a_negotiated_disclosure).
test(complete_publication_states_what_article_75d_4_requires) :-
    result_of(complete_publication_of_a_non_compliance_decision, publication_states_what_article_75d_4_requires).
test(before_the_date_is_not_applicable) :-
    result_of(before_application_date, not_applicable_on_date).
test(direct_decide_matches_the_fixture) :-
    decide_ai_office_enforcement(ai_office_enforcement_request(fine_tier, [attribute(conduct_to_be_fined, failure_to_comply_with_a_decision_or_measure_of_the_ai_office)], date(2026, 8, 2)), ai_office_enforcement_verdict(fine_tier, subject_to_administrative_fines_as_referred_to_in_article_99_4, _)).
test(information_request_content_meets_article_75a_3) :-
    assessment_day(Day),
    information_request_content([attribute(information_request_form, request_by_decision), attribute(request_states_the_legal_basis, true), attribute(request_states_the_purpose, true), attribute(request_specifies_the_information_required, true), attribute(request_sets_the_period_for_providing_the_information, true), attribute(request_indicates_the_fines_of_article_99_5, true), attribute(request_indicates_the_right_of_review_by_the_court_of_justice, true), attribute(copy_of_the_request_sent_to_the_market_surveillance_authority, true)], Day, request_meets_article_75a_3, [cite(eu_reg_2024_1689_art_75a_3)]).
test(information_request_content_copy_still_to_be_sent) :-
    assessment_day(Day),
    information_request_content([attribute(information_request_form, request_by_decision), attribute(request_states_the_legal_basis, true), attribute(request_states_the_purpose, true), attribute(request_specifies_the_information_required, true), attribute(request_sets_the_period_for_providing_the_information, true), attribute(request_indicates_the_fines_of_article_99_5, true), attribute(request_indicates_the_right_of_review_by_the_court_of_justice, true), attribute(copy_of_the_request_sent_to_the_market_surveillance_authority, false)], Day, request_content_complete_and_copy_still_to_be_sent, [cite(eu_reg_2024_1689_art_75a_3)]).
test(information_request_content_missing_fines_is_incomplete) :-
    assessment_day(Day),
    information_request_content([attribute(request_indicates_the_fines_of_article_99_5, false)], Day, request_does_not_state_what_article_75a_3_requires, [cite(eu_reg_2024_1689_art_75a_3)]).
test(information_request_content_before_the_date) :-
    information_request_content([], date(2026, 8, 1), not_applicable_on_date, [cite(eu_reg_2024_1689_art_113)]).
test(information_request_content_empty_profile_is_indeterminate) :-
    assessment_day(Day),
    information_request_content([], Day, indeterminate([request_states_the_legal_basis]), []).
test(information_request_content_wrong_type) :-
    assessment_day(Day),
    information_request_content([attribute(information_request_form, oral_request)], Day, input_problems([wrong_type(information_request_form)]), []).
test(inspection_information_duties_met_directly) :-
    assessment_day(Day),
    inspection_information([attribute(provider_informed_of_the_subject_matter_and_purpose_of_the_investigation, true), attribute(provider_informed_of_the_relevant_fines_of_article_99_5, true), attribute(provider_informed_of_the_right_of_review_by_the_court_of_justice, true), attribute(market_surveillance_authority_informed_before_the_inspection, true)], Day, inspection_information_duties_met, [cite(eu_reg_2024_1689_art_75a_4)]).
test(inspection_information_authority_missing_directly) :-
    assessment_day(Day),
    inspection_information([attribute(provider_informed_of_the_subject_matter_and_purpose_of_the_investigation, true), attribute(provider_informed_of_the_relevant_fines_of_article_99_5, true), attribute(provider_informed_of_the_right_of_review_by_the_court_of_justice, true), attribute(market_surveillance_authority_informed_before_the_inspection, false)], Day, prior_information_of_the_market_surveillance_authority_missing, [cite(eu_reg_2024_1689_art_75a_4)]).
test(inspection_information_provider_not_informed_directly) :-
    assessment_day(Day),
    inspection_information([attribute(provider_informed_of_the_right_of_review_by_the_court_of_justice, false)], Day, provider_not_informed_as_article_75a_4_requires, [cite(eu_reg_2024_1689_art_75a_4)]).
test(inspection_power_enter) :-
    assessment_day(Day),
    inspection_power([attribute(inspection_act, enter_premises_land_or_property), attribute(premises_land_or_property_of_the_operator_concerned_located_in_the_union, true)], Day, officials_may_enter, Citations),
    same_set(Citations, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_a)]).
test(inspection_power_no_entry) :-
    assessment_day(Day),
    inspection_power([attribute(inspection_act, enter_premises_land_or_property), attribute(premises_land_or_property_of_the_operator_concerned_located_in_the_union, false)], Day, no_power_to_enter_under_article_75a_4_a, _).
test(inspection_power_examine) :-
    assessment_day(Day),
    inspection_power([attribute(inspection_act, examine_books_data_and_other_material), attribute(material_relevant_to_the_execution_of_the_officials_tasks, true)], Day, officials_may_examine, Citations),
    same_set(Citations, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_b)]).
test(inspection_power_no_examination) :-
    assessment_day(Day),
    inspection_power([attribute(inspection_act, examine_books_data_and_other_material), attribute(material_relevant_to_the_execution_of_the_officials_tasks, false)], Day, no_power_to_examine_under_article_75a_4_b, _).
test(inspection_power_copies) :-
    assessment_day(Day),
    inspection_power([attribute(inspection_act, take_or_obtain_copies_or_extracts)], Day, officials_may_take_or_obtain_copies_or_extracts, Citations),
    same_set(Citations, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_c)]).
test(inspection_power_ask) :-
    assessment_day(Day),
    inspection_power([attribute(inspection_act, ask_for_explanations_and_record_the_answers), attribute(person_asked_is_subject_to_the_inspection_or_its_representative_or_staff, true), attribute(explanations_relate_to_the_subject_matter_and_purpose_of_the_inspection, true)], Day, officials_may_ask_for_explanations_and_record_the_answers, Citations),
    same_set(Citations, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_d)]).
test(inspection_power_no_asking) :-
    assessment_day(Day),
    inspection_power([attribute(inspection_act, ask_for_explanations_and_record_the_answers), attribute(person_asked_is_subject_to_the_inspection_or_its_representative_or_staff, true), attribute(explanations_relate_to_the_subject_matter_and_purpose_of_the_inspection, false)], Day, no_power_to_ask_under_article_75a_4_d, _).
test(inspection_power_seal) :-
    assessment_day(Day),
    inspection_power([attribute(inspection_act, seal_premises_books_or_records), attribute(sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection, true)], Day, officials_may_seal, Citations),
    same_set(Citations, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_e)]).
test(inspection_power_no_sealing) :-
    assessment_day(Day),
    inspection_power([attribute(inspection_act, seal_premises_books_or_records), attribute(sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection, false)], Day, no_power_to_seal_under_article_75a_4_e, _).
test(inspection_power_unsure_explanations_refer) :-
    assessment_day(Day),
    inspection_power([attribute(inspection_act, ask_for_explanations_and_record_the_answers), attribute(person_asked_is_subject_to_the_inspection_or_its_representative_or_staff, true), attribute(explanations_relate_to_the_subject_matter_and_purpose_of_the_inspection, unsure)], Day, needs_legal_review(open_textured(explanations_relate_to_the_subject_matter_and_purpose_of_the_inspection, cite(eu_reg_2024_1689_art_75a_4_d)), [inputs_relied_on([explanations_relate_to_the_subject_matter_and_purpose_of_the_inspection - unsure])]), []).
test(investigation_step_to_be_notified) :-
    assessment_day(Day),
    investigation_step([attribute(investigation_started, true), attribute(operator_notified_of_the_investigation, false)], Day, operator_to_be_notified_of_the_investigation, [cite(eu_reg_2024_1689_art_75a_2)]).
test(investigation_step_notification_met) :-
    assessment_day(Day),
    investigation_step([attribute(investigation_started, true), attribute(operator_notified_of_the_investigation, true)], Day, notification_duty_under_article_75a_2_met, [cite(eu_reg_2024_1689_art_75a_2)]).
test(investigation_step_may_adopt) :-
    assessment_day(Day),
    investigation_step([attribute(investigation_started, false), attribute(reasonable_grounds_to_suspect_non_compliance, true)], Day, may_adopt_a_decision_to_start_an_investigation, [cite(eu_reg_2024_1689_art_75a_2)]).
test(investigation_step_no_decision) :-
    assessment_day(Day),
    investigation_step([attribute(investigation_started, false), attribute(reasonable_grounds_to_suspect_non_compliance, false)], Day, no_investigation_decision_under_article_75a_2, [cite(eu_reg_2024_1689_art_75a_2)]).
test(investigation_step_missing_started) :-
    assessment_day(Day),
    investigation_step([attribute(operator_notified_of_the_investigation, false)], Day, indeterminate([investigation_started]), []).
test(the_referral_context_may_carry_an_unscored_provenance) :-
    assessment_day(Day),
    investigation_step([attribute(investigation_started, false), attribute(reasonable_grounds_to_suspect_non_compliance, unsure)], Day, needs_legal_review(Reason, [inputs_relied_on(Pairs)]), []),
    Reason == open_textured(reasonable_grounds_to_suspect_non_compliance, cite(eu_reg_2024_1689_art_75a_2)),
    Context = [inputs_relied_on(Pairs), provenance(s3, [cite(eu_reg_2024_1689_art_75a_2)])],
    Context = [inputs_relied_on([reasonable_grounds_to_suspect_non_compliance - unsure])|_].
test(commitments_decision_none_offered) :-
    assessment_day(Day),
    commitments_decision([attribute(commitments_offered_during_proceedings_under_article_75a_2, false)], Day, no_commitments_to_decide_on, [cite(eu_reg_2024_1689_art_75b)]).
test(commitments_decision_reject) :-
    assessment_day(Day),
    commitments_decision([attribute(commitments_offered_during_proceedings_under_article_75a_2, true), attribute(ai_office_considers_the_commitments_unable_to_ensure_effective_compliance, true)], Day, commitments_to_be_rejected_in_a_reasoned_decision, [cite(eu_reg_2024_1689_art_75b)]).
test(commitments_decision_may_make_binding) :-
    assessment_day(Day),
    commitments_decision([attribute(commitments_offered_during_proceedings_under_article_75a_2, true), attribute(ai_office_considers_the_commitments_unable_to_ensure_effective_compliance, false)], Day, commitments_may_be_made_binding_by_decision, [cite(eu_reg_2024_1689_art_75b)]).
test(reopening_without_a_binding_decision) :-
    assessment_day(Day),
    commitment_proceedings_reopening([attribute(commitments_made_binding_by_decision, false)], Day, no_commitment_decision_to_reopen, [cite(eu_reg_2024_1689_art_75b)]).
test(reopening_on_a_material_change) :-
    assessment_day(Day),
    commitment_proceedings_reopening([attribute(commitments_made_binding_by_decision, true), attribute(material_change_in_the_facts_on_which_the_decision_was_based, true)], Day, may_reopen_the_proceedings, Citations),
    same_set(Citations, [cite(eu_reg_2024_1689_art_75b), cite(eu_reg_2024_1689_art_75b_a), cite(eu_reg_2024_1689_art_75b_b), cite(eu_reg_2024_1689_art_75b_c)]).
test(reopening_without_a_ground) :-
    assessment_day(Day),
    commitment_proceedings_reopening([attribute(commitments_made_binding_by_decision, true), attribute(material_change_in_the_facts_on_which_the_decision_was_based, false), attribute(operator_acts_contrary_to_its_commitments, false), attribute(decision_based_on_incomplete_incorrect_or_misleading_information, false)], Day, no_ground_to_reopen_under_article_75b, _).
test(reopening_unsure_material_change_refers) :-
    assessment_day(Day),
    commitment_proceedings_reopening([attribute(commitments_made_binding_by_decision, true), attribute(material_change_in_the_facts_on_which_the_decision_was_based, unsure), attribute(operator_acts_contrary_to_its_commitments, false), attribute(decision_based_on_incomplete_incorrect_or_misleading_information, false)], Day, needs_legal_review(open_textured(material_change_in_the_facts_on_which_the_decision_was_based, cite(eu_reg_2024_1689_art_75b_a)), [inputs_relied_on([material_change_in_the_facts_on_which_the_decision_was_based - unsure])]), []).
test(non_compliance_procedure_closing) :-
    assessment_day(Day),
    non_compliance_procedure([attribute(ai_office_finding, no_grounds_for_a_non_compliance_decision)], Day, proceeding_to_be_closed_by_decision, [cite(eu_reg_2024_1689_art_75c_9)]).
test(non_compliance_procedure_preliminary_findings_first) :-
    assessment_day(Day),
    non_compliance_procedure([attribute(ai_office_finding, non_compliance_found), attribute(preliminary_findings_communicated_to_the_operator, false)], Day, preliminary_findings_to_be_communicated_first, [cite(eu_reg_2024_1689_art_75c_2)]).
test(non_compliance_procedure_explain_the_measures) :-
    assessment_day(Day),
    non_compliance_procedure([attribute(ai_office_finding, non_compliance_found), attribute(preliminary_findings_communicated_to_the_operator, true), attribute(preliminary_findings_explain_the_measures, false)], Day, preliminary_findings_to_explain_the_measures, [cite(eu_reg_2024_1689_art_75c_2)]).
test(non_compliance_procedure_decision_to_be_adopted) :-
    assessment_day(Day),
    non_compliance_procedure([attribute(ai_office_finding, non_compliance_found), attribute(preliminary_findings_communicated_to_the_operator, true), attribute(preliminary_findings_explain_the_measures, true)], Day, non_compliance_decision_to_be_adopted, Citations),
    same_set(Citations, [cite(eu_reg_2024_1689_art_75c_1), cite(eu_reg_2024_1689_art_75c_2)]).
test(measures_description_duty_no_measures) :-
    assessment_day(Day),
    measures_description_duty([attribute(non_compliance_decision_orders_measures, false)], Day, no_measures_ordered_in_the_decision, [cite(eu_reg_2024_1689_art_75c_3)]).
test(measures_description_duty_now_due) :-
    assessment_day(Day),
    measures_description_duty([attribute(non_compliance_decision_orders_measures, true), attribute(measures_implemented, true)], Day, description_of_the_measures_taken_now_due, [cite(eu_reg_2024_1689_art_75c_3)]).
test(measures_description_duty_upon_implementation) :-
    assessment_day(Day),
    measures_description_duty([attribute(non_compliance_decision_orders_measures, true), attribute(measures_implemented, false)], Day, description_due_upon_implementation_of_the_measures, [cite(eu_reg_2024_1689_art_75c_3)]).
test(fine_tier_article_99_5) :-
    assessment_day(Day),
    fine_tier([attribute(conduct_to_be_fined, supply_of_incorrect_incomplete_or_misleading_information_in_reply_to_a_request)], Day, subject_to_administrative_fines_as_referred_to_in_article_99_5, [cite(eu_reg_2024_1689_art_75c_4)]).
test(fine_tier_article_99_4) :-
    assessment_day(Day),
    fine_tier([attribute(conduct_to_be_fined, infringement_of_an_applicable_provision_other_than_article_5)], Day, subject_to_administrative_fines_as_referred_to_in_article_99_4, Citations),
    same_set(Citations, [cite(eu_reg_2024_1689_art_75c_4), cite(eu_reg_2024_1689_art_75c_4_a), cite(eu_reg_2024_1689_art_75c_4_b), cite(eu_reg_2024_1689_art_75c_4_c)]).
test(periodic_penalty_payment_other_conduct) :-
    assessment_day(Day),
    periodic_penalty_payment([attribute(conduct_to_be_compelled, other_conduct)], Day, no_periodic_penalty_payment_under_article_75c_5, Citations),
    length(Citations, 8).
test(periodic_penalty_payment_binding_commitments) :-
    assessment_day(Day),
    periodic_penalty_payment([attribute(conduct_to_be_compelled, compliance_with_binding_commitments)], Day, periodic_penalty_payment_may_be_imposed, Citations),
    same_set(Citations, [cite(eu_reg_2024_1689_art_75c_5), cite(eu_reg_2024_1689_art_75c_5_a), cite(eu_reg_2024_1689_art_75c_5_b), cite(eu_reg_2024_1689_art_75c_5_c), cite(eu_reg_2024_1689_art_75c_5_d), cite(eu_reg_2024_1689_art_75c_5_e), cite(eu_reg_2024_1689_art_75c_5_f), cite(eu_reg_2024_1689_art_75c_5_g)]).
test(limitation_period_start_single) :-
    assessment_day(Day),
    limitation_period_start([attribute(limitation_subject, power_to_act_on_a_single_infringement)], Day, five_years_from_the_day_the_infringement_is_committed, [cite(eu_reg_2024_1689_art_75c_8)]).
test(limitation_period_start_continuing) :-
    assessment_day(Day),
    limitation_period_start([attribute(limitation_subject, power_to_act_on_a_continuing_or_repeated_infringement)], Day, five_years_from_the_day_the_infringement_ceases, [cite(eu_reg_2024_1689_art_75c_8)]).
test(limitation_period_start_enforcement) :-
    assessment_day(Day),
    limitation_period_start([attribute(limitation_subject, power_to_enforce_a_decision)], Day, five_years_from_the_day_the_decision_becomes_final, [cite(eu_reg_2024_1689_art_75c_8)]).
test(file_access_negotiated_disclosure) :-
    assessment_day(Day),
    file_access([attribute(file_item, other_item_of_the_file)], Day, access_under_the_terms_of_a_negotiated_disclosure, [cite(eu_reg_2024_1689_art_75d_2)]).
test(file_access_internal_document_not_covered) :-
    assessment_day(Day),
    file_access([attribute(file_item, internal_document_of_the_ai_office_the_board_or_another_authority)], Day, not_covered_by_the_right_of_access_to_the_file, [cite(eu_reg_2024_1689_art_75d_2)]).
test(decision_publication_no_duty) :-
    assessment_day(Day),
    decision_publication([attribute(decision_adopted_under, decision_under_another_provision)], Day, no_publication_duty_under_article_75d_4, [cite(eu_reg_2024_1689_art_75d_4)]).
test(decision_publication_complete) :-
    assessment_day(Day),
    decision_publication([attribute(decision_adopted_under, decision_under_article_75b), attribute(publication_states_the_names_of_the_parties, true), attribute(publication_states_the_main_content_including_any_penalties, true)], Day, publication_states_what_article_75d_4_requires, [cite(eu_reg_2024_1689_art_75d_4)]).
test(decision_publication_incomplete) :-
    assessment_day(Day),
    decision_publication([attribute(decision_adopted_under, decision_under_article_75c), attribute(publication_states_the_main_content_including_any_penalties, false)], Day, publication_does_not_state_what_article_75d_4_requires, [cite(eu_reg_2024_1689_art_75d_4)]).
test(every_contract_query_has_one_solution_on_an_empty_profile) :-
    assessment_day(Day),
    findall(R, information_request_content([], Day, R, _), [_]),
    findall(R, inspection_information([], Day, R, _), [_]),
    findall(R, inspection_power([], Day, R, _), [_]),
    findall(R, investigation_step([], Day, R, _), [_]),
    findall(R, commitments_decision([], Day, R, _), [_]),
    findall(R, commitment_proceedings_reopening([], Day, R, _), [_]),
    findall(R, non_compliance_procedure([], Day, R, _), [_]),
    findall(R, measures_description_duty([], Day, R, _), [_]),
    findall(R, fine_tier([], Day, R, _), [_]),
    findall(R, periodic_penalty_payment([], Day, R, _), [_]),
    findall(R, limitation_period_start([], Day, R, _), [_]),
    findall(R, file_access([], Day, R, _), [_]),
    findall(R, decision_publication([], Day, R, _), [_]).

test(copy_not_sent_does_not_meet_article_75a_3, fail) :-
    result_of(simple_request_complete_copy_not_sent, request_meets_article_75a_3).
test(request_by_decision_missing_review_does_not_meet, fail) :-
    result_of(request_by_decision_missing_review, request_meets_article_75a_3).
test(authority_not_informed_duties_not_met, fail) :-
    result_of(inspection_authority_not_informed, inspection_information_duties_met).
test(officials_may_not_enter_outside_the_union, fail) :-
    result_of(enter_premises_outside_union, officials_may_enter).
test(officials_may_not_examine_irrelevant_material, fail) :-
    result_of(examine_irrelevant_material, officials_may_examine).
test(officials_may_not_ask_a_person_outside_the_inspection, fail) :-
    result_of(ask_person_outside_the_inspection, officials_may_ask_for_explanations_and_record_the_answers).
test(officials_may_not_seal_beyond_necessity, fail) :-
    result_of(seal_beyond_necessity, officials_may_seal).
test(unsure_sealing_is_not_a_final_permission, fail) :-
    result_of(unsure_sealing, officials_may_seal).
test(notified_investigation_is_not_to_be_notified, fail) :-
    result_of(investigation_started_notified, operator_to_be_notified_of_the_investigation).
test(no_grounds_do_not_permit_an_investigation, fail) :-
    result_of(no_grounds_no_investigation, may_adopt_a_decision_to_start_an_investigation).
test(able_commitments_are_not_to_be_rejected, fail) :-
    result_of(commitments_considered_able, commitments_to_be_rejected_in_a_reasoned_decision).
test(no_ground_does_not_permit_reopening, fail) :-
    result_of(no_reopening_ground, may_reopen_the_proceedings).
test(unexplained_preliminary_findings_do_not_lead_to_the_decision, fail) :-
    result_of(preliminary_findings_without_measures, non_compliance_decision_to_be_adopted).
test(unimplemented_measures_are_not_yet_to_be_described, fail) :-
    result_of(measures_not_yet_implemented, description_of_the_measures_taken_now_due).
test(binding_commitment_failure_is_not_article_99_5, fail) :-
    result_of(binding_commitment_failure, subject_to_administrative_fines_as_referred_to_in_article_99_5).
test(simple_request_reply_may_not_be_compelled, fail) :-
    result_of(simple_request_reply_compelled, periodic_penalty_payment_may_be_imposed).
test(single_infringement_does_not_run_from_cessation, fail) :-
    result_of(single_infringement, five_years_from_the_day_the_infringement_ceases).
test(other_file_item_is_not_excluded, fail) :-
    result_of(other_file_item, not_covered_by_the_right_of_access_to_the_file).
test(publication_without_names_does_not_state_it, fail) :-
    result_of(publication_without_names_of_a_commitment_decision, publication_states_what_article_75d_4_requires).
test(on_the_date_is_applicable, fail) :-
    result_of(on_application_date, not_applicable_on_date).
test(before_the_date_gives_no_access, fail) :-
    result_of(before_application_date, access_under_the_terms_of_a_negotiated_disclosure).
test(inspection_information_provider_not_informed_is_not_met, fail) :-
    assessment_day(Day),
    inspection_information([attribute(provider_informed_of_the_right_of_review_by_the_court_of_justice, false)], Day, inspection_information_duties_met, _).

cp_test_names([every_subject_has_an_expectation, every_subject_resolves_to_its_expected_answer, every_subject_has_exactly_one_verdict, every_checklist_is_non_empty_and_heads_with_the_verdict, every_subject_is_resolvable, every_answer_has_its_shape, the_checklist_cites_the_provision_of_each_key, complete_simple_request_meets_article_75a_3, copy_not_sent_awaits_its_copy, request_by_decision_missing_review_is_incomplete, inspection_information_duties_met, authority_not_informed_is_missing, officials_may_enter_in_the_union, officials_may_examine_relevant_material, officials_may_ask_a_person_subject_to_the_inspection, officials_may_seal_within_necessity, started_investigation_is_to_be_notified, reasonable_grounds_permit_an_investigation, unable_commitments_are_to_be_rejected, misleading_information_permits_reopening, explained_preliminary_findings_lead_to_the_decision, implemented_measures_are_now_to_be_described, misleading_reply_is_article_99_5, request_by_decision_reply_may_be_compelled, continuing_infringement_runs_from_cessation, other_file_item_is_open_under_negotiated_disclosure, complete_publication_states_what_article_75d_4_requires, before_the_date_is_not_applicable, direct_decide_matches_the_fixture, information_request_content_meets_article_75a_3, information_request_content_copy_still_to_be_sent, information_request_content_missing_fines_is_incomplete, information_request_content_before_the_date, information_request_content_empty_profile_is_indeterminate, information_request_content_wrong_type, inspection_information_duties_met_directly, inspection_information_authority_missing_directly, inspection_information_provider_not_informed_directly, inspection_power_enter, inspection_power_no_entry, inspection_power_examine, inspection_power_no_examination, inspection_power_copies, inspection_power_ask, inspection_power_no_asking, inspection_power_seal, inspection_power_no_sealing, inspection_power_unsure_explanations_refer, investigation_step_to_be_notified, investigation_step_notification_met, investigation_step_may_adopt, investigation_step_no_decision, investigation_step_missing_started, the_referral_context_may_carry_an_unscored_provenance, commitments_decision_none_offered, commitments_decision_reject, commitments_decision_may_make_binding, reopening_without_a_binding_decision, reopening_on_a_material_change, reopening_without_a_ground, reopening_unsure_material_change_refers, non_compliance_procedure_closing, non_compliance_procedure_preliminary_findings_first, non_compliance_procedure_explain_the_measures, non_compliance_procedure_decision_to_be_adopted, measures_description_duty_no_measures, measures_description_duty_now_due, measures_description_duty_upon_implementation, fine_tier_article_99_5, fine_tier_article_99_4, periodic_penalty_payment_other_conduct, periodic_penalty_payment_binding_commitments, limitation_period_start_single, limitation_period_start_continuing, limitation_period_start_enforcement, file_access_negotiated_disclosure, file_access_internal_document_not_covered, decision_publication_no_duty, decision_publication_complete, decision_publication_incomplete, every_contract_query_has_one_solution_on_an_empty_profile]).
cp_test_fail_names([copy_not_sent_does_not_meet_article_75a_3, request_by_decision_missing_review_does_not_meet, authority_not_informed_duties_not_met, officials_may_not_enter_outside_the_union, officials_may_not_examine_irrelevant_material, officials_may_not_ask_a_person_outside_the_inspection, officials_may_not_seal_beyond_necessity, unsure_sealing_is_not_a_final_permission, notified_investigation_is_not_to_be_notified, no_grounds_do_not_permit_an_investigation, able_commitments_are_not_to_be_rejected, no_ground_does_not_permit_reopening, unexplained_preliminary_findings_do_not_lead_to_the_decision, unimplemented_measures_are_not_yet_to_be_described, binding_commitment_failure_is_not_article_99_5, simple_request_reply_may_not_be_compelled, single_infringement_does_not_run_from_cessation, other_file_item_is_not_excluded, publication_without_names_does_not_state_it, on_the_date_is_applicable, before_the_date_gives_no_access, inspection_information_provider_not_informed_is_not_met]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
