% SPDX-License-Identifier: EUPL-1.2
:- module(m__de_cybersecurity_bsig_entities_and_registration_fixtures, [bsig_entities_and_registration_subject/1, bsig_entities_and_registration_profile_for/2, bsig_entities_and_registration_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_bsig_entities_and_registration, [decide_bsig_entities_and_registration/2]).

bsig_entities_and_registration_subject(dns_service_provider_small).
bsig_entities_and_registration_subject(no_listed_einrichtungsart_small).
bsig_entities_and_registration_subject(telecommunications_at_fifty_employees).
bsig_entities_and_registration_subject(telecommunications_at_forty_nine_employees).
bsig_entities_and_registration_subject(telecommunications_above_ten_million).
bsig_entities_and_registration_subject(telecommunications_balance_at_ten_million).
bsig_entities_and_registration_subject(anlage_1_at_two_hundred_fifty_employees).
bsig_entities_and_registration_subject(anlage_1_at_two_hundred_forty_nine_employees).
bsig_entities_and_registration_subject(anlage_1_at_fifty_employees).
bsig_entities_and_registration_subject(anlage_1_at_forty_nine_employees).
bsig_entities_and_registration_subject(anlage_1_large_money).
bsig_entities_and_registration_subject(anlage_1_turnover_at_fifty_million).
bsig_entities_and_registration_subject(anlage_1_balance_at_forty_three_million).
bsig_entities_and_registration_subject(anlage_1_medium_money).
bsig_entities_and_registration_subject(anlage_1_turnover_at_ten_million).
bsig_entities_and_registration_subject(anlage_2_at_fifty_employees).
bsig_entities_and_registration_subject(anlage_2_at_forty_nine_employees).
bsig_entities_and_registration_subject(anlage_2_at_two_hundred_fifty_employees).
bsig_entities_and_registration_subject(non_qualified_trust_large).
bsig_entities_and_registration_subject(non_qualified_trust_at_two_hundred_forty_nine_employees).
bsig_entities_and_registration_subject(non_qualified_trust_small).
bsig_entities_and_registration_subject(domain_name_registry_service).
bsig_entities_and_registration_subject(qualified_trust_small).
bsig_entities_and_registration_subject(anlage_1_not_for_payment).
bsig_entities_and_registration_subject(anlage_1_negligible_activities).
bsig_entities_and_registration_subject(critical_facility_operator).
bsig_entities_and_registration_subject(outside_the_act_operator).
bsig_entities_and_registration_subject(federal_administration_entity).
bsig_entities_and_registration_subject(federal_administration_operator).
bsig_entities_and_registration_subject(federal_intelligence_body).
bsig_entities_and_registration_subject(section_60_entity).
bsig_entities_and_registration_subject(operator_named_in_section_60).
bsig_entities_and_registration_subject(negligible_unsure_anlage_2).
bsig_entities_and_registration_subject(empty_profile).

standard_entity(Einrichtungsart, EmployeeCount, TurnoverEuro, BalanceSheetTotalEuro, Profile) :-
    Profile = [attribute(excluded_under_section_28_absatz_8, false), attribute(operator_of_critical_facility, false), attribute(entity_of_the_federal_administration, false), attribute(einrichtungsart, Einrichtungsart), attribute(qualified_trust_service_provider, false), attribute(offers_goods_or_services_for_payment, true), attribute(activities_of_the_einrichtungsart_negligible, false), attribute(employee_count, EmployeeCount), attribute(annual_turnover_euro, TurnoverEuro), attribute(annual_balance_sheet_total_euro, BalanceSheetTotalEuro), attribute(federal_body_named_in_section_29_absatz_3, false), attribute(einrichtungsart_named_in_section_60_absatz_1_satz_1, false)].

bsig_entities_and_registration_profile_for(dns_service_provider_small, Profile) :-
    standard_entity(anlage_1_nummer_6_1_2, 1, 0, 0, Profile).
bsig_entities_and_registration_profile_for(no_listed_einrichtungsart_small, Profile) :-
    standard_entity(none_of_the_listed_einrichtungsarten, 1, 0, 0, Profile).
bsig_entities_and_registration_profile_for(telecommunications_at_fifty_employees, Profile) :-
    standard_entity(anlage_1_nummer_6_1_9, 50, 0, 0, Profile).
bsig_entities_and_registration_profile_for(telecommunications_at_forty_nine_employees, Profile) :-
    standard_entity(anlage_1_nummer_6_1_9, 49, 0, 0, Profile).
bsig_entities_and_registration_profile_for(telecommunications_above_ten_million, Profile) :-
    standard_entity(anlage_1_nummer_6_1_8, 10, 10000001, 10000001, Profile).
bsig_entities_and_registration_profile_for(telecommunications_balance_at_ten_million, Profile) :-
    standard_entity(anlage_1_nummer_6_1_8, 10, 10000001, 10000000, Profile).
bsig_entities_and_registration_profile_for(anlage_1_at_two_hundred_fifty_employees, Profile) :-
    standard_entity(anlage_1_nummer_1_1_1, 250, 0, 0, Profile).
bsig_entities_and_registration_profile_for(anlage_1_at_two_hundred_forty_nine_employees, Profile) :-
    standard_entity(anlage_1_nummer_1_1_1, 249, 0, 0, Profile).
bsig_entities_and_registration_profile_for(anlage_1_at_fifty_employees, Profile) :-
    standard_entity(anlage_1_nummer_3_1_1, 50, 0, 0, Profile).
bsig_entities_and_registration_profile_for(anlage_1_at_forty_nine_employees, Profile) :-
    standard_entity(anlage_1_nummer_3_1_1, 49, 0, 0, Profile).
bsig_entities_and_registration_profile_for(anlage_1_large_money, Profile) :-
    standard_entity(anlage_1_nummer_6_1_4, 10, 50000001, 43000001, Profile).
bsig_entities_and_registration_profile_for(anlage_1_turnover_at_fifty_million, Profile) :-
    standard_entity(anlage_1_nummer_6_1_4, 10, 50000000, 43000001, Profile).
bsig_entities_and_registration_profile_for(anlage_1_balance_at_forty_three_million, Profile) :-
    standard_entity(anlage_1_nummer_6_1_4, 10, 50000001, 43000000, Profile).
bsig_entities_and_registration_profile_for(anlage_1_medium_money, Profile) :-
    standard_entity(anlage_1_nummer_6_1_5, 10, 10000001, 10000001, Profile).
bsig_entities_and_registration_profile_for(anlage_1_turnover_at_ten_million, Profile) :-
    standard_entity(anlage_1_nummer_6_1_5, 10, 10000000, 10000001, Profile).
bsig_entities_and_registration_profile_for(anlage_2_at_fifty_employees, Profile) :-
    standard_entity(anlage_2_nummer_7_1_1, 50, 0, 0, Profile).
bsig_entities_and_registration_profile_for(anlage_2_at_forty_nine_employees, Profile) :-
    standard_entity(anlage_2_nummer_7_1_1, 49, 0, 0, Profile).
bsig_entities_and_registration_profile_for(anlage_2_at_two_hundred_fifty_employees, Profile) :-
    standard_entity(anlage_2_nummer_6_1_1, 250, 0, 0, Profile).
bsig_entities_and_registration_profile_for(non_qualified_trust_large, Profile) :-
    standard_entity(anlage_1_nummer_6_1_7, 250, 0, 0, Profile).
bsig_entities_and_registration_profile_for(non_qualified_trust_at_two_hundred_forty_nine_employees, Profile) :-
    standard_entity(anlage_1_nummer_6_1_7, 249, 0, 0, Profile).
bsig_entities_and_registration_profile_for(non_qualified_trust_small, Profile) :-
    standard_entity(anlage_1_nummer_6_1_7, 1, 0, 0, Profile).
bsig_entities_and_registration_profile_for(domain_name_registry_service, Profile) :-
    standard_entity(domain_name_registry_dienstleister, 1, 0, 0, Profile).
bsig_entities_and_registration_profile_for(qualified_trust_small, Profile) :-
    Profile = [attribute(excluded_under_section_28_absatz_8, false), attribute(operator_of_critical_facility, false), attribute(entity_of_the_federal_administration, false), attribute(einrichtungsart, anlage_1_nummer_6_1_7), attribute(qualified_trust_service_provider, true), attribute(offers_goods_or_services_for_payment, true), attribute(activities_of_the_einrichtungsart_negligible, false), attribute(employee_count, 1), attribute(annual_turnover_euro, 0), attribute(annual_balance_sheet_total_euro, 0), attribute(federal_body_named_in_section_29_absatz_3, false), attribute(einrichtungsart_named_in_section_60_absatz_1_satz_1, false)].
bsig_entities_and_registration_profile_for(anlage_1_not_for_payment, Profile) :-
    Profile = [attribute(excluded_under_section_28_absatz_8, false), attribute(operator_of_critical_facility, false), attribute(entity_of_the_federal_administration, false), attribute(einrichtungsart, anlage_1_nummer_1_1_1), attribute(qualified_trust_service_provider, false), attribute(offers_goods_or_services_for_payment, false), attribute(activities_of_the_einrichtungsart_negligible, false), attribute(employee_count, 250), attribute(annual_turnover_euro, 0), attribute(annual_balance_sheet_total_euro, 0), attribute(federal_body_named_in_section_29_absatz_3, false), attribute(einrichtungsart_named_in_section_60_absatz_1_satz_1, false)].
bsig_entities_and_registration_profile_for(anlage_1_negligible_activities, Profile) :-
    Profile = [attribute(excluded_under_section_28_absatz_8, false), attribute(operator_of_critical_facility, false), attribute(entity_of_the_federal_administration, false), attribute(einrichtungsart, anlage_1_nummer_1_1_1), attribute(qualified_trust_service_provider, false), attribute(offers_goods_or_services_for_payment, true), attribute(activities_of_the_einrichtungsart_negligible, true), attribute(employee_count, 250), attribute(annual_turnover_euro, 0), attribute(annual_balance_sheet_total_euro, 0), attribute(federal_body_named_in_section_29_absatz_3, false), attribute(einrichtungsart_named_in_section_60_absatz_1_satz_1, false)].
bsig_entities_and_registration_profile_for(critical_facility_operator, Profile) :-
    Profile = [attribute(excluded_under_section_28_absatz_8, false), attribute(operator_of_critical_facility, true), attribute(entity_of_the_federal_administration, false), attribute(einrichtungsart, none_of_the_listed_einrichtungsarten), attribute(qualified_trust_service_provider, false), attribute(offers_goods_or_services_for_payment, true), attribute(activities_of_the_einrichtungsart_negligible, false), attribute(employee_count, 1), attribute(annual_turnover_euro, 0), attribute(annual_balance_sheet_total_euro, 0), attribute(federal_body_named_in_section_29_absatz_3, false), attribute(einrichtungsart_named_in_section_60_absatz_1_satz_1, false)].
bsig_entities_and_registration_profile_for(outside_the_act_operator, Profile) :-
    Profile = [attribute(excluded_under_section_28_absatz_8, true), attribute(operator_of_critical_facility, true), attribute(entity_of_the_federal_administration, false), attribute(einrichtungsart, none_of_the_listed_einrichtungsarten), attribute(qualified_trust_service_provider, false), attribute(offers_goods_or_services_for_payment, true), attribute(activities_of_the_einrichtungsart_negligible, false), attribute(employee_count, 1), attribute(annual_turnover_euro, 0), attribute(annual_balance_sheet_total_euro, 0), attribute(federal_body_named_in_section_29_absatz_3, false), attribute(einrichtungsart_named_in_section_60_absatz_1_satz_1, true)].
bsig_entities_and_registration_profile_for(federal_administration_entity, Profile) :-
    Profile = [attribute(excluded_under_section_28_absatz_8, false), attribute(operator_of_critical_facility, false), attribute(entity_of_the_federal_administration, true), attribute(einrichtungsart, none_of_the_listed_einrichtungsarten), attribute(qualified_trust_service_provider, false), attribute(offers_goods_or_services_for_payment, true), attribute(activities_of_the_einrichtungsart_negligible, false), attribute(employee_count, 1), attribute(annual_turnover_euro, 0), attribute(annual_balance_sheet_total_euro, 0), attribute(federal_body_named_in_section_29_absatz_3, false), attribute(einrichtungsart_named_in_section_60_absatz_1_satz_1, false)].
bsig_entities_and_registration_profile_for(federal_administration_operator, Profile) :-
    Profile = [attribute(excluded_under_section_28_absatz_8, false), attribute(operator_of_critical_facility, true), attribute(entity_of_the_federal_administration, true), attribute(einrichtungsart, none_of_the_listed_einrichtungsarten), attribute(qualified_trust_service_provider, false), attribute(offers_goods_or_services_for_payment, true), attribute(activities_of_the_einrichtungsart_negligible, false), attribute(employee_count, 1), attribute(annual_turnover_euro, 0), attribute(annual_balance_sheet_total_euro, 0), attribute(federal_body_named_in_section_29_absatz_3, false), attribute(einrichtungsart_named_in_section_60_absatz_1_satz_1, false)].
bsig_entities_and_registration_profile_for(federal_intelligence_body, Profile) :-
    Profile = [attribute(excluded_under_section_28_absatz_8, false), attribute(operator_of_critical_facility, false), attribute(entity_of_the_federal_administration, true), attribute(einrichtungsart, none_of_the_listed_einrichtungsarten), attribute(qualified_trust_service_provider, false), attribute(offers_goods_or_services_for_payment, true), attribute(activities_of_the_einrichtungsart_negligible, false), attribute(employee_count, 1), attribute(annual_turnover_euro, 0), attribute(annual_balance_sheet_total_euro, 0), attribute(federal_body_named_in_section_29_absatz_3, true), attribute(einrichtungsart_named_in_section_60_absatz_1_satz_1, true)].
bsig_entities_and_registration_profile_for(section_60_entity, Profile) :-
    Profile = [attribute(excluded_under_section_28_absatz_8, false), attribute(operator_of_critical_facility, false), attribute(entity_of_the_federal_administration, false), attribute(einrichtungsart, none_of_the_listed_einrichtungsarten), attribute(qualified_trust_service_provider, false), attribute(offers_goods_or_services_for_payment, true), attribute(activities_of_the_einrichtungsart_negligible, false), attribute(employee_count, 1), attribute(annual_turnover_euro, 0), attribute(annual_balance_sheet_total_euro, 0), attribute(federal_body_named_in_section_29_absatz_3, false), attribute(einrichtungsart_named_in_section_60_absatz_1_satz_1, true)].
bsig_entities_and_registration_profile_for(operator_named_in_section_60, Profile) :-
    Profile = [attribute(excluded_under_section_28_absatz_8, false), attribute(operator_of_critical_facility, true), attribute(entity_of_the_federal_administration, false), attribute(einrichtungsart, none_of_the_listed_einrichtungsarten), attribute(qualified_trust_service_provider, false), attribute(offers_goods_or_services_for_payment, true), attribute(activities_of_the_einrichtungsart_negligible, false), attribute(employee_count, 1), attribute(annual_turnover_euro, 0), attribute(annual_balance_sheet_total_euro, 0), attribute(federal_body_named_in_section_29_absatz_3, false), attribute(einrichtungsart_named_in_section_60_absatz_1_satz_1, true)].
bsig_entities_and_registration_profile_for(negligible_unsure_anlage_2, Profile) :-
    Profile = [attribute(excluded_under_section_28_absatz_8, false), attribute(operator_of_critical_facility, false), attribute(entity_of_the_federal_administration, false), attribute(einrichtungsart, anlage_2_nummer_7_1_1), attribute(qualified_trust_service_provider, false), attribute(offers_goods_or_services_for_payment, true), attribute(activities_of_the_einrichtungsart_negligible, unsure), attribute(employee_count, 60), attribute(annual_turnover_euro, 0), attribute(annual_balance_sheet_total_euro, 0), attribute(federal_body_named_in_section_29_absatz_3, false), attribute(einrichtungsart_named_in_section_60_absatz_1_satz_1, false)].
bsig_entities_and_registration_profile_for(empty_profile, []).

bsig_entities_and_registration_assess(Subject, Result) :-
    bsig_entities_and_registration_profile_for(Subject, Profile),
    decide_bsig_entities_and_registration(Profile, Result).
