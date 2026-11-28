% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_powers_and_confidentiality_powers_and_confidentiality, [ai_office_competence/5, market_surveillance_authority/5, provider_material_access/5, fundamental_rights_body_access/5, real_world_testing_measure/4, testing_decision_statement/4, confidentiality_duty/4, confidential_disclosure_consultation/4, decide_powers_and_confidentiality/2, powers_and_confidentiality_status/2, powers_and_confidentiality_checklist/2, powers_and_confidentiality_decision_resolvable/1, powers_and_confidentiality_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [group_pairs_by_key/2]).
:- use_module(library(error), [must_be/2]).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2, not_member/2]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_kernel, [powers_and_confidentiality_input_problems/2]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_citations, [implements/1]).

application_date(general_date_of_application, 2026, 8, 2, cite(eu_reg_2024_1689_art_113)).
application_date(article_78, 2025, 8, 2, cite(eu_reg_2024_1689_art_113_b)).
application_date(high_risk_under_annex_iii, 2027, 12, 2, cite(eu_reg_2024_1689_art_113_c_i)).
application_date(high_risk_under_annex_i_only, 2028, 8, 2, cite(eu_reg_2024_1689_art_113_c_ii)).

powers_and_confidentiality_status_values([required, permitted, not_required, competence_allocated, competence_not_allocated, compliant, non_compliant, not_applicable, indeterminate, needs_legal_review, input_problems]).

referral_row(ai_office_competence, in_direct_connection_with_the_provision_of_financial_services, cite(eu_reg_2024_1689_art_75_1_a_iii)).
referral_row(market_surveillance_authority, in_direct_connection_with_the_provision_of_financial_services, cite(eu_reg_2024_1689_art_74_6)).
referral_row(provider_material_access, access_necessary_to_fulfil_the_tasks, cite(eu_reg_2024_1689_art_74_12)).
referral_row(provider_material_access, source_code_access_necessary_to_assess_conformity, cite(eu_reg_2024_1689_art_74_13_a)).
referral_row(provider_material_access, verification_on_data_and_documentation_exhausted_or_insufficient, cite(eu_reg_2024_1689_art_74_13_b)).
referral_row(fundamental_rights_body_access, access_necessary_for_the_mandate_within_the_jurisdiction, cite(eu_reg_2024_1689_art_77_1)).
referral_row(fundamental_rights_body_access, documentation_insufficient_to_ascertain_an_infringement, cite(eu_reg_2024_1689_art_77_3)).
referral_row(real_world_testing_measure, grounds_that_the_testing_conditions_are_not_met, cite(eu_reg_2024_1689_art_76_3)).
referral_row(confidential_disclosure_consultation, disclosure_would_jeopardise_public_and_national_security_interests, cite(eu_reg_2024_1689_art_78_3)).

outside_fact_row(part_of_a_designated_very_large_online_platform_or_search_engine, cite(eu_reg_2024_1689_art_75_1_b), cite(designation_of_a_very_large_online_platform_or_search_engine_under_regulation_2022_2065)).
outside_fact_row(member_state_designated_another_authority_under_article_74_3, cite(eu_reg_2024_1689_art_74_3), cite(member_state_designation_of_a_market_surveillance_authority_under_article_74_3)).
outside_fact_row(member_state_identified_another_authority_under_article_74_7, cite(eu_reg_2024_1689_art_74_7), cite(member_state_identification_of_a_market_surveillance_authority_under_article_74_7)).

query_keys(ai_office_competence, [supervised_operator_is_the_provider_or_in_the_providers_undertaking, based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking, part_of_a_designated_very_large_online_platform_or_search_engine, high_risk_classification, annex_iii_area, annex_i_product, provider_category, in_direct_connection_with_the_provision_of_financial_services]).
query_keys(market_surveillance_authority, [union_institution_status, high_risk_classification, annex_iii_area, annex_i_product, placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution, in_direct_connection_with_the_provision_of_financial_services, member_state_designated_another_authority_under_article_74_3, member_state_identified_another_authority_under_article_74_7]).
query_keys(provider_material_access, [high_risk_classification, access_necessary_to_fulfil_the_tasks, reasoned_request_for_source_code_made, source_code_access_necessary_to_assess_conformity, verification_on_data_and_documentation_exhausted_or_insufficient]).
query_keys(fundamental_rights_body_access, [high_risk_classification, body_supervises_or_enforces_union_law_protecting_fundamental_rights, information_created_or_maintained_under_this_regulation, access_necessary_for_the_mandate_within_the_jurisdiction, reasoned_request_for_testing_made, documentation_insufficient_to_ascertain_an_infringement]).
query_keys(real_world_testing_measure, [informed_of_a_serious_incident, grounds_that_the_testing_conditions_are_not_met]).
query_keys(testing_decision_statement, [decision_indicates_the_grounds, decision_indicates_how_to_challenge_it]).
query_keys(confidentiality_duty, [involved_in_the_application_of_this_regulation, obtained_in_carrying_out_its_tasks_and_activities]).
query_keys(confidential_disclosure_consultation, [high_risk_classification, annex_iii_area, exchanged_on_a_confidential_basis_between_competent_authorities, used_by_law_enforcement_border_control_immigration_or_asylum_authorities, disclosure_would_jeopardise_public_and_national_security_interests]).

key_kind(union_institution_status, enumeration).
key_kind(supervised_operator_is_the_provider_or_in_the_providers_undertaking, crisp).
key_kind(based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking, crisp).
key_kind(part_of_a_designated_very_large_online_platform_or_search_engine, outside_fact).
key_kind(high_risk_classification, enumeration).
key_kind(annex_iii_area, enumeration).
key_kind(annex_i_product, enumeration).
key_kind(provider_category, enumeration).
key_kind(placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution, crisp).
key_kind(in_direct_connection_with_the_provision_of_financial_services, judgement).
key_kind(member_state_designated_another_authority_under_article_74_3, outside_fact).
key_kind(member_state_identified_another_authority_under_article_74_7, outside_fact).
key_kind(access_necessary_to_fulfil_the_tasks, judgement).
key_kind(reasoned_request_for_source_code_made, crisp).
key_kind(source_code_access_necessary_to_assess_conformity, judgement).
key_kind(verification_on_data_and_documentation_exhausted_or_insufficient, judgement).
key_kind(body_supervises_or_enforces_union_law_protecting_fundamental_rights, crisp).
key_kind(information_created_or_maintained_under_this_regulation, crisp).
key_kind(access_necessary_for_the_mandate_within_the_jurisdiction, judgement).
key_kind(reasoned_request_for_testing_made, crisp).
key_kind(documentation_insufficient_to_ascertain_an_infringement, judgement).
key_kind(informed_of_a_serious_incident, crisp).
key_kind(grounds_that_the_testing_conditions_are_not_met, judgement).
key_kind(decision_indicates_the_grounds, crisp).
key_kind(decision_indicates_how_to_challenge_it, crisp).
key_kind(involved_in_the_application_of_this_regulation, crisp).
key_kind(obtained_in_carrying_out_its_tasks_and_activities, crisp).
key_kind(exchanged_on_a_confidential_basis_between_competent_authorities, crisp).
key_kind(used_by_law_enforcement_border_control_immigration_or_asylum_authorities, crisp).
key_kind(disclosure_would_jeopardise_public_and_national_security_interests, judgement).

enumeration_values(union_institution_status, [not_a_union_institution_body_office_or_agency, union_institution_body_office_or_agency, court_of_justice_acting_in_its_judicial_capacity]).
enumeration_values(high_risk_classification, [high_risk_under_annex_iii, high_risk_under_annex_i_only, not_high_risk]).
enumeration_values(annex_iii_area, [annex_iii_point_1_used_for_law_enforcement_border_management_or_justice_and_democracy, annex_iii_point_1_other_use, annex_iii_point_2, annex_iii_point_3, annex_iii_point_4, annex_iii_point_5, annex_iii_point_6, annex_iii_point_7, annex_iii_point_8_administration_of_justice, annex_iii_point_8_other_part, not_referred_to_in_annex_iii]).
enumeration_values(annex_i_product, [annex_i_section_a, annex_i_section_b, not_related_to_an_annex_i_product]).
enumeration_values(provider_category, [law_enforcement_or_border_management_authority, regulated_financial_institution, other_provider]).

key_domain(ProfileKey, Domain) :-
    key_kind(ProfileKey, Kind),
    kind_domain(Kind, ProfileKey, Domain).

kind_domain(crisp, _, [true, false]).
kind_domain(judgement, _, [true, false]).
kind_domain(outside_fact, _, [true, false]).
kind_domain(enumeration, ProfileKey, Domain) :-
    enumeration_values(ProfileKey, Domain).

same_atom_t(Value, Value, true).
same_atom_t(Value, Other, false) :-
    dif(Value, Other).

not_t(true, false).
not_t(false, true).

all_t([], true).
all_t([Truth|Truths], AllTruth) :-
    all_rest_t(Truth, Truths, AllTruth).

all_rest_t(true, Truths, AllTruth) :-
    all_t(Truths, AllTruth).
all_rest_t(false, _, false).

any_t([], false).
any_t([Truth|Truths], AnyTruth) :-
    any_rest_t(Truth, Truths, AnyTruth).

any_rest_t(true, _, true).
any_rest_t(false, Truths, AnyTruth) :-
    any_t(Truths, AnyTruth).

assigned(Assignment, ProfileKey, Value) :-
    member(ProfileKey - Value, Assignment).

key_t(Assignment, ProfileKey, Wanted, Truth) :-
    assigned(Assignment, ProfileKey, Value),
    same_atom_t(Value, Wanted, Truth).

key_among_t(Assignment, ProfileKey, WantedValues, Truth) :-
    assigned(Assignment, ProfileKey, Value),
    memberd_t(Value, WantedValues, Truth).

date_ordinal(date(YearNumber, MonthNumber, DayNumber), Ordinal) :-
    Ordinal #= YearNumber * 10000 + MonthNumber * 100 + DayNumber.

application_ordinal(ApplicationName, StartOrdinal) :-
    implements(eu_reg_2024_1689_art_113),
    application_date(ApplicationName, YearNumber, MonthNumber, DayNumber, _),
    StartOrdinal #= YearNumber * 10000 + MonthNumber * 100 + DayNumber.

before_t(Ordinal, StartOrdinal, true) :-
    Ordinal #< StartOrdinal.
before_t(Ordinal, StartOrdinal, false) :-
    Ordinal #>= StartOrdinal.

not_yet_applicable_t(ApplicationName, Ordinal, Truth) :-
    implements(eu_reg_2024_1689_art_113),
    application_ordinal(ApplicationName, StartOrdinal),
    before_t(Ordinal, StartOrdinal, Truth).

query_start(ai_office_competence, general_date_of_application) :-
    implements(eu_reg_2024_1689_chapter_ix_section_3).
query_start(market_surveillance_authority, general_date_of_application) :-
    implements(eu_reg_2024_1689_chapter_ix_section_3).
query_start(provider_material_access(_), general_date_of_application) :-
    implements(eu_reg_2024_1689_chapter_ix_section_3).
query_start(fundamental_rights_body_access(_), general_date_of_application) :-
    implements(eu_reg_2024_1689_chapter_ix_section_3).
query_start(real_world_testing_measure, general_date_of_application) :-
    implements(eu_reg_2024_1689_chapter_ix_section_3).
query_start(testing_decision_statement, general_date_of_application) :-
    implements(eu_reg_2024_1689_chapter_ix_section_3).
query_start(confidentiality_duty, article_78) :-
    implements(eu_reg_2024_1689_art_113_b).
query_start(confidential_disclosure_consultation, article_78) :-
    implements(eu_reg_2024_1689_art_113_b).

query_name(ai_office_competence, ai_office_competence).
query_name(market_surveillance_authority, market_surveillance_authority).
query_name(provider_material_access(_), provider_material_access).
query_name(fundamental_rights_body_access(_), fundamental_rights_body_access).
query_name(real_world_testing_measure, real_world_testing_measure).
query_name(testing_decision_statement, testing_decision_statement).
query_name(confidentiality_duty, confidentiality_duty).
query_name(confidential_disclosure_consultation, confidential_disclosure_consultation).

high_risk_test_t(Ordinal, Assignment, Truth) :-
    assigned(Assignment, high_risk_classification, Classification),
    classification_in_force_t(Classification, Ordinal, Truth).

classification_in_force_t(not_high_risk, _, false) :-
    implements(eu_reg_2024_1689_chapter_iii_section_1).
classification_in_force_t(high_risk_under_annex_iii, Ordinal, Truth) :-
    implements(eu_reg_2024_1689_art_113_c_i),
    not_yet_applicable_t(high_risk_under_annex_iii, Ordinal, Before),
    not_t(Before, Truth).
classification_in_force_t(high_risk_under_annex_i_only, Ordinal, Truth) :-
    implements(eu_reg_2024_1689_art_113_c_ii),
    not_yet_applicable_t(high_risk_under_annex_i_only, Ordinal, Before),
    not_t(Before, Truth).

classification_gate(not_high_risk, _, not_high_risk) :-
    implements(eu_reg_2024_1689_chapter_iii_section_1).
classification_gate(high_risk_under_annex_iii, Ordinal, Gate) :-
    implements(eu_reg_2024_1689_art_113_c_i),
    not_yet_applicable_t(high_risk_under_annex_iii, Ordinal, Before),
    annex_iii_gate(Before, Gate).
classification_gate(high_risk_under_annex_i_only, Ordinal, Gate) :-
    implements(eu_reg_2024_1689_art_113_c_ii),
    not_yet_applicable_t(high_risk_under_annex_i_only, Ordinal, Before),
    annex_i_gate(Before, Gate).

annex_iii_gate(true, not_yet_classified_under_annex_iii).
annex_iii_gate(false, classified_high_risk).

annex_i_gate(true, not_yet_classified_under_annex_i).
annex_i_gate(false, classified_high_risk).

ladder(ai_office_competence, Ordinal, Assignment, Result, Citations) :-
    not_yet_applicable_t(general_date_of_application, Ordinal, Before),
    ai_office_dated(Before, Ordinal, Assignment, Result, Citations).
ladder(market_surveillance_authority, Ordinal, Assignment, Result, Citations) :-
    not_yet_applicable_t(general_date_of_application, Ordinal, Before),
    authority_dated(Before, Ordinal, Assignment, Result, Citations).
ladder(provider_material_access(Item), Ordinal, Assignment, Result, Citations) :-
    not_yet_applicable_t(general_date_of_application, Ordinal, Before),
    material_access_dated(Before, Item, Ordinal, Assignment, Result, Citations).
ladder(fundamental_rights_body_access(Request), Ordinal, Assignment, Result, Citations) :-
    not_yet_applicable_t(general_date_of_application, Ordinal, Before),
    body_access_dated(Before, Request, Ordinal, Assignment, Result, Citations).
ladder(real_world_testing_measure, Ordinal, Assignment, Result, Citations) :-
    not_yet_applicable_t(general_date_of_application, Ordinal, Before),
    testing_measure_dated(Before, Assignment, Result, Citations).
ladder(testing_decision_statement, Ordinal, Assignment, Result, Citations) :-
    not_yet_applicable_t(general_date_of_application, Ordinal, Before),
    decision_statement_dated(Before, Assignment, Result, Citations).
ladder(confidentiality_duty, Ordinal, Assignment, Result, Citations) :-
    not_yet_applicable_t(article_78, Ordinal, Before),
    confidentiality_dated(Before, Assignment, Result, Citations).
ladder(confidential_disclosure_consultation, Ordinal, Assignment, Result, Citations) :-
    not_yet_applicable_t(article_78, Ordinal, Before),
    disclosure_dated(Before, Ordinal, Assignment, Result, Citations).

ai_office_dated(true, _, _, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113)]) :-
    implements(eu_reg_2024_1689_art_113).
ai_office_dated(false, Ordinal, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_75_1),
    assigned(Assignment, supervised_operator_is_the_provider_or_in_the_providers_undertaking, Supervised),
    ai_office_operator(Supervised, Ordinal, Assignment, Result, Citations).

ai_office_operator(false, _, _, ai_office_not_competent_for_this_deployer, [cite(eu_reg_2024_1689_art_75_1)]) :-
    implements(eu_reg_2024_1689_art_75_1).
ai_office_operator(true, Ordinal, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_75_1_a),
    point_a_met_t(Ordinal, Assignment, PointA),
    ai_office_point_a(PointA, Assignment, Result, Citations).

ai_office_point_a(true, _, ai_office_exclusively_competent_under_article_75_1_a, [cite(eu_reg_2024_1689_art_75_1), cite(eu_reg_2024_1689_art_75_1_a)]) :-
    implements(eu_reg_2024_1689_art_75_1_a).
ai_office_point_a(false, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_75_1_b),
    assigned(Assignment, part_of_a_designated_very_large_online_platform_or_search_engine, Platform),
    ai_office_point_b(Platform, Result, Citations).

ai_office_point_b(true, ai_office_exclusively_competent_under_article_75_1_b, [cite(eu_reg_2024_1689_art_75_1), cite(eu_reg_2024_1689_art_75_1_b)]) :-
    implements(eu_reg_2024_1689_art_75_1_b).
ai_office_point_b(false, ai_office_not_exclusively_competent, [cite(eu_reg_2024_1689_art_75_1), cite(eu_reg_2024_1689_art_75_1_a), cite(eu_reg_2024_1689_art_75_1_a_i), cite(eu_reg_2024_1689_art_75_1_a_ii), cite(eu_reg_2024_1689_art_75_1_a_iii), cite(eu_reg_2024_1689_art_75_1_a_iv), cite(eu_reg_2024_1689_art_75_1_b)]) :-
    implements(eu_reg_2024_1689_art_75_1).

point_a_met_t(Ordinal, Assignment, Truth) :-
    implements(eu_reg_2024_1689_art_75_1_a),
    key_t(Assignment, based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking, true, SameProvider),
    point_a_exception_t(Ordinal, Assignment, Excepted),
    not_t(Excepted, NotExcepted),
    all_t([SameProvider, NotExcepted], Truth).

point_a_exception_t(Ordinal, Assignment, Truth) :-
    implements(eu_reg_2024_1689_art_75_1_a),
    annex_i_product_exception_t(Assignment, ProductException),
    critical_infrastructure_exception_t(Assignment, InfrastructureException),
    provider_exception_t(Ordinal, Assignment, ProviderException),
    administration_of_justice_exception_t(Assignment, JusticeException),
    any_t([ProductException, InfrastructureException, ProviderException, JusticeException], Truth).

annex_i_product_exception_t(Assignment, Truth) :-
    implements(eu_reg_2024_1689_art_75_1_a_i),
    key_among_t(Assignment, annex_i_product, [annex_i_section_a, annex_i_section_b], Truth).

critical_infrastructure_exception_t(Assignment, Truth) :-
    implements(eu_reg_2024_1689_art_75_1_a_ii),
    key_t(Assignment, annex_iii_area, annex_iii_point_2, Truth).

provider_exception_t(Ordinal, Assignment, Truth) :-
    implements(eu_reg_2024_1689_art_75_1_a_iii),
    key_t(Assignment, provider_category, law_enforcement_or_border_management_authority, PublicAuthority),
    key_t(Assignment, provider_category, regulated_financial_institution, FinancialInstitution),
    high_risk_test_t(Ordinal, Assignment, HighRisk),
    key_t(Assignment, in_direct_connection_with_the_provision_of_financial_services, true, DirectConnection),
    all_t([FinancialInstitution, HighRisk, DirectConnection], FinancialException),
    any_t([PublicAuthority, FinancialException], Truth).

administration_of_justice_exception_t(Assignment, Truth) :-
    implements(eu_reg_2024_1689_art_75_1_a_iv),
    key_t(Assignment, annex_iii_area, annex_iii_point_8_administration_of_justice, Truth).

authority_dated(true, _, _, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113)]) :-
    implements(eu_reg_2024_1689_art_113).
authority_dated(false, Ordinal, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_74_9),
    assigned(Assignment, union_institution_status, InstitutionStatus),
    authority_for_institution(InstitutionStatus, Ordinal, Assignment, Result, Citations).

authority_for_institution(court_of_justice_acting_in_its_judicial_capacity, _, _, no_market_surveillance_authority_for_the_court_of_justice_in_its_judicial_capacity, [cite(eu_reg_2024_1689_art_74_9)]) :-
    implements(eu_reg_2024_1689_art_74_9).
authority_for_institution(union_institution_body_office_or_agency, _, _, european_data_protection_supervisor, [cite(eu_reg_2024_1689_art_74_9)]) :-
    implements(eu_reg_2024_1689_art_74_9).
authority_for_institution(not_a_union_institution_body_office_or_agency, Ordinal, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_74_8),
    data_protection_allocation_t(Ordinal, Assignment, DataProtection),
    authority_after_data_protection(DataProtection, Ordinal, Assignment, Result, Citations).

data_protection_allocation_t(Ordinal, Assignment, Truth) :-
    implements(eu_reg_2024_1689_art_74_8),
    key_t(Assignment, high_risk_classification, high_risk_under_annex_iii, AnnexIii),
    not_yet_applicable_t(high_risk_under_annex_iii, Ordinal, Before),
    not_t(Before, InForce),
    key_among_t(Assignment, annex_iii_area, [annex_iii_point_1_used_for_law_enforcement_border_management_or_justice_and_democracy, annex_iii_point_6, annex_iii_point_7, annex_iii_point_8_administration_of_justice, annex_iii_point_8_other_part], Listed),
    all_t([AnnexIii, InForce, Listed], Truth).

authority_after_data_protection(true, _, _, data_protection_supervisory_authority_or_authority_under_articles_41_to_44_of_directive_2016_680, [cite(eu_reg_2024_1689_art_74_8)]) :-
    implements(eu_reg_2024_1689_art_74_8).
authority_after_data_protection(false, Ordinal, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_74_6),
    financial_allocation_t(Ordinal, Assignment, Financial),
    authority_after_financial(Financial, Ordinal, Assignment, Result, Citations).

financial_allocation_t(Ordinal, Assignment, Truth) :-
    implements(eu_reg_2024_1689_art_74_6),
    high_risk_test_t(Ordinal, Assignment, HighRisk),
    key_t(Assignment, placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution, true, FinancialInstitution),
    key_t(Assignment, in_direct_connection_with_the_provision_of_financial_services, true, DirectConnection),
    all_t([HighRisk, FinancialInstitution, DirectConnection], Truth).

authority_after_financial(true, _, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_74_7),
    assigned(Assignment, member_state_identified_another_authority_under_article_74_7, Identified),
    financial_authority(Identified, Result, Citations).
authority_after_financial(false, Ordinal, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_74_3),
    section_a_allocation_t(Ordinal, Assignment, SectionA),
    authority_after_section_a(SectionA, Assignment, Result, Citations).

financial_authority(true, authority_identified_by_the_member_state_under_article_74_7, [cite(eu_reg_2024_1689_art_74_6), cite(eu_reg_2024_1689_art_74_7)]) :-
    implements(eu_reg_2024_1689_art_74_7).
financial_authority(false, national_financial_supervisory_authority, [cite(eu_reg_2024_1689_art_74_6)]) :-
    implements(eu_reg_2024_1689_art_74_6).

section_a_allocation_t(Ordinal, Assignment, Truth) :-
    implements(eu_reg_2024_1689_art_74_3),
    high_risk_test_t(Ordinal, Assignment, HighRisk),
    key_t(Assignment, annex_i_product, annex_i_section_a, SectionAProduct),
    all_t([HighRisk, SectionAProduct], Truth).

authority_after_section_a(true, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_74_3),
    assigned(Assignment, member_state_designated_another_authority_under_article_74_3, Designated),
    sectoral_authority(Designated, Result, Citations).
authority_after_section_a(false, _, national_market_surveillance_authority, [cite(eu_reg_2024_1689_art_74_1)]) :-
    implements(eu_reg_2024_1689_art_74_1).

sectoral_authority(true, authority_designated_by_the_member_state_under_article_74_3, [cite(eu_reg_2024_1689_art_74_3)]) :-
    implements(eu_reg_2024_1689_art_74_3).
sectoral_authority(false, sectoral_market_surveillance_authority_under_annex_i_section_a, [cite(eu_reg_2024_1689_art_74_3)]) :-
    implements(eu_reg_2024_1689_art_74_3).

material_access_dated(true, _, _, _, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113)]) :-
    implements(eu_reg_2024_1689_art_113).
material_access_dated(false, Item, Ordinal, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_chapter_iii_section_1),
    assigned(Assignment, high_risk_classification, Classification),
    classification_gate(Classification, Ordinal, Gate),
    material_access_gated(Gate, Item, Assignment, Result, Citations).

material_access_gated(not_high_risk, _, _, not_a_high_risk_ai_system, [cite(eu_reg_2024_1689_art_74_12), cite(eu_reg_2024_1689_art_74_13)]) :-
    implements(eu_reg_2024_1689_art_74_12).
material_access_gated(not_yet_classified_under_annex_iii, _, _, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)]) :-
    implements(eu_reg_2024_1689_art_113_c_i).
material_access_gated(not_yet_classified_under_annex_i, _, _, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_ii)]) :-
    implements(eu_reg_2024_1689_art_113_c_ii).
material_access_gated(classified_high_risk, Item, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_74_12),
    material_item(Item, Assignment, Result, Citations).

material_item(documentation_and_data_sets, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_74_12),
    assigned(Assignment, access_necessary_to_fulfil_the_tasks, Necessary),
    documentation_access(Necessary, Result, Citations).
material_item(source_code, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_74_13),
    source_code_conditions_t(Assignment, Conditions),
    source_code_access(Conditions, Result, Citations).

documentation_access(true, full_access_to_be_granted_by_the_provider, [cite(eu_reg_2024_1689_art_74_12)]) :-
    implements(eu_reg_2024_1689_art_74_12).
documentation_access(false, no_access_right_under_article_74_12, [cite(eu_reg_2024_1689_art_74_12)]) :-
    implements(eu_reg_2024_1689_art_74_12).

source_code_conditions_t(Assignment, Truth) :-
    implements(eu_reg_2024_1689_art_74_13),
    key_t(Assignment, reasoned_request_for_source_code_made, true, ReasonedRequest),
    source_code_necessity_t(Assignment, Necessary),
    verification_exhausted_t(Assignment, Exhausted),
    all_t([ReasonedRequest, Necessary, Exhausted], Truth).

source_code_necessity_t(Assignment, Truth) :-
    implements(eu_reg_2024_1689_art_74_13_a),
    key_t(Assignment, source_code_access_necessary_to_assess_conformity, true, Truth).

verification_exhausted_t(Assignment, Truth) :-
    implements(eu_reg_2024_1689_art_74_13_b),
    key_t(Assignment, verification_on_data_and_documentation_exhausted_or_insufficient, true, Truth).

source_code_access(true, source_code_access_to_be_granted, [cite(eu_reg_2024_1689_art_74_13), cite(eu_reg_2024_1689_art_74_13_a), cite(eu_reg_2024_1689_art_74_13_b)]) :-
    implements(eu_reg_2024_1689_art_74_13).
source_code_access(false, no_source_code_access_under_article_74_13, [cite(eu_reg_2024_1689_art_74_13), cite(eu_reg_2024_1689_art_74_13_a), cite(eu_reg_2024_1689_art_74_13_b)]) :-
    implements(eu_reg_2024_1689_art_74_13).

body_access_dated(true, _, _, _, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113)]) :-
    implements(eu_reg_2024_1689_art_113).
body_access_dated(false, Request, Ordinal, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_77_1),
    assigned(Assignment, body_supervises_or_enforces_union_law_protecting_fundamental_rights, Supervising),
    body_access_for_body(Supervising, Request, Ordinal, Assignment, Result, Citations).

body_access_for_body(false, _, _, _, not_a_body_under_article_77_1, [cite(eu_reg_2024_1689_art_77_1)]) :-
    implements(eu_reg_2024_1689_art_77_1).
body_access_for_body(true, Request, Ordinal, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_77_1),
    body_request(Request, Ordinal, Assignment, Result, Citations).

body_request(information_or_documentation, _, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_77_1a),
    key_t(Assignment, information_created_or_maintained_under_this_regulation, true, Created),
    key_t(Assignment, access_necessary_for_the_mandate_within_the_jurisdiction, true, Necessary),
    all_t([Created, Necessary], Granted),
    information_access(Granted, Result, Citations).
body_request(testing_of_the_high_risk_ai_system, Ordinal, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_77_3),
    assigned(Assignment, high_risk_classification, Classification),
    classification_gate(Classification, Ordinal, Gate),
    testing_gated(Gate, Assignment, Result, Citations).

information_access(true, access_to_be_granted_by_the_market_surveillance_authority, [cite(eu_reg_2024_1689_art_77_1), cite(eu_reg_2024_1689_art_77_1a)]) :-
    implements(eu_reg_2024_1689_art_77_1a).
information_access(false, no_access_right_under_article_77_1, [cite(eu_reg_2024_1689_art_77_1), cite(eu_reg_2024_1689_art_77_1a)]) :-
    implements(eu_reg_2024_1689_art_77_1).

testing_gated(not_high_risk, _, not_a_high_risk_ai_system, [cite(eu_reg_2024_1689_art_77_3)]) :-
    implements(eu_reg_2024_1689_art_77_3).
testing_gated(not_yet_classified_under_annex_iii, _, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)]) :-
    implements(eu_reg_2024_1689_art_113_c_i).
testing_gated(not_yet_classified_under_annex_i, _, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_ii)]) :-
    implements(eu_reg_2024_1689_art_113_c_ii).
testing_gated(classified_high_risk, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_77_3),
    key_t(Assignment, reasoned_request_for_testing_made, true, RequestMade),
    key_t(Assignment, documentation_insufficient_to_ascertain_an_infringement, true, Insufficient),
    all_t([RequestMade, Insufficient], Organised),
    testing_duty(Organised, Result, Citations).

testing_duty(true, testing_to_be_organised_by_the_market_surveillance_authority, [cite(eu_reg_2024_1689_art_77_3)]) :-
    implements(eu_reg_2024_1689_art_77_3).
testing_duty(false, no_testing_duty_under_article_77_3, [cite(eu_reg_2024_1689_art_77_3)]) :-
    implements(eu_reg_2024_1689_art_77_3).

testing_measure_dated(true, _, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113)]) :-
    implements(eu_reg_2024_1689_art_113).
testing_measure_dated(false, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_76_3),
    key_t(Assignment, informed_of_a_serious_incident, true, Informed),
    key_t(Assignment, grounds_that_the_testing_conditions_are_not_met, true, Grounds),
    any_t([Informed, Grounds], Measure),
    testing_measure(Measure, Result, Citations).

testing_measure(true, may_suspend_terminate_or_require_modification, [cite(eu_reg_2024_1689_art_76_3), cite(eu_reg_2024_1689_art_76_3_a), cite(eu_reg_2024_1689_art_76_3_b)]) :-
    implements(eu_reg_2024_1689_art_76_3).
testing_measure(false, no_measure_under_article_76_3, [cite(eu_reg_2024_1689_art_76_3), cite(eu_reg_2024_1689_art_76_3_a), cite(eu_reg_2024_1689_art_76_3_b)]) :-
    implements(eu_reg_2024_1689_art_76_3).

decision_statement_dated(true, _, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113)]) :-
    implements(eu_reg_2024_1689_art_113).
decision_statement_dated(false, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_76_4),
    assigned(Assignment, decision_indicates_the_grounds, Grounds),
    assigned(Assignment, decision_indicates_how_to_challenge_it, Challenge),
    decision_statement(Grounds, Challenge, Result, Citations).

decision_statement(true, true, meets_article_76_4, [cite(eu_reg_2024_1689_art_76_4)]) :-
    implements(eu_reg_2024_1689_art_76_4).
decision_statement(true, false, does_not_indicate_how_to_challenge_it, [cite(eu_reg_2024_1689_art_76_4)]) :-
    implements(eu_reg_2024_1689_art_76_4).
decision_statement(false, true, does_not_indicate_the_grounds, [cite(eu_reg_2024_1689_art_76_4)]) :-
    implements(eu_reg_2024_1689_art_76_4).
decision_statement(false, false, indicates_neither_the_grounds_nor_how_to_challenge_it, [cite(eu_reg_2024_1689_art_76_4)]) :-
    implements(eu_reg_2024_1689_art_76_4).

confidentiality_dated(true, _, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_b)]) :-
    implements(eu_reg_2024_1689_art_113_b).
confidentiality_dated(false, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_78_1),
    key_t(Assignment, involved_in_the_application_of_this_regulation, true, Involved),
    key_t(Assignment, obtained_in_carrying_out_its_tasks_and_activities, true, Obtained),
    all_t([Involved, Obtained], Bound),
    confidentiality(Bound, Result, Citations).

confidentiality(true, bound_to_respect_confidentiality_under_article_78_1, [cite(eu_reg_2024_1689_art_78_1)]) :-
    implements(eu_reg_2024_1689_art_78_1).
confidentiality(false, not_bound_by_article_78_1, [cite(eu_reg_2024_1689_art_78_1)]) :-
    implements(eu_reg_2024_1689_art_78_1).

disclosure_dated(true, _, _, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_b)]) :-
    implements(eu_reg_2024_1689_art_113_b).
disclosure_dated(false, Ordinal, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_113_c_i),
    key_t(Assignment, high_risk_classification, high_risk_under_annex_iii, AnnexIii),
    not_yet_applicable_t(high_risk_under_annex_iii, Ordinal, Before),
    all_t([AnnexIii, Before], Pending),
    disclosure_classified(Pending, Assignment, Result, Citations).

disclosure_classified(true, _, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)]) :-
    implements(eu_reg_2024_1689_art_113_c_i).
disclosure_classified(false, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_78_3),
    assigned(Assignment, exchanged_on_a_confidential_basis_between_competent_authorities, Exchanged),
    disclosure_exchanged(Exchanged, Assignment, Result, Citations).

disclosure_exchanged(false, _, no_prior_consultation_required_under_article_78_3, [cite(eu_reg_2024_1689_art_78_3)]) :-
    implements(eu_reg_2024_1689_art_78_3).
disclosure_exchanged(true, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_78_3),
    key_t(Assignment, high_risk_classification, high_risk_under_annex_iii, AnnexIii),
    key_among_t(Assignment, annex_iii_area, [annex_iii_point_1_used_for_law_enforcement_border_management_or_justice_and_democracy, annex_iii_point_1_other_use, annex_iii_point_6, annex_iii_point_7], Listed),
    all_t([AnnexIii, Listed], Covered),
    disclosure_covered(Covered, Assignment, Result, Citations).

disclosure_covered(false, _, no_prior_consultation_required_under_article_78_3, [cite(eu_reg_2024_1689_art_78_3)]) :-
    implements(eu_reg_2024_1689_art_78_3).
disclosure_covered(true, Assignment, Result, Citations) :-
    implements(eu_reg_2024_1689_art_78_3),
    key_t(Assignment, used_by_law_enforcement_border_control_immigration_or_asylum_authorities, true, UsedByAuthorities),
    key_t(Assignment, disclosure_would_jeopardise_public_and_national_security_interests, true, Jeopardise),
    all_t([UsedByAuthorities, Jeopardise], Required),
    disclosure_consultation(Required, Result, Citations).

disclosure_consultation(true, prior_consultation_of_the_originating_authority_and_the_deployer_required, [cite(eu_reg_2024_1689_art_78_3)]) :-
    implements(eu_reg_2024_1689_art_78_3).
disclosure_consultation(false, no_prior_consultation_required_under_article_78_3, [cite(eu_reg_2024_1689_art_78_3)]) :-
    implements(eu_reg_2024_1689_art_78_3).

result_basis(ai_office_exclusively_competent_under_article_75_1_b, Profile, [outside_fact(part_of_a_designated_very_large_online_platform_or_search_engine, Attested)]) :-
    implements(eu_reg_2024_1689_art_75_1_b),
    profile_get(Profile, part_of_a_designated_very_large_online_platform_or_search_engine, Attested).
result_basis(authority_identified_by_the_member_state_under_article_74_7, Profile, [outside_fact(member_state_identified_another_authority_under_article_74_7, Attested)]) :-
    implements(eu_reg_2024_1689_art_74_7),
    profile_get(Profile, member_state_identified_another_authority_under_article_74_7, Attested).
result_basis(authority_designated_by_the_member_state_under_article_74_3, Profile, [outside_fact(member_state_designated_another_authority_under_article_74_3, Attested)]) :-
    implements(eu_reg_2024_1689_art_74_3),
    profile_get(Profile, member_state_designated_another_authority_under_article_74_3, Attested).
result_basis(Result, _, []) :-
    not_member(Result, [ai_office_exclusively_competent_under_article_75_1_b, authority_identified_by_the_member_state_under_article_74_7, authority_designated_by_the_member_state_under_article_74_3]).

query_problems(Profile, ArgumentChecks, AssessmentDate, Problems) :-
    powers_and_confidentiality_input_problems(Profile, ProfileProblems),
    append(ArgumentChecks, [assessment_date(AssessmentDate)], Checks),
    argument_problems(Checks, ArgumentProblems),
    append(ProfileProblems, ArgumentProblems, Problems).

argument_problems([], []).
argument_problems([Check|Checks], Problems) :-
    argument_check(Check, Outcome),
    argument_problems(Checks, LaterProblems),
    add_problem(Outcome, LaterProblems, Problems).

add_problem(fine, Problems, Problems).
add_problem(problem(Problem), Problems, [Problem|Problems]).

argument_check(item(Item), Outcome) :-
    atom_argument_t(Item, [documentation_and_data_sets, source_code], Truth),
    argument_outcome(Truth, item, Outcome).
argument_check(request(Request), Outcome) :-
    atom_argument_t(Request, [information_or_documentation, testing_of_the_high_risk_ai_system], Truth),
    argument_outcome(Truth, request, Outcome).
argument_check(assessment_date(AssessmentDate), Outcome) :-
    assessment_date_t(AssessmentDate, Truth),
    argument_outcome(Truth, assessment_date, Outcome).

argument_outcome(true, _, fine).
argument_outcome(false, ArgumentName, problem(wrong_type(ArgumentName))).

atom_argument_t(Value, _, false) :-
    var(Value).
atom_argument_t(Value, Allowed, Truth) :-
    nonvar(Value),
    memberd_t(Value, Allowed, Truth).

assessment_date_t(Value, false) :-
    var(Value).
assessment_date_t(Value, false) :-
    nonvar(Value),
    Value \= date(_, _, _).
assessment_date_t(Value, Truth) :-
    nonvar(Value),
    Value = date(YearNumber, MonthNumber, DayNumber),
    integer_t(YearNumber, YearInteger),
    integer_t(MonthNumber, MonthInteger),
    integer_t(DayNumber, DayInteger),
    all_t([YearInteger, MonthInteger, DayInteger], Integers),
    calendar_day_t(Integers, YearNumber, MonthNumber, DayNumber, Truth).

integer_t(Value, Truth) :-
    catch(must_be(integer, Value), error(_, _), Raised = raised),
    raised_truth(Raised, Truth).

raised_truth(Raised, true) :-
    var(Raised).
raised_truth(Raised, false) :-
    nonvar(Raised).

calendar_day_t(false, _, _, _, false).
calendar_day_t(true, YearNumber, MonthNumber, DayNumber, Truth) :-
    in_range_t(1, 9999, YearNumber, YearValid),
    in_range_t(1, 12, MonthNumber, MonthValid),
    all_t([YearValid, MonthValid], YearMonthValid),
    day_in_month_t(YearMonthValid, YearNumber, MonthNumber, DayNumber, Truth).

day_in_month_t(false, _, _, _, false).
day_in_month_t(true, YearNumber, MonthNumber, DayNumber, Truth) :-
    last_day_of_month(YearNumber, MonthNumber, LastDay),
    in_range_t(1, LastDay, DayNumber, Truth).

in_range_t(Lowest, Highest, Number, true) :-
    Number #>= Lowest,
    Number #=< Highest.
in_range_t(Lowest, _, Number, false) :-
    Number #< Lowest.
in_range_t(_, Highest, Number, false) :-
    Number #> Highest.

month_length(1, 31).
month_length(3, 31).
month_length(4, 30).
month_length(5, 31).
month_length(6, 30).
month_length(7, 31).
month_length(8, 31).
month_length(9, 30).
month_length(10, 31).
month_length(11, 30).
month_length(12, 31).

last_day_of_month(_, MonthNumber, LastDay) :-
    month_length(MonthNumber, LastDay).
last_day_of_month(YearNumber, 2, LastDay) :-
    leap_year_t(YearNumber, Leap),
    february_length(Leap, LastDay).

february_length(true, 29).
february_length(false, 28).

leap_year_t(YearNumber, true) :-
    0 #= YearNumber mod 400.
leap_year_t(YearNumber, true) :-
    0 #= YearNumber mod 4,
    0 #\= YearNumber mod 100.
leap_year_t(YearNumber, false) :-
    0 #\= YearNumber mod 4.
leap_year_t(YearNumber, false) :-
    0 #= YearNumber mod 100,
    0 #\= YearNumber mod 400.

answer_with_basis([], Query, Profile, AssessmentDate, Result, Basis, Citations) :-
    determined_answer(Query, Profile, AssessmentDate, Result, Basis, Citations).
answer_with_basis([Problem|Problems], _, _, _, input_problems([Problem|Problems]), [], []).

answer_without_basis(Problems, Query, Profile, AssessmentDate, Result, Citations) :-
    answer_with_basis(Problems, Query, Profile, AssessmentDate, Result, _Basis, Citations).

determined_answer(Query, Profile, AssessmentDate, Result, Basis, Citations) :-
    date_ordinal(AssessmentDate, Ordinal),
    query_start(Query, ApplicationName),
    not_yet_applicable_t(ApplicationName, Ordinal, Before),
    determined_by_date(Before, Query, Ordinal, Profile, Result, Basis, Citations).

determined_by_date(true, Query, Ordinal, _, Result, [], Citations) :-
    ladder(Query, Ordinal, [], Result, Citations).
determined_by_date(false, Query, Ordinal, Profile, Result, Basis, Citations) :-
    status_rule(Query, Ordinal, Profile, Result, Basis, Citations).

status_rule(Query, Ordinal, Profile, Result, Basis, Citations) :-
    query_name(Query, QueryName),
    query_keys(QueryName, ProfileKeys),
    key_readings(ProfileKeys, Profile, Readings),
    variable_keys(Readings, Variables),
    findall(Values - Answer, completed_answer(Query, Ordinal, Readings, Values, Answer), Completions),
    findall(Answer, member(_ - Answer, Completions), Answers),
    sort(Answers, DistinctAnswers),
    settled_or_open(DistinctAnswers, QueryName, ProfileKeys, Variables, Completions, Profile, Result, Basis, Citations).

settled_or_open([answer(Result, Citations)], _, _, _, _, Profile, Result, Basis, Citations) :-
    result_basis(Result, Profile, Basis).
settled_or_open([_, _|_], QueryName, ProfileKeys, Variables, Completions, Profile, Result, [], []) :-
    witness_table(Variables, 0, Completions, Entries),
    open_status(Entries, QueryName, ProfileKeys, Profile, Result).

key_readings([], _, []).
key_readings([ProfileKey|ProfileKeys], Profile, [ProfileKey - Reading|Readings]) :-
    key_reading(Profile, ProfileKey, Reading),
    key_readings(ProfileKeys, Profile, Readings).

key_reading(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).
key_reading(Profile, ProfileKey, Reading) :-
    profile_get(Profile, ProfileKey, Value),
    key_kind(ProfileKey, Kind),
    present_reading(Kind, Value, Reading).

present_reading(outside_fact, attested(Value, _), given(Value)).
present_reading(judgement, unsure, unsure).
present_reading(judgement, Value, given(Value)) :-
    dif(Value, unsure).
present_reading(crisp, Value, given(Value)).
present_reading(enumeration, Value, given(Value)).

variable_keys([], []).
variable_keys([ProfileKey - Reading|Readings], Variables) :-
    variable_keys(Readings, LaterVariables),
    add_variable(Reading, ProfileKey, LaterVariables, Variables).

add_variable(given(_), _, Variables, Variables).
add_variable(absent, ProfileKey, Variables, [variable(ProfileKey, absent)|Variables]).
add_variable(unsure, ProfileKey, Variables, [variable(ProfileKey, unsure)|Variables]).

completed_answer(Query, Ordinal, Readings, Values, answer(Result, CitationSet)) :-
    completion_values(Readings, Assignment, Values),
    ladder(Query, Ordinal, Assignment, Result, Citations),
    sort(Citations, CitationSet).

completion_values([], [], []).
completion_values([ProfileKey - Reading|Readings], [ProfileKey - Value|Assignment], VariableValues) :-
    reading_value(Reading, ProfileKey, Value, VariableValues, Remaining),
    completion_values(Readings, Assignment, Remaining).

reading_value(given(Value), _, Value, Remaining, Remaining).
reading_value(absent, ProfileKey, Value, [Value|Remaining], Remaining) :-
    key_domain(ProfileKey, Domain),
    member(Value, Domain).
reading_value(unsure, _, Value, [Value|Remaining], Remaining) :-
    member(Value, [true, false]).

witness_table([], _, _, []).
witness_table([variable(ProfileKey, Reading)|Variables], Index, Completions, [entry(Index, ProfileKey, Reading, Masks)|Entries]) :-
    witness_masks(Completions, Index, Masks),
    NextIndex #= Index + 1,
    witness_table(Variables, NextIndex, Completions, Entries).

witness_masks(Completions, Index, Masks) :-
    findall(Masked - Answer, masked_completion(Completions, Index, Masked, Answer), Pairs),
    sort(Pairs, SortedPairs),
    group_pairs_by_key(SortedPairs, Groups),
    findall(Masked, member(Masked - [_, _|_], Groups), Masks).

masked_completion(Completions, Index, Masked, Answer) :-
    member(Values - Answer, Completions),
    masked_values(Values, Index, Masked).

masked_values([_|Values], 0, [masked|Values]).
masked_values([Value|Values], Index, [Value|Masked]) :-
    Index #> 0,
    NextIndex #= Index - 1,
    masked_values(Values, NextIndex, Masked).

entry_role(entry(_, _, _, []), irrelevant).
entry_role(entry(_, ProfileKey, absent, [_|_]), Role) :-
    key_kind(ProfileKey, Kind),
    absent_role(Kind, Role).
entry_role(entry(_, _, unsure, [_|_]), unsure_judgement).

absent_role(outside_fact, absent_outside_fact).
absent_role(crisp, missing_key).
absent_role(judgement, missing_key).
absent_role(enumeration, missing_key).

open_status(Entries, QueryName, ProfileKeys, Profile, Result) :-
    findall(Entry, entry_with_role(Entries, missing_key, Entry), MissingEntries),
    findall(Entry, entry_with_role(Entries, absent_outside_fact, Entry), OutsideEntries),
    findall(Entry, entry_with_role(Entries, unsure_judgement, Entry), UnsureEntries),
    open_answer(MissingEntries, OutsideEntries, UnsureEntries, QueryName, ProfileKeys, Profile, Result).

entry_with_role(Entries, Role, Entry) :-
    member(Entry, Entries),
    entry_role(Entry, Role).

open_answer([FirstEntry|OtherEntries], _, _, _, _, _, indeterminate([ProfileKey])) :-
    front_entries([FirstEntry|OtherEntries], [FirstEntry|OtherEntries], FrontEntries),
    chosen_entry(FrontEntries, [FirstEntry|OtherEntries], entry(_, ProfileKey, _, _)).
open_answer([], [entry(_, ProfileKey, _, _)|_], _, _, ProfileKeys, Profile, needs_legal_review(cross_reference_unresolved(Citation, Target), [resolution(Target, not_attempted), inputs_relied_on(Pairs)])) :-
    outside_fact_row(ProfileKey, Citation, Target),
    relied_pairs(ProfileKeys, Profile, ProfileKey, Pairs).
open_answer([], [], [entry(_, ProfileKey, _, _)|_], QueryName, ProfileKeys, Profile, needs_legal_review(open_textured(ProfileKey, Citation), [inputs_relied_on(Pairs)])) :-
    referral_row(QueryName, ProfileKey, Citation),
    relied_pairs(ProfileKeys, Profile, no_outside_fact, Pairs).

front_entries([], _, []).
front_entries([Entry|Entries], Candidates, FrontEntries) :-
    behind_any_t(Entry, Candidates, Behind),
    front_entry(Behind, Entry, LaterFront, FrontEntries),
    front_entries(Entries, Candidates, LaterFront).

front_entry(true, _, FrontEntries, FrontEntries).
front_entry(false, Entry, FrontEntries, [Entry|FrontEntries]).

chosen_entry([Entry|_], _, Entry).
chosen_entry([], [Entry|_], Entry).

behind_any_t(_, [], false).
behind_any_t(Entry, [Other|Others], Truth) :-
    behind_t(Entry, Other, Behind),
    behind_any_rest_t(Behind, Entry, Others, Truth).

behind_any_rest_t(true, _, _, true).
behind_any_rest_t(false, Entry, Others, Truth) :-
    behind_any_t(Entry, Others, Truth).

behind_t(entry(IndexK, KeyK, _, MasksK), entry(IndexL, KeyL, _, MasksL), Truth) :-
    distinct_t(IndexK, IndexL, Distinct),
    behind_pair_t(Distinct, IndexK, KeyK, MasksK, IndexL, KeyL, MasksL, Truth).

distinct_t(Index, Index, false).
distinct_t(IndexK, IndexL, true) :-
    IndexK #\= IndexL.

behind_pair_t(false, _, _, _, _, _, _, false).
behind_pair_t(true, IndexK, KeyK, MasksK, IndexL, KeyL, MasksL, Truth) :-
    values_at(MasksK, IndexL, ValuesOfL),
    sort(ValuesOfL, SetOfL),
    length(SetOfL, CountOfL),
    key_domain(KeyL, DomainOfL),
    length(DomainOfL, SizeOfL),
    fewer_t(CountOfL, SizeOfL, Partial),
    values_at(MasksL, IndexK, ValuesOfK),
    sort(ValuesOfK, SetOfK),
    length(SetOfK, CountOfK),
    key_domain(KeyK, DomainOfK),
    length(DomainOfK, SizeOfK),
    equal_count_t(CountOfK, SizeOfK, Full),
    all_t([Partial, Full], Truth).

values_at(Masks, Index, Values) :-
    findall(Value, value_in_mask(Masks, Index, Value), Values).

value_in_mask(Masks, Index, Value) :-
    member(Masked, Masks),
    nth0(Index, Masked, Value).

fewer_t(Count, Size, true) :-
    Count #< Size.
fewer_t(Count, Size, false) :-
    Count #>= Size.

equal_count_t(Count, Size, true) :-
    Count #= Size.
equal_count_t(Count, Size, false) :-
    Count #\= Size.

relied_pairs([], _, _, []).
relied_pairs([ProfileKey|ProfileKeys], Profile, Referred, Pairs) :-
    pair_for(ProfileKey, Profile, Referred, Found),
    relied_pairs(ProfileKeys, Profile, Referred, LaterPairs),
    add_pair(Found, LaterPairs, Pairs).

pair_for(ProfileKey, Profile, Referred, Found) :-
    same_atom_t(ProfileKey, Referred, IsReferred),
    pair_for_key(IsReferred, ProfileKey, Profile, Found).

pair_for_key(true, ProfileKey, _, pair(ProfileKey - absent)).
pair_for_key(false, ProfileKey, Profile, Found) :-
    key_kind(ProfileKey, Kind),
    judgement_pair(Kind, ProfileKey, Profile, Found).

judgement_pair(judgement, ProfileKey, Profile, none) :-
    profile_lacks(Profile, ProfileKey).
judgement_pair(judgement, ProfileKey, Profile, pair(ProfileKey - Value)) :-
    profile_get(Profile, ProfileKey, Value).
judgement_pair(Kind, _, _, none) :-
    dif(Kind, judgement).

add_pair(none, Pairs, Pairs).
add_pair(pair(Pair), Pairs, [Pair|Pairs]).

ai_office_competence(Profile, AssessmentDate, Result, Basis, Citations) :-
    query_problems(Profile, [], AssessmentDate, Problems),
    answer_with_basis(Problems, ai_office_competence, Profile, AssessmentDate, Result, Basis, Citations).

market_surveillance_authority(Profile, AssessmentDate, Result, Basis, Citations) :-
    query_problems(Profile, [], AssessmentDate, Problems),
    answer_with_basis(Problems, market_surveillance_authority, Profile, AssessmentDate, Result, Basis, Citations).

provider_material_access(Profile, Item, AssessmentDate, Result, Citations) :-
    query_problems(Profile, [item(Item)], AssessmentDate, Problems),
    answer_without_basis(Problems, provider_material_access(Item), Profile, AssessmentDate, Result, Citations).

fundamental_rights_body_access(Profile, Request, AssessmentDate, Result, Citations) :-
    query_problems(Profile, [request(Request)], AssessmentDate, Problems),
    answer_without_basis(Problems, fundamental_rights_body_access(Request), Profile, AssessmentDate, Result, Citations).

real_world_testing_measure(Profile, AssessmentDate, Result, Citations) :-
    query_problems(Profile, [], AssessmentDate, Problems),
    answer_without_basis(Problems, real_world_testing_measure, Profile, AssessmentDate, Result, Citations).

testing_decision_statement(Profile, AssessmentDate, Result, Citations) :-
    query_problems(Profile, [], AssessmentDate, Problems),
    answer_without_basis(Problems, testing_decision_statement, Profile, AssessmentDate, Result, Citations).

confidentiality_duty(Profile, AssessmentDate, Result, Citations) :-
    query_problems(Profile, [], AssessmentDate, Problems),
    answer_without_basis(Problems, confidentiality_duty, Profile, AssessmentDate, Result, Citations).

confidential_disclosure_consultation(Profile, AssessmentDate, Result, Citations) :-
    query_problems(Profile, [], AssessmentDate, Problems),
    answer_without_basis(Problems, confidential_disclosure_consultation, Profile, AssessmentDate, Result, Citations).

decide_powers_and_confidentiality(Request, powers_and_confidentiality_verdict(Status, Result, Basis, Citations)) :-
    request_answer(Request, Result, Basis, Citations),
    result_status(Result, Status).

request_answer(ai_office_competence(Profile, AssessmentDate), Result, Basis, Citations) :-
    ai_office_competence(Profile, AssessmentDate, Result, Basis, Citations).
request_answer(market_surveillance_authority(Profile, AssessmentDate), Result, Basis, Citations) :-
    market_surveillance_authority(Profile, AssessmentDate, Result, Basis, Citations).
request_answer(provider_material_access(Profile, Item, AssessmentDate), Result, [], Citations) :-
    provider_material_access(Profile, Item, AssessmentDate, Result, Citations).
request_answer(fundamental_rights_body_access(Profile, Request, AssessmentDate), Result, [], Citations) :-
    fundamental_rights_body_access(Profile, Request, AssessmentDate, Result, Citations).
request_answer(real_world_testing_measure(Profile, AssessmentDate), Result, [], Citations) :-
    real_world_testing_measure(Profile, AssessmentDate, Result, Citations).
request_answer(testing_decision_statement(Profile, AssessmentDate), Result, [], Citations) :-
    testing_decision_statement(Profile, AssessmentDate, Result, Citations).
request_answer(confidentiality_duty(Profile, AssessmentDate), Result, [], Citations) :-
    confidentiality_duty(Profile, AssessmentDate, Result, Citations).
request_answer(confidential_disclosure_consultation(Profile, AssessmentDate), Result, [], Citations) :-
    confidential_disclosure_consultation(Profile, AssessmentDate, Result, Citations).

request_umbrella(ai_office_competence(_, _), cite(eu_reg_2024_1689_art_75_1)).
request_umbrella(market_surveillance_authority(_, _), cite(eu_reg_2024_1689_art_74_1)).
request_umbrella(provider_material_access(_, _, _), cite(eu_reg_2024_1689_art_74_12)).
request_umbrella(fundamental_rights_body_access(_, _, _), cite(eu_reg_2024_1689_art_77_1)).
request_umbrella(real_world_testing_measure(_, _), cite(eu_reg_2024_1689_art_76_3)).
request_umbrella(testing_decision_statement(_, _), cite(eu_reg_2024_1689_art_76_4)).
request_umbrella(confidentiality_duty(_, _), cite(eu_reg_2024_1689_art_78_1)).
request_umbrella(confidential_disclosure_consultation(_, _), cite(eu_reg_2024_1689_art_78_3)).

result_status(not_applicable_on_date, not_applicable).
result_status(ai_office_not_competent_for_this_deployer, competence_not_allocated).
result_status(ai_office_exclusively_competent_under_article_75_1_a, competence_allocated).
result_status(ai_office_exclusively_competent_under_article_75_1_b, competence_allocated).
result_status(ai_office_not_exclusively_competent, competence_not_allocated).
result_status(no_market_surveillance_authority_for_the_court_of_justice_in_its_judicial_capacity, competence_not_allocated).
result_status(european_data_protection_supervisor, competence_allocated).
result_status(data_protection_supervisory_authority_or_authority_under_articles_41_to_44_of_directive_2016_680, competence_allocated).
result_status(authority_identified_by_the_member_state_under_article_74_7, competence_allocated).
result_status(national_financial_supervisory_authority, competence_allocated).
result_status(authority_designated_by_the_member_state_under_article_74_3, competence_allocated).
result_status(sectoral_market_surveillance_authority_under_annex_i_section_a, competence_allocated).
result_status(national_market_surveillance_authority, competence_allocated).
result_status(not_a_high_risk_ai_system, not_applicable).
result_status(full_access_to_be_granted_by_the_provider, required).
result_status(no_access_right_under_article_74_12, not_required).
result_status(source_code_access_to_be_granted, required).
result_status(no_source_code_access_under_article_74_13, not_required).
result_status(not_a_body_under_article_77_1, not_applicable).
result_status(access_to_be_granted_by_the_market_surveillance_authority, required).
result_status(no_access_right_under_article_77_1, not_required).
result_status(testing_to_be_organised_by_the_market_surveillance_authority, required).
result_status(no_testing_duty_under_article_77_3, not_required).
result_status(may_suspend_terminate_or_require_modification, permitted).
result_status(no_measure_under_article_76_3, not_applicable).
result_status(meets_article_76_4, compliant).
result_status(does_not_indicate_how_to_challenge_it, non_compliant).
result_status(does_not_indicate_the_grounds, non_compliant).
result_status(indicates_neither_the_grounds_nor_how_to_challenge_it, non_compliant).
result_status(bound_to_respect_confidentiality_under_article_78_1, required).
result_status(not_bound_by_article_78_1, not_required).
result_status(no_prior_consultation_required_under_article_78_3, not_required).
result_status(prior_consultation_of_the_originating_authority_and_the_deployer_required, required).
result_status(indeterminate(_), indeterminate).
result_status(needs_legal_review(_, _), needs_legal_review).
result_status(input_problems(_), input_problems).

powers_and_confidentiality_status(Request, Status) :-
    decide_powers_and_confidentiality(Request, powers_and_confidentiality_verdict(Status, _Result, _Basis, _Citations)).

powers_and_confidentiality_checklist(Request, Checklist) :-
    decide_powers_and_confidentiality(Request, powers_and_confidentiality_verdict(_Status, Result, _Basis, Citations)),
    request_umbrella(Request, Umbrella),
    answer_checklist(Result, Citations, Umbrella, Checklist).

answer_checklist(Result, Citations, _, Checklist) :-
    atom(Result),
    findall(item(Result, met, Citation), member(Citation, Citations), Checklist).
answer_checklist(indeterminate([ProfileKey]), _, Umbrella, [item(ProfileKey, unknown([ProfileKey]), Umbrella)]).
answer_checklist(needs_legal_review(open_textured(ProfileKey, Citation), _), _, _, [item(ProfileKey, unknown([ProfileKey]), Citation)]).
answer_checklist(needs_legal_review(cross_reference_unresolved(Citation, Target), _), _, _, [item(ProfileKey, unknown([ProfileKey]), Citation)]) :-
    outside_fact_row(ProfileKey, Citation, Target).
answer_checklist(input_problems(_), _, Umbrella, [item(input_check, unmet(failed), Umbrella)]).

powers_and_confidentiality_decision_resolvable(Request) :-
    decide_powers_and_confidentiality(Request, _Verdict).

statement(Value, attested(Value, attestation(host_service, recorded_moment, statement_supplied, none))).

ordinary_system([attribute(high_risk_classification, not_high_risk), attribute(annex_iii_area, not_referred_to_in_annex_iii), attribute(annex_i_product, not_related_to_an_annex_i_product), attribute(provider_category, other_provider), attribute(in_direct_connection_with_the_provision_of_financial_services, false)]).

ordinary_authority_case(InstitutionStatus, [attribute(union_institution_status, InstitutionStatus), attribute(high_risk_classification, not_high_risk), attribute(annex_iii_area, not_referred_to_in_annex_iii), attribute(annex_i_product, not_related_to_an_annex_i_product), attribute(placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution, false), attribute(in_direct_connection_with_the_provision_of_financial_services, false)]).

behind_case(Profile) :-
    statement(false, Platform),
    Profile = [attribute(supervised_operator_is_the_provider_or_in_the_providers_undertaking, true), attribute(based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking, true), attribute(part_of_a_designated_very_large_online_platform_or_search_engine, Platform), attribute(annex_iii_area, annex_iii_point_3), attribute(annex_i_product, not_related_to_an_annex_i_product), attribute(in_direct_connection_with_the_provision_of_financial_services, true)].

test(ai_office_not_applicable_before_the_general_date) :-
    ai_office_competence([], date(2026, 8, 1), Result, Basis, Citations),
    Result == not_applicable_on_date,
    Basis == [],
    Citations == [cite(eu_reg_2024_1689_art_113)].
test(ai_office_names_the_missing_operator_key) :-
    ordinary_system(Profile),
    ai_office_competence(Profile, date(2026, 9, 1), Result, Basis, Citations),
    Result == indeterminate([supervised_operator_is_the_provider_or_in_the_providers_undertaking]),
    Basis == [],
    Citations == [].
test(ai_office_names_the_missing_model_key) :-
    ordinary_system(System),
    Profile = [attribute(supervised_operator_is_the_provider_or_in_the_providers_undertaking, true)|System],
    ai_office_competence(Profile, date(2026, 9, 1), Result, _, _),
    Result == indeterminate([based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking]).
test(ai_office_refers_an_absent_platform_designation) :-
    ordinary_system(System),
    Profile = [attribute(supervised_operator_is_the_provider_or_in_the_providers_undertaking, true), attribute(based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking, false)|System],
    ai_office_competence(Profile, date(2026, 9, 1), Result, Basis, Citations),
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2024_1689_art_75_1_b), cite(designation_of_a_very_large_online_platform_or_search_engine_under_regulation_2022_2065)), [resolution(cite(designation_of_a_very_large_online_platform_or_search_engine_under_regulation_2022_2065), not_attempted), inputs_relied_on([part_of_a_designated_very_large_online_platform_or_search_engine - absent, in_direct_connection_with_the_provision_of_financial_services - false])]),
    Basis == [],
    Citations == [].
test(ai_office_point_a_is_settled_without_the_platform) :-
    ordinary_system(System),
    Profile = [attribute(supervised_operator_is_the_provider_or_in_the_providers_undertaking, true), attribute(based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking, true)|System],
    ai_office_competence(Profile, date(2026, 9, 1), Result, Basis, Citations),
    Result == ai_office_exclusively_competent_under_article_75_1_a,
    Basis == [],
    sort(Citations, CitationSet),
    sort([cite(eu_reg_2024_1689_art_75_1), cite(eu_reg_2024_1689_art_75_1_a)], CitationSet).
test(ai_office_platform_answer_carries_the_statement) :-
    ordinary_system(System),
    statement(true, Platform),
    Profile = [attribute(supervised_operator_is_the_provider_or_in_the_providers_undertaking, true), attribute(based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking, false), attribute(part_of_a_designated_very_large_online_platform_or_search_engine, Platform)|System],
    ai_office_competence(Profile, date(2026, 9, 1), Result, Basis, _),
    Result == ai_office_exclusively_competent_under_article_75_1_b,
    Basis == [outside_fact(part_of_a_designated_very_large_online_platform_or_search_engine, Platform)].
test(ai_office_refers_an_unsure_financial_connection) :-
    statement(false, Platform),
    Profile = [attribute(supervised_operator_is_the_provider_or_in_the_providers_undertaking, true), attribute(based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking, true), attribute(part_of_a_designated_very_large_online_platform_or_search_engine, Platform), attribute(high_risk_classification, high_risk_under_annex_iii), attribute(annex_iii_area, annex_iii_point_3), attribute(annex_i_product, not_related_to_an_annex_i_product), attribute(provider_category, regulated_financial_institution), attribute(in_direct_connection_with_the_provision_of_financial_services, unsure)],
    ai_office_competence(Profile, date(2028, 1, 1), Result, Basis, Citations),
    Result == needs_legal_review(open_textured(in_direct_connection_with_the_provision_of_financial_services, cite(eu_reg_2024_1689_art_75_1_a_iii)), [inputs_relied_on([in_direct_connection_with_the_provision_of_financial_services - unsure])]),
    Basis == [],
    Citations == [].
test(ai_office_never_names_a_key_behind_another) :-
    behind_case(Profile),
    findall(Result, ai_office_competence(Profile, date(2028, 9, 1), Result, _, _), Results),
    Results == [indeterminate([provider_category])].
test(authority_ordinary_system_is_national) :-
    ordinary_authority_case(not_a_union_institution_body_office_or_agency, Profile),
    market_surveillance_authority(Profile, date(2026, 9, 1), Result, Basis, Citations),
    Result == national_market_surveillance_authority,
    Basis == [],
    Citations == [cite(eu_reg_2024_1689_art_74_1)].
test(authority_court_of_justice_has_none) :-
    ordinary_authority_case(court_of_justice_acting_in_its_judicial_capacity, Profile),
    market_surveillance_authority(Profile, date(2026, 9, 1), Result, _, Citations),
    Result == no_market_surveillance_authority_for_the_court_of_justice_in_its_judicial_capacity,
    Citations == [cite(eu_reg_2024_1689_art_74_9)].
test(authority_identified_for_a_financial_institution) :-
    statement(true, Identified),
    Profile = [attribute(union_institution_status, not_a_union_institution_body_office_or_agency), attribute(high_risk_classification, high_risk_under_annex_i_only), attribute(annex_iii_area, not_referred_to_in_annex_iii), attribute(annex_i_product, annex_i_section_b), attribute(placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution, true), attribute(in_direct_connection_with_the_provision_of_financial_services, true), attribute(member_state_identified_another_authority_under_article_74_7, Identified)],
    market_surveillance_authority(Profile, date(2028, 9, 1), Result, Basis, Citations),
    Result == authority_identified_by_the_member_state_under_article_74_7,
    Basis == [outside_fact(member_state_identified_another_authority_under_article_74_7, Identified)],
    sort(Citations, CitationSet),
    sort([cite(eu_reg_2024_1689_art_74_6), cite(eu_reg_2024_1689_art_74_7)], CitationSet).
test(authority_annex_iii_point_6_goes_to_data_protection) :-
    Profile = [attribute(union_institution_status, not_a_union_institution_body_office_or_agency), attribute(high_risk_classification, high_risk_under_annex_iii), attribute(annex_iii_area, annex_iii_point_6), attribute(annex_i_product, not_related_to_an_annex_i_product), attribute(placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution, false), attribute(in_direct_connection_with_the_provision_of_financial_services, false)],
    market_surveillance_authority(Profile, date(2028, 1, 1), Result, _, Citations),
    Result == data_protection_supervisory_authority_or_authority_under_articles_41_to_44_of_directive_2016_680,
    Citations == [cite(eu_reg_2024_1689_art_74_8)].
test(authority_annex_iii_point_6_before_its_date_is_national) :-
    Profile = [attribute(union_institution_status, not_a_union_institution_body_office_or_agency), attribute(high_risk_classification, high_risk_under_annex_iii), attribute(annex_iii_area, annex_iii_point_6), attribute(annex_i_product, not_related_to_an_annex_i_product), attribute(placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution, false), attribute(in_direct_connection_with_the_provision_of_financial_services, false)],
    market_surveillance_authority(Profile, date(2027, 6, 1), Result, _, _),
    Result == national_market_surveillance_authority.
test(material_access_documentation_granted) :-
    provider_material_access([attribute(high_risk_classification, high_risk_under_annex_iii), attribute(access_necessary_to_fulfil_the_tasks, true)], documentation_and_data_sets, date(2028, 1, 1), Result, Citations),
    Result == full_access_to_be_granted_by_the_provider,
    Citations == [cite(eu_reg_2024_1689_art_74_12)].
test(material_access_waits_for_the_annex_iii_date) :-
    provider_material_access([attribute(high_risk_classification, high_risk_under_annex_iii)], documentation_and_data_sets, date(2027, 1, 1), Result, Citations),
    Result == not_applicable_on_date,
    sort(Citations, CitationSet),
    sort([cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)], CitationSet).
test(material_access_not_a_high_risk_system) :-
    provider_material_access([attribute(high_risk_classification, not_high_risk)], source_code, date(2028, 1, 1), Result, _),
    Result == not_a_high_risk_ai_system.
test(material_access_wrong_item) :-
    provider_material_access([], drawings, date(2026, 9, 1), Result, Citations),
    Result == input_problems([wrong_type(item)]),
    Citations == [].
test(input_problems_come_in_order) :-
    provider_material_access([attribute(colour, blue)], drawings, someday, Result, _),
    Result == input_problems([unknown_key(colour), wrong_type(item), wrong_type(assessment_date)]).
test(an_impossible_date_is_a_problem) :-
    ai_office_competence([], date(2026, 2, 29), Result, Basis, Citations),
    Result == input_problems([wrong_type(assessment_date)]),
    Basis == [],
    Citations == [].
test(a_leap_day_is_a_date) :-
    real_world_testing_measure([attribute(informed_of_a_serious_incident, true)], date(2028, 2, 29), Result, _),
    Result == may_suspend_terminate_or_require_modification.
test(an_unknown_key_is_a_problem) :-
    ai_office_competence([attribute(colour, blue)], date(2026, 9, 1), Result, _, _),
    Result == input_problems([unknown_key(colour)]).
test(body_outside_article_77) :-
    fundamental_rights_body_access([attribute(body_supervises_or_enforces_union_law_protecting_fundamental_rights, false)], information_or_documentation, date(2026, 9, 1), Result, Citations),
    Result == not_a_body_under_article_77_1,
    Citations == [cite(eu_reg_2024_1689_art_77_1)].
test(body_information_granted) :-
    fundamental_rights_body_access([attribute(body_supervises_or_enforces_union_law_protecting_fundamental_rights, true), attribute(information_created_or_maintained_under_this_regulation, true), attribute(access_necessary_for_the_mandate_within_the_jurisdiction, true)], information_or_documentation, date(2026, 9, 1), Result, Citations),
    Result == access_to_be_granted_by_the_market_surveillance_authority,
    sort(Citations, CitationSet),
    sort([cite(eu_reg_2024_1689_art_77_1), cite(eu_reg_2024_1689_art_77_1a)], CitationSet).
test(body_testing_of_a_system_that_is_not_high_risk) :-
    fundamental_rights_body_access([attribute(body_supervises_or_enforces_union_law_protecting_fundamental_rights, true), attribute(high_risk_classification, not_high_risk)], testing_of_the_high_risk_ai_system, date(2026, 9, 1), Result, Citations),
    Result == not_a_high_risk_ai_system,
    Citations == [cite(eu_reg_2024_1689_art_77_3)].
test(testing_measure_refers_unsure_grounds) :-
    real_world_testing_measure([attribute(informed_of_a_serious_incident, false), attribute(grounds_that_the_testing_conditions_are_not_met, unsure)], date(2026, 9, 1), Result, Citations),
    Result == needs_legal_review(open_textured(grounds_that_the_testing_conditions_are_not_met, cite(eu_reg_2024_1689_art_76_3)), [inputs_relied_on([grounds_that_the_testing_conditions_are_not_met - unsure])]),
    Citations == [].
test(testing_measure_names_a_missing_fact_before_a_referral) :-
    real_world_testing_measure([attribute(grounds_that_the_testing_conditions_are_not_met, unsure)], date(2026, 9, 1), Result, _),
    Result == indeterminate([informed_of_a_serious_incident]).
test(decision_statement_without_the_challenge) :-
    testing_decision_statement([attribute(decision_indicates_the_grounds, true), attribute(decision_indicates_how_to_challenge_it, false)], date(2026, 9, 1), Result, _),
    Result == does_not_indicate_how_to_challenge_it.
test(confidentiality_before_article_78_applies) :-
    confidentiality_duty([], date(2025, 8, 1), Result, Citations),
    Result == not_applicable_on_date,
    sort(Citations, CitationSet),
    sort([cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_b)], CitationSet).
test(confidentiality_binds_on_the_day_article_78_applies) :-
    confidentiality_duty([attribute(involved_in_the_application_of_this_regulation, true), attribute(obtained_in_carrying_out_its_tasks_and_activities, true)], date(2025, 8, 2), Result, Citations),
    Result == bound_to_respect_confidentiality_under_article_78_1,
    Citations == [cite(eu_reg_2024_1689_art_78_1)].
test(disclosure_needs_prior_consultation) :-
    confidential_disclosure_consultation([attribute(high_risk_classification, high_risk_under_annex_iii), attribute(annex_iii_area, annex_iii_point_6), attribute(exchanged_on_a_confidential_basis_between_competent_authorities, true), attribute(used_by_law_enforcement_border_control_immigration_or_asylum_authorities, true), attribute(disclosure_would_jeopardise_public_and_national_security_interests, true)], date(2028, 1, 1), Result, Citations),
    Result == prior_consultation_of_the_originating_authority_and_the_deployer_required,
    Citations == [cite(eu_reg_2024_1689_art_78_3)].
test(disclosure_waits_for_the_annex_iii_date) :-
    confidential_disclosure_consultation([attribute(high_risk_classification, high_risk_under_annex_iii)], date(2026, 1, 1), Result, Citations),
    Result == not_applicable_on_date,
    sort(Citations, CitationSet),
    sort([cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)], CitationSet).
test(verdict_carries_the_deontic_status) :-
    decide_powers_and_confidentiality(confidentiality_duty([attribute(involved_in_the_application_of_this_regulation, true), attribute(obtained_in_carrying_out_its_tasks_and_activities, true)], date(2026, 1, 1)), Verdict),
    Verdict == powers_and_confidentiality_verdict(required, bound_to_respect_confidentiality_under_article_78_1, [], [cite(eu_reg_2024_1689_art_78_1)]).
test(checklist_carries_a_citation_per_row) :-
    powers_and_confidentiality_checklist(testing_decision_statement([attribute(decision_indicates_the_grounds, true), attribute(decision_indicates_how_to_challenge_it, true)], date(2026, 9, 1)), Checklist),
    Checklist == [item(meets_article_76_4, met, cite(eu_reg_2024_1689_art_76_4))].

test(ai_office_point_a_is_not_the_deployer_answer, fail) :-
    ordinary_system(System),
    Profile = [attribute(supervised_operator_is_the_provider_or_in_the_providers_undertaking, true), attribute(based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking, true)|System],
    ai_office_competence(Profile, date(2026, 9, 1), ai_office_not_competent_for_this_deployer, _, _).
test(authority_court_of_justice_is_not_the_supervisor, fail) :-
    ordinary_authority_case(court_of_justice_acting_in_its_judicial_capacity, Profile),
    market_surveillance_authority(Profile, date(2026, 9, 1), european_data_protection_supervisor, _, _).
test(material_access_documentation_not_refused, fail) :-
    provider_material_access([attribute(high_risk_classification, high_risk_under_annex_iii), attribute(access_necessary_to_fulfil_the_tasks, true)], documentation_and_data_sets, date(2028, 1, 1), no_access_right_under_article_74_12, _).
