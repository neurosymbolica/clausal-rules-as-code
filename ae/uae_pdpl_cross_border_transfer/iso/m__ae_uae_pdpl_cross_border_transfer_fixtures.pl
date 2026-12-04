% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_cross_border_transfer_fixtures, [uae_pdpl_cross_border_transfer_subject/1, uae_pdpl_cross_border_transfer_profile_for/2, uae_pdpl_cross_border_transfer_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [(=)/3]).
:- use_module(library(reif), [if_/3]).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_uae_pdpl_cross_border_transfer, [decide_uae_pdpl_cross_border_transfer/2]).

baseline_profile([attribute(transfer_date, date(2024, 5, 1)), attribute(free_zone_company_or_establishment_with_own_data_protection_legislation, false), attribute(destination_has_personal_data_protection_legislation, false), attribute(destination_has_authority_imposing_appropriate_measures, false), attribute(bureau_approved_destination_legislation_case, false), attribute(state_party_to_data_protection_agreement_with_destination, false), attribute(bureau_approved_agreement_case, false), attribute(destination_has_no_data_protection_laws, false), attribute(contract_obligates_recipient_to_adopt_decree_law_measures, false), attribute(contract_provides_for_authority_imposed_appropriate_measures, false), attribute(data_subject_gave_explicit_consent_to_transfer, false), attribute(transfer_does_not_contradict_public_or_security_interest, false), attribute(transfer_necessary_for_obligations_and_rights_before_judicial_entities, false), attribute(transfer_necessary_for_contract_with_or_for_data_subject, false), attribute(transfer_necessary_for_international_judicial_cooperation, false), attribute(transfer_necessary_to_protect_public_interest, false)]).

subject_changes(in_force_on_commencement_day, [set(transfer_date, date(2022, 1, 2))]).
subject_changes(day_before_commencement, [set(transfer_date, date(2022, 1, 1))]).
subject_changes(transfer_date_not_stated, [drop(transfer_date)]).
subject_changes(free_zone_party_with_own_legislation, [set(free_zone_company_or_establishment_with_own_data_protection_legislation, true)]).
subject_changes(free_zone_status_not_stated, [drop(free_zone_company_or_establishment_with_own_data_protection_legislation)]).
subject_changes(free_zone_status_unsure, [set(free_zone_company_or_establishment_with_own_data_protection_legislation, unsure)]).
subject_changes(every_route_closed, []).
subject_changes(destination_legislation_route_open, [set(destination_has_personal_data_protection_legislation, true), set(destination_has_authority_imposing_appropriate_measures, true), set(bureau_approved_destination_legislation_case, true)]).
subject_changes(destination_legislation_route_without_bureau_approval, [set(destination_has_personal_data_protection_legislation, true), set(destination_has_authority_imposing_appropriate_measures, true)]).
subject_changes(destination_legislation_route_bureau_approval_not_stated, [set(destination_has_personal_data_protection_legislation, true), set(destination_has_authority_imposing_appropriate_measures, true), drop(bureau_approved_destination_legislation_case)]).
subject_changes(closed_route_bureau_approval_not_stated, [drop(bureau_approved_destination_legislation_case)]).
subject_changes(agreement_route_open, [set(state_party_to_data_protection_agreement_with_destination, true), set(bureau_approved_agreement_case, true)]).
subject_changes(agreement_route_without_bureau_approval, [set(state_party_to_data_protection_agreement_with_destination, true)]).
subject_changes(contract_route_open, [set(destination_has_no_data_protection_laws, true), set(contract_obligates_recipient_to_adopt_decree_law_measures, true), set(contract_provides_for_authority_imposed_appropriate_measures, true)]).
subject_changes(contract_route_destination_with_some_data_protection_law, [set(contract_obligates_recipient_to_adopt_decree_law_measures, true), set(contract_provides_for_authority_imposed_appropriate_measures, true)]).
subject_changes(explicit_consent_route_open, [set(data_subject_gave_explicit_consent_to_transfer, true), set(transfer_does_not_contradict_public_or_security_interest, true)]).
subject_changes(explicit_consent_route_contradicting_public_interest, [set(data_subject_gave_explicit_consent_to_transfer, true)]).
subject_changes(judicial_route_open, [set(transfer_necessary_for_obligations_and_rights_before_judicial_entities, true)]).
subject_changes(judicial_route_necessity_unsure, [set(transfer_necessary_for_obligations_and_rights_before_judicial_entities, unsure)]).
subject_changes(data_subject_contract_route_open, [set(transfer_necessary_for_contract_with_or_for_data_subject, true)]).
subject_changes(data_subject_contract_route_necessity_unsure, [set(transfer_necessary_for_contract_with_or_for_data_subject, unsure)]).
subject_changes(judicial_cooperation_route_open, [set(transfer_necessary_for_international_judicial_cooperation, true)]).
subject_changes(judicial_cooperation_route_necessity_unsure, [set(transfer_necessary_for_international_judicial_cooperation, unsure)]).
subject_changes(public_interest_route_open, [set(transfer_necessary_to_protect_public_interest, true)]).
subject_changes(public_interest_route_necessity_unsure, [set(transfer_necessary_to_protect_public_interest, unsure)]).
subject_changes(destination_legislation_and_public_interest_routes_open, [set(destination_has_personal_data_protection_legislation, true), set(destination_has_authority_imposing_appropriate_measures, true), set(bureau_approved_destination_legislation_case, true), set(transfer_necessary_to_protect_public_interest, true)]).
subject_changes(bureau_approval_given_as_unsure, [set(bureau_approved_destination_legislation_case, unsure)]).

uae_pdpl_cross_border_transfer_subject(Subject) :-
    subject_changes(Subject, _Changes).

uae_pdpl_cross_border_transfer_profile_for(Subject, Profile) :-
    subject_changes(Subject, Changes),
    baseline_profile(Baseline),
    foldl(apply_change, Changes, Baseline, Profile).

apply_change(set(Key, Value), Attributes, Updated) :-
    maplist(set_attribute(Key, Value), Attributes, Updated).
apply_change(drop(Key), Attributes, Remaining) :-
    select(attribute(Key, _), Attributes, Remaining).

set_attribute(Key, Value, attribute(AttributeKey, OldValue), attribute(AttributeKey, NewValue)) :-
    if_(AttributeKey = Key, NewValue = Value, NewValue = OldValue).

uae_pdpl_cross_border_transfer_assess(Subject, Result) :-
    uae_pdpl_cross_border_transfer_profile_for(Subject, Profile),
    decide_uae_pdpl_cross_border_transfer(Profile, Result).
