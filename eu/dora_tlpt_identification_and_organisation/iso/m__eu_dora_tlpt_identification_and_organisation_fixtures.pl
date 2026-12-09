% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_tlpt_identification_and_organisation_fixtures, [dora_tlpt_identification_and_organisation_subject/1, dora_tlpt_identification_and_organisation_profile_for/2, dora_tlpt_identification_and_organisation_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_tlpt_identification_and_organisation_dora_tlpt_identification_and_organisation, [decide_dora_tlpt_identification_and_organisation/2]).

dora_tlpt_identification_and_organisation_subject(credit_institution_systemic).
dora_tlpt_identification_and_organisation_subject(credit_institution_not_systemic).
dora_tlpt_identification_and_organisation_subject(payment_institution_above_limit).
dora_tlpt_identification_and_organisation_subject(payment_institution_at_limit).
dora_tlpt_identification_and_organisation_subject(electronic_money_institution_mixed_measures).
dora_tlpt_identification_and_organisation_subject(electronic_money_institution_at_limit).
dora_tlpt_identification_and_organisation_subject(central_securities_depository_listed).
dora_tlpt_identification_and_organisation_subject(central_counterparty_assessment_justified).
dora_tlpt_identification_and_organisation_subject(central_counterparty_assessment_not_justified).
dora_tlpt_identification_and_organisation_subject(trading_venue_union_share).
dora_tlpt_identification_and_organisation_subject(trading_venue_without_electronic_system).
dora_tlpt_identification_and_organisation_subject(life_insurer_above_asset_share).
dora_tlpt_identification_and_organisation_subject(life_insurer_at_asset_share).
dora_tlpt_identification_and_organisation_subject(non_life_insurer_above_provisions).
dora_tlpt_identification_and_organisation_subject(non_life_insurer_at_provisions).
dora_tlpt_identification_and_organisation_subject(reinsurer_above_ten_percent).
dora_tlpt_identification_and_organisation_subject(reinsurer_at_ten_percent).
dora_tlpt_identification_and_organisation_subject(reinsurer_sector_zero).
dora_tlpt_identification_and_organisation_subject(reinsurer_at_subset_premium).
dora_tlpt_identification_and_organisation_subject(group_entity_individual_requirement_relevant).
dora_tlpt_identification_and_organisation_subject(group_entity_individual_requirement_not_relevant).
dora_tlpt_identification_and_organisation_subject(group_entity_decision_awaited).
dora_tlpt_identification_and_organisation_subject(investment_firm_no_point).
dora_tlpt_identification_and_organisation_subject(exempted_payment_institution_no_point).
dora_tlpt_identification_and_organisation_subject(entity_type_missing).
dora_tlpt_identification_and_organisation_subject(payment_institution_second_year_missing).
dora_tlpt_identification_and_organisation_subject(central_securities_depository_assessment_missing).
dora_tlpt_identification_and_organisation_subject(central_counterparty_group_fact_missing).
dora_tlpt_identification_and_organisation_subject(group_entity_decision_missing).
dora_tlpt_identification_and_organisation_subject(individual_test_all_duties_performed).
dora_tlpt_identification_and_organisation_subject(individual_test_control_team_lead_not_appointed).
dora_tlpt_identification_and_organisation_subject(individual_test_control_team_lead_unsure).
dora_tlpt_identification_and_organisation_subject(pooled_test_designated_entity_all_performed).
dora_tlpt_identification_and_organisation_subject(joint_test_decided_otherwise_step_not_followed).
dora_tlpt_identification_and_organisation_subject(joint_test_not_decided_otherwise_step_not_followed).
dora_tlpt_identification_and_organisation_subject(threat_intelligence_only_selection_met).
dora_tlpt_identification_and_organisation_subject(threat_intelligence_references_below_minimum).
dora_tlpt_identification_and_organisation_subject(threat_intelligence_references_below_minimum_with_exception).
dora_tlpt_identification_and_organisation_subject(external_testers_selection_met).
dora_tlpt_identification_and_organisation_subject(red_team_manager_experience_below_minimum).
dora_tlpt_identification_and_organisation_subject(threat_intelligence_knowledge_unsure).
dora_tlpt_identification_and_organisation_subject(threat_intelligence_knowledge_unsure_without_exception).
dora_tlpt_identification_and_organisation_subject(central_counterparty_fully_compliant).
dora_tlpt_identification_and_organisation_subject(unknown_key_profile).
dora_tlpt_identification_and_organisation_subject(float_figure_profile).
dora_tlpt_identification_and_organisation_subject(duplicate_key_profile).

dora_tlpt_identification_and_organisation_profile_for(credit_institution_systemic, Profile) :-
    listed_entity([attribute(dora_entity_type, credit_institution), attribute(credit_institution_is_or_is_part_of_g_sii_or_o_sii, true)], Profile).
dora_tlpt_identification_and_organisation_profile_for(credit_institution_not_systemic, Profile) :-
    listed_entity([attribute(dora_entity_type, credit_institution), attribute(credit_institution_is_or_is_part_of_g_sii_or_o_sii, false)], Profile).
dora_tlpt_identification_and_organisation_profile_for(payment_institution_above_limit, Profile) :-
    listed_entity([attribute(dora_entity_type, payment_institution), attribute(payment_transactions_total_value_eur_first_preceding_calendar_year, 150000000001), attribute(payment_transactions_total_value_eur_second_preceding_calendar_year, 150000000001)], Profile).
dora_tlpt_identification_and_organisation_profile_for(payment_institution_at_limit, Profile) :-
    listed_entity([attribute(dora_entity_type, payment_institution), attribute(payment_transactions_total_value_eur_first_preceding_calendar_year, 150000000001), attribute(payment_transactions_total_value_eur_second_preceding_calendar_year, 150000000000)], Profile).
dora_tlpt_identification_and_organisation_profile_for(electronic_money_institution_mixed_measures, Profile) :-
    listed_entity([attribute(dora_entity_type, electronic_money_institution), attribute(payment_transactions_total_value_eur_first_preceding_calendar_year, 150000000001), attribute(payment_transactions_total_value_eur_second_preceding_calendar_year, 0), attribute(outstanding_electronic_money_eur_first_preceding_calendar_year, 0), attribute(outstanding_electronic_money_eur_second_preceding_calendar_year, 40000000001)], Profile).
dora_tlpt_identification_and_organisation_profile_for(electronic_money_institution_at_limit, Profile) :-
    listed_entity([attribute(dora_entity_type, electronic_money_institution), attribute(payment_transactions_total_value_eur_first_preceding_calendar_year, 150000000001), attribute(payment_transactions_total_value_eur_second_preceding_calendar_year, 150000000000), attribute(outstanding_electronic_money_eur_first_preceding_calendar_year, 0), attribute(outstanding_electronic_money_eur_second_preceding_calendar_year, 40000000000)], Profile).
dora_tlpt_identification_and_organisation_profile_for(central_securities_depository_listed, Profile) :-
    listed_entity([attribute(dora_entity_type, central_securities_depository)], Profile).
dora_tlpt_identification_and_organisation_profile_for(central_counterparty_assessment_justified, Profile) :-
    listed_entity([attribute(dora_entity_type, central_counterparty)], Profile).
dora_tlpt_identification_and_organisation_profile_for(central_counterparty_assessment_not_justified, [attribute(dora_entity_type, central_counterparty), attribute(tlpt_authority_assessment_indicates_tlpt_not_justified, true), attribute(several_group_entities_meet_article_2_2_criteria, false)]).
dora_tlpt_identification_and_organisation_profile_for(trading_venue_union_share, Profile) :-
    listed_entity([attribute(dora_entity_type, trading_venue), attribute(trading_venue_has_electronic_trading_system, true), attribute(trading_venue_has_highest_national_turnover_share_in_both_preceding_years, false), attribute(trading_venue_union_turnover_share_exceeds_5_percent_in_both_preceding_years, true)], Profile).
dora_tlpt_identification_and_organisation_profile_for(trading_venue_without_electronic_system, Profile) :-
    listed_entity([attribute(dora_entity_type, trading_venue), attribute(trading_venue_has_electronic_trading_system, false), attribute(trading_venue_has_highest_national_turnover_share_in_both_preceding_years, true), attribute(trading_venue_union_turnover_share_exceeds_5_percent_in_both_preceding_years, true)], Profile).
dora_tlpt_identification_and_organisation_profile_for(life_insurer_above_asset_share, Profile) :-
    listed_entity([attribute(dora_entity_type, insurance_undertaking), attribute(insurance_undertaking_activities, life_only), attribute(gross_written_premium_eur, 3000000001), attribute(technical_provisions_eur, 10000000001), attribute(total_assets_eur, 36), attribute(member_state_insurance_sector_total_assets_eur, 1000)], Profile).
dora_tlpt_identification_and_organisation_profile_for(life_insurer_at_asset_share, Profile) :-
    listed_entity([attribute(dora_entity_type, insurance_undertaking), attribute(insurance_undertaking_activities, life_only), attribute(gross_written_premium_eur, 3000000001), attribute(technical_provisions_eur, 10000000001), attribute(total_assets_eur, 35), attribute(member_state_insurance_sector_total_assets_eur, 1000)], Profile).
dora_tlpt_identification_and_organisation_profile_for(non_life_insurer_above_provisions, Profile) :-
    listed_entity([attribute(dora_entity_type, insurance_undertaking), attribute(insurance_undertaking_activities, non_life_only), attribute(gross_written_premium_eur, 1500000001), attribute(technical_provisions_eur, 30000000001), attribute(total_assets_eur, 0), attribute(member_state_insurance_sector_total_assets_eur, 1000)], Profile).
dora_tlpt_identification_and_organisation_profile_for(non_life_insurer_at_provisions, Profile) :-
    listed_entity([attribute(dora_entity_type, insurance_undertaking), attribute(insurance_undertaking_activities, non_life_only), attribute(gross_written_premium_eur, 1500000001), attribute(technical_provisions_eur, 30000000000), attribute(total_assets_eur, 0), attribute(member_state_insurance_sector_total_assets_eur, 1000)], Profile).
dora_tlpt_identification_and_organisation_profile_for(reinsurer_above_ten_percent, Profile) :-
    listed_entity([attribute(dora_entity_type, reinsurance_undertaking), attribute(gross_written_premium_eur, 1500000001), attribute(technical_provisions_eur, 10000000001), attribute(total_assets_eur, 101), attribute(member_state_insurance_sector_total_assets_eur, 1000)], Profile).
dora_tlpt_identification_and_organisation_profile_for(reinsurer_at_ten_percent, Profile) :-
    listed_entity([attribute(dora_entity_type, reinsurance_undertaking), attribute(gross_written_premium_eur, 1500000001), attribute(technical_provisions_eur, 10000000001), attribute(total_assets_eur, 100), attribute(member_state_insurance_sector_total_assets_eur, 1000)], Profile).
dora_tlpt_identification_and_organisation_profile_for(reinsurer_sector_zero, Profile) :-
    listed_entity([attribute(dora_entity_type, reinsurance_undertaking), attribute(gross_written_premium_eur, 1500000001), attribute(technical_provisions_eur, 10000000001), attribute(total_assets_eur, 1), attribute(member_state_insurance_sector_total_assets_eur, 0)], Profile).
dora_tlpt_identification_and_organisation_profile_for(reinsurer_at_subset_premium, Profile) :-
    listed_entity([attribute(dora_entity_type, reinsurance_undertaking), attribute(gross_written_premium_eur, 1500000000), attribute(technical_provisions_eur, 10000000001), attribute(total_assets_eur, 1), attribute(member_state_insurance_sector_total_assets_eur, 0)], Profile).
dora_tlpt_identification_and_organisation_profile_for(group_entity_individual_requirement_relevant, [attribute(dora_entity_type, central_counterparty), attribute(tlpt_authority_assessment_indicates_tlpt_not_justified, false), attribute(several_group_entities_meet_article_2_2_criteria, true), attribute(tlpt_authorities_decision_on_individual_requirement, individual_requirement_relevant)]).
dora_tlpt_identification_and_organisation_profile_for(group_entity_individual_requirement_not_relevant, [attribute(dora_entity_type, central_counterparty), attribute(tlpt_authority_assessment_indicates_tlpt_not_justified, false), attribute(several_group_entities_meet_article_2_2_criteria, true), attribute(tlpt_authorities_decision_on_individual_requirement, individual_requirement_not_relevant)]).
dora_tlpt_identification_and_organisation_profile_for(group_entity_decision_awaited, [attribute(dora_entity_type, central_counterparty), attribute(tlpt_authority_assessment_indicates_tlpt_not_justified, false), attribute(several_group_entities_meet_article_2_2_criteria, true), attribute(tlpt_authorities_decision_on_individual_requirement, not_yet_decided)]).
dora_tlpt_identification_and_organisation_profile_for(investment_firm_no_point, [attribute(dora_entity_type, investment_firm)]).
dora_tlpt_identification_and_organisation_profile_for(exempted_payment_institution_no_point, Profile) :-
    listed_entity([attribute(dora_entity_type, exempted_payment_institution), attribute(payment_transactions_total_value_eur_first_preceding_calendar_year, 200000000000), attribute(payment_transactions_total_value_eur_second_preceding_calendar_year, 200000000000)], Profile).
dora_tlpt_identification_and_organisation_profile_for(entity_type_missing, []).
dora_tlpt_identification_and_organisation_profile_for(payment_institution_second_year_missing, [attribute(dora_entity_type, payment_institution), attribute(payment_transactions_total_value_eur_first_preceding_calendar_year, 200000000000)]).
dora_tlpt_identification_and_organisation_profile_for(central_securities_depository_assessment_missing, [attribute(dora_entity_type, central_securities_depository)]).
dora_tlpt_identification_and_organisation_profile_for(central_counterparty_group_fact_missing, [attribute(dora_entity_type, central_counterparty), attribute(tlpt_authority_assessment_indicates_tlpt_not_justified, false)]).
dora_tlpt_identification_and_organisation_profile_for(group_entity_decision_missing, [attribute(dora_entity_type, central_counterparty), attribute(tlpt_authority_assessment_indicates_tlpt_not_justified, false), attribute(several_group_entities_meet_article_2_2_criteria, true)]).
dora_tlpt_identification_and_organisation_profile_for(individual_test_all_duties_performed, Profile) :-
    always_duty_attributes(DutyAttributes),
    append([attribute(tlpt_form, individual), attribute(several_tlpt_authorities_involved, true)], DutyAttributes, Profile).
dora_tlpt_identification_and_organisation_profile_for(individual_test_control_team_lead_not_appointed, Profile) :-
    always_duty_attributes(DutyAttributes),
    set_value(DutyAttributes, control_team_lead_appointed, false, UpdatedAttributes),
    append([attribute(tlpt_form, individual)], UpdatedAttributes, Profile).
dora_tlpt_identification_and_organisation_profile_for(individual_test_control_team_lead_unsure, Profile) :-
    always_duty_attributes(DutyAttributes),
    set_value(DutyAttributes, control_team_lead_appointed, unsure, UpdatedAttributes),
    append([attribute(tlpt_form, individual)], UpdatedAttributes, Profile).
dora_tlpt_identification_and_organisation_profile_for(pooled_test_designated_entity_all_performed, Profile) :-
    all_duty_attributes(DutyAttributes),
    append([attribute(tlpt_form, pooled), attribute(financial_entity_is_designated_entity_for_pooled_or_joint_tlpt, true), attribute(lead_tlpt_authority_decided_otherwise_on_following_each_step, false), attribute(several_tlpt_authorities_involved, true)], DutyAttributes, Profile).
dora_tlpt_identification_and_organisation_profile_for(joint_test_decided_otherwise_step_not_followed, Profile) :-
    all_duty_attributes(DutyAttributes),
    set_value(DutyAttributes, each_step_of_articles_9_to_15_followed, false, UpdatedAttributes),
    append([attribute(tlpt_form, joint), attribute(financial_entity_is_designated_entity_for_pooled_or_joint_tlpt, false), attribute(lead_tlpt_authority_decided_otherwise_on_following_each_step, true), attribute(several_tlpt_authorities_involved, false)], UpdatedAttributes, Profile).
dora_tlpt_identification_and_organisation_profile_for(joint_test_not_decided_otherwise_step_not_followed, Profile) :-
    all_duty_attributes(DutyAttributes),
    set_value(DutyAttributes, each_step_of_articles_9_to_15_followed, false, UpdatedAttributes),
    append([attribute(tlpt_form, joint), attribute(financial_entity_is_designated_entity_for_pooled_or_joint_tlpt, false), attribute(lead_tlpt_authority_decided_otherwise_on_following_each_step, false)], UpdatedAttributes, Profile).
dora_tlpt_identification_and_organisation_profile_for(threat_intelligence_only_selection_met, Profile) :-
    threat_intelligence_attributes(SelectionAttributes),
    append([attribute(external_testers_used, false)], SelectionAttributes, Profile).
dora_tlpt_identification_and_organisation_profile_for(threat_intelligence_references_below_minimum, Profile) :-
    threat_intelligence_attributes(SelectionAttributes),
    set_value(SelectionAttributes, threat_intelligence_provider_references_number, 2, UpdatedAttributes),
    append([attribute(external_testers_used, false)|UpdatedAttributes], [attribute(exceptional_circumstances_for_contracting, false)], Profile).
dora_tlpt_identification_and_organisation_profile_for(threat_intelligence_references_below_minimum_with_exception, Profile) :-
    threat_intelligence_attributes(SelectionAttributes),
    set_value(SelectionAttributes, threat_intelligence_provider_references_number, 2, UpdatedAttributes),
    append([attribute(external_testers_used, false)|UpdatedAttributes], [attribute(exceptional_circumstances_for_contracting, true), attribute(appropriate_risk_mitigation_measures_adopted, true), attribute(risk_mitigation_measures_recorded, true)], Profile).
dora_tlpt_identification_and_organisation_profile_for(external_testers_selection_met, Profile) :-
    threat_intelligence_attributes(ThreatAttributes),
    external_testers_attributes(ExternalAttributes),
    append(ThreatAttributes, ExternalAttributes, SelectionAttributes),
    append([attribute(external_testers_used, true)], SelectionAttributes, Profile).
dora_tlpt_identification_and_organisation_profile_for(red_team_manager_experience_below_minimum, Profile) :-
    threat_intelligence_attributes(ThreatAttributes),
    external_testers_attributes(ExternalAttributes),
    set_value(ExternalAttributes, red_team_manager_experience_years, 4, UpdatedExternal),
    append(ThreatAttributes, UpdatedExternal, SelectionAttributes),
    append([attribute(external_testers_used, true)|SelectionAttributes], [attribute(exceptional_circumstances_for_contracting, false)], Profile).
dora_tlpt_identification_and_organisation_profile_for(threat_intelligence_knowledge_unsure, Profile) :-
    threat_intelligence_attributes(SelectionAttributes),
    set_value(SelectionAttributes, threat_intelligence_staff_displays_appropriate_knowledge_and_skills, unsure, UpdatedAttributes),
    append([attribute(external_testers_used, false)], UpdatedAttributes, Profile).
dora_tlpt_identification_and_organisation_profile_for(threat_intelligence_knowledge_unsure_without_exception, Profile) :-
    threat_intelligence_attributes(SelectionAttributes),
    set_value(SelectionAttributes, threat_intelligence_staff_displays_appropriate_knowledge_and_skills, unsure, UpdatedAttributes),
    append([attribute(external_testers_used, false)|UpdatedAttributes], [attribute(exceptional_circumstances_for_contracting, false)], Profile).
dora_tlpt_identification_and_organisation_profile_for(central_counterparty_fully_compliant, Profile) :-
    fully_compliant_profile(Profile).
dora_tlpt_identification_and_organisation_profile_for(todo_baseline_subject, Profile) :-
    fully_compliant_profile(Profile).
dora_tlpt_identification_and_organisation_profile_for(unknown_key_profile, [attribute(dora_entity_type, credit_institution), attribute(financial_entity_is_microenterprise, true)]).
dora_tlpt_identification_and_organisation_profile_for(float_figure_profile, [attribute(dora_entity_type, reinsurance_undertaking), attribute(gross_written_premium_eur, FloatPremium)]) :-
    FloatPremium is float(1500000000).
dora_tlpt_identification_and_organisation_profile_for(duplicate_key_profile, [attribute(tlpt_form, individual), attribute(tlpt_form, pooled)]).

fully_compliant_profile(Profile) :-
    always_duty_attributes(DutyAttributes),
    threat_intelligence_attributes(SelectionAttributes),
    append(DutyAttributes, SelectionAttributes, LaterAttributes),
    append([attribute(dora_entity_type, central_counterparty), attribute(tlpt_authority_assessment_indicates_tlpt_not_justified, false), attribute(several_group_entities_meet_article_2_2_criteria, false), attribute(tlpt_form, individual), attribute(external_testers_used, false), attribute(several_tlpt_authorities_involved, false)], LaterAttributes, Profile).

listed_entity(Attributes, Profile) :-
    append(Attributes, [attribute(tlpt_authority_assessment_indicates_tlpt_not_justified, false), attribute(several_group_entities_meet_article_2_2_criteria, false)], Profile).

always_duty_keys([control_team_lead_appointed, measures_ensure_access_to_tlpt_information_limited_on_need_to_know_basis, measures_ensure_control_team_consults_test_managers_before_involving_blue_team, measures_ensure_control_team_informed_of_detection_and_contains_escalation, measures_ensure_secrecy_arrangements_in_place, measures_ensure_control_team_provides_information_to_test_managers_on_request, measures_ensure_tlpt_referred_to_by_code_name_where_possible, risks_of_testing_live_production_systems_assessed, potential_impacts_reviewed_throughout_testing, risk_type_taken_into_account_access_to_sensitive_information, risk_type_taken_into_account_non_compliance_resulting_in_lack_of_attestation, risk_type_taken_into_account_crisis_and_incident_escalation, risk_type_taken_into_account_active_red_team_phase, risk_type_taken_into_account_blue_team_activity, risk_type_taken_into_account_incomplete_restoration_of_systems, measures_taken_to_manage_tlpt_risks, restoration_procedures_by_testers_and_threat_intelligence_provider_ensured, additional_restoration_procedures_by_testers_ensured, prohibited_activities_not_performed_ensured, record_of_provider_documentation_kept]).

conditional_duty_keys([own_risk_assessment_conducted, own_risk_management_measures_established, risks_of_involving_multiple_financial_entities_assessed, control_team_cooperates_with_control_team_of_designated_financial_entity, each_step_of_articles_9_to_15_followed]).

true_attribute(Key, attribute(Key, true)).

always_duty_attributes(Attributes) :-
    always_duty_keys(Keys),
    maplist(true_attribute, Keys, Attributes).

all_duty_attributes(Attributes) :-
    always_duty_keys(AlwaysKeys),
    conditional_duty_keys(ConditionalKeys),
    append(AlwaysKeys, ConditionalKeys, Keys),
    maplist(true_attribute, Keys, Attributes).

threat_intelligence_attributes([attribute(threat_intelligence_provider_provided_curriculum_vitae_and_appropriate_certifications, true), attribute(threat_intelligence_provider_covered_by_professional_indemnity_insurance, true), attribute(threat_intelligence_provider_references_number, 3), attribute(threat_intelligence_manager_experience_years, 5), attribute(threat_intelligence_additional_members_with_at_least_two_years_experience_number, 1), attribute(threat_intelligence_staff_displays_appropriate_knowledge_and_skills, true), attribute(threat_intelligence_staff_combined_previous_assignments_number, 3), attribute(threat_intelligence_staff_performs_no_blue_team_tasks_or_conflicting_services, true), attribute(threat_intelligence_staff_separated_from_and_not_reporting_to_external_testers_staff, true)]).

external_testers_attributes([attribute(external_testers_provided_curriculum_vitae_and_appropriate_certifications, true), attribute(external_testers_covered_by_professional_indemnity_insurance, true), attribute(external_testers_references_number, 5), attribute(red_team_manager_experience_years, 5), attribute(red_team_additional_testers_with_at_least_two_years_experience_number, 2), attribute(red_team_displays_appropriate_knowledge_and_skills, true), attribute(red_team_combined_previous_assignments_number, 5), attribute(red_team_not_employed_by_or_serving_threat_intelligence_provider_performing_blue_team_tasks, true), attribute(red_team_separated_from_threat_intelligence_staff_of_same_provider, true)]).

set_value(Attributes, Key, Value, UpdatedAttributes) :-
    maplist(set_attribute(Key, Value), Attributes, UpdatedAttributes).

set_attribute(Key, Value, attribute(AttributeKey, _), attribute(AttributeKey, Value)) :-
    AttributeKey == Key.
set_attribute(Key, _, attribute(AttributeKey, OldValue), attribute(AttributeKey, OldValue)) :-
    AttributeKey \== Key.

dora_tlpt_identification_and_organisation_assess(Subject, Result) :-
    dora_tlpt_identification_and_organisation_profile_for(Subject, Profile),
    decide_dora_tlpt_identification_and_organisation(Profile, Result).
