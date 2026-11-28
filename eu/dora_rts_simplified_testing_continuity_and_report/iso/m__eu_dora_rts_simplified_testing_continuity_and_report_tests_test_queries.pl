% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_simplified_testing_continuity_and_report_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_queries, [dora_rts_simplified_testing_continuity_and_report_profile_keys/1, dora_rts_simplified_testing_continuity_and_report_what_if/4, dora_rts_simplified_testing_continuity_and_report_compliance_check/3]).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_kernel, [dora_rts_simplified_testing_continuity_and_report_input_problems/2]).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_dora_rts_simplified_testing_continuity_and_report, [dora_rts_simplified_testing_continuity_and_report_status/2, dora_rts_simplified_testing_continuity_and_report_checklist/2]).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_fixtures, [dora_rts_simplified_testing_continuity_and_report_profile_for/2, dora_rts_simplified_testing_continuity_and_report_assess/2]).

profile_of(Subject, Profile) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(Subject, Profile).

cited_item(item(_, _, cite(CitationKey))) :-
    atom(CitationKey).

test(profile_keys_are_the_contract_keys) :-
    dora_rts_simplified_testing_continuity_and_report_profile_keys(ProfileKeys),
    ProfileKeys == [financial_entity_is_article_16_1_entity, authority_requested_framework_review_report, framework_review_initiated_following_supervisory_instructions, framework_review_initiated_following_ict_related_incidents, ict_security_testing_plan_established_and_implemented, ict_security_measures_reviewed_assessed_and_tested, security_test_results_evaluated_and_measures_updated, ict_systems_acquisition_and_development_procedure_in_place, requirements_specified_and_approved_before_acquisition, ict_systems_tested_and_approved_before_use_and_changes, alteration_and_manipulation_risk_measures_identified, ict_project_management_procedure_in_place, ict_change_management_procedure_in_place, continuity_plans_developed_on_disruption_and_scenario_analysis, continuity_plans_approved_by_management_body, continuity_plans_documented_and_readily_accessible, continuity_plans_allocate_sufficient_resources, continuity_plans_establish_recovery_levels_and_timeframes, continuity_plans_identify_activation_conditions_and_actions, continuity_plans_identify_restoration_and_recovery_measures, continuity_plans_identify_backup_procedures_scope_and_frequency, continuity_plans_consider_alternative_options, continuity_plans_specify_communication_and_escalation, continuity_plans_updated_with_lessons_learned, continuity_plans_tested_yearly_and_on_major_change, continuity_plan_testing_demonstrates_viability_and_finds_deficiencies, continuity_test_results_documented_and_deficiencies_reported, review_report_submitted_in_searchable_electronic_format, review_report_describes_context, review_report_has_executive_summary, review_report_informs_on_reported_area, review_report_summarises_major_framework_changes, review_report_describes_impact_of_major_changes, review_report_states_approval_date_where_applicable, review_report_describes_reasons_for_review, review_report_gives_evidence_of_supervisory_instructions, review_report_lists_incidents_with_root_cause_analysis, review_report_states_review_period, review_report_names_person_responsible, review_report_summarises_findings_and_self_assessment, review_report_states_remedying_measures, review_report_states_overall_conclusions].
test(the_profile_keys_are_forty_two) :-
    dora_rts_simplified_testing_continuity_and_report_profile_keys(ProfileKeys),
    length(ProfileKeys, 42).
test(status_complete_for_every_duty_performed) :-
    profile_of(all_performed_no_request, Profile),
    findall(Status, dora_rts_simplified_testing_continuity_and_report_status(Profile, Status), Statuses),
    Statuses == [complete].
test(status_incomplete_for_a_duty_not_performed) :-
    profile_of(one_base_duty_not_performed, Profile),
    dora_rts_simplified_testing_continuity_and_report_status(Profile, incomplete).
test(the_assess_wrapper_returns_the_verdict) :-
    dora_rts_simplified_testing_continuity_and_report_assess(gate_false_entity, dora_rts_simplified_testing_continuity_and_report_verdict(not_article_16_1_entity, [cite(eu_reg_2022_2554_art_16_1)])).
test(the_checklist_cites_every_item) :-
    profile_of(all_performed_no_request, Profile),
    dora_rts_simplified_testing_continuity_and_report_checklist(Profile, Items),
    length(Items, 39),
    maplist(cited_item, Items),
    Items = [item(article_16_1_entity, met, cite(eu_reg_2022_2554_art_16_1))|_].
test(the_checklist_marks_the_duty_not_performed) :-
    profile_of(one_base_duty_not_performed, Profile),
    dora_rts_simplified_testing_continuity_and_report_checklist(Profile, Items),
    member(item(ict_change_management_procedure, unmet(not_performed), cite(eu_reg_2024_1774_art_38_2)), Items).
test(the_checklist_marks_report_duties_inapplicable_without_a_request) :-
    profile_of(all_performed_no_request, Profile),
    dora_rts_simplified_testing_continuity_and_report_checklist(Profile, Items),
    member(item(report_overall_conclusions, inapplicable, cite(eu_reg_2024_1774_art_41_2)), Items).
test(omitting_an_applying_duty_is_not_allowed) :-
    profile_of(all_performed_no_request, Profile),
    findall(Verdict, dora_rts_simplified_testing_continuity_and_report_compliance_check(Profile, omit(ict_security_testing_plan), Verdict), Verdicts),
    Verdicts == [compliance_verdict(not_allowed, [cite(eu_reg_2024_1774_art_36_1)])].
test(performing_an_applying_duty_is_allowed) :-
    profile_of(all_performed_no_request, Profile),
    dora_rts_simplified_testing_continuity_and_report_compliance_check(Profile, perform(ict_security_testing_plan), compliance_verdict(allowed, [cite(eu_reg_2024_1774_art_36_1)])).
test(omitting_an_inapplicable_report_duty_is_allowed) :-
    profile_of(evidence_not_performed_no_supervisory_reason, Profile),
    dora_rts_simplified_testing_continuity_and_report_compliance_check(Profile, omit(report_evidence_of_supervisory_instructions), compliance_verdict(allowed, [cite(eu_reg_2024_1774_art_41_2)])).
test(outside_article_16_1_every_omission_is_allowed) :-
    profile_of(gate_false_entity, Profile),
    dora_rts_simplified_testing_continuity_and_report_compliance_check(Profile, omit(ict_security_testing_plan), compliance_verdict(allowed, [cite(eu_reg_2022_2554_art_16_1)])).
test(an_open_trigger_passes_the_status_through) :-
    profile_of(gate_true_alone, Profile),
    dora_rts_simplified_testing_continuity_and_report_compliance_check(Profile, omit(ict_security_testing_plan), compliance_verdict(indeterminate([authority_requested_framework_review_report]), [])).
test(an_input_problem_passes_through) :-
    profile_of(not_attribute_list, Profile),
    dora_rts_simplified_testing_continuity_and_report_compliance_check(Profile, omit(ict_security_testing_plan), compliance_verdict(input_problems([wrong_type(profile)]), [])).
test(what_if_a_duty_is_not_performed) :-
    profile_of(all_performed_no_request, Profile),
    findall(NewStatus, dora_rts_simplified_testing_continuity_and_report_what_if(Profile, ict_change_management_procedure_in_place, false, NewStatus), NewStatuses),
    NewStatuses == [incomplete].
test(what_if_the_gate_is_false) :-
    profile_of(all_performed_no_request, Profile),
    dora_rts_simplified_testing_continuity_and_report_what_if(Profile, financial_entity_is_article_16_1_entity, false, not_article_16_1_entity).
test(what_if_the_failing_duty_is_performed) :-
    profile_of(one_base_duty_not_performed, Profile),
    dora_rts_simplified_testing_continuity_and_report_what_if(Profile, ict_change_management_procedure_in_place, true, complete).
test(what_if_the_request_is_made_asks_the_report) :-
    profile_of(all_performed_no_request, Profile),
    dora_rts_simplified_testing_continuity_and_report_what_if(Profile, authority_requested_framework_review_report, true, indeterminate([review_report_submitted_in_searchable_electronic_format])).
test(a_fixture_profile_is_well_formed) :-
    profile_of(all_performed_request_both_reasons, Profile),
    dora_rts_simplified_testing_continuity_and_report_input_problems(Profile, []).
test(a_pair_list_is_not_an_attribute_list) :-
    profile_of(not_attribute_list, Profile),
    dora_rts_simplified_testing_continuity_and_report_input_problems(Profile, [wrong_type(profile)]).

cp_test_names([profile_keys_are_the_contract_keys, the_profile_keys_are_forty_two, status_complete_for_every_duty_performed, status_incomplete_for_a_duty_not_performed, the_assess_wrapper_returns_the_verdict, the_checklist_cites_every_item, the_checklist_marks_the_duty_not_performed, the_checklist_marks_report_duties_inapplicable_without_a_request, omitting_an_applying_duty_is_not_allowed, performing_an_applying_duty_is_allowed, omitting_an_inapplicable_report_duty_is_allowed, outside_article_16_1_every_omission_is_allowed, an_open_trigger_passes_the_status_through, an_input_problem_passes_through, what_if_a_duty_is_not_performed, what_if_the_gate_is_false, what_if_the_failing_duty_is_performed, what_if_the_request_is_made_asks_the_report, a_fixture_profile_is_well_formed, a_pair_list_is_not_an_attribute_list]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
