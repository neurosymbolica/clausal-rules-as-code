% SPDX-License-Identifier: EUPL-1.2
:- module(m__de_cybersecurity_bsig_entities_and_registration___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_kernel, [bsig_entities_and_registration_input_problems/2]).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_citations, [citation/2, implements/1]).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_bsig_entities_and_registration, [address_and_current_contact_details_with_public_ip_address_ranges/0, address_of_main_establishment_and_other_establishments_or_of_representative/0, besonders_wichtige_einrichtung/0, bsig_entities_and_registration_checklist/2, bsig_entities_and_registration_decision_resolvable/1, bsig_entities_and_registration_status/2, bsig_entities_and_registration_status_values/1, bsig_entity_class/3, bsig_registration_change_deadline/5, bsig_registration_content/4, bsig_registration_deadline/5, bsig_registration_duty/3, competent_federal_and_land_supervisory_authorities/0, current_contact_details_of_the_einrichtung_and_of_its_representative/0, decide_bsig_entities_and_registration/2, einrichtung_der_bundesverwaltung/0, member_states_in_which_services_of_the_einrichtungsarten_are_provided/0, member_states_in_which_the_einrichtung_provides_services/0, name_legal_form_and_commercial_register_number/0, name_of_the_einrichtung/0, no_registration_duty/0, not_covered/0, outside_the_act/0, public_ip_address_ranges_of_the_einrichtung/0, registration_duty_section_33/0, registration_duty_section_34/0, registration_duty_sections_33_and_34/0, relevant_sector_or_branche/0, sector_branche_and_einrichtungsart_as_in_anlage_1/0, wichtige_einrichtung/0]).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_queries, [bsig_entities_and_registration_profile_keys/1, bsig_entities_and_registration_what_if/4]).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_fixtures, [bsig_entities_and_registration_assess/2, bsig_entities_and_registration_profile_for/2, bsig_entities_and_registration_subject/1]).

root_export(activities_of_the_einrichtungsart_negligible).
root_export(address_and_current_contact_details_with_public_ip_address_ranges).
root_export(address_of_main_establishment_and_other_establishments_or_of_representative).
root_export(anlage_1_nummer_1_1_1).
root_export(anlage_1_nummer_1_1_2).
root_export(anlage_1_nummer_1_1_3).
root_export(anlage_1_nummer_1_1_4).
root_export(anlage_1_nummer_1_1_5).
root_export(anlage_1_nummer_1_1_6).
root_export(anlage_1_nummer_1_1_7).
root_export(anlage_1_nummer_1_1_8).
root_export(anlage_1_nummer_1_1_9).
root_export(anlage_1_nummer_1_2_1).
root_export(anlage_1_nummer_1_3_1).
root_export(anlage_1_nummer_1_3_2).
root_export(anlage_1_nummer_1_3_3).
root_export(anlage_1_nummer_1_4_1).
root_export(anlage_1_nummer_1_4_2).
root_export(anlage_1_nummer_1_4_3).
root_export(anlage_1_nummer_1_4_4).
root_export(anlage_1_nummer_1_4_5).
root_export(anlage_1_nummer_1_4_6).
root_export(anlage_1_nummer_1_4_7).
root_export(anlage_1_nummer_1_4_8).
root_export(anlage_1_nummer_2_1_1).
root_export(anlage_1_nummer_2_1_2).
root_export(anlage_1_nummer_2_1_3).
root_export(anlage_1_nummer_2_2_1).
root_export(anlage_1_nummer_2_2_2).
root_export(anlage_1_nummer_2_3_1).
root_export(anlage_1_nummer_2_3_2).
root_export(anlage_1_nummer_2_3_3).
root_export(anlage_1_nummer_2_4_1).
root_export(anlage_1_nummer_2_4_2).
root_export(anlage_1_nummer_3_1_1).
root_export(anlage_1_nummer_3_2_1).
root_export(anlage_1_nummer_3_2_2).
root_export(anlage_1_nummer_4_1_1).
root_export(anlage_1_nummer_4_1_2).
root_export(anlage_1_nummer_4_1_3).
root_export(anlage_1_nummer_4_1_4).
root_export(anlage_1_nummer_4_1_5).
root_export(anlage_1_nummer_5_1_1).
root_export(anlage_1_nummer_5_2_1).
root_export(anlage_1_nummer_6_1_1).
root_export(anlage_1_nummer_6_1_10).
root_export(anlage_1_nummer_6_1_11).
root_export(anlage_1_nummer_6_1_2).
root_export(anlage_1_nummer_6_1_3).
root_export(anlage_1_nummer_6_1_4).
root_export(anlage_1_nummer_6_1_5).
root_export(anlage_1_nummer_6_1_6).
root_export(anlage_1_nummer_6_1_7).
root_export(anlage_1_nummer_6_1_8).
root_export(anlage_1_nummer_6_1_9).
root_export(anlage_1_nummer_7_1_1).
root_export(anlage_2_nummer_1_1_1).
root_export(anlage_2_nummer_2_1_1).
root_export(anlage_2_nummer_3_1_1).
root_export(anlage_2_nummer_4_1_1).
root_export(anlage_2_nummer_5_1_1).
root_export(anlage_2_nummer_5_2_1).
root_export(anlage_2_nummer_5_3_1).
root_export(anlage_2_nummer_5_4_1).
root_export(anlage_2_nummer_5_5_1).
root_export(anlage_2_nummer_5_6_1).
root_export(anlage_2_nummer_6_1_1).
root_export(anlage_2_nummer_6_1_2).
root_export(anlage_2_nummer_6_1_3).
root_export(anlage_2_nummer_7_1_1).
root_export(annual_balance_sheet_total_euro).
root_export(annual_turnover_euro).
root_export(besonders_wichtige_einrichtung).
root_export(competent_federal_and_land_supervisory_authorities).
root_export(content).
root_export(current_contact_details_of_the_einrichtung_and_of_its_representative).
root_export(domain_name_registry_dienstleister).
root_export(duplicate_key).
root_export(einrichtung_der_bundesverwaltung).
root_export(einrichtungsart).
root_export(einrichtungsart_named_in_section_60_absatz_1_satz_1).
root_export(employee_count).
root_export(entity_of_the_federal_administration).
root_export(excluded_under_section_28_absatz_8).
root_export(federal_body_named_in_section_29_absatz_3).
root_export(indeterminate).
root_export(input_problems).
root_export(inputs_relied_on).
root_export(member_states_in_which_services_of_the_einrichtungsarten_are_provided).
root_export(member_states_in_which_the_einrichtung_provides_services).
root_export(name_legal_form_and_commercial_register_number).
root_export(name_of_the_einrichtung).
root_export(needs_legal_review).
root_export(no_registration_duty).
root_export(none_of_the_listed_einrichtungsarten).
root_export(not_covered).
root_export(notify_without_undue_delay_and_at_the_latest_by).
root_export(offers_goods_or_services_for_payment).
root_export(open_textured).
root_export(operator_of_critical_facility).
root_export(outside_the_act).
root_export(provenance).
root_export(public_ip_address_ranges_of_the_einrichtung).
root_export(qualified_trust_service_provider).
root_export(register_by).
root_export(registration_duty_section_33).
root_export(registration_duty_section_34).
root_export(registration_duty_sections_33_and_34).
root_export(relevant_sector_or_branche).
root_export(section_33).
root_export(section_34).
root_export(sector_branche_and_einrichtungsart_as_in_anlage_1).
root_export(unknown_key).
root_export(unsure).
root_export(wichtige_einrichtung).
root_export(wrong_type).
