% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_tlpt_identification_and_organisation_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(clausal_hof, [exclude/3]).
:- use_module(m__eu_dora_tlpt_identification_and_organisation_dora_tlpt_identification_and_organisation, [tlpt_identification_status/3, tlpt_organisation_duties_required/3, tlpt_organisation_duties_complete/3, tlpt_organisation_duties_outstanding/3, tlpt_provider_selection_status/3, tlpt_authority_reference/3, decide_dora_tlpt_identification_and_organisation/2, dora_tlpt_identification_and_organisation_status/2]).
:- use_module(m__eu_dora_tlpt_identification_and_organisation_fixtures, [dora_tlpt_identification_and_organisation_profile_for/2]).

test(the_baseline_profile_yields_exactly_one_status) :-
    dora_tlpt_identification_and_organisation_profile_for(todo_baseline_subject, Profile),
    findall(Status, dora_tlpt_identification_and_organisation_status(Profile, Status), Statuses),
    Statuses = [_].
test(the_verdict_carries_a_citation) :-
    dora_tlpt_identification_and_organisation_profile_for(todo_baseline_subject, Profile),
    decide_dora_tlpt_identification_and_organisation(Profile, dora_tlpt_identification_and_organisation_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(every_identification_row_holds_exactly_once) :-
    findall(Subject, expected_identification(Subject, _), Subjects),
    maplist(identification_matches, Subjects).
test(required_point_cites_the_paragraph_and_its_point) :-
    dora_tlpt_identification_and_organisation_profile_for(trading_venue_union_share, Profile),
    findall(Citations, tlpt_identification_status(Profile, _, Citations), [Citations]),
    clausal_msort(Citations, Sorted),
    Sorted == [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_f)].
test(left_to_assessment_cites_both_paragraphs) :-
    dora_tlpt_identification_and_organisation_profile_for(investment_firm_no_point, Profile),
    findall(Citations, tlpt_identification_status(Profile, _, Citations), [Citations]),
    clausal_msort(Citations, Sorted),
    Sorted == [cite(eu_reg_2025_1190_art_2_1), cite(eu_reg_2025_1190_art_2_2)].
test(group_answer_cites_article_2_3) :-
    dora_tlpt_identification_and_organisation_profile_for(group_entity_decision_awaited, Profile),
    findall(Citations, tlpt_identification_status(Profile, _, Citations), [Citations]),
    clausal_msort(Citations, Sorted),
    Sorted == [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_3)].
test(individual_test_requires_the_twenty_duties_in_duty_order) :-
    findall(Result - Citations, tlpt_organisation_duties_required([attribute(tlpt_form, individual)], Result, Citations), Answers),
    Answers = [required(Duties) - Citations],
    Duties == [control_team_lead_appointment, need_to_know_access_limitation, consultation_of_test_managers_before_involving_blue_team, detection_information_and_escalation_containment, secrecy_arrangements, information_to_test_managers_on_request, code_name_use, assessment_of_risks_of_testing_live_production_systems, review_of_potential_impacts_throughout_testing, risk_type_access_to_sensitive_information, risk_type_non_compliance_resulting_in_lack_of_attestation, risk_type_crisis_and_incident_escalation, risk_type_active_red_team_phase, risk_type_blue_team_activity, risk_type_incomplete_restoration_of_systems, management_of_tlpt_risks, restoration_procedures_by_testers_and_threat_intelligence_provider, additional_restoration_procedures_by_testers, prohibited_activities_not_performed, record_of_provider_documentation],
    clausal_msort(Citations, Sorted),
    Sorted == [cite(eu_reg_2025_1190_art_4_1), cite(eu_reg_2025_1190_art_4_2), cite(eu_reg_2025_1190_art_4_2_a), cite(eu_reg_2025_1190_art_4_2_b), cite(eu_reg_2025_1190_art_4_2_c), cite(eu_reg_2025_1190_art_4_2_d), cite(eu_reg_2025_1190_art_4_2_e), cite(eu_reg_2025_1190_art_4_2_f), cite(eu_reg_2025_1190_art_5_1), cite(eu_reg_2025_1190_art_5_2), cite(eu_reg_2025_1190_art_5_2_a), cite(eu_reg_2025_1190_art_5_2_b), cite(eu_reg_2025_1190_art_5_2_c), cite(eu_reg_2025_1190_art_5_2_d), cite(eu_reg_2025_1190_art_5_2_e), cite(eu_reg_2025_1190_art_5_2_f), cite(eu_reg_2025_1190_art_7_1), cite(eu_reg_2025_1190_art_7_1_g), cite(eu_reg_2025_1190_art_7_1_h), cite(eu_reg_2025_1190_art_7_1_i), cite(eu_reg_2025_1190_art_7_2)].
test(every_complete_row_holds_exactly_once) :-
    findall(Subject, expected_complete(Subject, _), Subjects),
    maplist(complete_matches, Subjects).
test(complete_cites_the_nine_duty_paragraphs) :-
    dora_tlpt_identification_and_organisation_profile_for(individual_test_control_team_lead_not_appointed, Profile),
    findall(Citations, tlpt_organisation_duties_complete(Profile, _, Citations), [Citations]),
    clausal_msort(Citations, Sorted),
    Sorted == [cite(eu_reg_2025_1190_art_4_1), cite(eu_reg_2025_1190_art_4_2), cite(eu_reg_2025_1190_art_5_1), cite(eu_reg_2025_1190_art_5_2), cite(eu_reg_2025_1190_art_6_1), cite(eu_reg_2025_1190_art_6_2), cite(eu_reg_2025_1190_art_7_1), cite(eu_reg_2025_1190_art_7_2), cite(eu_reg_2025_1190_art_8_1)].
test(unsure_duty_is_referred_with_its_pairs) :-
    dora_tlpt_identification_and_organisation_profile_for(individual_test_control_team_lead_unsure, Profile),
    findall(Result - Citations, tlpt_organisation_duties_complete(Profile, Result, Citations), Answers),
    Answers = [needs_legal_review(open_textured(control_team_lead_appointed, cite(eu_reg_2025_1190_art_4_1)), [inputs_relied_on(Pairs)]) - []],
    Pairs = [tlpt_form - individual, control_team_lead_appointed - unsure|_],
    length(Pairs, 21).
test(outstanding_none_for_a_completed_test) :-
    dora_tlpt_identification_and_organisation_profile_for(joint_test_decided_otherwise_step_not_followed, Profile),
    findall(Result, tlpt_organisation_duties_outstanding(Profile, Result, _), Results),
    Results == [none_outstanding].
test(outstanding_names_the_failed_duty_only) :-
    dora_tlpt_identification_and_organisation_profile_for(individual_test_control_team_lead_not_appointed, Profile),
    findall(Result - Citations, tlpt_organisation_duties_outstanding(Profile, Result, Citations), Answers),
    Answers == [outstanding([control_team_lead_appointment]) - [cite(eu_reg_2025_1190_art_4_1)]].
test(selection_met_at_the_minimum_counts) :-
    dora_tlpt_identification_and_organisation_profile_for(external_testers_selection_met, Profile),
    findall(Result - Citations, tlpt_provider_selection_status(Profile, Result, Citations), Answers),
    Answers == [selection_requirements_met - [cite(eu_reg_2025_1190_art_7_1), cite(eu_reg_2025_1190_art_7_2)]].
test(unmet_requirements_listed_in_selection_order) :-
    dora_tlpt_identification_and_organisation_profile_for(red_team_manager_experience_below_minimum, Base),
    set_key(Base, external_testers_references_number, 4, Profile),
    findall(Result, tlpt_provider_selection_status(Profile, Result, _), Results),
    Results == [selection_requirements_not_met([selection_point_d, selection_point_f_i])].
test(unsure_requirement_without_exception_is_referred) :-
    dora_tlpt_identification_and_organisation_profile_for(threat_intelligence_knowledge_unsure_without_exception, Profile),
    findall(Result, tlpt_provider_selection_status(Profile, Result, _), Results),
    Results = [needs_legal_review(open_textured(threat_intelligence_staff_displays_appropriate_knowledge_and_skills, cite(eu_reg_2025_1190_art_7_1)), [inputs_relied_on(Pairs)])],
    Pairs = [external_testers_used - false|_],
    member(threat_intelligence_staff_displays_appropriate_knowledge_and_skills - unsure, Pairs),
    member(exceptional_circumstances_for_contracting - false, Pairs).
test(unsure_requirement_asks_the_missing_exception_key_first) :-
    dora_tlpt_identification_and_organisation_profile_for(threat_intelligence_knowledge_unsure, Profile),
    findall(Result, tlpt_provider_selection_status(Profile, Result, _), Results),
    Results == [indeterminate([exceptional_circumstances_for_contracting])].
test(every_authority_row_holds_exactly_once) :-
    findall(Subject, expected_authority(Subject, _), Subjects),
    maplist(authority_matches, Subjects).

expected_identification(credit_institution_systemic, shall_be_required_to_perform_tlpt(point_a)).
expected_identification(credit_institution_not_systemic, left_to_assessment_under_article_2_1).
expected_identification(payment_institution_above_limit, shall_be_required_to_perform_tlpt(point_b)).
expected_identification(payment_institution_at_limit, left_to_assessment_under_article_2_1).
expected_identification(electronic_money_institution_mixed_measures, shall_be_required_to_perform_tlpt(point_c)).
expected_identification(electronic_money_institution_at_limit, left_to_assessment_under_article_2_1).
expected_identification(central_securities_depository_listed, shall_be_required_to_perform_tlpt(point_d)).
expected_identification(central_counterparty_assessment_justified, shall_be_required_to_perform_tlpt(point_e)).
expected_identification(central_counterparty_assessment_not_justified, tlpt_not_justified_on_assessment).
expected_identification(trading_venue_union_share, shall_be_required_to_perform_tlpt(point_f)).
expected_identification(trading_venue_without_electronic_system, left_to_assessment_under_article_2_1).
expected_identification(life_insurer_above_asset_share, shall_be_required_to_perform_tlpt(point_g)).
expected_identification(life_insurer_at_asset_share, left_to_assessment_under_article_2_1).
expected_identification(non_life_insurer_above_provisions, shall_be_required_to_perform_tlpt(point_g)).
expected_identification(non_life_insurer_at_provisions, left_to_assessment_under_article_2_1).
expected_identification(reinsurer_above_ten_percent, shall_be_required_to_perform_tlpt(point_g)).
expected_identification(reinsurer_at_ten_percent, left_to_assessment_under_article_2_1).
expected_identification(reinsurer_sector_zero, shall_be_required_to_perform_tlpt(point_g)).
expected_identification(reinsurer_at_subset_premium, left_to_assessment_under_article_2_1).
expected_identification(group_entity_individual_requirement_relevant, shall_be_required_to_perform_tlpt(point_e)).
expected_identification(group_entity_individual_requirement_not_relevant, individual_requirement_not_relevant).
expected_identification(group_entity_decision_awaited, individual_requirement_awaits_decision).
expected_identification(investment_firm_no_point, left_to_assessment_under_article_2_1).
expected_identification(exempted_payment_institution_no_point, left_to_assessment_under_article_2_1).
expected_identification(entity_type_missing, indeterminate([dora_entity_type])).
expected_identification(payment_institution_second_year_missing, indeterminate([payment_transactions_total_value_eur_second_preceding_calendar_year])).
expected_identification(central_securities_depository_assessment_missing, indeterminate([tlpt_authority_assessment_indicates_tlpt_not_justified])).
expected_identification(central_counterparty_group_fact_missing, indeterminate([several_group_entities_meet_article_2_2_criteria])).
expected_identification(group_entity_decision_missing, indeterminate([tlpt_authorities_decision_on_individual_requirement])).
expected_identification(central_counterparty_fully_compliant, shall_be_required_to_perform_tlpt(point_e)).
expected_identification(unknown_key_profile, input_problems([unknown_key(financial_entity_is_microenterprise)])).
expected_identification(float_figure_profile, input_problems([wrong_type(gross_written_premium_eur)])).
expected_identification(duplicate_key_profile, input_problems([duplicate_key(tlpt_form)])).

identification_matches(Subject) :-
    expected_identification(Subject, Expected),
    dora_tlpt_identification_and_organisation_profile_for(Subject, Profile),
    findall(Result, tlpt_identification_status(Profile, Result, _), Results),
    Results == [Expected].

expected_complete(individual_test_all_duties_performed, complete).
expected_complete(individual_test_control_team_lead_not_appointed, incomplete).
expected_complete(pooled_test_designated_entity_all_performed, complete).
expected_complete(joint_test_decided_otherwise_step_not_followed, complete).
expected_complete(joint_test_not_decided_otherwise_step_not_followed, incomplete).
expected_complete(central_counterparty_fully_compliant, complete).

complete_matches(Subject) :-
    expected_complete(Subject, Expected),
    dora_tlpt_identification_and_organisation_profile_for(Subject, Profile),
    findall(Result, tlpt_organisation_duties_complete(Profile, Result, _), Results),
    Results == [Expected].

set_key(Profile, KeyAtom, Value, Updated) :-
    exclude(has_key(KeyAtom), Profile, KeptAttributes),
    append(KeptAttributes, [attribute(KeyAtom, Value)], Updated).

has_key(KeyAtom, attribute(ElementKey, _)) :-
    ElementKey == KeyAtom.

expected_authority(individual_test_all_duties_performed, tlpt_authority_of_the_financial_entity).
expected_authority(pooled_test_designated_entity_all_performed, lead_tlpt_authority).
expected_authority(joint_test_decided_otherwise_step_not_followed, tlpt_authority_of_the_financial_entity).
expected_authority(joint_test_not_decided_otherwise_step_not_followed, indeterminate([several_tlpt_authorities_involved])).
expected_authority(central_counterparty_fully_compliant, tlpt_authority_of_the_financial_entity).

authority_matches(Subject) :-
    expected_authority(Subject, Expected),
    dora_tlpt_identification_and_organisation_profile_for(Subject, Profile),
    findall(Result, tlpt_authority_reference(Profile, Result, _), Results),
    Results == [Expected].

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, every_identification_row_holds_exactly_once, required_point_cites_the_paragraph_and_its_point, left_to_assessment_cites_both_paragraphs, group_answer_cites_article_2_3, individual_test_requires_the_twenty_duties_in_duty_order, every_complete_row_holds_exactly_once, complete_cites_the_nine_duty_paragraphs, unsure_duty_is_referred_with_its_pairs, outstanding_none_for_a_completed_test, outstanding_names_the_failed_duty_only, selection_met_at_the_minimum_counts, unmet_requirements_listed_in_selection_order, unsure_requirement_without_exception_is_referred, unsure_requirement_asks_the_missing_exception_key_first, every_authority_row_holds_exactly_once]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
