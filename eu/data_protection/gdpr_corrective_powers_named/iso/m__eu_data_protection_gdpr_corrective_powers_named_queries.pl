% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_corrective_powers_named_queries, [gdpr_corrective_powers_named_profile_keys/1, gdpr_corrective_powers_named_what_if/4, not_named/0, authority_discretion/0, warning/0, reprimand/0, order_to_comply_with_data_subject_requests/0, order_to_bring_processing_into_compliance/0, order_to_communicate_personal_data_breach/0, limitation_or_ban_on_processing/0, order_of_rectification_erasure_or_restriction/0, withdrawal_or_refusal_of_certification/0, administrative_fine/0, suspension_of_data_flows/0, controller/0, processor/0, certification_body/0, powers_named/2, named/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_kernel, [gdpr_corrective_powers_named_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_gdpr_corrective_powers_named, [gdpr_corrective_powers_named_status/2]).

gdpr_corrective_powers_named_profile_keys([intended_processing_likely_to_infringe, processing_has_infringed, data_subject_request_to_exercise_rights_made, processing_not_in_compliance, personal_data_breach_occurred, rectification_erasure_or_restriction_ground_met, certification_issued_or_applied_for, certification_requirements_not_met, data_flows_to_third_country_or_international_organisation]).

gdpr_corrective_powers_named_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    attribute_override(Profile, OverriddenKey, NewValue, Hypothesis),
    gdpr_corrective_powers_named_status(Hypothesis, NewStatus).

attribute_override(Profile, Key, Value, [attribute(Key, Value)]) :-
    Profile == [].
attribute_override(Profile, Key, Value, [attribute(Key, Value)|Elements]) :-
    nonvar(Profile),
    Profile = [Element|Elements],
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey == Key.
attribute_override(Profile, Key, Value, [Element|Updated]) :-
    nonvar(Profile),
    Profile = [Element|Elements],
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey \== Key,
    attribute_override(Elements, Key, Value, Updated).

not_named.

authority_discretion.

warning.

reprimand.

order_to_comply_with_data_subject_requests.

order_to_bring_processing_into_compliance.

order_to_communicate_personal_data_breach.

limitation_or_ban_on_processing.

order_of_rectification_erasure_or_restriction.

withdrawal_or_refusal_of_certification.

administrative_fine.

suspension_of_data_flows.

controller.

processor.

certification_body.

powers_named(_Powers, authority_discretion).

named(_Addressees, authority_discretion).

test(the_schema_has_the_nine_contract_keys) :-
    gdpr_corrective_powers_named_profile_keys(Keys),
    length(Keys, 9).
test(an_override_replaces_the_value_of_a_present_key) :-
    attribute_override([attribute(processing_has_infringed, false), attribute(personal_data_breach_occurred, false)], processing_has_infringed, true, Updated),
    Updated == [attribute(processing_has_infringed, true), attribute(personal_data_breach_occurred, false)].
test(an_override_adds_an_absent_key) :-
    attribute_override([attribute(personal_data_breach_occurred, false)], processing_has_infringed, true, Updated),
    Updated == [attribute(personal_data_breach_occurred, false), attribute(processing_has_infringed, true)].
test(a_what_if_infringement_names_reprimand_limitation_and_fine) :-
    findall(Status, gdpr_corrective_powers_named_what_if([attribute(intended_processing_likely_to_infringe, false), attribute(processing_has_infringed, false), attribute(data_subject_request_to_exercise_rights_made, false), attribute(processing_not_in_compliance, false), attribute(personal_data_breach_occurred, false), attribute(rectification_erasure_or_restriction_ground_met, false), attribute(certification_issued_or_applied_for, false), attribute(certification_requirements_not_met, false), attribute(data_flows_to_third_country_or_international_organisation, false)], processing_has_infringed, true, Status), Statuses),
    Statuses == [powers_named([power(reprimand, [controller, processor]), power(limitation_or_ban_on_processing, []), power(administrative_fine, [])], authority_discretion)].
test(the_input_check_is_reexported) :-
    gdpr_corrective_powers_named_input_problems([attribute(stranger, true)], Problems),
    Problems == [unknown_key(stranger)].
test(the_vocabulary_atoms_are_defined) :-
    not_named,
    authority_discretion,
    warning,
    suspension_of_data_flows,
    certification_body.
test(the_constructors_carry_authority_discretion) :-
    powers_named([], authority_discretion),
    named([controller], authority_discretion).

test(an_unbound_profile_has_no_what_if, fail) :-
    gdpr_corrective_powers_named_what_if(_, processing_has_infringed, true, _).
