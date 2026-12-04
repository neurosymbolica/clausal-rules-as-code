% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_cross_border_transfer_queries, [uae_pdpl_cross_border_transfer_profile_keys/1, uae_pdpl_cross_border_transfer_what_if/4, transfer_date/0, free_zone_company_or_establishment_with_own_data_protection_legislation/0, destination_has_personal_data_protection_legislation/0, destination_has_authority_imposing_appropriate_measures/0, bureau_approved_destination_legislation_case/0, state_party_to_data_protection_agreement_with_destination/0, bureau_approved_agreement_case/0, destination_has_no_data_protection_laws/0, contract_obligates_recipient_to_adopt_decree_law_measures/0, contract_provides_for_authority_imposed_appropriate_measures/0, data_subject_gave_explicit_consent_to_transfer/0, transfer_does_not_contradict_public_or_security_interest/0, transfer_necessary_for_obligations_and_rights_before_judicial_entities/0, transfer_necessary_for_contract_with_or_for_data_subject/0, transfer_necessary_for_international_judicial_cooperation/0, transfer_necessary_to_protect_public_interest/0, unsure/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [(=)/3]).
:- use_module(library(reif), [if_/3]).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_kernel, [uae_pdpl_cross_border_transfer_input_problems/2]).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_uae_pdpl_cross_border_transfer, [decide_uae_pdpl_cross_border_transfer/2]).

uae_pdpl_cross_border_transfer_profile_keys([transfer_date, free_zone_company_or_establishment_with_own_data_protection_legislation, destination_has_personal_data_protection_legislation, destination_has_authority_imposing_appropriate_measures, bureau_approved_destination_legislation_case, state_party_to_data_protection_agreement_with_destination, bureau_approved_agreement_case, destination_has_no_data_protection_laws, contract_obligates_recipient_to_adopt_decree_law_measures, contract_provides_for_authority_imposed_appropriate_measures, data_subject_gave_explicit_consent_to_transfer, transfer_does_not_contradict_public_or_security_interest, transfer_necessary_for_obligations_and_rights_before_judicial_entities, transfer_necessary_for_contract_with_or_for_data_subject, transfer_necessary_for_international_judicial_cooperation, transfer_necessary_to_protect_public_interest]).

uae_pdpl_cross_border_transfer_what_if(Profile, OverriddenKey, NewValue, NewVerdict) :-
    override_attribute(Profile, OverriddenKey, NewValue, NewProfile),
    decide_uae_pdpl_cross_border_transfer(NewProfile, NewVerdict).

override_attribute(Profile, Key, Value, [attribute(Key, Value)|Kept]) :-
    drop_key(Profile, Key, Kept).

drop_key([], _, []).
drop_key([attribute(ElementKey, ElementValue)|Rest], Key, Kept) :-
    if_(ElementKey = Key, Kept = LaterKept, Kept = [attribute(ElementKey, ElementValue)|LaterKept]),
    drop_key(Rest, Key, LaterKept).

transfer_date.

free_zone_company_or_establishment_with_own_data_protection_legislation.

destination_has_personal_data_protection_legislation.

destination_has_authority_imposing_appropriate_measures.

bureau_approved_destination_legislation_case.

state_party_to_data_protection_agreement_with_destination.

bureau_approved_agreement_case.

destination_has_no_data_protection_laws.

contract_obligates_recipient_to_adopt_decree_law_measures.

contract_provides_for_authority_imposed_appropriate_measures.

data_subject_gave_explicit_consent_to_transfer.

transfer_does_not_contradict_public_or_security_interest.

transfer_necessary_for_obligations_and_rights_before_judicial_entities.

transfer_necessary_for_contract_with_or_for_data_subject.

transfer_necessary_for_international_judicial_cooperation.

transfer_necessary_to_protect_public_interest.

unsure.
