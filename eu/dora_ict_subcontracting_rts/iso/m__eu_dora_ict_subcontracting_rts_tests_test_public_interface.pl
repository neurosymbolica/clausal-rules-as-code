% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_subcontracting_rts_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ict_subcontracting_rts_dora_ict_subcontracting_rts, [decide_dora_ict_subcontracting_rts/2, dora_ict_subcontracting_rts_status/2, dora_ict_subcontracting_rts_checklist/2, dora_ict_subcontracting_rts_decision_resolvable/1, dora_ict_subcontracting_rts_status_values/1, ict_subcontracting_duties_required/3, ict_subcontracting_duties_complete/3, ict_subcontracting_duties_outstanding/3]).
:- use_module(m__eu_dora_ict_subcontracting_rts_fixtures, [dora_ict_subcontracting_rts_subject/1, dora_ict_subcontracting_rts_profile_for/2, dora_ict_subcontracting_rts_assess/2]).
:- use_module(m__eu_dora_ict_subcontracting_rts_kernel, [dora_ict_subcontracting_rts_input_problems/2]).
:- use_module(m__eu_dora_ict_subcontracting_rts_queries, [dora_ict_subcontracting_rts_what_if/4]).
:- use_module(m__eu_dora_ict_subcontracting_rts_queries, [dora_ict_subcontracting_rts_eligibility/3, dora_ict_subcontracting_rts_compliance_check/3]).

fixed_citations([cite(eu_reg_2025_532_art_1), cite(eu_reg_2025_532_art_2), cite(eu_reg_2025_532_art_3_1), cite(eu_reg_2025_532_art_3_2), cite(eu_reg_2025_532_art_4_1), cite(eu_reg_2025_532_art_4_2), cite(eu_reg_2025_532_art_5_1), cite(eu_reg_2025_532_art_5_2), cite(eu_reg_2025_532_art_5_4)]).

same_citations(Citations, Expected) :-
    sort(Citations, Sorted),
    sort(Expected, Sorted).

has_fixed_citations(Citations) :-
    fixed_citations(Fixed),
    same_citations(Citations, Fixed).

attribute_pair(attribute(Key, Value), Key - Value).

required_of(Subject, Result, Citations) :-
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    ict_subcontracting_duties_required(Profile, Result, Citations).

complete_of(Subject, Result, Citations) :-
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    ict_subcontracting_duties_complete(Profile, Result, Citations).

outstanding_of(Subject, Result, Citations) :-
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    ict_subcontracting_duties_outstanding(Profile, Result, Citations).

all_duties([size_risk_profile_and_complexity_taken_into_account, group_consistency_of_subcontracting_conditions, decision_on_permission_to_subcontract, provider_due_diligence_on_subcontractors, provider_identification_of_subcontractors, subcontracts_enabling_entity_compliance, subcontractor_access_and_inspection_rights, provider_ability_to_monitor_subcontractor_risks, entity_ability_to_monitor_subcontracted_service_risks, impact_of_subcontractor_failure, subcontractor_location_risks, ict_concentration_risks, obstacles_to_audit_inspection_and_access, periodic_risk_assessment, eligible_services_and_conditions_identified, provider_responsibility_for_subcontracted_services, provider_monitoring_of_subcontracted_services, provider_monitoring_and_reporting_obligations, provider_assessment_of_subcontractor_location_risks, location_of_subcontractor_data, subcontractor_monitoring_and_reporting_obligations, continuity_throughout_subcontracting_chain, subcontractor_contingency_plans_and_service_levels, subcontractor_security_standards, subcontractor_access_inspection_and_audit_rights, notification_of_material_subcontracting_changes, termination_right_of_financial_entity, timely_implementation_of_contract_changes, documented_implementation_timeline, information_on_intended_material_changes, notice_period_for_material_changes, provider_informed_of_excess_over_risk_tolerance, objection_and_request_for_modifications]).

expected_status(full_all_performed, complete).
expected_status(termination_term_missing, incomplete).
expected_status(minimal_all_performed, complete).
expected_status(minimal_size_not_taken_into_account, incomplete).
expected_status(scope_false, no_critical_or_important_function_supported).
expected_status(scope_absent, indeterminate([supports_critical_or_important_function])).
expected_status(always_duty_absent, indeterminate([financial_entity_takes_into_account_size_risk_profile_and_complexity])).
expected_status(trigger_named_when_governed_key_false, indeterminate([subcontracting_of_critical_or_important_function_services_permitted])).
expected_status(trigger_not_named_when_governed_key_true, indeterminate([financial_entity_takes_into_account_size_risk_profile_and_complexity])).
expected_status(scope_unsure_otherwise_complete, needs_legal_review(open_textured(supports_critical_or_important_function, cite(eu_reg_2022_2554_art_30_5)), _)).
expected_status(duty_unsure, needs_legal_review(open_textured(permission_to_subcontract_decided_before_entering_into_arrangement, cite(eu_reg_2025_532_art_3_1)), _)).
expected_status(permitted_false_due_diligence_false, complete).
expected_status(permitted_true_due_diligence_false, incomplete).
expected_status(bad_input, input_problems([duplicate_key(subcontracting_of_critical_or_important_function_services_permitted), wrong_type(provider_subcontracts_critical_or_important_function_services), unknown_key(dora_entity_type)])).
expected_status(unknown_key_only, input_problems([unknown_key(dora_entity_type)])).

gets_expected_status(Subject) :-
    expected_status(Subject, Pattern),
    dora_ict_subcontracting_rts_assess(Subject, dora_ict_subcontracting_rts_verdict(Status, _)),
    subsumes_term(Pattern, Status).

one_answer_each(Subject) :-
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    findall(Result - Citations, ict_subcontracting_duties_required(Profile, Result, Citations), RequiredAnswers),
    length(RequiredAnswers, 1),
    findall(Result - Citations, ict_subcontracting_duties_complete(Profile, Result, Citations), CompleteAnswers),
    length(CompleteAnswers, 1),
    findall(Result - Citations, ict_subcontracting_duties_outstanding(Profile, Result, Citations), OutstandingAnswers),
    length(OutstandingAnswers, 1),
    findall(Problems, dora_ict_subcontracting_rts_input_problems(Profile, Problems), ProblemAnswers),
    length(ProblemAnswers, 1).

has_checklist(Subject) :-
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    dora_ict_subcontracting_rts_checklist(Profile, [_|_]).

cited_item(item(_, _, [cite(_)|_])).

context_shape([inputs_relied_on(_)]).
context_shape([inputs_relied_on(_), provenance(_, _)]).

test(every_subject_gets_its_expected_status) :-
    findall(Subject, dora_ict_subcontracting_rts_subject(Subject), Subjects),
    maplist(gets_expected_status, Subjects).
test(every_subject_has_exactly_one_answer_per_query) :-
    findall(Subject, dora_ict_subcontracting_rts_subject(Subject), Subjects),
    maplist(one_answer_each, Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, dora_ict_subcontracting_rts_subject(Subject), Subjects),
    maplist(has_checklist, Subjects).
test(final_statuses_are_in_the_status_vocabulary) :-
    dora_ict_subcontracting_rts_status_values(StatusValues),
    dora_ict_subcontracting_rts_assess(full_all_performed, dora_ict_subcontracting_rts_verdict(Complete, _)),
    member(Complete, StatusValues),
    dora_ict_subcontracting_rts_assess(termination_term_missing, dora_ict_subcontracting_rts_verdict(Incomplete, _)),
    member(Incomplete, StatusValues),
    dora_ict_subcontracting_rts_assess(scope_false, dora_ict_subcontracting_rts_verdict(OutOfScope, _)),
    member(OutOfScope, StatusValues).
test(full_all_performed_is_complete_with_the_fixed_citations) :-
    complete_of(full_all_performed, complete, Citations),
    has_fixed_citations(Citations).
test(termination_term_missing_is_incomplete_with_the_fixed_citations) :-
    complete_of(termination_term_missing, incomplete, Citations),
    has_fixed_citations(Citations).
test(minimal_all_performed_is_complete) :-
    complete_of(minimal_all_performed, complete, Citations),
    has_fixed_citations(Citations).
test(minimal_size_not_taken_into_account_is_incomplete) :-
    complete_of(minimal_size_not_taken_into_account, incomplete, Citations),
    has_fixed_citations(Citations).
test(a_defeated_duty_does_not_fail) :-
    complete_of(permitted_false_due_diligence_false, complete, _).
test(the_same_duty_with_its_trigger_true_fails) :-
    complete_of(permitted_true_due_diligence_false, incomplete, _).
test(scope_false_answers_out_of_scope_in_every_query) :-
    required_of(scope_false, no_critical_or_important_function_supported, RequiredCitations),
    RequiredCitations == [cite(eu_reg_2022_2554_art_30_5)],
    complete_of(scope_false, no_critical_or_important_function_supported, CompleteCitations),
    CompleteCitations == [cite(eu_reg_2022_2554_art_30_5)],
    outstanding_of(scope_false, no_critical_or_important_function_supported, OutstandingCitations),
    OutstandingCitations == [cite(eu_reg_2022_2554_art_30_5)].
test(scope_absent_is_named_first_in_every_query) :-
    required_of(scope_absent, indeterminate([supports_critical_or_important_function]), []),
    complete_of(scope_absent, indeterminate([supports_critical_or_important_function]), []),
    outstanding_of(scope_absent, indeterminate([supports_critical_or_important_function]), []).
test(scope_unsure_is_referred_in_every_query) :-
    dora_ict_subcontracting_rts_profile_for(scope_unsure_otherwise_complete, Profile),
    maplist(attribute_pair, Profile, Pairs),
    Review = needs_legal_review(open_textured(supports_critical_or_important_function, cite(eu_reg_2022_2554_art_30_5)), [inputs_relied_on(Pairs)]),
    ict_subcontracting_duties_required(Profile, RequiredResult, []),
    RequiredResult == Review,
    ict_subcontracting_duties_complete(Profile, CompleteResult, []),
    CompleteResult == Review,
    ict_subcontracting_duties_outstanding(Profile, OutstandingResult, []),
    OutstandingResult == Review.
test(full_all_performed_requires_all_thirty_three_duties) :-
    required_of(full_all_performed, required(Duties), Citations),
    all_duties(Expected),
    Duties == Expected,
    has_fixed_citations(Citations).
test(minimal_requires_the_three_unconditional_duties) :-
    required_of(minimal_all_performed, required(Duties), Citations),
    Duties == [size_risk_profile_and_complexity_taken_into_account, decision_on_permission_to_subcontract, eligible_services_and_conditions_identified],
    same_citations(Citations, [cite(eu_reg_2025_532_art_1), cite(eu_reg_2025_532_art_3_1), cite(eu_reg_2025_532_art_4_1)]).
test(required_reads_no_duty_judgement) :-
    required_of(duty_unsure, required(Duties), _),
    Duties == [size_risk_profile_and_complexity_taken_into_account, decision_on_permission_to_subcontract, eligible_services_and_conditions_identified].
test(required_names_the_first_absent_trigger) :-
    required_of(always_duty_absent, indeterminate([financial_entity_is_responsible_parent_undertaking]), []).
test(an_unconditional_duty_key_is_named_before_the_triggers) :-
    complete_of(always_duty_absent, indeterminate([financial_entity_takes_into_account_size_risk_profile_and_complexity]), []).
test(a_trigger_whose_duty_is_false_is_named) :-
    complete_of(trigger_named_when_governed_key_false, indeterminate([subcontracting_of_critical_or_important_function_services_permitted]), []).
test(a_trigger_whose_duty_is_true_stays_behind) :-
    complete_of(trigger_not_named_when_governed_key_true, indeterminate([financial_entity_takes_into_account_size_risk_profile_and_complexity]), []).
test(outstanding_has_no_behind_rule) :-
    outstanding_of(always_duty_absent, indeterminate([financial_entity_is_responsible_parent_undertaking]), []),
    outstanding_of(trigger_named_when_governed_key_false, indeterminate([financial_entity_is_responsible_parent_undertaking]), []).
test(an_unsure_duty_is_referred_with_every_present_pair) :-
    dora_ict_subcontracting_rts_profile_for(duty_unsure, Profile),
    maplist(attribute_pair, Profile, Pairs),
    ict_subcontracting_duties_complete(Profile, needs_legal_review(open_textured(permission_to_subcontract_decided_before_entering_into_arrangement, cite(eu_reg_2025_532_art_3_1)), [inputs_relied_on(CompleteRelied)]), []),
    CompleteRelied == Pairs,
    ict_subcontracting_duties_outstanding(Profile, needs_legal_review(open_textured(permission_to_subcontract_decided_before_entering_into_arrangement, cite(eu_reg_2025_532_art_3_1)), [inputs_relied_on(OutstandingRelied)]), []),
    OutstandingRelied == Pairs.
test(the_referral_context_has_the_pinned_shape) :-
    complete_of(duty_unsure, needs_legal_review(_, Context), []),
    context_shape(Context).
test(a_context_with_one_provenance_item_has_the_pinned_shape) :-
    complete_of(duty_unsure, needs_legal_review(_, [inputs_relied_on(Pairs)]), []),
    Context = [inputs_relied_on(Pairs), provenance(complete_unfailed, [cite(eu_reg_2025_532_art_3_1)])],
    context_shape(Context),
    Context = [_, provenance(Clause, Citations)],
    Clause == complete_unfailed,
    Citations == [cite(eu_reg_2025_532_art_3_1)].
test(full_all_performed_has_none_outstanding) :-
    outstanding_of(full_all_performed, none_outstanding, Citations),
    has_fixed_citations(Citations).
test(termination_term_missing_lists_its_one_duty) :-
    outstanding_of(termination_term_missing, outstanding(Duties), Citations),
    Duties == [termination_right_of_financial_entity],
    same_citations(Citations, [cite(eu_reg_2025_532_art_4_1_l), cite(eu_reg_2025_532_art_4_1)]).
test(minimal_size_not_taken_into_account_lists_article_one) :-
    outstanding_of(minimal_size_not_taken_into_account, outstanding(Duties), Citations),
    Duties == [size_risk_profile_and_complexity_taken_into_account],
    Citations == [cite(eu_reg_2025_532_art_1)].
test(due_diligence_false_lists_point_a) :-
    outstanding_of(permitted_true_due_diligence_false, outstanding(Duties), Citations),
    Duties == [provider_due_diligence_on_subcontractors],
    same_citations(Citations, [cite(eu_reg_2025_532_art_3_1_a), cite(eu_reg_2025_532_art_3_1)]).
test(a_defeated_duty_is_not_outstanding) :-
    outstanding_of(permitted_false_due_diligence_false, none_outstanding, _).
test(bad_input_is_refused_in_every_query) :-
    Problems = [duplicate_key(subcontracting_of_critical_or_important_function_services_permitted), wrong_type(provider_subcontracts_critical_or_important_function_services), unknown_key(dora_entity_type)],
    required_of(bad_input, input_problems(Problems), []),
    complete_of(bad_input, input_problems(Problems), []),
    outstanding_of(bad_input, input_problems(Problems), []).
test(the_input_check_names_the_problems) :-
    dora_ict_subcontracting_rts_profile_for(unknown_key_only, Profile),
    dora_ict_subcontracting_rts_input_problems(Profile, [unknown_key(dora_entity_type)]).
test(the_well_formed_control_has_no_problem) :-
    dora_ict_subcontracting_rts_profile_for(minimal_all_performed, Profile),
    dora_ict_subcontracting_rts_input_problems(Profile, []).
test(a_profile_that_is_not_an_attribute_list_is_wrong_type) :-
    dora_ict_subcontracting_rts_input_problems(not_a_list, [wrong_type(profile)]),
    dora_ict_subcontracting_rts_input_problems(_, [wrong_type(profile)]).
test(the_full_checklist_cites_every_duty) :-
    dora_ict_subcontracting_rts_profile_for(full_all_performed, Profile),
    dora_ict_subcontracting_rts_checklist(Profile, Items),
    length(Items, 33),
    maplist(cited_item, Items),
    member(item(termination_right_of_financial_entity, met, [cite(eu_reg_2025_532_art_4_1_l), cite(eu_reg_2025_532_art_4_1)]), Items).
test(the_missing_term_is_unmet_in_the_checklist) :-
    dora_ict_subcontracting_rts_profile_for(termination_term_missing, Profile),
    dora_ict_subcontracting_rts_checklist(Profile, Items),
    member(item(termination_right_of_financial_entity, unmet(_), _), Items).
test(the_decision_resolves_on_every_well_formed_fixture) :-
    dora_ict_subcontracting_rts_profile_for(minimal_all_performed, Profile),
    dora_ict_subcontracting_rts_decision_resolvable(Profile),
    decide_dora_ict_subcontracting_rts(Profile, dora_ict_subcontracting_rts_verdict(complete, Citations)),
    has_fixed_citations(Citations),
    dora_ict_subcontracting_rts_status(Profile, complete).
test(what_if_the_missing_term_is_added_it_is_complete) :-
    dora_ict_subcontracting_rts_profile_for(termination_term_missing, Profile),
    dora_ict_subcontracting_rts_what_if(Profile, contract_specifies_financial_entity_right_to_terminate, true, complete).
test(what_if_the_term_stays_missing_it_is_incomplete) :-
    dora_ict_subcontracting_rts_profile_for(termination_term_missing, Profile),
    dora_ict_subcontracting_rts_what_if(Profile, contract_specifies_financial_entity_right_to_terminate, false, incomplete).
test(what_if_the_scope_is_false_it_is_out_of_scope) :-
    dora_ict_subcontracting_rts_profile_for(minimal_all_performed, Profile),
    dora_ict_subcontracting_rts_what_if(Profile, supports_critical_or_important_function, false, no_critical_or_important_function_supported).
test(what_if_on_a_bad_profile_reports_its_problems) :-
    dora_ict_subcontracting_rts_profile_for(unknown_key_only, Profile),
    dora_ict_subcontracting_rts_what_if(Profile, supports_critical_or_important_function, true, input_problems([unknown_key(dora_entity_type)])).
test(minimal_all_performed_is_eligible) :-
    dora_ict_subcontracting_rts_profile_for(minimal_all_performed, Profile),
    dora_ict_subcontracting_rts_eligibility(Profile, eligible, Checklist),
    length(Checklist, 11),
    maplist(cited_item, Checklist).
test(due_diligence_false_is_ineligible) :-
    dora_ict_subcontracting_rts_profile_for(permitted_true_due_diligence_false, Profile),
    dora_ict_subcontracting_rts_eligibility(Profile, ineligible, Checklist),
    member(item(provider_due_diligence_on_subcontractors, unmet(_), [cite(eu_reg_2025_532_art_3_1_a), cite(eu_reg_2025_532_art_3_1)]), Checklist).
test(a_missing_contract_term_outside_article_3_1_stays_eligible) :-
    dora_ict_subcontracting_rts_profile_for(termination_term_missing, Profile),
    dora_ict_subcontracting_rts_eligibility(Profile, eligible, _).
test(an_absent_decision_is_indeterminate) :-
    dora_ict_subcontracting_rts_profile_for(always_duty_absent, Profile),
    dora_ict_subcontracting_rts_eligibility(Profile, indeterminate, _).
test(eligibility_of_scope_and_input_cases) :-
    dora_ict_subcontracting_rts_profile_for(scope_false, ScopeFalse),
    dora_ict_subcontracting_rts_eligibility(ScopeFalse, eligible, _),
    dora_ict_subcontracting_rts_profile_for(scope_absent, ScopeAbsent),
    dora_ict_subcontracting_rts_eligibility(ScopeAbsent, indeterminate, _),
    dora_ict_subcontracting_rts_profile_for(scope_unsure_otherwise_complete, ScopeUnsure),
    dora_ict_subcontracting_rts_eligibility(ScopeUnsure, indeterminate, _),
    dora_ict_subcontracting_rts_profile_for(bad_input, BadInput),
    dora_ict_subcontracting_rts_eligibility(BadInput, indeterminate, _).
test(entering_is_permitted_for_the_minimal_profile) :-
    dora_ict_subcontracting_rts_profile_for(minimal_all_performed, Profile),
    findall(Verdict, dora_ict_subcontracting_rts_compliance_check(Profile, enter_into_contractual_arrangement, Verdict), Verdicts),
    Verdicts == [permitted].
test(entering_is_prohibited_when_a_condition_is_not_assessed) :-
    dora_ict_subcontracting_rts_profile_for(permitted_true_due_diligence_false, Profile),
    dora_ict_subcontracting_rts_compliance_check(Profile, enter_into_contractual_arrangement, prohibited).
test(entering_is_undetermined_while_the_decision_is_absent) :-
    dora_ict_subcontracting_rts_profile_for(always_duty_absent, Profile),
    dora_ict_subcontracting_rts_compliance_check(Profile, enter_into_contractual_arrangement, undetermined).
test(a_bad_profile_gives_input_problems_to_the_compliance_check) :-
    dora_ict_subcontracting_rts_profile_for(unknown_key_only, Profile),
    dora_ict_subcontracting_rts_compliance_check(Profile, enter_into_contractual_arrangement, input_problems([unknown_key(dora_entity_type)])).

test(termination_term_missing_is_not_complete, fail) :-
    complete_of(termination_term_missing, complete, _).
test(minimal_size_not_taken_into_account_is_not_complete, fail) :-
    complete_of(minimal_size_not_taken_into_account, complete, _).
test(the_same_duty_with_its_trigger_true_is_not_complete, fail) :-
    complete_of(permitted_true_due_diligence_false, complete, _).
test(the_scope_true_control_is_not_out_of_scope, fail) :-
    complete_of(minimal_all_performed, no_critical_or_important_function_supported, _).
test(a_trigger_whose_duty_is_true_is_not_named, fail) :-
    complete_of(trigger_not_named_when_governed_key_true, indeterminate([subcontracting_of_critical_or_important_function_services_permitted]), _).
test(an_unsure_duty_is_not_complete, fail) :-
    complete_of(duty_unsure, complete, _).
test(a_provenance_item_never_comes_first, fail) :-
    context_shape([provenance(complete_unfailed, []), inputs_relied_on([])]).
test(due_diligence_false_is_not_eligible, fail) :-
    dora_ict_subcontracting_rts_profile_for(permitted_true_due_diligence_false, Profile),
    dora_ict_subcontracting_rts_eligibility(Profile, eligible, _).
test(entering_is_not_permitted_when_a_condition_is_not_assessed, fail) :-
    dora_ict_subcontracting_rts_profile_for(permitted_true_due_diligence_false, Profile),
    dora_ict_subcontracting_rts_compliance_check(Profile, enter_into_contractual_arrangement, permitted).

cp_test_names([every_subject_gets_its_expected_status, every_subject_has_exactly_one_answer_per_query, every_subject_has_a_non_empty_checklist, final_statuses_are_in_the_status_vocabulary, full_all_performed_is_complete_with_the_fixed_citations, termination_term_missing_is_incomplete_with_the_fixed_citations, minimal_all_performed_is_complete, minimal_size_not_taken_into_account_is_incomplete, a_defeated_duty_does_not_fail, the_same_duty_with_its_trigger_true_fails, scope_false_answers_out_of_scope_in_every_query, scope_absent_is_named_first_in_every_query, scope_unsure_is_referred_in_every_query, full_all_performed_requires_all_thirty_three_duties, minimal_requires_the_three_unconditional_duties, required_reads_no_duty_judgement, required_names_the_first_absent_trigger, an_unconditional_duty_key_is_named_before_the_triggers, a_trigger_whose_duty_is_false_is_named, a_trigger_whose_duty_is_true_stays_behind, outstanding_has_no_behind_rule, an_unsure_duty_is_referred_with_every_present_pair, the_referral_context_has_the_pinned_shape, a_context_with_one_provenance_item_has_the_pinned_shape, full_all_performed_has_none_outstanding, termination_term_missing_lists_its_one_duty, minimal_size_not_taken_into_account_lists_article_one, due_diligence_false_lists_point_a, a_defeated_duty_is_not_outstanding, bad_input_is_refused_in_every_query, the_input_check_names_the_problems, the_well_formed_control_has_no_problem, a_profile_that_is_not_an_attribute_list_is_wrong_type, the_full_checklist_cites_every_duty, the_missing_term_is_unmet_in_the_checklist, the_decision_resolves_on_every_well_formed_fixture, what_if_the_missing_term_is_added_it_is_complete, what_if_the_term_stays_missing_it_is_incomplete, what_if_the_scope_is_false_it_is_out_of_scope, what_if_on_a_bad_profile_reports_its_problems, minimal_all_performed_is_eligible, due_diligence_false_is_ineligible, a_missing_contract_term_outside_article_3_1_stays_eligible, an_absent_decision_is_indeterminate, eligibility_of_scope_and_input_cases, entering_is_permitted_for_the_minimal_profile, entering_is_prohibited_when_a_condition_is_not_assessed, entering_is_undetermined_while_the_decision_is_absent, a_bad_profile_gives_input_problems_to_the_compliance_check]).
cp_test_fail_names([termination_term_missing_is_not_complete, minimal_size_not_taken_into_account_is_not_complete, the_same_duty_with_its_trigger_true_is_not_complete, the_scope_true_control_is_not_out_of_scope, a_trigger_whose_duty_is_true_is_not_named, an_unsure_duty_is_not_complete, a_provenance_item_never_comes_first, due_diligence_false_is_not_eligible, entering_is_not_permitted_when_a_condition_is_not_assessed]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
