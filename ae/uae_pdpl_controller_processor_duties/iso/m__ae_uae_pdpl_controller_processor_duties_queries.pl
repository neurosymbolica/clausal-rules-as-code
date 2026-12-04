% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_controller_processor_duties_queries, [uae_pdpl_controller_processor_duties_profile_keys/1, uae_pdpl_controller_processor_duties_what_if/4, officer_required/0, officer_not_required/0, assessment_required/0, assessment_not_required/0, assessment_content_complete/0, item_a_explanation_of_processing_operations_and_purpose/0, item_b_necessity_and_suitability_of_processing/0, item_c_risks_to_privacy_and_confidentiality/0, item_d_measures_to_reduce_risks/0, record_complete/0, record_item_controller_data/0, record_item_data_protection_officer_data/0, record_item_categories_of_personal_data/0, record_item_persons_authorised_to_access/0, record_item_processing_times_limits_and_scope/0, record_item_erasure_modification_and_processing_mechanism/0, record_item_purpose_of_processing/0, record_item_cross_border_movement_and_processing_data/0, record_item_information_security_and_processing_measures/0, record_item_processor_data/0, security_measures_met/0, security_standard_not_met/0, measure_a_encryption_and_pseudonymisation/0, measure_b_continuous_confidentiality_safety_accuracy_and_flexibility/0, measure_c_timely_retrieval_and_access_after_failure/0, measure_d_testing_and_evaluation_of_effectiveness/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_controller_processor_duties_kernel, [uae_pdpl_controller_processor_duties_input_problems/2]).
:- use_module(m__ae_uae_pdpl_controller_processor_duties_uae_pdpl_controller_processor_duties, [uae_pdpl_controller_processor_duties_status/2]).

uae_pdpl_controller_processor_duties_profile_keys([processing_would_cause_high_level_risk_through_new_technologies_or_volume_of_data, processing_involves_systematic_and_comprehensive_assessment_of_sensitive_personal_data, processing_on_large_volume_of_sensitive_personal_data, processing_uses_modern_technologies_posing_high_risk_to_privacy_and_confidentiality, processing_includes_systematic_automated_assessment_of_personal_aspects_with_legal_or_serious_effects, assessment_explains_processing_operations_and_purpose, assessment_evaluates_necessity_and_suitability_for_purpose, assessment_evaluates_risks_to_privacy_and_confidentiality, assessment_gives_measures_to_reduce_risks, record_gives_controller_data, record_gives_processor_data, data_protection_officer_appointed, record_gives_data_protection_officer_data, record_describes_categories_of_personal_data, record_gives_persons_authorised_to_access, record_gives_processing_times_limits_and_scope, record_gives_erasure_modification_and_processing_mechanism, record_gives_purpose_of_processing, record_gives_cross_border_movement_and_processing_data, record_gives_information_security_and_processing_measures, security_measures_ensure_highest_standard_suitable_for_risks, security_measures_include_encryption_and_pseudonymisation, security_measures_ensure_continuous_confidentiality_safety_accuracy_and_flexibility, security_measures_ensure_timely_retrieval_and_access_after_failure, security_measures_ensure_testing_and_evaluation_of_effectiveness]).

uae_pdpl_controller_processor_duties_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    profile_with_value(Profile, OverriddenKey, NewValue, Hypothesis),
    uae_pdpl_controller_processor_duties_status(Hypothesis, NewStatus).

profile_with_value(Profile, Key, Value, Hypothesis) :-
    profile_without_key(Profile, Key, Kept),
    append(Kept, [attribute(Key, Value)], Hypothesis).

profile_without_key([], _, []).
profile_without_key([attribute(ElementKey, _)|Elements], Key, Kept) :-
    ElementKey == Key,
    profile_without_key(Elements, Key, Kept).
profile_without_key([attribute(ElementKey, ElementValue)|Elements], Key, [attribute(ElementKey, ElementValue)|Kept]) :-
    ElementKey \== Key,
    profile_without_key(Elements, Key, Kept).

referral_context_constructor(inputs_relied_on(_KeyValuePairs), produced).
referral_context_constructor(provenance(_ProvenanceSource, _ProvenanceDetail), allowed_never_produced).

officer_required.

officer_not_required.

assessment_required.

assessment_not_required.

assessment_content_complete.

item_a_explanation_of_processing_operations_and_purpose.

item_b_necessity_and_suitability_of_processing.

item_c_risks_to_privacy_and_confidentiality.

item_d_measures_to_reduce_risks.

record_complete.

record_item_controller_data.

record_item_data_protection_officer_data.

record_item_categories_of_personal_data.

record_item_persons_authorised_to_access.

record_item_processing_times_limits_and_scope.

record_item_erasure_modification_and_processing_mechanism.

record_item_purpose_of_processing.

record_item_cross_border_movement_and_processing_data.

record_item_information_security_and_processing_measures.

record_item_processor_data.

security_measures_met.

security_standard_not_met.

measure_a_encryption_and_pseudonymisation.

measure_b_continuous_confidentiality_safety_accuracy_and_flexibility.

measure_c_timely_retrieval_and_access_after_failure.

measure_d_testing_and_evaluation_of_effectiveness.

test(the_schema_has_twenty_five_keys) :-
    uae_pdpl_controller_processor_duties_profile_keys(Keys),
    length(Keys, 25).
test(an_override_replaces_the_given_value) :-
    profile_with_value([attribute(record_gives_controller_data, false), attribute(record_gives_processor_data, true)], record_gives_controller_data, true, Hypothesis),
    Hypothesis == [attribute(record_gives_processor_data, true), attribute(record_gives_controller_data, true)].
test(an_override_drops_every_duplicate) :-
    profile_with_value([attribute(record_gives_controller_data, false), attribute(record_gives_controller_data, true)], record_gives_controller_data, true, Hypothesis),
    Hypothesis == [attribute(record_gives_controller_data, true)].
test(what_if_supplying_the_missing_measure_flips_to_compliant) :-
    findall(Status, uae_pdpl_controller_processor_duties_what_if([attribute(security_measures_ensure_highest_standard_suitable_for_risks, true), attribute(security_measures_include_encryption_and_pseudonymisation, true), attribute(security_measures_ensure_continuous_confidentiality_safety_accuracy_and_flexibility, true), attribute(security_measures_ensure_timely_retrieval_and_access_after_failure, true), attribute(security_measures_ensure_testing_and_evaluation_of_effectiveness, false)], security_measures_ensure_testing_and_evaluation_of_effectiveness, true, Status), Statuses),
    Statuses == [duties_compliant].
test(the_result_atoms_are_defined) :-
    officer_required,
    record_complete,
    security_measures_met.
test(the_result_terms_build_and_destructure) :-
    Missing = assessment_missing_item(item_a_explanation_of_processing_operations_and_purpose),
    functor(Missing, assessment_missing_item, 1),
    Referral = needs_legal_review(open_textured(security_measures_ensure_highest_standard_suitable_for_risks, cite(uae_pdpl_art_20_1)), [inputs_relied_on([])]),
    Referral = needs_legal_review(open_textured(ReferredKey, _), _),
    ReferredKey == security_measures_ensure_highest_standard_suitable_for_risks.
test(provenance_is_an_allowed_context_item_never_produced) :-
    referral_context_constructor(provenance(_, _), allowed_never_produced),
    referral_context_constructor(inputs_relied_on(_), produced).

test(what_if_supplying_the_missing_measure_is_not_non_compliant, fail) :-
    uae_pdpl_controller_processor_duties_what_if([attribute(security_measures_ensure_highest_standard_suitable_for_risks, true), attribute(security_measures_include_encryption_and_pseudonymisation, true), attribute(security_measures_ensure_continuous_confidentiality_safety_accuracy_and_flexibility, true), attribute(security_measures_ensure_timely_retrieval_and_access_after_failure, true), attribute(security_measures_ensure_testing_and_evaluation_of_effectiveness, false)], security_measures_ensure_testing_and_evaluation_of_effectiveness, true, duties_non_compliant).
test(provenance_is_not_a_produced_context_item, fail) :-
    referral_context_constructor(provenance(_, _), produced).
