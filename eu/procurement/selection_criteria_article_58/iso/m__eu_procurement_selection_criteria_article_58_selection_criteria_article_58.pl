% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_selection_criteria_article_58_selection_criteria_article_58, [decide_selection_criteria_article_58/2, selection_criteria_article_58_status/2, selection_criteria_article_58_checklist/2, selection_criteria_article_58_decision_resolvable/1, selection_criteria_article_58_status_values/1, requirement_permission/5, requirement_fulfilment/5, requirement_standing/5, selection_permission_verdict/4, selection_qualification_verdict/4, selection_checklist/2, permitted/0, not_permitted/0, met/0, not_met/0, may_be_found_not_met/0, qualified/0, not_qualified/0, may_be_found_not_qualified/0, depends_on_requirement_not_permitted/0, criterion_outside_paragraphs_2_to_4/0, outside_services_authorisation_rule/0, not_indicated_in_contract_notice_or_invitation/0, not_appropriate_to_ensure_capacity/0, not_related_and_proportionate_to_subject_matter/0, turnover_excess_not_duly_justified/0, turnover_main_reasons_not_indicated/0, ratio_methods_and_criteria_not_specified/0, ratio_methods_and_criteria_not_transparent_objective_non_discriminatory/0, all_conditions_met/0, requirement_found_not_met/0, conflicting_interests_found/0, requirement_found_met/0, no_requirement/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_keys/2, pairs_values/2, group_pairs_by_key/2]).
:- use_module(clausal_lists_extra, [clausal_is_list/1, min_list/2, max_list/2]).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2, not_member/2]).
:- use_module(m__eu_procurement_selection_criteria_article_58_kernel, [selection_criteria_article_58_input_problems/2]).
:- use_module(m__eu_procurement_selection_criteria_article_58_citations, [implements/1]).

permitted.

not_permitted.

met.

not_met.

may_be_found_not_met.

qualified.

not_qualified.

may_be_found_not_qualified.

depends_on_requirement_not_permitted.

criterion_outside_paragraphs_2_to_4.

outside_services_authorisation_rule.

not_indicated_in_contract_notice_or_invitation.

not_appropriate_to_ensure_capacity.

not_related_and_proportionate_to_subject_matter.

turnover_excess_not_duly_justified.

turnover_main_reasons_not_indicated.

ratio_methods_and_criteria_not_specified.

ratio_methods_and_criteria_not_transparent_objective_non_discriminatory.

all_conditions_met.

requirement_found_not_met.

conflicting_interests_found.

requirement_found_met.

no_requirement.

selection_criteria_article_58_status_values([qualified, not_qualified, may_be_found_not_qualified, depends_on_requirement_not_permitted]).

kind_atoms([professional_register, services_authorisation_or_membership, minimum_yearly_turnover, financial_ratio, professional_risk_indemnity_insurance, other_economic_and_financial_standing, experience_references, other_technical_and_professional_ability, outside_paragraphs_2_to_4]).

kind_citations(professional_register, [cite(eu_dir_2014_24_art_58_1), cite(eu_dir_2014_24_art_58_1_a), cite(eu_dir_2014_24_art_58_2), cite(eu_dir_2014_24_art_58_5)]).
kind_citations(services_authorisation_or_membership, [cite(eu_dir_2014_24_art_58_1), cite(eu_dir_2014_24_art_58_1_a), cite(eu_dir_2014_24_art_58_2), cite(eu_dir_2014_24_art_58_5)]).
kind_citations(minimum_yearly_turnover, [cite(eu_dir_2014_24_art_58_1), cite(eu_dir_2014_24_art_58_1_b), cite(eu_dir_2014_24_art_58_3), cite(eu_dir_2014_24_art_58_5)]).
kind_citations(financial_ratio, [cite(eu_dir_2014_24_art_58_1), cite(eu_dir_2014_24_art_58_1_b), cite(eu_dir_2014_24_art_58_3), cite(eu_dir_2014_24_art_58_5)]).
kind_citations(professional_risk_indemnity_insurance, [cite(eu_dir_2014_24_art_58_1), cite(eu_dir_2014_24_art_58_1_b), cite(eu_dir_2014_24_art_58_3), cite(eu_dir_2014_24_art_58_5)]).
kind_citations(other_economic_and_financial_standing, [cite(eu_dir_2014_24_art_58_1), cite(eu_dir_2014_24_art_58_1_b), cite(eu_dir_2014_24_art_58_3), cite(eu_dir_2014_24_art_58_5)]).
kind_citations(experience_references, [cite(eu_dir_2014_24_art_58_1), cite(eu_dir_2014_24_art_58_1_c), cite(eu_dir_2014_24_art_58_4), cite(eu_dir_2014_24_art_58_5)]).
kind_citations(other_technical_and_professional_ability, [cite(eu_dir_2014_24_art_58_1), cite(eu_dir_2014_24_art_58_1_c), cite(eu_dir_2014_24_art_58_4), cite(eu_dir_2014_24_art_58_5)]).
kind_citations(outside_paragraphs_2_to_4, [cite(eu_dir_2014_24_art_58_1)]).

paragraph_four_kind(professional_register, false).
paragraph_four_kind(services_authorisation_or_membership, false).
paragraph_four_kind(minimum_yearly_turnover, false).
paragraph_four_kind(financial_ratio, false).
paragraph_four_kind(professional_risk_indemnity_insurance, false).
paragraph_four_kind(other_economic_and_financial_standing, false).
paragraph_four_kind(experience_references, true).
paragraph_four_kind(other_technical_and_professional_ability, true).
paragraph_four_kind(outside_paragraphs_2_to_4, false).

general_kind(professional_register).
general_kind(professional_risk_indemnity_insurance).
general_kind(other_economic_and_financial_standing).
general_kind(experience_references).
general_kind(other_technical_and_professional_ability).

judgement_citation(appropriate_to_ensure_capacity, _, cite(eu_dir_2014_24_art_58_1)).
judgement_citation(related_and_proportionate_to_subject_matter, _, cite(eu_dir_2014_24_art_58_1)).
judgement_citation(turnover_excess_duly_justified, _, cite(eu_dir_2014_24_art_58_3)).
judgement_citation(ratio_methods_and_criteria_transparent_objective_non_discriminatory, _, cite(eu_dir_2014_24_art_58_3)).
judgement_citation(operator_meets_requirement, Kind, Citation) :-
    operator_citation(Kind, Citation).

operator_citation(professional_register, cite(eu_dir_2014_24_art_58_2)).
operator_citation(services_authorisation_or_membership, cite(eu_dir_2014_24_art_58_2)).
operator_citation(minimum_yearly_turnover, cite(eu_dir_2014_24_art_58_3)).
operator_citation(financial_ratio, cite(eu_dir_2014_24_art_58_3)).
operator_citation(professional_risk_indemnity_insurance, cite(eu_dir_2014_24_art_58_3)).
operator_citation(other_economic_and_financial_standing, cite(eu_dir_2014_24_art_58_3)).
operator_citation(experience_references, cite(eu_dir_2014_24_art_58_4)).
operator_citation(other_technical_and_professional_ability, cite(eu_dir_2014_24_art_58_4)).
operator_citation(outside_paragraphs_2_to_4, cite(eu_dir_2014_24_art_58_1)).

judgement_keys([appropriate_to_ensure_capacity, related_and_proportionate_to_subject_matter, turnover_excess_duly_justified, ratio_methods_and_criteria_transparent_objective_non_discriminatory, operator_meets_requirement]).

truth_key(services_procurement_procedure).
truth_key(authorisation_or_membership_needed_in_country_of_origin).
truth_key(indicated_in_contract_notice_or_invitation).
truth_key(appropriate_to_ensure_capacity).
truth_key(related_and_proportionate_to_subject_matter).
truth_key(turnover_excess_duly_justified).
truth_key(turnover_main_reasons_indicated).
truth_key(ratio_methods_and_criteria_specified).
truth_key(ratio_methods_and_criteria_transparent_objective_non_discriminatory).
truth_key(operator_meets_requirement).
truth_key(conflicting_interests_established).

permission_keys(outside_paragraphs_2_to_4, []).
permission_keys(services_authorisation_or_membership, [services_procurement_procedure, authorisation_or_membership_needed_in_country_of_origin, indicated_in_contract_notice_or_invitation, appropriate_to_ensure_capacity, related_and_proportionate_to_subject_matter]).
permission_keys(minimum_yearly_turnover, [indicated_in_contract_notice_or_invitation, appropriate_to_ensure_capacity, related_and_proportionate_to_subject_matter, required_minimum_yearly_turnover_euro_cents, turnover_reference_value_euro_cents, turnover_excess_duly_justified, turnover_main_reasons_indicated]).
permission_keys(financial_ratio, [indicated_in_contract_notice_or_invitation, appropriate_to_ensure_capacity, related_and_proportionate_to_subject_matter, ratio_methods_and_criteria_specified, ratio_methods_and_criteria_transparent_objective_non_discriminatory]).
permission_keys(Kind, [indicated_in_contract_notice_or_invitation, appropriate_to_ensure_capacity, related_and_proportionate_to_subject_matter]) :-
    general_kind(Kind).

fulfilment_keys(Kind, Keys) :-
    paragraph_four_kind(Kind, ParagraphFour),
    fulfilment_keys_for(ParagraphFour, Keys).

fulfilment_keys_for(true, [operator_meets_requirement, conflicting_interests_established]).
fulfilment_keys_for(false, [operator_meets_requirement]).

query_keys(permission, Kind, Keys) :-
    permission_keys(Kind, Keys).
query_keys(fulfilment, Kind, Keys) :-
    fulfilment_keys(Kind, Keys).
query_keys(standing, Kind, Keys) :-
    permission_keys(Kind, PermissionKeys),
    fulfilment_keys(Kind, FulfilmentKeys),
    append(PermissionKeys, FulfilmentKeys, Keys).

kind_conditions(services_authorisation_or_membership, [services, notice, appropriate, related]).
kind_conditions(minimum_yearly_turnover, [notice, appropriate, related, turnover]).
kind_conditions(financial_ratio, [notice, appropriate, related, ratio]).
kind_conditions(Kind, [notice, appropriate, related]) :-
    general_kind(Kind).

kind_t(Kind, false) :-
    var(Kind).
kind_t(Kind, Truth) :-
    nonvar(Kind),
    kind_atoms(Kinds),
    memberd_t(Kind, Kinds, Truth).

key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, Value) :-
    profile_get(Profile, Key, Value).

turnover_ceiling_euro_cents(ReferenceEuroCents, CeilingEuroCents) :-
    implements(eu_dir_2014_24_art_58_3),
    CeilingEuroCents #= 2 * ReferenceEuroCents.

turnover_position(absent, _, unknown) :-
    implements(eu_dir_2014_24_art_58_3).
turnover_position(RequiredEuroCents, _, within) :-
    implements(eu_dir_2014_24_art_58_3),
    integer(RequiredEuroCents),
    RequiredEuroCents #= 0.
turnover_position(RequiredEuroCents, absent, unknown) :-
    implements(eu_dir_2014_24_art_58_3),
    integer(RequiredEuroCents),
    RequiredEuroCents #> 0.
turnover_position(RequiredEuroCents, ReferenceEuroCents, within) :-
    implements(eu_dir_2014_24_art_58_3),
    integer(RequiredEuroCents),
    integer(ReferenceEuroCents),
    RequiredEuroCents #> 0,
    turnover_ceiling_euro_cents(ReferenceEuroCents, CeilingEuroCents),
    RequiredEuroCents #=< CeilingEuroCents.
turnover_position(RequiredEuroCents, ReferenceEuroCents, over) :-
    implements(eu_dir_2014_24_art_58_3),
    integer(RequiredEuroCents),
    integer(ReferenceEuroCents),
    RequiredEuroCents #> 0,
    turnover_ceiling_euro_cents(ReferenceEuroCents, CeilingEuroCents),
    RequiredEuroCents #> CeilingEuroCents.

condition_in_profile(Profile, Condition, Outcome) :-
    condition_outcome(Condition, Profile, Outcome).

condition_outcome(services, Profile, Outcome) :-
    implements(eu_dir_2014_24_art_58_2),
    key_state(Profile, services_procurement_procedure, ProcedureState),
    key_state(Profile, authorisation_or_membership_needed_in_country_of_origin, AuthorisationState),
    services_outcome(ProcedureState, AuthorisationState, Outcome).
condition_outcome(notice, Profile, Outcome) :-
    implements(eu_dir_2014_24_art_58_5),
    key_state(Profile, indicated_in_contract_notice_or_invitation, State),
    notice_outcome(State, Outcome).
condition_outcome(appropriate, Profile, Outcome) :-
    implements(eu_dir_2014_24_art_58_1),
    key_state(Profile, appropriate_to_ensure_capacity, State),
    judgement_outcome(State, appropriate_to_ensure_capacity, not_appropriate_to_ensure_capacity, Outcome).
condition_outcome(related, Profile, Outcome) :-
    implements(eu_dir_2014_24_art_58_1),
    key_state(Profile, related_and_proportionate_to_subject_matter, State),
    judgement_outcome(State, related_and_proportionate_to_subject_matter, not_related_and_proportionate_to_subject_matter, Outcome).
condition_outcome(turnover, Profile, Outcome) :-
    implements(eu_dir_2014_24_art_58_3),
    key_state(Profile, required_minimum_yearly_turnover_euro_cents, RequiredState),
    key_state(Profile, turnover_reference_value_euro_cents, ReferenceState),
    key_state(Profile, turnover_excess_duly_justified, JustifiedState),
    key_state(Profile, turnover_main_reasons_indicated, ReasonsState),
    turnover_position(RequiredState, ReferenceState, Position),
    turnover_outcome(Position, RequiredState, JustifiedState, ReasonsState, Outcome).
condition_outcome(ratio, Profile, Outcome) :-
    implements(eu_dir_2014_24_art_58_3),
    key_state(Profile, ratio_methods_and_criteria_specified, SpecifiedState),
    key_state(Profile, ratio_methods_and_criteria_transparent_objective_non_discriminatory, TransparentState),
    ratio_outcome(SpecifiedState, TransparentState, Outcome).

services_outcome(false, _, fails(outside_services_authorisation_rule)) :-
    implements(eu_dir_2014_24_art_58_2).
services_outcome(true, false, fails(outside_services_authorisation_rule)) :-
    implements(eu_dir_2014_24_art_58_2).
services_outcome(absent, false, fails(outside_services_authorisation_rule)) :-
    implements(eu_dir_2014_24_art_58_2).
services_outcome(true, true, holds) :-
    implements(eu_dir_2014_24_art_58_2).
services_outcome(true, absent, needs(authorisation_or_membership_needed_in_country_of_origin)) :-
    implements(eu_dir_2014_24_art_58_2).
services_outcome(absent, true, needs(services_procurement_procedure)) :-
    implements(eu_dir_2014_24_art_58_2).
services_outcome(absent, absent, needs(services_procurement_procedure)) :-
    implements(eu_dir_2014_24_art_58_2).

notice_outcome(true, holds) :-
    implements(eu_dir_2014_24_art_58_5).
notice_outcome(false, fails(not_indicated_in_contract_notice_or_invitation)) :-
    implements(eu_dir_2014_24_art_58_5).
notice_outcome(absent, needs(indicated_in_contract_notice_or_invitation)) :-
    implements(eu_dir_2014_24_art_58_5).

judgement_outcome(true, _, _, holds) :-
    implements(eu_dir_2014_24_art_58_1).
judgement_outcome(false, _, Basis, fails(Basis)) :-
    implements(eu_dir_2014_24_art_58_1).
judgement_outcome(absent, Key, _, needs(Key)) :-
    implements(eu_dir_2014_24_art_58_1).
judgement_outcome(unsure, Key, _, unsure(Key)) :-
    implements(eu_dir_2014_24_art_58_1).

turnover_outcome(within, _, _, _, holds) :-
    implements(eu_dir_2014_24_art_58_3).
turnover_outcome(over, _, JustifiedState, ReasonsState, Outcome) :-
    implements(eu_dir_2014_24_art_58_3),
    over_outcome(JustifiedState, ReasonsState, Outcome).
turnover_outcome(unknown, RequiredState, JustifiedState, ReasonsState, Outcome) :-
    implements(eu_dir_2014_24_art_58_3),
    justified_with_reasons(JustifiedState, ReasonsState, Both),
    unknown_outcome(Both, RequiredState, Outcome).

over_outcome(false, _, fails(turnover_excess_not_duly_justified)) :-
    implements(eu_dir_2014_24_art_58_3).
over_outcome(true, false, fails(turnover_main_reasons_not_indicated)) :-
    implements(eu_dir_2014_24_art_58_3).
over_outcome(unsure, false, fails(turnover_main_reasons_not_indicated)) :-
    implements(eu_dir_2014_24_art_58_3).
over_outcome(absent, false, fails(turnover_main_reasons_not_indicated)) :-
    implements(eu_dir_2014_24_art_58_3).
over_outcome(true, true, holds) :-
    implements(eu_dir_2014_24_art_58_3).
over_outcome(true, absent, needs(turnover_main_reasons_indicated)) :-
    implements(eu_dir_2014_24_art_58_3).
over_outcome(unsure, true, unsure(turnover_excess_duly_justified)) :-
    implements(eu_dir_2014_24_art_58_3).
over_outcome(unsure, absent, needs(turnover_main_reasons_indicated)) :-
    implements(eu_dir_2014_24_art_58_3).
over_outcome(absent, true, needs(turnover_excess_duly_justified)) :-
    implements(eu_dir_2014_24_art_58_3).
over_outcome(absent, absent, needs(turnover_excess_duly_justified)) :-
    implements(eu_dir_2014_24_art_58_3).

justified_with_reasons(true, true, true).
justified_with_reasons(true, ReasonsState, false) :-
    dif(ReasonsState, true).
justified_with_reasons(JustifiedState, _, false) :-
    dif(JustifiedState, true).

unknown_outcome(true, _, holds) :-
    implements(eu_dir_2014_24_art_58_3).
unknown_outcome(false, absent, needs(required_minimum_yearly_turnover_euro_cents)) :-
    implements(eu_dir_2014_24_art_58_3).
unknown_outcome(false, RequiredEuroCents, needs(turnover_reference_value_euro_cents)) :-
    implements(eu_dir_2014_24_art_58_3),
    integer(RequiredEuroCents).

ratio_outcome(false, _, fails(ratio_methods_and_criteria_not_specified)) :-
    implements(eu_dir_2014_24_art_58_3).
ratio_outcome(true, false, fails(ratio_methods_and_criteria_not_transparent_objective_non_discriminatory)) :-
    implements(eu_dir_2014_24_art_58_3).
ratio_outcome(absent, false, fails(ratio_methods_and_criteria_not_transparent_objective_non_discriminatory)) :-
    implements(eu_dir_2014_24_art_58_3).
ratio_outcome(true, true, holds) :-
    implements(eu_dir_2014_24_art_58_3).
ratio_outcome(true, unsure, unsure(ratio_methods_and_criteria_transparent_objective_non_discriminatory)) :-
    implements(eu_dir_2014_24_art_58_3).
ratio_outcome(true, absent, needs(ratio_methods_and_criteria_transparent_objective_non_discriminatory)) :-
    implements(eu_dir_2014_24_art_58_3).
ratio_outcome(absent, true, needs(ratio_methods_and_criteria_specified)) :-
    implements(eu_dir_2014_24_art_58_3).
ratio_outcome(absent, unsure, needs(ratio_methods_and_criteria_specified)) :-
    implements(eu_dir_2014_24_art_58_3).
ratio_outcome(absent, absent, needs(ratio_methods_and_criteria_specified)) :-
    implements(eu_dir_2014_24_art_58_3).

first_outcome(_, [], none).
first_outcome(Tag, [Outcome|Outcomes], Found) :-
    outcome_tag(Outcome, OutcomeTag, Argument),
    first_outcome_step(OutcomeTag, Tag, Argument, Outcomes, Found).

first_outcome_step(OutcomeTag, Tag, Argument, _, found(Argument)) :-
    OutcomeTag == Tag.
first_outcome_step(OutcomeTag, Tag, _, Outcomes, Found) :-
    OutcomeTag \== Tag,
    first_outcome(Tag, Outcomes, Found).

outcome_tag(holds, holds, none).
outcome_tag(fails(Basis), fails, Basis).
outcome_tag(needs(Key), needs, Key).
outcome_tag(unsure(Key), unsure, Key).

permission_raw(_, outside_paragraphs_2_to_4, final(not_permitted, criterion_outside_paragraphs_2_to_4)) :-
    implements(eu_dir_2014_24_art_58_1).
permission_raw(Profile, Kind, Raw) :-
    implements(eu_dir_2014_24_art_58_1),
    kind_conditions(Kind, Conditions),
    maplist(condition_in_profile(Profile), Conditions, Outcomes),
    first_outcome(fails, Outcomes, Failure),
    first_outcome(needs, Outcomes, Need),
    first_outcome(unsure, Outcomes, Doubt),
    permission_resolution(Failure, Need, Doubt, Raw).

permission_resolution(found(Basis), _, _, final(not_permitted, Basis)) :-
    implements(eu_dir_2014_24_art_58_1).
permission_resolution(none, found(Key), _, missing(Key)) :-
    implements(eu_dir_2014_24_art_58_1).
permission_resolution(none, none, found(Key), review(Key)) :-
    implements(eu_dir_2014_24_art_58_1).
permission_resolution(none, none, none, final(permitted, all_conditions_met)) :-
    implements(eu_dir_2014_24_art_58_1).

fulfilment_raw(Profile, Kind, Raw) :-
    implements(eu_dir_2014_24_art_58_1),
    key_state(Profile, operator_meets_requirement, MeetsState),
    paragraph_four_kind(Kind, ParagraphFour),
    key_state(Profile, conflicting_interests_established, ConflictState),
    fulfilment_route(MeetsState, ParagraphFour, ConflictState, Raw).

fulfilment_route(false, _, _, final(not_met, requirement_found_not_met)) :-
    implements(eu_dir_2014_24_art_58_1).
fulfilment_route(absent, _, _, missing(operator_meets_requirement)) :-
    implements(eu_dir_2014_24_art_58_1).
fulfilment_route(true, false, _, final(met, requirement_found_met)) :-
    implements(eu_dir_2014_24_art_58_1).
fulfilment_route(unsure, false, _, review(operator_meets_requirement)) :-
    implements(eu_dir_2014_24_art_58_1).
fulfilment_route(true, true, absent, missing(conflicting_interests_established)) :-
    implements(eu_dir_2014_24_art_58_4).
fulfilment_route(unsure, true, absent, missing(conflicting_interests_established)) :-
    implements(eu_dir_2014_24_art_58_4).
fulfilment_route(unsure, true, true, review(operator_meets_requirement)) :-
    implements(eu_dir_2014_24_art_58_4).
fulfilment_route(unsure, true, false, review(operator_meets_requirement)) :-
    implements(eu_dir_2014_24_art_58_4).
fulfilment_route(true, true, true, final(may_be_found_not_met, conflicting_interests_found)) :-
    implements(eu_dir_2014_24_art_58_4).
fulfilment_route(true, true, false, final(met, requirement_found_met)) :-
    implements(eu_dir_2014_24_art_58_4).

standing_raw(Profile, Kind, Raw) :-
    implements(eu_dir_2014_24_art_58_1),
    permission_raw(Profile, Kind, PermissionRaw),
    fulfilment_raw(Profile, Kind, FulfilmentRaw),
    standing_route(PermissionRaw, FulfilmentRaw, Raw).

standing_route(final(not_permitted, Basis), _, final(not_permitted, Basis)) :-
    implements(eu_dir_2014_24_art_58_1).
standing_route(missing(Key), _, missing(Key)) :-
    implements(eu_dir_2014_24_art_58_1).
standing_route(final(permitted, _), missing(Key), missing(Key)) :-
    implements(eu_dir_2014_24_art_58_1).
standing_route(review(_), missing(Key), missing(Key)) :-
    implements(eu_dir_2014_24_art_58_1).
standing_route(review(Key), final(_, _), review(Key)) :-
    implements(eu_dir_2014_24_art_58_1).
standing_route(review(Key), review(_), review(Key)) :-
    implements(eu_dir_2014_24_art_58_1).
standing_route(final(permitted, _), review(Key), review(Key)) :-
    implements(eu_dir_2014_24_art_58_1).
standing_route(final(permitted, _), final(Result, Basis), final(Result, Basis)) :-
    implements(eu_dir_2014_24_art_58_1).

query_raw(permission, Profile, Kind, Raw) :-
    permission_raw(Profile, Kind, Raw).
query_raw(fulfilment, Profile, Kind, Raw) :-
    fulfilment_raw(Profile, Kind, Raw).
query_raw(standing, Profile, Kind, Raw) :-
    standing_raw(Profile, Kind, Raw).

render(final(Result, Basis), _, Kind, _, Result, [Basis], Citations) :-
    kind_citations(Kind, Citations).
render(missing(Key), _, _, _, indeterminate([Key]), [], []).
render(review(Key), Query, Kind, Profile, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]), [], []) :-
    judgement_citation(Key, Kind, Citation),
    relied_pairs(Query, Kind, Profile, Pairs).

relied_pairs(Query, Kind, Profile, Pairs) :-
    query_keys(Query, Kind, Keys),
    judgement_keys(Judgements),
    findall(Key - Value, (member(Key, Keys), member(Key, Judgements), profile_get(Profile, Key, Value)), Pairs).

requirement_permission(Profile, Kind, Result, Basis, Citations) :-
    step_zero_problems(Profile, Kind, Problems),
    requirement_answer(Problems, permission, Profile, Kind, Result, Basis, Citations).

requirement_fulfilment(Profile, Kind, Result, Basis, Citations) :-
    step_zero_problems(Profile, Kind, Problems),
    requirement_answer(Problems, fulfilment, Profile, Kind, Result, Basis, Citations).

requirement_standing(Profile, Kind, Result, Basis, Citations) :-
    step_zero_problems(Profile, Kind, Problems),
    requirement_answer(Problems, standing, Profile, Kind, Result, Basis, Citations).

requirement_answer([Problem|Problems], _, _, _, input_problems([Problem|Problems]), [], []).
requirement_answer([], Query, Profile, Kind, Result, Basis, Citations) :-
    query_raw(Query, Profile, Kind, Raw),
    render(Raw, Query, Kind, Profile, Result, Basis, Citations).

step_zero_problems(Profile, Kind, Problems) :-
    selection_criteria_article_58_input_problems(Profile, ProfileProblems),
    kind_t(Kind, KindIsKnown),
    kind_problems(KindIsKnown, KindProblems),
    append(ProfileProblems, KindProblems, Problems).

kind_problems(true, []).
kind_problems(false, [wrong_type(kind)]).

template_t(Kind, Profile, true) :-
    Kind == kind,
    Profile == profile.
template_t(Kind, _, false) :-
    Kind \== kind.
template_t(Kind, Profile, false) :-
    Kind == kind,
    Profile \== profile.

requirements_list_t(Term, false) :-
    var(Term).
requirements_list_t(Term, true) :-
    Term == [].
requirements_list_t(Term, Truth) :-
    nonvar(Term),
    Term = [Element|Elements],
    requirement_term_t(Element, ElementTruth),
    requirements_list_t(Elements, RestTruth),
    truth_and(ElementTruth, RestTruth, Truth).
requirements_list_t(Term, false) :-
    nonvar(Term),
    Term \== [],
    Term \= [_|_].

requirement_term_t(Element, false) :-
    var(Element).
requirement_term_t(Element, Truth) :-
    nonvar(Element),
    Element = requirement(Kind, Profile),
    template_t(Kind, Profile, IsTemplate),
    template_kind_t(IsTemplate, Kind, Truth).
requirement_term_t(Element, false) :-
    nonvar(Element),
    Element \= requirement(_, _).

template_kind_t(true, _, true).
template_kind_t(false, Kind, Truth) :-
    kind_t(Kind, Truth).

truth_and(true, Truth, Truth).
truth_and(false, _, false).

requirements_problems(Requirements, Problems) :-
    requirements_list_t(Requirements, Truth),
    requirements_problems_for(Truth, Requirements, Problems).

requirements_problems_for(false, _, [wrong_type(requirements)]).
requirements_problems_for(true, Requirements, Problems) :-
    instance_problems(Requirements, 1, Problems).

instance_problems([], _, []).
instance_problems([requirement(Kind, Profile)|Requirements], Index, Problems) :-
    template_t(Kind, Profile, IsTemplate),
    template_problems(IsTemplate, Profile, Kind, InstanceProblems),
    NextIndex #= Index + 1,
    instance_problems(Requirements, NextIndex, LaterProblems),
    add_instance_problems(InstanceProblems, Index, LaterProblems, Problems).

template_problems(true, _, _, []).
template_problems(false, Profile, Kind, Problems) :-
    step_zero_problems(Profile, Kind, Problems).

add_instance_problems([], _, LaterProblems, LaterProblems).
add_instance_problems([Problem|Problems], Index, LaterProblems, [requirement_problems(Index, [Problem|Problems])|LaterProblems]).

numbered([], _, []).
numbered([requirement(Kind, Profile)|Requirements], Index, [entry(Index, Kind, Profile)|Entries]) :-
    NextIndex #= Index + 1,
    numbered(Requirements, NextIndex, Entries).

split_entries([], [], []).
split_entries([entry(Index, Kind, Profile)|Entries], Concrete, Templates) :-
    template_t(Kind, Profile, IsTemplate),
    split_entry(IsTemplate, entry(Index, Kind, Profile), Entries, Concrete, Templates).

split_entry(true, Entry, Entries, Concrete, [Entry|Templates]) :-
    split_entries(Entries, Concrete, Templates).
split_entry(false, Entry, Entries, [Entry|Concrete], Templates) :-
    split_entries(Entries, Concrete, Templates).

query_level(permission, permitted, 1) :-
    implements(eu_dir_2014_24_art_58_1).
query_level(permission, not_permitted, 2) :-
    implements(eu_dir_2014_24_art_58_1).
query_level(standing, met, 1) :-
    implements(eu_dir_2014_24_art_58_1).
query_level(standing, not_permitted, 2) :-
    implements(eu_dir_2014_24_art_58_1).
query_level(standing, may_be_found_not_met, 3) :-
    implements(eu_dir_2014_24_art_58_4).
query_level(standing, not_met, 4) :-
    implements(eu_dir_2014_24_art_58_1).

top_level(permission, 2) :-
    implements(eu_dir_2014_24_art_58_1).
top_level(standing, 4) :-
    implements(eu_dir_2014_24_art_58_1).

level_value(permission, 0, permitted) :-
    implements(eu_dir_2014_24_art_58_1).
level_value(permission, 1, permitted) :-
    implements(eu_dir_2014_24_art_58_1).
level_value(permission, 2, not_permitted) :-
    implements(eu_dir_2014_24_art_58_1).
level_value(standing, 0, qualified) :-
    implements(eu_dir_2014_24_art_58_1).
level_value(standing, 1, qualified) :-
    implements(eu_dir_2014_24_art_58_1).
level_value(standing, 2, depends_on_requirement_not_permitted) :-
    implements(eu_dir_2014_24_art_58_1).
level_value(standing, 3, may_be_found_not_qualified) :-
    implements(eu_dir_2014_24_art_58_4).
level_value(standing, 4, not_qualified) :-
    implements(eu_dir_2014_24_art_58_1).

instance_record(Query, entry(Index, Kind, Profile), instance(Index, Kind, Profile, Items, Table, Result, Citations)) :-
    open_items(Query, Kind, Profile, Items),
    completion_table(Query, Kind, Profile, Items, Table),
    query_raw(Query, Profile, Kind, Raw),
    render(Raw, Query, Kind, Profile, Result, _, Citations).

open_items(Query, Kind, Profile, Items) :-
    query_keys(Query, Kind, Keys),
    findall(Item, (member(Key, Keys), open_item(Profile, Key, Item)), Items).

open_item(Profile, Key, open(Key, absent, Domain)) :-
    profile_lacks(Profile, Key),
    item_domain(Profile, Key, Domain).
open_item(Profile, Key, open(Key, unsure, [true, false])) :-
    profile_get(Profile, Key, unsure).

item_domain(Profile, required_minimum_yearly_turnover_euro_cents, Domain) :-
    key_state(Profile, turnover_reference_value_euro_cents, ReferenceState),
    required_domain(ReferenceState, Domain).
item_domain(Profile, turnover_reference_value_euro_cents, Domain) :-
    key_state(Profile, required_minimum_yearly_turnover_euro_cents, RequiredState),
    reference_domain(RequiredState, Domain).
item_domain(_, Key, [true, false]) :-
    truth_key(Key).

required_domain(absent, [zero, first_positive, second_positive]).
required_domain(ReferenceEuroCents, [within, over]) :-
    integer(ReferenceEuroCents).

reference_domain(absent, [small, large]).
reference_domain(RequiredEuroCents, [any]) :-
    integer(RequiredEuroCents),
    RequiredEuroCents #= 0.
reference_domain(RequiredEuroCents, [over, within]) :-
    integer(RequiredEuroCents),
    RequiredEuroCents #> 0.

completion_table(Query, Kind, Profile, Items, Table) :-
    findall(Assignment - Level, completion_level(Query, Kind, Profile, Items, Assignment, Level), Table).

completion_level(Query, Kind, Profile, Items, Assignment, Level) :-
    maplist(item_choice, Items, Assignment),
    completed_profile(Profile, Assignment, Completed),
    query_raw(Query, Completed, Kind, final(Result, _)),
    query_level(Query, Result, Level).

item_choice(open(Key, _, Domain), Key - Value) :-
    member(Value, Domain).

completed_profile(Profile, Assignment, Completed) :-
    pairs_keys(Assignment, OpenKeys),
    findall(attribute(Key, Value), (member(attribute(Key, Value), Profile), not_member(Key, OpenKeys)), Kept),
    findall(attribute(Key, Value), (member(Key - Value, Assignment), truth_key(Key)), Assigned),
    concrete_turnover(Profile, Assignment, Concrete),
    append(Kept, Assigned, Partial),
    append(Partial, Concrete, Completed).

assigned_value(Assignment, Key, assigned(Value)) :-
    member(Key - Value, Assignment).
assigned_value(Assignment, Key, unassigned) :-
    pairs_keys(Assignment, Keys),
    not_member(Key, Keys).

concrete_turnover(Profile, Assignment, Attributes) :-
    assigned_value(Assignment, required_minimum_yearly_turnover_euro_cents, RequiredToken),
    assigned_value(Assignment, turnover_reference_value_euro_cents, ReferenceToken),
    key_state(Profile, required_minimum_yearly_turnover_euro_cents, RequiredState),
    key_state(Profile, turnover_reference_value_euro_cents, ReferenceState),
    turnover_pair(RequiredToken, ReferenceToken, RequiredState, ReferenceState, Attributes).

turnover_pair(unassigned, unassigned, _, _, []).
turnover_pair(assigned(Token), unassigned, _, ReferenceEuroCents, [attribute(required_minimum_yearly_turnover_euro_cents, RequiredEuroCents)]) :-
    required_from_token(Token, ReferenceEuroCents, RequiredEuroCents).
turnover_pair(unassigned, assigned(Token), RequiredEuroCents, _, [attribute(turnover_reference_value_euro_cents, ReferenceEuroCents)]) :-
    reference_from_token(Token, RequiredEuroCents, ReferenceEuroCents).
turnover_pair(assigned(RequiredToken), assigned(ReferenceToken), _, _, Attributes) :-
    joint_position(RequiredToken, ReferenceToken, Position),
    joint_pair(Position, Attributes).

required_from_token(within, _, 0).
required_from_token(over, ReferenceEuroCents, RequiredEuroCents) :-
    implements(eu_dir_2014_24_art_58_3),
    turnover_ceiling_euro_cents(ReferenceEuroCents, CeilingEuroCents),
    RequiredEuroCents #= CeilingEuroCents + 1.

reference_from_token(any, _, 0).
reference_from_token(over, _, 0).
reference_from_token(within, RequiredEuroCents, RequiredEuroCents).

joint_position(zero, _, within).
joint_position(first_positive, small, over).
joint_position(first_positive, large, within).
joint_position(second_positive, small, within).
joint_position(second_positive, large, over).

joint_pair(within, [attribute(required_minimum_yearly_turnover_euro_cents, 0), attribute(turnover_reference_value_euro_cents, 0)]).
joint_pair(over, [attribute(required_minimum_yearly_turnover_euro_cents, 1), attribute(turnover_reference_value_euro_cents, 0)]).

instance_index(instance(Index, _, _, _, _, _, _), Index).

instance_at(Instances, Index, Instance) :-
    member(Instance, Instances),
    instance_index(Instance, Index).

instance_rows(instance(Index, _, _, _, Table, _, _), Fixes, Rows) :-
    findall(Assignment - Level, (member(Assignment - Level, Table), fixes_hold(Fixes, Index, Assignment)), Rows).

fixes_hold([], _, _).
fixes_hold([fix(FixIndex, Key, Value)|Fixes], Index, Assignment) :-
    fix_holds(FixIndex, Index, Key, Value, Assignment),
    fixes_hold(Fixes, Index, Assignment).

fix_holds(FixIndex, Index, Key, Value, Assignment) :-
    FixIndex =:= Index,
    member(Key - Value, Assignment).
fix_holds(FixIndex, Index, _, _, _) :-
    FixIndex =\= Index.

others_floor(Instances, Index, Fixes, Floor) :-
    findall(Minimum, (member(Instance, Instances), instance_index(Instance, OtherIndex), OtherIndex =\= Index, instance_rows(Instance, Fixes, Rows), pairs_values(Rows, Levels), min_list(Levels, Minimum)), Minimums),
    max_list([0|Minimums], Floor).

matters_t(Instances, Index, Key, Fixes, Truth) :-
    instance_at(Instances, Index, Instance),
    instance_rows(Instance, Fixes, Rows),
    others_floor(Instances, Index, Fixes, Floor),
    findall(Rest - Level, (member(Assignment - Level, Rows), select(Key - _, Assignment, Rest)), Pairs),
    sort(Pairs, Sorted),
    group_pairs_by_key(Sorted, Groups),
    findall(Highest, (member(_ - Levels, Groups), Levels = [_, _|_], max_list(Levels, Highest), Highest > Floor), Hits),
    hits_truth(Hits, Truth).

hits_truth([], false).
hits_truth([_|_], true).

item_domain_of(Instances, Index, Key, Domain) :-
    instance_at(Instances, Index, instance(_, _, _, Items, _, _, _)),
    member(open(Key, _, Domain), Items).

behind_t(Instances, Index, Key, OtherIndex, OtherKey, Truth) :-
    item_domain_of(Instances, Index, Key, KeyDomain),
    item_domain_of(Instances, OtherIndex, OtherKey, OtherDomain),
    findall(KeyTruth, (member(OtherValue, OtherDomain), matters_t(Instances, Index, Key, [fix(OtherIndex, OtherKey, OtherValue)], KeyTruth)), KeyTruths),
    findall(OtherTruth, (member(KeyValue, KeyDomain), matters_t(Instances, OtherIndex, OtherKey, [fix(Index, Key, KeyValue)], OtherTruth)), OtherTruths),
    sort(KeyTruths, KeySet),
    sort(OtherTruths, OtherSet),
    behind_truth(KeySet, OtherSet, Truth).

behind_truth([false, true], [true], true).
behind_truth(KeySet, OtherSet, false) :-
    dif(KeySet - OtherSet, [false, true] - [true]).

unshadowed(Instances, Index, Key, Mattering) :-
    findall(Truth, (member(OtherIndex - OtherKey, Mattering), dif(Index - Key, OtherIndex - OtherKey), behind_t(Instances, Index, Key, OtherIndex, OtherKey, Truth)), Truths),
    not_member(true, Truths).

selection_permission_verdict(Requirements, Verdict, Deciding, Citations) :-
    requirements_problems(Requirements, Problems),
    verdict_answer(Problems, permission, Requirements, Verdict, Deciding, Citations).

selection_qualification_verdict(Requirements, Verdict, Deciding, Citations) :-
    requirements_problems(Requirements, Problems),
    verdict_answer(Problems, standing, Requirements, Verdict, Deciding, Citations).

verdict_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), no_requirement, []).
verdict_answer([], Query, Requirements, Verdict, Deciding, Citations) :-
    implements(eu_dir_2014_24_art_58_1),
    numbered(Requirements, 1, Entries),
    split_entries(Entries, Concrete, Templates),
    maplist(instance_record(Query), Concrete, Instances),
    level_bounds(Instances, Floor, Ceiling),
    template_route(Templates, Query, Instances, Floor, Ceiling, Verdict, Deciding, Citations).

template_route([], Query, Instances, Floor, Ceiling, Verdict, Deciding, Citations) :-
    verdict_route(Query, Instances, Floor, Ceiling, Verdict, Deciding, Citations).
template_route([entry(Index, Kind, _)|_], Query, Instances, Floor, _, Verdict, Deciding, Citations) :-
    top_level(Query, Top),
    template_open(Floor, Top, Query, Instances, Index, Kind, Verdict, Deciding, Citations).

template_open(Floor, Top, Query, Instances, _, _, Verdict, Deciding, Citations) :-
    Floor =:= Top,
    settled_verdict(Query, Instances, Floor, Verdict, Deciding, Citations).
template_open(Floor, Top, _, _, Index, Kind, indeterminate([kind]), requirement_at(Index, Kind), []) :-
    Floor < Top.

level_bounds(Instances, Floor, Ceiling) :-
    findall(Minimum - Maximum, (member(instance(_, _, _, _, Table, _, _), Instances), pairs_values(Table, Levels), min_list(Levels, Minimum), max_list(Levels, Maximum)), Bounds),
    pairs_keys(Bounds, Minimums),
    pairs_values(Bounds, Maximums),
    max_list([0|Minimums], Floor),
    max_list([0|Maximums], Ceiling).

verdict_route(Query, Instances, Floor, Ceiling, Verdict, Deciding, Citations) :-
    Floor =:= Ceiling,
    settled_verdict(Query, Instances, Floor, Verdict, Deciding, Citations).
verdict_route(Query, Instances, Floor, Ceiling, Verdict, Deciding, Citations) :-
    Floor < Ceiling,
    open_verdict(Query, Instances, Verdict, Deciding, Citations).

settled_verdict(Query, _, Level, Value, no_requirement, []) :-
    implements(eu_dir_2014_24_art_58_1),
    Level =< 1,
    level_value(Query, Level, Value).
settled_verdict(Query, Instances, Level, Value, requirement_at(Index, Kind), Citations) :-
    implements(eu_dir_2014_24_art_58_1),
    Level > 1,
    level_value(Query, Level, Value),
    findall(deciding(DecidingIndex, DecidingKind, DecidingCitations), (member(instance(DecidingIndex, DecidingKind, _, _, _, Result, DecidingCitations), Instances), query_level(Query, Result, ResultLevel), ResultLevel =:= Level), Decidings),
    first_deciding(Decidings, Index, Kind, Citations).

first_deciding([deciding(Index, Kind, Citations)|_], Index, Kind, Citations).

open_verdict(Query, Instances, Verdict, Deciding, Citations) :-
    findall(AbsentIndex - AbsentKey, (member(instance(AbsentIndex, _, _, AbsentItems, _, _, _), Instances), member(open(AbsentKey, absent, _), AbsentItems), matters_t(Instances, AbsentIndex, AbsentKey, [], true)), Mattering),
    findall(FreeIndex - FreeKey, (member(FreeIndex - FreeKey, Mattering), unshadowed(Instances, FreeIndex, FreeKey, Mattering)), Unshadowed),
    findall(DoubtIndex - DoubtKey, (member(instance(DoubtIndex, _, _, DoubtItems, _, _, _), Instances), member(open(DoubtKey, unsure, _), DoubtItems), matters_t(Instances, DoubtIndex, DoubtKey, [], true)), Doubts),
    open_route(Unshadowed, Mattering, Doubts, Query, Instances, Verdict, Deciding, Citations).

open_route([Index - Key|_], _, _, _, Instances, indeterminate([Key]), requirement_at(Index, Kind), []) :-
    instance_at(Instances, Index, instance(_, Kind, _, _, _, _, _)).
open_route([], [Index - Key|_], _, _, Instances, indeterminate([Key]), requirement_at(Index, Kind), []) :-
    instance_at(Instances, Index, instance(_, Kind, _, _, _, _, _)).
open_route([], [], [Index - Key|_], Query, Instances, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]), requirement_at(Index, Kind), []) :-
    instance_at(Instances, Index, instance(_, Kind, Profile, _, _, _, _)),
    judgement_citation(Key, Kind, Citation),
    relied_pairs(Query, Kind, Profile, Pairs).

selection_checklist(Requirements, Rows) :-
    requirements_problems(Requirements, Problems),
    checklist_rows(Problems, Requirements, Rows).

checklist_rows([Problem|Problems], _, input_problems([Problem|Problems])).
checklist_rows([], Requirements, Rows) :-
    numbered(Requirements, 1, Entries),
    maplist(checklist_row, Entries, Rows).

checklist_row(entry(Index, Kind, Profile), Row) :-
    template_t(Kind, Profile, IsTemplate),
    checklist_row_for(IsTemplate, Index, Kind, Profile, Row).

checklist_row_for(true, Index, Kind, _, row(Index, Kind, answer(indeterminate([kind]), [], []), answer(indeterminate([kind]), [], []), answer(indeterminate([kind]), [], []))).
checklist_row_for(false, Index, Kind, Profile, row(Index, Kind, answer(PermissionResult, PermissionBasis, PermissionCitations), answer(FulfilmentResult, FulfilmentBasis, FulfilmentCitations), answer(StandingResult, StandingBasis, StandingCitations))) :-
    requirement_permission(Profile, Kind, PermissionResult, PermissionBasis, PermissionCitations),
    requirement_fulfilment(Profile, Kind, FulfilmentResult, FulfilmentBasis, FulfilmentCitations),
    requirement_standing(Profile, Kind, StandingResult, StandingBasis, StandingCitations).

decide_selection_criteria_article_58(Requirements, selection_criteria_article_58_verdict(Verdict, Citations)) :-
    selection_qualification_verdict(Requirements, Verdict, _Deciding, Citations).

selection_criteria_article_58_status(Requirements, Status) :-
    decide_selection_criteria_article_58(Requirements, selection_criteria_article_58_verdict(Status, _Citations)).

selection_criteria_article_58_checklist(Requirements, Items) :-
    selection_checklist(Requirements, Rows),
    checklist_items(Rows, Items).

checklist_items(input_problems(Problems), [item(requirements, input_problems(Problems), [])]).
checklist_items(Rows, Items) :-
    clausal_is_list(Rows),
    maplist(row_item, Rows, Items).

row_item(row(Index, Kind, _, _, answer(Result, _, Citations)), item(requirement_at(Index, Kind), Result, Citations)).

selection_criteria_article_58_decision_resolvable(Requirements) :-
    decide_selection_criteria_article_58(Requirements, _Verdict).

test(outside_kind_is_not_permitted) :-
    requirement_permission([], outside_paragraphs_2_to_4, not_permitted, [criterion_outside_paragraphs_2_to_4], [cite(eu_dir_2014_24_art_58_1)]).
test(register_with_every_condition_is_permitted) :-
    requirement_permission([attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true)], professional_register, permitted, [all_conditions_met], _).
test(permission_has_one_answer) :-
    findall(Result - Basis - Citations, requirement_permission([attribute(indicated_in_contract_notice_or_invitation, true)], professional_register, Result, Basis, Citations), Answers),
    length(Answers, 1).
test(turnover_at_two_times_is_within_the_ceiling) :-
    requirement_permission([attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(required_minimum_yearly_turnover_euro_cents, 200), attribute(turnover_reference_value_euro_cents, 100)], minimum_yearly_turnover, permitted, [all_conditions_met], _).
test(turnover_over_the_ceiling_not_justified) :-
    requirement_permission([attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(required_minimum_yearly_turnover_euro_cents, 201), attribute(turnover_reference_value_euro_cents, 100), attribute(turnover_excess_duly_justified, false)], minimum_yearly_turnover, not_permitted, [turnover_excess_not_duly_justified], _).
test(missing_reference_value_is_asked) :-
    requirement_permission([attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(required_minimum_yearly_turnover_euro_cents, 201)], minimum_yearly_turnover, indeterminate([turnover_reference_value_euro_cents]), [], []).
test(unsure_appropriateness_is_referred) :-
    requirement_permission([attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, unsure), attribute(related_and_proportionate_to_subject_matter, true)], professional_register, needs_legal_review(open_textured(appropriate_to_ensure_capacity, cite(eu_dir_2014_24_art_58_1)), [inputs_relied_on([appropriate_to_ensure_capacity - unsure, related_and_proportionate_to_subject_matter - true])]), [], []).
test(conflict_of_interests_may_be_found_not_met) :-
    requirement_fulfilment([attribute(operator_meets_requirement, true), attribute(conflicting_interests_established, true)], experience_references, may_be_found_not_met, [conflicting_interests_found], _).
test(an_unknown_kind_is_an_input_problem) :-
    requirement_permission([], unknown_kind_of_requirement, input_problems([wrong_type(kind)]), [], []).
test(an_empty_list_is_permitted) :-
    selection_permission_verdict([], permitted, no_requirement, []).
test(an_empty_list_is_qualified) :-
    selection_qualification_verdict([], qualified, no_requirement, []).
test(a_requirement_not_met_disqualifies) :-
    selection_qualification_verdict([requirement(professional_register, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(operator_meets_requirement, false)])], not_qualified, requirement_at(1, professional_register), _).
test(a_later_notice_fact_is_asked_first) :-
    selection_permission_verdict([requirement(minimum_yearly_turnover, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(required_minimum_yearly_turnover_euro_cents, 300), attribute(turnover_excess_duly_justified, unsure), attribute(turnover_main_reasons_indicated, true)]), requirement(professional_register, [attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true)])], indeterminate([indicated_in_contract_notice_or_invitation]), requirement_at(2, professional_register), []).
test(a_bad_requirements_argument) :-
    selection_permission_verdict(not_a_list, input_problems([wrong_type(requirements)]), no_requirement, []).
test(a_well_formed_requirement_term_gets_a_row) :-
    selection_checklist([requirement(professional_register, [])], [row(1, professional_register, answer(indeterminate([indicated_in_contract_notice_or_invitation]), [], []), answer(indeterminate([operator_meets_requirement]), [], []), answer(indeterminate([indicated_in_contract_notice_or_invitation]), [], []))]).
test(a_well_formed_requirement_list_gets_a_verdict) :-
    selection_permission_verdict([requirement(professional_register, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true)])], permitted, no_requirement, []).
test(an_unknown_kind_in_the_list_is_a_bad_requirements_argument) :-
    selection_checklist([requirement(unknown_kind_of_requirement, [])], input_problems([wrong_type(requirements)])).
test(the_type_template_written_literally_gets_a_row) :-
    selection_checklist([requirement(kind, profile)], [row(1, kind, answer(indeterminate([kind]), [], []), answer(indeterminate([kind]), [], []), answer(indeterminate([kind]), [], []))]).
test(the_type_template_asks_for_its_kind) :-
    findall(Verdict - Deciding - Citations, selection_permission_verdict([requirement(kind, profile)], Verdict, Deciding, Citations), Answers),
    Answers == [indeterminate([kind]) - requirement_at(1, kind) - []].
test(the_type_template_waits_behind_a_settled_not_met) :-
    selection_qualification_verdict([requirement(professional_register, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(operator_meets_requirement, false)]), requirement(kind, profile)], not_qualified, requirement_at(1, professional_register), _).
test(a_bad_profile_in_the_list_is_an_instance_problem) :-
    selection_checklist([requirement(professional_register, not_a_profile)], input_problems([requirement_problems(1, [wrong_type(profile)])])).
test(an_empty_checklist) :-
    selection_checklist([], []).

test(register_with_every_condition_is_not_refused, fail) :-
    requirement_permission([attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true)], professional_register, not_permitted, _, _).
test(a_well_formed_requirement_term_is_not_a_bad_requirements_argument, fail) :-
    selection_checklist([requirement(professional_register, [])], input_problems([wrong_type(requirements)])).
test(an_unknown_kind_in_the_list_is_an_instance_problem, fail) :-
    selection_checklist([requirement(unknown_kind_of_requirement, [])], input_problems([requirement_problems(1, _)])).
test(the_type_template_written_literally_is_not_an_input_problem, fail) :-
    selection_checklist([requirement(kind, profile)], input_problems(_)).
