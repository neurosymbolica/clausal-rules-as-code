% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_tlpt_kernel, [dora_tlpt_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

dora_tlpt_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [financial_entity_is_article_16_1_entity, financial_entity_is_microenterprise, dora_entity_type, credit_institution_is_or_is_part_of_g_sii_or_o_sii, payment_transactions_total_value_eur_first_preceding_calendar_year, payment_transactions_total_value_eur_second_preceding_calendar_year, outstanding_electronic_money_eur_first_preceding_calendar_year, outstanding_electronic_money_eur_second_preceding_calendar_year, trading_venue_has_electronic_trading_system, trading_venue_has_highest_national_turnover_share_in_both_preceding_years, trading_venue_union_turnover_share_exceeds_5_percent_in_both_preceding_years, insurance_undertaking_activities, gross_written_premium_eur, technical_provisions_eur, total_assets_share_of_member_state_insurance_sector_basis_points, identified_by_tlpt_authority_as_required_to_perform_tlpt, tlpt_frequency_changed_by_competent_authority, tlpt_tester_kind, testers_are_of_highest_suitability_and_reputability, testers_possess_capabilities_and_demonstrate_specific_expertise, testers_are_certified_by_accreditation_body_in_member_state, testers_adhere_to_formal_codes_of_conduct_or_ethical_frameworks, testers_provided_independent_assurance_or_audit_report, testers_are_duly_and_fully_covered_by_professional_indemnity_insurances, use_of_internal_testers_approved_by_authority, competent_authority_verified_resources_and_avoidance_of_conflicts_of_interest, threat_intelligence_provider_is_external_to_financial_entity, contracts_with_external_testers_require_sound_management_of_tlpt_results, contracts_with_external_testers_require_that_processing_of_tlpt_results_creates_no_risks],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(financial_entity_is_article_16_1_entity, boolean).
key_type(financial_entity_is_microenterprise, boolean).
key_type(dora_entity_type, enum([credit_institution, institution_exempted_pursuant_to_directive_2013_36, payment_institution, exempted_payment_institution, account_information_service_provider, electronic_money_institution, exempted_electronic_money_institution, investment_firm, crypto_asset_service_provider, issuer_of_asset_referenced_tokens, central_securities_depository, central_counterparty, trading_venue, trade_repository, manager_of_alternative_investment_funds, management_company, data_reporting_service_provider, insurance_undertaking, reinsurance_undertaking, insurance_intermediary, reinsurance_intermediary, ancillary_insurance_intermediary, institution_for_occupational_retirement_provision, credit_rating_agency, administrator_of_critical_benchmarks, crowdfunding_service_provider, securitisation_repository, ict_third_party_service_provider, none_of_the_listed_types])).
key_type(credit_institution_is_or_is_part_of_g_sii_or_o_sii, boolean).
key_type(payment_transactions_total_value_eur_first_preceding_calendar_year, non_negative_integer).
key_type(payment_transactions_total_value_eur_second_preceding_calendar_year, non_negative_integer).
key_type(outstanding_electronic_money_eur_first_preceding_calendar_year, non_negative_integer).
key_type(outstanding_electronic_money_eur_second_preceding_calendar_year, non_negative_integer).
key_type(trading_venue_has_electronic_trading_system, boolean).
key_type(trading_venue_has_highest_national_turnover_share_in_both_preceding_years, boolean).
key_type(trading_venue_union_turnover_share_exceeds_5_percent_in_both_preceding_years, boolean).
key_type(insurance_undertaking_activities, enum([life_only, life_and_non_life, non_life_only])).
key_type(gross_written_premium_eur, non_negative_integer).
key_type(technical_provisions_eur, non_negative_integer).
key_type(total_assets_share_of_member_state_insurance_sector_basis_points, non_negative_integer).
key_type(identified_by_tlpt_authority_as_required_to_perform_tlpt, boolean).
key_type(tlpt_frequency_changed_by_competent_authority, boolean).
key_type(tlpt_tester_kind, enum([external_testers, internal_testers])).
key_type(testers_are_of_highest_suitability_and_reputability, judgement).
key_type(testers_possess_capabilities_and_demonstrate_specific_expertise, judgement).
key_type(testers_are_certified_by_accreditation_body_in_member_state, boolean).
key_type(testers_adhere_to_formal_codes_of_conduct_or_ethical_frameworks, boolean).
key_type(testers_provided_independent_assurance_or_audit_report, boolean).
key_type(testers_are_duly_and_fully_covered_by_professional_indemnity_insurances, judgement).
key_type(use_of_internal_testers_approved_by_authority, boolean).
key_type(competent_authority_verified_resources_and_avoidance_of_conflicts_of_interest, boolean).
key_type(threat_intelligence_provider_is_external_to_financial_entity, boolean).
key_type(contracts_with_external_testers_require_sound_management_of_tlpt_results, judgement).
key_type(contracts_with_external_testers_require_that_processing_of_tlpt_results_creates_no_risks, judgement).

attribute_list_t(Term, false) :-
    var(Term).
attribute_list_t(Term, true) :-
    Term == [].
attribute_list_t(Term, T) :-
    nonvar(Term),
    Term = [Element|Elements],
    attribute_t(Element, ElementIsAttribute),
    attribute_list_t(Elements, ElementsAreAttributes),
    truth_and(ElementIsAttribute, ElementsAreAttributes, T).
attribute_list_t(Term, false) :-
    nonvar(Term),
    Term \== [],
    Term \= [_|_].

attribute_t(Element, false) :-
    var(Element).
attribute_t(Element, true) :-
    nonvar(Element),
    Element = attribute(_, _).
attribute_t(Element, false) :-
    nonvar(Element),
    Element \= attribute(_, _).

unknown_keys([], _, []).
unknown_keys([attribute(Key, _)|Elements], Known, Problems) :-
    known_t(Key, Known, IsKnown),
    name_unknown_key(IsKnown, Key, Known, Elements, Problems).

known_t(_, [], false).
known_t(Key, [Known|_], true) :-
    Known == Key.
known_t(Key, [Known|Knowns], T) :-
    Known \== Key,
    known_t(Key, Knowns, T).

name_unknown_key(true, _, Known, Elements, Problems) :-
    unknown_keys(Elements, Known, Problems).
name_unknown_key(false, Key, Known, Elements, [unknown_key(Key)|Problems]) :-
    unknown_keys(Elements, [Key|Known], Problems).

key_problems([], _, Problems, Problems).
key_problems([Key|Keys], Profile, LaterProblems, Problems) :-
    key_type(Key, Type),
    key_occurrences(Profile, Key, Occurrences),
    key_problems(Keys, Profile, LaterProblems, KeyProblems),
    name_key_problem(Occurrences, Key, Type, Profile, KeyProblems, Problems).

key_occurrences([], _, none).
key_occurrences([attribute(ElementKey, _)|Elements], Key, Occurrences) :-
    ElementKey == Key,
    key_occurrences(Elements, Key, RestOccurrences),
    one_more_occurrence(RestOccurrences, Occurrences).
key_occurrences([attribute(ElementKey, _)|Elements], Key, Occurrences) :-
    ElementKey \== Key,
    key_occurrences(Elements, Key, Occurrences).

one_more_occurrence(none, one).
one_more_occurrence(one, many).
one_more_occurrence(many, many).

name_key_problem(none, _, _, _, Problems, Problems).
name_key_problem(many, Key, _, _, Problems, [duplicate_key(Key)|Problems]).
name_key_problem(one, Key, Type, Profile, KeyProblems, Problems) :-
    values_in_type_t(Profile, Key, Type, InType),
    name_wrong_type(InType, Key, KeyProblems, Problems).

name_wrong_type(true, _, Problems, Problems).
name_wrong_type(false, Key, Problems, [wrong_type(Key)|Problems]).

values_in_type_t([], _, _, true).
values_in_type_t([attribute(ElementKey, Value)|Elements], Key, Type, T) :-
    ElementKey == Key,
    value_in_type_t(Type, Value, ValueInType),
    values_in_type_t(Elements, Key, Type, RestInType),
    truth_and(ValueInType, RestInType, T).
values_in_type_t([attribute(ElementKey, _)|Elements], Key, Type, T) :-
    ElementKey \== Key,
    values_in_type_t(Elements, Key, Type, T).

value_in_type_t(Type, Value, T) :-
    term_variables(Value, Variables),
    ground_value_in_type_t(Variables, Type, Value, T).

ground_value_in_type_t([_|_], _, _, false).
ground_value_in_type_t([], Type, Value, T) :-
    in_type_t(Type, Value, T).

in_type_t(judgement, Value, T) :-
    in_type_t(one_of([boolean, enum([unsure])]), Value, T).
in_type_t(boolean, Value, T) :-
    memberd_t(Value, [true, false], T).
in_type_t(enum(Values), Value, T) :-
    memberd_t(Value, Values, T).
in_type_t(one_of(Types), Value, T) :-
    in_some_type_t(Types, Value, T).
in_type_t(non_negative_integer, Value, T) :-
    non_negative_integer_t(Value, T).

truth_and(true, T, T).
truth_and(false, _, false).

in_some_type_t([], _, false).
in_some_type_t([Type|Types], Value, T) :-
    in_type_t(Type, Value, InType),
    in_some_type_t(Types, Value, InAnother),
    truth_or(InType, InAnother, T).

truth_or(true, _, true).
truth_or(false, T, T).

integer_t(Value, true) :-
    integer(Value).
integer_t(Value, false) :-
    float(Value).
integer_t(Value, false) :-
    atom(Value).
integer_t(Value, false) :-
    compound(Value).

non_negative_integer_t(Value, T) :-
    integer_t(Value, IsInteger),
    not_below_zero_t(IsInteger, Value, T).

not_below_zero_t(false, _, false).
not_below_zero_t(true, Value, true) :-
    Value >= 0.
not_below_zero_t(true, Value, false) :-
    Value < 0.

test(an_empty_profile_has_no_problem) :-
    dora_tlpt_input_problems([], Problems),
    Problems == [].
test(a_well_formed_profile_has_no_problem) :-
    dora_tlpt_input_problems([attribute(dora_entity_type, credit_institution), attribute(gross_written_premium_eur, 1500000001), attribute(testers_are_of_highest_suitability_and_reputability, unsure)], Problems),
    Problems == [].
test(a_float_figure_is_wrong_type) :-
    FloatPremium is float(1500000000),
    dora_tlpt_input_problems([attribute(gross_written_premium_eur, FloatPremium)], Problems),
    Problems == [wrong_type(gross_written_premium_eur)].
test(a_negative_figure_is_wrong_type) :-
    dora_tlpt_input_problems([attribute(technical_provisions_eur, -1)], Problems),
    Problems == [wrong_type(technical_provisions_eur)].
test(unsure_for_a_crisp_key_is_wrong_type) :-
    dora_tlpt_input_problems([attribute(financial_entity_is_microenterprise, unsure)], Problems),
    Problems == [wrong_type(financial_entity_is_microenterprise)].
test(a_duplicate_key_is_named_once_and_never_wrong_type) :-
    dora_tlpt_input_problems([attribute(tlpt_tester_kind, external_testers), attribute(tlpt_tester_kind, bad_value)], Problems),
    Problems == [duplicate_key(tlpt_tester_kind)].
test(unknown_keys_come_after_typed_problems) :-
    dora_tlpt_input_problems([attribute(foreign_key, 1), attribute(dora_entity_type, bank)], Problems),
    Problems == [wrong_type(dora_entity_type), unknown_key(foreign_key)].
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    dora_tlpt_input_problems(profile_term, Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_wrong_type_profile) :-
    dora_tlpt_input_problems([attribute(dora_entity_type, trading_venue)|_], Problems),
    Problems == [wrong_type(profile)].
test(the_input_check_has_one_solution) :-
    findall(Problems, dora_tlpt_input_problems([attribute(foreign_key, 1)], Problems), Solutions),
    Solutions == [[unknown_key(foreign_key)]].
