% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_ai_office_enforcement_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_ai_office_enforcement_ai_office_enforcement, [ai_office_enforcement_status/2, ai_office_enforcement_status_values/1]).
:- use_module(m__eu_ai_act_ai_office_enforcement_fixtures, [ai_office_enforcement_profile_for/2, ai_office_enforcement_assess/2]).

subject_result(Subject, Result) :-
    ai_office_enforcement_assess(Subject, ai_office_enforcement_verdict(_, Result, _)).

status_atom(Atom) :-
    ai_office_enforcement_status_values(Values),
    member(Atom, Values).

test(the_status_table_has_a_near_miss_atom) :-
    ai_office_enforcement_status_values(StatusValues),
    StatusValues = [_, _|_].
test(every_control_atom_is_a_status_atom) :-
    maplist(status_atom, [request_meets_article_75a_3, request_content_complete_and_copy_still_to_be_sent, request_does_not_state_what_article_75a_3_requires, inspection_information_duties_met, prior_information_of_the_market_surveillance_authority_missing, provider_not_informed_as_article_75a_4_requires, officials_may_enter, no_power_to_enter_under_article_75a_4_a, officials_may_examine, no_power_to_examine_under_article_75a_4_b, officials_may_ask_for_explanations_and_record_the_answers, no_power_to_ask_under_article_75a_4_d, officials_may_seal, no_power_to_seal_under_article_75a_4_e, operator_to_be_notified_of_the_investigation, notification_duty_under_article_75a_2_met, may_adopt_a_decision_to_start_an_investigation, no_investigation_decision_under_article_75a_2, commitments_may_be_made_binding_by_decision, commitments_to_be_rejected_in_a_reasoned_decision, no_commitments_to_decide_on, may_reopen_the_proceedings, no_ground_to_reopen_under_article_75b, no_commitment_decision_to_reopen, non_compliance_decision_to_be_adopted, preliminary_findings_to_explain_the_measures, preliminary_findings_to_be_communicated_first, proceeding_to_be_closed_by_decision, description_of_the_measures_taken_now_due, description_due_upon_implementation_of_the_measures, no_measures_ordered_in_the_decision, subject_to_administrative_fines_as_referred_to_in_article_99_5, subject_to_administrative_fines_as_referred_to_in_article_99_4, periodic_penalty_payment_may_be_imposed, no_periodic_penalty_payment_under_article_75c_5, five_years_from_the_day_the_infringement_is_committed, five_years_from_the_day_the_infringement_ceases, five_years_from_the_day_the_decision_becomes_final, access_under_the_terms_of_a_negotiated_disclosure, not_covered_by_the_right_of_access_to_the_file, publication_states_what_article_75d_4_requires, publication_does_not_state_what_article_75d_4_requires, no_publication_duty_under_article_75d_4, not_applicable_on_date]).
test(the_baseline_profile_yields_exactly_one_status) :-
    ai_office_enforcement_profile_for(todo_baseline_subject, Request),
    findall(Status, ai_office_enforcement_status(Request, Status), [_]).
test(a_complete_request_with_its_copy_meets_article_75a_3) :-
    subject_result(simple_request_complete_copy_sent, request_meets_article_75a_3).
test(an_unsent_copy_is_the_near_miss) :-
    subject_result(simple_request_complete_copy_not_sent, request_content_complete_and_copy_still_to_be_sent).
test(a_missing_voluntary_notice_is_incomplete) :-
    subject_result(simple_request_missing_voluntary_notice, request_does_not_state_what_article_75a_3_requires).
test(a_complete_request_by_decision_meets_article_75a_3) :-
    subject_result(request_by_decision_complete_copy_sent, request_meets_article_75a_3).
test(complete_inspection_information) :-
    subject_result(inspection_information_complete, inspection_information_duties_met).
test(an_uninformed_authority_is_the_near_miss) :-
    subject_result(inspection_authority_not_informed, prior_information_of_the_market_surveillance_authority_missing).
test(fines_not_told_is_the_provider_route) :-
    subject_result(inspection_provider_not_told_the_fines, provider_not_informed_as_article_75a_4_requires).
test(premises_in_the_union_may_be_entered) :-
    subject_result(enter_premises_in_the_union, officials_may_enter).
test(relevant_material_may_be_examined) :-
    subject_result(examine_relevant_material, officials_may_examine).
test(a_person_subject_to_the_inspection_may_be_asked) :-
    subject_result(ask_person_subject_to_the_inspection, officials_may_ask_for_explanations_and_record_the_answers).
test(necessary_sealing_is_allowed) :-
    subject_result(seal_within_necessity, officials_may_seal).
test(copies_need_no_further_key) :-
    subject_result(copies_any_profile, officials_may_take_or_obtain_copies_or_extracts).
test(an_unnotified_operator_must_be_notified) :-
    subject_result(investigation_started_not_notified, operator_to_be_notified_of_the_investigation).
test(reasonable_grounds_permit_an_investigation) :-
    subject_result(reasonable_grounds_no_investigation, may_adopt_a_decision_to_start_an_investigation).
test(able_commitments_may_be_made_binding) :-
    subject_result(commitments_considered_able, commitments_may_be_made_binding_by_decision).
test(no_offer_leaves_nothing_to_decide) :-
    subject_result(no_commitments_offered, no_commitments_to_decide_on).
test(misleading_information_permits_reopening) :-
    subject_result(reopen_on_misleading_information, may_reopen_the_proceedings).
test(explained_preliminary_findings_lead_to_the_decision) :-
    subject_result(preliminary_findings_with_measures, non_compliance_decision_to_be_adopted).
test(no_grounds_close_the_proceeding) :-
    subject_result(no_grounds_finding, proceeding_to_be_closed_by_decision).
test(implemented_measures_make_the_description_due) :-
    subject_result(measures_already_implemented, description_of_the_measures_taken_now_due).
test(a_misleading_reply_is_article_99_5) :-
    subject_result(misleading_reply, subject_to_administrative_fines_as_referred_to_in_article_99_5).
test(a_request_by_decision_may_be_backed_by_a_periodic_penalty) :-
    subject_result(request_by_decision_reply_compelled, periodic_penalty_payment_may_be_imposed).
test(a_single_infringement_runs_from_commission) :-
    subject_result(single_infringement, five_years_from_the_day_the_infringement_is_committed).
test(another_item_is_open_under_negotiated_disclosure) :-
    subject_result(other_file_item, access_under_the_terms_of_a_negotiated_disclosure).
test(a_complete_publication_states_what_is_required) :-
    subject_result(complete_publication_of_a_non_compliance_decision, publication_states_what_article_75d_4_requires).
test(an_investigation_decision_has_no_publication_duty) :-
    subject_result(investigation_decision_publication, no_publication_duty_under_article_75d_4).
test(on_the_date_the_provisions_apply) :-
    subject_result(on_application_date, access_under_the_terms_of_a_negotiated_disclosure).
test(the_day_before_is_not_applicable) :-
    subject_result(before_application_date, not_applicable_on_date).

test(the_baseline_profile_yields_no_other_table_status, fail) :-
    ai_office_enforcement_profile_for(todo_baseline_subject, Request),
    findall(Status, ai_office_enforcement_status(Request, Status), [BaselineStatus]),
    ai_office_enforcement_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    ai_office_enforcement_status(Request, Other).
test(an_unsent_copy_does_not_meet_article_75a_3, fail) :-
    subject_result(simple_request_complete_copy_not_sent, request_meets_article_75a_3).
test(a_missing_voluntary_notice_does_not_meet_article_75a_3, fail) :-
    subject_result(simple_request_missing_voluntary_notice, request_meets_article_75a_3).
test(a_request_by_decision_without_review_does_not_meet_article_75a_3, fail) :-
    subject_result(request_by_decision_missing_review, request_meets_article_75a_3).
test(an_uninformed_authority_does_not_meet_the_duties, fail) :-
    subject_result(inspection_authority_not_informed, inspection_information_duties_met).
test(fines_not_told_does_not_meet_the_duties, fail) :-
    subject_result(inspection_provider_not_told_the_fines, inspection_information_duties_met).
test(premises_outside_the_union_may_not_be_entered, fail) :-
    subject_result(enter_premises_outside_union, officials_may_enter).
test(irrelevant_material_may_not_be_examined, fail) :-
    subject_result(examine_irrelevant_material, officials_may_examine).
test(a_person_outside_the_inspection_may_not_be_asked, fail) :-
    subject_result(ask_person_outside_the_inspection, officials_may_ask_for_explanations_and_record_the_answers).
test(sealing_beyond_necessity_is_not_allowed, fail) :-
    subject_result(seal_beyond_necessity, officials_may_seal).
test(unsure_sealing_is_not_a_permission, fail) :-
    subject_result(unsure_sealing, officials_may_seal).
test(a_notified_operator_is_not_still_to_be_notified, fail) :-
    subject_result(investigation_started_notified, operator_to_be_notified_of_the_investigation).
test(no_grounds_do_not_permit_an_investigation, fail) :-
    subject_result(no_grounds_no_investigation, may_adopt_a_decision_to_start_an_investigation).
test(unsure_grounds_do_not_permit_an_investigation, fail) :-
    subject_result(unsure_grounds_no_investigation, may_adopt_a_decision_to_start_an_investigation).
test(unable_commitments_may_not_be_made_binding, fail) :-
    subject_result(commitments_considered_unable, commitments_may_be_made_binding_by_decision).
test(no_ground_does_not_permit_reopening, fail) :-
    subject_result(no_reopening_ground, may_reopen_the_proceedings).
test(no_binding_decision_does_not_permit_reopening, fail) :-
    subject_result(no_binding_commitment_decision, may_reopen_the_proceedings).
test(unexplained_preliminary_findings_do_not_lead_to_the_decision, fail) :-
    subject_result(preliminary_findings_without_measures, non_compliance_decision_to_be_adopted).
test(uncommunicated_findings_do_not_lead_to_the_decision, fail) :-
    subject_result(finding_without_preliminary_findings, non_compliance_decision_to_be_adopted).
test(unimplemented_measures_do_not_make_it_due_now, fail) :-
    subject_result(measures_not_yet_implemented, description_of_the_measures_taken_now_due).
test(no_ordered_measures_make_no_description_due, fail) :-
    subject_result(decision_orders_no_measures, description_of_the_measures_taken_now_due).
test(a_binding_commitment_failure_is_not_article_99_5, fail) :-
    subject_result(binding_commitment_failure, subject_to_administrative_fines_as_referred_to_in_article_99_5).
test(a_misleading_reply_is_not_article_99_4, fail) :-
    subject_result(misleading_reply, subject_to_administrative_fines_as_referred_to_in_article_99_4).
test(a_simple_request_may_not_be_backed_by_a_periodic_penalty, fail) :-
    subject_result(simple_request_reply_compelled, periodic_penalty_payment_may_be_imposed).
test(a_continuing_infringement_does_not_run_from_commission, fail) :-
    subject_result(continuing_infringement, five_years_from_the_day_the_infringement_is_committed).
test(enforcement_does_not_run_from_cessation, fail) :-
    subject_result(decision_enforcement, five_years_from_the_day_the_infringement_ceases).
test(correspondence_is_not_open_under_negotiated_disclosure, fail) :-
    subject_result(correspondence_item, access_under_the_terms_of_a_negotiated_disclosure).
test(a_publication_without_names_does_not, fail) :-
    subject_result(publication_without_names_of_a_commitment_decision, publication_states_what_article_75d_4_requires).
test(the_day_before_gives_no_access_answer, fail) :-
    subject_result(before_application_date, access_under_the_terms_of_a_negotiated_disclosure).
test(an_unknown_key_gives_no_final_answer, fail) :-
    subject_result(unknown_profile_key, Result),
    status_atom(Result).

cp_test_names([the_status_table_has_a_near_miss_atom, every_control_atom_is_a_status_atom, the_baseline_profile_yields_exactly_one_status, a_complete_request_with_its_copy_meets_article_75a_3, an_unsent_copy_is_the_near_miss, a_missing_voluntary_notice_is_incomplete, a_complete_request_by_decision_meets_article_75a_3, complete_inspection_information, an_uninformed_authority_is_the_near_miss, fines_not_told_is_the_provider_route, premises_in_the_union_may_be_entered, relevant_material_may_be_examined, a_person_subject_to_the_inspection_may_be_asked, necessary_sealing_is_allowed, copies_need_no_further_key, an_unnotified_operator_must_be_notified, reasonable_grounds_permit_an_investigation, able_commitments_may_be_made_binding, no_offer_leaves_nothing_to_decide, misleading_information_permits_reopening, explained_preliminary_findings_lead_to_the_decision, no_grounds_close_the_proceeding, implemented_measures_make_the_description_due, a_misleading_reply_is_article_99_5, a_request_by_decision_may_be_backed_by_a_periodic_penalty, a_single_infringement_runs_from_commission, another_item_is_open_under_negotiated_disclosure, a_complete_publication_states_what_is_required, an_investigation_decision_has_no_publication_duty, on_the_date_the_provisions_apply, the_day_before_is_not_applicable]).
cp_test_fail_names([the_baseline_profile_yields_no_other_table_status, an_unsent_copy_does_not_meet_article_75a_3, a_missing_voluntary_notice_does_not_meet_article_75a_3, a_request_by_decision_without_review_does_not_meet_article_75a_3, an_uninformed_authority_does_not_meet_the_duties, fines_not_told_does_not_meet_the_duties, premises_outside_the_union_may_not_be_entered, irrelevant_material_may_not_be_examined, a_person_outside_the_inspection_may_not_be_asked, sealing_beyond_necessity_is_not_allowed, unsure_sealing_is_not_a_permission, a_notified_operator_is_not_still_to_be_notified, no_grounds_do_not_permit_an_investigation, unsure_grounds_do_not_permit_an_investigation, unable_commitments_may_not_be_made_binding, no_ground_does_not_permit_reopening, no_binding_decision_does_not_permit_reopening, unexplained_preliminary_findings_do_not_lead_to_the_decision, uncommunicated_findings_do_not_lead_to_the_decision, unimplemented_measures_do_not_make_it_due_now, no_ordered_measures_make_no_description_due, a_binding_commitment_failure_is_not_article_99_5, a_misleading_reply_is_not_article_99_4, a_simple_request_may_not_be_backed_by_a_periodic_penalty, a_continuing_infringement_does_not_run_from_commission, enforcement_does_not_run_from_cessation, correspondence_is_not_open_under_negotiated_disclosure, a_publication_without_names_does_not, the_day_before_gives_no_access_answer, an_unknown_key_gives_no_final_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
