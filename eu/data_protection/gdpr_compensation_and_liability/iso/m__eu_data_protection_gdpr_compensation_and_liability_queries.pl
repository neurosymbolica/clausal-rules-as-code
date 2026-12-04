% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_compensation_and_liability_queries, [gdpr_compensation_and_liability_profile_keys/1, gdpr_compensation_and_liability_what_if/4, indeterminate/1, needs_legal_review/2, open_textured/2, cross_reference_unresolved/2, resolution/2, inputs_relied_on/1, provenance/2, outside_fact/2, attested/2, attestation/4, url/2, document/2, input_problems/1, wrong_type/1, duplicate_key/1, right_not_established/0, not_liable_for_damage/0, exempt_from_liability/0, liable_for_damage/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_kernel, [gdpr_compensation_and_liability_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_gdpr_compensation_and_liability, [compensation_liability/4, gdpr_compensation_and_liability_status/2]).

gdpr_compensation_and_liability_profile_keys([party_role, involved_in_the_processing, processor_breached_obligations_directed_to_processors, processor_acted_outside_or_contrary_to_lawful_instructions, damage_suffered, infringement_of_the_regulation_occurred, damage_resulted_from_the_infringement, not_in_any_way_responsible_for_the_event]).

gdpr_compensation_and_liability_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    attribute_override(Profile, OverriddenKey, NewValue, Hypothesis),
    gdpr_compensation_and_liability_status(Hypothesis, NewStatus).

attribute_override(Profile, Key, Value, Hypothesis) :-
    attributes_without_key(Profile, Key, Kept),
    append(Kept, [attribute(Key, Value)], Hypothesis).

attributes_without_key([], _, []).
attributes_without_key([attribute(ElementKey, _)|Elements], Key, Kept) :-
    ElementKey == Key,
    attributes_without_key(Elements, Key, Kept).
attributes_without_key([attribute(ElementKey, ElementValue)|Elements], Key, [attribute(ElementKey, ElementValue)|Kept]) :-
    ElementKey \== Key,
    attributes_without_key(Elements, Key, Kept).

right_not_established.

not_liable_for_damage.

exempt_from_liability.

liable_for_damage.

indeterminate(MissingKeys) :-
    MissingKeys = [_|_].

needs_legal_review(Reason, Context) :-
    nonvar(Reason),
    clausal_is_list(Context).

open_textured(InputKey, Citation) :-
    atom(InputKey),
    Citation = cite(_).

cross_reference_unresolved(Citation, Target) :-
    Citation = cite(_),
    Target = cite(_).

resolution(Target, ResolutionStatus) :-
    Target = cite(_),
    atom(ResolutionStatus).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

provenance(Source, Detail) :-
    nonvar(Source),
    nonvar(Detail).

outside_fact(Key, Attested) :-
    atom(Key),
    Attested = attested(_, _).

attested(AttestedValue, Attestation) :-
    atom(AttestedValue),
    Attestation = attestation(_, _, _, _).

attestation(AttestedBy, AttestedAt, Reason, Evidence) :-
    ground(AttestedBy),
    ground(AttestedAt),
    ground(Reason),
    ground(Evidence).

url(Address, RetrievedAt) :-
    ground(Address),
    ground(RetrievedAt).

document(UploadIdentifier, ContentDigest) :-
    ground(UploadIdentifier),
    ground(ContentDigest).

input_problems(Problems) :-
    Problems = [_|_].

wrong_type(Key) :-
    atom(Key).

duplicate_key(Key) :-
    atom(Key).
