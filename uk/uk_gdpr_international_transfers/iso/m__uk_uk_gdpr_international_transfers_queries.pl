% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_international_transfers_queries, [uk_gdpr_international_transfers_profile_keys/1, uk_gdpr_international_transfers_what_if/4, transfer_approved_by_regulations_in_force/0, safeguard_mechanism/0, commission_clauses_document_status/0, controller_or_processor_considers_test_met/0, public_body_parties_consider_test_met/0, derogation_for_specific_situation_relied_on/0, transfer_breaches_article_49a_restriction/0, transfer_complies_with_other_provisions/0, secretary_of_state_considers_test_met/0, public_body_instrument/0, binding_corporate_rules/0, secretary_of_state_standard_clauses/0, commission_standard_clauses/0, code_of_conduct_with_commitments/0, certification_with_commitments/0, authorised_contractual_clauses/0, authorised_administrative_arrangement/0, article_47a_4_regulations/0, no_safeguards/0, in_force_at_transfer/0, not_in_force_at_transfer/0, treated_as_not_issued/0, unsure/0, subject_to_appropriate_safeguards/0, not_subject_to_appropriate_safeguards/0, condition_met_by_approval_regulations/0, condition_met_by_appropriate_safeguards/0, condition_met_by_derogation/0, condition_not_met/0, transfer_permitted/0, transfer_not_permitted/0, approval_regulations_may_be_made/0, approval_regulations_may_not_be_made/0, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, provenance/2, input_problems/1, unknown_key/1, wrong_type/1, duplicate_key/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__uk_uk_gdpr_international_transfers_kernel, [uk_gdpr_international_transfers_input_problems/2]).
:- use_module(m__uk_uk_gdpr_international_transfers_citations, [citation/2]).
:- use_module(m__uk_uk_gdpr_international_transfers_uk_gdpr_international_transfers, [uk_gdpr_international_transfers_status/2]).
:- use_module(formalize_lib, [not_member/2]).

indeterminate([Key]) :-
    uk_gdpr_international_transfers_profile_keys(Keys),
    member(Key, Keys).

needs_legal_review(open_textured(Key, cite(Cite)), [inputs_relied_on(Pairs)]) :-
    referral_row(Key, Cite),
    clausal_is_list(Pairs).

open_textured(Key, cite(Cite)) :-
    referral_row(Key, Cite).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

referral_row(controller_or_processor_considers_test_met, uk_gdpr_art_46_1a_a_ii).
referral_row(public_body_parties_consider_test_met, uk_gdpr_art_46_1a_b_ii).
referral_row(transfer_complies_with_other_provisions, uk_gdpr_art_44a_1_b).
referral_row(secretary_of_state_considers_test_met, uk_gdpr_art_45a_2).

provenance(cite(Key), Record) :-
    citation(Key, Record).

input_problems([Problem|Problems]) :-
    maplist(problem_term, [Problem|Problems]).

problem_term(unknown_key(Key)) :-
    unknown_key(Key).
problem_term(wrong_type(Key)) :-
    wrong_type(Key).
problem_term(duplicate_key(Key)) :-
    duplicate_key(Key).

unknown_key(Key) :-
    uk_gdpr_international_transfers_profile_keys(Keys),
    not_member(Key, Keys).

wrong_type(Key) :-
    uk_gdpr_international_transfers_profile_keys(Keys),
    member(Key, [profile|Keys]).

duplicate_key(Key) :-
    uk_gdpr_international_transfers_profile_keys(Keys),
    member(Key, Keys).

uk_gdpr_international_transfers_profile_keys([transfer_approved_by_regulations_in_force, safeguard_mechanism, commission_clauses_document_status, controller_or_processor_considers_test_met, public_body_parties_consider_test_met, derogation_for_specific_situation_relied_on, transfer_breaches_article_49a_restriction, transfer_complies_with_other_provisions, secretary_of_state_considers_test_met]).

uk_gdpr_international_transfers_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    profile_override(Profile, OverriddenKey, NewValue, Hypothesis),
    uk_gdpr_international_transfers_status(Hypothesis, NewStatus).

profile_override(Profile, Key, Value, [attribute(Key, Value)|Others]) :-
    without_key(Profile, Key, Others).

without_key([], _, []).
without_key([attribute(ElementKey, _)|Elements], Key, Others) :-
    ElementKey == Key,
    without_key(Elements, Key, Others).
without_key([attribute(ElementKey, ElementValue)|Elements], Key, [attribute(ElementKey, ElementValue)|Others]) :-
    ElementKey \== Key,
    without_key(Elements, Key, Others).

transfer_approved_by_regulations_in_force.

safeguard_mechanism.

commission_clauses_document_status.

controller_or_processor_considers_test_met.

public_body_parties_consider_test_met.

derogation_for_specific_situation_relied_on.

transfer_breaches_article_49a_restriction.

transfer_complies_with_other_provisions.

secretary_of_state_considers_test_met.

public_body_instrument.

binding_corporate_rules.

secretary_of_state_standard_clauses.

commission_standard_clauses.

code_of_conduct_with_commitments.

certification_with_commitments.

authorised_contractual_clauses.

authorised_administrative_arrangement.

article_47a_4_regulations.

no_safeguards.

in_force_at_transfer.

not_in_force_at_transfer.

treated_as_not_issued.

unsure.

subject_to_appropriate_safeguards.

not_subject_to_appropriate_safeguards.

condition_met_by_approval_regulations.

condition_met_by_appropriate_safeguards.

condition_met_by_derogation.

condition_not_met.

transfer_permitted.

transfer_not_permitted.

approval_regulations_may_be_made.

approval_regulations_may_not_be_made.

test(recognisers_accept_well_formed_status_terms) :-
    indeterminate([safeguard_mechanism]),
    needs_legal_review(open_textured(secretary_of_state_considers_test_met, cite(uk_gdpr_art_45a_2)), [inputs_relied_on([secretary_of_state_considers_test_met - unsure])]),
    input_problems([unknown_key(colour), wrong_type(profile), duplicate_key(safeguard_mechanism)]),
    provenance(cite(uk_gdpr_art_44a_1), _Record).

test(an_unknown_key_is_not_a_duplicate_key, fail) :-
    duplicate_key(colour).
test(a_contract_key_is_not_an_unknown_key, fail) :-
    unknown_key(safeguard_mechanism).
