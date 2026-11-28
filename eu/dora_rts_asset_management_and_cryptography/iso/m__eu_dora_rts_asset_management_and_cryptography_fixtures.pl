% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_asset_management_and_cryptography_fixtures, [dora_rts_asset_management_and_cryptography_subject/1, dora_rts_asset_management_and_cryptography_profile_for/2, dora_rts_asset_management_and_cryptography_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_hof, [exclude/3]).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_dora_rts_asset_management_and_cryptography, [decide_dora_rts_asset_management_and_cryptography/2]).

dora_rts_asset_management_and_cryptography_subject(non_microenterprise_all_performed).
dora_rts_asset_management_and_cryptography_subject(non_microenterprise_legacy_records_missing).
dora_rts_asset_management_and_cryptography_subject(microenterprise_all_performed).
dora_rts_asset_management_and_cryptography_subject(microenterprise_legacy_records_missing).
dora_rts_asset_management_and_cryptography_subject(microenterprise_certificate_register_missing).
dora_rts_asset_management_and_cryptography_subject(article_16_1_entity).
dora_rts_asset_management_and_cryptography_subject(not_article_16_1_entity_all_false).
dora_rts_asset_management_and_cryptography_subject(gate_unstated).
dora_rts_asset_management_and_cryptography_subject(unsure_certificate_renewal).
dora_rts_asset_management_and_cryptography_subject(trigger_unstated_legacy_performed).
dora_rts_asset_management_and_cryptography_subject(trigger_unstated_legacy_unsure).
dora_rts_asset_management_and_cryptography_subject(one_duty_false_others_unstated).
dora_rts_asset_management_and_cryptography_subject(one_duty_performed_others_unstated).
dora_rts_asset_management_and_cryptography_subject(several_duties_outstanding).
dora_rts_asset_management_and_cryptography_subject(microenterprise_stated_unsure).
dora_rts_asset_management_and_cryptography_subject(unknown_key_given).
dora_rts_asset_management_and_cryptography_subject(gate_stated_twice).

dora_rts_asset_management_and_cryptography_profile_for(non_microenterprise_all_performed, Profile) :-
    base_profile(false, false, true, Profile).
dora_rts_asset_management_and_cryptography_profile_for(non_microenterprise_legacy_records_missing, Profile) :-
    base_profile(false, false, true, Base),
    set_value(Base, asset_policy_prescribes_records_for_legacy_system_risk_assessment, false, Profile).
dora_rts_asset_management_and_cryptography_profile_for(microenterprise_all_performed, Profile) :-
    base_profile(false, true, true, Profile).
dora_rts_asset_management_and_cryptography_profile_for(microenterprise_legacy_records_missing, Profile) :-
    base_profile(false, true, true, Base),
    set_value(Base, asset_policy_prescribes_records_for_legacy_system_risk_assessment, false, Profile).
dora_rts_asset_management_and_cryptography_profile_for(microenterprise_certificate_register_missing, Profile) :-
    base_profile(false, true, true, Base),
    set_value(Base, certificate_register_created_maintained_and_kept_up_to_date, false, Profile).
dora_rts_asset_management_and_cryptography_profile_for(article_16_1_entity, Profile) :-
    base_profile(true, false, false, Profile).
dora_rts_asset_management_and_cryptography_profile_for(not_article_16_1_entity_all_false, Profile) :-
    base_profile(false, false, false, Profile).
dora_rts_asset_management_and_cryptography_profile_for(gate_unstated, Profile) :-
    base_profile(false, false, true, Base),
    drop_key(Base, financial_entity_is_article_16_1_entity, Profile).
dora_rts_asset_management_and_cryptography_profile_for(unsure_certificate_renewal, Profile) :-
    base_profile(false, false, true, Base),
    set_value(Base, certificates_renewed_promptly_before_expiration, unsure, Profile).
dora_rts_asset_management_and_cryptography_profile_for(trigger_unstated_legacy_performed, Profile) :-
    base_profile(false, false, true, Base),
    drop_key(Base, financial_entity_is_microenterprise, Profile).
dora_rts_asset_management_and_cryptography_profile_for(trigger_unstated_legacy_unsure, Profile) :-
    base_profile(false, false, true, Base),
    drop_key(Base, financial_entity_is_microenterprise, WithoutTrigger),
    set_value(WithoutTrigger, asset_policy_prescribes_records_for_legacy_system_risk_assessment, unsure, Profile).
dora_rts_asset_management_and_cryptography_profile_for(one_duty_false_others_unstated, Profile) :-
    Profile = [attribute(financial_entity_is_article_16_1_entity, false), attribute(ict_asset_management_policy_developed_documented_and_implemented, false)].
dora_rts_asset_management_and_cryptography_profile_for(one_duty_performed_others_unstated, Profile) :-
    Profile = [attribute(financial_entity_is_article_16_1_entity, false), attribute(ict_asset_management_policy_developed_documented_and_implemented, true)].
dora_rts_asset_management_and_cryptography_profile_for(several_duties_outstanding, Profile) :-
    base_profile(false, false, true, Base),
    set_value(Base, encryption_policy_has_criteria_for_selecting_cryptographic_techniques, false, FirstEdit),
    set_value(FirstEdit, mitigation_and_monitoring_where_leading_practices_or_standards_not_followed, false, SecondEdit),
    set_value(SecondEdit, certificate_register_created_maintained_and_kept_up_to_date, false, Profile).
dora_rts_asset_management_and_cryptography_profile_for(microenterprise_stated_unsure, Profile) :-
    base_profile(false, unsure, true, Profile).
dora_rts_asset_management_and_cryptography_profile_for(unknown_key_given, Profile) :-
    base_profile(false, false, true, Base),
    append(Base, [attribute(financial_entity_type, credit_institution)], Profile).
dora_rts_asset_management_and_cryptography_profile_for(gate_stated_twice, [attribute(financial_entity_is_article_16_1_entity, false)|Base]) :-
    base_profile(false, false, true, Base).

duty_keys([ict_asset_management_policy_developed_documented_and_implemented, asset_policy_prescribes_monitoring_and_management_of_asset_lifecycle, asset_policy_prescribes_records_of_ict_assets, asset_policy_prescribes_records_for_legacy_system_risk_assessment, ict_asset_management_procedure_developed_documented_and_implemented, asset_procedure_specifies_criticality_assessment_criteria, encryption_policy_developed_documented_and_implemented, encryption_policy_designed_on_data_classification_and_ict_risk_assessment, encryption_policy_has_rules_for_data_at_rest_and_in_transit, encryption_policy_has_rules_for_data_in_use_where_necessary, encryption_policy_has_rules_for_network_connections_and_external_traffic, encryption_policy_has_rules_for_cryptographic_key_management, data_in_use_protected_where_its_encryption_is_not_possible, encryption_policy_has_criteria_for_selecting_cryptographic_techniques, mitigation_and_monitoring_where_leading_practices_or_standards_not_followed, encryption_policy_has_provisions_for_updating_cryptographic_technology, mitigation_and_monitoring_where_cryptographic_technology_not_updated, encryption_policy_requires_recording_of_mitigation_measures_with_reasons, key_management_policy_has_requirements_for_whole_key_lifecycle, key_protection_controls_identified_and_implemented, key_protection_controls_designed_on_data_classification_and_ict_risk_assessment, key_replacement_methods_developed_and_implemented, certificate_register_created_maintained_and_kept_up_to_date, certificates_renewed_promptly_before_expiration]).

base_profile(GateValue, TriggerValue, DutyValue, Profile) :-
    duty_keys(DutyKeys),
    maplist(key_attribute(DutyValue), DutyKeys, DutyAttributes),
    Profile = [attribute(financial_entity_is_article_16_1_entity, GateValue), attribute(financial_entity_is_microenterprise, TriggerValue)|DutyAttributes].

key_attribute(Value, Key, attribute(Key, Value)).

set_value(Profile, Key, Value, NewProfile) :-
    maplist(replace_attribute(Key, Value), Profile, NewProfile).

replace_attribute(Key, Value, attribute(OtherKey, _), attribute(Key, Value)) :-
    OtherKey == Key.
replace_attribute(Key, _, attribute(OtherKey, OtherValue), attribute(OtherKey, OtherValue)) :-
    OtherKey \== Key.

drop_key(Profile, Key, NewProfile) :-
    exclude(attribute_has_key(Key), Profile, NewProfile).

attribute_has_key(Key, attribute(OtherKey, _)) :-
    OtherKey == Key.

dora_rts_asset_management_and_cryptography_assess(Subject, Result) :-
    dora_rts_asset_management_and_cryptography_profile_for(Subject, Profile),
    decide_dora_rts_asset_management_and_cryptography(Profile, Result).
