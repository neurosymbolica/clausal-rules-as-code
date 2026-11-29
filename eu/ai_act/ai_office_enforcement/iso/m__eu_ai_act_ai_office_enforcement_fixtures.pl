% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_ai_office_enforcement_fixtures, [ai_office_enforcement_subject/1, ai_office_enforcement_profile_for/2, ai_office_enforcement_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_ai_office_enforcement_ai_office_enforcement, [decide_ai_office_enforcement/2]).

ai_office_enforcement_subject(todo_baseline_subject).
ai_office_enforcement_subject(simple_request_complete_copy_sent).
ai_office_enforcement_subject(simple_request_complete_copy_not_sent).
ai_office_enforcement_subject(simple_request_missing_voluntary_notice).
ai_office_enforcement_subject(request_by_decision_complete_copy_sent).
ai_office_enforcement_subject(request_by_decision_missing_review).
ai_office_enforcement_subject(inspection_information_complete).
ai_office_enforcement_subject(inspection_authority_not_informed).
ai_office_enforcement_subject(inspection_provider_not_told_the_fines).
ai_office_enforcement_subject(enter_premises_in_the_union).
ai_office_enforcement_subject(enter_premises_outside_union).
ai_office_enforcement_subject(examine_relevant_material).
ai_office_enforcement_subject(examine_irrelevant_material).
ai_office_enforcement_subject(copies_any_profile).
ai_office_enforcement_subject(ask_person_subject_to_the_inspection).
ai_office_enforcement_subject(ask_person_outside_the_inspection).
ai_office_enforcement_subject(seal_within_necessity).
ai_office_enforcement_subject(seal_beyond_necessity).
ai_office_enforcement_subject(unsure_sealing).
ai_office_enforcement_subject(investigation_started_not_notified).
ai_office_enforcement_subject(investigation_started_notified).
ai_office_enforcement_subject(reasonable_grounds_no_investigation).
ai_office_enforcement_subject(no_grounds_no_investigation).
ai_office_enforcement_subject(unsure_grounds_no_investigation).
ai_office_enforcement_subject(empty_investigation_profile).
ai_office_enforcement_subject(no_commitments_offered).
ai_office_enforcement_subject(commitments_considered_unable).
ai_office_enforcement_subject(commitments_considered_able).
ai_office_enforcement_subject(no_binding_commitment_decision).
ai_office_enforcement_subject(reopen_on_misleading_information).
ai_office_enforcement_subject(no_reopening_ground).
ai_office_enforcement_subject(no_grounds_finding).
ai_office_enforcement_subject(finding_without_preliminary_findings).
ai_office_enforcement_subject(preliminary_findings_without_measures).
ai_office_enforcement_subject(preliminary_findings_with_measures).
ai_office_enforcement_subject(decision_orders_no_measures).
ai_office_enforcement_subject(measures_already_implemented).
ai_office_enforcement_subject(measures_not_yet_implemented).
ai_office_enforcement_subject(misleading_reply).
ai_office_enforcement_subject(binding_commitment_failure).
ai_office_enforcement_subject(simple_request_reply_compelled).
ai_office_enforcement_subject(request_by_decision_reply_compelled).
ai_office_enforcement_subject(single_infringement).
ai_office_enforcement_subject(continuing_infringement).
ai_office_enforcement_subject(decision_enforcement).
ai_office_enforcement_subject(correspondence_item).
ai_office_enforcement_subject(other_file_item).
ai_office_enforcement_subject(investigation_decision_publication).
ai_office_enforcement_subject(complete_publication_of_a_non_compliance_decision).
ai_office_enforcement_subject(publication_without_names_of_a_commitment_decision).
ai_office_enforcement_subject(before_application_date).
ai_office_enforcement_subject(on_application_date).
ai_office_enforcement_subject(impossible_assessment_date).
ai_office_enforcement_subject(unknown_profile_key).

ai_office_enforcement_profile_for(todo_baseline_subject, ai_office_enforcement_request(file_access, [attribute(file_item, other_item_of_the_file)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(simple_request_complete_copy_sent, ai_office_enforcement_request(information_request_content, [attribute(information_request_form, simple_request), attribute(request_states_the_legal_basis, true), attribute(request_states_the_purpose, true), attribute(request_specifies_the_information_required, true), attribute(request_sets_the_period_for_providing_the_information, true), attribute(request_indicates_that_a_reply_is_voluntary_but_must_be_correct_and_not_misleading, true), attribute(request_indicates_the_fines_of_article_99_5, true), attribute(copy_of_the_request_sent_to_the_market_surveillance_authority, true)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(simple_request_complete_copy_not_sent, ai_office_enforcement_request(information_request_content, [attribute(information_request_form, simple_request), attribute(request_states_the_legal_basis, true), attribute(request_states_the_purpose, true), attribute(request_specifies_the_information_required, true), attribute(request_sets_the_period_for_providing_the_information, true), attribute(request_indicates_that_a_reply_is_voluntary_but_must_be_correct_and_not_misleading, true), attribute(request_indicates_the_fines_of_article_99_5, true), attribute(copy_of_the_request_sent_to_the_market_surveillance_authority, false)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(simple_request_missing_voluntary_notice, ai_office_enforcement_request(information_request_content, [attribute(information_request_form, simple_request), attribute(request_states_the_legal_basis, true), attribute(request_states_the_purpose, true), attribute(request_specifies_the_information_required, true), attribute(request_sets_the_period_for_providing_the_information, true), attribute(request_indicates_that_a_reply_is_voluntary_but_must_be_correct_and_not_misleading, false), attribute(request_indicates_the_fines_of_article_99_5, true), attribute(copy_of_the_request_sent_to_the_market_surveillance_authority, true)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(request_by_decision_complete_copy_sent, ai_office_enforcement_request(information_request_content, [attribute(information_request_form, request_by_decision), attribute(request_states_the_legal_basis, true), attribute(request_states_the_purpose, true), attribute(request_specifies_the_information_required, true), attribute(request_sets_the_period_for_providing_the_information, true), attribute(request_indicates_the_fines_of_article_99_5, true), attribute(request_indicates_the_right_of_review_by_the_court_of_justice, true), attribute(copy_of_the_request_sent_to_the_market_surveillance_authority, true)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(request_by_decision_missing_review, ai_office_enforcement_request(information_request_content, [attribute(information_request_form, request_by_decision), attribute(request_states_the_legal_basis, true), attribute(request_states_the_purpose, true), attribute(request_specifies_the_information_required, true), attribute(request_sets_the_period_for_providing_the_information, true), attribute(request_indicates_the_fines_of_article_99_5, true), attribute(request_indicates_the_right_of_review_by_the_court_of_justice, false), attribute(copy_of_the_request_sent_to_the_market_surveillance_authority, true)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(inspection_information_complete, ai_office_enforcement_request(inspection_information, [attribute(provider_informed_of_the_subject_matter_and_purpose_of_the_investigation, true), attribute(provider_informed_of_the_relevant_fines_of_article_99_5, true), attribute(provider_informed_of_the_right_of_review_by_the_court_of_justice, true), attribute(market_surveillance_authority_informed_before_the_inspection, true)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(inspection_authority_not_informed, ai_office_enforcement_request(inspection_information, [attribute(provider_informed_of_the_subject_matter_and_purpose_of_the_investigation, true), attribute(provider_informed_of_the_relevant_fines_of_article_99_5, true), attribute(provider_informed_of_the_right_of_review_by_the_court_of_justice, true), attribute(market_surveillance_authority_informed_before_the_inspection, false)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(inspection_provider_not_told_the_fines, ai_office_enforcement_request(inspection_information, [attribute(provider_informed_of_the_subject_matter_and_purpose_of_the_investigation, true), attribute(provider_informed_of_the_relevant_fines_of_article_99_5, false), attribute(provider_informed_of_the_right_of_review_by_the_court_of_justice, true), attribute(market_surveillance_authority_informed_before_the_inspection, true)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(enter_premises_in_the_union, ai_office_enforcement_request(inspection_power, [attribute(inspection_act, enter_premises_land_or_property), attribute(premises_land_or_property_of_the_operator_concerned_located_in_the_union, true)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(enter_premises_outside_union, ai_office_enforcement_request(inspection_power, [attribute(inspection_act, enter_premises_land_or_property), attribute(premises_land_or_property_of_the_operator_concerned_located_in_the_union, false)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(examine_relevant_material, ai_office_enforcement_request(inspection_power, [attribute(inspection_act, examine_books_data_and_other_material), attribute(material_relevant_to_the_execution_of_the_officials_tasks, true)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(examine_irrelevant_material, ai_office_enforcement_request(inspection_power, [attribute(inspection_act, examine_books_data_and_other_material), attribute(material_relevant_to_the_execution_of_the_officials_tasks, false)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(copies_any_profile, ai_office_enforcement_request(inspection_power, [attribute(inspection_act, take_or_obtain_copies_or_extracts)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(ask_person_subject_to_the_inspection, ai_office_enforcement_request(inspection_power, [attribute(inspection_act, ask_for_explanations_and_record_the_answers), attribute(person_asked_is_subject_to_the_inspection_or_its_representative_or_staff, true), attribute(explanations_relate_to_the_subject_matter_and_purpose_of_the_inspection, true)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(ask_person_outside_the_inspection, ai_office_enforcement_request(inspection_power, [attribute(inspection_act, ask_for_explanations_and_record_the_answers), attribute(person_asked_is_subject_to_the_inspection_or_its_representative_or_staff, false), attribute(explanations_relate_to_the_subject_matter_and_purpose_of_the_inspection, true)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(seal_within_necessity, ai_office_enforcement_request(inspection_power, [attribute(inspection_act, seal_premises_books_or_records), attribute(sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection, true)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(seal_beyond_necessity, ai_office_enforcement_request(inspection_power, [attribute(inspection_act, seal_premises_books_or_records), attribute(sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection, false)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(unsure_sealing, ai_office_enforcement_request(inspection_power, [attribute(inspection_act, seal_premises_books_or_records), attribute(sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection, unsure)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(investigation_started_not_notified, ai_office_enforcement_request(investigation_step, [attribute(investigation_started, true), attribute(operator_notified_of_the_investigation, false)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(investigation_started_notified, ai_office_enforcement_request(investigation_step, [attribute(investigation_started, true), attribute(operator_notified_of_the_investigation, true)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(reasonable_grounds_no_investigation, ai_office_enforcement_request(investigation_step, [attribute(investigation_started, false), attribute(reasonable_grounds_to_suspect_non_compliance, true)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(no_grounds_no_investigation, ai_office_enforcement_request(investigation_step, [attribute(investigation_started, false), attribute(reasonable_grounds_to_suspect_non_compliance, false)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(unsure_grounds_no_investigation, ai_office_enforcement_request(investigation_step, [attribute(investigation_started, false), attribute(reasonable_grounds_to_suspect_non_compliance, unsure)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(empty_investigation_profile, ai_office_enforcement_request(investigation_step, [], date(2026, 9, 1))).
ai_office_enforcement_profile_for(no_commitments_offered, ai_office_enforcement_request(commitments_decision, [attribute(commitments_offered_during_proceedings_under_article_75a_2, false)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(commitments_considered_unable, ai_office_enforcement_request(commitments_decision, [attribute(commitments_offered_during_proceedings_under_article_75a_2, true), attribute(ai_office_considers_the_commitments_unable_to_ensure_effective_compliance, true)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(commitments_considered_able, ai_office_enforcement_request(commitments_decision, [attribute(commitments_offered_during_proceedings_under_article_75a_2, true), attribute(ai_office_considers_the_commitments_unable_to_ensure_effective_compliance, false)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(no_binding_commitment_decision, ai_office_enforcement_request(commitment_proceedings_reopening, [attribute(commitments_made_binding_by_decision, false)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(reopen_on_misleading_information, ai_office_enforcement_request(commitment_proceedings_reopening, [attribute(commitments_made_binding_by_decision, true), attribute(material_change_in_the_facts_on_which_the_decision_was_based, false), attribute(operator_acts_contrary_to_its_commitments, false), attribute(decision_based_on_incomplete_incorrect_or_misleading_information, true)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(no_reopening_ground, ai_office_enforcement_request(commitment_proceedings_reopening, [attribute(commitments_made_binding_by_decision, true), attribute(material_change_in_the_facts_on_which_the_decision_was_based, false), attribute(operator_acts_contrary_to_its_commitments, false), attribute(decision_based_on_incomplete_incorrect_or_misleading_information, false)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(no_grounds_finding, ai_office_enforcement_request(non_compliance_procedure, [attribute(ai_office_finding, no_grounds_for_a_non_compliance_decision)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(finding_without_preliminary_findings, ai_office_enforcement_request(non_compliance_procedure, [attribute(ai_office_finding, non_compliance_found), attribute(preliminary_findings_communicated_to_the_operator, false)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(preliminary_findings_without_measures, ai_office_enforcement_request(non_compliance_procedure, [attribute(ai_office_finding, non_compliance_found), attribute(preliminary_findings_communicated_to_the_operator, true), attribute(preliminary_findings_explain_the_measures, false)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(preliminary_findings_with_measures, ai_office_enforcement_request(non_compliance_procedure, [attribute(ai_office_finding, non_compliance_found), attribute(preliminary_findings_communicated_to_the_operator, true), attribute(preliminary_findings_explain_the_measures, true)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(decision_orders_no_measures, ai_office_enforcement_request(measures_description_duty, [attribute(non_compliance_decision_orders_measures, false)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(measures_already_implemented, ai_office_enforcement_request(measures_description_duty, [attribute(non_compliance_decision_orders_measures, true), attribute(measures_implemented, true)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(measures_not_yet_implemented, ai_office_enforcement_request(measures_description_duty, [attribute(non_compliance_decision_orders_measures, true), attribute(measures_implemented, false)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(misleading_reply, ai_office_enforcement_request(fine_tier, [attribute(conduct_to_be_fined, supply_of_incorrect_incomplete_or_misleading_information_in_reply_to_a_request)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(binding_commitment_failure, ai_office_enforcement_request(fine_tier, [attribute(conduct_to_be_fined, failure_to_comply_with_a_binding_commitment)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(simple_request_reply_compelled, ai_office_enforcement_request(periodic_penalty_payment, [attribute(conduct_to_be_compelled, other_conduct)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(request_by_decision_reply_compelled, ai_office_enforcement_request(periodic_penalty_payment, [attribute(conduct_to_be_compelled, compliance_with_an_information_request_ordered_by_decision)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(single_infringement, ai_office_enforcement_request(limitation_period_start, [attribute(limitation_subject, power_to_act_on_a_single_infringement)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(continuing_infringement, ai_office_enforcement_request(limitation_period_start, [attribute(limitation_subject, power_to_act_on_a_continuing_or_repeated_infringement)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(decision_enforcement, ai_office_enforcement_request(limitation_period_start, [attribute(limitation_subject, power_to_enforce_a_decision)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(correspondence_item, ai_office_enforcement_request(file_access, [attribute(file_item, correspondence_between_the_ai_office_and_those_authorities)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(other_file_item, ai_office_enforcement_request(file_access, [attribute(file_item, other_item_of_the_file)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(investigation_decision_publication, ai_office_enforcement_request(decision_publication, [attribute(decision_adopted_under, decision_under_another_provision)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(complete_publication_of_a_non_compliance_decision, ai_office_enforcement_request(decision_publication, [attribute(decision_adopted_under, decision_under_article_75c), attribute(publication_states_the_names_of_the_parties, true), attribute(publication_states_the_main_content_including_any_penalties, true)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(publication_without_names_of_a_commitment_decision, ai_office_enforcement_request(decision_publication, [attribute(decision_adopted_under, decision_under_article_75b), attribute(publication_states_the_names_of_the_parties, false), attribute(publication_states_the_main_content_including_any_penalties, true)], date(2026, 9, 1))).
ai_office_enforcement_profile_for(before_application_date, ai_office_enforcement_request(file_access, [attribute(file_item, other_item_of_the_file)], date(2026, 8, 1))).
ai_office_enforcement_profile_for(on_application_date, ai_office_enforcement_request(file_access, [attribute(file_item, other_item_of_the_file)], date(2026, 8, 2))).
ai_office_enforcement_profile_for(impossible_assessment_date, ai_office_enforcement_request(fine_tier, [], date(2025, 2, 29))).
ai_office_enforcement_profile_for(unknown_profile_key, ai_office_enforcement_request(fine_tier, [attribute(foo, true)], date(2026, 9, 1))).

ai_office_enforcement_assess(Subject, Verdict) :-
    ai_office_enforcement_profile_for(Subject, Request),
    decide_ai_office_enforcement(Request, Verdict).
