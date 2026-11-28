% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_selection_criteria_article_58_queries, [selection_criteria_article_58_profile_keys/1, selection_criteria_article_58_what_if/4, services_procurement_procedure/0, authorisation_or_membership_needed_in_country_of_origin/0, indicated_in_contract_notice_or_invitation/0, appropriate_to_ensure_capacity/0, related_and_proportionate_to_subject_matter/0, required_minimum_yearly_turnover_euro_cents/0, turnover_reference_value_euro_cents/0, turnover_excess_duly_justified/0, turnover_main_reasons_indicated/0, ratio_methods_and_criteria_specified/0, ratio_methods_and_criteria_transparent_objective_non_discriminatory/0, operator_meets_requirement/0, conflicting_interests_established/0, professional_register/0, services_authorisation_or_membership/0, minimum_yearly_turnover/0, financial_ratio/0, professional_risk_indemnity_insurance/0, other_economic_and_financial_standing/0, experience_references/0, other_technical_and_professional_ability/0, outside_paragraphs_2_to_4/0, unsure/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(m__eu_procurement_selection_criteria_article_58_kernel, [selection_criteria_article_58_input_problems/2]).
:- use_module(m__eu_procurement_selection_criteria_article_58_selection_criteria_article_58, [selection_criteria_article_58_status/2]).

services_procurement_procedure.

authorisation_or_membership_needed_in_country_of_origin.

indicated_in_contract_notice_or_invitation.

appropriate_to_ensure_capacity.

related_and_proportionate_to_subject_matter.

required_minimum_yearly_turnover_euro_cents.

turnover_reference_value_euro_cents.

turnover_excess_duly_justified.

turnover_main_reasons_indicated.

ratio_methods_and_criteria_specified.

ratio_methods_and_criteria_transparent_objective_non_discriminatory.

operator_meets_requirement.

conflicting_interests_established.

professional_register.

services_authorisation_or_membership.

minimum_yearly_turnover.

financial_ratio.

professional_risk_indemnity_insurance.

other_economic_and_financial_standing.

experience_references.

other_technical_and_professional_ability.

outside_paragraphs_2_to_4.

unsure.

selection_criteria_article_58_profile_keys([services_procurement_procedure, authorisation_or_membership_needed_in_country_of_origin, indicated_in_contract_notice_or_invitation, appropriate_to_ensure_capacity, related_and_proportionate_to_subject_matter, required_minimum_yearly_turnover_euro_cents, turnover_reference_value_euro_cents, turnover_excess_duly_justified, turnover_main_reasons_indicated, ratio_methods_and_criteria_specified, ratio_methods_and_criteria_transparent_objective_non_discriminatory, operator_meets_requirement, conflicting_interests_established]).

selection_criteria_article_58_what_if(Requirements, Position, attribute(Key, Value), Verdict) :-
    hypothetical_requirements(Requirements, 1, Position, attribute(Key, Value), Hypothesis),
    selection_criteria_article_58_status(Hypothesis, Verdict).

hypothetical_requirements([], _, _, _, []).
hypothetical_requirements([Requirement|Requirements], Index, Position, Attribute, [Hypothetical|Hypotheticals]) :-
    hypothetical_requirement(Index, Position, Attribute, Requirement, Hypothetical),
    NextIndex #= Index + 1,
    hypothetical_requirements(Requirements, NextIndex, Position, Attribute, Hypotheticals).

hypothetical_requirement(Index, Position, attribute(Key, Value), requirement(Kind, Profile), requirement(Kind, Hypothesis)) :-
    Index =:= Position,
    overridden_profile(Profile, Key, Value, Hypothesis).
hypothetical_requirement(Index, Position, _, Requirement, Requirement) :-
    Index =\= Position.

overridden_profile(Profile, Key, Value, Hypothesis) :-
    findall(attribute(OtherKey, OtherValue), (member(attribute(OtherKey, OtherValue), Profile), OtherKey \== Key), Kept),
    append(Kept, [attribute(Key, Value)], Hypothesis).

test(the_profile_keys_are_thirteen) :-
    selection_criteria_article_58_profile_keys(ProfileKeys),
    length(ProfileKeys, 13).
test(the_root_vocabulary_atoms_are_defined) :-
    professional_register,
    outside_paragraphs_2_to_4,
    operator_meets_requirement,
    unsure.
test(meeting_the_requirement_would_qualify) :-
    selection_criteria_article_58_what_if([requirement(professional_register, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(operator_meets_requirement, false)])], 1, attribute(operator_meets_requirement, true), qualified).
test(a_notice_failure_would_rest_on_a_requirement_not_permitted) :-
    selection_criteria_article_58_what_if([requirement(professional_register, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(operator_meets_requirement, true)])], 1, attribute(indicated_in_contract_notice_or_invitation, false), depends_on_requirement_not_permitted).
test(the_re_exported_input_check_accepts_an_empty_profile) :-
    selection_criteria_article_58_input_problems([], []).

test(meeting_the_requirement_would_not_disqualify, fail) :-
    selection_criteria_article_58_what_if([requirement(professional_register, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(operator_meets_requirement, false)])], 1, attribute(operator_meets_requirement, true), not_qualified).
