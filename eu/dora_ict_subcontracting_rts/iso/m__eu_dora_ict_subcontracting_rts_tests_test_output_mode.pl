% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_subcontracting_rts_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ict_subcontracting_rts_dora_ict_subcontracting_rts, [ict_subcontracting_duties_required/3, ict_subcontracting_duties_complete/3, ict_subcontracting_duties_outstanding/3, decide_dora_ict_subcontracting_rts/2, dora_ict_subcontracting_rts_status/2]).
:- use_module(m__eu_dora_ict_subcontracting_rts_fixtures, [dora_ict_subcontracting_rts_profile_for/2]).

answers(Query, Subject, Answers) :-
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    findall(Result - Citations, call(Query, Profile, Result, Citations), Answers).

same_citations(Citations, Expected) :-
    sort(Citations, Sorted),
    sort(Expected, Sorted).

fixed_citations([cite(eu_reg_2025_532_art_1), cite(eu_reg_2025_532_art_2), cite(eu_reg_2025_532_art_3_1), cite(eu_reg_2025_532_art_3_2), cite(eu_reg_2025_532_art_4_1), cite(eu_reg_2025_532_art_4_2), cite(eu_reg_2025_532_art_5_1), cite(eu_reg_2025_532_art_5_2), cite(eu_reg_2025_532_art_5_4)]).

all_duties_in_order([size_risk_profile_and_complexity_taken_into_account, group_consistency_of_subcontracting_conditions, decision_on_permission_to_subcontract, provider_due_diligence_on_subcontractors, provider_identification_of_subcontractors, subcontracts_enabling_entity_compliance, subcontractor_access_and_inspection_rights, provider_ability_to_monitor_subcontractor_risks, entity_ability_to_monitor_subcontracted_service_risks, impact_of_subcontractor_failure, subcontractor_location_risks, ict_concentration_risks, obstacles_to_audit_inspection_and_access, periodic_risk_assessment, eligible_services_and_conditions_identified, provider_responsibility_for_subcontracted_services, provider_monitoring_of_subcontracted_services, provider_monitoring_and_reporting_obligations, provider_assessment_of_subcontractor_location_risks, location_of_subcontractor_data, subcontractor_monitoring_and_reporting_obligations, continuity_throughout_subcontracting_chain, subcontractor_contingency_plans_and_service_levels, subcontractor_security_standards, subcontractor_access_inspection_and_audit_rights, notification_of_material_subcontracting_changes, termination_right_of_financial_entity, timely_implementation_of_contract_changes, documented_implementation_timeline, information_on_intended_material_changes, notice_period_for_material_changes, provider_informed_of_excess_over_risk_tolerance, objection_and_request_for_modifications]).

attribute_pair(attribute(ProfileKey, Value), ProfileKey - Value).

test(the_baseline_profile_yields_exactly_one_status) :-
    dora_ict_subcontracting_rts_profile_for(minimal_all_performed, Profile),
    findall(Status, dora_ict_subcontracting_rts_status(Profile, Status), Statuses),
    Statuses = [_].
test(the_verdict_carries_a_citation) :-
    dora_ict_subcontracting_rts_profile_for(minimal_all_performed, Profile),
    decide_dora_ict_subcontracting_rts(Profile, dora_ict_subcontracting_rts_verdict(complete, [_FirstCitation|_OtherCitations])).
test(every_trigger_true_requires_every_duty_in_duty_order) :-
    answers(ict_subcontracting_duties_required, full_all_performed, Answers),
    Answers = [required(Duties) - Citations],
    all_duties_in_order(Expected),
    Duties == Expected,
    fixed_citations(Fixed),
    same_citations(Citations, Fixed).
test(no_trigger_requires_the_three_unconditional_duties) :-
    answers(ict_subcontracting_duties_required, minimal_all_performed, Answers),
    Answers = [required(Duties) - Citations],
    Duties == [size_risk_profile_and_complexity_taken_into_account, decision_on_permission_to_subcontract, eligible_services_and_conditions_identified],
    same_citations(Citations, [cite(eu_reg_2025_532_art_1), cite(eu_reg_2025_532_art_3_1), cite(eu_reg_2025_532_art_4_1)]).
test(complete_cites_the_fixed_paragraphs) :-
    answers(ict_subcontracting_duties_complete, minimal_all_performed, Answers),
    Answers = [complete - Citations],
    fixed_citations(Fixed),
    same_citations(Citations, Fixed).
test(incomplete_cites_the_fixed_paragraphs) :-
    answers(ict_subcontracting_duties_complete, termination_term_missing, Answers),
    Answers = [incomplete - Citations],
    fixed_citations(Fixed),
    same_citations(Citations, Fixed).
test(outstanding_cites_the_outstanding_duty_only) :-
    answers(ict_subcontracting_duties_outstanding, termination_term_missing, Answers),
    Answers = [outstanding([termination_right_of_financial_entity]) - Citations],
    same_citations(Citations, [cite(eu_reg_2025_532_art_4_1_l), cite(eu_reg_2025_532_art_4_1)]).
test(none_outstanding_cites_the_fixed_paragraphs) :-
    answers(ict_subcontracting_duties_outstanding, full_all_performed, Answers),
    Answers = [none_outstanding - Citations],
    fixed_citations(Fixed),
    same_citations(Citations, Fixed).
test(complete_names_the_trigger_that_decides_alone) :-
    answers(ict_subcontracting_duties_complete, trigger_named_when_governed_key_false, Answers),
    Answers == [indeterminate([subcontracting_of_critical_or_important_function_services_permitted]) - []].
test(outstanding_names_the_first_key_that_can_change_the_list) :-
    answers(ict_subcontracting_duties_outstanding, trigger_named_when_governed_key_false, Answers),
    Answers == [indeterminate([financial_entity_is_responsible_parent_undertaking]) - []].
test(an_absent_unconditional_duty_key_is_named) :-
    answers(ict_subcontracting_duties_complete, always_duty_absent, Answers),
    Answers == [indeterminate([financial_entity_takes_into_account_size_risk_profile_and_complexity]) - []].
test(an_unsure_duty_refers_with_every_pair_in_key_order) :-
    dora_ict_subcontracting_rts_profile_for(duty_unsure, Profile),
    maplist(attribute_pair, Profile, ExpectedPairs),
    findall(Result - Citations, ict_subcontracting_duties_complete(Profile, Result, Citations), Answers),
    Answers = [needs_legal_review(open_textured(permission_to_subcontract_decided_before_entering_into_arrangement, cite(eu_reg_2025_532_art_3_1)), [inputs_relied_on(Pairs)]) - []],
    Pairs == ExpectedPairs.
test(an_unsure_scope_refers_the_scope_in_every_query) :-
    dora_ict_subcontracting_rts_profile_for(scope_unsure_otherwise_complete, Profile),
    maplist(attribute_pair, Profile, ExpectedPairs),
    Expected = needs_legal_review(open_textured(supports_critical_or_important_function, cite(eu_reg_2022_2554_art_30_5)), [inputs_relied_on(ExpectedPairs)]),
    findall(Result - Citations, ict_subcontracting_duties_required(Profile, Result, Citations), RequiredAnswers),
    RequiredAnswers == [Expected - []],
    findall(Result - Citations, ict_subcontracting_duties_complete(Profile, Result, Citations), CompleteAnswers),
    CompleteAnswers == [Expected - []],
    findall(Result - Citations, ict_subcontracting_duties_outstanding(Profile, Result, Citations), OutstandingAnswers),
    OutstandingAnswers == [Expected - []].
test(an_unknown_key_alone_is_one_input_problem) :-
    answers(ict_subcontracting_duties_outstanding, unknown_key_only, Answers),
    Answers == [input_problems([unknown_key(dora_entity_type)]) - []].

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, every_trigger_true_requires_every_duty_in_duty_order, no_trigger_requires_the_three_unconditional_duties, complete_cites_the_fixed_paragraphs, incomplete_cites_the_fixed_paragraphs, outstanding_cites_the_outstanding_duty_only, none_outstanding_cites_the_fixed_paragraphs, complete_names_the_trigger_that_decides_alone, outstanding_names_the_first_key_that_can_change_the_list, an_absent_unconditional_duty_key_is_named, an_unsure_duty_refers_with_every_pair_in_key_order, an_unsure_scope_refers_the_scope_in_every_query, an_unknown_key_alone_is_one_input_problem]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
