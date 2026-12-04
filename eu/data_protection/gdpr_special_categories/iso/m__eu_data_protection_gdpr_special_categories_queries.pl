% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_special_categories_queries, [gdpr_special_categories_profile_keys/1, gdpr_special_categories_what_if/4, special_category_verdict/4, input_problems/1, wrong_type/1, duplicate_key/1, indeterminate/1, needs_legal_review/2, open_textured/2, cross_reference_unresolved/2, resolution/2, inputs_relied_on/1, provenance/2, outside_fact/2, attested/2, attestation/4, url/2, document/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__eu_data_protection_gdpr_special_categories_kernel, [gdpr_special_categories_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_special_categories_processing_permitted, [decide_special_category_processing/2]).

gdpr_special_categories_profile_keys([accordance_with_article_89_1, appropriate_safeguards, authorising_law_proportionate_and_respects_essence, biometric_data_present, biometric_used_for_unique_identification, comprehensive_register_of_criminal_convictions, concerns_health, concerns_sex_life_or_sexual_orientation, consent_purposes_specified, consent_satisfies_definition, criminal_data_authorising_law_exists, criminal_data_law_safeguards_appropriate, criminal_offence_data_present, data_not_disclosed_outside_body_without_consent, data_subject_incapable_of_giving_consent, employment_law_or_collective_agreement_authorises, employment_social_security_or_social_protection_field, exception_claimed, explicit_consent_given, genetic_data_present, health_care_law_basis_exists, manifestly_made_public_by_data_subject, member_state_further_conditions_exist, not_for_profit_body_with_specified_aim, processed_under_professional_secrecy, processing_in_course_of_legitimate_activities, processing_limited_to_data_made_public_by_the_data_subject, processing_necessary, processing_relates_solely_to_members_or_regular_contacts, processing_under_official_authority_control, prohibition_lifting_barred_by_law, public_health_law_basis_exists, public_health_public_interest, purpose_is_archiving_research_or_statistics, purpose_is_health_or_social_care, purpose_is_legal_claims_or_judicial_capacity, pursuant_to_contract_with_health_professional, research_archiving_statistics_law_basis_exists, reveals_political_opinions, reveals_racial_or_ethnic_origin, reveals_religious_or_philosophical_beliefs, reveals_trade_union_membership, substantial_public_interest, substantial_public_interest_law_exists, suitable_and_specific_measures, vital_interest_at_stake]).

gdpr_special_categories_what_if(Profile, OverriddenKey, NewValue, NewVerdict) :-
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    decide_special_category_processing(Hypothesis, NewVerdict).

override_attribute(Items, OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)]) :-
    Items == [].
override_attribute(Items, OverriddenKey, NewValue, Hypothesis) :-
    nonvar(Items),
    Items = [ProfileItem|RemainingItems],
    superseded_t(ProfileItem, OverriddenKey, Superseded),
    override_step(Superseded, ProfileItem, RemainingItems, OverriddenKey, NewValue, Hypothesis).
override_attribute(Items, _, _, Items) :-
    var(Items).
override_attribute(Items, _, _, Items) :-
    nonvar(Items),
    Items \== [],
    Items \= [_|_].

override_step(true, _, RemainingItems, OverriddenKey, NewValue, Hypothesis) :-
    override_attribute(RemainingItems, OverriddenKey, NewValue, Hypothesis).
override_step(false, ProfileItem, RemainingItems, OverriddenKey, NewValue, [ProfileItem|Hypothesis]) :-
    override_attribute(RemainingItems, OverriddenKey, NewValue, Hypothesis).

superseded_t(ProfileItem, _, false) :-
    var(ProfileItem).
superseded_t(ProfileItem, OverriddenKey, true) :-
    nonvar(ProfileItem),
    ProfileItem = attribute(ItemKey, _),
    ItemKey == OverriddenKey.
superseded_t(ProfileItem, OverriddenKey, false) :-
    nonvar(ProfileItem),
    ProfileItem = attribute(ItemKey, _),
    ItemKey \== OverriddenKey.
superseded_t(ProfileItem, _, false) :-
    nonvar(ProfileItem),
    ProfileItem \= attribute(_, _).

special_category_verdict(Status, Bases, Conditions, Citations) :-
    nonvar(Status),
    clausal_is_list(Bases),
    clausal_is_list(Conditions),
    clausal_is_list(Citations).

input_problems(Problems) :-
    clausal_is_list(Problems).

wrong_type(ProblemKey) :-
    atom(ProblemKey).

duplicate_key(ProblemKey) :-
    atom(ProblemKey).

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

resolution(Target, ResolutionStatus) :-
    nonvar(Target),
    atom(ResolutionStatus).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

provenance(Clause, Citations) :-
    nonvar(Clause),
    clausal_is_list(Citations).

outside_fact(FactKey, Arrival) :-
    atom(FactKey),
    nonvar(Arrival).

attested(AttestedValue, Attestation) :-
    atom(AttestedValue),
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

barred_consent_profile([attribute(concerns_health, true), attribute(criminal_offence_data_present, false), attribute(exception_claimed, art9_2_a), attribute(explicit_consent_given, true), attribute(consent_purposes_specified, true), attribute(consent_satisfies_definition, true), attribute(prohibition_lifting_barred_by_law, attested(true, attestation(decision_layer, attested_2026_11_30, statute_checked, none)))]).

test(the_profile_schema_has_the_forty_six_contract_keys) :-
    gdpr_special_categories_profile_keys(SchemaKeys),
    length(SchemaKeys, 46).
test(the_barred_profile_is_ineligible_as_it_stands) :-
    barred_consent_profile(Profile),
    decide_special_category_processing(Profile, special_category_verdict(ineligible, [], [], [cite(eu_reg_2016_679_art_9_1)])).
test(what_if_the_legal_bar_were_attested_false) :-
    barred_consent_profile(Profile),
    gdpr_special_categories_what_if(Profile, prohibition_lifting_barred_by_law, attested(false, attestation(decision_layer, attested_2026_11_30, statute_checked, none)), special_category_verdict(eligible, [art9_2_a], _, _)).
test(what_if_has_exactly_one_answer) :-
    barred_consent_profile(Profile),
    findall(NewVerdict, gdpr_special_categories_what_if(Profile, explicit_consent_given, false, NewVerdict), NewVerdicts),
    length(NewVerdicts, 1).
test(what_if_on_a_non_list_reports_the_input_problem) :-
    gdpr_special_categories_what_if(profile, concerns_health, true, special_category_verdict(input_problems([wrong_type(profile)]), [], [], [])).
test(the_verdict_constructor_recognises_a_verdict) :-
    special_category_verdict(eligible, [art9_2_a], [explicit_consent], [cite(eu_reg_2016_679_art_9_1)]).
test(the_attestation_constructor_recognises_a_ground_attestation) :-
    attestation(decision_layer, attested_2026_11_30, statute_checked, none).

test(the_verdict_constructor_rejects_a_non_list_bases_field, fail) :-
    special_category_verdict(eligible, art9_2_a, [], []).
test(the_attestation_constructor_rejects_an_unbound_part, fail) :-
    attestation(_, attested_2026_11_30, statute_checked, none).
