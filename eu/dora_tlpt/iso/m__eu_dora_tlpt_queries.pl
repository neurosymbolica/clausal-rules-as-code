% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_tlpt_queries, [dora_tlpt_profile_keys/1, dora_tlpt_what_if/4, dora_tlpt_compliance_check/3, not_listed_for_tlpt/0, complete/0, incomplete/0, none_outstanding/0, excluded_from_tlpt/1, listed_for_tlpt/1, no_tlpt_duty/1, tlpt_required/1, required/1, outstanding/1, indeterminate/1, needs_legal_review/2, open_textured/2, input_problems/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_tlpt_kernel, [dora_tlpt_input_problems/2]).
:- use_module(m__eu_dora_tlpt_citations, [implements/1]).
:- use_module(m__eu_dora_tlpt_dora_tlpt, [dora_tlpt_status/2, tlpt_tester_requirements_complete/3]).

dora_tlpt_profile_keys([financial_entity_is_article_16_1_entity, financial_entity_is_microenterprise, dora_entity_type, credit_institution_is_or_is_part_of_g_sii_or_o_sii, payment_transactions_total_value_eur_first_preceding_calendar_year, payment_transactions_total_value_eur_second_preceding_calendar_year, outstanding_electronic_money_eur_first_preceding_calendar_year, outstanding_electronic_money_eur_second_preceding_calendar_year, trading_venue_has_electronic_trading_system, trading_venue_has_highest_national_turnover_share_in_both_preceding_years, trading_venue_union_turnover_share_exceeds_5_percent_in_both_preceding_years, insurance_undertaking_activities, gross_written_premium_eur, technical_provisions_eur, total_assets_share_of_member_state_insurance_sector_basis_points, identified_by_tlpt_authority_as_required_to_perform_tlpt, tlpt_frequency_changed_by_competent_authority, tlpt_tester_kind, testers_are_of_highest_suitability_and_reputability, testers_possess_capabilities_and_demonstrate_specific_expertise, testers_are_certified_by_accreditation_body_in_member_state, testers_adhere_to_formal_codes_of_conduct_or_ethical_frameworks, testers_provided_independent_assurance_or_audit_report, testers_are_duly_and_fully_covered_by_professional_indemnity_insurances, use_of_internal_testers_approved_by_authority, competent_authority_verified_resources_and_avoidance_of_conflicts_of_interest, threat_intelligence_provider_is_external_to_financial_entity, contracts_with_external_testers_require_sound_management_of_tlpt_results, contracts_with_external_testers_require_that_processing_of_tlpt_results_creates_no_risks]).

not_listed_for_tlpt.

complete.

incomplete.

none_outstanding.

excluded_from_tlpt(article_16_1_entity).
excluded_from_tlpt(microenterprise).

listed_for_tlpt(point_a).
listed_for_tlpt(point_b).
listed_for_tlpt(point_c).
listed_for_tlpt(point_d).
listed_for_tlpt(point_e).
listed_for_tlpt(point_f).
listed_for_tlpt(point_g).

no_tlpt_duty(article_16_1_entity).
no_tlpt_duty(microenterprise).
no_tlpt_duty(not_identified).

tlpt_required(at_least_every_three_years).
tlpt_required(frequency_set_by_competent_authority).

required([_|_]).

outstanding([_|_]).

indeterminate([_]).

needs_legal_review(open_textured(_, cite(_)), [inputs_relied_on(_)|_]).

open_textured(_, cite(_)).

input_problems([_|_]).

dora_tlpt_what_if(Profile, _OverriddenKey, _NewValue, input_problems([Problem|Problems])) :-
    dora_tlpt_input_problems(Profile, [Problem|Problems]).
dora_tlpt_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    dora_tlpt_input_problems(Profile, []),
    without_key(Profile, OverriddenKey, Remaining),
    append(Remaining, [attribute(OverriddenKey, NewValue)], Hypothesis),
    dora_tlpt_status(Hypothesis, NewStatus).

without_key([], _, []).
without_key([attribute(ElementKey, _)|Elements], OverriddenKey, Remaining) :-
    ElementKey == OverriddenKey,
    without_key(Elements, OverriddenKey, Remaining).
without_key([attribute(ElementKey, Value)|Elements], OverriddenKey, [attribute(ElementKey, Value)|Remaining]) :-
    ElementKey \== OverriddenKey,
    without_key(Elements, OverriddenKey, Remaining).

dora_tlpt_compliance_check(Profile, Action, Verdict) :-
    Action == use_testers_for_tlpt,
    tlpt_tester_requirements_complete(Profile, Result, _Citations),
    testers_verdict(Result, Verdict).
dora_tlpt_compliance_check(Profile, Action, Verdict) :-
    Action == omit_tlpt,
    dora_tlpt_status(Profile, Status),
    omission_verdict(Status, Verdict).
dora_tlpt_compliance_check(_, Action, input_problems([unknown_key(Action)])) :-
    Action \== use_testers_for_tlpt,
    Action \== omit_tlpt.

testers_verdict(complete, permitted) :-
    implements(eu_reg_2022_2554_art_27_1).
testers_verdict(incomplete, not_permitted) :-
    implements(eu_reg_2022_2554_art_27_1).
testers_verdict(indeterminate(MissingKeys), indeterminate(MissingKeys)).
testers_verdict(needs_legal_review(Reason, Context), needs_legal_review(Reason, Context)).
testers_verdict(input_problems(Problems), input_problems(Problems)).

omission_verdict(no_tlpt_duty(_), permitted) :-
    implements(eu_reg_2022_2554_art_26_1).
omission_verdict(tlpt_required(_), not_permitted) :-
    implements(eu_reg_2022_2554_art_26_1).
omission_verdict(indeterminate(MissingKeys), indeterminate(MissingKeys)).
omission_verdict(input_problems(Problems), input_problems(Problems)).

test(what_if_withdrawn_identification_removes_the_duty) :-
    dora_tlpt_what_if([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false), attribute(identified_by_tlpt_authority_as_required_to_perform_tlpt, true), attribute(tlpt_frequency_changed_by_competent_authority, false)], identified_by_tlpt_authority_as_required_to_perform_tlpt, false, Status),
    Status == no_tlpt_duty(not_identified).
test(an_unknown_action_is_an_input_problem) :-
    dora_tlpt_compliance_check([], sell_shares, Verdict),
    Verdict == input_problems([unknown_key(sell_shares)]).
test(omitting_tlpt_without_duty_is_permitted) :-
    dora_tlpt_compliance_check([attribute(financial_entity_is_article_16_1_entity, true)], omit_tlpt, Verdict),
    Verdict == permitted.
test(the_point_constructor_names_seven_points) :-
    findall(Point, listed_for_tlpt(Point), Points),
    length(Points, 7).
