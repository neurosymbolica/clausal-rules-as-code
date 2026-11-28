% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_projects_and_development_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_rts_projects_and_development_dora_rts_projects_and_development, [ict_project_and_systems_development_duties_required/3, ict_project_and_systems_development_duties_complete/3, ict_project_and_systems_development_duties_outstanding/3, decide_dora_rts_projects_and_development/2, dora_rts_projects_and_development_status/2, dora_rts_projects_and_development_checklist/2, dora_rts_projects_and_development_decision_resolvable/1, dora_rts_projects_and_development_status_values/1]).
:- use_module(m__eu_dora_rts_projects_and_development_kernel, [dora_rts_projects_and_development_input_problems/2]).
:- use_module(m__eu_dora_rts_projects_and_development_queries, [dora_rts_projects_and_development_what_if/4]).
:- use_module(m__eu_dora_rts_projects_and_development_fixtures, [dora_rts_projects_and_development_subject/1, dora_rts_projects_and_development_profile_for/2, dora_rts_projects_and_development_assess/2]).

expected_status(complete_credit_institution, complete).
expected_status(credit_institution_action_plan_not_adopted, incomplete).
expected_status(simplified_framework_investment_firm, simplified_framework_entity).
expected_status(gate_not_stated, indeterminate).
expected_status(central_counterparty_parties_not_involved, incomplete).
expected_status(credit_institution_counterparty_key_false, complete).
expected_status(central_securities_depository_parties_not_involved, incomplete).
expected_status(central_counterparty_depository_key_false, complete).
expected_status(user_systems_not_covered, incomplete).
expected_status(no_user_systems_coverage_key_false, complete).
expected_status(user_systems_trigger_not_stated, indeterminate).
expected_status(user_systems_trigger_not_stated_coverage_performed, complete).
expected_status(milestones_unsure, needs_legal_review).
expected_status(unknown_key_given, input_problems).
expected_status(gate_given_unsure, input_problems).
expected_status(entity_type_given_twice, input_problems).

subject_has_expected_status(Subject) :-
    expected_status(Subject, Expected),
    dora_rts_projects_and_development_profile_for(Subject, Profile),
    findall(Status, dora_rts_projects_and_development_status(Profile, Status), Statuses),
    Statuses == [Expected].

subject_has_a_checklist(Subject) :-
    dora_rts_projects_and_development_profile_for(Subject, Profile),
    dora_rts_projects_and_development_checklist(Profile, [_FirstItem|_OtherItems]).

subject_answers_once(Subject) :-
    dora_rts_projects_and_development_profile_for(Subject, Profile),
    findall(Result, ict_project_and_systems_development_duties_required(Profile, Result, _), RequiredResults),
    length(RequiredResults, 1),
    findall(Result, ict_project_and_systems_development_duties_complete(Profile, Result, _), CompleteResults),
    length(CompleteResults, 1),
    findall(Result, ict_project_and_systems_development_duties_outstanding(Profile, Result, _), OutstandingResults),
    length(OutstandingResults, 1).

profile_of(Subject, Profile) :-
    dora_rts_projects_and_development_profile_for(Subject, Profile).

context_pairs([inputs_relied_on(Pairs)], Pairs).
context_pairs([inputs_relied_on(Pairs), provenance(_Clause, _Citations)], Pairs).

context_has_provenance([inputs_relied_on(_), provenance(_Clause, _Citations)]).

fixed_citations([cite(eu_reg_2024_1774_art_15_1), cite(eu_reg_2024_1774_art_15_2), cite(eu_reg_2024_1774_art_15_3), cite(eu_reg_2024_1774_art_15_4), cite(eu_reg_2024_1774_art_15_5), cite(eu_reg_2024_1774_art_16_1), cite(eu_reg_2024_1774_art_16_2), cite(eu_reg_2024_1774_art_16_3), cite(eu_reg_2024_1774_art_16_4), cite(eu_reg_2024_1774_art_16_5), cite(eu_reg_2024_1774_art_16_6), cite(eu_reg_2024_1774_art_16_7), cite(eu_reg_2024_1774_art_16_8), cite(eu_reg_2024_1774_art_16_9)]).

baseline_duties([ict_project_management_policy, elements_for_effective_project_management, ict_project_objectives, ict_project_governance, ict_project_planning, ict_project_risk_assessment, relevant_milestones, change_management_requirements, testing_and_approval_of_requirements, business_information_and_expertise, reporting_of_projects_to_management_body, individual_or_aggregated_reporting, periodic_and_event_driven_reporting, acquisition_development_and_maintenance_policy, security_practices_and_methodologies, identification_of_technical_specifications, identification_and_approval_of_security_requirements, measures_against_alteration_and_manipulation, testing_and_approval_procedure, commensurate_testing_verifying_adequacy, static_and_dynamic_source_code_reviews, security_testing_of_internet_exposed_systems, analysis_of_source_code_vulnerabilities, action_plan_for_vulnerabilities, monitoring_of_action_plan, security_testing_of_software_packages, only_masked_data_in_non_production, protection_of_data_in_non_production, source_code_integrity_controls, analysis_of_third_party_and_open_source_code]).

test(every_subject_resolves_to_its_expected_status) :-
    findall(Subject, dora_rts_projects_and_development_subject(Subject), Subjects),
    length(Subjects, 16),
    maplist(subject_has_expected_status, Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, dora_rts_projects_and_development_subject(Subject), Subjects),
    maplist(subject_has_a_checklist, Subjects).
test(every_query_answers_exactly_once_for_every_subject) :-
    findall(Subject, dora_rts_projects_and_development_subject(Subject), Subjects),
    maplist(subject_answers_once, Subjects).
test(every_status_is_in_the_status_vocabulary) :-
    dora_rts_projects_and_development_status_values(StatusValues),
    findall(Status, expected_status(_, Status), Statuses),
    maplist(memberd_status(StatusValues), Statuses).
test(the_baseline_is_resolvable) :-
    profile_of(complete_credit_institution, Profile),
    dora_rts_projects_and_development_decision_resolvable(Profile).
test(complete_credit_institution_is_complete_with_the_fixed_citations) :-
    dora_rts_projects_and_development_assess(complete_credit_institution, dora_rts_projects_and_development_verdict(Result, Citations)),
    Result == complete,
    fixed_citations(Fixed),
    clausal_msort(Citations, SortedCitations),
    clausal_msort(Fixed, SortedFixed),
    SortedCitations == SortedFixed.
test(complete_credit_institution_requires_thirty_duties) :-
    profile_of(complete_credit_institution, Profile),
    ict_project_and_systems_development_duties_required(Profile, required(Duties), Citations),
    baseline_duties(Expected),
    Duties == Expected,
    length(Citations, 13),
    member(cite(eu_reg_2024_1774_art_16_6), Citations).
test(complete_credit_institution_has_none_outstanding) :-
    profile_of(complete_credit_institution, Profile),
    ict_project_and_systems_development_duties_outstanding(Profile, Result, _),
    Result == none_outstanding.
test(action_plan_not_adopted_is_incomplete) :-
    dora_rts_projects_and_development_assess(credit_institution_action_plan_not_adopted, dora_rts_projects_and_development_verdict(Result, _)),
    Result == incomplete.
test(action_plan_not_adopted_is_outstanding_with_its_point) :-
    profile_of(credit_institution_action_plan_not_adopted, Profile),
    ict_project_and_systems_development_duties_outstanding(Profile, Result, Citations),
    Result == outstanding([action_plan_for_vulnerabilities]),
    Citations == [cite(eu_reg_2024_1774_art_16_3_b)].
test(simplified_framework_entity_in_every_query) :-
    profile_of(simplified_framework_investment_firm, Profile),
    ict_project_and_systems_development_duties_required(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    ict_project_and_systems_development_duties_complete(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    ict_project_and_systems_development_duties_outstanding(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_not_stated_names_the_gate) :-
    profile_of(gate_not_stated, Profile),
    ict_project_and_systems_development_duties_complete(Profile, Result, Citations),
    Result == indeterminate([financial_entity_is_article_16_1_entity]),
    Citations == [].
test(central_counterparty_parties_not_involved_is_outstanding) :-
    profile_of(central_counterparty_parties_not_involved, Profile),
    ict_project_and_systems_development_duties_complete(Profile, incomplete, _),
    ict_project_and_systems_development_duties_outstanding(Profile, Result, Citations),
    Result == outstanding([central_counterparty_parties_in_testing]),
    Citations == [cite(eu_reg_2024_1774_art_16_2)].
test(central_counterparty_requires_thirty_one_duties) :-
    profile_of(central_counterparty_parties_not_involved, Profile),
    ict_project_and_systems_development_duties_required(Profile, required(Duties), _),
    length(Duties, 31),
    member(central_counterparty_parties_in_testing, Duties).
test(credit_institution_counterparty_key_false_is_complete) :-
    profile_of(credit_institution_counterparty_key_false, Profile),
    ict_project_and_systems_development_duties_complete(Profile, Result, _),
    Result == complete.
test(central_securities_depository_parties_not_involved_is_outstanding) :-
    profile_of(central_securities_depository_parties_not_involved, Profile),
    ict_project_and_systems_development_duties_outstanding(Profile, Result, _),
    Result == outstanding([central_securities_depository_parties_in_testing]).
test(central_counterparty_depository_key_false_is_complete) :-
    profile_of(central_counterparty_depository_key_false, Profile),
    ict_project_and_systems_development_duties_complete(Profile, complete, _).
test(user_systems_not_covered_is_outstanding) :-
    profile_of(user_systems_not_covered, Profile),
    ict_project_and_systems_development_duties_outstanding(Profile, Result, Citations),
    Result == outstanding([user_developed_systems_covered]),
    Citations == [cite(eu_reg_2024_1774_art_16_9)].
test(user_systems_required_cite_article_16_9) :-
    profile_of(user_systems_not_covered, Profile),
    ict_project_and_systems_development_duties_required(Profile, required(Duties), Citations),
    length(Duties, 31),
    length(Citations, 14).
test(no_user_systems_coverage_key_false_is_complete) :-
    profile_of(no_user_systems_coverage_key_false, Profile),
    ict_project_and_systems_development_duties_complete(Profile, complete, _).
test(trigger_not_stated_names_the_trigger) :-
    profile_of(user_systems_trigger_not_stated, Profile),
    ict_project_and_systems_development_duties_complete(Profile, Result, []),
    Result == indeterminate([has_ict_systems_developed_or_managed_outside_ict_function]),
    ict_project_and_systems_development_duties_required(Profile, RequiredResult, []),
    RequiredResult == indeterminate([has_ict_systems_developed_or_managed_outside_ict_function]).
test(trigger_not_stated_with_coverage_performed_is_complete) :-
    profile_of(user_systems_trigger_not_stated_coverage_performed, Profile),
    ict_project_and_systems_development_duties_complete(Profile, complete, _).
test(milestones_unsure_is_referred_with_its_citation) :-
    profile_of(milestones_unsure, Profile),
    ict_project_and_systems_development_duties_complete(Profile, Result, Citations),
    Citations == [],
    Result = needs_legal_review(open_textured(project_policy_contains_relevant_milestones, cite(eu_reg_2024_1774_art_15_3_e)), [inputs_relied_on(Pairs)]),
    length(Pairs, 36),
    member(project_policy_contains_relevant_milestones - unsure, Pairs).
test(referral_context_reads_with_or_without_provenance) :-
    profile_of(milestones_unsure, Profile),
    ict_project_and_systems_development_duties_complete(Profile, needs_legal_review(_Reason, Context), []),
    context_pairs(Context, Pairs),
    length(Pairs, 36),
    WithProvenance = [inputs_relied_on(Pairs), provenance(complete_after_candidates, [cite(eu_reg_2024_1774_art_15_3_e)])],
    context_pairs(WithProvenance, SamePairs),
    SamePairs == Pairs,
    context_has_provenance(WithProvenance).
test(unknown_key_is_an_input_problem) :-
    profile_of(unknown_key_given, Profile),
    dora_rts_projects_and_development_input_problems(Profile, Problems),
    Problems == [unknown_key(colour)],
    ict_project_and_systems_development_duties_complete(Profile, input_problems([unknown_key(colour)]), []).
test(gate_given_unsure_is_wrong_type) :-
    profile_of(gate_given_unsure, Profile),
    dora_rts_projects_and_development_input_problems(Profile, Problems),
    Problems == [wrong_type(financial_entity_is_article_16_1_entity)].
test(entity_type_given_twice_is_a_duplicate_key) :-
    profile_of(entity_type_given_twice, Profile),
    dora_rts_projects_and_development_input_problems(Profile, Problems),
    Problems == [duplicate_key(dora_entity_type)].
test(the_baseline_has_no_input_problem) :-
    profile_of(complete_credit_institution, Profile),
    dora_rts_projects_and_development_input_problems(Profile, []).
test(checklist_cites_each_duty) :-
    profile_of(complete_credit_institution, Profile),
    dora_rts_projects_and_development_checklist(Profile, Items),
    length(Items, 34),
    member(item(not_simplified_framework_entity, met, [cite(eu_reg_2022_2554_art_16_1)]), Items),
    member(item(only_masked_data_in_non_production, met, [cite(eu_reg_2024_1774_art_16_5_a), cite(eu_reg_2024_1774_art_16_6)]), Items).
test(adopting_the_action_plan_completes_the_duties) :-
    profile_of(credit_institution_action_plan_not_adopted, Profile),
    findall(Result, dora_rts_projects_and_development_what_if(Profile, action_plan_adopted_for_source_code_vulnerabilities_and_anomalies, true, Result), Results),
    Results == [complete].

memberd_status(StatusValues, Status) :-
    member(Status, StatusValues).

test(complete_credit_institution_is_not_incomplete, fail) :-
    dora_rts_projects_and_development_assess(complete_credit_institution, dora_rts_projects_and_development_verdict(incomplete, _)).
test(complete_credit_institution_does_not_cite_article_16_9_as_required, fail) :-
    profile_of(complete_credit_institution, Profile),
    ict_project_and_systems_development_duties_required(Profile, required(_), Citations),
    member(cite(eu_reg_2024_1774_art_16_9), Citations).
test(action_plan_not_adopted_is_not_complete, fail) :-
    dora_rts_projects_and_development_assess(credit_institution_action_plan_not_adopted, dora_rts_projects_and_development_verdict(complete, _)).
test(simplified_framework_entity_is_not_complete, fail) :-
    dora_rts_projects_and_development_assess(simplified_framework_investment_firm, dora_rts_projects_and_development_verdict(complete, _)).
test(credit_institution_counterparty_key_false_is_not_incomplete, fail) :-
    profile_of(credit_institution_counterparty_key_false, Profile),
    ict_project_and_systems_development_duties_complete(Profile, incomplete, _).
test(central_counterparty_depository_key_false_is_not_incomplete, fail) :-
    profile_of(central_counterparty_depository_key_false, Profile),
    ict_project_and_systems_development_duties_complete(Profile, incomplete, _).
test(no_user_systems_coverage_key_false_is_not_incomplete, fail) :-
    profile_of(no_user_systems_coverage_key_false, Profile),
    ict_project_and_systems_development_duties_complete(Profile, incomplete, _).
test(milestones_unsure_is_not_complete, fail) :-
    profile_of(milestones_unsure, Profile),
    ict_project_and_systems_development_duties_complete(Profile, complete, _).
test(referral_context_carries_no_provenance_item, fail) :-
    profile_of(milestones_unsure, Profile),
    ict_project_and_systems_development_duties_complete(Profile, needs_legal_review(_Reason, Context), []),
    context_has_provenance(Context).
test(abandoning_the_action_plan_is_not_complete, fail) :-
    profile_of(complete_credit_institution, Profile),
    dora_rts_projects_and_development_what_if(Profile, action_plan_adopted_for_source_code_vulnerabilities_and_anomalies, false, complete).

cp_test_names([every_subject_resolves_to_its_expected_status, every_subject_has_a_non_empty_checklist, every_query_answers_exactly_once_for_every_subject, every_status_is_in_the_status_vocabulary, the_baseline_is_resolvable, complete_credit_institution_is_complete_with_the_fixed_citations, complete_credit_institution_requires_thirty_duties, complete_credit_institution_has_none_outstanding, action_plan_not_adopted_is_incomplete, action_plan_not_adopted_is_outstanding_with_its_point, simplified_framework_entity_in_every_query, gate_not_stated_names_the_gate, central_counterparty_parties_not_involved_is_outstanding, central_counterparty_requires_thirty_one_duties, credit_institution_counterparty_key_false_is_complete, central_securities_depository_parties_not_involved_is_outstanding, central_counterparty_depository_key_false_is_complete, user_systems_not_covered_is_outstanding, user_systems_required_cite_article_16_9, no_user_systems_coverage_key_false_is_complete, trigger_not_stated_names_the_trigger, trigger_not_stated_with_coverage_performed_is_complete, milestones_unsure_is_referred_with_its_citation, referral_context_reads_with_or_without_provenance, unknown_key_is_an_input_problem, gate_given_unsure_is_wrong_type, entity_type_given_twice_is_a_duplicate_key, the_baseline_has_no_input_problem, checklist_cites_each_duty, adopting_the_action_plan_completes_the_duties]).
cp_test_fail_names([complete_credit_institution_is_not_incomplete, complete_credit_institution_does_not_cite_article_16_9_as_required, action_plan_not_adopted_is_not_complete, simplified_framework_entity_is_not_complete, credit_institution_counterparty_key_false_is_not_incomplete, central_counterparty_depository_key_false_is_not_incomplete, no_user_systems_coverage_key_false_is_not_incomplete, milestones_unsure_is_not_complete, referral_context_carries_no_provenance_item, abandoning_the_action_plan_is_not_complete]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
