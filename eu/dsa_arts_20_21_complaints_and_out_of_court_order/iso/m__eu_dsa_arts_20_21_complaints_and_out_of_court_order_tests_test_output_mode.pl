% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_dsa_arts_20_21_complaints_and_out_of_court_order, [decide_dsa_arts_20_21_complaints_and_out_of_court_order/2, dsa_arts_20_21_complaints_and_out_of_court_order_status/2, dsa_arts_20_21_complaints_and_out_of_court_order_checklist/2, section_3_application_status/4, art_20_1_complaint_access_status/4, art_20_4_complaint_handling_status/4, art_20_5_6_complaint_decision_status/4, art_21_1_out_of_court_information_status/4, art_21_2_out_of_court_engagement_status/4, art_21_5_out_of_court_fees_status/4]).
:- use_module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_fixtures, [dsa_arts_20_21_complaints_and_out_of_court_order_profile_for/2]).

subject_profile(Subject, Profile) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(Subject, Profile).

test(the_baseline_profile_yields_exactly_one_status) :-
    subject_profile(large_provider_fully_compliant, Profile),
    findall(Status, dsa_arts_20_21_complaints_and_out_of_court_order_status(Profile, Status), Statuses),
    Statuses == [provider_compliant].
test(the_baseline_verdict_carries_every_question_citation) :-
    subject_profile(large_provider_fully_compliant, Profile),
    findall(Verdict, decide_dsa_arts_20_21_complaints_and_out_of_court_order(Profile, Verdict), [dsa_arts_20_21_complaints_and_out_of_court_order_verdict(provider_compliant, Citations)]),
    length(Citations, 15),
    member(cite(eu_reg_2022_2065_art_20_3), Citations),
    member(cite(eu_reg_2022_2065_art_21_5), Citations).
test(the_checklist_rows_each_carry_cited_provenance) :-
    subject_profile(large_provider_fully_compliant, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_checklist(Profile, Items),
    length(Items, 7),
    member(item(complaint_access, art_20_1_complaint_access_compliant, [cite(eu_reg_2022_2065_art_19_1)|_]), Items),
    member(item(out_of_court_fees, art_21_5_provider_bears_fees_and_reimburses_expenses, [cite(eu_reg_2022_2065_art_19_1)|_]), Items).
test(the_baseline_section_answer_is_read_out_once) :-
    subject_profile(large_provider_fully_compliant, Profile),
    findall(Result - Basis - Citations, section_3_application_status(Profile, Result, Basis, Citations), Answers),
    Answers == [section_3_applies - [] - [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2)]].
test(the_baseline_access_answer_is_read_out_once) :-
    subject_profile(large_provider_fully_compliant, Profile),
    findall(Result - Basis, art_20_1_complaint_access_status(Profile, Result, Basis, _), Answers),
    Answers == [art_20_1_complaint_access_compliant - []].
test(the_baseline_handling_answer_is_read_out_once) :-
    subject_profile(large_provider_fully_compliant, Profile),
    findall(Result - Basis, art_20_4_complaint_handling_status(Profile, Result, Basis, _), Answers),
    Answers == [art_20_4_complaint_handling_compliant - []].
test(the_baseline_decision_answer_is_read_out_once) :-
    subject_profile(large_provider_fully_compliant, Profile),
    findall(Result - Basis, art_20_5_6_complaint_decision_status(Profile, Result, Basis, _), Answers),
    Answers == [art_20_5_6_complaint_decision_compliant - []].
test(the_baseline_information_answer_is_read_out_once) :-
    subject_profile(large_provider_fully_compliant, Profile),
    findall(Result - Basis, art_21_1_out_of_court_information_status(Profile, Result, Basis, _), Answers),
    Answers == [art_21_1_out_of_court_information_compliant - []].
test(the_baseline_engagement_answer_is_read_out_once) :-
    subject_profile(large_provider_fully_compliant, Profile),
    findall(Result - Basis, art_21_2_out_of_court_engagement_status(Profile, Result, Basis, _), Answers),
    Answers == [art_21_2_engagement_compliant - [outside_fact(selected_out_of_court_body_certified, attested(true, attestation(host_service, recorded_moment, stated_reason, none)))]].
test(the_baseline_fees_answer_is_read_out_once) :-
    subject_profile(large_provider_fully_compliant, Profile),
    findall(Result, art_21_5_out_of_court_fees_status(Profile, Result, _, _), Answers),
    Answers == [art_21_5_provider_bears_fees_and_reimburses_expenses].
test(the_empty_profile_names_the_first_enterprise_key) :-
    findall(Result - Basis - Citations, section_3_application_status([], Result, Basis, Citations), Answers),
    Answers == [indeterminate([provider_qualifies_as_micro_or_small_enterprise]) - [] - []].
test(the_empty_profile_names_the_person_for_access) :-
    findall(Result, art_20_1_complaint_access_status([], Result, _, _), Answers),
    Answers == [indeterminate([person_concerned_is_recipient_or_notice_submitter])].
test(the_empty_profile_names_the_submission_for_handling) :-
    findall(Result, art_20_4_complaint_handling_status([], Result, _, _), Answers),
    Answers == [indeterminate([complaint_submitted_through_system])].
test(the_empty_profile_names_the_submission_for_the_decision) :-
    findall(Result, art_20_5_6_complaint_decision_status([], Result, _, _), Answers),
    Answers == [indeterminate([complaint_submitted_through_system])].
test(the_empty_profile_names_the_information_judgement) :-
    findall(Result, art_21_1_out_of_court_information_status([], Result, _, _), Answers),
    Answers == [indeterminate([out_of_court_settlement_information_easily_accessible_clear_and_user_friendly])].
test(the_empty_profile_names_the_person_for_engagement) :-
    findall(Result, art_21_2_out_of_court_engagement_status([], Result, _, _), Answers),
    Answers == [indeterminate([person_concerned_is_recipient_or_notice_submitter])].
test(the_empty_profile_names_the_person_for_fees) :-
    findall(Result, art_21_5_out_of_court_fees_status([], Result, _, _), Answers),
    Answers == [indeterminate([person_concerned_is_recipient_or_notice_submitter])].
test(both_absent_outside_facts_refer_on_the_certification_first) :-
    subject_profile(both_outside_facts_absent, Profile),
    findall(Result, art_21_5_out_of_court_fees_status(Profile, Result, _, _), Answers),
    Answers == [needs_legal_review(cross_reference_unresolved(cite(eu_reg_2022_2065_art_21_1), cite(dsc_out_of_court_body_certification)), [resolution(cite(dsc_out_of_court_body_certification), not_attempted), inputs_relied_on([selected_out_of_court_body_certified - absent])])].
test(a_bad_faith_finding_left_unstated_is_named) :-
    subject_profile(provider_wins_bad_faith_unstated, Profile),
    findall(Result, art_21_5_out_of_court_fees_status(Profile, Result, _, _), Answers),
    Answers == [indeterminate([out_of_court_body_found_recipient_manifestly_acted_in_bad_faith])].

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_baseline_verdict_carries_every_question_citation, the_checklist_rows_each_carry_cited_provenance, the_baseline_section_answer_is_read_out_once, the_baseline_access_answer_is_read_out_once, the_baseline_handling_answer_is_read_out_once, the_baseline_decision_answer_is_read_out_once, the_baseline_information_answer_is_read_out_once, the_baseline_engagement_answer_is_read_out_once, the_baseline_fees_answer_is_read_out_once, the_empty_profile_names_the_first_enterprise_key, the_empty_profile_names_the_person_for_access, the_empty_profile_names_the_submission_for_handling, the_empty_profile_names_the_submission_for_the_decision, the_empty_profile_names_the_information_judgement, the_empty_profile_names_the_person_for_engagement, the_empty_profile_names_the_person_for_fees, both_absent_outside_facts_refer_on_the_certification_first, a_bad_faith_finding_left_unstated_is_named]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
