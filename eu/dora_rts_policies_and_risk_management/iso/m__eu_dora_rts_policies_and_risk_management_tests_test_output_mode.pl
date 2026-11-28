% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_policies_and_risk_management_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2, clausal_msort/2]).
:- use_module(m__eu_dora_rts_policies_and_risk_management_dora_rts_policies_and_risk_management, [decide_dora_rts_policies_and_risk_management/2, dora_rts_policies_and_risk_management_status/2, dora_rts_policies_and_risk_management_checklist/2, rts_policies_and_risk_management_duties_required/3, rts_policies_and_risk_management_duties_complete/3, rts_policies_and_risk_management_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_policies_and_risk_management_fixtures, [dora_rts_policies_and_risk_management_profile_for/2]).

test(the_baseline_profile_yields_exactly_one_status) :-
    dora_rts_policies_and_risk_management_profile_for(all_performed, Profile),
    findall(Status, dora_rts_policies_and_risk_management_status(Profile, Status), Statuses),
    Statuses == [complete].
test(the_verdict_carries_the_fixed_citations) :-
    dora_rts_policies_and_risk_management_profile_for(all_performed, Profile),
    decide_dora_rts_policies_and_risk_management(Profile, dora_rts_policies_and_risk_management_verdict(complete, Citations)),
    clausal_msort(Citations, [cite(eu_reg_2024_1774_art_1), cite(eu_reg_2024_1774_art_2_1), cite(eu_reg_2024_1774_art_2_2), cite(eu_reg_2024_1774_art_3)]).
test(required_reads_out_all_duties_in_duty_order) :-
    dora_rts_policies_and_risk_management_profile_for(all_performed, Profile),
    findall(Result, rts_policies_and_risk_management_duties_required(Profile, Result, _Citations), Results),
    Results == [required([risk_profile_and_complexity_consideration, embedding_of_security_policies, network_security, intrusion_and_data_misuse_safeguards, data_availability_authenticity_integrity_and_confidentiality, accurate_and_prompt_data_transmission, alignment_to_information_security_objectives, indication_of_approval_date, implementation_and_exception_indicators, staff_security_responsibilities, consequences_of_non_compliance, documentation_list, segregation_of_duties, leading_practices_and_standards, roles_for_security_policies, review_of_security_policies, material_changes, ict_risk_management_policies_and_procedures, risk_tolerance_approval, risk_assessment_procedure_and_methodology, risk_treatment_procedure, residual_risk_provisions, risk_monitoring_provisions, strategy_change_process, monitoring_of_treatment_effectiveness, assessment_of_risk_tolerance_attainment, assessment_of_corrective_actions])].
test(required_reads_only_the_gate) :-
    dora_rts_policies_and_risk_management_profile_for(one_failing_network_security, FailingProfile),
    dora_rts_policies_and_risk_management_profile_for(all_performed, PerformedProfile),
    rts_policies_and_risk_management_duties_required(FailingProfile, FailingResult, FailingCitations),
    rts_policies_and_risk_management_duties_required(PerformedProfile, PerformedResult, PerformedCitations),
    FailingResult == PerformedResult,
    FailingCitations == PerformedCitations.
test(a_false_duty_reads_out_incomplete_before_an_absent_key) :-
    dora_rts_policies_and_risk_management_profile_for(failing_and_absent, Profile),
    findall(Result, rts_policies_and_risk_management_duties_complete(Profile, Result, _Citations), Results),
    Results == [incomplete].
test(outstanding_reads_out_the_absent_key_despite_a_failure) :-
    dora_rts_policies_and_risk_management_profile_for(failing_and_absent, Profile),
    findall(Result - Citations, rts_policies_and_risk_management_duties_outstanding(Profile, Result, Citations), Answers),
    Answers == [indeterminate([size_risk_profile_and_complexity_taken_into_account]) - []].
test(the_absent_key_reads_out_before_the_unsure_one) :-
    dora_rts_policies_and_risk_management_profile_for(absent_before_unsure, Profile),
    findall(Result, rts_policies_and_risk_management_duties_complete(Profile, Result, _Citations), Results),
    Results == [indeterminate([risk_treatment_procedure_ensures_assessment_of_corrective_actions])].
test(the_referral_reads_out_every_present_pair_in_key_order) :-
    dora_rts_policies_and_risk_management_profile_for(unsure_review, Profile),
    rts_policies_and_risk_management_duties_outstanding(Profile, needs_legal_review(open_textured(ReferredKey, Citation), [inputs_relied_on(Pairs)]), []),
    ReferredKey == security_policies_reviewed_in_accordance_with_article_6_5,
    Citation == cite(eu_reg_2024_1774_art_2_2_j),
    length(Pairs, 28),
    Pairs = [financial_entity_is_article_16_1_entity - false, size_risk_profile_and_complexity_taken_into_account - true|_],
    member(security_policies_reviewed_in_accordance_with_article_6_5 - unsure, Pairs),
    last(Pairs, risk_treatment_procedure_ensures_assessment_of_corrective_actions - true).
test(outstanding_reads_out_its_own_point_citations) :-
    dora_rts_policies_and_risk_management_profile_for(second_paragraph_failing, Profile),
    findall(Result - Citations, rts_policies_and_risk_management_duties_outstanding(Profile, Result, Citations), Answers),
    Answers == [outstanding([assessment_of_corrective_actions]) - [cite(eu_reg_2024_1774_art_3_c_run2)]].
test(the_gate_reads_out_over_a_failing_duty) :-
    dora_rts_policies_and_risk_management_profile_for(gate_true_with_failing_duty, Profile),
    findall(Result - Citations, rts_policies_and_risk_management_duties_complete(Profile, Result, Citations), Answers),
    Answers == [simplified_framework_entity - [cite(eu_reg_2022_2554_art_16_1)]].
test(the_checklist_reads_out_one_cited_item_per_duty) :-
    dora_rts_policies_and_risk_management_profile_for(one_failing_network_security, Profile),
    dora_rts_policies_and_risk_management_checklist(Profile, Items),
    length(Items, 28),
    member(item(network_security, unmet(not_performed), cite(eu_reg_2024_1774_art_2_1_a)), Items).

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_the_fixed_citations, required_reads_out_all_duties_in_duty_order, required_reads_only_the_gate, a_false_duty_reads_out_incomplete_before_an_absent_key, outstanding_reads_out_the_absent_key_despite_a_failure, the_absent_key_reads_out_before_the_unsure_one, the_referral_reads_out_every_present_pair_in_key_order, outstanding_reads_out_its_own_point_citations, the_gate_reads_out_over_a_failing_duty, the_checklist_reads_out_one_cited_item_per_duty]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
