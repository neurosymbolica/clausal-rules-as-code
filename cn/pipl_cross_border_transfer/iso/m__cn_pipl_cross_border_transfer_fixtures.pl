% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_cross_border_transfer_fixtures, [pipl_cross_border_transfer_subject/1, pipl_cross_border_transfer_profile_for/2, pipl_cross_border_transfer_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(clausal_hof, [exclude/3]).
:- use_module(m__cn_pipl_cross_border_transfer_pipl_cross_border_transfer, [decide_pipl_cross_border_transfer/2]).

pipl_cross_border_transfer_subject(domestic_handler_standard_contract).
pipl_cross_border_transfer_subject(domestic_handler_without_route).
pipl_cross_border_transfer_subject(domestic_handler_treaty_route).
pipl_cross_border_transfer_subject(infrastructure_operator_without_assessment).
pipl_cross_border_transfer_subject(infrastructure_operator_dispensed).
pipl_cross_border_transfer_subject(handler_above_prescribed_quantity_assessed).
pipl_cross_border_transfer_subject(offshore_handler_targeting_china).
pipl_cross_border_transfer_subject(offshore_handler_not_targeting_china).
pipl_cross_border_transfer_subject(offshore_handler_analysing_china).
pipl_cross_border_transfer_subject(offshore_handler_unsure_analysis).
pipl_cross_border_transfer_subject(foreign_court_request_unapproved).
pipl_cross_border_transfer_subject(foreign_court_request_approved).
pipl_cross_border_transfer_subject(listed_recipient_case).
pipl_cross_border_transfer_subject(consent_not_clearly_separate).
pipl_cross_border_transfer_subject(consent_refused).
pipl_cross_border_transfer_subject(recipient_measures_unsure).
pipl_cross_border_transfer_subject(recipient_measures_not_taken).
pipl_cross_border_transfer_subject(handler_status_unsure).
pipl_cross_border_transfer_subject(not_a_handler).
pipl_cross_border_transfer_subject(pinned_text_superseded).
pipl_cross_border_transfer_subject(empty_profile).
pipl_cross_border_transfer_subject(malformed_profile).

base_attributes(domestic, [attribute(pinned_text_in_force_at_provision, true), attribute(decides_purposes_and_means, true), attribute(processing_in_china, true), attribute(collected_or_generated_in_china, true), attribute(critical_information_infrastructure_operator, false), attribute(reaches_prescribed_quantity, false), attribute(security_assessment_passed, false), attribute(protection_certification_obtained, false), attribute(standard_contract_concluded, true), attribute(other_prescribed_condition_met, false), attribute(treaty_conditions_followed, false), attribute(individuals_informed_of_transfer_matters, true), attribute(separate_consent_obtained, true), attribute(necessary_measures_taken, true), attribute(recipient_is_foreign_judicial_or_enforcement_body, false), attribute(recipient_on_restriction_list, false)]).
base_attributes(offshore, [attribute(pinned_text_in_force_at_provision, true), attribute(decides_purposes_and_means, true), attribute(processing_in_china, false), attribute(personal_information_of_individuals_in_china, true), attribute(offers_products_or_services_to_individuals_in_china, true), attribute(analyses_or_evaluates_individuals_in_china, false), attribute(other_case_prescribed_by_law, false), attribute(collected_or_generated_in_china, false), attribute(security_assessment_passed, false), attribute(protection_certification_obtained, false), attribute(standard_contract_concluded, true), attribute(other_prescribed_condition_met, false), attribute(treaty_conditions_followed, false), attribute(individuals_informed_of_transfer_matters, true), attribute(separate_consent_obtained, true), attribute(necessary_measures_taken, true), attribute(recipient_is_foreign_judicial_or_enforcement_body, false), attribute(recipient_on_restriction_list, false)]).

subject_variant(domestic_handler_standard_contract, domestic, []).
subject_variant(domestic_handler_without_route, domestic, [attribute(standard_contract_concluded, false)]).
subject_variant(domestic_handler_treaty_route, domestic, [attribute(standard_contract_concluded, false), attribute(treaty_conditions_followed, true)]).
subject_variant(infrastructure_operator_without_assessment, domestic, [attribute(critical_information_infrastructure_operator, true), attribute(security_assessment_dispensed_with, false)]).
subject_variant(infrastructure_operator_dispensed, domestic, [attribute(critical_information_infrastructure_operator, true), attribute(security_assessment_dispensed_with, true)]).
subject_variant(handler_above_prescribed_quantity_assessed, domestic, [attribute(reaches_prescribed_quantity, true), attribute(security_assessment_passed, true)]).
subject_variant(offshore_handler_targeting_china, offshore, []).
subject_variant(offshore_handler_not_targeting_china, offshore, [attribute(offers_products_or_services_to_individuals_in_china, false)]).
subject_variant(offshore_handler_analysing_china, offshore, [attribute(offers_products_or_services_to_individuals_in_china, false), attribute(analyses_or_evaluates_individuals_in_china, true)]).
subject_variant(offshore_handler_unsure_analysis, offshore, [attribute(offers_products_or_services_to_individuals_in_china, false), attribute(analyses_or_evaluates_individuals_in_china, unsure)]).
subject_variant(foreign_court_request_unapproved, domestic, [attribute(recipient_is_foreign_judicial_or_enforcement_body, true), attribute(stored_in_china, true), attribute(competent_authority_approved, false)]).
subject_variant(foreign_court_request_approved, domestic, [attribute(recipient_is_foreign_judicial_or_enforcement_body, true), attribute(stored_in_china, true), attribute(competent_authority_approved, true)]).
subject_variant(listed_recipient_case, domestic, [attribute(recipient_on_restriction_list, true)]).
subject_variant(consent_not_clearly_separate, domestic, [attribute(separate_consent_obtained, unsure)]).
subject_variant(consent_refused, domestic, [attribute(separate_consent_obtained, false)]).
subject_variant(recipient_measures_unsure, domestic, [attribute(necessary_measures_taken, unsure)]).
subject_variant(recipient_measures_not_taken, domestic, [attribute(necessary_measures_taken, false)]).
subject_variant(handler_status_unsure, domestic, [attribute(decides_purposes_and_means, unsure)]).
subject_variant(not_a_handler, domestic, [attribute(decides_purposes_and_means, false)]).
subject_variant(pinned_text_superseded, domestic, [attribute(pinned_text_in_force_at_provision, false)]).

pipl_cross_border_transfer_profile_for(empty_profile, []).
pipl_cross_border_transfer_profile_for(malformed_profile, [attribute(processing_in_china, maybe), attribute(security_assessment_passed, true), attribute(security_assessment_passed, false), attribute(recipient_country, usa)]).
pipl_cross_border_transfer_profile_for(Subject, Profile) :-
    subject_variant(Subject, Base, Changes),
    base_attributes(Base, Attributes),
    with_changes(Changes, Attributes, Profile).

with_changes([], Profile, Profile).
with_changes([attribute(Key, Value)|Changes], Attributes, Profile) :-
    exclude(attribute_has_key(Key), Attributes, Kept),
    append(Kept, [attribute(Key, Value)], Changed),
    with_changes(Changes, Changed, Profile).

attribute_has_key(Key, attribute(ElementKey, _)) :-
    ElementKey == Key.

pipl_cross_border_transfer_assess(Subject, Result) :-
    pipl_cross_border_transfer_profile_for(Subject, Profile),
    decide_pipl_cross_border_transfer(Profile, Result).

test(every_subject_has_exactly_one_profile) :-
    findall(Subject, pipl_cross_border_transfer_subject(Subject), Subjects),
    findall(Subject, pipl_cross_border_transfer_profile_for(Subject, _), ProfiledSubjects),
    clausal_msort(Subjects, Sorted),
    clausal_msort(ProfiledSubjects, SortedProfiled),
    Sorted == SortedProfiled.
test(a_change_replaces_the_base_value) :-
    pipl_cross_border_transfer_profile_for(consent_refused, Profile),
    member(attribute(separate_consent_obtained, false), Profile).

test(a_change_leaves_no_old_value, fail) :-
    pipl_cross_border_transfer_profile_for(consent_refused, Profile),
    member(attribute(separate_consent_obtained, true), Profile).
