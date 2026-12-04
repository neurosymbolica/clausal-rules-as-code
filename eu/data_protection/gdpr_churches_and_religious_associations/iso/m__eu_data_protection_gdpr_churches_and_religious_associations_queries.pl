% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_churches_and_religious_associations_queries, [gdpr_churches_and_religious_associations_profile_keys/1, gdpr_churches_and_religious_associations_what_if/4, gdpr_churches_and_religious_associations_eligibility/2, gdpr_churches_and_religious_associations_justification/3]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_kernel, [gdpr_churches_and_religious_associations_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_citations, [implements/1]).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_gdpr_churches_and_religious_associations, [gdpr_churches_and_religious_associations_status/2, gdpr_churches_and_religious_associations_checklist/2]).

gdpr_churches_and_religious_associations_profile_keys([body_is_church_or_religious_association_or_community, rules_applied_in_a_member_state, comprehensive_rules_relating_to_protection_with_regard_to_processing, rules_applied_at_entry_into_force_of_the_regulation, rules_brought_into_line_with_the_regulation, supervisory_authority_is_specific, specific_authority_fulfils_chapter_vi_conditions]).

gdpr_churches_and_religious_associations_eligibility(Profile, Eligibility) :-
    gdpr_churches_and_religious_associations_status(Profile, Status),
    status_eligibility(Status, Eligibility).

status_eligibility(church_rules_may_continue_to_apply, eligible) :-
    implements(eu_reg_2016_679_art_91_1).
status_eligibility(church_rules_not_covered_by_article_91_1, ineligible) :-
    implements(eu_reg_2016_679_art_91_1).
status_eligibility(indeterminate(_MissingKeys), indeterminate).
status_eligibility(needs_legal_review(_ReviewReason, _ReviewContext), indeterminate).
status_eligibility(input_problems(_ProblemList), indeterminate).

gdpr_churches_and_religious_associations_justification(Profile, Eligibility, Checklist) :-
    gdpr_churches_and_religious_associations_eligibility(Profile, Eligibility),
    gdpr_churches_and_religious_associations_checklist(Profile, Checklist).

gdpr_churches_and_religious_associations_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    hypothetical_profile(Profile, OverriddenKey, NewValue, Hypothesis),
    gdpr_churches_and_religious_associations_status(Hypothesis, NewStatus).

hypothetical_profile(Profile, OverriddenKey, NewValue, Hypothesis) :-
    clausal_is_list(Profile),
    replace_attribute(Profile, OverriddenKey, NewValue, Hypothesis).

replace_attribute([], OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)]).
replace_attribute([Element|Elements], OverriddenKey, NewValue, Hypothesis) :-
    nonvar(Element),
    Element = attribute(ElementKey, _ElementValue),
    ElementKey == OverriddenKey,
    replace_attribute(Elements, OverriddenKey, NewValue, Hypothesis).
replace_attribute([Element|Elements], OverriddenKey, NewValue, [Element|Hypothesis]) :-
    nonvar(Element),
    Element = attribute(ElementKey, _ElementValue),
    ElementKey \== OverriddenKey,
    replace_attribute(Elements, OverriddenKey, NewValue, Hypothesis).

sample_profile([attribute(body_is_church_or_religious_association_or_community, true), attribute(rules_applied_in_a_member_state, true), attribute(comprehensive_rules_relating_to_protection_with_regard_to_processing, true), attribute(rules_applied_at_entry_into_force_of_the_regulation, attested(true, attestation(host_identity, '2026-11-20', body_records, none))), attribute(rules_brought_into_line_with_the_regulation, true)]).

test(all_conditions_met_is_eligible) :-
    sample_profile(Profile),
    findall(Eligibility, gdpr_churches_and_religious_associations_eligibility(Profile, Eligibility), Classes),
    Classes == [eligible].
test(a_false_condition_is_ineligible) :-
    findall(Eligibility, gdpr_churches_and_religious_associations_eligibility([attribute(rules_brought_into_line_with_the_regulation, false)], Eligibility), Classes),
    Classes == [ineligible].
test(an_absent_condition_is_indeterminate) :-
    gdpr_churches_and_religious_associations_eligibility([], indeterminate).
test(a_malformed_profile_is_indeterminate) :-
    gdpr_churches_and_religious_associations_eligibility(not_a_profile, indeterminate).
test(an_unsure_judgement_is_indeterminate) :-
    sample_profile(Profile),
    gdpr_churches_and_religious_associations_what_if(Profile, comprehensive_rules_relating_to_protection_with_regard_to_processing, unsure, Status),
    status_eligibility(Status, indeterminate).
test(the_justification_cites_every_condition) :-
    sample_profile(Profile),
    gdpr_churches_and_religious_associations_justification(Profile, eligible, Items),
    length(Items, 5),
    findall(Identifier, member(item(Identifier, met, cite(eu_reg_2016_679_art_91_1)), Items), Identifiers),
    length(Identifiers, 5).
test(what_if_bringing_out_of_line_flips_the_status) :-
    sample_profile(Profile),
    findall(Status, gdpr_churches_and_religious_associations_what_if(Profile, rules_brought_into_line_with_the_regulation, false, Status), Statuses),
    Statuses == [church_rules_not_covered_by_article_91_1].
test(what_if_keeping_in_line_keeps_the_status) :-
    sample_profile(Profile),
    gdpr_churches_and_religious_associations_what_if(Profile, rules_brought_into_line_with_the_regulation, true, church_rules_may_continue_to_apply).
test(what_if_adds_an_absent_key) :-
    gdpr_churches_and_religious_associations_what_if([], body_is_church_or_religious_association_or_community, false, church_rules_not_covered_by_article_91_1).

test(a_false_condition_is_not_eligible, fail) :-
    gdpr_churches_and_religious_associations_eligibility([attribute(rules_brought_into_line_with_the_regulation, false)], eligible).
test(an_absent_condition_is_not_eligible, fail) :-
    gdpr_churches_and_religious_associations_eligibility([], eligible).
