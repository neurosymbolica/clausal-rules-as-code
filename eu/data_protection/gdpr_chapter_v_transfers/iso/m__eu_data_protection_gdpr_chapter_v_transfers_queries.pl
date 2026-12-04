% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_chapter_v_transfers_queries, [gdpr_chapter_v_transfers_profile_keys/1, gdpr_chapter_v_transfers_what_if/4, input_problems/1, wrong_type/1, duplicate_key/1, indeterminate/1, needs_legal_review/2, open_textured/2, cross_reference_unresolved/2, resolution/2, inputs_relied_on/1, provenance/2, outside_fact/2, attested/2, attestation/4, url/2, document/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_kernel, [gdpr_chapter_v_transfers_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_transfer, [decide_transfer/2]).

gdpr_chapter_v_transfers_profile_keys([adequacy_decision_in_force, safeguard_in_place, derogation_claimed, public_authority_public_powers, explicit_consent_obtained, contract_necessity, data_subject_interest_contract_necessity, important_public_interest, legal_claims_necessity, vital_interests_necessity, register_public_by_law, register_consultation_conditions_fulfilled, register_not_entire, register_requester_condition_met, legitimate_interests_derogation, transfer_is_onward_transfer, binding_corporate_rules_approved, third_country_judgment_or_decision_requires_transfer, international_agreement_basis_for_judgment_or_decision]).

gdpr_chapter_v_transfers_what_if(Profile, _, _, input_problems([wrong_type(profile)])) :-
    gdpr_chapter_v_transfers_input_problems(Profile, [wrong_type(profile)]).
gdpr_chapter_v_transfers_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    gdpr_chapter_v_transfers_input_problems(Profile, Problems),
    dif(Problems, [wrong_type(profile)]),
    profile_without_key(Profile, OverriddenKey, OtherElements),
    append(OtherElements, [attribute(OverriddenKey, NewValue)], Hypothesis),
    decide_transfer(Hypothesis, NewStatus).

profile_without_key([], _, []).
profile_without_key([attribute(ElementKey, _)|Elements], Key, Kept) :-
    ElementKey == Key,
    profile_without_key(Elements, Key, Kept).
profile_without_key([attribute(ElementKey, ElementValue)|Elements], Key, [attribute(ElementKey, ElementValue)|Kept]) :-
    ElementKey \== Key,
    profile_without_key(Elements, Key, Kept).

input_problems(Problems) :-
    clausal_is_list(Problems).

wrong_type(Key) :-
    atom(Key).

duplicate_key(Key) :-
    atom(Key).

indeterminate(MissingKeys) :-
    clausal_is_list(MissingKeys).

needs_legal_review(Reason, Context) :-
    nonvar(Reason),
    clausal_is_list(Context).

open_textured(Input, Citation) :-
    atom(Input),
    nonvar(Citation).

cross_reference_unresolved(Citation, Target) :-
    nonvar(Citation),
    nonvar(Target).

resolution(Target, Status) :-
    nonvar(Target),
    atom(Status).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

provenance(Clause, Citations) :-
    nonvar(Clause),
    clausal_is_list(Citations).

outside_fact(Key, Value) :-
    atom(Key),
    nonvar(Value).

attested(Value, Attestation) :-
    atom(Value),
    nonvar(Attestation).

attestation(AttestedBy, AttestedAt, Reason, Evidence) :-
    ground(AttestedBy),
    ground(AttestedAt),
    ground(Reason),
    ground(Evidence).

url(Address, RetrievedAt) :-
    ground(Address),
    ground(RetrievedAt).

document(UploadIdentifier, ContentHash) :-
    ground(UploadIdentifier),
    ground(ContentHash).

test(profile_keys_are_the_nineteen_contract_keys) :-
    gdpr_chapter_v_transfers_profile_keys(Keys),
    length(Keys, 19),
    sort(Keys, Sorted),
    length(Sorted, 19).
test(what_if_an_adequacy_decision_makes_a_no_claim_transfer_eligible) :-
    findall(Status, gdpr_chapter_v_transfers_what_if([attribute(adequacy_decision_in_force, attested(false, attestation(host, time, reason, none))), attribute(safeguard_in_place, false)], adequacy_decision_in_force, attested(true, attestation(host, time, reason, none)), Status), Statuses),
    Statuses == [eligible].
test(what_if_a_safeguard_replaces_the_given_value) :-
    findall(Status, gdpr_chapter_v_transfers_what_if([attribute(adequacy_decision_in_force, attested(false, attestation(host, time, reason, none))), attribute(safeguard_in_place, false)], safeguard_in_place, true, Status), Statuses),
    Statuses == [eligible].
test(what_if_keeping_the_false_safeguard_stays_ineligible) :-
    findall(Status, gdpr_chapter_v_transfers_what_if([attribute(adequacy_decision_in_force, attested(false, attestation(host, time, reason, none))), attribute(safeguard_in_place, false)], safeguard_in_place, false, Status), Statuses),
    Statuses == [ineligible].
test(what_if_on_a_non_attribute_list_gives_its_input_problem) :-
    findall(Status, gdpr_chapter_v_transfers_what_if([foo], safeguard_in_place, true, Status), Statuses),
    Statuses == [input_problems([wrong_type(profile)])].
test(what_if_a_wrong_type_value_is_an_input_problem) :-
    findall(Status, gdpr_chapter_v_transfers_what_if([], explicit_consent_obtained, unsure, Status), Statuses),
    Statuses == [input_problems([wrong_type(explicit_consent_obtained)])].
test(result_constructors_hold_for_their_shapes) :-
    input_problems([wrong_type(profile)]),
    wrong_type(safeguard_in_place),
    duplicate_key(safeguard_in_place),
    indeterminate([safeguard_in_place]),
    needs_legal_review(open_textured(safeguard_in_place, cite(eu_reg_2016_679_art_46)), [inputs_relied_on([safeguard_in_place - unsure])]),
    open_textured(safeguard_in_place, cite(eu_reg_2016_679_art_46)),
    cross_reference_unresolved(cite(eu_reg_2016_679_art_45), cite(eu_reg_2016_679_art_45_3)),
    resolution(cite(eu_reg_2016_679_art_45_3), not_attempted),
    inputs_relied_on([adequacy_decision_in_force - absent]),
    provenance(stage_one, [cite(eu_reg_2016_679_art_45)]),
    outside_fact(adequacy_decision_in_force, absent),
    attested(true, attestation(host, time, reason, none)),
    attestation(host, time, reason, none),
    url(address, time),
    document(upload, content_hash).

test(what_if_keeping_the_false_safeguard_is_not_eligible, fail) :-
    gdpr_chapter_v_transfers_what_if([attribute(adequacy_decision_in_force, attested(false, attestation(host, time, reason, none))), attribute(safeguard_in_place, false)], safeguard_in_place, false, eligible).
test(indeterminate_is_not_a_bare_atom_constructor, fail) :-
    indeterminate(safeguard_in_place).
