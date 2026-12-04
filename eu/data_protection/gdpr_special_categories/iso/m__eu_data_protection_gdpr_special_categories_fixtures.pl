% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_special_categories_fixtures, [gdpr_special_categories_subject/1, gdpr_special_categories_profile_for/2, gdpr_special_categories_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_special_categories_processing_permitted, [decide_processing_permitted/2]).

gdpr_special_categories_subject(not_special_category).
gdpr_special_categories_subject(health_no_claim_ineligible).
gdpr_special_categories_subject(health_explicit_consent_eligible).
gdpr_special_categories_subject(health_consent_barred_by_law_ineligible).
gdpr_special_categories_subject(health_consent_unsure_referral).
gdpr_special_categories_subject(health_consent_further_conditions_attested_false_eligible).
gdpr_special_categories_subject(health_consent_further_conditions_attested_true_referral).
gdpr_special_categories_subject(health_consent_with_official_authority_eligible).
gdpr_special_categories_subject(health_consent_without_official_authority_indeterminate).
gdpr_special_categories_subject(political_no_claim_ineligible).
gdpr_special_categories_subject(political_made_public_eligible).
gdpr_special_categories_subject(political_public_but_not_limited_ineligible).
gdpr_special_categories_subject(employment_law_absent_referral).
gdpr_special_categories_subject(employment_law_attested_eligible).
gdpr_special_categories_subject(employment_law_attested_false_ineligible).
gdpr_special_categories_subject(health_care_contract_eligible).
gdpr_special_categories_subject(health_care_no_contract_referral).
gdpr_special_categories_subject(scope_sex_life_unsure_referral).
gdpr_special_categories_subject(scope_sex_life_true_ineligible).
gdpr_special_categories_subject(criminal_register_route_b_ineligible).
gdpr_special_categories_subject(criminal_authorised_by_law_eligible).
gdpr_special_categories_subject(criminal_official_authority_eligible).
gdpr_special_categories_subject(criminal_no_route_ineligible).
gdpr_special_categories_subject(research_missing_keys_indeterminate).
gdpr_special_categories_subject(research_complete_eligible).
gdpr_special_categories_subject(duplicate_and_unknown_key_problems).
gdpr_special_categories_subject(well_formed_health_control_ineligible).

other_categories_false([attribute(reveals_racial_or_ethnic_origin, false), attribute(reveals_religious_or_philosophical_beliefs, false), attribute(reveals_trade_union_membership, false), attribute(concerns_sex_life_or_sexual_orientation, false), attribute(genetic_data_present, false), attribute(biometric_data_present, false)]).

health_case(CriminalData, Extra, Profile) :-
    other_categories_false(Others),
    append(Extra, [attribute(concerns_health, true), attribute(reveals_political_opinions, false), attribute(criminal_offence_data_present, CriminalData)|Others], Profile).

political_case(CriminalData, Extra, Profile) :-
    other_categories_false(Others),
    append(Extra, [attribute(reveals_political_opinions, true), attribute(concerns_health, false), attribute(criminal_offence_data_present, CriminalData)|Others], Profile).

quiet_case(Extra, Profile) :-
    other_categories_false(Others),
    append(Extra, [attribute(concerns_health, false), attribute(reveals_political_opinions, false)|Others], Profile).

attested_value(AttestedValue, attested(AttestedValue, attestation(decision_layer, attested_2026_11_30, statute_checked, none))).

consent_items(Extra, Items) :-
    append(Extra, [attribute(exception_claimed, art9_2_a), attribute(explicit_consent_given, true), attribute(consent_purposes_specified, true), attribute(consent_satisfies_definition, true)], Items).

employment_items(Extra, Items) :-
    append(Extra, [attribute(exception_claimed, art9_2_b), attribute(processing_necessary, true), attribute(employment_social_security_or_social_protection_field, true), attribute(appropriate_safeguards, true)], Items).

health_care_items(ContractValue, Items) :-
    Items = [attribute(exception_claimed, art9_2_h), attribute(processing_necessary, true), attribute(purpose_is_health_or_social_care, true), attribute(pursuant_to_contract_with_health_professional, ContractValue), attribute(processed_under_professional_secrecy, true)].

research_items(Extra, Items) :-
    append(Extra, [attribute(exception_claimed, art9_2_j), attribute(processing_necessary, true), attribute(purpose_is_archiving_research_or_statistics, true)], Items).

criminal_law_route_items(RegisterValue, Items) :-
    attested_value(true, LawAttested),
    Items = [attribute(criminal_offence_data_present, true), attribute(processing_under_official_authority_control, false), attribute(comprehensive_register_of_criminal_convictions, RegisterValue), attribute(criminal_data_authorising_law_exists, LawAttested), attribute(criminal_data_law_safeguards_appropriate, true)].

criminal_official_items(OfficialValue, Items) :-
    attested_value(false, LawAttested),
    Items = [attribute(criminal_offence_data_present, true), attribute(processing_under_official_authority_control, OfficialValue), attribute(criminal_data_authorising_law_exists, LawAttested)].

scope_example(SexLifeValue, Profile) :-
    Profile = [attribute(genetic_data_present, false), attribute(biometric_data_present, false), attribute(criminal_offence_data_present, false), attribute(concerns_health, false), attribute(concerns_sex_life_or_sexual_orientation, SexLifeValue), attribute(reveals_political_opinions, false), attribute(reveals_racial_or_ethnic_origin, false), attribute(reveals_religious_or_philosophical_beliefs, unsure), attribute(reveals_trade_union_membership, unsure)].

gdpr_special_categories_profile_for(not_special_category, Profile) :-
    quiet_case([attribute(criminal_offence_data_present, false)], Profile).
gdpr_special_categories_profile_for(health_no_claim_ineligible, Profile) :-
    health_case(false, [], Profile).
gdpr_special_categories_profile_for(health_explicit_consent_eligible, Profile) :-
    consent_items([], Items),
    health_case(false, Items, Profile).
gdpr_special_categories_profile_for(health_consent_barred_by_law_ineligible, Profile) :-
    attested_value(true, Barred),
    consent_items([attribute(prohibition_lifting_barred_by_law, Barred)], Items),
    health_case(false, Items, Profile).
gdpr_special_categories_profile_for(health_consent_unsure_referral, Profile) :-
    health_case(false, [attribute(exception_claimed, art9_2_a), attribute(explicit_consent_given, true), attribute(consent_purposes_specified, true), attribute(consent_satisfies_definition, unsure)], Profile).
gdpr_special_categories_profile_for(health_consent_further_conditions_attested_false_eligible, Profile) :-
    attested_value(false, Conditions),
    consent_items([attribute(member_state_further_conditions_exist, Conditions)], Items),
    health_case(false, Items, Profile).
gdpr_special_categories_profile_for(health_consent_further_conditions_attested_true_referral, Profile) :-
    attested_value(true, Conditions),
    consent_items([attribute(member_state_further_conditions_exist, Conditions)], Items),
    health_case(false, Items, Profile).
gdpr_special_categories_profile_for(health_consent_with_official_authority_eligible, Profile) :-
    consent_items([attribute(processing_under_official_authority_control, true)], Items),
    health_case(true, Items, Profile).
gdpr_special_categories_profile_for(health_consent_without_official_authority_indeterminate, Profile) :-
    consent_items([attribute(processing_under_official_authority_control, false)], Items),
    health_case(true, Items, Profile).
gdpr_special_categories_profile_for(political_no_claim_ineligible, Profile) :-
    political_case(false, [], Profile).
gdpr_special_categories_profile_for(political_made_public_eligible, Profile) :-
    political_case(false, [attribute(exception_claimed, art9_2_e), attribute(manifestly_made_public_by_data_subject, true)], Profile).
gdpr_special_categories_profile_for(political_public_but_not_limited_ineligible, Profile) :-
    political_case(false, [attribute(exception_claimed, art9_2_e), attribute(processing_limited_to_data_made_public_by_the_data_subject, false), attribute(manifestly_made_public_by_data_subject, true)], Profile).
gdpr_special_categories_profile_for(employment_law_absent_referral, Profile) :-
    employment_items([], Items),
    health_case(false, Items, Profile).
gdpr_special_categories_profile_for(employment_law_attested_eligible, Profile) :-
    attested_value(true, LawAttested),
    employment_items([attribute(employment_law_or_collective_agreement_authorises, LawAttested)], Items),
    health_case(false, Items, Profile).
gdpr_special_categories_profile_for(employment_law_attested_false_ineligible, Profile) :-
    attested_value(false, LawAttested),
    employment_items([attribute(employment_law_or_collective_agreement_authorises, LawAttested)], Items),
    health_case(false, Items, Profile).
gdpr_special_categories_profile_for(health_care_contract_eligible, Profile) :-
    health_care_items(true, Items),
    health_case(false, Items, Profile).
gdpr_special_categories_profile_for(health_care_no_contract_referral, Profile) :-
    health_care_items(false, Items),
    health_case(false, Items, Profile).
gdpr_special_categories_profile_for(scope_sex_life_unsure_referral, Profile) :-
    scope_example(unsure, Profile).
gdpr_special_categories_profile_for(scope_sex_life_true_ineligible, Profile) :-
    scope_example(true, Profile).
gdpr_special_categories_profile_for(criminal_register_route_b_ineligible, Profile) :-
    criminal_law_route_items(true, Items),
    quiet_case(Items, Profile).
gdpr_special_categories_profile_for(criminal_authorised_by_law_eligible, Profile) :-
    criminal_law_route_items(false, Items),
    quiet_case(Items, Profile).
gdpr_special_categories_profile_for(criminal_official_authority_eligible, Profile) :-
    criminal_official_items(true, Items),
    quiet_case(Items, Profile).
gdpr_special_categories_profile_for(criminal_no_route_ineligible, Profile) :-
    criminal_official_items(false, Items),
    quiet_case(Items, Profile).
gdpr_special_categories_profile_for(research_missing_keys_indeterminate, Profile) :-
    research_items([], Items),
    health_case(false, Items, Profile).
gdpr_special_categories_profile_for(research_complete_eligible, Profile) :-
    attested_value(true, LawAttested),
    research_items([attribute(accordance_with_article_89_1, true), attribute(authorising_law_proportionate_and_respects_essence, true), attribute(suitable_and_specific_measures, true), attribute(research_archiving_statistics_law_basis_exists, LawAttested)], Items),
    health_case(false, Items, Profile).
gdpr_special_categories_profile_for(duplicate_and_unknown_key_problems, Profile) :-
    Profile = [attribute(concerns_health, true), attribute(concerns_health, false), attribute(colour, red)].
gdpr_special_categories_profile_for(well_formed_health_control_ineligible, Profile) :-
    Profile = [attribute(concerns_health, true), attribute(criminal_offence_data_present, false)].

gdpr_special_categories_assess(Subject, Result) :-
    gdpr_special_categories_profile_for(Subject, Profile),
    decide_processing_permitted(Profile, Result).

has_one_profile(Subject) :-
    findall(Profile, gdpr_special_categories_profile_for(Subject, Profile), Profiles),
    length(Profiles, 1).

test(every_subject_has_exactly_one_profile) :-
    findall(Subject, gdpr_special_categories_subject(Subject), Subjects),
    maplist(has_one_profile, Subjects).
test(every_subject_is_assessed_once) :-
    findall(Subject - Result, (gdpr_special_categories_subject(Subject), gdpr_special_categories_assess(Subject, Result)), Results),
    findall(Subject, gdpr_special_categories_subject(Subject), Subjects),
    same_length(Results, Subjects).
