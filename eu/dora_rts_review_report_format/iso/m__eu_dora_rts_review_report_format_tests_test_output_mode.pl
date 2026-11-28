% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_review_report_format_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_review_report_format_dora_rts_review_report_format, [decide_dora_rts_review_report_format/2, dora_rts_review_report_format_status/2, ict_risk_framework_review_report_duties_required/3, ict_risk_framework_review_report_duties_complete/3, ict_risk_framework_review_report_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_review_report_format_fixtures, [dora_rts_review_report_format_profile_for/2]).

base_required_duties([report_in_searchable_electronic_format, report_identifies_entity_and_group_structure, report_describes_context, report_summarises_changes_since_previous_report, report_gives_executive_summary, report_states_approval_date, report_describes_reason_for_review, report_states_review_period_dates, report_indicates_responsible_function, report_describes_major_changes_and_improvements, report_analyses_impact_of_changes, report_summarises_findings_and_severity, report_summarises_remediation_measures, report_gives_measure_dates_and_progress, report_gives_measure_tools_and_functions, report_describes_resource_impact, report_informs_on_authority_information_process, report_informs_on_planned_developments, report_states_conclusions, report_lists_past_reviews, report_states_corrective_measure_implementation, report_uses_internal_audit_results, report_uses_compliance_assessments, report_uses_resilience_testing_results, report_uses_external_sources]).

base_required_citations([cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2_a_i), cite(eu_reg_2024_1774_art_27_2_a_ii), cite(eu_reg_2024_1774_art_27_2_a_iii), cite(eu_reg_2024_1774_art_27_2_a_iv), cite(eu_reg_2024_1774_art_27_2_b), cite(eu_reg_2024_1774_art_27_2_c), cite(eu_reg_2024_1774_art_27_2_d), cite(eu_reg_2024_1774_art_27_2_e), cite(eu_reg_2024_1774_art_27_2_f), cite(eu_reg_2024_1774_art_27_2), cite(eu_reg_2024_1774_art_27_2_g), cite(eu_reg_2024_1774_art_27_2_h_i), cite(eu_reg_2024_1774_art_27_2_h_ii), cite(eu_reg_2024_1774_art_27_2_h_iii), cite(eu_reg_2024_1774_art_27_2_h_iv), cite(eu_reg_2024_1774_art_27_2_h_v), cite(eu_reg_2024_1774_art_27_2_i), cite(eu_reg_2024_1774_art_27_2_j), cite(eu_reg_2024_1774_art_27_2_k_i), cite(eu_reg_2024_1774_art_27_2_k_ii), cite(eu_reg_2024_1774_art_27_2_l_i), cite(eu_reg_2024_1774_art_27_2_l_ii), cite(eu_reg_2024_1774_art_27_2_l_iii), cite(eu_reg_2024_1774_art_27_2_l_iv)]).

microenterprise_all_triggers_duties([report_in_searchable_electronic_format, report_identifies_entity_and_group_structure, report_describes_context, report_summarises_changes_since_previous_report, report_gives_executive_summary, report_states_approval_date, report_describes_reason_for_review, report_references_initiating_instructions_or_conclusions, report_lists_incidents_with_root_cause_analysis, report_states_review_period_dates, report_indicates_responsible_function, report_describes_major_changes_and_improvements, report_analyses_impact_of_changes, report_summarises_findings_and_severity, report_summarises_remediation_measures, report_gives_measure_dates_and_progress, report_gives_measure_tools_and_functions, report_describes_resource_impact, report_informs_on_authority_information_process, report_explains_residual_risk_acceptance, report_informs_on_planned_developments, report_states_conclusions, report_lists_past_reviews, report_states_corrective_measure_implementation, report_describes_corrective_measure_improvements, report_uses_compliance_assessments, report_uses_resilience_testing_results, report_uses_external_sources]).

test(the_baseline_profile_yields_exactly_one_status) :-
    dora_rts_review_report_format_profile_for(complete_report_non_microenterprise, Profile),
    findall(Status, dora_rts_review_report_format_status(Profile, Status), Statuses),
    Statuses == [complete].
test(the_verdict_carries_a_citation) :-
    dora_rts_review_report_format_profile_for(complete_report_non_microenterprise, Profile),
    decide_dora_rts_review_report_format(Profile, dora_rts_review_report_format_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(the_base_duty_list_in_duty_order) :-
    dora_rts_review_report_format_profile_for(complete_report_non_microenterprise, Profile),
    findall(Result, ict_risk_framework_review_report_duties_required(Profile, Result, _), [required(Duties)]),
    base_required_duties(Expected),
    Duties == Expected.
test(the_base_duty_list_cites_each_duty_key_once) :-
    dora_rts_review_report_format_profile_for(complete_report_non_microenterprise, Profile),
    ict_risk_framework_review_report_duties_required(Profile, required(_), Citations),
    sort(Citations, Got),
    length(Citations, Count),
    length(Got, Count),
    base_required_citations(Expected),
    sort(Expected, Want),
    Got == Want.
test(every_trigger_true_for_a_microenterprise) :-
    dora_rts_review_report_format_profile_for(microenterprise_all_triggers, Profile),
    ict_risk_framework_review_report_duties_required(Profile, required(Duties), Citations),
    microenterprise_all_triggers_duties(Expected),
    Duties == Expected,
    member(cite(eu_reg_2024_1774_art_27_2_h_vi), Citations),
    member(cite(eu_reg_2024_1774_art_27_2_k_iii), Citations).
test(a_microenterprise_with_every_item_has_none_outstanding) :-
    dora_rts_review_report_format_profile_for(microenterprise_all_triggers, Profile),
    findall(Result - Citations, ict_risk_framework_review_report_duties_outstanding(Profile, Result, Citations), [none_outstanding - Cited]),
    sort(Cited, [cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)]).
test(the_supervisory_references_are_outstanding) :-
    dora_rts_review_report_format_profile_for(supervisory_references_missing, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, Result, Citations),
    Result == outstanding([report_references_initiating_instructions_or_conclusions]),
    sort(Citations, [cite(eu_reg_2024_1774_art_27_2), cite(eu_reg_2024_1774_art_27_2_c)]).
test(the_residual_risk_explanation_is_outstanding) :-
    dora_rts_review_report_format_profile_for(residual_risk_explanation_missing, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, Result, Citations),
    Result == outstanding([report_explains_residual_risk_acceptance]),
    Citations == [cite(eu_reg_2024_1774_art_27_2_h_vi)].
test(the_referral_carries_every_present_pair) :-
    dora_rts_review_report_format_profile_for(entity_identification_unsure, Profile),
    ict_risk_framework_review_report_duties_complete(Profile, Result, Citations),
    Citations == [],
    Result = needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]),
    Key == review_report_identifies_entity_and_group_structure,
    Citation == cite(eu_reg_2024_1774_art_27_2_a_i),
    length(Pairs, 36),
    Pairs = [financial_entity_is_article_16_1_entity - false|_],
    member(review_report_identifies_entity_and_group_structure - unsure, Pairs).
test(the_outstanding_query_refers_the_same_judgement) :-
    dora_rts_review_report_format_profile_for(entity_identification_unsure, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, needs_legal_review(open_textured(Key, _), _), []),
    Key == review_report_identifies_entity_and_group_structure.
test(gate_and_request_only_asks_each_query_its_own_question) :-
    dora_rts_review_report_format_profile_for(gate_and_request_only, Profile),
    ict_risk_framework_review_report_duties_required(Profile, RequiredResult, []),
    RequiredResult == indeterminate([financial_entity_is_microenterprise]),
    ict_risk_framework_review_report_duties_complete(Profile, CompleteResult, []),
    CompleteResult == indeterminate([review_report_in_searchable_electronic_format]),
    ict_risk_framework_review_report_duties_outstanding(Profile, OutstandingResult, []),
    OutstandingResult == indeterminate([financial_entity_is_microenterprise]).
test(a_false_format_ends_completeness_but_not_the_list) :-
    dora_rts_review_report_format_profile_for(format_false_rest_absent, Profile),
    ict_risk_framework_review_report_duties_complete(Profile, CompleteResult, _),
    CompleteResult == incomplete,
    ict_risk_framework_review_report_duties_outstanding(Profile, OutstandingResult, []),
    OutstandingResult == indeterminate([financial_entity_is_microenterprise]).
test(an_unstated_internal_audit_item_is_asked) :-
    dora_rts_review_report_format_profile_for(non_microenterprise_internal_audit_not_stated, Profile),
    ict_risk_framework_review_report_duties_complete(Profile, CompleteResult, []),
    CompleteResult == indeterminate([review_report_uses_internal_audit_results]),
    ict_risk_framework_review_report_duties_outstanding(Profile, OutstandingResult, []),
    OutstandingResult == indeterminate([review_report_uses_internal_audit_results]).

test(a_microenterprise_list_does_not_cite_internal_audit, fail) :-
    dora_rts_review_report_format_profile_for(microenterprise_all_triggers, Profile),
    ict_risk_framework_review_report_duties_required(Profile, required(_), Citations),
    member(cite(eu_reg_2024_1774_art_27_2_l_i), Citations).

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, the_base_duty_list_in_duty_order, the_base_duty_list_cites_each_duty_key_once, every_trigger_true_for_a_microenterprise, a_microenterprise_with_every_item_has_none_outstanding, the_supervisory_references_are_outstanding, the_residual_risk_explanation_is_outstanding, the_referral_carries_every_present_pair, the_outstanding_query_refers_the_same_judgement, gate_and_request_only_asks_each_query_its_own_question, a_false_format_ends_completeness_but_not_the_list, an_unstated_internal_audit_item_is_asked]).
cp_test_fail_names([a_microenterprise_list_does_not_cite_internal_audit]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
