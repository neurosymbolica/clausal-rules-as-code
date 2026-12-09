% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_cross_border_transfer_queries, [pipl_cross_border_transfer_profile_keys/1, pipl_cross_border_transfer_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_hof, [exclude/3]).
:- use_module(m__cn_pipl_cross_border_transfer_kernel, [pipl_cross_border_transfer_input_problems/2]).
:- use_module(m__cn_pipl_cross_border_transfer_pipl_cross_border_transfer, [pipl_cross_border_transfer_status/2]).

pipl_cross_border_transfer_profile_keys([pinned_text_in_force_at_provision, decides_purposes_and_means, processing_in_china, personal_information_of_individuals_in_china, offers_products_or_services_to_individuals_in_china, analyses_or_evaluates_individuals_in_china, other_case_prescribed_by_law, collected_or_generated_in_china, critical_information_infrastructure_operator, reaches_prescribed_quantity, security_assessment_passed, security_assessment_dispensed_with, protection_certification_obtained, standard_contract_concluded, other_prescribed_condition_met, treaty_conditions_followed, individuals_informed_of_transfer_matters, separate_consent_obtained, necessary_measures_taken, recipient_is_foreign_judicial_or_enforcement_body, stored_in_china, competent_authority_approved, recipient_on_restriction_list]).

pipl_cross_border_transfer_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    pipl_cross_border_transfer_input_problems(Profile, Problems),
    hypothesis_status(Problems, Profile, OverriddenKey, NewValue, NewStatus).

hypothesis_status([_|_], Profile, _, _, NewStatus) :-
    pipl_cross_border_transfer_status(Profile, NewStatus).
hypothesis_status([], Profile, OverriddenKey, NewValue, NewStatus) :-
    replace_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    pipl_cross_border_transfer_status(Hypothesis, NewStatus).

replace_attribute(Profile, Key, Value, Hypothesis) :-
    exclude(attribute_has_key(Key), Profile, Kept),
    append(Kept, [attribute(Key, Value)], Hypothesis).

attribute_has_key(Key, attribute(ElementKey, _)) :-
    ElementKey == Key.

test(the_key_schema_has_twenty_three_keys) :-
    pipl_cross_border_transfer_profile_keys(Keys),
    length(Keys, 23).
test(the_key_schema_has_no_repeated_key) :-
    pipl_cross_border_transfer_profile_keys(Keys),
    sort(Keys, UniqueKeys),
    length(UniqueKeys, 23).
test(an_override_replaces_the_existing_attribute) :-
    replace_attribute([attribute(stored_in_china, true), attribute(recipient_on_restriction_list, false)], recipient_on_restriction_list, true, Hypothesis),
    Hypothesis == [attribute(stored_in_china, true), attribute(recipient_on_restriction_list, true)].
test(an_override_adds_an_absent_attribute) :-
    replace_attribute([attribute(stored_in_china, true)], recipient_on_restriction_list, false, Hypothesis),
    Hypothesis == [attribute(stored_in_china, true), attribute(recipient_on_restriction_list, false)].
test(setting_the_pinned_text_false_gives_not_applicable) :-
    findall(Status, pipl_cross_border_transfer_what_if([], pinned_text_in_force_at_provision, false, Status), Statuses),
    Statuses == [pinned_text_not_applicable].
test(a_malformed_profile_stays_input_invalid) :-
    findall(Status, pipl_cross_border_transfer_what_if(not_a_profile, stored_in_china, true, Status), Statuses),
    Statuses == [input_invalid].

test(setting_the_pinned_text_false_is_not_undetermined, fail) :-
    pipl_cross_border_transfer_what_if([], pinned_text_in_force_at_provision, false, undetermined).
