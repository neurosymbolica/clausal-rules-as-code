% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_review_report_format_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2, clausal_msort/2]).
:- use_module(m__eu_dora_rts_review_report_format_dora_rts_review_report_format, [decide_dora_rts_review_report_format/2, dora_rts_review_report_format_status/2, dora_rts_review_report_format_checklist/2, dora_rts_review_report_format_decision_resolvable/1, dora_rts_review_report_format_status_values/1, ict_risk_framework_review_report_duties_required/3, ict_risk_framework_review_report_duties_complete/3, ict_risk_framework_review_report_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_review_report_format_fixtures, [dora_rts_review_report_format_subject/1, dora_rts_review_report_format_profile_for/2, dora_rts_review_report_format_assess/2]).
:- use_module(m__eu_dora_rts_review_report_format_kernel, [dora_rts_review_report_format_input_problems/2]).

expected_completeness(complete_report_non_microenterprise, complete).
expected_completeness(approval_date_missing, incomplete).
expected_completeness(approval_date_and_external_sources_missing, incomplete).
expected_completeness(article_16_1_entity, simplified_framework_entity).
expected_completeness(report_not_requested, framework_review_report_not_requested).
expected_completeness(article_16_1_status_not_stated, indeterminate([financial_entity_is_article_16_1_entity])).
expected_completeness(request_not_stated, indeterminate([authority_requested_framework_review_report])).
expected_completeness(gate_and_request_only, indeterminate([review_report_in_searchable_electronic_format])).
expected_completeness(format_false_rest_absent, incomplete).
expected_completeness(entity_identification_unsure, needs_legal_review(open_textured(review_report_identifies_entity_and_group_structure, cite(eu_reg_2024_1774_art_27_2_a_i)), _Context)).
expected_completeness(unsure_judgement_with_absent_key, indeterminate([review_report_uses_external_sources])).
expected_completeness(microenterprise_all_triggers, complete).
expected_completeness(non_microenterprise_internal_audit_not_stated, indeterminate([review_report_uses_internal_audit_results])).
expected_completeness(supervisory_references_missing, incomplete).
expected_completeness(supervisory_not_initiated_references_missing, complete).
expected_completeness(incident_list_missing, incomplete).
expected_completeness(incident_not_initiated_list_missing, complete).
expected_completeness(residual_risk_explanation_missing, incomplete).
expected_completeness(no_uncorrected_weakness_explanation_missing, complete).
expected_completeness(corrective_improvements_missing, incomplete).
expected_completeness(effective_measures_improvements_missing, complete).
expected_completeness(duplicate_and_unknown_keys, input_problems([duplicate_key(financial_entity_is_microenterprise), unknown_key(foo)])).
expected_completeness(fact_key_given_unsure, input_problems([wrong_type(financial_entity_is_microenterprise)])).
expected_completeness(not_an_attribute_list, input_problems([wrong_type(profile)])).

subject_has_expected_completeness(Subject) :-
    expected_completeness(Subject, Expected),
    dora_rts_review_report_format_profile_for(Subject, Profile),
    findall(Result, ict_risk_framework_review_report_duties_complete(Profile, Result, _), Results),
    Results = [Expected].

subject_answers_once(Subject) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    findall(Result - Citations, ict_risk_framework_review_report_duties_required(Profile, Result, Citations), RequiredAnswers),
    length(RequiredAnswers, 1),
    findall(Result - Citations, ict_risk_framework_review_report_duties_complete(Profile, Result, Citations), CompleteAnswers),
    length(CompleteAnswers, 1),
    findall(Result - Citations, ict_risk_framework_review_report_duties_outstanding(Profile, Result, Citations), OutstandingAnswers),
    length(OutstandingAnswers, 1),
    findall(Problems, dora_rts_review_report_format_input_problems(Profile, Problems), ProblemAnswers),
    length(ProblemAnswers, 1).

subject_has_checklist(Subject) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    dora_rts_review_report_format_decision_resolvable(Profile),
    dora_rts_review_report_format_checklist(Profile, [_FirstItem|_OtherItems]).

outstanding_of(Subject, Result, SortedCitations) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, Result, Citations),
    sort(Citations, SortedCitations).

completeness_of(Subject, Result, SortedCitations) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    ict_risk_framework_review_report_duties_complete(Profile, Result, Citations),
    sort(Citations, SortedCitations).

test(every_subject_has_an_expectation) :-
    findall(Subject, dora_rts_review_report_format_subject(Subject), Subjects),
    findall(Subject, expected_completeness(Subject, _), ExpectedSubjects),
    clausal_msort(Subjects, SortedSubjects),
    clausal_msort(ExpectedSubjects, SortedSubjects).
test(every_subject_resolves_to_its_expected_completeness_answer) :-
    findall(Subject, dora_rts_review_report_format_subject(Subject), Subjects),
    maplist(subject_has_expected_completeness, Subjects).
test(every_query_answers_exactly_once_for_every_subject) :-
    findall(Subject, dora_rts_review_report_format_subject(Subject), Subjects),
    maplist(subject_answers_once, Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, dora_rts_review_report_format_subject(Subject), Subjects),
    maplist(subject_has_checklist, Subjects).
test(complete_report_is_complete_with_the_fixed_citations) :-
    completeness_of(complete_report_non_microenterprise, complete, [cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)]).
test(approval_date_missing_is_incomplete_with_the_fixed_citations) :-
    completeness_of(approval_date_missing, incomplete, [cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)]).
test(complete_report_has_none_outstanding) :-
    outstanding_of(complete_report_non_microenterprise, none_outstanding, [cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)]).
test(approval_date_missing_is_outstanding) :-
    outstanding_of(approval_date_missing, outstanding([report_states_approval_date]), [cite(eu_reg_2024_1774_art_27_2_b)]).
test(two_missing_duties_are_outstanding_in_duty_order) :-
    outstanding_of(approval_date_and_external_sources_missing, outstanding([report_states_approval_date, report_uses_external_sources]), [cite(eu_reg_2024_1774_art_27_2_b), cite(eu_reg_2024_1774_art_27_2_l_iv)]).
test(article_16_1_entity_is_simplified_framework_entity_in_every_query) :-
    dora_rts_review_report_format_profile_for(article_16_1_entity, Profile),
    ict_risk_framework_review_report_duties_required(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    ict_risk_framework_review_report_duties_complete(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    ict_risk_framework_review_report_duties_outstanding(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(not_requested_report_has_no_duty_in_every_query) :-
    dora_rts_review_report_format_profile_for(report_not_requested, Profile),
    ict_risk_framework_review_report_duties_required(Profile, framework_review_report_not_requested, []),
    ict_risk_framework_review_report_duties_complete(Profile, framework_review_report_not_requested, []),
    ict_risk_framework_review_report_duties_outstanding(Profile, framework_review_report_not_requested, []).
test(gate_not_stated_is_asked_first_in_every_query) :-
    dora_rts_review_report_format_profile_for(article_16_1_status_not_stated, Profile),
    ict_risk_framework_review_report_duties_required(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []),
    ict_risk_framework_review_report_duties_outstanding(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(request_not_stated_is_asked_next_in_every_query) :-
    dora_rts_review_report_format_profile_for(request_not_stated, Profile),
    ict_risk_framework_review_report_duties_required(Profile, indeterminate([authority_requested_framework_review_report]), []),
    ict_risk_framework_review_report_duties_outstanding(Profile, indeterminate([authority_requested_framework_review_report]), []).
test(gate_and_request_only_contrast_between_the_queries) :-
    dora_rts_review_report_format_profile_for(gate_and_request_only, Profile),
    ict_risk_framework_review_report_duties_required(Profile, indeterminate([financial_entity_is_microenterprise]), []),
    ict_risk_framework_review_report_duties_complete(Profile, indeterminate([review_report_in_searchable_electronic_format]), []),
    ict_risk_framework_review_report_duties_outstanding(Profile, indeterminate([financial_entity_is_microenterprise]), []).
test(false_format_decides_before_absent_keys) :-
    completeness_of(format_false_rest_absent, incomplete, [cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)]).
test(unsure_judgement_is_referred_with_every_present_pair) :-
    dora_rts_review_report_format_profile_for(entity_identification_unsure, Profile),
    findall(Key - Value, member(attribute(Key, Value), Profile), Pairs),
    length(Pairs, 36),
    ict_risk_framework_review_report_duties_complete(Profile, needs_legal_review(open_textured(review_report_identifies_entity_and_group_structure, cite(eu_reg_2024_1774_art_27_2_a_i)), [inputs_relied_on(Pairs)]), []),
    ict_risk_framework_review_report_duties_outstanding(Profile, needs_legal_review(open_textured(review_report_identifies_entity_and_group_structure, cite(eu_reg_2024_1774_art_27_2_a_i)), [inputs_relied_on(Pairs)]), []).
test(absent_key_is_named_before_the_unsure_judgement) :-
    completeness_of(unsure_judgement_with_absent_key, indeterminate([review_report_uses_external_sources]), []).
test(referral_context_extended_with_provenance_is_well_formed) :-
    dora_rts_review_report_format_profile_for(entity_identification_unsure, Profile),
    ict_risk_framework_review_report_duties_complete(Profile, needs_legal_review(_Reason, Context), []),
    Context = [inputs_relied_on(_Pairs)],
    append(Context, [provenance(complete_from_unsure, [cite(eu_reg_2024_1774_art_27_2_a_i)])], ExtendedContext),
    ExtendedContext = [inputs_relied_on(_), provenance(complete_from_unsure, [cite(eu_reg_2024_1774_art_27_2_a_i)])].
test(referral_context_carries_inputs_relied_on_first) :-
    dora_rts_review_report_format_profile_for(entity_identification_unsure, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, needs_legal_review(_Reason, [inputs_relied_on(_)|_]), []).
test(non_microenterprise_requires_twenty_five_duties) :-
    dora_rts_review_report_format_profile_for(complete_report_non_microenterprise, Profile),
    findall(Result - Citations, ict_risk_framework_review_report_duties_required(Profile, Result, Citations), [required(Duties) - Citations]),
    length(Duties, 25),
    Duties = [report_in_searchable_electronic_format|_],
    last(Duties, report_uses_external_sources),
    member(report_uses_internal_audit_results, Duties),
    length(Citations, 25),
    member(cite(eu_reg_2024_1774_art_27_2_l_i), Citations).
test(microenterprise_with_all_triggers_requires_twenty_eight_duties) :-
    dora_rts_review_report_format_profile_for(microenterprise_all_triggers, Profile),
    ict_risk_framework_review_report_duties_required(Profile, required(Duties), Citations),
    length(Duties, 28),
    member(report_references_initiating_instructions_or_conclusions, Duties),
    member(report_lists_incidents_with_root_cause_analysis, Duties),
    member(report_explains_residual_risk_acceptance, Duties),
    member(report_describes_corrective_measure_improvements, Duties),
    length(Citations, 26),
    member(cite(eu_reg_2024_1774_art_27_2_h_vi), Citations),
    member(cite(eu_reg_2024_1774_art_27_2_k_iii), Citations).
test(microenterprise_without_internal_audit_is_complete) :-
    completeness_of(microenterprise_all_triggers, complete, _).
test(non_microenterprise_without_internal_audit_is_asked_for_it) :-
    completeness_of(non_microenterprise_internal_audit_not_stated, indeterminate([review_report_uses_internal_audit_results]), []).
test(supervisory_initiation_makes_the_references_outstanding) :-
    outstanding_of(supervisory_references_missing, outstanding([report_references_initiating_instructions_or_conclusions]), [cite(eu_reg_2024_1774_art_27_2), cite(eu_reg_2024_1774_art_27_2_c)]).
test(without_supervisory_initiation_the_references_are_not_outstanding) :-
    outstanding_of(supervisory_not_initiated_references_missing, none_outstanding, _).
test(incident_initiation_makes_the_list_outstanding) :-
    outstanding_of(incident_list_missing, outstanding([report_lists_incidents_with_root_cause_analysis]), [cite(eu_reg_2024_1774_art_27_2), cite(eu_reg_2024_1774_art_27_2_c)]).
test(without_incident_initiation_the_list_is_not_outstanding) :-
    outstanding_of(incident_not_initiated_list_missing, none_outstanding, _).
test(uncorrected_weaknesses_make_the_explanation_outstanding) :-
    outstanding_of(residual_risk_explanation_missing, outstanding([report_explains_residual_risk_acceptance]), [cite(eu_reg_2024_1774_art_27_2_h_vi)]).
test(without_uncorrected_weaknesses_the_explanation_is_not_outstanding) :-
    outstanding_of(no_uncorrected_weakness_explanation_missing, none_outstanding, _).
test(ineffective_measures_make_the_improvements_outstanding) :-
    outstanding_of(corrective_improvements_missing, outstanding([report_describes_corrective_measure_improvements]), [cite(eu_reg_2024_1774_art_27_2_k_iii)]).
test(effective_measures_leave_the_improvements_not_outstanding) :-
    outstanding_of(effective_measures_improvements_missing, none_outstanding, _).
test(well_formed_profile_has_no_input_problem) :-
    dora_rts_review_report_format_profile_for(complete_report_non_microenterprise, Profile),
    dora_rts_review_report_format_input_problems(Profile, []).
test(duplicate_and_unknown_keys_are_named_in_order) :-
    dora_rts_review_report_format_profile_for(duplicate_and_unknown_keys, Profile),
    dora_rts_review_report_format_input_problems(Profile, [duplicate_key(financial_entity_is_microenterprise), unknown_key(foo)]),
    ict_risk_framework_review_report_duties_required(Profile, input_problems([duplicate_key(financial_entity_is_microenterprise), unknown_key(foo)]), []).
test(unsure_fact_key_is_wrong_type) :-
    dora_rts_review_report_format_profile_for(fact_key_given_unsure, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, input_problems([wrong_type(financial_entity_is_microenterprise)]), []).
test(non_list_profile_is_wrong_type_profile) :-
    dora_rts_review_report_format_input_problems(foo, [wrong_type(profile)]).
test(facade_verdict_of_the_complete_subject) :-
    dora_rts_review_report_format_assess(complete_report_non_microenterprise, dora_rts_review_report_format_verdict(complete, Citations)),
    sort(Citations, [cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)]).
test(facade_status_of_the_complete_subject_and_its_near_miss) :-
    dora_rts_review_report_format_profile_for(complete_report_non_microenterprise, CompleteProfile),
    dora_rts_review_report_format_status(CompleteProfile, complete),
    dora_rts_review_report_format_profile_for(approval_date_missing, MissingProfile),
    dora_rts_review_report_format_status(MissingProfile, incomplete).
test(final_statuses_are_in_the_status_values) :-
    dora_rts_review_report_format_status_values(StatusValues),
    dora_rts_review_report_format_assess(article_16_1_entity, dora_rts_review_report_format_verdict(GateStatus, _)),
    member(GateStatus, StatusValues),
    dora_rts_review_report_format_assess(report_not_requested, dora_rts_review_report_format_verdict(RequestStatus, _)),
    member(RequestStatus, StatusValues),
    decide_dora_rts_review_report_format([attribute(financial_entity_is_article_16_1_entity, false), attribute(authority_requested_framework_review_report, false)], dora_rts_review_report_format_verdict(framework_review_report_not_requested, [])).
test(checklist_carries_the_citation_of_a_missing_duty) :-
    dora_rts_review_report_format_profile_for(approval_date_missing, Profile),
    dora_rts_review_report_format_checklist(Profile, Items),
    length(Items, 29),
    member(item(report_states_approval_date, unmet(review_report_states_approval_date), [cite(eu_reg_2024_1774_art_27_2_b)]), Items),
    member(item(report_in_searchable_electronic_format, met, [cite(eu_reg_2024_1774_art_27_1)]), Items).

test(complete_report_is_not_incomplete, fail) :-
    completeness_of(complete_report_non_microenterprise, incomplete, _).
test(approval_date_missing_is_not_complete, fail) :-
    completeness_of(approval_date_missing, complete, _).
test(article_16_1_entity_is_not_complete, fail) :-
    completeness_of(article_16_1_entity, complete, _).
test(not_requested_report_is_not_complete, fail) :-
    completeness_of(report_not_requested, complete, _).
test(gate_and_request_only_completeness_does_not_ask_a_trigger_first, fail) :-
    completeness_of(gate_and_request_only, indeterminate([financial_entity_is_microenterprise]), _).
test(absent_key_subject_is_not_referred, fail) :-
    completeness_of(unsure_judgement_with_absent_key, needs_legal_review(_, _), _).
test(referral_context_carries_no_provenance_item, fail) :-
    dora_rts_review_report_format_profile_for(entity_identification_unsure, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, needs_legal_review(_Reason, Context), []),
    member(provenance(_, _), Context).
test(non_microenterprise_does_not_require_residual_risk_explanation, fail) :-
    dora_rts_review_report_format_profile_for(complete_report_non_microenterprise, Profile),
    ict_risk_framework_review_report_duties_required(Profile, required(Duties), _),
    member(report_explains_residual_risk_acceptance, Duties).
test(microenterprise_does_not_require_internal_audit_results, fail) :-
    dora_rts_review_report_format_profile_for(microenterprise_all_triggers, Profile),
    ict_risk_framework_review_report_duties_required(Profile, required(Duties), _),
    member(report_uses_internal_audit_results, Duties).
test(non_microenterprise_without_internal_audit_is_not_complete, fail) :-
    completeness_of(non_microenterprise_internal_audit_not_stated, complete, _).
test(without_supervisory_initiation_the_report_is_not_incomplete, fail) :-
    completeness_of(supervisory_not_initiated_references_missing, incomplete, _).
test(without_incident_initiation_the_report_is_not_incomplete, fail) :-
    completeness_of(incident_not_initiated_list_missing, incomplete, _).
test(without_uncorrected_weaknesses_the_report_is_not_incomplete, fail) :-
    completeness_of(no_uncorrected_weakness_explanation_missing, incomplete, _).
test(effective_measures_report_is_not_incomplete, fail) :-
    completeness_of(effective_measures_improvements_missing, incomplete, _).
test(duplicate_key_is_never_also_wrong_type, fail) :-
    dora_rts_review_report_format_profile_for(duplicate_and_unknown_keys, Profile),
    dora_rts_review_report_format_input_problems(Profile, Problems),
    member(wrong_type(financial_entity_is_microenterprise), Problems).
test(facade_status_of_the_near_miss_is_not_complete, fail) :-
    dora_rts_review_report_format_profile_for(approval_date_missing, Profile),
    dora_rts_review_report_format_status(Profile, complete).

cp_test_names([every_subject_has_an_expectation, every_subject_resolves_to_its_expected_completeness_answer, every_query_answers_exactly_once_for_every_subject, every_subject_has_a_non_empty_checklist, complete_report_is_complete_with_the_fixed_citations, approval_date_missing_is_incomplete_with_the_fixed_citations, complete_report_has_none_outstanding, approval_date_missing_is_outstanding, two_missing_duties_are_outstanding_in_duty_order, article_16_1_entity_is_simplified_framework_entity_in_every_query, not_requested_report_has_no_duty_in_every_query, gate_not_stated_is_asked_first_in_every_query, request_not_stated_is_asked_next_in_every_query, gate_and_request_only_contrast_between_the_queries, false_format_decides_before_absent_keys, unsure_judgement_is_referred_with_every_present_pair, absent_key_is_named_before_the_unsure_judgement, referral_context_extended_with_provenance_is_well_formed, referral_context_carries_inputs_relied_on_first, non_microenterprise_requires_twenty_five_duties, microenterprise_with_all_triggers_requires_twenty_eight_duties, microenterprise_without_internal_audit_is_complete, non_microenterprise_without_internal_audit_is_asked_for_it, supervisory_initiation_makes_the_references_outstanding, without_supervisory_initiation_the_references_are_not_outstanding, incident_initiation_makes_the_list_outstanding, without_incident_initiation_the_list_is_not_outstanding, uncorrected_weaknesses_make_the_explanation_outstanding, without_uncorrected_weaknesses_the_explanation_is_not_outstanding, ineffective_measures_make_the_improvements_outstanding, effective_measures_leave_the_improvements_not_outstanding, well_formed_profile_has_no_input_problem, duplicate_and_unknown_keys_are_named_in_order, unsure_fact_key_is_wrong_type, non_list_profile_is_wrong_type_profile, facade_verdict_of_the_complete_subject, facade_status_of_the_complete_subject_and_its_near_miss, final_statuses_are_in_the_status_values, checklist_carries_the_citation_of_a_missing_duty]).
cp_test_fail_names([complete_report_is_not_incomplete, approval_date_missing_is_not_complete, article_16_1_entity_is_not_complete, not_requested_report_is_not_complete, gate_and_request_only_completeness_does_not_ask_a_trigger_first, absent_key_subject_is_not_referred, referral_context_carries_no_provenance_item, non_microenterprise_does_not_require_residual_risk_explanation, microenterprise_does_not_require_internal_audit_results, non_microenterprise_without_internal_audit_is_not_complete, without_supervisory_initiation_the_report_is_not_incomplete, without_incident_initiation_the_report_is_not_incomplete, without_uncorrected_weaknesses_the_report_is_not_incomplete, effective_measures_report_is_not_incomplete, duplicate_key_is_never_also_wrong_type, facade_status_of_the_near_miss_is_not_complete]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
