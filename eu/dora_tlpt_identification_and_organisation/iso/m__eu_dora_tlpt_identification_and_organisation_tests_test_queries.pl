% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_tlpt_identification_and_organisation_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_tlpt_identification_and_organisation_queries, [dora_tlpt_identification_and_organisation_profile_keys/1, dora_tlpt_identification_and_organisation_what_if/4, tlpt_not_justified_on_assessment/0, individual_requirement_not_relevant/0, individual_requirement_awaits_decision/0, left_to_assessment_under_article_2_1/0, complete/0, incomplete/0, none_outstanding/0, selection_requirements_met/0, lead_tlpt_authority/0, tlpt_authority_of_the_financial_entity/0]).
:- use_module(m__eu_dora_tlpt_identification_and_organisation_kernel, [dora_tlpt_identification_and_organisation_input_problems/2]).
:- use_module(m__eu_dora_tlpt_identification_and_organisation_fixtures, [dora_tlpt_identification_and_organisation_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    dora_tlpt_identification_and_organisation_profile_keys(ProfileKeys),
    ProfileKeys == [dora_entity_type, credit_institution_is_or_is_part_of_g_sii_or_o_sii, payment_transactions_total_value_eur_first_preceding_calendar_year, payment_transactions_total_value_eur_second_preceding_calendar_year, outstanding_electronic_money_eur_first_preceding_calendar_year, outstanding_electronic_money_eur_second_preceding_calendar_year, trading_venue_has_electronic_trading_system, trading_venue_has_highest_national_turnover_share_in_both_preceding_years, trading_venue_union_turnover_share_exceeds_5_percent_in_both_preceding_years, insurance_undertaking_activities, gross_written_premium_eur, technical_provisions_eur, total_assets_eur, member_state_insurance_sector_total_assets_eur, tlpt_authority_assessment_indicates_tlpt_not_justified, several_group_entities_meet_article_2_2_criteria, tlpt_authorities_decision_on_individual_requirement, tlpt_form, financial_entity_is_designated_entity_for_pooled_or_joint_tlpt, lead_tlpt_authority_decided_otherwise_on_following_each_step, external_testers_used, several_tlpt_authorities_involved, control_team_lead_appointed, measures_ensure_access_to_tlpt_information_limited_on_need_to_know_basis, measures_ensure_control_team_consults_test_managers_before_involving_blue_team, measures_ensure_control_team_informed_of_detection_and_contains_escalation, measures_ensure_secrecy_arrangements_in_place, measures_ensure_control_team_provides_information_to_test_managers_on_request, measures_ensure_tlpt_referred_to_by_code_name_where_possible, risks_of_testing_live_production_systems_assessed, potential_impacts_reviewed_throughout_testing, risk_type_taken_into_account_access_to_sensitive_information, risk_type_taken_into_account_non_compliance_resulting_in_lack_of_attestation, risk_type_taken_into_account_crisis_and_incident_escalation, risk_type_taken_into_account_active_red_team_phase, risk_type_taken_into_account_blue_team_activity, risk_type_taken_into_account_incomplete_restoration_of_systems, own_risk_assessment_conducted, own_risk_management_measures_established, risks_of_involving_multiple_financial_entities_assessed, control_team_cooperates_with_control_team_of_designated_financial_entity, measures_taken_to_manage_tlpt_risks, restoration_procedures_by_testers_and_threat_intelligence_provider_ensured, additional_restoration_procedures_by_testers_ensured, prohibited_activities_not_performed_ensured, record_of_provider_documentation_kept, each_step_of_articles_9_to_15_followed, threat_intelligence_provider_provided_curriculum_vitae_and_appropriate_certifications, external_testers_provided_curriculum_vitae_and_appropriate_certifications, threat_intelligence_provider_covered_by_professional_indemnity_insurance, external_testers_covered_by_professional_indemnity_insurance, threat_intelligence_provider_references_number, external_testers_references_number, threat_intelligence_manager_experience_years, threat_intelligence_additional_members_with_at_least_two_years_experience_number, threat_intelligence_staff_displays_appropriate_knowledge_and_skills, threat_intelligence_staff_combined_previous_assignments_number, threat_intelligence_staff_performs_no_blue_team_tasks_or_conflicting_services, threat_intelligence_staff_separated_from_and_not_reporting_to_external_testers_staff, red_team_manager_experience_years, red_team_additional_testers_with_at_least_two_years_experience_number, red_team_displays_appropriate_knowledge_and_skills, red_team_combined_previous_assignments_number, red_team_not_employed_by_or_serving_threat_intelligence_provider_performing_blue_team_tasks, red_team_separated_from_threat_intelligence_staff_of_same_provider, exceptional_circumstances_for_contracting, appropriate_risk_mitigation_measures_adopted, risk_mitigation_measures_recorded].
test(profile_keys_number_sixty_eight) :-
    dora_tlpt_identification_and_organisation_profile_keys(ProfileKeys),
    length(ProfileKeys, 68),
    sort(ProfileKeys, DistinctKeys),
    length(DistinctKeys, 68).
test(the_reexported_input_check_names_an_unknown_key) :-
    dora_tlpt_identification_and_organisation_profile_for(unknown_key_profile, Profile),
    dora_tlpt_identification_and_organisation_input_problems(Profile, [unknown_key(financial_entity_is_microenterprise)]).
test(the_reexported_input_check_accepts_a_fixture) :-
    dora_tlpt_identification_and_organisation_profile_for(central_counterparty_fully_compliant, Profile),
    dora_tlpt_identification_and_organisation_input_problems(Profile, []).
test(what_if_makes_a_credit_institution_systemic) :-
    dora_tlpt_identification_and_organisation_profile_for(credit_institution_not_systemic, Profile),
    dora_tlpt_identification_and_organisation_what_if(Profile, credit_institution_is_or_is_part_of_g_sii_or_o_sii, true, shall_be_required_to_perform_tlpt(point_a)).
test(what_if_answers_exactly_once) :-
    dora_tlpt_identification_and_organisation_profile_for(credit_institution_not_systemic, Profile),
    findall(NewStatus, dora_tlpt_identification_and_organisation_what_if(Profile, credit_institution_is_or_is_part_of_g_sii_or_o_sii, true, NewStatus), Statuses),
    Statuses == [shall_be_required_to_perform_tlpt(point_a)].
test(what_if_changes_the_type_to_one_with_no_point) :-
    dora_tlpt_identification_and_organisation_profile_for(credit_institution_systemic, Profile),
    dora_tlpt_identification_and_organisation_what_if(Profile, dora_entity_type, investment_firm, left_to_assessment_under_article_2_1).
test(what_if_applies_the_unless_words) :-
    dora_tlpt_identification_and_organisation_profile_for(credit_institution_systemic, Profile),
    dora_tlpt_identification_and_organisation_what_if(Profile, tlpt_authority_assessment_indicates_tlpt_not_justified, true, tlpt_not_justified_on_assessment).
test(what_if_with_a_value_outside_its_type_is_an_input_problem) :-
    dora_tlpt_identification_and_organisation_profile_for(credit_institution_systemic, Profile),
    dora_tlpt_identification_and_organisation_what_if(Profile, dora_entity_type, bank, input_problems([wrong_type(dora_entity_type)])).
test(what_if_replaces_a_duplicated_key_once) :-
    dora_tlpt_identification_and_organisation_profile_for(duplicate_key_profile, Profile),
    dora_tlpt_identification_and_organisation_what_if(Profile, tlpt_form, joint, indeterminate([dora_entity_type])).
test(the_result_atoms_are_defined) :-
    tlpt_not_justified_on_assessment,
    individual_requirement_not_relevant,
    individual_requirement_awaits_decision,
    left_to_assessment_under_article_2_1,
    complete,
    incomplete,
    none_outstanding,
    selection_requirements_met,
    lead_tlpt_authority,
    tlpt_authority_of_the_financial_entity.
test(the_result_constructors_build_and_destructure) :-
    Required = required([control_team_lead_appointment]),
    Required = required([FirstDuty]),
    FirstDuty == control_team_lead_appointment,
    Referral = needs_legal_review(open_textured(control_team_lead_appointed, cite(eu_reg_2025_1190_art_4_1)), [inputs_relied_on([])]),
    Referral = needs_legal_review(open_textured(ReferredKey, _), _),
    ReferredKey == control_team_lead_appointed,
    Problems = input_problems([duplicate_key(tlpt_form)]),
    Problems = input_problems([duplicate_key(ProblemKey)]),
    ProblemKey == tlpt_form.

cp_test_names([profile_keys_are_the_contract_keys, profile_keys_number_sixty_eight, the_reexported_input_check_names_an_unknown_key, the_reexported_input_check_accepts_a_fixture, what_if_makes_a_credit_institution_systemic, what_if_answers_exactly_once, what_if_changes_the_type_to_one_with_no_point, what_if_applies_the_unless_words, what_if_with_a_value_outside_its_type_is_an_input_problem, what_if_replaces_a_duplicated_key_once, the_result_atoms_are_defined, the_result_constructors_build_and_destructure]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
