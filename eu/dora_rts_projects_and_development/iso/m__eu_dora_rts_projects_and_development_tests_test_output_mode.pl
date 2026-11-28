% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_projects_and_development_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2, subtract/3, clausal_msort/2]).
:- use_module(m__eu_dora_rts_projects_and_development_dora_rts_projects_and_development, [ict_project_and_systems_development_duties_required/3, ict_project_and_systems_development_duties_complete/3, ict_project_and_systems_development_duties_outstanding/3, decide_dora_rts_projects_and_development/2, dora_rts_projects_and_development_status/2]).
:- use_module(m__eu_dora_rts_projects_and_development_fixtures, [dora_rts_projects_and_development_profile_for/2]).

subject_profile(Subject, Profile) :-
    dora_rts_projects_and_development_profile_for(Subject, Profile).

all_duties([ict_project_management_policy, elements_for_effective_project_management, ict_project_objectives, ict_project_governance, ict_project_planning, ict_project_risk_assessment, relevant_milestones, change_management_requirements, testing_and_approval_of_requirements, business_information_and_expertise, reporting_of_projects_to_management_body, individual_or_aggregated_reporting, periodic_and_event_driven_reporting, acquisition_development_and_maintenance_policy, security_practices_and_methodologies, identification_of_technical_specifications, identification_and_approval_of_security_requirements, measures_against_alteration_and_manipulation, testing_and_approval_procedure, commensurate_testing_verifying_adequacy, central_counterparty_parties_in_testing, central_securities_depository_parties_in_testing, static_and_dynamic_source_code_reviews, security_testing_of_internet_exposed_systems, analysis_of_source_code_vulnerabilities, action_plan_for_vulnerabilities, monitoring_of_action_plan, security_testing_of_software_packages, only_masked_data_in_non_production, protection_of_data_in_non_production, source_code_integrity_controls, analysis_of_third_party_and_open_source_code, user_developed_systems_covered]).

fixed_citations([cite(eu_reg_2024_1774_art_15_1), cite(eu_reg_2024_1774_art_15_2), cite(eu_reg_2024_1774_art_15_3), cite(eu_reg_2024_1774_art_15_4), cite(eu_reg_2024_1774_art_15_5), cite(eu_reg_2024_1774_art_16_1), cite(eu_reg_2024_1774_art_16_2), cite(eu_reg_2024_1774_art_16_3), cite(eu_reg_2024_1774_art_16_4), cite(eu_reg_2024_1774_art_16_5), cite(eu_reg_2024_1774_art_16_6), cite(eu_reg_2024_1774_art_16_7), cite(eu_reg_2024_1774_art_16_8), cite(eu_reg_2024_1774_art_16_9)]).

same_set(Left, Right) :-
    clausal_msort(Left, Sorted),
    clausal_msort(Right, Sorted).

test(the_baseline_profile_yields_exactly_one_status) :-
    subject_profile(complete_credit_institution, Profile),
    findall(Status, dora_rts_projects_and_development_status(Profile, Status), Statuses),
    Statuses == [complete].
test(the_verdict_carries_a_citation) :-
    subject_profile(complete_credit_institution, Profile),
    decide_dora_rts_projects_and_development(Profile, dora_rts_projects_and_development_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(complete_cites_the_fourteen_paragraphs) :-
    subject_profile(complete_credit_institution, Profile),
    findall(Result - Citations, ict_project_and_systems_development_duties_complete(Profile, Result, Citations), [complete - Citations]),
    fixed_citations(Fixed),
    same_set(Citations, Fixed).
test(incomplete_cites_the_fourteen_paragraphs) :-
    subject_profile(credit_institution_action_plan_not_adopted, Profile),
    findall(Result - Citations, ict_project_and_systems_development_duties_complete(Profile, Result, Citations), [incomplete - Citations]),
    fixed_citations(Fixed),
    same_set(Citations, Fixed).
test(none_outstanding_cites_the_fourteen_paragraphs) :-
    subject_profile(complete_credit_institution, Profile),
    findall(Result - Citations, ict_project_and_systems_development_duties_outstanding(Profile, Result, Citations), [none_outstanding - Citations]),
    fixed_citations(Fixed),
    same_set(Citations, Fixed).
test(required_lists_thirty_duties_in_duty_order) :-
    subject_profile(complete_credit_institution, Profile),
    findall(Result, ict_project_and_systems_development_duties_required(Profile, Result, _), [required(Duties)]),
    all_duties(All),
    subtract(All, [central_counterparty_parties_in_testing, central_securities_depository_parties_in_testing, user_developed_systems_covered], Expected),
    Duties == Expected.
test(required_cites_the_thirteen_paragraphs_of_its_duties) :-
    subject_profile(complete_credit_institution, Profile),
    findall(Citations, ict_project_and_systems_development_duties_required(Profile, _, Citations), [Citations]),
    fixed_citations(Fixed),
    subtract(Fixed, [cite(eu_reg_2024_1774_art_16_9)], Expected),
    same_set(Citations, Expected).
test(required_for_a_central_counterparty_adds_its_duty_in_place) :-
    subject_profile(central_counterparty_parties_not_involved, Profile),
    findall(Result, ict_project_and_systems_development_duties_required(Profile, Result, _), [required(Duties)]),
    all_duties(All),
    subtract(All, [central_securities_depository_parties_in_testing, user_developed_systems_covered], Expected),
    Duties == Expected.
test(required_for_a_depository_adds_its_duty_in_place) :-
    subject_profile(central_securities_depository_parties_not_involved, Profile),
    findall(Result, ict_project_and_systems_development_duties_required(Profile, Result, _), [required(Duties)]),
    all_duties(All),
    subtract(All, [central_counterparty_parties_in_testing, user_developed_systems_covered], Expected),
    Duties == Expected.
test(required_with_user_systems_adds_coverage_and_its_paragraph) :-
    subject_profile(user_systems_not_covered, Profile),
    findall(Result - Citations, ict_project_and_systems_development_duties_required(Profile, Result, Citations), [required(Duties) - Citations]),
    length(Duties, 31),
    last(Duties, user_developed_systems_covered),
    fixed_citations(Fixed),
    same_set(Citations, Fixed).
test(outstanding_names_the_action_plan_with_its_point) :-
    subject_profile(credit_institution_action_plan_not_adopted, Profile),
    findall(Result - Citations, ict_project_and_systems_development_duties_outstanding(Profile, Result, Citations), Answers),
    Answers == [outstanding([action_plan_for_vulnerabilities]) - [cite(eu_reg_2024_1774_art_16_3_b)]].
test(outstanding_names_the_counterparty_duty) :-
    subject_profile(central_counterparty_parties_not_involved, Profile),
    findall(Result - Citations, ict_project_and_systems_development_duties_outstanding(Profile, Result, Citations), Answers),
    Answers == [outstanding([central_counterparty_parties_in_testing]) - [cite(eu_reg_2024_1774_art_16_2)]].
test(outstanding_names_the_user_systems_duty) :-
    subject_profile(user_systems_not_covered, Profile),
    findall(Result - Citations, ict_project_and_systems_development_duties_outstanding(Profile, Result, Citations), Answers),
    Answers == [outstanding([user_developed_systems_covered]) - [cite(eu_reg_2024_1774_art_16_9)]].
test(gate_true_answers_every_query_alike) :-
    subject_profile(simplified_framework_investment_firm, Profile),
    findall(Result - Citations, ict_project_and_systems_development_duties_required(Profile, Result, Citations), RequiredAnswers),
    findall(Result - Citations, ict_project_and_systems_development_duties_complete(Profile, Result, Citations), CompleteAnswers),
    findall(Result - Citations, ict_project_and_systems_development_duties_outstanding(Profile, Result, Citations), OutstandingAnswers),
    RequiredAnswers == [simplified_framework_entity - [cite(eu_reg_2022_2554_art_16_1)]],
    CompleteAnswers == RequiredAnswers,
    OutstandingAnswers == RequiredAnswers.
test(gate_absent_is_named_by_every_query) :-
    subject_profile(gate_not_stated, Profile),
    findall(Result - Citations, ict_project_and_systems_development_duties_complete(Profile, Result, Citations), Answers),
    Answers == [indeterminate([financial_entity_is_article_16_1_entity]) - []].
test(complete_names_the_unstated_trigger) :-
    subject_profile(user_systems_trigger_not_stated, Profile),
    findall(Result - Citations, ict_project_and_systems_development_duties_complete(Profile, Result, Citations), Answers),
    Answers == [indeterminate([has_ict_systems_developed_or_managed_outside_ict_function]) - []].
test(outstanding_names_the_unstated_trigger) :-
    subject_profile(user_systems_trigger_not_stated, Profile),
    findall(Result - Citations, ict_project_and_systems_development_duties_outstanding(Profile, Result, Citations), Answers),
    Answers == [indeterminate([has_ict_systems_developed_or_managed_outside_ict_function]) - []].
test(referral_pairs_are_every_present_pair_in_root_order) :-
    subject_profile(milestones_unsure, Profile),
    findall(Result - Citations, ict_project_and_systems_development_duties_complete(Profile, Result, Citations), [needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]) - []]),
    Key == project_policy_contains_relevant_milestones,
    Citation == cite(eu_reg_2024_1774_art_15_3_e),
    length(Pairs, 36),
    Pairs = [financial_entity_is_article_16_1_entity - false, dora_entity_type - credit_institution|_],
    member(project_policy_contains_relevant_milestones - unsure, Pairs).

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, complete_cites_the_fourteen_paragraphs, incomplete_cites_the_fourteen_paragraphs, none_outstanding_cites_the_fourteen_paragraphs, required_lists_thirty_duties_in_duty_order, required_cites_the_thirteen_paragraphs_of_its_duties, required_for_a_central_counterparty_adds_its_duty_in_place, required_for_a_depository_adds_its_duty_in_place, required_with_user_systems_adds_coverage_and_its_paragraph, outstanding_names_the_action_plan_with_its_point, outstanding_names_the_counterparty_duty, outstanding_names_the_user_systems_duty, gate_true_answers_every_query_alike, gate_absent_is_named_by_every_query, complete_names_the_unstated_trigger, outstanding_names_the_unstated_trigger, referral_pairs_are_every_present_pair_in_root_order]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
