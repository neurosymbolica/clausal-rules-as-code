% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_simplified_testing_continuity_and_report_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [subtract/3]).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_dora_rts_simplified_testing_continuity_and_report, [decide_dora_rts_simplified_testing_continuity_and_report/2, dora_rts_simplified_testing_continuity_and_report_status/2, simplified_testing_continuity_and_report_duties_required/3, simplified_testing_continuity_and_report_duties_complete/3, simplified_testing_continuity_and_report_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_fixtures, [dora_rts_simplified_testing_continuity_and_report_profile_for/2]).

fixed_citation_set(CitationSet) :-
    sort([cite(eu_reg_2022_2554_art_16_1), cite(eu_reg_2024_1774_art_36_1), cite(eu_reg_2024_1774_art_36_2), cite(eu_reg_2024_1774_art_36_3), cite(eu_reg_2024_1774_art_37), cite(eu_reg_2024_1774_art_38_1), cite(eu_reg_2024_1774_art_38_2), cite(eu_reg_2024_1774_art_39_1), cite(eu_reg_2024_1774_art_39_2), cite(eu_reg_2024_1774_art_40_1), cite(eu_reg_2024_1774_art_40_2), cite(eu_reg_2024_1774_art_40_3), cite(eu_reg_2024_1774_art_41_1), cite(eu_reg_2024_1774_art_41_2)], CitationSet).

base_citation_set(CitationSet) :-
    sort([cite(eu_reg_2022_2554_art_16_1), cite(eu_reg_2024_1774_art_36_1), cite(eu_reg_2024_1774_art_36_2), cite(eu_reg_2024_1774_art_36_3), cite(eu_reg_2024_1774_art_37), cite(eu_reg_2024_1774_art_38_1), cite(eu_reg_2024_1774_art_38_2), cite(eu_reg_2024_1774_art_39_1), cite(eu_reg_2024_1774_art_39_2), cite(eu_reg_2024_1774_art_40_1), cite(eu_reg_2024_1774_art_40_2), cite(eu_reg_2024_1774_art_40_3)], CitationSet).

base_duty_order([ict_security_testing_plan, review_and_testing_of_security_measures, evaluation_of_security_test_results, acquisition_development_and_maintenance_procedure, requirements_specified_before_acquisition, testing_and_approval_before_use, manipulation_risk_measures, ict_project_management_procedure, ict_change_management_procedure, continuity_plans_based_on_disruption_analysis, management_body_approval_of_continuity_plans, continuity_plans_documented_and_accessible, continuity_plan_resources, recovery_levels_and_timeframes, activation_conditions_and_actions, restoration_and_recovery_measures, backup_procedures, alternative_options, communication_arrangements, updating_of_continuity_plans, testing_of_continuity_plans, continuity_testing_demonstrates_viability, continuity_test_results_and_deficiencies]).

report_duty_order([review_report_in_searchable_electronic_format, report_context_description, report_executive_summary, report_reported_area, report_major_framework_changes, report_impact_of_major_changes, report_approval_date, report_reasons_for_review, report_evidence_of_supervisory_instructions, report_incidents_and_root_cause_analysis, report_review_period, report_person_responsible, report_findings_and_self_assessment, report_remedying_measures, report_overall_conclusions]).

required_answers(Subject, Answers) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(Subject, Profile),
    findall(Result - Citations, simplified_testing_continuity_and_report_duties_required(Profile, Result, Citations), Answers).

complete_answers(Subject, Answers) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(Subject, Profile),
    findall(Result - Citations, simplified_testing_continuity_and_report_duties_complete(Profile, Result, Citations), Answers).

outstanding_answers(Subject, Answers) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(Subject, Profile),
    findall(Result - Citations, simplified_testing_continuity_and_report_duties_outstanding(Profile, Result, Citations), Answers).

test(the_baseline_profile_yields_exactly_one_status) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(all_performed_no_request, Profile),
    findall(Status, dora_rts_simplified_testing_continuity_and_report_status(Profile, Status), Statuses),
    Statuses == [complete].
test(the_verdict_carries_a_citation) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(all_performed_no_request, Profile),
    decide_dora_rts_simplified_testing_continuity_and_report(Profile, dora_rts_simplified_testing_continuity_and_report_verdict(complete, [_FirstCitation|_OtherCitations])).
test(a_false_gate_answers_alone_in_every_query) :-
    required_answers(gate_false_entity, RequiredAnswers),
    RequiredAnswers == [not_article_16_1_entity - [cite(eu_reg_2022_2554_art_16_1)]],
    complete_answers(gate_false_entity, CompleteAnswers),
    CompleteAnswers == [not_article_16_1_entity - [cite(eu_reg_2022_2554_art_16_1)]],
    outstanding_answers(gate_false_entity, OutstandingAnswers),
    OutstandingAnswers == [not_article_16_1_entity - [cite(eu_reg_2022_2554_art_16_1)]].
test(an_absent_gate_is_asked_in_every_query) :-
    required_answers(gate_absent_empty_profile, RequiredAnswers),
    RequiredAnswers == [indeterminate([financial_entity_is_article_16_1_entity]) - []],
    complete_answers(gate_absent_empty_profile, CompleteAnswers),
    CompleteAnswers == [indeterminate([financial_entity_is_article_16_1_entity]) - []],
    outstanding_answers(gate_absent_empty_profile, OutstandingAnswers),
    OutstandingAnswers == [indeterminate([financial_entity_is_article_16_1_entity]) - []].
test(complete_carries_the_fixed_citations) :-
    complete_answers(all_performed_no_request, [complete - Citations]),
    length(Citations, 14),
    sort(Citations, CitationSet),
    fixed_citation_set(CitationSet).
test(incomplete_carries_the_same_fixed_citations) :-
    complete_answers(one_base_duty_not_performed, [incomplete - Citations]),
    length(Citations, 14),
    sort(Citations, CitationSet),
    fixed_citation_set(CitationSet).
test(none_outstanding_carries_the_fixed_citations) :-
    outstanding_answers(all_performed_no_request, [none_outstanding - Citations]),
    sort(Citations, CitationSet),
    fixed_citation_set(CitationSet).
test(required_without_a_request_is_the_base_duties) :-
    required_answers(all_performed_no_request, [required(Duties) - Citations]),
    base_duty_order(BaseDuties),
    Duties == BaseDuties,
    sort(Citations, CitationSet),
    base_citation_set(CitationSet).
test(required_with_a_request_and_both_reasons_is_every_duty) :-
    required_answers(all_performed_request_both_reasons, [required(Duties) - Citations]),
    base_duty_order(BaseDuties),
    report_duty_order(ReportDuties),
    append(BaseDuties, ReportDuties, EveryDuty),
    Duties == EveryDuty,
    sort(Citations, CitationSet),
    fixed_citation_set(CitationSet).
test(required_with_a_request_and_no_reason_drops_points_c_i_and_c_ii) :-
    required_answers(report_duty_false_request_true, [required(Duties) - _]),
    base_duty_order(BaseDuties),
    report_duty_order(ReportDuties),
    subtract(ReportDuties, [report_evidence_of_supervisory_instructions, report_incidents_and_root_cause_analysis], RemainingReportDuties),
    append(BaseDuties, RemainingReportDuties, ExpectedDuties),
    Duties == ExpectedDuties.
test(required_asks_the_request_first) :-
    required_answers(request_absent_base_performed, Answers),
    Answers == [indeterminate([authority_requested_framework_review_report]) - []].
test(required_asks_a_reason_once_the_request_is_true) :-
    required_answers(reason_triggers_absent_all_performed, Answers),
    Answers == [indeterminate([framework_review_initiated_following_supervisory_instructions]) - []].
test(complete_asks_the_first_base_duty_before_the_request) :-
    complete_answers(gate_true_alone, Answers),
    Answers == [indeterminate([ict_security_testing_plan_established_and_implemented]) - []].
test(complete_names_the_request_when_a_report_duty_is_false) :-
    complete_answers(report_duty_false_request_absent, Answers),
    Answers == [indeterminate([authority_requested_framework_review_report]) - []].
test(complete_does_not_ask_a_reason_whose_duty_is_performed) :-
    complete_answers(reason_triggers_absent_all_performed, [complete - _]).
test(complete_ends_at_a_false_duty_with_others_absent) :-
    complete_answers(base_duty_false_others_absent, [incomplete - _]).
test(an_inapplicable_report_duty_is_not_outstanding) :-
    outstanding_answers(evidence_not_performed_no_supervisory_reason, [none_outstanding - _]),
    complete_answers(evidence_not_performed_no_supervisory_reason, [complete - _]).
test(outstanding_lists_failing_duties_in_duty_order) :-
    outstanding_answers(several_duties_outstanding, [outstanding(Duties) - Citations]),
    Duties == [ict_security_testing_plan, backup_procedures, continuity_test_results_and_deficiencies],
    sort(Citations, CitationSet),
    CitationSet == [cite(eu_reg_2024_1774_art_36_1), cite(eu_reg_2024_1774_art_39_2), cite(eu_reg_2024_1774_art_40_3)].
test(outstanding_one_report_duty_under_its_reason) :-
    outstanding_answers(evidence_not_performed_supervisory_reason, Answers),
    Answers == [outstanding([report_evidence_of_supervisory_instructions]) - [cite(eu_reg_2024_1774_art_41_2)]].
test(outstanding_asks_the_request_despite_a_false_duty) :-
    outstanding_answers(base_duty_false_others_absent, Answers),
    Answers == [indeterminate([authority_requested_framework_review_report]) - []].
test(the_referral_carries_every_present_pair) :-
    complete_answers(unsure_base_duty, [needs_legal_review(open_textured(ReferredKey, ReferralCitation), [inputs_relied_on(Pairs)]) - Citations]),
    ReferredKey == continuity_plans_allocate_sufficient_resources,
    ReferralCitation == cite(eu_reg_2024_1774_art_39_2),
    Citations == [],
    length(Pairs, 25),
    Pairs = [financial_entity_is_article_16_1_entity - true, authority_requested_framework_review_report - false, ict_security_testing_plan_established_and_implemented - true|_],
    member(continuity_plans_allocate_sufficient_resources - unsure, Pairs).
test(the_referral_of_a_report_duty_relies_on_all_forty_two_keys) :-
    outstanding_answers(unsure_report_duty_request_true, [needs_legal_review(open_textured(ReferredKey, ReferralCitation), [inputs_relied_on(Pairs)]) - []]),
    ReferredKey == review_report_states_review_period,
    ReferralCitation == cite(eu_reg_2024_1774_art_41_2),
    length(Pairs, 42).
test(input_problems_answer_every_query_with_no_citations) :-
    required_answers(unknown_microenterprise_key, RequiredAnswers),
    RequiredAnswers == [input_problems([unknown_key(financial_entity_is_microenterprise)]) - []],
    complete_answers(unsure_gate_wrong_type, CompleteAnswers),
    CompleteAnswers == [input_problems([wrong_type(financial_entity_is_article_16_1_entity)]) - []],
    outstanding_answers(not_attribute_list, OutstandingAnswers),
    OutstandingAnswers == [input_problems([wrong_type(profile)]) - []].

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, a_false_gate_answers_alone_in_every_query, an_absent_gate_is_asked_in_every_query, complete_carries_the_fixed_citations, incomplete_carries_the_same_fixed_citations, none_outstanding_carries_the_fixed_citations, required_without_a_request_is_the_base_duties, required_with_a_request_and_both_reasons_is_every_duty, required_with_a_request_and_no_reason_drops_points_c_i_and_c_ii, required_asks_the_request_first, required_asks_a_reason_once_the_request_is_true, complete_asks_the_first_base_duty_before_the_request, complete_names_the_request_when_a_report_duty_is_false, complete_does_not_ask_a_reason_whose_duty_is_performed, complete_ends_at_a_false_duty_with_others_absent, an_inapplicable_report_duty_is_not_outstanding, outstanding_lists_failing_duties_in_duty_order, outstanding_one_report_duty_under_its_reason, outstanding_asks_the_request_despite_a_false_duty, the_referral_carries_every_present_pair, the_referral_of_a_report_duty_relies_on_all_forty_two_keys, input_problems_answer_every_query_with_no_citations]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
