% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_ai_office_enforcement_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_ai_office_enforcement_ai_office_enforcement, [decide_ai_office_enforcement/2, ai_office_enforcement_status/2, inspection_power/4, fine_tier/4, non_compliance_procedure/4]).
:- use_module(m__eu_ai_act_ai_office_enforcement_fixtures, [ai_office_enforcement_profile_for/2, ai_office_enforcement_assess/2]).

expected_result(todo_baseline_subject, access_under_the_terms_of_a_negotiated_disclosure).
expected_result(simple_request_complete_copy_sent, request_meets_article_75a_3).
expected_result(simple_request_complete_copy_not_sent, request_content_complete_and_copy_still_to_be_sent).
expected_result(simple_request_missing_voluntary_notice, request_does_not_state_what_article_75a_3_requires).
expected_result(request_by_decision_complete_copy_sent, request_meets_article_75a_3).
expected_result(request_by_decision_missing_review, request_does_not_state_what_article_75a_3_requires).
expected_result(inspection_information_complete, inspection_information_duties_met).
expected_result(inspection_authority_not_informed, prior_information_of_the_market_surveillance_authority_missing).
expected_result(inspection_provider_not_told_the_fines, provider_not_informed_as_article_75a_4_requires).
expected_result(enter_premises_in_the_union, officials_may_enter).
expected_result(enter_premises_outside_union, no_power_to_enter_under_article_75a_4_a).
expected_result(examine_relevant_material, officials_may_examine).
expected_result(examine_irrelevant_material, no_power_to_examine_under_article_75a_4_b).
expected_result(copies_any_profile, officials_may_take_or_obtain_copies_or_extracts).
expected_result(ask_person_subject_to_the_inspection, officials_may_ask_for_explanations_and_record_the_answers).
expected_result(ask_person_outside_the_inspection, no_power_to_ask_under_article_75a_4_d).
expected_result(seal_within_necessity, officials_may_seal).
expected_result(seal_beyond_necessity, no_power_to_seal_under_article_75a_4_e).
expected_result(unsure_sealing, needs_legal_review(open_textured(sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection, cite(eu_reg_2024_1689_art_75a_4_e)), [inputs_relied_on([sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection - unsure])])).
expected_result(investigation_started_not_notified, operator_to_be_notified_of_the_investigation).
expected_result(investigation_started_notified, notification_duty_under_article_75a_2_met).
expected_result(reasonable_grounds_no_investigation, may_adopt_a_decision_to_start_an_investigation).
expected_result(no_grounds_no_investigation, no_investigation_decision_under_article_75a_2).
expected_result(unsure_grounds_no_investigation, needs_legal_review(open_textured(reasonable_grounds_to_suspect_non_compliance, cite(eu_reg_2024_1689_art_75a_2)), [inputs_relied_on([reasonable_grounds_to_suspect_non_compliance - unsure])])).
expected_result(empty_investigation_profile, indeterminate([investigation_started])).
expected_result(no_commitments_offered, no_commitments_to_decide_on).
expected_result(commitments_considered_unable, commitments_to_be_rejected_in_a_reasoned_decision).
expected_result(commitments_considered_able, commitments_may_be_made_binding_by_decision).
expected_result(no_binding_commitment_decision, no_commitment_decision_to_reopen).
expected_result(reopen_on_misleading_information, may_reopen_the_proceedings).
expected_result(no_reopening_ground, no_ground_to_reopen_under_article_75b).
expected_result(no_grounds_finding, proceeding_to_be_closed_by_decision).
expected_result(finding_without_preliminary_findings, preliminary_findings_to_be_communicated_first).
expected_result(preliminary_findings_without_measures, preliminary_findings_to_explain_the_measures).
expected_result(preliminary_findings_with_measures, non_compliance_decision_to_be_adopted).
expected_result(decision_orders_no_measures, no_measures_ordered_in_the_decision).
expected_result(measures_already_implemented, description_of_the_measures_taken_now_due).
expected_result(measures_not_yet_implemented, description_due_upon_implementation_of_the_measures).
expected_result(misleading_reply, subject_to_administrative_fines_as_referred_to_in_article_99_5).
expected_result(binding_commitment_failure, subject_to_administrative_fines_as_referred_to_in_article_99_4).
expected_result(simple_request_reply_compelled, no_periodic_penalty_payment_under_article_75c_5).
expected_result(request_by_decision_reply_compelled, periodic_penalty_payment_may_be_imposed).
expected_result(single_infringement, five_years_from_the_day_the_infringement_is_committed).
expected_result(continuing_infringement, five_years_from_the_day_the_infringement_ceases).
expected_result(decision_enforcement, five_years_from_the_day_the_decision_becomes_final).
expected_result(correspondence_item, not_covered_by_the_right_of_access_to_the_file).
expected_result(other_file_item, access_under_the_terms_of_a_negotiated_disclosure).
expected_result(investigation_decision_publication, no_publication_duty_under_article_75d_4).
expected_result(complete_publication_of_a_non_compliance_decision, publication_states_what_article_75d_4_requires).
expected_result(publication_without_names_of_a_commitment_decision, publication_does_not_state_what_article_75d_4_requires).
expected_result(before_application_date, not_applicable_on_date).
expected_result(on_application_date, access_under_the_terms_of_a_negotiated_disclosure).
expected_result(impossible_assessment_date, input_problems([wrong_type(assessment_date)])).
expected_result(unknown_profile_key, input_problems([unknown_key(foo)])).

subject_result(Subject, Result) :-
    ai_office_enforcement_assess(Subject, ai_office_enforcement_verdict(_, Result, _)).

same_citations(Actual, Expected) :-
    sort(Actual, Sorted),
    sort(Expected, Sorted).

test(every_subject_yields_its_expected_result) :-
    findall(Subject - Result, expected_result(Subject, Result), Expected),
    findall(Subject - Result, expected_subject_read_out(Subject, Result), Actual),
    Actual == Expected.
test(the_baseline_profile_yields_exactly_one_status) :-
    ai_office_enforcement_profile_for(todo_baseline_subject, Request),
    findall(Status, ai_office_enforcement_status(Request, Status), Statuses),
    Statuses = [_].
test(the_verdict_carries_a_citation) :-
    ai_office_enforcement_profile_for(todo_baseline_subject, Request),
    decide_ai_office_enforcement(Request, ai_office_enforcement_verdict(file_access, _Status, [_FirstCitation|_OtherCitations])).
test(the_baseline_citation_is_article_75d_2) :-
    ai_office_enforcement_assess(todo_baseline_subject, ai_office_enforcement_verdict(_, _, Citations)),
    Citations == [cite(eu_reg_2024_1689_art_75d_2)].
test(not_applicable_cites_article_113_only) :-
    ai_office_enforcement_assess(before_application_date, ai_office_enforcement_verdict(_, _, Citations)),
    Citations == [cite(eu_reg_2024_1689_art_113)].
test(a_not_final_answer_has_no_citations) :-
    ai_office_enforcement_assess(empty_investigation_profile, ai_office_enforcement_verdict(_, _, Citations)),
    Citations == [].
test(article_99_4_cites_the_paragraph_and_its_three_points) :-
    ai_office_enforcement_assess(binding_commitment_failure, ai_office_enforcement_verdict(_, _, Citations)),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_75c_4), cite(eu_reg_2024_1689_art_75c_4_a), cite(eu_reg_2024_1689_art_75c_4_b), cite(eu_reg_2024_1689_art_75c_4_c)]).
test(the_non_compliance_decision_cites_paragraphs_1_and_2) :-
    ai_office_enforcement_assess(preliminary_findings_with_measures, ai_office_enforcement_verdict(_, _, Citations)),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_75c_1), cite(eu_reg_2024_1689_art_75c_2)]).
test(the_act_asked_about_shows_in_the_citations) :-
    ai_office_enforcement_assess(enter_premises_outside_union, ai_office_enforcement_verdict(_, _, Citations)),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_a)]).
test(an_empty_inspection_profile_reads_out_the_act) :-
    findall(Result - Citations, inspection_power([], date(2026, 9, 1), Result, Citations), Answers),
    Answers == [indeterminate([inspection_act]) - []].
test(an_empty_fine_profile_reads_out_the_conduct) :-
    findall(Result, fine_tier([], date(2026, 9, 1), Result, _), Results),
    Results == [indeterminate([conduct_to_be_fined])].
test(a_non_compliance_finding_reads_out_the_preliminary_findings) :-
    findall(Result, non_compliance_procedure([attribute(ai_office_finding, non_compliance_found)], date(2026, 9, 1), Result, _), Results),
    Results == [indeterminate([preliminary_findings_communicated_to_the_operator])].

expected_subject_read_out(Subject, Result) :-
    expected_result(Subject, _),
    subject_result(Subject, Result).

cp_test_names([every_subject_yields_its_expected_result, the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, the_baseline_citation_is_article_75d_2, not_applicable_cites_article_113_only, a_not_final_answer_has_no_citations, article_99_4_cites_the_paragraph_and_its_three_points, the_non_compliance_decision_cites_paragraphs_1_and_2, the_act_asked_about_shows_in_the_citations, an_empty_inspection_profile_reads_out_the_act, an_empty_fine_profile_reads_out_the_conduct, a_non_compliance_finding_reads_out_the_preliminary_findings]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
