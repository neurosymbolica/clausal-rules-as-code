% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_accountability_security_queries, [gdpr_accountability_security_profile_keys/1, gdpr_accountability_security_what_if/4, met/0, not_met/0, not_joint_controllers/0, arrangement_not_required/0, arrangement_in_place/0, arrangement_missing/0, content_requirements_met/0, content_requirements_not_met/0, accountability_demonstrated/0, controller_measures_implemented_and_reviewed/0, data_protection_policies_implemented/0, by_design_measures_implemented/0, by_default_only_necessary_data_processed/0, security_level_appropriate_to_risk/0, authorised_persons_process_only_on_instructions/0, controllers_jointly_determine_purposes_and_means/0, responsibilities_set_by_union_or_member_state_law/0, arrangement_between_controllers_exists/0, arrangement_reflects_roles_and_relationships/0, essence_of_arrangement_made_available/0, by_default_amount_collected_limited_to_necessary/0, by_default_extent_of_processing_limited_to_necessary/0, by_default_storage_period_limited_to_necessary/0, by_default_accessibility_limited_to_necessary/0, by_default_not_accessible_to_indefinite_number_without_intervention/0, accountability/0, controller_measures/0, data_protection_policies/0, data_protection_by_design/0, data_protection_by_default/0, security_of_processing/0, processing_on_instructions/0, accountability_principles/0, security_measures/0, unsure/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_accountability_security_kernel, [gdpr_accountability_security_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_accountability_security_gdpr_accountability_security, [gdpr_accountability_security_status/2]).

gdpr_accountability_security_profile_keys([accountability_demonstrated, controller_measures_implemented_and_reviewed, data_protection_policies_implemented, by_design_measures_implemented, by_default_only_necessary_data_processed, security_level_appropriate_to_risk, authorised_persons_process_only_on_instructions, controllers_jointly_determine_purposes_and_means, responsibilities_set_by_union_or_member_state_law, arrangement_between_controllers_exists, arrangement_reflects_roles_and_relationships, essence_of_arrangement_made_available, by_default_amount_collected_limited_to_necessary, by_default_extent_of_processing_limited_to_necessary, by_default_storage_period_limited_to_necessary, by_default_accessibility_limited_to_necessary, by_default_not_accessible_to_indefinite_number_without_intervention]).

gdpr_accountability_security_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    attribute_list_shape_t(Profile, IsAttributeList),
    override_profile(IsAttributeList, Profile, OverriddenKey, NewValue, Hypothesis),
    gdpr_accountability_security_status(Hypothesis, NewStatus).

override_profile(false, Profile, _, _, Profile).
override_profile(true, Profile, OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)|KeptAttributes]) :-
    drop_attribute(Profile, OverriddenKey, KeptAttributes).

attribute_list_shape_t(Term, false) :-
    var(Term).
attribute_list_shape_t(Term, true) :-
    Term == [].
attribute_list_shape_t(Term, T) :-
    nonvar(Term),
    Term = [Element|Elements],
    attribute_item_t(Element, ElementIsAttribute),
    attribute_list_shape_t(Elements, ElementsAreAttributes),
    shape_and(ElementIsAttribute, ElementsAreAttributes, T).
attribute_list_shape_t(Term, false) :-
    nonvar(Term),
    Term \== [],
    Term \= [_|_].

attribute_item_t(Element, false) :-
    var(Element).
attribute_item_t(Element, true) :-
    nonvar(Element),
    Element = attribute(_, _).
attribute_item_t(Element, false) :-
    nonvar(Element),
    Element \= attribute(_, _).

shape_and(true, T, T).
shape_and(false, _, false).

drop_attribute([], _, []).
drop_attribute([attribute(ElementKey, _)|Attributes], OverriddenKey, KeptAttributes) :-
    ElementKey == OverriddenKey,
    drop_attribute(Attributes, OverriddenKey, KeptAttributes).
drop_attribute([attribute(ElementKey, ElementValue)|Attributes], OverriddenKey, [attribute(ElementKey, ElementValue)|KeptAttributes]) :-
    ElementKey \== OverriddenKey,
    drop_attribute(Attributes, OverriddenKey, KeptAttributes).

met.

not_met.

not_joint_controllers.

arrangement_not_required.

arrangement_in_place.

arrangement_missing.

content_requirements_met.

content_requirements_not_met.

accountability_demonstrated.

controller_measures_implemented_and_reviewed.

data_protection_policies_implemented.

by_design_measures_implemented.

by_default_only_necessary_data_processed.

security_level_appropriate_to_risk.

authorised_persons_process_only_on_instructions.

controllers_jointly_determine_purposes_and_means.

responsibilities_set_by_union_or_member_state_law.

arrangement_between_controllers_exists.

arrangement_reflects_roles_and_relationships.

essence_of_arrangement_made_available.

by_default_amount_collected_limited_to_necessary.

by_default_extent_of_processing_limited_to_necessary.

by_default_storage_period_limited_to_necessary.

by_default_accessibility_limited_to_necessary.

by_default_not_accessible_to_indefinite_number_without_intervention.

accountability.

controller_measures.

data_protection_policies.

data_protection_by_design.

data_protection_by_default.

security_of_processing.

processing_on_instructions.

accountability_principles.

security_measures.

unsure.
