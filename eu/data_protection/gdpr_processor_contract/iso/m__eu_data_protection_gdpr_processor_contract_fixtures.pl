% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_processor_contract_fixtures, [gdpr_processor_contract_subject/1, gdpr_processor_contract_profile_for/2, gdpr_processor_contract_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_processor_contract_processor_contract_status, [decide_processor_contract/2]).

gdpr_processor_contract_subject(eligible_no_subprocessor).
gdpr_processor_contract_subject(ineligible_missing_audit_rights).
gdpr_processor_contract_subject(ineligible_missing_audit_and_writing).
gdpr_processor_contract_subject(ineligible_governed_by_third_country_law).
gdpr_processor_contract_subject(eligible_specific_written).
gdpr_processor_contract_subject(ineligible_authorisation_after_engagement).
gdpr_processor_contract_subject(eligible_general_written).
gdpr_processor_contract_subject(ineligible_no_opportunity_to_object).
gdpr_processor_contract_subject(ineligible_no_authorisation).
gdpr_processor_contract_subject(not_applicable_not_on_behalf).
gdpr_processor_contract_subject(indeterminate_absent_role_gate).
gdpr_processor_contract_subject(referred_role_unsure).
gdpr_processor_contract_subject(referred_processor_became_controller).
gdpr_processor_contract_subject(indeterminate_missing_duration).
gdpr_processor_contract_subject(referred_unsure_binding).
gdpr_processor_contract_subject(eligible_article_29_true).
gdpr_processor_contract_subject(eligible_article_29_law_requires).
gdpr_processor_contract_subject(ineligible_article_29_law_does_not_require).
gdpr_processor_contract_subject(referred_article_29_law_absent).
gdpr_processor_contract_subject(eligible_with_standard_clauses).
gdpr_processor_contract_subject(input_problems_duplicate_and_unknown).

base_profile([attribute(contract_binding_on_processor, true), attribute(contract_governed_by_union_or_member_state_law, true), attribute(contract_in_writing, true), attribute(contract_sets_out_categories_of_data_subjects, true), attribute(contract_sets_out_controller_obligations_and_rights, true), attribute(contract_sets_out_duration, true), attribute(contract_sets_out_nature_of_processing, true), attribute(contract_sets_out_purpose_of_processing, true), attribute(contract_sets_out_subject_matter, true), attribute(contract_sets_out_type_of_personal_data, true), attribute(processing_on_behalf_of_controller, true), attribute(processor_determines_purposes_and_means, false), attribute(processor_provides_sufficient_guarantees, true), attribute(stipulates_assistance_with_articles_32_to_36_obligations, true), attribute(stipulates_assistance_with_data_subject_requests, true), attribute(stipulates_conditions_for_engaging_another_processor, true), attribute(stipulates_confidentiality_commitment, true), attribute(stipulates_deletion_or_return_of_personal_data, true), attribute(stipulates_information_and_audit_rights, true), attribute(stipulates_notice_of_infringing_instruction, true), attribute(stipulates_processing_only_on_documented_instructions, true), attribute(stipulates_security_measures, true), attribute(subprocessor_engaged, false)]).

specific_written_profile(Profile) :-
    base_profile(BaseProfile),
    with_attribute(subprocessor_engaged, true, BaseProfile, EngagedProfile),
    append(EngagedProfile, [attribute(subprocessor_authorisation, specific_written), attribute(subprocessor_authorisation_given_before_engagement, true), attribute(subprocessor_contract_governed_by_union_or_member_state_law, true), attribute(subprocessor_contract_in_writing, true), attribute(subprocessor_obligations_same, true), attribute(subprocessor_provides_sufficient_guarantees, true)], Profile).

general_written_profile(Profile) :-
    specific_written_profile(SpecificProfile),
    with_attribute(subprocessor_authorisation, general_written, SpecificProfile, GeneralProfile),
    append(GeneralProfile, [attribute(controller_given_opportunity_to_object, true), attribute(processor_informed_controller_of_intended_changes, true)], Profile).

conduct_false_profile(Profile) :-
    base_profile(BaseProfile),
    with_attribute(processing_only_on_controller_instructions, false, BaseProfile, Profile).

gdpr_processor_contract_profile_for(eligible_no_subprocessor, Profile) :-
    base_profile(Profile).
gdpr_processor_contract_profile_for(ineligible_missing_audit_rights, Profile) :-
    base_profile(BaseProfile),
    with_attribute(stipulates_information_and_audit_rights, false, BaseProfile, Profile).
gdpr_processor_contract_profile_for(ineligible_missing_audit_and_writing, Profile) :-
    base_profile(BaseProfile),
    with_attribute(stipulates_information_and_audit_rights, false, BaseProfile, AuditProfile),
    with_attribute(contract_in_writing, false, AuditProfile, Profile).
gdpr_processor_contract_profile_for(ineligible_governed_by_third_country_law, Profile) :-
    base_profile(BaseProfile),
    with_attribute(contract_governed_by_union_or_member_state_law, false, BaseProfile, Profile).
gdpr_processor_contract_profile_for(eligible_specific_written, Profile) :-
    specific_written_profile(Profile).
gdpr_processor_contract_profile_for(ineligible_authorisation_after_engagement, Profile) :-
    specific_written_profile(SpecificProfile),
    with_attribute(subprocessor_authorisation_given_before_engagement, false, SpecificProfile, Profile).
gdpr_processor_contract_profile_for(eligible_general_written, Profile) :-
    general_written_profile(Profile).
gdpr_processor_contract_profile_for(ineligible_no_opportunity_to_object, Profile) :-
    general_written_profile(GeneralProfile),
    with_attribute(controller_given_opportunity_to_object, false, GeneralProfile, Profile).
gdpr_processor_contract_profile_for(ineligible_no_authorisation, Profile) :-
    specific_written_profile(SpecificProfile),
    with_attribute(subprocessor_authorisation, none, SpecificProfile, Profile).
gdpr_processor_contract_profile_for(not_applicable_not_on_behalf, Profile) :-
    base_profile(BaseProfile),
    with_attribute(processing_on_behalf_of_controller, false, BaseProfile, Profile).
gdpr_processor_contract_profile_for(indeterminate_absent_role_gate, Profile) :-
    base_profile(BaseProfile),
    without_attribute(processing_on_behalf_of_controller, BaseProfile, Profile).
gdpr_processor_contract_profile_for(referred_role_unsure, Profile) :-
    base_profile(BaseProfile),
    with_attribute(processing_on_behalf_of_controller, unsure, BaseProfile, Profile).
gdpr_processor_contract_profile_for(referred_processor_became_controller, Profile) :-
    base_profile(BaseProfile),
    with_attribute(processor_determines_purposes_and_means, true, BaseProfile, Profile).
gdpr_processor_contract_profile_for(indeterminate_missing_duration, Profile) :-
    base_profile(BaseProfile),
    without_attribute(contract_sets_out_duration, BaseProfile, Profile).
gdpr_processor_contract_profile_for(referred_unsure_binding, Profile) :-
    base_profile(BaseProfile),
    with_attribute(contract_binding_on_processor, unsure, BaseProfile, Profile).
gdpr_processor_contract_profile_for(eligible_article_29_true, Profile) :-
    base_profile(BaseProfile),
    with_attribute(processing_only_on_controller_instructions, true, BaseProfile, Profile).
gdpr_processor_contract_profile_for(eligible_article_29_law_requires, Profile) :-
    conduct_false_profile(ConductProfile),
    with_attribute(processing_required_by_union_or_member_state_law, attested(true, attestation(host, moment, reason, none)), ConductProfile, Profile).
gdpr_processor_contract_profile_for(ineligible_article_29_law_does_not_require, Profile) :-
    conduct_false_profile(ConductProfile),
    with_attribute(processing_required_by_union_or_member_state_law, attested(false, attestation(host, moment, reason, none)), ConductProfile, Profile).
gdpr_processor_contract_profile_for(referred_article_29_law_absent, Profile) :-
    conduct_false_profile(Profile).
gdpr_processor_contract_profile_for(eligible_with_standard_clauses, Profile) :-
    base_profile(BaseProfile),
    with_attribute(standard_clauses_adopted, attested(true, attestation(host, moment, reason, none)), BaseProfile, Profile).
gdpr_processor_contract_profile_for(input_problems_duplicate_and_unknown, Profile) :-
    base_profile(BaseProfile),
    append(BaseProfile, [attribute(contract_in_writing, true), attribute(colour, red)], Profile).

without_attribute(_, [], []).
without_attribute(RemovedKey, [attribute(AttributeKey, _)|Attributes], Remainder) :-
    AttributeKey == RemovedKey,
    without_attribute(RemovedKey, Attributes, Remainder).
without_attribute(RemovedKey, [attribute(AttributeKey, Value)|Attributes], [attribute(AttributeKey, Value)|Remainder]) :-
    AttributeKey \== RemovedKey,
    without_attribute(RemovedKey, Attributes, Remainder).

with_attribute(ChangedKey, Value, Attributes, [attribute(ChangedKey, Value)|Remainder]) :-
    without_attribute(ChangedKey, Attributes, Remainder).

gdpr_processor_contract_assess(Subject, Result) :-
    gdpr_processor_contract_profile_for(Subject, Profile),
    decide_processor_contract(Profile, Result).
