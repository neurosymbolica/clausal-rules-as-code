% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dsa_arts_25_26_interface_and_ads_order_fixtures, [dsa_arts_25_26_interface_and_ads_order_subject/1, dsa_arts_25_26_interface_and_ads_order_profile_for/2, dsa_arts_25_26_interface_and_ads_order_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_keys/2]).
:- use_module(formalize_lib, [not_member/2]).
:- use_module(m__eu_dsa_arts_25_26_interface_and_ads_order_dsa_arts_25_26_interface_and_ads_order, [decide_dsa_arts_25_26_interface_and_ads_order/2]).

dsa_arts_25_26_interface_and_ads_order_subject(large_platform_all_duties_met).
dsa_arts_25_26_interface_and_ads_order_subject(deceptive_interface_not_covered).
dsa_arts_25_26_interface_and_ads_order_subject(deceptive_interface_covered_by_other_instruments).
dsa_arts_25_26_interface_and_ads_order_subject(advertisement_payer_differs_unidentified).
dsa_arts_25_26_interface_and_ads_order_subject(advertisement_payer_differs_identified).
dsa_arts_25_26_interface_and_ads_order_subject(no_declaration_functionality).
dsa_arts_25_26_interface_and_ads_order_subject(declaration_functionality_provided).
dsa_arts_25_26_interface_and_ads_order_subject(declared_content_unidentifiable).
dsa_arts_25_26_interface_and_ads_order_subject(declared_content_identifiable).
dsa_arts_25_26_interface_and_ads_order_subject(sensitive_profiling_advertisement).
dsa_arts_25_26_interface_and_ads_order_subject(profiling_without_special_categories).
dsa_arts_25_26_interface_and_ads_order_subject(micro_enterprise_not_designated).
dsa_arts_25_26_interface_and_ads_order_subject(micro_enterprise_designated).
dsa_arts_25_26_interface_and_ads_order_subject(micro_enterprise_designation_absent).
dsa_arts_25_26_interface_and_ads_order_subject(within_twelve_months_after_losing_status_not_designated).
dsa_arts_25_26_interface_and_ads_order_subject(past_twelve_months_after_losing_status_not_designated).
dsa_arts_25_26_interface_and_ads_order_subject(interface_judgement_unsure).
dsa_arts_25_26_interface_and_ads_order_subject(interface_judgement_settled).
dsa_arts_25_26_interface_and_ads_order_subject(enterprise_status_missing).
dsa_arts_25_26_interface_and_ads_order_subject(enterprise_status_stated).
dsa_arts_25_26_interface_and_ads_order_subject(malformed_value).
dsa_arts_25_26_interface_and_ads_order_subject(well_formed_value).

subject_overrides(large_platform_all_duties_met, []).
subject_overrides(deceptive_interface_not_covered, [interface_deceives_manipulates_or_impairs_free_and_informed_decisions - true]).
subject_overrides(deceptive_interface_covered_by_other_instruments, [interface_deceives_manipulates_or_impairs_free_and_informed_decisions - true, practice_covered_by_directive_2005_29_or_regulation_2016_679 - true]).
subject_overrides(advertisement_payer_differs_unidentified, [person_who_paid_differs_from_person_on_whose_behalf_advertisement_is_presented - true, recipients_can_identify_person_who_paid_for_advertisement - false]).
subject_overrides(advertisement_payer_differs_identified, [person_who_paid_differs_from_person_on_whose_behalf_advertisement_is_presented - true, recipients_can_identify_person_who_paid_for_advertisement - true]).
subject_overrides(no_declaration_functionality, [commercial_communications_declaration_functionality_provided - false]).
subject_overrides(declaration_functionality_provided, [commercial_communications_declaration_functionality_provided - true]).
subject_overrides(declared_content_unidentifiable, [recipient_declared_content_contains_commercial_communications - true, other_recipients_can_identify_declared_commercial_communications - false]).
subject_overrides(declared_content_identifiable, [recipient_declared_content_contains_commercial_communications - true, other_recipients_can_identify_declared_commercial_communications - true]).
subject_overrides(sensitive_profiling_advertisement, [advertisements_based_on_profiling_using_special_categories_of_personal_data - true]).
subject_overrides(profiling_without_special_categories, [advertisements_based_on_profiling_using_special_categories_of_personal_data - false]).
subject_overrides(micro_enterprise_not_designated, [provider_qualifies_as_micro_or_small_enterprise - true, designated_as_very_large_online_platform - attested(false, attestation(host_operator, attestation_time, commission_designation_list_checked, none))]).
subject_overrides(micro_enterprise_designated, [provider_qualifies_as_micro_or_small_enterprise - true, designated_as_very_large_online_platform - attested(true, attestation(host_operator, attestation_time, commission_designation_list_checked, none))]).
subject_overrides(micro_enterprise_designation_absent, [provider_qualifies_as_micro_or_small_enterprise - true]).
subject_overrides(within_twelve_months_after_losing_status_not_designated, [provider_within_12_months_after_losing_micro_or_small_status - true, designated_as_very_large_online_platform - attested(false, attestation(host_operator, attestation_time, commission_designation_list_checked, none))]).
subject_overrides(past_twelve_months_after_losing_status_not_designated, [provider_within_12_months_after_losing_micro_or_small_status - false, designated_as_very_large_online_platform - attested(false, attestation(host_operator, attestation_time, commission_designation_list_checked, none))]).
subject_overrides(interface_judgement_unsure, [interface_deceives_manipulates_or_impairs_free_and_informed_decisions - unsure]).
subject_overrides(interface_judgement_settled, [interface_deceives_manipulates_or_impairs_free_and_informed_decisions - false]).
subject_overrides(enterprise_status_missing, [provider_qualifies_as_micro_or_small_enterprise - absent, provider_within_12_months_after_losing_micro_or_small_status - absent]).
subject_overrides(enterprise_status_stated, [provider_qualifies_as_micro_or_small_enterprise - false, provider_within_12_months_after_losing_micro_or_small_status - false]).
subject_overrides(malformed_value, [advertisements_presented_to_recipient_on_interface - unsure]).
subject_overrides(well_formed_value, [advertisements_presented_to_recipient_on_interface - true]).

large_platform_baseline_values([advertisements_presented_to_recipient_on_interface - true, interface_deceives_manipulates_or_impairs_free_and_informed_decisions - false, practice_covered_by_directive_2005_29_or_regulation_2016_679 - false, recipients_can_identify_that_information_is_advertisement - true, recipients_can_identify_person_on_whose_behalf_advertisement_is_presented - true, recipients_can_access_meaningful_information_on_main_parameters - true, person_who_paid_differs_from_person_on_whose_behalf_advertisement_is_presented - false, recipients_can_identify_person_who_paid_for_advertisement - absent, advertisements_based_on_profiling_using_special_categories_of_personal_data - false, commercial_communications_declaration_functionality_provided - true, recipient_declared_content_contains_commercial_communications - false, other_recipients_can_identify_declared_commercial_communications - absent, provider_qualifies_as_micro_or_small_enterprise - false, provider_within_12_months_after_losing_micro_or_small_status - false, designated_as_very_large_online_platform - absent]).

dsa_arts_25_26_interface_and_ads_order_profile_for(Subject, Profile) :-
    subject_overrides(Subject, Overrides),
    large_platform_baseline_values(Baseline),
    apply_overrides(Baseline, Overrides, Profile).

apply_overrides([], _, []).
apply_overrides([ProfileKey - BaselineValue|Rest], Overrides, Profile) :-
    override_value(ProfileKey, BaselineValue, Overrides, Value),
    apply_overrides(Rest, Overrides, RestProfile),
    add_attribute(Value, ProfileKey, RestProfile, Profile).

override_value(ProfileKey, _, Overrides, Value) :-
    member(ProfileKey - Value, Overrides).
override_value(ProfileKey, BaselineValue, Overrides, BaselineValue) :-
    pairs_keys(Overrides, OverriddenKeys),
    not_member(ProfileKey, OverriddenKeys).

add_attribute(absent, _, Profile, Profile).
add_attribute(Value, ProfileKey, Profile, [attribute(ProfileKey, Value)|Profile]) :-
    dif(Value, absent).

dsa_arts_25_26_interface_and_ads_order_assess(Subject, Result) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(Subject, Profile),
    decide_dsa_arts_25_26_interface_and_ads_order(Profile, Result).
