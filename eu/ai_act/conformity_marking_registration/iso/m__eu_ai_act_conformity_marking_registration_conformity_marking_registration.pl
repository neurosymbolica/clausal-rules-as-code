% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_conformity_marking_registration_conformity_marking_registration, [conformity_assessment_procedure/4, annex_vii_notified_body/4, new_conformity_assessment_status/4, declaration_of_conformity_status/4, declaration_keeping_status/4, ce_marking_status/5, registration_status/5, listed_items/3, decide_conformity_marking_registration/2, conformity_marking_registration_status/2, conformity_marking_registration_checklist/2, conformity_marking_registration_decision_resolvable/1, conformity_marking_registration_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [group_pairs_by_key/2]).
:- use_module(library(error), [must_be/2]).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__eu_ai_act_conformity_marking_registration_kernel, [conformity_marking_registration_input_problems/2]).
:- use_module(m__eu_ai_act_conformity_marking_registration_citations, [implements/1]).

statutory_day(classification_applies_under_annex_iii, 2027, 12, 2, cite(eu_reg_2024_1689_art_113_c_i)).
statutory_day(classification_applies_under_annex_i, 2028, 8, 2, cite(eu_reg_2024_1689_art_113_c_ii)).
statutory_day(annex_x_compliance_day, 2030, 12, 31, cite(eu_reg_2024_1689_art_111_1)).
statutory_day(public_authority_compliance_day, 2030, 8, 2, cite(eu_reg_2024_1689_art_111_2)).

conformity_marking_registration_status_values([not_applicable_on_date, not_high_risk_under_annex_iii_or_section_a_of_annex_i, compliance_required_by_31_december_2030, compliance_required_by_2_august_2030, not_applicable_to_a_system_placed_before_the_application_day, procedure_of_the_union_harmonisation_legislation, procedure_of_the_union_harmonisation_legislation_with_the_option_without_a_third_party, procedure_of_the_union_harmonisation_legislation_with_third_party_assessment, choice_of_internal_control_under_annex_vi_or_notified_body_procedure_under_annex_vii, choice_of_annex_vi_or_annex_vii_with_annex_vii_for_the_restricted_part, notified_body_procedure_under_annex_vii, internal_control_under_annex_vi, article_43_1_not_applicable, market_surveillance_authority_acts_as_notified_body, notified_body_of_the_providers_choice, no_previous_conformity_assessment, new_conformity_assessment_required, new_conformity_assessment_not_required, single_declaration_for_all_applicable_union_law, declaration_under_this_regulation, declaration_to_be_kept, keeping_period_ended, marking_element_required, marking_element_not_required, no_registration_duty, registration_in_the_eu_database, registration_in_the_secure_non_public_section_of_the_eu_database, registration_at_national_level]).

annex_iii_point_representatives([not_listed_in_annex_iii, annex_iii_point_1, annex_iii_point_2, annex_iii_point_3, annex_iii_point_6]).

judgement_keys([significant_changes_in_design_from_the_application_day, intended_to_be_used_by_public_authorities, intended_to_be_put_into_service_by_law_enforcement_immigration_or_asylum_authorities_or_union_institutions_bodies_offices_or_agencies, substantial_modification, affixing_to_the_system_possible_and_warranted]).

common_query_keys([annex_iii_point, provider_concluded_under_article_6_3_that_the_system_is_not_high_risk, covered_by_union_harmonisation_legislation_listed_in_section_a_of_annex_i, component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027, placed_on_the_market_or_put_into_service_before_the_application_day, significant_changes_in_design_from_the_application_day, intended_to_be_used_by_public_authorities]).

query_key_list(conformity_assessment_procedure, QueryKeys) :-
    common_query_keys(CommonKeys),
    append(CommonKeys, [harmonised_standards_or_common_specifications_applied_in_full, applied_harmonised_standard_published_with_a_restriction, harmonisation_legislation_offers_an_option_without_third_party_conformity_assessment], QueryKeys).
query_key_list(annex_vii_notified_body, QueryKeys) :-
    common_query_keys(CommonKeys),
    append(CommonKeys, [intended_to_be_put_into_service_by_law_enforcement_immigration_or_asylum_authorities_or_union_institutions_bodies_offices_or_agencies], QueryKeys).
query_key_list(new_conformity_assessment_status, QueryKeys) :-
    common_query_keys(CommonKeys),
    append(CommonKeys, [already_subject_to_a_conformity_assessment_procedure, change_pre_determined_for_a_system_that_continues_to_learn, substantial_modification], QueryKeys).
query_key_list(declaration_of_conformity_status, QueryKeys) :-
    common_query_keys(CommonKeys),
    append(CommonKeys, [other_union_harmonisation_legislation_requires_an_eu_declaration_of_conformity], QueryKeys).
query_key_list(ce_marking_status, QueryKeys) :-
    common_query_keys(CommonKeys),
    append(CommonKeys, [provided_digitally, affixing_to_the_system_possible_and_warranted, notified_body_involved_in_the_conformity_assessment, other_union_law_provides_for_affixing_the_ce_marking], QueryKeys).
query_key_list(registration_status, [annex_iii_point, provider_concluded_under_article_6_3_that_the_system_is_not_high_risk, component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027, placed_on_the_market_or_put_into_service_before_the_application_day, significant_changes_in_design_from_the_application_day, intended_to_be_used_by_public_authorities, deployer_is_a_public_authority_or_union_institution_body_office_or_agency_or_acts_on_their_behalf]).

query_name(conformity_assessment_procedure, conformity_assessment_procedure).
query_name(annex_vii_notified_body, annex_vii_notified_body).
query_name(new_conformity_assessment_status, new_conformity_assessment_status).
query_name(declaration_of_conformity_status, declaration_of_conformity_status).
query_name(ce_marking_status(_), ce_marking_status).
query_name(registration_status(_), registration_status).

query_keys(Query, QueryKeys) :-
    query_name(Query, QueryName),
    query_key_list(QueryName, QueryKeys).

referral_row(conformity_assessment_procedure, significant_changes_in_design_from_the_application_day, cite(eu_reg_2024_1689_art_111_2)).
referral_row(conformity_assessment_procedure, intended_to_be_used_by_public_authorities, cite(eu_reg_2024_1689_art_111_2)).
referral_row(annex_vii_notified_body, significant_changes_in_design_from_the_application_day, cite(eu_reg_2024_1689_art_111_2)).
referral_row(annex_vii_notified_body, intended_to_be_used_by_public_authorities, cite(eu_reg_2024_1689_art_111_2)).
referral_row(annex_vii_notified_body, intended_to_be_put_into_service_by_law_enforcement_immigration_or_asylum_authorities_or_union_institutions_bodies_offices_or_agencies, cite(eu_reg_2024_1689_art_43_1)).
referral_row(new_conformity_assessment_status, significant_changes_in_design_from_the_application_day, cite(eu_reg_2024_1689_art_111_2)).
referral_row(new_conformity_assessment_status, intended_to_be_used_by_public_authorities, cite(eu_reg_2024_1689_art_111_2)).
referral_row(new_conformity_assessment_status, substantial_modification, cite(eu_reg_2024_1689_art_3_23)).
referral_row(declaration_of_conformity_status, significant_changes_in_design_from_the_application_day, cite(eu_reg_2024_1689_art_111_2)).
referral_row(declaration_of_conformity_status, intended_to_be_used_by_public_authorities, cite(eu_reg_2024_1689_art_111_2)).
referral_row(ce_marking_status, significant_changes_in_design_from_the_application_day, cite(eu_reg_2024_1689_art_111_2)).
referral_row(ce_marking_status, intended_to_be_used_by_public_authorities, cite(eu_reg_2024_1689_art_111_2)).
referral_row(ce_marking_status, affixing_to_the_system_possible_and_warranted, cite(eu_reg_2024_1689_art_48_3)).
referral_row(registration_status, significant_changes_in_design_from_the_application_day, cite(eu_reg_2024_1689_art_111_2)).
referral_row(registration_status, intended_to_be_used_by_public_authorities, cite(eu_reg_2024_1689_art_111_2)).

element_rule(digital_ce_marking, key(provided_digitally, true), [cite(eu_reg_2024_1689_art_48_1), cite(eu_reg_2024_1689_art_48_2)]).
element_rule(ce_marking_affixed_to_the_system, every([key(provided_digitally, false), key(affixing_to_the_system_possible_and_warranted, true)]), [cite(eu_reg_2024_1689_art_48_1), cite(eu_reg_2024_1689_art_48_2), cite(eu_reg_2024_1689_art_48_3)]).
element_rule(ce_marking_affixed_to_the_packaging_or_accompanying_documentation, every([key(provided_digitally, false), key(affixing_to_the_system_possible_and_warranted, false)]), [cite(eu_reg_2024_1689_art_48_1), cite(eu_reg_2024_1689_art_48_2), cite(eu_reg_2024_1689_art_48_3)]).
element_rule(identification_number_of_the_notified_body, key(notified_body_involved_in_the_conformity_assessment, true), [cite(eu_reg_2024_1689_art_48_1), cite(eu_reg_2024_1689_art_48_4)]).
element_rule(indication_of_the_other_union_law, key(other_union_law_provides_for_affixing_the_ce_marking, true), [cite(eu_reg_2024_1689_art_48_1), cite(eu_reg_2024_1689_art_48_5)]).

item_list(annex_vi_internal_control, [verification_of_the_quality_management_system_against_article_17, examination_of_the_technical_documentation_against_the_essential_requirements, verification_of_the_consistency_of_design_development_and_post_market_monitoring_with_the_technical_documentation], [cite(eu_reg_2024_1689_annex_vi), cite(eu_reg_2024_1689_annex_vi_1), cite(eu_reg_2024_1689_annex_vi_2), cite(eu_reg_2024_1689_annex_vi_3), cite(eu_reg_2024_1689_annex_vi_4)]).
item_list(annex_vii_quality_management_system_application, [name_and_address_of_the_provider_and_of_any_authorised_representative_lodging_the_application, list_of_ai_systems_covered_by_the_quality_management_system, technical_documentation_for_each_ai_system_covered, documentation_of_the_quality_management_system, description_of_the_procedures_keeping_the_quality_management_system_adequate_and_effective, written_declaration_that_the_application_has_not_been_lodged_with_another_notified_body], [cite(eu_reg_2024_1689_annex_vii), cite(eu_reg_2024_1689_annex_vii_1), cite(eu_reg_2024_1689_annex_vii_3_1), cite(eu_reg_2024_1689_annex_vii_3_1_a), cite(eu_reg_2024_1689_annex_vii_3_1_b), cite(eu_reg_2024_1689_annex_vii_3_1_c), cite(eu_reg_2024_1689_annex_vii_3_1_d), cite(eu_reg_2024_1689_annex_vii_3_1_e), cite(eu_reg_2024_1689_annex_vii_3_1_f)]).
item_list(annex_vii_technical_documentation_application, [name_and_address_of_the_provider, written_declaration_that_the_application_has_not_been_lodged_with_another_notified_body, technical_documentation_referred_to_in_annex_iv], [cite(eu_reg_2024_1689_annex_vii), cite(eu_reg_2024_1689_annex_vii_1), cite(eu_reg_2024_1689_annex_vii_4_2), cite(eu_reg_2024_1689_annex_vii_4_2_a), cite(eu_reg_2024_1689_annex_vii_4_2_b), cite(eu_reg_2024_1689_annex_vii_4_2_c)]).
item_list(annex_viii_section_a, [name_address_and_contact_details_of_the_provider, name_address_and_contact_details_of_the_person_submitting_on_behalf_of_the_provider, name_address_and_contact_details_of_the_authorised_representative, trade_name_and_unambiguous_reference_for_identification_and_traceability, description_of_the_intended_purpose_and_of_the_components_and_functions, description_of_the_information_used_and_of_the_operating_logic, status_of_the_ai_system, type_number_and_expiry_date_of_the_certificate_and_name_or_number_of_the_notified_body, scanned_copy_of_the_certificate, member_states_where_placed_on_the_market_put_into_service_or_made_available, copy_of_the_eu_declaration_of_conformity, electronic_instructions_for_use, url_for_additional_information], [cite(eu_reg_2024_1689_annex_viii), cite(eu_reg_2024_1689_annex_viii_section_a), cite(eu_reg_2024_1689_annex_viii_section_a_1), cite(eu_reg_2024_1689_annex_viii_section_a_2), cite(eu_reg_2024_1689_annex_viii_section_a_3), cite(eu_reg_2024_1689_annex_viii_section_a_4), cite(eu_reg_2024_1689_annex_viii_section_a_5), cite(eu_reg_2024_1689_annex_viii_section_a_6), cite(eu_reg_2024_1689_annex_viii_section_a_7), cite(eu_reg_2024_1689_annex_viii_section_a_8), cite(eu_reg_2024_1689_annex_viii_section_a_9), cite(eu_reg_2024_1689_annex_viii_section_a_10), cite(eu_reg_2024_1689_annex_viii_section_a_11), cite(eu_reg_2024_1689_annex_viii_section_a_12), cite(eu_reg_2024_1689_annex_viii_section_a_13)]).
item_list(annex_viii_section_b, [name_address_and_contact_details_of_the_provider, name_address_and_contact_details_of_the_person_submitting_on_behalf_of_the_provider, name_address_and_contact_details_of_the_authorised_representative, trade_name_and_unambiguous_reference_for_identification_and_traceability, description_of_the_intended_purpose, conditions_under_article_6_3_on_which_the_system_is_considered_not_high_risk, status_of_the_ai_system], [cite(eu_reg_2024_1689_annex_viii), cite(eu_reg_2024_1689_annex_viii_section_b), cite(eu_reg_2024_1689_annex_viii_section_b_1), cite(eu_reg_2024_1689_annex_viii_section_b_2), cite(eu_reg_2024_1689_annex_viii_section_b_3), cite(eu_reg_2024_1689_annex_viii_section_b_4), cite(eu_reg_2024_1689_annex_viii_section_b_5), cite(eu_reg_2024_1689_annex_viii_section_b_6), cite(eu_reg_2024_1689_annex_viii_section_b_8)]).
item_list(annex_viii_section_c, [name_address_and_contact_details_of_the_deployer, name_address_and_contact_details_of_the_person_submitting_on_behalf_of_the_deployer, url_of_the_providers_entry_in_the_eu_database, summary_of_the_findings_of_the_fundamental_rights_impact_assessment, summary_of_the_data_protection_impact_assessment], [cite(eu_reg_2024_1689_annex_viii), cite(eu_reg_2024_1689_annex_viii_section_c), cite(eu_reg_2024_1689_annex_viii_section_c_1), cite(eu_reg_2024_1689_annex_viii_section_c_2), cite(eu_reg_2024_1689_annex_viii_section_c_3), cite(eu_reg_2024_1689_annex_viii_section_c_4), cite(eu_reg_2024_1689_annex_viii_section_c_5)]).
item_list(annex_ix, [union_wide_unique_single_identification_number_of_the_testing, name_and_contact_details_of_the_provider_and_of_the_deployers_involved_in_the_testing, brief_description_of_the_ai_system_and_of_its_intended_purpose, summary_of_the_main_characteristics_of_the_testing_plan, information_on_suspension_or_termination_of_the_testing], [cite(eu_reg_2024_1689_annex_ix), cite(eu_reg_2024_1689_annex_ix_1), cite(eu_reg_2024_1689_annex_ix_2), cite(eu_reg_2024_1689_annex_ix_3), cite(eu_reg_2024_1689_annex_ix_4), cite(eu_reg_2024_1689_annex_ix_5)]).
item_list(annex_viii_section_a_secure_section, [name_address_and_contact_details_of_the_provider, name_address_and_contact_details_of_the_person_submitting_on_behalf_of_the_provider, name_address_and_contact_details_of_the_authorised_representative, trade_name_and_unambiguous_reference_for_identification_and_traceability, description_of_the_intended_purpose_and_of_the_components_and_functions, status_of_the_ai_system, member_states_where_placed_on_the_market_put_into_service_or_made_available], [cite(eu_reg_2024_1689_art_49_4), cite(eu_reg_2024_1689_art_49_4_a), cite(eu_reg_2024_1689_annex_viii_section_a), cite(eu_reg_2024_1689_annex_viii_section_a_1), cite(eu_reg_2024_1689_annex_viii_section_a_2), cite(eu_reg_2024_1689_annex_viii_section_a_3), cite(eu_reg_2024_1689_annex_viii_section_a_4), cite(eu_reg_2024_1689_annex_viii_section_a_5), cite(eu_reg_2024_1689_annex_viii_section_a_7), cite(eu_reg_2024_1689_annex_viii_section_a_10)]).
item_list(annex_viii_section_b_secure_section, [name_address_and_contact_details_of_the_provider, name_address_and_contact_details_of_the_person_submitting_on_behalf_of_the_provider, name_address_and_contact_details_of_the_authorised_representative, trade_name_and_unambiguous_reference_for_identification_and_traceability, description_of_the_intended_purpose, status_of_the_ai_system], [cite(eu_reg_2024_1689_art_49_4), cite(eu_reg_2024_1689_art_49_4_b), cite(eu_reg_2024_1689_annex_viii_section_b), cite(eu_reg_2024_1689_annex_viii_section_b_1), cite(eu_reg_2024_1689_annex_viii_section_b_2), cite(eu_reg_2024_1689_annex_viii_section_b_3), cite(eu_reg_2024_1689_annex_viii_section_b_4), cite(eu_reg_2024_1689_annex_viii_section_b_5), cite(eu_reg_2024_1689_annex_viii_section_b_8)]).
item_list(annex_viii_section_c_secure_section, [name_address_and_contact_details_of_the_deployer, name_address_and_contact_details_of_the_person_submitting_on_behalf_of_the_deployer, url_of_the_providers_entry_in_the_eu_database], [cite(eu_reg_2024_1689_art_49_4), cite(eu_reg_2024_1689_art_49_4_c), cite(eu_reg_2024_1689_annex_viii_section_c), cite(eu_reg_2024_1689_annex_viii_section_c_1), cite(eu_reg_2024_1689_annex_viii_section_c_2), cite(eu_reg_2024_1689_annex_viii_section_c_3)]).
item_list(annex_ix_secure_section, [union_wide_unique_single_identification_number_of_the_testing, name_and_contact_details_of_the_provider_and_of_the_deployers_involved_in_the_testing, brief_description_of_the_ai_system_and_of_its_intended_purpose, information_on_suspension_or_termination_of_the_testing], [cite(eu_reg_2024_1689_art_49_4), cite(eu_reg_2024_1689_art_49_4_d), cite(eu_reg_2024_1689_annex_ix), cite(eu_reg_2024_1689_annex_ix_1), cite(eu_reg_2024_1689_annex_ix_2), cite(eu_reg_2024_1689_annex_ix_3), cite(eu_reg_2024_1689_annex_ix_5)]).

classification_date_step(step(before(classification_applies_under_annex_iii), not_applicable_on_date, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)])) :-
    implements(eu_reg_2024_1689_art_113_c_i).

section_a_date_step(step(every([negated(annex_iii_high_risk), before(classification_applies_under_annex_i)]), not_applicable_on_date, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_ii)])) :-
    implements(eu_reg_2024_1689_art_113_c_ii).

annex_x_transition_step(step(every([key(component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027, true), before(annex_x_compliance_day)]), compliance_required_by_31_december_2030, [cite(eu_reg_2024_1689_art_111_1)])) :-
    implements(eu_reg_2024_1689_art_111_1),
    implements(eu_reg_2024_1689_art_3_9),
    implements(eu_reg_2024_1689_art_3_11).

public_authority_transition_step(step(every([key(component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027, false), key(placed_on_the_market_or_put_into_service_before_the_application_day, true), key(significant_changes_in_design_from_the_application_day, false), key(intended_to_be_used_by_public_authorities, true), before(public_authority_compliance_day)]), compliance_required_by_2_august_2030, [cite(eu_reg_2024_1689_art_111_2)])) :-
    implements(eu_reg_2024_1689_art_111_2).

placed_before_transition_step(step(every([key(component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027, false), key(placed_on_the_market_or_put_into_service_before_the_application_day, true), key(significant_changes_in_design_from_the_application_day, false), key(intended_to_be_used_by_public_authorities, false)]), not_applicable_to_a_system_placed_before_the_application_day, [cite(eu_reg_2024_1689_art_111_2)])) :-
    implements(eu_reg_2024_1689_art_111_2),
    implements(eu_reg_2024_1689_art_3_9),
    implements(eu_reg_2024_1689_art_3_11).

transition_steps([AnnexStep, PublicStep, PlacedStep]) :-
    implements(eu_reg_2024_1689_art_111_2),
    annex_x_transition_step(AnnexStep),
    public_authority_transition_step(PublicStep),
    placed_before_transition_step(PlacedStep).

common_steps(NotHighRiskCitations, [DateStep, step(negated(high_risk), not_high_risk_under_annex_iii_or_section_a_of_annex_i, NotHighRiskCitations), SectionStep|Transitions]) :-
    implements(eu_reg_2024_1689_art_113_c),
    classification_date_step(DateStep),
    section_a_date_step(SectionStep),
    transition_steps(Transitions).

ladder(conformity_assessment_procedure, Steps) :-
    implements(eu_reg_2024_1689_art_43_3),
    common_steps([cite(eu_reg_2024_1689_art_43_1), cite(eu_reg_2024_1689_art_43_2), cite(eu_reg_2024_1689_art_43_3)], CommonSteps),
    procedure_steps(ProcedureSteps),
    append(CommonSteps, ProcedureSteps, Steps).
ladder(annex_vii_notified_body, Steps) :-
    implements(eu_reg_2024_1689_art_43_1_third_subparagraph),
    implements(eu_reg_2024_1689_art_3_26),
    classification_date_step(DateStep),
    section_a_date_step(SectionStep),
    transition_steps(Transitions),
    append([DateStep, step(negated(high_risk), not_high_risk_under_annex_iii_or_section_a_of_annex_i, [cite(eu_reg_2024_1689_art_43_1), cite(eu_reg_2024_1689_art_43_2), cite(eu_reg_2024_1689_art_43_3)]), SectionStep, step(some([key(covered_by_union_harmonisation_legislation_listed_in_section_a_of_annex_i, true), negated(key(annex_iii_point, annex_iii_point_1))]), article_43_1_not_applicable, [cite(eu_reg_2024_1689_art_43_1), cite(eu_reg_2024_1689_art_43_2), cite(eu_reg_2024_1689_art_43_3)])|Transitions], [step(key(intended_to_be_put_into_service_by_law_enforcement_immigration_or_asylum_authorities_or_union_institutions_bodies_offices_or_agencies, true), market_surveillance_authority_acts_as_notified_body, [cite(eu_reg_2024_1689_art_43_1)]), step(always, notified_body_of_the_providers_choice, [cite(eu_reg_2024_1689_art_43_1)])], Steps).
ladder(new_conformity_assessment_status, Steps) :-
    implements(eu_reg_2024_1689_art_43_4),
    implements(eu_reg_2024_1689_art_3_20),
    common_steps([cite(eu_reg_2024_1689_art_43_4)], CommonSteps),
    append(CommonSteps, [step(key(already_subject_to_a_conformity_assessment_procedure, false), no_previous_conformity_assessment, [cite(eu_reg_2024_1689_art_43_4)]), step(key(change_pre_determined_for_a_system_that_continues_to_learn, true), new_conformity_assessment_not_required, [cite(eu_reg_2024_1689_art_43_4), cite(eu_reg_2024_1689_art_3_23)]), step(key(substantial_modification, true), new_conformity_assessment_required, [cite(eu_reg_2024_1689_art_43_4), cite(eu_reg_2024_1689_art_3_23)]), step(always, new_conformity_assessment_not_required, [cite(eu_reg_2024_1689_art_43_4), cite(eu_reg_2024_1689_art_3_23)])], Steps).
ladder(declaration_of_conformity_status, Steps) :-
    implements(eu_reg_2024_1689_art_47_3),
    common_steps([cite(eu_reg_2024_1689_art_47_1)], CommonSteps),
    append(CommonSteps, [step(key(other_union_harmonisation_legislation_requires_an_eu_declaration_of_conformity, true), single_declaration_for_all_applicable_union_law, [cite(eu_reg_2024_1689_art_47_1), cite(eu_reg_2024_1689_art_47_3)]), step(always, declaration_under_this_regulation, [cite(eu_reg_2024_1689_art_47_1)])], Steps).
ladder(ce_marking_status(Element), Steps) :-
    implements(eu_reg_2024_1689_art_48_1),
    implements(eu_reg_2024_1689_art_3_24),
    implements(eu_reg_2024_1689_art_3_22),
    element_rule(Element, Condition, Citations),
    common_steps([cite(eu_reg_2024_1689_art_48_1)], CommonSteps),
    append(CommonSteps, [step(Condition, marking_element_required, Citations), step(always, marking_element_not_required, Citations)], Steps).
ladder(registration_status(provider), Steps) :-
    implements(eu_reg_2024_1689_art_49_1),
    classification_date_step(DateStep),
    transition_steps(Transitions),
    append([DateStep, step(negated(listed), no_registration_duty, [cite(eu_reg_2024_1689_art_49_1), cite(eu_reg_2024_1689_art_49_2)]), step(every([key(provider_concluded_under_article_6_3_that_the_system_is_not_high_risk, true), key(component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027, true), before(annex_x_compliance_day)]), compliance_required_by_31_december_2030, [cite(eu_reg_2024_1689_art_111_1)]), step(every([key(provider_concluded_under_article_6_3_that_the_system_is_not_high_risk, true), secure_section_point]), registration_in_the_secure_non_public_section_of_the_eu_database, [cite(eu_reg_2024_1689_art_49_2), cite(eu_reg_2024_1689_art_49_4), cite(eu_reg_2024_1689_art_49_4_b)]), step(key(provider_concluded_under_article_6_3_that_the_system_is_not_high_risk, true), registration_in_the_eu_database, [cite(eu_reg_2024_1689_art_49_2)])|Transitions], [step(key(annex_iii_point, annex_iii_point_2), registration_at_national_level, [cite(eu_reg_2024_1689_art_49_1), cite(eu_reg_2024_1689_art_49_5)]), step(secure_section_point, registration_in_the_secure_non_public_section_of_the_eu_database, [cite(eu_reg_2024_1689_art_49_1), cite(eu_reg_2024_1689_art_49_4), cite(eu_reg_2024_1689_art_49_4_a)]), step(always, registration_in_the_eu_database, [cite(eu_reg_2024_1689_art_49_1)])], Steps).
ladder(registration_status(deployer), Steps) :-
    implements(eu_reg_2024_1689_art_49_3),
    classification_date_step(DateStep),
    transition_steps(Transitions),
    append([DateStep, step(some([negated(listed), key(provider_concluded_under_article_6_3_that_the_system_is_not_high_risk, true), key(annex_iii_point, annex_iii_point_2), key(deployer_is_a_public_authority_or_union_institution_body_office_or_agency_or_acts_on_their_behalf, false)]), no_registration_duty, [cite(eu_reg_2024_1689_art_49_3)])|Transitions], [step(secure_section_point, registration_in_the_secure_non_public_section_of_the_eu_database, [cite(eu_reg_2024_1689_art_49_3), cite(eu_reg_2024_1689_art_49_4), cite(eu_reg_2024_1689_art_49_4_c)]), step(always, registration_in_the_eu_database, [cite(eu_reg_2024_1689_art_49_3)])], Steps).

procedure_steps([step(every([key(covered_by_union_harmonisation_legislation_listed_in_section_a_of_annex_i, true), key(harmonisation_legislation_offers_an_option_without_third_party_conformity_assessment, true), key(harmonised_standards_or_common_specifications_applied_in_full, true)]), procedure_of_the_union_harmonisation_legislation_with_the_option_without_a_third_party, [cite(eu_reg_2024_1689_art_43_3)]), step(every([key(covered_by_union_harmonisation_legislation_listed_in_section_a_of_annex_i, true), key(harmonisation_legislation_offers_an_option_without_third_party_conformity_assessment, true)]), procedure_of_the_union_harmonisation_legislation_with_third_party_assessment, [cite(eu_reg_2024_1689_art_43_3)]), step(key(covered_by_union_harmonisation_legislation_listed_in_section_a_of_annex_i, true), procedure_of_the_union_harmonisation_legislation, [cite(eu_reg_2024_1689_art_43_3)]), step(every([key(annex_iii_point, annex_iii_point_1), key(harmonised_standards_or_common_specifications_applied_in_full, false)]), notified_body_procedure_under_annex_vii, [cite(eu_reg_2024_1689_art_43_1), cite(eu_reg_2024_1689_art_43_1_second_subparagraph_a), cite(eu_reg_2024_1689_art_43_1_second_subparagraph_b), cite(eu_reg_2024_1689_art_43_1_second_subparagraph_c), cite(eu_reg_2024_1689_annex_vii)]), step(every([key(annex_iii_point, annex_iii_point_1), key(applied_harmonised_standard_published_with_a_restriction, true)]), choice_of_annex_vi_or_annex_vii_with_annex_vii_for_the_restricted_part, [cite(eu_reg_2024_1689_art_43_1), cite(eu_reg_2024_1689_art_43_1_first_subparagraph_a), cite(eu_reg_2024_1689_art_43_1_first_subparagraph_b), cite(eu_reg_2024_1689_art_43_1_second_subparagraph_d), cite(eu_reg_2024_1689_annex_vi), cite(eu_reg_2024_1689_annex_vii)]), step(key(annex_iii_point, annex_iii_point_1), choice_of_internal_control_under_annex_vi_or_notified_body_procedure_under_annex_vii, [cite(eu_reg_2024_1689_art_43_1), cite(eu_reg_2024_1689_art_43_1_first_subparagraph_a), cite(eu_reg_2024_1689_art_43_1_first_subparagraph_b), cite(eu_reg_2024_1689_annex_vi), cite(eu_reg_2024_1689_annex_vii)]), step(always, internal_control_under_annex_vi, [cite(eu_reg_2024_1689_art_43_2), cite(eu_reg_2024_1689_annex_vi)])]) :-
    implements(eu_reg_2024_1689_art_43_1),
    implements(eu_reg_2024_1689_art_3_27),
    implements(eu_reg_2024_1689_art_3_28).

condition_t(always, _, _, true).
condition_t(key(AttributeKey, Wanted), Completion, _, Truth) :-
    member(AttributeKey - Given, Completion),
    key_truth(Given, Wanted, Truth).
condition_t(before(DayName), _, AssessmentDate, Truth) :-
    implements(eu_reg_2024_1689_art_113),
    statutory_day(DayName, CalendarYear, Month, CalendarDay, _),
    LimitOrdinal #= CalendarYear * 10000 + Month * 100 + CalendarDay,
    date_ordinal(AssessmentDate, AssessedOrdinal),
    ordinal_before_t(AssessedOrdinal, LimitOrdinal, Truth).
condition_t(every(Parts), Completion, AssessmentDate, Truth) :-
    every_t(Parts, Completion, AssessmentDate, Truth).
condition_t(some(Parts), Completion, AssessmentDate, Truth) :-
    some_t(Parts, Completion, AssessmentDate, Truth).
condition_t(negated(PartCondition), Completion, AssessmentDate, Truth) :-
    condition_t(PartCondition, Completion, AssessmentDate, PartTruth),
    truth_negation(PartTruth, Truth).
condition_t(listed, Completion, AssessmentDate, Truth) :-
    implements(eu_reg_2024_1689_art_49_1),
    condition_t(negated(key(annex_iii_point, not_listed_in_annex_iii)), Completion, AssessmentDate, Truth).
condition_t(annex_iii_high_risk, Completion, AssessmentDate, Truth) :-
    implements(eu_reg_2024_1689_art_113_c_i),
    condition_t(every([listed, key(provider_concluded_under_article_6_3_that_the_system_is_not_high_risk, false)]), Completion, AssessmentDate, Truth).
condition_t(high_risk, Completion, AssessmentDate, Truth) :-
    implements(eu_reg_2024_1689_art_113_c),
    condition_t(some([annex_iii_high_risk, key(covered_by_union_harmonisation_legislation_listed_in_section_a_of_annex_i, true)]), Completion, AssessmentDate, Truth).
condition_t(secure_section_point, Completion, AssessmentDate, Truth) :-
    implements(eu_reg_2024_1689_art_49_4),
    condition_t(some([key(annex_iii_point, annex_iii_point_1), key(annex_iii_point, annex_iii_point_6), key(annex_iii_point, annex_iii_point_7)]), Completion, AssessmentDate, Truth).

key_truth(Value, Value, true).
key_truth(Given, Wanted, false) :-
    dif(Given, Wanted).

every_t([], _, _, true).
every_t([PartCondition|Parts], Completion, AssessmentDate, Truth) :-
    condition_t(PartCondition, Completion, AssessmentDate, PartTruth),
    every_remaining(PartTruth, Parts, Completion, AssessmentDate, Truth).

every_remaining(false, _, _, _, false).
every_remaining(true, Parts, Completion, AssessmentDate, Truth) :-
    every_t(Parts, Completion, AssessmentDate, Truth).

some_t([], _, _, false).
some_t([PartCondition|Parts], Completion, AssessmentDate, Truth) :-
    condition_t(PartCondition, Completion, AssessmentDate, PartTruth),
    some_remaining(PartTruth, Parts, Completion, AssessmentDate, Truth).

some_remaining(true, _, _, _, true).
some_remaining(false, Parts, Completion, AssessmentDate, Truth) :-
    some_t(Parts, Completion, AssessmentDate, Truth).

truth_negation(true, false).
truth_negation(false, true).

run_steps([step(Condition, Result, Citations)|Steps], Completion, AssessmentDate, Answer) :-
    condition_t(Condition, Completion, AssessmentDate, Truth),
    step_outcome(Truth, Result, Citations, Steps, Completion, AssessmentDate, Answer).

step_outcome(true, Result, Citations, _, _, _, answer(Result, SortedCitations)) :-
    sort(Citations, SortedCitations).
step_outcome(false, _, _, Steps, Completion, AssessmentDate, Answer) :-
    run_steps(Steps, Completion, AssessmentDate, Answer).

date_ordinal(date(CalendarYear, Month, CalendarDay), Ordinal) :-
    Ordinal #= CalendarYear * 10000 + Month * 100 + CalendarDay.

ordinal_before_t(Assessed, Limit, true) :-
    Assessed #< Limit.
ordinal_before_t(Assessed, Limit, false) :-
    Assessed #>= Limit.

date_before_t(EarlierDate, LaterDate, Truth) :-
    date_ordinal(EarlierDate, EarlierOrdinal),
    date_ordinal(LaterDate, LaterOrdinal),
    ordinal_before_t(EarlierOrdinal, LaterOrdinal, Truth).

valid_date_t(Term, false) :-
    var(Term).
valid_date_t(Term, Truth) :-
    nonvar(Term),
    Term = date(CalendarYear, Month, CalendarDay),
    integers_t([CalendarYear, Month, CalendarDay], Integers),
    date_range_t(Integers, CalendarYear, Month, CalendarDay, Truth).
valid_date_t(Term, false) :-
    nonvar(Term),
    Term \= date(_, _, _).

integers_t([], true).
integers_t([Candidate|Candidates], Truth) :-
    integer_t(Candidate, CandidateTruth),
    integers_remaining(CandidateTruth, Candidates, Truth).

integers_remaining(false, _, false).
integers_remaining(true, Candidates, Truth) :-
    integers_t(Candidates, Truth).

integer_t(Candidate, Truth) :-
    catch((must_be(integer, Candidate), IntegerTruth = true), _, IntegerTruth = false),
    Truth = IntegerTruth.

date_range_t(false, _, _, _, false).
date_range_t(true, CalendarYear, Month, CalendarDay, Truth) :-
    in_range_t(CalendarYear, 1, 9999, YearTruth),
    in_range_t(Month, 1, 12, MonthTruth),
    month_day_t(YearTruth, MonthTruth, CalendarYear, Month, CalendarDay, Truth).

month_day_t(false, _, _, _, _, false).
month_day_t(true, false, _, _, _, false).
month_day_t(true, true, CalendarYear, Month, CalendarDay, Truth) :-
    month_length(CalendarYear, Month, LastDay),
    in_range_t(CalendarDay, 1, LastDay, Truth).

in_range_t(Candidate, Lowest, Highest, true) :-
    Candidate #>= Lowest,
    Candidate #=< Highest.
in_range_t(Candidate, Lowest, _, false) :-
    Candidate #< Lowest.
in_range_t(Candidate, _, Highest, false) :-
    Candidate #> Highest.

month_length(_, Month, 31) :-
    memberd_t(Month, [1, 3, 5, 7, 8, 10, 12], true).
month_length(_, Month, 30) :-
    memberd_t(Month, [4, 6, 9, 11], true).
month_length(CalendarYear, 2, 29) :-
    leap_year_t(CalendarYear, true).
month_length(CalendarYear, 2, 28) :-
    leap_year_t(CalendarYear, false).

leap_year_t(CalendarYear, false) :-
    CalendarYear mod 4 #\= 0.
leap_year_t(CalendarYear, true) :-
    CalendarYear mod 4 #= 0,
    CalendarYear mod 100 #\= 0.
leap_year_t(CalendarYear, false) :-
    CalendarYear mod 100 #= 0,
    CalendarYear mod 400 #\= 0.
leap_year_t(CalendarYear, true) :-
    CalendarYear mod 400 #= 0.

keeping_end_ordinal(date(CalendarYear, Month, CalendarDay), EndOrdinal) :-
    implements(eu_reg_2024_1689_art_47_1),
    EndYear #= CalendarYear + 10,
    end_day_of_month(EndYear, Month, CalendarDay, EndDay),
    EndOrdinal #= EndYear * 10000 + Month * 100 + EndDay.

end_day_of_month(EndYear, 2, 29, 28) :-
    leap_year_t(EndYear, false).
end_day_of_month(EndYear, 2, 29, 29) :-
    leap_year_t(EndYear, true).
end_day_of_month(_, Month, CalendarDay, CalendarDay) :-
    dif(Month - CalendarDay, 2 - 29).

keeping_outcome(AssessedOrdinal, EndOrdinal, keeping_period_ended) :-
    implements(eu_reg_2024_1689_art_47_1),
    AssessedOrdinal #> EndOrdinal.
keeping_outcome(AssessedOrdinal, EndOrdinal, declaration_to_be_kept) :-
    implements(eu_reg_2024_1689_art_47_1),
    AssessedOrdinal #=< EndOrdinal.

argument_problem(true, _, []).
argument_problem(false, ArgumentName, [wrong_type(ArgumentName)]).

chosen_atom_t(Candidate, _, false) :-
    var(Candidate).
chosen_atom_t(Candidate, Allowed, Truth) :-
    nonvar(Candidate),
    memberd_t(Candidate, Allowed, Truth).

element_t(Element, Truth) :-
    findall(ElementName, element_rule(ElementName, _, _), ElementNames),
    chosen_atom_t(Element, ElementNames, Truth).

registrant_t(Registrant, Truth) :-
    chosen_atom_t(Registrant, [provider, deployer], Truth).

item_list_t(ItemList, Truth) :-
    findall(ListName, item_list(ListName, _, _), ListNames),
    chosen_atom_t(ItemList, ListNames, Truth).

all_problems(Profile, ArgumentProblems, AssessmentDate, Problems) :-
    conformity_marking_registration_input_problems(Profile, ProfileProblems),
    valid_date_t(AssessmentDate, DateTruth),
    argument_problem(DateTruth, assessment_date, DateProblems),
    append(ProfileProblems, ArgumentProblems, FrontProblems),
    append(FrontProblems, DateProblems, Problems).

status_query([Problem|Problems], _, _, _, input_problems([Problem|Problems]), []).
status_query([], Query, Profile, AssessmentDate, Result, Citations) :-
    condition_t(before(classification_applies_under_annex_iii), [], AssessmentDate, Early),
    dated_query(Early, Query, Profile, AssessmentDate, Result, Citations).

dated_query(true, _, _, _, not_applicable_on_date, Citations) :-
    implements(eu_reg_2024_1689_art_113_c_i),
    classification_date_step(step(_, not_applicable_on_date, Citations)).
dated_query(false, Query, Profile, AssessmentDate, Result, Citations) :-
    completed_query(Query, Profile, AssessmentDate, Result, Citations).

completed_query(Query, Profile, AssessmentDate, Result, Citations) :-
    query_keys(Query, QueryKeys),
    completion_template(QueryKeys, Profile, Completion, Variables),
    ladder(Query, Steps),
    findall(TableAssignment - TableAnswer, (run_steps(Steps, Completion, AssessmentDate, TableAnswer), label_variables(Variables, TableAssignment)), Table),
    findall(ListedAnswer, member(_ - ListedAnswer, Table), ListedAnswers),
    sort(ListedAnswers, DistinctAnswers),
    resolve_status(DistinctAnswers, Table, Variables, Query, Profile, QueryKeys, Result, Citations).

completion_template([], _, [], []).
completion_template([AttributeKey|AttributeKeys], Profile, [AttributeKey - Value|Entries], Variables) :-
    template_entry(Profile, AttributeKey, Value, KeyVariables),
    completion_template(AttributeKeys, Profile, Entries, LaterVariables),
    append(KeyVariables, LaterVariables, Variables).

template_entry(Profile, AttributeKey, Value, [variable(AttributeKey, absent, Value)]) :-
    profile_lacks(Profile, AttributeKey).
template_entry(Profile, AttributeKey, Value, [variable(AttributeKey, unsure, Value)]) :-
    profile_has(Profile, AttributeKey),
    profile_get(Profile, AttributeKey, Given),
    Given == unsure.
template_entry(Profile, AttributeKey, Given, []) :-
    profile_has(Profile, AttributeKey),
    profile_get(Profile, AttributeKey, Given),
    Given \== unsure.

label_variables([], []).
label_variables([variable(AttributeKey, VariableKind, Value)|Variables], [AttributeKey - Value|Assignment]) :-
    variable_domain(AttributeKey, VariableKind, Domain),
    member(Value, Domain),
    label_variables(Variables, Assignment).

variable_domain(annex_iii_point, absent, Representatives) :-
    annex_iii_point_representatives(Representatives).
variable_domain(AttributeKey, absent, [true, false]) :-
    dif(AttributeKey, annex_iii_point).
variable_domain(_, unsure, [true, false]).

absent_domain_size(AttributeKey, DomainSize) :-
    variable_domain(AttributeKey, absent, Domain),
    length(Domain, DomainSize).

variable_keys(Variables, VariableKind, AttributeKeys) :-
    findall(AttributeKey, member(variable(AttributeKey, VariableKind, _), Variables), AttributeKeys).

resolve_status([answer(Result, Citations)], _, _, _, _, _, Result, Citations).
resolve_status([_, _|_], Table, Variables, Query, Profile, QueryKeys, Result, []) :-
    variable_keys(Variables, absent, AbsentKeys),
    key_analyses(AbsentKeys, Table, Analyses),
    findall(analysis(AttributeKey, Bases), (member(analysis(AttributeKey, Bases), Analyses), Bases = [_|_]), Mattering),
    open_answer(Mattering, Table, Variables, Query, Profile, QueryKeys, Result).

open_answer([First|Others], _, _, _, _, _, indeterminate([MissingKey])) :-
    choose_missing([First|Others], [First|Others], MissingKey).
open_answer([], Table, Variables, Query, Profile, QueryKeys, needs_legal_review(open_textured(Judgement, Citation), [inputs_relied_on(Pairs)])) :-
    variable_keys(Variables, unsure, UnsureKeys),
    first_mattering(UnsureKeys, Table, Judgement),
    query_name(Query, QueryName),
    referral_row(QueryName, Judgement, Citation),
    relied_pairs(QueryKeys, Profile, Pairs).

key_analyses([], _, []).
key_analyses([AttributeKey|AttributeKeys], Table, [analysis(AttributeKey, Bases)|Analyses]) :-
    key_bases(AttributeKey, Table, Bases),
    key_analyses(AttributeKeys, Table, Analyses).

key_bases(AttributeKey, Table, Bases) :-
    findall(Others - TableAnswer, (member(Assignment - TableAnswer, Table), maplist(blank_pair(AttributeKey), Assignment, Others)), Witnessed),
    sort(Witnessed, Sorted),
    group_pairs_by_key(Sorted, Groups),
    findall(Others, (member(Others - Answers, Groups), Answers = [_, _|_]), Bases).

blank_pair(AttributeKey, EntryKey - _, EntryKey - blanked) :-
    EntryKey == AttributeKey.
blank_pair(AttributeKey, EntryKey - Value, EntryKey - Value) :-
    EntryKey \== AttributeKey.

values_in_bases(AttributeKey, Bases, Values) :-
    findall(Value, (member(Basis, Bases), member(AttributeKey - Value, Basis)), Found),
    sort(Found, Values).

choose_missing([analysis(Candidate, CandidateBases)|Remaining], Mattering, MissingKey) :-
    behind_any_t(Candidate, CandidateBases, Mattering, Behind),
    chosen_missing(Behind, Candidate, Remaining, Mattering, MissingKey).
choose_missing([], [analysis(Candidate, _)|_], Candidate).

chosen_missing(false, Candidate, _, _, Candidate).
chosen_missing(true, _, Remaining, Mattering, MissingKey) :-
    choose_missing(Remaining, Mattering, MissingKey).

behind_any_t(_, _, [], false).
behind_any_t(Candidate, CandidateBases, [analysis(Other, OtherBases)|Remaining], Truth) :-
    pair_behind_t(Candidate, CandidateBases, Other, OtherBases, PairTruth),
    behind_remaining(PairTruth, Candidate, CandidateBases, Remaining, Truth).

behind_remaining(true, _, _, _, true).
behind_remaining(false, Candidate, CandidateBases, Remaining, Truth) :-
    behind_any_t(Candidate, CandidateBases, Remaining, Truth).

pair_behind_t(Candidate, _, Other, _, false) :-
    Candidate == Other.
pair_behind_t(Candidate, CandidateBases, Other, OtherBases, Truth) :-
    Candidate \== Other,
    values_in_bases(Other, CandidateBases, OtherValues),
    length(OtherValues, OtherCount),
    absent_domain_size(Other, OtherSize),
    values_in_bases(Candidate, OtherBases, CandidateValues),
    length(CandidateValues, CandidateCount),
    absent_domain_size(Candidate, CandidateSize),
    behind_counts_t(OtherCount, OtherSize, CandidateCount, CandidateSize, Truth).

behind_counts_t(OtherCount, OtherSize, CandidateCount, CandidateSize, true) :-
    OtherCount #< OtherSize,
    CandidateCount #= CandidateSize.
behind_counts_t(OtherCount, OtherSize, _, _, false) :-
    OtherCount #>= OtherSize.
behind_counts_t(OtherCount, OtherSize, CandidateCount, CandidateSize, false) :-
    OtherCount #< OtherSize,
    CandidateCount #\= CandidateSize.

first_mattering([Candidate|Candidates], Table, Judgement) :-
    key_bases(Candidate, Table, Bases),
    mattering_choice(Bases, Candidate, Candidates, Table, Judgement).

mattering_choice([_|_], Candidate, _, _, Candidate).
mattering_choice([], _, Candidates, Table, Judgement) :-
    first_mattering(Candidates, Table, Judgement).

relied_pairs([], _, []).
relied_pairs([AttributeKey|AttributeKeys], Profile, Pairs) :-
    judgement_keys(Judgements),
    memberd_t(AttributeKey, Judgements, IsJudgement),
    relied_entry(IsJudgement, AttributeKey, Profile, Entry),
    relied_pairs(AttributeKeys, Profile, LaterPairs),
    append(Entry, LaterPairs, Pairs).

relied_entry(false, _, _, []).
relied_entry(true, AttributeKey, Profile, []) :-
    profile_lacks(Profile, AttributeKey).
relied_entry(true, AttributeKey, Profile, [AttributeKey - Value]) :-
    profile_has(Profile, AttributeKey),
    profile_get(Profile, AttributeKey, Value).

conformity_assessment_procedure(Profile, AssessmentDate, Result, Citations) :-
    all_problems(Profile, [], AssessmentDate, Problems),
    status_query(Problems, conformity_assessment_procedure, Profile, AssessmentDate, Result, Citations).

annex_vii_notified_body(Profile, AssessmentDate, Result, Citations) :-
    all_problems(Profile, [], AssessmentDate, Problems),
    status_query(Problems, annex_vii_notified_body, Profile, AssessmentDate, Result, Citations).

new_conformity_assessment_status(Profile, AssessmentDate, Result, Citations) :-
    all_problems(Profile, [], AssessmentDate, Problems),
    status_query(Problems, new_conformity_assessment_status, Profile, AssessmentDate, Result, Citations).

declaration_of_conformity_status(Profile, AssessmentDate, Result, Citations) :-
    all_problems(Profile, [], AssessmentDate, Problems),
    status_query(Problems, declaration_of_conformity_status, Profile, AssessmentDate, Result, Citations).

ce_marking_status(Profile, Element, AssessmentDate, Result, Citations) :-
    element_t(Element, ElementTruth),
    argument_problem(ElementTruth, element, ElementProblems),
    all_problems(Profile, ElementProblems, AssessmentDate, Problems),
    status_query(Problems, ce_marking_status(Element), Profile, AssessmentDate, Result, Citations).

registration_status(Profile, Registrant, AssessmentDate, Result, Citations) :-
    registrant_t(Registrant, RegistrantTruth),
    argument_problem(RegistrantTruth, registrant, RegistrantProblems),
    all_problems(Profile, RegistrantProblems, AssessmentDate, Problems),
    status_query(Problems, registration_status(Registrant), Profile, AssessmentDate, Result, Citations).

declaration_keeping_status(PlacingDate, AssessmentDate, Result, Citations) :-
    valid_date_t(PlacingDate, PlacingTruth),
    valid_date_t(AssessmentDate, AssessmentTruth),
    keeping_problems(PlacingTruth, AssessmentTruth, PlacingDate, AssessmentDate, Problems),
    keeping_answer(Problems, PlacingDate, AssessmentDate, Result, Citations).

keeping_problems(false, false, _, _, [wrong_type(placing_date), wrong_type(assessment_date)]).
keeping_problems(false, true, _, _, [wrong_type(placing_date)]).
keeping_problems(true, false, _, _, [wrong_type(assessment_date)]).
keeping_problems(true, true, PlacingDate, AssessmentDate, Problems) :-
    date_before_t(AssessmentDate, PlacingDate, Earlier),
    order_problems(Earlier, Problems).

order_problems(true, [wrong_type(assessment_date)]).
order_problems(false, []).

keeping_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
keeping_answer([], PlacingDate, AssessmentDate, Result, [cite(eu_reg_2024_1689_art_47_1)]) :-
    keeping_end_ordinal(PlacingDate, EndOrdinal),
    date_ordinal(AssessmentDate, AssessedOrdinal),
    keeping_outcome(AssessedOrdinal, EndOrdinal, Result).

listed_items(ItemList, input_problems([wrong_type(item_list)]), []) :-
    item_list_t(ItemList, false).
listed_items(ItemList, Items, Citations) :-
    item_list_t(ItemList, true),
    implements(eu_reg_2024_1689_annex_viii),
    item_list(ItemList, Items, Citations).

decide_conformity_marking_registration(Request, conformity_marking_registration_verdict(Status, Citations)) :-
    request_answer(Request, Status, Citations).

request_answer(conformity_assessment_procedure(Profile, AssessmentDate), Status, Citations) :-
    conformity_assessment_procedure(Profile, AssessmentDate, Status, Citations).
request_answer(annex_vii_notified_body(Profile, AssessmentDate), Status, Citations) :-
    annex_vii_notified_body(Profile, AssessmentDate, Status, Citations).
request_answer(new_conformity_assessment_status(Profile, AssessmentDate), Status, Citations) :-
    new_conformity_assessment_status(Profile, AssessmentDate, Status, Citations).
request_answer(declaration_of_conformity_status(Profile, AssessmentDate), Status, Citations) :-
    declaration_of_conformity_status(Profile, AssessmentDate, Status, Citations).
request_answer(declaration_keeping_status(PlacingDate, AssessmentDate), Status, Citations) :-
    declaration_keeping_status(PlacingDate, AssessmentDate, Status, Citations).
request_answer(ce_marking_status(Profile, Element, AssessmentDate), Status, Citations) :-
    ce_marking_status(Profile, Element, AssessmentDate, Status, Citations).
request_answer(registration_status(Profile, Registrant, AssessmentDate), Status, Citations) :-
    registration_status(Profile, Registrant, AssessmentDate, Status, Citations).
request_answer(listed_items(ItemList), Items, Citations) :-
    listed_items(ItemList, Items, Citations).

conformity_marking_registration_status(Request, Status) :-
    decide_conformity_marking_registration(Request, conformity_marking_registration_verdict(Status, _Citations)).

conformity_marking_registration_checklist(Request, [item(QueryName, Status, Citations)]) :-
    decide_conformity_marking_registration(Request, conformity_marking_registration_verdict(Status, Citations)),
    functor(Request, QueryName, _).

conformity_marking_registration_decision_resolvable(Request) :-
    decide_conformity_marking_registration(Request, _Verdict).

transition_free_attributes(Point, [attribute(annex_iii_point, Point), attribute(provider_concluded_under_article_6_3_that_the_system_is_not_high_risk, false), attribute(covered_by_union_harmonisation_legislation_listed_in_section_a_of_annex_i, false), attribute(component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027, false), attribute(placed_on_the_market_or_put_into_service_before_the_application_day, false), attribute(significant_changes_in_design_from_the_application_day, false), attribute(intended_to_be_used_by_public_authorities, false)]).

procedure_attributes(AppliedInFull, [attribute(harmonised_standards_or_common_specifications_applied_in_full, AppliedInFull), attribute(applied_harmonised_standard_published_with_a_restriction, false), attribute(harmonisation_legislation_offers_an_option_without_third_party_conformity_assessment, false)]).

procedure_profile(Point, AppliedInFull, Profile) :-
    transition_free_attributes(Point, BaseAttributes),
    procedure_attributes(AppliedInFull, ProcedureAttributes),
    append(BaseAttributes, ProcedureAttributes, Profile).

test(point_two_follows_internal_control) :-
    procedure_profile(annex_iii_point_2, true, Profile),
    conformity_assessment_procedure(Profile, date(2029, 1, 1), internal_control_under_annex_vi, Citations),
    sort(Citations, [cite(eu_reg_2024_1689_annex_vi), cite(eu_reg_2024_1689_art_43_2)]).
test(point_one_without_full_standards_follows_annex_vii) :-
    procedure_profile(annex_iii_point_1, false, Profile),
    conformity_assessment_procedure(Profile, date(2029, 1, 1), notified_body_procedure_under_annex_vii, _).
test(point_one_with_full_standards_has_the_choice) :-
    procedure_profile(annex_iii_point_1, true, Profile),
    conformity_assessment_procedure(Profile, date(2029, 1, 1), choice_of_internal_control_under_annex_vi_or_notified_body_procedure_under_annex_vii, _).
test(one_solution_only) :-
    procedure_profile(annex_iii_point_1, true, Profile),
    findall(Result, conformity_assessment_procedure(Profile, date(2029, 1, 1), Result, _), Results),
    length(Results, 1).
test(before_the_classification_day_nothing_applies) :-
    conformity_assessment_procedure([], date(2027, 12, 1), not_applicable_on_date, Citations),
    sort(Citations, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)]).
test(on_the_classification_day_the_rule_applies) :-
    procedure_profile(annex_iii_point_2, true, Profile),
    conformity_assessment_procedure(Profile, date(2027, 12, 2), internal_control_under_annex_vi, _).
test(section_a_only_waits_for_august_2028) :-
    transition_free_attributes(not_listed_in_annex_iii, BaseAttributes),
    procedure_attributes(true, ProcedureAttributes),
    append([attribute(covered_by_union_harmonisation_legislation_listed_in_section_a_of_annex_i, true)], [], CoveredAttributes),
    append(CoveredAttributes, ProcedureAttributes, LaterAttributes),
    BaseAttributes = [PointAttribute, ConcludedAttribute, _|OtherAttributes],
    append([PointAttribute, ConcludedAttribute|LaterAttributes], OtherAttributes, Profile),
    conformity_assessment_procedure(Profile, date(2028, 1, 1), not_applicable_on_date, Citations),
    sort(Citations, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_ii)]).
test(not_listed_and_not_covered_is_not_high_risk) :-
    procedure_profile(not_listed_in_annex_iii, true, Profile),
    conformity_assessment_procedure(Profile, date(2029, 1, 1), not_high_risk_under_annex_iii_or_section_a_of_annex_i, _).
test(a_missing_point_is_named) :-
    procedure_profile(annex_iii_point_2, true, [_|Profile]),
    conformity_assessment_procedure(Profile, date(2029, 1, 1), indeterminate([annex_iii_point]), []).
test(an_unsure_substantial_modification_is_referred) :-
    transition_free_attributes(annex_iii_point_3, BaseAttributes),
    append(BaseAttributes, [attribute(already_subject_to_a_conformity_assessment_procedure, true), attribute(change_pre_determined_for_a_system_that_continues_to_learn, false), attribute(substantial_modification, unsure)], Profile),
    new_conformity_assessment_status(Profile, date(2029, 1, 1), Result, Citations),
    Result == needs_legal_review(open_textured(substantial_modification, cite(eu_reg_2024_1689_art_3_23)), [inputs_relied_on([significant_changes_in_design_from_the_application_day - false, intended_to_be_used_by_public_authorities - false, substantial_modification - unsure])]),
    Citations == [].
test(a_substantial_modification_needs_a_new_assessment) :-
    transition_free_attributes(annex_iii_point_3, BaseAttributes),
    append(BaseAttributes, [attribute(already_subject_to_a_conformity_assessment_procedure, true), attribute(change_pre_determined_for_a_system_that_continues_to_learn, false), attribute(substantial_modification, true)], Profile),
    new_conformity_assessment_status(Profile, date(2029, 1, 1), new_conformity_assessment_required, _).
test(the_end_day_of_a_leap_day_placing_is_kept) :-
    declaration_keeping_status(date(2028, 2, 29), date(2038, 2, 28), declaration_to_be_kept, [cite(eu_reg_2024_1689_art_47_1)]).
test(the_day_after_the_end_day_has_ended) :-
    declaration_keeping_status(date(2028, 2, 29), date(2038, 3, 1), keeping_period_ended, _).
test(an_assessment_before_placing_is_a_problem) :-
    declaration_keeping_status(date(2030, 1, 1), date(2029, 1, 1), input_problems([wrong_type(assessment_date)]), []).
test(an_impossible_date_is_a_problem) :-
    conformity_assessment_procedure([], date(2029, 2, 30), input_problems([wrong_type(assessment_date)]), []).
test(an_unknown_key_is_a_problem) :-
    conformity_assessment_procedure([attribute(colour, red)], date(2029, 1, 1), input_problems([unknown_key(colour)]), []).
test(a_wrong_element_is_a_problem) :-
    ce_marking_status([], banner, date(2029, 1, 1), input_problems([wrong_type(element)]), []).
test(a_digital_system_uses_the_digital_marking) :-
    transition_free_attributes(annex_iii_point_4, BaseAttributes),
    append(BaseAttributes, [attribute(provided_digitally, true), attribute(affixing_to_the_system_possible_and_warranted, true), attribute(notified_body_involved_in_the_conformity_assessment, false), attribute(other_union_law_provides_for_affixing_the_ce_marking, false)], Profile),
    ce_marking_status(Profile, digital_ce_marking, date(2029, 1, 1), marking_element_required, _).
test(the_section_b_list_has_seven_items) :-
    listed_items(annex_viii_section_b, Items, _),
    length(Items, 7).
test(an_unknown_list_is_a_problem) :-
    listed_items(annex_x, input_problems([wrong_type(item_list)]), []).
test(a_point_two_provider_registers_at_national_level) :-
    transition_free_attributes(annex_iii_point_2, BaseAttributes),
    append(BaseAttributes, [attribute(deployer_is_a_public_authority_or_union_institution_body_office_or_agency_or_acts_on_their_behalf, false)], Profile),
    registration_status(Profile, provider, date(2029, 1, 1), registration_at_national_level, _).
test(a_private_deployer_has_no_registration_duty) :-
    transition_free_attributes(annex_iii_point_4, BaseAttributes),
    append(BaseAttributes, [attribute(deployer_is_a_public_authority_or_union_institution_body_office_or_agency_or_acts_on_their_behalf, false)], Profile),
    registration_status(Profile, deployer, date(2029, 1, 1), no_registration_duty, [cite(eu_reg_2024_1689_art_49_3)]).
test(an_empty_registration_profile_names_the_point) :-
    registration_status([], provider, date(2029, 1, 1), indeterminate([annex_iii_point]), []).
test(a_wrong_registrant_is_a_problem) :-
    registration_status([], importer, date(2029, 1, 1), input_problems([wrong_type(registrant)]), []).

test(point_two_is_not_the_annex_vii_procedure, fail) :-
    procedure_profile(annex_iii_point_2, true, Profile),
    conformity_assessment_procedure(Profile, date(2029, 1, 1), notified_body_procedure_under_annex_vii, _).
test(the_day_after_the_end_day_is_not_kept, fail) :-
    declaration_keeping_status(date(2028, 2, 29), date(2038, 3, 1), declaration_to_be_kept, _).
