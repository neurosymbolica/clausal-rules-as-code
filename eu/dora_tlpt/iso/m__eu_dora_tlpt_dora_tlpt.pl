% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_tlpt_dora_tlpt, [decide_dora_tlpt/2, dora_tlpt_status/2, dora_tlpt_checklist/2, dora_tlpt_decision_resolvable/1, dora_tlpt_status_values/1, tlpt_identification_basis/3, tlpt_duty/3, tlpt_tester_requirements_required/3, tlpt_tester_requirements_complete/3, tlpt_tester_requirements_outstanding/3]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [tfilter/3]).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__eu_dora_tlpt_kernel, [dora_tlpt_input_problems/2]).
:- use_module(m__eu_dora_tlpt_citations, [implements/1]).

dora_tlpt_status_values([no_tlpt_duty(article_16_1_entity), no_tlpt_duty(microenterprise), no_tlpt_duty(not_identified), tlpt_required(at_least_every_three_years), tlpt_required(frequency_set_by_competent_authority)]).

listed_point(credit_institution, point_a, [credit_institution_is_or_is_part_of_g_sii_or_o_sii], cite(eu_reg_2025_1190_art_2_2_a)).
listed_point(payment_institution, point_b, [payment_transactions_total_value_eur_first_preceding_calendar_year, payment_transactions_total_value_eur_second_preceding_calendar_year], cite(eu_reg_2025_1190_art_2_2_b)).
listed_point(electronic_money_institution, point_c, [payment_transactions_total_value_eur_first_preceding_calendar_year, payment_transactions_total_value_eur_second_preceding_calendar_year, outstanding_electronic_money_eur_first_preceding_calendar_year, outstanding_electronic_money_eur_second_preceding_calendar_year], cite(eu_reg_2025_1190_art_2_2_c)).
listed_point(central_securities_depository, point_d, [], cite(eu_reg_2025_1190_art_2_2_d)).
listed_point(central_counterparty, point_e, [], cite(eu_reg_2025_1190_art_2_2_e)).
listed_point(trading_venue, point_f, [trading_venue_has_electronic_trading_system, trading_venue_has_highest_national_turnover_share_in_both_preceding_years, trading_venue_union_turnover_share_exceeds_5_percent_in_both_preceding_years], cite(eu_reg_2025_1190_art_2_2_f)).
listed_point(insurance_undertaking, point_g, [insurance_undertaking_activities, gross_written_premium_eur, technical_provisions_eur, total_assets_share_of_member_state_insurance_sector_basis_points], cite(eu_reg_2025_1190_art_2_2_g)).
listed_point(reinsurance_undertaking, point_g, [gross_written_premium_eur, technical_provisions_eur, total_assets_share_of_member_state_insurance_sector_basis_points], cite(eu_reg_2025_1190_art_2_2_g)).

tester_duty(use_testers_of_highest_suitability_and_reputability, single, [testers_are_of_highest_suitability_and_reputability], both_kinds, cite(eu_reg_2022_2554_art_27_1_a), cite(eu_reg_2022_2554_art_27_1)).
tester_duty(use_testers_with_capabilities_and_specific_expertise, single, [testers_possess_capabilities_and_demonstrate_specific_expertise], both_kinds, cite(eu_reg_2022_2554_art_27_1_b), cite(eu_reg_2022_2554_art_27_1)).
tester_duty(use_testers_certified_or_adhering_to_codes_of_conduct, either, [testers_are_certified_by_accreditation_body_in_member_state, testers_adhere_to_formal_codes_of_conduct_or_ethical_frameworks], both_kinds, cite(eu_reg_2022_2554_art_27_1_c), cite(eu_reg_2022_2554_art_27_1)).
tester_duty(use_testers_providing_independent_assurance_or_audit_report, single, [testers_provided_independent_assurance_or_audit_report], both_kinds, cite(eu_reg_2022_2554_art_27_1_d), cite(eu_reg_2022_2554_art_27_1)).
tester_duty(use_testers_covered_by_professional_indemnity_insurances, single, [testers_are_duly_and_fully_covered_by_professional_indemnity_insurances], both_kinds, cite(eu_reg_2022_2554_art_27_1_e), cite(eu_reg_2022_2554_art_27_1)).
tester_duty(obtain_approval_for_use_of_internal_testers, single, [use_of_internal_testers_approved_by_authority], internal_testers_only, cite(eu_reg_2022_2554_art_27_2_a), cite(eu_reg_2022_2554_art_27_2)).
tester_duty(have_resources_and_conflicts_of_interest_verified_by_competent_authority, single, [competent_authority_verified_resources_and_avoidance_of_conflicts_of_interest], internal_testers_only, cite(eu_reg_2022_2554_art_27_2_b), cite(eu_reg_2022_2554_art_27_2)).
tester_duty(use_external_threat_intelligence_provider, single, [threat_intelligence_provider_is_external_to_financial_entity], internal_testers_only, cite(eu_reg_2022_2554_art_27_2_c), cite(eu_reg_2022_2554_art_27_2)).
tester_duty(ensure_contracts_with_external_testers_protect_tlpt_results, all, [contracts_with_external_testers_require_sound_management_of_tlpt_results, contracts_with_external_testers_require_that_processing_of_tlpt_results_creates_no_risks], external_testers_only, cite(eu_reg_2022_2554_art_27_3), cite(eu_reg_2022_2554_art_27_3)).

tester_duty_order([use_testers_of_highest_suitability_and_reputability, use_testers_with_capabilities_and_specific_expertise, use_testers_certified_or_adhering_to_codes_of_conduct, use_testers_providing_independent_assurance_or_audit_report, use_testers_covered_by_professional_indemnity_insurances, obtain_approval_for_use_of_internal_testers, have_resources_and_conflicts_of_interest_verified_by_competent_authority, use_external_threat_intelligence_provider, ensure_contracts_with_external_testers_protect_tlpt_results]).

tester_keys([tlpt_tester_kind, testers_are_of_highest_suitability_and_reputability, testers_possess_capabilities_and_demonstrate_specific_expertise, testers_are_certified_by_accreditation_body_in_member_state, testers_adhere_to_formal_codes_of_conduct_or_ethical_frameworks, testers_provided_independent_assurance_or_audit_report, testers_are_duly_and_fully_covered_by_professional_indemnity_insurances, use_of_internal_testers_approved_by_authority, competent_authority_verified_resources_and_avoidance_of_conflicts_of_interest, threat_intelligence_provider_is_external_to_financial_entity, contracts_with_external_testers_require_sound_management_of_tlpt_results, contracts_with_external_testers_require_that_processing_of_tlpt_results_creates_no_risks]).

referral(testers_are_of_highest_suitability_and_reputability, cite(eu_reg_2022_2554_art_27_1_a)).
referral(testers_possess_capabilities_and_demonstrate_specific_expertise, cite(eu_reg_2022_2554_art_27_1_b)).
referral(testers_are_duly_and_fully_covered_by_professional_indemnity_insurances, cite(eu_reg_2022_2554_art_27_1_e)).
referral(contracts_with_external_testers_require_sound_management_of_tlpt_results, cite(eu_reg_2022_2554_art_27_3)).
referral(contracts_with_external_testers_require_that_processing_of_tlpt_results_creates_no_risks, cite(eu_reg_2022_2554_art_27_3)).

key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, value(Value)) :-
    profile_get(Profile, Key, Value).

key_absent_t(Profile, Key, Truth) :-
    key_state(Profile, Key, State),
    state_absent_t(State, Truth).

state_absent_t(absent, true).
state_absent_t(value(_), false).

key_unsure_t(Profile, Key, Truth) :-
    key_state(Profile, Key, State),
    state_unsure_t(State, Truth).

state_unsure_t(absent, false).
state_unsure_t(value(Value), Truth) :-
    memberd_t(Value, [unsure], Truth).

either_truth(true, _, true).
either_truth(false, Truth, Truth).

both_truth(true, Truth, Truth).
both_truth(false, _, false).

truth_not(true, false).
truth_not(false, true).

singleton_t([_], true).
singleton_t([_, _|_], false).

named_key([Key|_], _, Key).
named_key([], [Key|_], Key).

payment_value_exceeds_t(Value, true) :-
    implements(eu_reg_2025_1190_art_2_2_b),
    Value #> 150000000000.
payment_value_exceeds_t(Value, false) :-
    implements(eu_reg_2025_1190_art_2_2_b),
    Value #< 150000000001.

electronic_money_exceeds_t(Value, true) :-
    implements(eu_reg_2025_1190_art_2_2_c),
    Value #> 40000000000.
electronic_money_exceeds_t(Value, false) :-
    implements(eu_reg_2025_1190_art_2_2_c),
    Value #< 40000000001.

subset_premium_exceeds_t(Value, true) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    Value #> 1500000000.
subset_premium_exceeds_t(Value, false) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    Value #< 1500000001.

subset_provisions_exceed_t(Value, true) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    Value #> 10000000000.
subset_provisions_exceed_t(Value, false) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    Value #< 10000000001.

subset_share_exceeds_t(Value, true) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    Value #> 350.
subset_share_exceeds_t(Value, false) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    Value #< 351.

second_list_premium_exceeds_t(Value, true) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    Value #> 3000000000.
second_list_premium_exceeds_t(Value, false) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    Value #< 3000000001.

second_list_provisions_exceed_t(Value, true) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    Value #> 30000000000.
second_list_provisions_exceed_t(Value, false) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    Value #< 30000000001.

second_list_share_exceeds_t(Value, true) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    Value #> 1000.
second_list_share_exceeds_t(Value, false) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    Value #< 1001.

point_key_domain(credit_institution_is_or_is_part_of_g_sii_or_o_sii, [true, false]).
point_key_domain(payment_transactions_total_value_eur_first_preceding_calendar_year, [0, Above]) :-
    implements(eu_reg_2025_1190_art_2_2_b),
    Above #= 150000000000 + 1.
point_key_domain(payment_transactions_total_value_eur_second_preceding_calendar_year, [0, Above]) :-
    implements(eu_reg_2025_1190_art_2_2_b),
    Above #= 150000000000 + 1.
point_key_domain(outstanding_electronic_money_eur_first_preceding_calendar_year, [0, Above]) :-
    implements(eu_reg_2025_1190_art_2_2_c),
    Above #= 40000000000 + 1.
point_key_domain(outstanding_electronic_money_eur_second_preceding_calendar_year, [0, Above]) :-
    implements(eu_reg_2025_1190_art_2_2_c),
    Above #= 40000000000 + 1.
point_key_domain(trading_venue_has_electronic_trading_system, [true, false]).
point_key_domain(trading_venue_has_highest_national_turnover_share_in_both_preceding_years, [true, false]).
point_key_domain(trading_venue_union_turnover_share_exceeds_5_percent_in_both_preceding_years, [true, false]).
point_key_domain(insurance_undertaking_activities, [life_only, life_and_non_life, non_life_only]).
point_key_domain(gross_written_premium_eur, [0, AboveSubset, AboveSecondList]) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    AboveSubset #= 1500000000 + 1,
    AboveSecondList #= 3000000000 + 1.
point_key_domain(technical_provisions_eur, [0, AboveSubset, AboveSecondList]) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    AboveSubset #= 10000000000 + 1,
    AboveSecondList #= 30000000000 + 1.
point_key_domain(total_assets_share_of_member_state_insurance_sector_basis_points, [0, AboveSubset, AboveSecondList]) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    AboveSubset #= 350 + 1,
    AboveSecondList #= 1000 + 1.

assigned(Assignment, Key, Value) :-
    member(Key - Value, Assignment).

point_met_t(credit_institution, Assignment, Truth) :-
    implements(eu_reg_2025_1190_art_2_2_a),
    assigned(Assignment, credit_institution_is_or_is_part_of_g_sii_or_o_sii, Truth).
point_met_t(payment_institution, Assignment, Truth) :-
    implements(eu_reg_2025_1190_art_2_2_b),
    assigned(Assignment, payment_transactions_total_value_eur_first_preceding_calendar_year, FirstPayment),
    assigned(Assignment, payment_transactions_total_value_eur_second_preceding_calendar_year, SecondPayment),
    payment_value_exceeds_t(FirstPayment, FirstExceeds),
    payment_value_exceeds_t(SecondPayment, SecondExceeds),
    both_truth(FirstExceeds, SecondExceeds, Truth).
point_met_t(electronic_money_institution, Assignment, Truth) :-
    implements(eu_reg_2025_1190_art_2_2_c),
    assigned(Assignment, payment_transactions_total_value_eur_first_preceding_calendar_year, FirstPayment),
    assigned(Assignment, payment_transactions_total_value_eur_second_preceding_calendar_year, SecondPayment),
    assigned(Assignment, outstanding_electronic_money_eur_first_preceding_calendar_year, FirstMoney),
    assigned(Assignment, outstanding_electronic_money_eur_second_preceding_calendar_year, SecondMoney),
    payment_value_exceeds_t(FirstPayment, FirstPaymentExceeds),
    electronic_money_exceeds_t(FirstMoney, FirstMoneyExceeds),
    either_truth(FirstPaymentExceeds, FirstMoneyExceeds, FirstYear),
    payment_value_exceeds_t(SecondPayment, SecondPaymentExceeds),
    electronic_money_exceeds_t(SecondMoney, SecondMoneyExceeds),
    either_truth(SecondPaymentExceeds, SecondMoneyExceeds, SecondYear),
    both_truth(FirstYear, SecondYear, Truth).
point_met_t(central_securities_depository, _, true) :-
    implements(eu_reg_2025_1190_art_2_2_d).
point_met_t(central_counterparty, _, true) :-
    implements(eu_reg_2025_1190_art_2_2_e).
point_met_t(trading_venue, Assignment, Truth) :-
    implements(eu_reg_2025_1190_art_2_2_f),
    assigned(Assignment, trading_venue_has_electronic_trading_system, Electronic),
    assigned(Assignment, trading_venue_has_highest_national_turnover_share_in_both_preceding_years, National),
    assigned(Assignment, trading_venue_union_turnover_share_exceeds_5_percent_in_both_preceding_years, Union),
    either_truth(National, Union, Share),
    both_truth(Electronic, Share, Truth).
point_met_t(insurance_undertaking, Assignment, Truth) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    assigned(Assignment, insurance_undertaking_activities, Activities),
    assigned(Assignment, gross_written_premium_eur, Premium),
    assigned(Assignment, technical_provisions_eur, Provisions),
    assigned(Assignment, total_assets_share_of_member_state_insurance_sector_basis_points, Share),
    subset_core_t(Premium, Provisions, Core),
    life_assets_condition_t(Activities, Share, Third),
    both_truth(Core, Third, Subset),
    second_list_t(Premium, Provisions, Share, SecondList),
    both_truth(Subset, SecondList, Truth).
point_met_t(reinsurance_undertaking, Assignment, Truth) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    assigned(Assignment, gross_written_premium_eur, Premium),
    assigned(Assignment, technical_provisions_eur, Provisions),
    assigned(Assignment, total_assets_share_of_member_state_insurance_sector_basis_points, Share),
    subset_core_t(Premium, Provisions, Subset),
    second_list_t(Premium, Provisions, Share, SecondList),
    both_truth(Subset, SecondList, Truth).

subset_core_t(Premium, Provisions, Truth) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    subset_premium_exceeds_t(Premium, PremiumExceeds),
    subset_provisions_exceed_t(Provisions, ProvisionsExceed),
    both_truth(PremiumExceeds, ProvisionsExceed, Truth).

life_assets_condition_t(life_only, Share, Truth) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    subset_share_exceeds_t(Share, Truth).
life_assets_condition_t(life_and_non_life, Share, Truth) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    subset_share_exceeds_t(Share, Truth).
life_assets_condition_t(non_life_only, _, true) :-
    implements(eu_reg_2025_1190_art_2_2_g).

second_list_t(Premium, Provisions, Share, Truth) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    second_list_premium_exceeds_t(Premium, PremiumExceeds),
    second_list_provisions_exceed_t(Provisions, ProvisionsExceed),
    second_list_share_exceeds_t(Share, ShareExceeds),
    either_truth(PremiumExceeds, ProvisionsExceed, FirstTwo),
    either_truth(FirstTwo, ShareExceeds, Truth).

listed_type_t(Type, Truth) :-
    findall(Listed, listed_point(Listed, _, _, _), ListedTypes),
    memberd_t(Type, ListedTypes, Truth).

point_choices(Profile, Keys, Choices) :-
    maplist(point_key_choice(Profile), Keys, Choices).

point_key_choice(Profile, Key, Key - Values) :-
    key_state(Profile, Key, State),
    point_state_choices(State, Key, Values).

point_state_choices(absent, Key, Values) :-
    point_key_domain(Key, Values).
point_state_choices(value(Value), _, [Value]).

choose_pair(Key - Values, Key - Value) :-
    member(Value, Values).

choose_other(Excluded, Key - Values, Key - Value) :-
    Key \== Excluded,
    member(Value, Values).
choose_other(Excluded, Key - _, Key - slot) :-
    Key == Excluded.

fill_pair(Value, Key - slot, Key - Value).
fill_pair(_, Key - Value, Key - Value) :-
    dif(Value, slot).

fix_choice(Fixed, Value, Key - _, Key - [Value]) :-
    Key == Fixed.
fix_choice(Fixed, _, Key - Values, Key - Values) :-
    Key \== Fixed.

point_outcomes(Type, Choices, Outcomes) :-
    findall(Met, (maplist(choose_pair, Choices, Assignment), point_met_t(Type, Assignment, Met)), Mets),
    sort(Mets, Outcomes).

point_can_change_t(Type, Choices, Key, Truth) :-
    member(Key - Domain, Choices),
    findall(Flag, (maplist(choose_other(Key), Choices, Partial), point_change_flag(Type, Domain, Partial, Flag)), Flags),
    memberd_t(true, Flags, Truth).

point_change_flag(Type, Domain, Partial, Flag) :-
    findall(Met, (member(Value, Domain), maplist(fill_pair(Value), Partial, Assignment), point_met_t(Type, Assignment, Met)), Mets),
    sort(Mets, Distinct),
    singleton_t(Distinct, Single),
    truth_not(Single, Flag).

point_decides_alone_t(Type, Choices, Key, Truth) :-
    member(Key - Domain, Choices),
    findall(Flag, (member(Value, Domain), maplist(fix_choice(Key, Value), Choices, Fixed), point_outcomes(Type, Fixed, Outcomes), singleton_t(Outcomes, Flag)), Flags),
    memberd_t(true, Flags, Truth).

tlpt_identification_basis(Profile, input_problems([Problem|Problems]), []) :-
    dora_tlpt_input_problems(Profile, [Problem|Problems]).
tlpt_identification_basis(Profile, Result, Citations) :-
    dora_tlpt_input_problems(Profile, []),
    key_state(Profile, financial_entity_is_article_16_1_entity, State),
    identification_after_article_16(State, Profile, Result, Citations).

identification_after_article_16(value(true), _, excluded_from_tlpt(article_16_1_entity), [cite(eu_reg_2022_2554_art_26_1)]) :-
    implements(eu_reg_2022_2554_art_26_1).
identification_after_article_16(absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []).
identification_after_article_16(value(false), Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_26_1),
    key_state(Profile, financial_entity_is_microenterprise, State),
    identification_after_microenterprise(State, Profile, Result, Citations).

identification_after_microenterprise(value(true), _, excluded_from_tlpt(microenterprise), [cite(eu_reg_2022_2554_art_26_1)]) :-
    implements(eu_reg_2022_2554_art_26_1).
identification_after_microenterprise(absent, _, indeterminate([financial_entity_is_microenterprise]), []).
identification_after_microenterprise(value(false), Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_26_1),
    key_state(Profile, dora_entity_type, State),
    identification_by_type(State, Profile, Result, Citations).

identification_by_type(absent, _, indeterminate([dora_entity_type]), []).
identification_by_type(value(Type), Profile, Result, Citations) :-
    listed_type_t(Type, Listed),
    identification_by_listing(Listed, Type, Profile, Result, Citations).

identification_by_listing(false, _, _, not_listed_for_tlpt, [cite(eu_reg_2022_2554_art_26_8), cite(eu_reg_2025_1190_art_2_1), cite(eu_reg_2025_1190_art_2_2)]) :-
    implements(eu_reg_2025_1190_art_2_2).
identification_by_listing(true, Type, Profile, Result, Citations) :-
    implements(eu_reg_2025_1190_art_2_2),
    listed_point(Type, Point, Keys, PointCitation),
    point_choices(Profile, Keys, Choices),
    point_outcomes(Type, Choices, Outcomes),
    point_answer(Outcomes, Type, Point, PointCitation, Profile, Keys, Choices, Result, Citations).

point_answer([true], _, Point, PointCitation, _, _, _, listed_for_tlpt(Point), [cite(eu_reg_2025_1190_art_2_2), PointCitation]) :-
    implements(eu_reg_2025_1190_art_2_2).
point_answer([false], _, _, _, _, _, _, not_listed_for_tlpt, [cite(eu_reg_2022_2554_art_26_8), cite(eu_reg_2025_1190_art_2_1), cite(eu_reg_2025_1190_art_2_2)]) :-
    implements(eu_reg_2025_1190_art_2_2).
point_answer([false, true], Type, _, _, Profile, Keys, Choices, indeterminate([Key]), []) :-
    tfilter(key_absent_t(Profile), Keys, Absent),
    tfilter(point_can_change_t(Type, Choices), Absent, Candidates),
    tfilter(point_decides_alone_t(Type, Choices), Candidates, Alone),
    named_key(Alone, Candidates, Key).

tlpt_duty(Profile, input_problems([Problem|Problems]), []) :-
    dora_tlpt_input_problems(Profile, [Problem|Problems]).
tlpt_duty(Profile, Result, Citations) :-
    dora_tlpt_input_problems(Profile, []),
    key_state(Profile, financial_entity_is_article_16_1_entity, State),
    duty_after_article_16(State, Profile, Result, Citations).

duty_after_article_16(value(true), _, no_tlpt_duty(article_16_1_entity), [cite(eu_reg_2022_2554_art_26_1)]) :-
    implements(eu_reg_2022_2554_art_26_1).
duty_after_article_16(absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []).
duty_after_article_16(value(false), Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_26_1),
    key_state(Profile, financial_entity_is_microenterprise, State),
    duty_after_microenterprise(State, Profile, Result, Citations).

duty_after_microenterprise(value(true), _, no_tlpt_duty(microenterprise), [cite(eu_reg_2022_2554_art_26_1)]) :-
    implements(eu_reg_2022_2554_art_26_1).
duty_after_microenterprise(absent, _, indeterminate([financial_entity_is_microenterprise]), []).
duty_after_microenterprise(value(false), Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_26_1),
    key_state(Profile, identified_by_tlpt_authority_as_required_to_perform_tlpt, State),
    duty_after_identification(State, Profile, Result, Citations).

duty_after_identification(value(false), _, no_tlpt_duty(not_identified), [cite(eu_reg_2022_2554_art_26_1), cite(eu_reg_2022_2554_art_26_8)]) :-
    implements(eu_reg_2022_2554_art_26_8).
duty_after_identification(absent, _, indeterminate([identified_by_tlpt_authority_as_required_to_perform_tlpt]), []).
duty_after_identification(value(true), Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_26_8),
    key_state(Profile, tlpt_frequency_changed_by_competent_authority, State),
    duty_frequency(State, Result, Citations).

duty_frequency(absent, indeterminate([tlpt_frequency_changed_by_competent_authority]), []).
duty_frequency(value(true), tlpt_required(frequency_set_by_competent_authority), [cite(eu_reg_2022_2554_art_26_1), cite(eu_reg_2022_2554_art_26_8)]) :-
    implements(eu_reg_2022_2554_art_26_1).
duty_frequency(value(false), tlpt_required(at_least_every_three_years), [cite(eu_reg_2022_2554_art_26_1), cite(eu_reg_2022_2554_art_26_8)]) :-
    implements(eu_reg_2022_2554_art_26_1).

tester_table(Profile, Table) :-
    tester_keys(Keys),
    maplist(tester_key_choice(Profile), Keys, Table).

tester_key_choice(Profile, Key, Key - Values) :-
    key_state(Profile, Key, State),
    tester_possibilities(State, Key, Values).

tester_possibilities(absent, Key, Values) :-
    tester_domain(Key, Values).
tester_possibilities(value(unsure), _, [true, false]).
tester_possibilities(value(Value), _, [Value]) :-
    dif(Value, unsure).

tester_domain(tlpt_tester_kind, [external_testers, internal_testers]).
tester_domain(Key, [true, false]) :-
    dif(Key, tlpt_tester_kind).

table_values(Table, Key, Values) :-
    member(Key - Values, Table).

choose_value(Table, Key, Value) :-
    table_values(Table, Key, Values),
    member(Value, Values).

override_table(Table, Key, Value, Fixed) :-
    maplist(fix_choice(Key, Value), Table, Fixed).

truth_state(true, met).
truth_state(false, failed).

duty_state(single, [Value], State) :-
    implements(eu_reg_2022_2554_art_27_1),
    truth_state(Value, State).
duty_state(either, [Certified, Codes], State) :-
    implements(eu_reg_2022_2554_art_27_1_c),
    either_truth(Certified, Codes, Truth),
    truth_state(Truth, State).
duty_state(all, [Management, Processing], State) :-
    implements(eu_reg_2022_2554_art_27_3),
    both_truth(Management, Processing, Truth),
    truth_state(Truth, State).

duty_applies_t(Duty, Kind, Truth) :-
    tester_duty(Duty, _, _, Scope, _, _),
    scope_applies_t(Scope, Kind, Truth).

scope_applies_t(both_kinds, _, true) :-
    implements(eu_reg_2022_2554_art_27_2).
scope_applies_t(internal_testers_only, internal_testers, true) :-
    implements(eu_reg_2022_2554_art_27_2).
scope_applies_t(internal_testers_only, external_testers, false) :-
    implements(eu_reg_2022_2554_art_27_2).
scope_applies_t(external_testers_only, external_testers, true) :-
    implements(eu_reg_2022_2554_art_27_3).
scope_applies_t(external_testers_only, internal_testers, false) :-
    implements(eu_reg_2022_2554_art_27_3).

reach_map(Table, Reach) :-
    tester_duty_order(Duties),
    maplist(duty_reach_pair(Table), Duties, Reach).

duty_reach_pair(Table, Duty, Duty - States) :-
    tester_duty(Duty, Combination, Keys, _, _, _),
    findall(State, (maplist(choose_value(Table), Keys, Values), duty_state(Combination, Values, State)), Found),
    sort(Found, States).

key_duty(Key, Duty) :-
    tester_duty(Duty, _, Keys, _, _, _),
    member(Key, Keys).

slot_value(_, Key, Other, slot) :-
    Other == Key.
slot_value(Table, Key, Other, Value) :-
    Other \== Key,
    choose_value(Table, Other, Value).

fill_slot(Value, slot, Value).
fill_slot(_, Value, Value) :-
    dif(Value, slot).

states_differ(met, failed, true).
states_differ(failed, met, true).
states_differ(met, met, false).
states_differ(failed, failed, false).

key_sensitive_t(Table, Duty, Key, Truth) :-
    tester_duty(Duty, Combination, Keys, _, _, _),
    findall(Flag, (maplist(slot_value(Table, Key), Keys, Slots), maplist(fill_slot(true), Slots, ValuesTrue), maplist(fill_slot(false), Slots, ValuesFalse), duty_state(Combination, ValuesTrue, StateTrue), duty_state(Combination, ValuesFalse, StateFalse), states_differ(StateTrue, StateFalse, Flag)), Flags),
    memberd_t(true, Flags, Truth).

applicable_failable_t(true, States, Truth) :-
    memberd_t(failed, States, Truth).
applicable_failable_t(false, _, false).

applicable_meetable_t(true, States, Truth) :-
    memberd_t(met, States, Truth).
applicable_meetable_t(false, _, true).

applicable_singleton_t(true, [_], true).
applicable_singleton_t(true, [_, _|_], false).
applicable_singleton_t(false, _, true).

scope_all_meetable_t(Reach, Scope, Truth) :-
    findall(Flag, (member(Duty - States, Reach), tester_duty(Duty, _, _, Scope, _, _), memberd_t(met, States, Flag)), Flags),
    memberd_t(false, Flags, Blocked),
    truth_not(Blocked, Truth).

scope_any_failable_t(Reach, Scope, Truth) :-
    findall(Flag, (member(Duty - States, Reach), tester_duty(Duty, _, _, Scope, _, _), memberd_t(failed, States, Flag)), Flags),
    memberd_t(true, Flags, Truth).

unsure_keys(Profile, Unsure) :-
    tester_keys(Keys),
    tfilter(key_unsure_t(Profile), Keys, Unsure).

absent_tester_keys(Profile, Absent) :-
    tester_keys(Keys),
    tfilter(key_absent_t(Profile), Keys, Absent).

tester_pairs(Profile, Pairs) :-
    tester_keys(Keys),
    findall(Key - Value, (member(Key, Keys), key_state(Profile, Key, value(Value))), Pairs).

tlpt_tester_requirements_required(Profile, input_problems([Problem|Problems]), []) :-
    dora_tlpt_input_problems(Profile, [Problem|Problems]).
tlpt_tester_requirements_required(Profile, Result, Citations) :-
    dora_tlpt_input_problems(Profile, []),
    key_state(Profile, tlpt_tester_kind, State),
    required_answer(State, Result, Citations).

required_answer(absent, indeterminate([tlpt_tester_kind]), []).
required_answer(value(external_testers), required([use_testers_of_highest_suitability_and_reputability, use_testers_with_capabilities_and_specific_expertise, use_testers_certified_or_adhering_to_codes_of_conduct, use_testers_providing_independent_assurance_or_audit_report, use_testers_covered_by_professional_indemnity_insurances, ensure_contracts_with_external_testers_protect_tlpt_results]), [cite(eu_reg_2022_2554_art_27_1), cite(eu_reg_2022_2554_art_27_1_a), cite(eu_reg_2022_2554_art_27_1_b), cite(eu_reg_2022_2554_art_27_1_c), cite(eu_reg_2022_2554_art_27_1_d), cite(eu_reg_2022_2554_art_27_1_e), cite(eu_reg_2022_2554_art_27_3)]) :-
    implements(eu_reg_2022_2554_art_27_3).
required_answer(value(internal_testers), required([use_testers_of_highest_suitability_and_reputability, use_testers_with_capabilities_and_specific_expertise, use_testers_certified_or_adhering_to_codes_of_conduct, use_testers_providing_independent_assurance_or_audit_report, use_testers_covered_by_professional_indemnity_insurances, obtain_approval_for_use_of_internal_testers, have_resources_and_conflicts_of_interest_verified_by_competent_authority, use_external_threat_intelligence_provider]), [cite(eu_reg_2022_2554_art_27_1), cite(eu_reg_2022_2554_art_27_1_a), cite(eu_reg_2022_2554_art_27_1_b), cite(eu_reg_2022_2554_art_27_1_c), cite(eu_reg_2022_2554_art_27_1_d), cite(eu_reg_2022_2554_art_27_1_e), cite(eu_reg_2022_2554_art_27_2), cite(eu_reg_2022_2554_art_27_2_a), cite(eu_reg_2022_2554_art_27_2_b), cite(eu_reg_2022_2554_art_27_2_c)]) :-
    implements(eu_reg_2022_2554_art_27_2).

tlpt_tester_requirements_complete(Profile, input_problems([Problem|Problems]), []) :-
    dora_tlpt_input_problems(Profile, [Problem|Problems]).
tlpt_tester_requirements_complete(Profile, Result, Citations) :-
    dora_tlpt_input_problems(Profile, []),
    tester_table(Profile, Table),
    complete_outcomes(Table, Outcomes),
    complete_answer(Outcomes, Profile, Table, Result, Citations).

complete_outcomes(Table, Outcomes) :-
    reach_map(Table, Reach),
    table_values(Table, tlpt_tester_kind, Kinds),
    findall(Outcome, (member(Kind, Kinds), kind_complete_outcome(Kind, Reach, Outcome)), Found),
    sort(Found, Outcomes).

kind_complete_outcome(Kind, Reach, incomplete) :-
    kind_can_fail_t(Kind, Reach, true).
kind_complete_outcome(Kind, Reach, complete) :-
    kind_can_complete_t(Kind, Reach, true).

kind_can_fail_t(Kind, Reach, Truth) :-
    findall(Flag, (member(Duty - States, Reach), duty_applies_t(Duty, Kind, Applies), applicable_failable_t(Applies, States, Flag)), Flags),
    memberd_t(true, Flags, Truth).

kind_can_complete_t(Kind, Reach, Truth) :-
    findall(Flag, (member(Duty - States, Reach), duty_applies_t(Duty, Kind, Applies), applicable_meetable_t(Applies, States, Flag)), Flags),
    memberd_t(false, Flags, Blocked),
    truth_not(Blocked, Truth).

complete_answer([complete], _, _, complete, [cite(eu_reg_2022_2554_art_27_1), cite(eu_reg_2022_2554_art_27_2), cite(eu_reg_2022_2554_art_27_3)]) :-
    implements(eu_reg_2022_2554_art_27_1).
complete_answer([incomplete], _, _, incomplete, [cite(eu_reg_2022_2554_art_27_1), cite(eu_reg_2022_2554_art_27_2), cite(eu_reg_2022_2554_art_27_3)]) :-
    implements(eu_reg_2022_2554_art_27_1).
complete_answer([complete, incomplete], Profile, Table, Result, []) :-
    absent_tester_keys(Profile, Absent),
    tfilter(complete_can_change_t(Table), Absent, Candidates),
    complete_open_answer(Candidates, Profile, Table, Result).

complete_open_answer([Candidate|Candidates], _, Table, indeterminate([Key])) :-
    tfilter(complete_decides_alone_t(Table), [Candidate|Candidates], Alone),
    named_key(Alone, [Candidate|Candidates], Key).
complete_open_answer([], Profile, Table, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)])) :-
    unsure_keys(Profile, Unsure),
    tfilter(complete_can_change_t(Table), Unsure, [Key|_]),
    referral(Key, Citation),
    tester_pairs(Profile, Pairs).

complete_can_change_t(Table, tlpt_tester_kind, Truth) :-
    implements(eu_reg_2022_2554_art_27_2),
    reach_map(Table, Reach),
    scope_all_meetable_t(Reach, both_kinds, ParagraphOneMeetable),
    scope_all_meetable_t(Reach, external_testers_only, ContractMeetable),
    scope_any_failable_t(Reach, internal_testers_only, InternalFailable),
    scope_all_meetable_t(Reach, internal_testers_only, InternalMeetable),
    scope_any_failable_t(Reach, external_testers_only, ContractFailable),
    both_truth(ContractMeetable, InternalFailable, ExternalOnlyComplete),
    both_truth(InternalMeetable, ContractFailable, InternalOnlyComplete),
    either_truth(ExternalOnlyComplete, InternalOnlyComplete, KindsDiffer),
    both_truth(ParagraphOneMeetable, KindsDiffer, Truth).
complete_can_change_t(Table, Key, Truth) :-
    dif(Key, tlpt_tester_kind),
    key_duty(Key, Duty),
    reach_map(Table, Reach),
    table_values(Table, tlpt_tester_kind, Kinds),
    key_sensitive_t(Table, Duty, Key, Sensitive),
    findall(Flag, (member(Kind, Kinds), duty_applies_t(Duty, Kind, true), others_meetable_t(Reach, Duty, Kind, Flag)), Flags),
    memberd_t(true, Flags, Possible),
    both_truth(Sensitive, Possible, Truth).

others_meetable_t(Reach, Duty, Kind, Truth) :-
    findall(Flag, (member(Other - States, Reach), dif(Other, Duty), duty_applies_t(Other, Kind, Applies), applicable_meetable_t(Applies, States, Flag)), Flags),
    memberd_t(false, Flags, Blocked),
    truth_not(Blocked, Truth).

complete_decides_alone_t(Table, Key, Truth) :-
    tester_domain(Key, Domain),
    findall(Flag, (member(Value, Domain), override_table(Table, Key, Value, Fixed), complete_outcomes(Fixed, Outcomes), singleton_t(Outcomes, Flag)), Flags),
    memberd_t(true, Flags, Truth).

tlpt_tester_requirements_outstanding(Profile, input_problems([Problem|Problems]), []) :-
    dora_tlpt_input_problems(Profile, [Problem|Problems]).
tlpt_tester_requirements_outstanding(Profile, Result, Citations) :-
    dora_tlpt_input_problems(Profile, []),
    tester_table(Profile, Table),
    outstanding_state(Table, State),
    outstanding_answer(State, Profile, Table, Result, Citations).

outstanding_state(Table, State) :-
    reach_map(Table, Reach),
    table_values(Table, tlpt_tester_kind, Kinds),
    findall(Flag, (member(Kind, Kinds), kind_determined_t(Kind, Reach, Flag)), Flags),
    memberd_t(false, Flags, AnyOpen),
    findall(Failed, (member(Kind, Kinds), kind_failed_duties(Kind, Reach, Failed)), Lists),
    sort(Lists, Distinct),
    outstanding_state_from(AnyOpen, Distinct, State).

kind_determined_t(Kind, Reach, Truth) :-
    findall(Flag, (member(Duty - States, Reach), duty_applies_t(Duty, Kind, Applies), applicable_singleton_t(Applies, States, Flag)), Flags),
    memberd_t(false, Flags, Blocked),
    truth_not(Blocked, Truth).

kind_failed_duties(Kind, Reach, Failed) :-
    findall(Duty, (member(Duty - [failed], Reach), duty_applies_t(Duty, Kind, true)), Failed).

outstanding_state_from(false, [Failed], final(Failed)).
outstanding_state_from(false, [_, _|_], open).
outstanding_state_from(true, _, open).

outstanding_answer(final([]), _, _, none_outstanding, [cite(eu_reg_2022_2554_art_27_1), cite(eu_reg_2022_2554_art_27_2), cite(eu_reg_2022_2554_art_27_3)]) :-
    implements(eu_reg_2022_2554_art_27_1).
outstanding_answer(final([Duty|Duties]), _, _, outstanding([Duty|Duties]), Citations) :-
    implements(eu_reg_2022_2554_art_27_1),
    duty_citations([Duty|Duties], Citations).
outstanding_answer(open, Profile, Table, Result, []) :-
    absent_tester_keys(Profile, Absent),
    tfilter(outstanding_can_change_t(Table), Absent, Candidates),
    outstanding_open_answer(Candidates, Profile, Table, Result).

outstanding_open_answer([Key|_], _, _, indeterminate([Key])).
outstanding_open_answer([], Profile, Table, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)])) :-
    unsure_keys(Profile, Unsure),
    tfilter(outstanding_can_change_t(Table), Unsure, [Key|_]),
    referral(Key, Citation),
    tester_pairs(Profile, Pairs).

outstanding_can_change_t(Table, tlpt_tester_kind, Truth) :-
    implements(eu_reg_2022_2554_art_27_2),
    reach_map(Table, Reach),
    scope_any_failable_t(Reach, internal_testers_only, InternalFailable),
    scope_any_failable_t(Reach, external_testers_only, ContractFailable),
    either_truth(InternalFailable, ContractFailable, Truth).
outstanding_can_change_t(Table, Key, Truth) :-
    dif(Key, tlpt_tester_kind),
    key_duty(Key, Duty),
    table_values(Table, tlpt_tester_kind, Kinds),
    key_sensitive_t(Table, Duty, Key, Sensitive),
    findall(Flag, (member(Kind, Kinds), duty_applies_t(Duty, Kind, Flag)), Flags),
    memberd_t(true, Flags, Applies),
    both_truth(Sensitive, Applies, Truth).

duty_citations(Duties, Citations) :-
    findall(Citation, (member(Duty, Duties), tester_duty(Duty, _, _, _, PointCitation, ParagraphCitation), member(Citation, [PointCitation, ParagraphCitation])), Found),
    sort(Found, Citations).

decide_dora_tlpt(Profile, dora_tlpt_verdict(Result, Citations)) :-
    tlpt_duty(Profile, Result, Citations).

dora_tlpt_status(Profile, Status) :-
    decide_dora_tlpt(Profile, dora_tlpt_verdict(Status, _Citations)).

duty_condition(not_article_16_1_entity, financial_entity_is_article_16_1_entity, false, article_16_1_entity, cite(eu_reg_2022_2554_art_26_1)).
duty_condition(not_microenterprise, financial_entity_is_microenterprise, false, microenterprise, cite(eu_reg_2022_2554_art_26_1)).
duty_condition(identified_by_tlpt_authority, identified_by_tlpt_authority_as_required_to_perform_tlpt, true, not_identified, cite(eu_reg_2022_2554_art_26_8)).

duty_condition_ids([not_article_16_1_entity, not_microenterprise, identified_by_tlpt_authority]).

dora_tlpt_checklist(Profile, Items) :-
    dora_tlpt_input_problems(Profile, []),
    duty_condition_ids(Identifiers),
    maplist(duty_condition_item(Profile), Identifiers, Items).

duty_condition_item(Profile, Identifier, item(Identifier, Status, Citation)) :-
    implements(eu_reg_2022_2554_art_26_1),
    duty_condition(Identifier, Key, Wanted, Reason, Citation),
    key_state(Profile, Key, State),
    condition_status(State, Key, Wanted, Reason, Status).

condition_status(absent, Key, _, _, unknown([Key])).
condition_status(value(Value), _, Wanted, _, met) :-
    Value == Wanted.
condition_status(value(Value), _, Wanted, Reason, unmet(Reason)) :-
    Value \== Wanted.

dora_tlpt_decision_resolvable(Profile) :-
    decide_dora_tlpt(Profile, _Verdict).

test(an_empty_profile_asks_the_article_16_fact_first) :-
    tlpt_identification_basis([], Result, Citations),
    Result == indeterminate([financial_entity_is_article_16_1_entity]),
    Citations == [].
test(the_article_16_fact_wins_over_the_microenterprise_fact) :-
    tlpt_identification_basis([attribute(financial_entity_is_article_16_1_entity, true), attribute(financial_entity_is_microenterprise, true)], Result, _),
    Result == excluded_from_tlpt(article_16_1_entity).
test(a_microenterprise_is_excluded) :-
    tlpt_identification_basis([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, true)], Result, _),
    Result == excluded_from_tlpt(microenterprise).
test(a_central_securities_depository_is_listed) :-
    tlpt_identification_basis([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false), attribute(dora_entity_type, central_securities_depository)], Result, Citations),
    Result == listed_for_tlpt(point_d),
    sort(Citations, Sorted),
    Sorted == [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_d)].
test(an_investment_firm_is_not_listed) :-
    tlpt_identification_basis([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false), attribute(dora_entity_type, investment_firm)], Result, _),
    Result == not_listed_for_tlpt.
test(a_payment_volume_equal_to_the_threshold_is_not_listed) :-
    tlpt_identification_basis([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false), attribute(dora_entity_type, payment_institution), attribute(payment_transactions_total_value_eur_first_preceding_calendar_year, 150000000000), attribute(payment_transactions_total_value_eur_second_preceding_calendar_year, 150000000000)], Result, _),
    Result == not_listed_for_tlpt.
test(a_payment_volume_over_the_threshold_is_listed) :-
    tlpt_identification_basis([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false), attribute(dora_entity_type, payment_institution), attribute(payment_transactions_total_value_eur_first_preceding_calendar_year, 150000000001), attribute(payment_transactions_total_value_eur_second_preceding_calendar_year, 150000000001)], Result, _),
    Result == listed_for_tlpt(point_b).
test(an_electronic_money_institution_with_mixed_years_is_listed) :-
    tlpt_identification_basis([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false), attribute(dora_entity_type, electronic_money_institution), attribute(payment_transactions_total_value_eur_first_preceding_calendar_year, 150000000001), attribute(payment_transactions_total_value_eur_second_preceding_calendar_year, 0), attribute(outstanding_electronic_money_eur_first_preceding_calendar_year, 0), attribute(outstanding_electronic_money_eur_second_preceding_calendar_year, 40000000001)], Result, _),
    Result == listed_for_tlpt(point_c).
test(an_insurance_undertaking_asks_the_premium_first) :-
    tlpt_identification_basis([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false), attribute(dora_entity_type, insurance_undertaking)], Result, _),
    Result == indeterminate([gross_written_premium_eur]).
test(an_input_problem_comes_first) :-
    FloatPremium is float(1500000000),
    tlpt_duty([attribute(gross_written_premium_eur, FloatPremium)], Result, Citations),
    Result == input_problems([wrong_type(gross_written_premium_eur)]),
    Citations == [].
test(the_identification_is_asked_before_the_frequency) :-
    tlpt_duty([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false)], Result, _),
    Result == indeterminate([identified_by_tlpt_authority_as_required_to_perform_tlpt]).
test(an_identified_entity_tests_every_three_years) :-
    findall(Result, tlpt_duty([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false), attribute(identified_by_tlpt_authority_as_required_to_perform_tlpt, true), attribute(tlpt_frequency_changed_by_competent_authority, false)], Result, _), Results),
    Results == [tlpt_required(at_least_every_three_years)].
test(an_unidentified_entity_has_no_duty) :-
    tlpt_duty([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false), attribute(identified_by_tlpt_authority_as_required_to_perform_tlpt, false)], Result, _),
    Result == no_tlpt_duty(not_identified).
test(external_testers_have_six_duties) :-
    tlpt_tester_requirements_required([attribute(tlpt_tester_kind, external_testers)], required(Duties), _),
    length(Duties, 6).
test(a_failed_paragraph_one_duty_is_incomplete_without_the_kind) :-
    tlpt_tester_requirements_complete([attribute(testers_are_of_highest_suitability_and_reputability, false)], Result, _),
    Result == incomplete.
test(an_empty_tester_profile_asks_a_paragraph_one_key_first) :-
    tlpt_tester_requirements_complete([], Result, _),
    Result == indeterminate([testers_are_of_highest_suitability_and_reputability]).
test(an_empty_tester_profile_asks_the_kind_for_the_outstanding_list) :-
    tlpt_tester_requirements_outstanding([], Result, _),
    Result == indeterminate([tlpt_tester_kind]).
test(an_unsure_judgement_is_referred) :-
    tlpt_tester_requirements_complete([attribute(tlpt_tester_kind, external_testers), attribute(testers_are_of_highest_suitability_and_reputability, unsure), attribute(testers_possess_capabilities_and_demonstrate_specific_expertise, true), attribute(testers_are_certified_by_accreditation_body_in_member_state, true), attribute(testers_provided_independent_assurance_or_audit_report, true), attribute(testers_are_duly_and_fully_covered_by_professional_indemnity_insurances, true), attribute(contracts_with_external_testers_require_sound_management_of_tlpt_results, true), attribute(contracts_with_external_testers_require_that_processing_of_tlpt_results_creates_no_risks, true)], Result, _),
    Result = needs_legal_review(Reason, _),
    Reason == open_textured(testers_are_of_highest_suitability_and_reputability, cite(eu_reg_2022_2554_art_27_1_a)).
test(failed_internal_duties_are_listed_in_order) :-
    findall(Result, tlpt_tester_requirements_outstanding([attribute(tlpt_tester_kind, internal_testers), attribute(testers_are_of_highest_suitability_and_reputability, true), attribute(testers_possess_capabilities_and_demonstrate_specific_expertise, true), attribute(testers_are_certified_by_accreditation_body_in_member_state, false), attribute(testers_adhere_to_formal_codes_of_conduct_or_ethical_frameworks, false), attribute(testers_provided_independent_assurance_or_audit_report, true), attribute(testers_are_duly_and_fully_covered_by_professional_indemnity_insurances, true), attribute(use_of_internal_testers_approved_by_authority, false), attribute(competent_authority_verified_resources_and_avoidance_of_conflicts_of_interest, true), attribute(threat_intelligence_provider_is_external_to_financial_entity, true)], Result, _), Results),
    Results == [outstanding([use_testers_certified_or_adhering_to_codes_of_conduct, obtain_approval_for_use_of_internal_testers])].
test(the_checklist_names_the_missing_identification) :-
    dora_tlpt_checklist([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false)], Items),
    member(item(identified_by_tlpt_authority, Status, _), Items),
    Status == unknown([identified_by_tlpt_authority_as_required_to_perform_tlpt]).

test(an_identified_entity_is_not_without_duty, fail) :-
    tlpt_duty([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false), attribute(identified_by_tlpt_authority_as_required_to_perform_tlpt, true), attribute(tlpt_frequency_changed_by_competent_authority, true)], no_tlpt_duty(_), _).
