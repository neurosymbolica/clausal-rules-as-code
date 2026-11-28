% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_review_report_format_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_rts_review_report_format_queries, [dora_rts_review_report_format_profile_keys/1, dora_rts_review_report_format_what_if/4, complete/0, unsure/0, required/1, open_textured/2]).
:- use_module(m__eu_dora_rts_review_report_format_dora_rts_review_report_format, [ict_risk_framework_review_report_duties_complete/3, decide_dora_rts_review_report_format/2, dora_rts_review_report_format_checklist/2]).
:- use_module(m__eu_dora_rts_review_report_format_fixtures, [dora_rts_review_report_format_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    dora_rts_review_report_format_profile_keys(ProfileKeys),
    ProfileKeys == [financial_entity_is_article_16_1_entity, authority_requested_framework_review_report, financial_entity_is_microenterprise, review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions, review_initiated_following_ict_related_incidents, identified_weaknesses_not_subject_to_corrective_measures, past_corrective_measures_proved_ineffective_or_created_unexpected_challenges, review_report_in_searchable_electronic_format, review_report_identifies_entity_and_group_structure, review_report_describes_context, review_report_summarises_changes_since_previous_report, review_report_gives_executive_summary, review_report_states_approval_date, review_report_describes_reason_for_review, review_report_references_initiating_instructions_or_conclusions, review_report_lists_incidents_with_root_cause_analysis, review_report_states_review_period_dates, review_report_indicates_responsible_function, review_report_describes_major_changes_and_improvements, review_report_analyses_impact_of_changes, review_report_summarises_findings_and_severity, review_report_summarises_remediation_measures, review_report_gives_measure_dates_and_progress, review_report_gives_measure_tools_and_functions, review_report_describes_resource_impact, review_report_informs_on_authority_information_process, review_report_explains_residual_risk_acceptance, review_report_informs_on_planned_developments, review_report_states_conclusions, review_report_lists_past_reviews, review_report_states_corrective_measure_implementation, review_report_describes_corrective_measure_improvements, review_report_uses_internal_audit_results, review_report_uses_compliance_assessments, review_report_uses_resilience_testing_results, review_report_uses_external_sources].
test(compliance_check_complete_report) :-
    dora_rts_review_report_format_profile_for(complete_report_all_triggers, Profile),
    findall(Result, ict_risk_framework_review_report_duties_complete(Profile, Result, _), Results),
    Results == [complete].
test(compliance_check_incomplete_report) :-
    dora_rts_review_report_format_profile_for(incomplete_report_conclusions_missing, Profile),
    ict_risk_framework_review_report_duties_complete(Profile, incomplete, _).
test(eligibility_verdict_with_its_citations) :-
    dora_rts_review_report_format_profile_for(complete_report_all_triggers, Profile),
    findall(Verdict, decide_dora_rts_review_report_format(Profile, Verdict), [dora_rts_review_report_format_verdict(complete, Citations)]),
    clausal_msort(Citations, Sorted),
    Sorted == [cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)].
test(justification_one_cited_item_per_duty) :-
    dora_rts_review_report_format_profile_for(complete_report_all_triggers, Profile),
    dora_rts_review_report_format_checklist(Profile, Items),
    length(Items, 29),
    member(item(report_in_searchable_electronic_format, met, [cite(eu_reg_2024_1774_art_27_1)]), Items).
test(justification_marks_the_missing_item_unmet) :-
    dora_rts_review_report_format_profile_for(incomplete_report_conclusions_missing, Profile),
    dora_rts_review_report_format_checklist(Profile, Items),
    member(item(report_states_conclusions, unmet(review_report_states_conclusions), [cite(eu_reg_2024_1774_art_27_2_j)]), Items).
test(justification_marks_a_failing_condition_inapplicable) :-
    dora_rts_review_report_format_profile_for(microenterprise_without_internal_audit, Profile),
    dora_rts_review_report_format_checklist(Profile, Items),
    member(item(report_uses_internal_audit_results, inapplicable, _), Items).
test(justification_before_article_27_is_one_applicability_row) :-
    dora_rts_review_report_format_profile_for(simplified_framework_entity_report, Profile),
    dora_rts_review_report_format_checklist(Profile, Items),
    Items == [item(article_27_applicability, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)])].
test(what_if_supplying_the_missing_item_completes_the_report) :-
    dora_rts_review_report_format_profile_for(incomplete_report_conclusions_missing, Profile),
    findall(Status, dora_rts_review_report_format_what_if(Profile, review_report_states_conclusions, true, Status), Statuses),
    Statuses == [complete].
test(what_if_a_microenterprise_drops_the_internal_audit_duty) :-
    dora_rts_review_report_format_profile_for(non_microenterprise_without_internal_audit, Profile),
    dora_rts_review_report_format_what_if(Profile, financial_entity_is_microenterprise, true, complete).
test(what_if_an_article_16_entity_is_simplified) :-
    dora_rts_review_report_format_profile_for(complete_report_all_triggers, Profile),
    dora_rts_review_report_format_what_if(Profile, financial_entity_is_article_16_1_entity, true, simplified_framework_entity).
test(what_if_an_unsure_judgement_is_referred) :-
    dora_rts_review_report_format_profile_for(complete_report_all_triggers, Profile),
    dora_rts_review_report_format_what_if(Profile, review_report_describes_context, unsure, Status),
    Status = needs_legal_review(open_textured(review_report_describes_context, cite(eu_reg_2024_1774_art_27_2_a_ii)), _).
test(what_if_a_badly_typed_value_is_an_input_problem) :-
    dora_rts_review_report_format_profile_for(complete_report_all_triggers, Profile),
    dora_rts_review_report_format_what_if(Profile, financial_entity_is_microenterprise, unsure, Status),
    Status == input_problems([wrong_type(financial_entity_is_microenterprise)]).
test(the_exported_atoms_and_constructors_hold) :-
    complete,
    unsure,
    required([report_in_searchable_electronic_format]),
    open_textured(review_report_describes_context, cite(eu_reg_2024_1774_art_27_2_a_ii)).

test(what_if_does_not_change_a_complete_report_with_true, fail) :-
    dora_rts_review_report_format_profile_for(complete_report_all_triggers, Profile),
    dora_rts_review_report_format_what_if(Profile, review_report_states_conclusions, true, incomplete).

cp_test_names([profile_keys_are_the_contract_keys, compliance_check_complete_report, compliance_check_incomplete_report, eligibility_verdict_with_its_citations, justification_one_cited_item_per_duty, justification_marks_the_missing_item_unmet, justification_marks_a_failing_condition_inapplicable, justification_before_article_27_is_one_applicability_row, what_if_supplying_the_missing_item_completes_the_report, what_if_a_microenterprise_drops_the_internal_audit_duty, what_if_an_article_16_entity_is_simplified, what_if_an_unsure_judgement_is_referred, what_if_a_badly_typed_value_is_an_input_problem, the_exported_atoms_and_constructors_hold]).
cp_test_fail_names([what_if_does_not_change_a_complete_report_with_true]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
