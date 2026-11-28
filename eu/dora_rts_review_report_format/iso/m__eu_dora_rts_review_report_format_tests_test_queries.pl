% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_review_report_format_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_review_report_format_queries, [dora_rts_review_report_format_profile_keys/1, dora_rts_review_report_format_what_if/4, dora_rts_review_report_format_compliance_check/3, dora_rts_review_report_format_assessment/2, complete/0, incomplete/0, none_outstanding/0, simplified_framework_entity/0, framework_review_report_not_requested/0, unsure/0, financial_entity_is_article_16_1_entity/0, review_report_uses_external_sources/0, report_in_searchable_electronic_format/0, report_uses_external_sources/0]).
:- use_module(m__eu_dora_rts_review_report_format_fixtures, [dora_rts_review_report_format_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    dora_rts_review_report_format_profile_keys(ProfileKeys),
    ProfileKeys == [financial_entity_is_article_16_1_entity, authority_requested_framework_review_report, financial_entity_is_microenterprise, review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions, review_initiated_following_ict_related_incidents, identified_weaknesses_not_subject_to_corrective_measures, past_corrective_measures_proved_ineffective_or_created_unexpected_challenges, review_report_in_searchable_electronic_format, review_report_identifies_entity_and_group_structure, review_report_describes_context, review_report_summarises_changes_since_previous_report, review_report_gives_executive_summary, review_report_states_approval_date, review_report_describes_reason_for_review, review_report_references_initiating_instructions_or_conclusions, review_report_lists_incidents_with_root_cause_analysis, review_report_states_review_period_dates, review_report_indicates_responsible_function, review_report_describes_major_changes_and_improvements, review_report_analyses_impact_of_changes, review_report_summarises_findings_and_severity, review_report_summarises_remediation_measures, review_report_gives_measure_dates_and_progress, review_report_gives_measure_tools_and_functions, review_report_describes_resource_impact, review_report_informs_on_authority_information_process, review_report_explains_residual_risk_acceptance, review_report_informs_on_planned_developments, review_report_states_conclusions, review_report_lists_past_reviews, review_report_states_corrective_measure_implementation, review_report_describes_corrective_measure_improvements, review_report_uses_internal_audit_results, review_report_uses_compliance_assessments, review_report_uses_resilience_testing_results, review_report_uses_external_sources].
test(what_if_a_missing_item_makes_the_report_incomplete) :-
    dora_rts_review_report_format_profile_for(complete_report_non_microenterprise, Profile),
    dora_rts_review_report_format_what_if(Profile, review_report_states_approval_date, false, incomplete).
test(what_if_the_item_is_restored_the_report_is_complete) :-
    dora_rts_review_report_format_profile_for(approval_date_missing, Profile),
    dora_rts_review_report_format_what_if(Profile, review_report_states_approval_date, true, complete).
test(what_if_the_gate_is_true) :-
    dora_rts_review_report_format_profile_for(complete_report_non_microenterprise, Profile),
    dora_rts_review_report_format_what_if(Profile, financial_entity_is_article_16_1_entity, true, simplified_framework_entity).
test(what_if_an_absent_request_is_added_as_false) :-
    dora_rts_review_report_format_profile_for(request_not_stated, Profile),
    dora_rts_review_report_format_what_if(Profile, authority_requested_framework_review_report, false, framework_review_report_not_requested).
test(what_if_has_one_answer) :-
    dora_rts_review_report_format_profile_for(complete_report_non_microenterprise, Profile),
    findall(Status, dora_rts_review_report_format_what_if(Profile, review_report_states_conclusions, unsure, Status), [_]).
test(submitting_a_complete_report_is_permitted) :-
    dora_rts_review_report_format_profile_for(complete_report_non_microenterprise, Profile),
    dora_rts_review_report_format_compliance_check(Profile, submit_review_report, permitted).
test(submitting_an_incomplete_report_is_not_permitted) :-
    dora_rts_review_report_format_profile_for(approval_date_missing, Profile),
    dora_rts_review_report_format_compliance_check(Profile, submit_review_report, not_permitted).
test(article_27_does_not_apply_to_an_article_16_1_entity) :-
    dora_rts_review_report_format_profile_for(article_16_1_entity, Profile),
    dora_rts_review_report_format_compliance_check(Profile, submit_review_report, not_applicable).
test(another_action_is_not_regulated) :-
    dora_rts_review_report_format_profile_for(complete_report_non_microenterprise, Profile),
    dora_rts_review_report_format_compliance_check(Profile, publish_press_release, not_applicable).
test(an_unstated_item_is_missing_information) :-
    dora_rts_review_report_format_profile_for(gate_and_request_only, Profile),
    dora_rts_review_report_format_compliance_check(Profile, submit_review_report, missing_information).
test(an_unsure_item_is_referred_to_a_lawyer) :-
    dora_rts_review_report_format_profile_for(entity_identification_unsure, Profile),
    dora_rts_review_report_format_compliance_check(Profile, submit_review_report, referred_to_lawyer).
test(a_malformed_profile_is_refused) :-
    dora_rts_review_report_format_profile_for(not_an_attribute_list, Profile),
    dora_rts_review_report_format_compliance_check(Profile, submit_review_report, malformed_profile).
test(the_compliance_check_has_one_answer) :-
    dora_rts_review_report_format_profile_for(complete_report_non_microenterprise, Profile),
    findall(Answer, dora_rts_review_report_format_compliance_check(Profile, submit_review_report, Answer), [_]).
test(the_assessment_is_not_applicable_for_an_article_16_1_entity) :-
    dora_rts_review_report_format_profile_for(article_16_1_entity, Profile),
    dora_rts_review_report_format_assessment(Profile, assessment(review_report, not_applicable, _)).
test(the_assessment_of_a_full_report_is_an_assessment) :-
    dora_rts_review_report_format_profile_for(complete_report_non_microenterprise, Profile),
    dora_rts_review_report_format_assessment(Profile, Assessment),
    Assessment = assessment(review_report, _, _).
test(the_result_atoms_are_defined) :-
    complete,
    incomplete,
    none_outstanding,
    simplified_framework_entity,
    framework_review_report_not_requested,
    unsure.
test(the_key_and_duty_atoms_are_defined) :-
    financial_entity_is_article_16_1_entity,
    review_report_uses_external_sources,
    report_in_searchable_electronic_format,
    report_uses_external_sources.
test(the_result_constructors_build_as_terms) :-
    Result = needs_legal_review(open_textured(review_report_states_conclusions, cite(eu_reg_2024_1774_art_27_2_j)), [inputs_relied_on([])]),
    Result = needs_legal_review(open_textured(Key, _), [inputs_relied_on(Pairs)]),
    Key == review_report_states_conclusions,
    Pairs == [],
    Problems = input_problems([duplicate_key(financial_entity_is_microenterprise), wrong_type(profile), unknown_key(foo)]),
    Problems = input_problems([_, _, _]).

test(what_if_does_not_leave_the_report_complete, fail) :-
    dora_rts_review_report_format_profile_for(complete_report_non_microenterprise, Profile),
    dora_rts_review_report_format_what_if(Profile, review_report_states_approval_date, false, complete).
test(submitting_an_incomplete_report_is_not_permitted_only, fail) :-
    dora_rts_review_report_format_profile_for(approval_date_missing, Profile),
    dora_rts_review_report_format_compliance_check(Profile, submit_review_report, permitted).

cp_test_names([profile_keys_are_the_contract_keys, what_if_a_missing_item_makes_the_report_incomplete, what_if_the_item_is_restored_the_report_is_complete, what_if_the_gate_is_true, what_if_an_absent_request_is_added_as_false, what_if_has_one_answer, submitting_a_complete_report_is_permitted, submitting_an_incomplete_report_is_not_permitted, article_27_does_not_apply_to_an_article_16_1_entity, another_action_is_not_regulated, an_unstated_item_is_missing_information, an_unsure_item_is_referred_to_a_lawyer, a_malformed_profile_is_refused, the_compliance_check_has_one_answer, the_assessment_is_not_applicable_for_an_article_16_1_entity, the_assessment_of_a_full_report_is_an_assessment, the_result_atoms_are_defined, the_key_and_duty_atoms_are_defined, the_result_constructors_build_as_terms]).
cp_test_fail_names([what_if_does_not_leave_the_report_complete, submitting_an_incomplete_report_is_not_permitted_only]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
