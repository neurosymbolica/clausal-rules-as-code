% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_review_report_format_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_rts_review_report_format_dora_rts_review_report_format, [ict_risk_framework_review_report_duties_required/3, ict_risk_framework_review_report_duties_complete/3, ict_risk_framework_review_report_duties_outstanding/3, decide_dora_rts_review_report_format/2, dora_rts_review_report_format_status/2]).
:- use_module(m__eu_dora_rts_review_report_format_fixtures, [dora_rts_review_report_format_subject/1, dora_rts_review_report_format_profile_for/2]).

expected_status(complete_report_all_triggers, complete).
expected_status(incomplete_report_conclusions_missing, incomplete).
expected_status(simplified_framework_entity_report, simplified_framework_entity).
expected_status(report_not_requested, framework_review_report_not_requested).
expected_status(gate_unanswered, indeterminate([financial_entity_is_article_16_1_entity])).
expected_status(request_unanswered, indeterminate([authority_requested_framework_review_report])).
expected_status(microenterprise_without_internal_audit, complete).
expected_status(non_microenterprise_without_internal_audit, incomplete).
expected_status(no_uncorrected_weaknesses_without_explanation, complete).
expected_status(uncorrected_weaknesses_without_explanation, incomplete).
expected_status(context_judgement_unsure, needs_legal_review(open_textured(review_report_describes_context, cite(eu_reg_2024_1774_art_27_2_a_ii)), [inputs_relied_on(_Pairs)])).
expected_status(gate_given_unsure, input_problems([wrong_type(financial_entity_is_article_16_1_entity)])).
expected_status(trigger_decides_alone, indeterminate([identified_weaknesses_not_subject_to_corrective_measures])).
expected_status(trigger_behind_present_key, indeterminate([review_report_in_searchable_electronic_format])).

subject_reads_out_its_status(Subject) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    findall(Status, dora_rts_review_report_format_status(Profile, Status), [Status]),
    expected_status(Subject, Expected),
    Status = Expected.

full_duty_order([report_in_searchable_electronic_format, report_identifies_entity_and_group_structure, report_describes_context, report_summarises_changes_since_previous_report, report_gives_executive_summary, report_states_approval_date, report_describes_reason_for_review, report_references_initiating_instructions_or_conclusions, report_lists_incidents_with_root_cause_analysis, report_states_review_period_dates, report_indicates_responsible_function, report_describes_major_changes_and_improvements, report_analyses_impact_of_changes, report_summarises_findings_and_severity, report_summarises_remediation_measures, report_gives_measure_dates_and_progress, report_gives_measure_tools_and_functions, report_describes_resource_impact, report_informs_on_authority_information_process, report_explains_residual_risk_acceptance, report_informs_on_planned_developments, report_states_conclusions, report_lists_past_reviews, report_states_corrective_measure_implementation, report_describes_corrective_measure_improvements, report_uses_internal_audit_results, report_uses_compliance_assessments, report_uses_resilience_testing_results, report_uses_external_sources]).

test(the_baseline_profile_yields_exactly_one_status) :-
    dora_rts_review_report_format_profile_for(complete_report_all_triggers, Profile),
    findall(Status, dora_rts_review_report_format_status(Profile, Status), Statuses),
    Statuses == [complete].
test(every_subject_reads_out_the_status_the_order_fixes) :-
    findall(Subject, dora_rts_review_report_format_subject(Subject), Subjects),
    maplist(subject_reads_out_its_status, Subjects).
test(the_verdict_carries_a_citation) :-
    dora_rts_review_report_format_profile_for(complete_report_all_triggers, Profile),
    decide_dora_rts_review_report_format(Profile, dora_rts_review_report_format_verdict(complete, [_FirstCitation|_OtherCitations])).
test(a_status_compound_carries_no_citation) :-
    dora_rts_review_report_format_profile_for(gate_unanswered, Profile),
    decide_dora_rts_review_report_format(Profile, dora_rts_review_report_format_verdict(_Status, Citations)),
    Citations == [].
test(the_baseline_requires_all_twenty_nine_duties_in_duty_order) :-
    dora_rts_review_report_format_profile_for(complete_report_all_triggers, Profile),
    findall(Result, ict_risk_framework_review_report_duties_required(Profile, Result, _), [required(Duties)]),
    full_duty_order(Order),
    Duties == Order.
test(the_baseline_required_citations_are_the_twenty_seven_keys) :-
    dora_rts_review_report_format_profile_for(complete_report_all_triggers, Profile),
    ict_risk_framework_review_report_duties_required(Profile, required(_), Citations),
    sort(Citations, CitationSet),
    length(Citations, Count),
    length(CitationSet, Count),
    Count == 27,
    member(cite(eu_reg_2024_1774_art_27_2), CitationSet),
    member(cite(eu_reg_2024_1774_art_27_2_h_vi), CitationSet),
    member(cite(eu_reg_2024_1774_art_27_2_k_iii), CitationSet),
    member(cite(eu_reg_2024_1774_art_27_2_l_i), CitationSet).
test(no_condition_holding_leaves_the_twenty_four_duties) :-
    Profile = [attribute(financial_entity_is_article_16_1_entity, false), attribute(authority_requested_framework_review_report, true), attribute(financial_entity_is_microenterprise, true), attribute(review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions, false), attribute(review_initiated_following_ict_related_incidents, false), attribute(identified_weaknesses_not_subject_to_corrective_measures, false), attribute(past_corrective_measures_proved_ineffective_or_created_unexpected_challenges, false)],
    ict_risk_framework_review_report_duties_required(Profile, required(Duties), Citations),
    length(Duties, 24),
    sort(Citations, CitationSet),
    length(CitationSet, 24).
test(the_required_query_asks_the_first_absent_trigger) :-
    Profile = [attribute(financial_entity_is_article_16_1_entity, false), attribute(authority_requested_framework_review_report, true), attribute(financial_entity_is_microenterprise, false)],
    findall(Result - Citations, ict_risk_framework_review_report_duties_required(Profile, Result, Citations), Answers),
    Answers == [indeterminate([review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions]) - []].
test(the_outstanding_list_names_each_failing_duty_in_duty_order) :-
    dora_rts_review_report_format_profile_for(non_microenterprise_without_internal_audit, Profile),
    findall(Result - Citations, ict_risk_framework_review_report_duties_outstanding(Profile, Result, Citations), Answers),
    Answers == [outstanding([report_uses_internal_audit_results]) - [cite(eu_reg_2024_1774_art_27_2_l_i)]].
test(the_baseline_has_none_outstanding_with_the_fixed_citations) :-
    dora_rts_review_report_format_profile_for(complete_report_all_triggers, Profile),
    findall(Result - Citations, ict_risk_framework_review_report_duties_outstanding(Profile, Result, Citations), [none_outstanding - Cited]),
    clausal_msort(Cited, Sorted),
    Sorted == [cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)].
test(an_unsure_judgement_relies_on_every_present_pair_in_key_order) :-
    dora_rts_review_report_format_profile_for(context_judgement_unsure, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, Result, Citations),
    Citations == [],
    Result = needs_legal_review(open_textured(review_report_describes_context, cite(eu_reg_2024_1774_art_27_2_a_ii)), [inputs_relied_on(Pairs)]),
    length(Pairs, 36),
    Pairs = [financial_entity_is_article_16_1_entity - false, authority_requested_framework_review_report - true|_],
    member(review_report_describes_context - unsure, Pairs).
test(the_outstanding_query_asks_the_first_trigger_in_key_order) :-
    dora_rts_review_report_format_profile_for(trigger_decides_alone, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, Result, []),
    Result == indeterminate([financial_entity_is_microenterprise]).

cp_test_names([the_baseline_profile_yields_exactly_one_status, every_subject_reads_out_the_status_the_order_fixes, the_verdict_carries_a_citation, a_status_compound_carries_no_citation, the_baseline_requires_all_twenty_nine_duties_in_duty_order, the_baseline_required_citations_are_the_twenty_seven_keys, no_condition_holding_leaves_the_twenty_four_duties, the_required_query_asks_the_first_absent_trigger, the_outstanding_list_names_each_failing_duty_in_duty_order, the_baseline_has_none_outstanding_with_the_fixed_citations, an_unsure_judgement_relies_on_every_present_pair_in_key_order, the_outstanding_query_asks_the_first_trigger_in_key_order]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
