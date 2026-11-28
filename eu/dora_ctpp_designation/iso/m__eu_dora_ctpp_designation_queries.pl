% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_designation_queries, [dora_ctpp_designation_profile_keys/1, dora_ctpp_designation_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ctpp_designation_kernel, [dora_ctpp_designation_input_problems/2]).
:- use_module(m__eu_dora_ctpp_designation_dora_ctpp_designation, [dora_ctpp_designation_status/2]).

dora_ctpp_designation_profile_keys([dora_entity_type, provider_subject_to_article_127_2_tfeu_oversight_framework, provider_is_ict_intra_group_service_provider, provider_provides_ict_services_solely_in_one_member_state, financial_entities_served_are_active_only_in_that_member_state, systemic_impact_figures, g_sii_served_count, o_sii_scores_of_o_siis_served, systemic_infrastructure_entities_served_count, systemic_other_entities_served_count, substitutability_figures, total_assets_of_users_within_eba_responsibility, total_assets_of_users_within_eiopa_responsibility, total_assets_of_users_within_esma_responsibility, provider_designated_as_critical, provider_is_part_of_a_group, provider_established_in_third_country]).

dora_ctpp_designation_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    hypothesis_profile(Profile, OverriddenKey, NewValue, HypothesisProfile),
    dora_ctpp_designation_status(HypothesisProfile, NewStatus).

hypothesis_profile(Profile, OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)|KeptElements]) :-
    elements_without_key(Profile, OverriddenKey, KeptElements).

elements_without_key(Term, _, Term) :-
    var(Term).
elements_without_key(Term, _, []) :-
    Term == [].
elements_without_key(Term, OverriddenKey, KeptElements) :-
    nonvar(Term),
    Term = [Element|Elements],
    element_kept_t(Element, OverriddenKey, IsKept),
    elements_without_key(Elements, OverriddenKey, LaterKeptElements),
    keep_element(IsKept, Element, LaterKeptElements, KeptElements).
elements_without_key(Term, _, Term) :-
    nonvar(Term),
    Term \== [],
    Term \= [_|_].

element_kept_t(Element, _, true) :-
    var(Element).
element_kept_t(Element, OverriddenKey, false) :-
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey == OverriddenKey.
element_kept_t(Element, OverriddenKey, true) :-
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey \== OverriddenKey.
element_kept_t(Element, _, true) :-
    nonvar(Element),
    Element \= attribute(_, _).

keep_element(true, Element, LaterKeptElements, [Element|LaterKeptElements]).
keep_element(false, _, LaterKeptElements, LaterKeptElements).
