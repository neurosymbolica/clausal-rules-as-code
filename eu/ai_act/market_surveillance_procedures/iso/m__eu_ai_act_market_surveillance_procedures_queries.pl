% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_market_surveillance_procedures_queries, [market_surveillance_procedures_profile_keys/1, market_surveillance_procedures_what_if/4, market_surveillance_procedures_obligation/4, market_surveillance_procedures_rule/2, not_applicable_on_date/0, no_duty_under_article_79/0, evaluation_required/0, relevant_operator_must_take_corrective_action/0, provisional_measures_required/0, no_duty_under_article_80/0, classification_evaluation_required/0, provider_must_bring_the_system_into_compliance/0, article_79_5_to_9_apply/0, not_subject_to_fines_under_article_80/0, subject_to_fines_under_article_80_4_and_article_80_7/0, subject_to_fines_under_article_80_7/0, subject_to_fines_under_article_80_4/0, no_duty_under_article_82/0, relevant_operator_must_remove_the_risk/0, no_formal_non_compliance/0, provider_must_end_the_non_compliance/0, restrictive_measures_required/0, union_safeguard_procedure/0, measure_deemed_justified/0, objection_period_running/0, thirty_days_from_receipt_of_the_notification/0, three_months_from_receipt_of_the_notification/0, sixty_days_from_the_notification/0, six_months_from_the_notification/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_market_surveillance_procedures_kernel, [market_surveillance_procedures_input_problems/2]).
:- use_module(m__eu_ai_act_market_surveillance_procedures_citations, [implements/1]).
:- use_module(m__eu_ai_act_market_surveillance_procedures_market_surveillance_procedures, [decide_market_surveillance_procedures/2]).

market_surveillance_procedures_profile_keys([authority_has_sufficient_reason_to_consider_a_risk, authority_found_non_compliance, corrective_action_under_article_79_adequate_and_in_time, classified_by_the_provider_as_non_high_risk_under_article_6_3, authority_has_sufficient_reason_to_consider_the_system_high_risk, authority_found_the_system_high_risk, corrective_action_under_article_80_adequate_and_in_time, brought_into_compliance_within_the_article_80_period, authority_established_misclassification_to_circumvent, high_risk_classification, authority_found_that_the_compliant_system_presents_a_risk, ce_marking_state, eu_declaration_of_conformity_state, registration_in_the_eu_database_carried_out, authorised_representative_required, authorised_representative_appointed, technical_documentation_available, non_compliance_persists_after_the_period, objection_raised_within_the_period, non_compliance_with_the_article_5_prohibition]).

market_surveillance_procedures_what_if(request(Query, Profile, Arguments), OverriddenKey, NewValue, Verdict) :-
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    decide_market_surveillance_procedures(request(Query, Hypothesis, Arguments), Verdict).

override_attribute(Profile, Key, Value, Hypothesis) :-
    drop_key(Profile, Key, Kept),
    append(Kept, [attribute(Key, Value)], Hypothesis).

drop_key([], _, []).
drop_key([attribute(ElementKey, _)|Elements], Key, Kept) :-
    ElementKey == Key,
    drop_key(Elements, Key, Kept).
drop_key([attribute(ElementKey, ElementValue)|Elements], Key, [attribute(ElementKey, ElementValue)|Kept]) :-
    ElementKey \== Key,
    drop_key(Elements, Key, Kept).

market_surveillance_procedures_obligation(Request, Bearer, Duty, Citations) :-
    decide_market_surveillance_procedures(Request, market_surveillance_procedures_verdict(Duty, _Basis, Citations)),
    duty_bearer(Duty, Bearer).

duty_bearer(evaluation_required, market_surveillance_authority) :-
    implements(eu_reg_2024_1689_art_79_2).
duty_bearer(relevant_operator_must_take_corrective_action, relevant_operator) :-
    implements(eu_reg_2024_1689_art_79_4).
duty_bearer(provisional_measures_required, market_surveillance_authority) :-
    implements(eu_reg_2024_1689_art_79_5).
duty_bearer(classification_evaluation_required, market_surveillance_authority) :-
    implements(eu_reg_2024_1689_art_80_1).
duty_bearer(provider_must_bring_the_system_into_compliance, provider) :-
    implements(eu_reg_2024_1689_art_80_4).
duty_bearer(article_79_5_to_9_apply, market_surveillance_authority) :-
    implements(eu_reg_2024_1689_art_80_6).
duty_bearer(relevant_operator_must_remove_the_risk, relevant_operator) :-
    implements(eu_reg_2024_1689_art_82_2).
duty_bearer(provider_must_end_the_non_compliance, provider) :-
    implements(eu_reg_2024_1689_art_83_1).
duty_bearer(restrictive_measures_required, market_surveillance_authority) :-
    implements(eu_reg_2024_1689_art_83_2).
duty_bearer(union_safeguard_procedure, commission) :-
    implements(eu_reg_2024_1689_art_81_1).

market_surveillance_procedures_rule(CitationKey, Gloss) :-
    rule_gloss(cite(CitationKey), Gloss).

rule_gloss(cite(eu_reg_2024_1689_art_79_1), risk_to_health_safety_or_fundamental_rights_of_persons).
rule_gloss(cite(eu_reg_2024_1689_art_79_2), authority_evaluates_and_requires_corrective_action_on_non_compliance).
rule_gloss(cite(eu_reg_2024_1689_art_79_4), operator_ensures_corrective_action_for_all_systems_made_available).
rule_gloss(cite(eu_reg_2024_1689_art_79_5), authority_takes_provisional_measures_without_adequate_corrective_action).
rule_gloss(cite(eu_reg_2024_1689_art_79_8), measure_deemed_justified_without_objection_within_three_months_or_thirty_days_for_article_5).
rule_gloss(cite(eu_reg_2024_1689_art_80_1), authority_evaluates_a_classification_as_not_high_risk).
rule_gloss(cite(eu_reg_2024_1689_art_80_2), provider_required_to_bring_the_system_into_compliance).
rule_gloss(cite(eu_reg_2024_1689_art_80_4), provider_subject_to_fines_when_not_compliant_within_the_period).
rule_gloss(cite(eu_reg_2024_1689_art_80_5), provider_ensures_corrective_action_for_all_systems_made_available).
rule_gloss(cite(eu_reg_2024_1689_art_80_6), article_79_paragraphs_5_to_9_apply_without_adequate_corrective_action).
rule_gloss(cite(eu_reg_2024_1689_art_80_7), provider_subject_to_fines_for_misclassification_to_circumvent).
rule_gloss(cite(eu_reg_2024_1689_art_81_1), objection_starts_union_safeguard_procedure_commission_decides_within_six_months_or_sixty_days).
rule_gloss(cite(eu_reg_2024_1689_art_82_1), operator_required_to_remove_the_risk_of_a_compliant_system).
rule_gloss(cite(eu_reg_2024_1689_art_82_2), operator_ensures_corrective_action_within_the_prescribed_timeline).
rule_gloss(cite(eu_reg_2024_1689_art_83_1), provider_required_to_end_a_formal_non_compliance).
rule_gloss(cite(eu_reg_2024_1689_art_83_2), authority_restricts_prohibits_recalls_or_withdraws_when_non_compliance_persists).
rule_gloss(cite(eu_reg_2024_1689_art_113), regulation_applies_from_2_august_2026).
rule_gloss(cite(eu_reg_2024_1689_art_113_c_i), annex_iii_high_risk_rules_apply_from_2_december_2027).
rule_gloss(cite(eu_reg_2024_1689_art_113_c_ii), annex_i_high_risk_rules_apply_from_2_august_2028).

not_applicable_on_date.

no_duty_under_article_79.

evaluation_required.

relevant_operator_must_take_corrective_action.

provisional_measures_required.

no_duty_under_article_80.

classification_evaluation_required.

provider_must_bring_the_system_into_compliance.

article_79_5_to_9_apply.

not_subject_to_fines_under_article_80.

subject_to_fines_under_article_80_4_and_article_80_7.

subject_to_fines_under_article_80_7.

subject_to_fines_under_article_80_4.

no_duty_under_article_82.

relevant_operator_must_remove_the_risk.

no_formal_non_compliance.

provider_must_end_the_non_compliance.

restrictive_measures_required.

union_safeguard_procedure.

measure_deemed_justified.

objection_period_running.

thirty_days_from_receipt_of_the_notification.

three_months_from_receipt_of_the_notification.

sixty_days_from_the_notification.

six_months_from_the_notification.
