% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_lawful_bases_consent_pipl_lawful_bases_consent, [decide_pipl_lawful_bases_consent/2, pipl_lawful_bases_consent_status/2, pipl_lawful_bases_consent_checklist/2, pipl_lawful_bases_consent_decision_resolvable/1, pipl_lawful_bases_consent_status_values/1, lawful_basis/4, consent_validity/4, withdrawal_method/4, refusal_of_service/3, notice_duty/3, sensitive_processing_conditions/3, separate_consent/4, sensitive_information_notice/3, guardian_consent/4, minor_processing_rules/3, pinned_text_not_applicable/0, basis_met/0, basis_not_met/0, not_required/0, consent_valid/0, consent_not_valid/0, renewed_consent_required/0, requirement_met/0, requirement_not_met/0, no_refusal/0, refusal_permitted/0, refusal_prohibited/0, notice_not_required/0, notice_after_emergency_ends/0, not_sensitive/0, conditions_met/0, conditions_not_met/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_values/2]).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__cn_pipl_lawful_bases_consent_kernel, [pipl_lawful_bases_consent_input_problems/2]).
:- use_module(m__cn_pipl_lawful_bases_consent_citations, [implements/1]).

pinned_text_not_applicable.

basis_met.

basis_not_met.

not_required.

consent_valid.

consent_not_valid.

renewed_consent_required.

requirement_met.

requirement_not_met.

no_refusal.

refusal_permitted.

refusal_prohibited.

notice_not_required.

notice_after_emergency_ends.

not_sensitive.

conditions_met.

conditions_not_met.

pipl_lawful_bases_consent_status_values([checklist_satisfied, checklist_breached, checklist_open, input_rejected, pinned_text_not_applicable]).

item_atoms([consent, contract_or_human_resources, statutory_duty_or_obligation, public_health_or_emergency_protection, public_interest_news_reporting, disclosed_information, other_law_or_administrative_regulation]).

items_two_to_seven([contract_or_human_resources, statutory_duty_or_obligation, public_health_or_emergency_protection, public_interest_news_reporting, disclosed_information, other_law_or_administrative_regulation]).

item_ground(consent, [consent_obtained], cite(cn_pipl_art_13_p1_i1)).
item_ground(contract_or_human_resources, [necessary_for_contract_or_human_resources], cite(cn_pipl_art_13_p1_i2)).
item_ground(statutory_duty_or_obligation, [necessary_for_statutory_duty_or_obligation], cite(cn_pipl_art_13_p1_i3)).
item_ground(public_health_or_emergency_protection, [necessary_for_public_health_or_emergency_protection], cite(cn_pipl_art_13_p1_i4)).
item_ground(public_interest_news_reporting, [news_reporting_within_reasonable_scope], cite(cn_pipl_art_13_p1_i5)).
item_ground(disclosed_information, [information_disclosed_by_individual_or_lawfully, disclosed_information_within_reasonable_scope], cite(cn_pipl_art_13_p1_i6)).
item_ground(other_law_or_administrative_regulation, [other_case_prescribed_by_law], cite(cn_pipl_art_13_p1_i7)).

item_missing_row(1, all([item_is(contract_or_human_resources), unstated(necessary_for_contract_or_human_resources)]), necessary_for_contract_or_human_resources).
item_missing_row(2, all([item_is(statutory_duty_or_obligation), unstated(necessary_for_statutory_duty_or_obligation)]), necessary_for_statutory_duty_or_obligation).
item_missing_row(3, all([item_is(public_health_or_emergency_protection), unstated(necessary_for_public_health_or_emergency_protection)]), necessary_for_public_health_or_emergency_protection).
item_missing_row(4, all([item_is(public_interest_news_reporting), unstated(news_reporting_within_reasonable_scope)]), news_reporting_within_reasonable_scope).
item_missing_row(5, all([item_is(disclosed_information), unstated(information_disclosed_by_individual_or_lawfully), negation(stated_as(disclosed_information_within_reasonable_scope, false))]), information_disclosed_by_individual_or_lawfully).
item_missing_row(6, all([item_is(disclosed_information), stated_as(information_disclosed_by_individual_or_lawfully, true), unstated(disclosed_information_within_reasonable_scope)]), disclosed_information_within_reasonable_scope).
item_missing_row(7, all([item_is(other_law_or_administrative_regulation), unstated(other_case_prescribed_by_law)]), other_case_prescribed_by_law).

item_unsure_row(1, all([item_is(contract_or_human_resources), stated_as(necessary_for_contract_or_human_resources, unsure)]), necessary_for_contract_or_human_resources, cite(cn_pipl_art_13_p1_i2)).
item_unsure_row(2, all([item_is(statutory_duty_or_obligation), stated_as(necessary_for_statutory_duty_or_obligation, unsure)]), necessary_for_statutory_duty_or_obligation, cite(cn_pipl_art_13_p1_i3)).
item_unsure_row(3, all([item_is(public_health_or_emergency_protection), stated_as(necessary_for_public_health_or_emergency_protection, unsure)]), necessary_for_public_health_or_emergency_protection, cite(cn_pipl_art_13_p1_i4)).
item_unsure_row(4, all([item_is(public_interest_news_reporting), stated_as(news_reporting_within_reasonable_scope, unsure)]), news_reporting_within_reasonable_scope, cite(cn_pipl_art_13_p1_i5)).
item_unsure_row(5, all([item_is(disclosed_information), stated_as(information_disclosed_by_individual_or_lawfully, true), stated_as(disclosed_information_within_reasonable_scope, unsure)]), disclosed_information_within_reasonable_scope, cite(cn_pipl_art_13_p1_i6)).

pairs_list(lawful_basis, [necessary_for_contract_or_human_resources, necessary_for_statutory_duty_or_obligation, necessary_for_public_health_or_emergency_protection, news_reporting_within_reasonable_scope, disclosed_information_within_reasonable_scope]).
pairs_list(consent_validity, [consent_fully_informed, consent_voluntary, consent_explicit]).
pairs_list(withdrawal_method, [convenient_withdrawal_method_provided]).
pairs_list(refusal_of_service, [processing_necessary_for_service]).
pairs_list(notice_duty, [notice_covers_listed_matters, notice_prominent_clear_and_truthful, processing_rules_public_and_easy_to_consult]).
pairs_list(sensitive_processing_conditions, [sensitive_personal_information, specific_purpose_for_sensitive_information, sufficient_necessity_for_sensitive_information, strict_protection_measures_taken]).
pairs_list(separate_consent, [necessary_for_contract_or_human_resources, necessary_for_statutory_duty_or_obligation, necessary_for_public_health_or_emergency_protection, news_reporting_within_reasonable_scope, disclosed_information_within_reasonable_scope, sensitive_personal_information, separate_consent_obtained]).
pairs_list(sensitive_information_notice, [sensitive_personal_information, necessity_and_impact_notified]).
pairs_list(guardian_consent, [necessary_for_contract_or_human_resources, necessary_for_statutory_duty_or_obligation, necessary_for_public_health_or_emergency_protection, news_reporting_within_reasonable_scope, disclosed_information_within_reasonable_scope]).
pairs_list(minor_processing_rules, []).

key_state(Profile, ProfileKey, not_stated) :-
    profile_lacks(Profile, ProfileKey).
key_state(Profile, ProfileKey, stated(Value)) :-
    profile_get(Profile, ProfileKey, Value).

condition_truth(always, _, _, true).
condition_truth(stated_as(ProfileKey, Wanted), Profile, _, Truth) :-
    key_state(Profile, ProfileKey, State),
    state_matches(State, Wanted, Truth).
condition_truth(unstated(ProfileKey), Profile, _, Truth) :-
    key_state(Profile, ProfileKey, State),
    state_unstated(State, Truth).
condition_truth(negation(Condition), Profile, ReliedItem, Truth) :-
    condition_truth(Condition, Profile, ReliedItem, InnerTruth),
    truth_not(InnerTruth, Truth).
condition_truth(item_is(ItemAtom), _, ReliedItem, Truth) :-
    memberd_t(ReliedItem, [ItemAtom], Truth).
condition_truth(item_among(ItemAtoms), _, ReliedItem, Truth) :-
    memberd_t(ReliedItem, ItemAtoms, Truth).
condition_truth(all([]), _, _, true).
condition_truth(all([First|Others]), Profile, ReliedItem, Truth) :-
    condition_truth(First, Profile, ReliedItem, FirstTruth),
    all_continue(FirstTruth, Others, Profile, ReliedItem, Truth).
condition_truth(any([]), _, _, false).
condition_truth(any([First|Others]), Profile, ReliedItem, Truth) :-
    condition_truth(First, Profile, ReliedItem, FirstTruth),
    any_continue(FirstTruth, Others, Profile, ReliedItem, Truth).
condition_truth(ground_met, Profile, ReliedItem, Truth) :-
    implements(cn_pipl_art_13_p1),
    item_ground(ReliedItem, GroundKeys, _),
    keys_with_value(GroundKeys, true, Conditions),
    condition_truth(all(Conditions), Profile, ReliedItem, Truth).
condition_truth(ground_fails, Profile, ReliedItem, Truth) :-
    implements(cn_pipl_art_13_p1),
    item_ground(ReliedItem, GroundKeys, _),
    keys_with_value(GroundKeys, false, Conditions),
    condition_truth(any(Conditions), Profile, ReliedItem, Truth).
condition_truth(exception_holds, Profile, ReliedItem, Truth) :-
    implements(cn_pipl_art_13_p2),
    items_two_to_seven(ExceptionItems),
    condition_truth(all([item_among(ExceptionItems), ground_met]), Profile, ReliedItem, Truth).
condition_truth(exception_fails, Profile, ReliedItem, Truth) :-
    implements(cn_pipl_art_13_p2),
    items_two_to_seven(ExceptionItems),
    condition_truth(any([item_is(consent), all([item_among(ExceptionItems), ground_fails])]), Profile, ReliedItem, Truth).
condition_truth(information_sensitive, Profile, ReliedItem, Truth) :-
    implements(cn_pipl_art_28_p1),
    condition_truth(any([stated_as(individual_under_fourteen, true), stated_as(sensitive_personal_information, true)]), Profile, ReliedItem, Truth).
condition_truth(information_not_sensitive, Profile, ReliedItem, Truth) :-
    implements(cn_pipl_art_28_p1),
    condition_truth(all([stated_as(individual_under_fourteen, false), stated_as(sensitive_personal_information, false)]), Profile, ReliedItem, Truth).
condition_truth(notice_falls_short, Profile, ReliedItem, Truth) :-
    implements(cn_pipl_art_17_p1),
    condition_truth(any([stated_as(notice_given_before_processing, false), stated_as(notice_covers_listed_matters, false), stated_as(notice_prominent_clear_and_truthful, false), all([stated_as(notified_matters_changed, true), stated_as(changes_notified, false)]), all([stated_as(notice_given_by_processing_rules, true), stated_as(processing_rules_public_and_easy_to_consult, false)])]), Profile, ReliedItem, Truth).

all_continue(false, _, _, _, false).
all_continue(true, Others, Profile, ReliedItem, Truth) :-
    condition_truth(all(Others), Profile, ReliedItem, Truth).

any_continue(true, _, _, _, true).
any_continue(false, Others, Profile, ReliedItem, Truth) :-
    condition_truth(any(Others), Profile, ReliedItem, Truth).

state_matches(not_stated, _, false).
state_matches(stated(Value), Wanted, Truth) :-
    memberd_t(Value, [Wanted], Truth).

state_unstated(not_stated, true).
state_unstated(stated(_), false).

truth_not(true, false).
truth_not(false, true).

truth_or(true, _, true).
truth_or(false, Truth, Truth).

keys_with_value([], _, []).
keys_with_value([ProfileKey|ProfileKeys], Value, [stated_as(ProfileKey, Value)|Conditions]) :-
    keys_with_value(ProfileKeys, Value, Conditions).

ladder_query(lawful_basis).
ladder_query(consent_validity).
ladder_query(withdrawal_method).
ladder_query(refusal_of_service).
ladder_query(notice_duty).
ladder_query(sensitive_processing_conditions).
ladder_query(separate_consent).
ladder_query(sensitive_information_notice).
ladder_query(guardian_consent).
ladder_query(minor_processing_rules).

ladder_step(Query, 1, unstated(pinned_text_in_force_at_processing), answer(indeterminate([pinned_text_in_force_at_processing]), [])) :-
    implements(cn_pipl_art_74_p1),
    ladder_query(Query).
ladder_step(Query, 2, stated_as(pinned_text_in_force_at_processing, false), answer(pinned_text_not_applicable, [])) :-
    implements(cn_pipl_art_74_p1),
    ladder_query(Query).
ladder_step(lawful_basis, 3, ground_met, answer(basis_met, [cite(cn_pipl_art_13_p1), cite(cn_pipl_art_13_p1_i1), cite(cn_pipl_art_13_p1_i2), cite(cn_pipl_art_13_p1_i3), cite(cn_pipl_art_13_p1_i4), cite(cn_pipl_art_13_p1_i5), cite(cn_pipl_art_13_p1_i6), cite(cn_pipl_art_13_p1_i7)])).
ladder_step(lawful_basis, 4, ground_fails, answer(basis_not_met, [cite(cn_pipl_art_13_p1), cite(cn_pipl_art_13_p1_i1), cite(cn_pipl_art_13_p1_i2), cite(cn_pipl_art_13_p1_i3), cite(cn_pipl_art_13_p1_i4), cite(cn_pipl_art_13_p1_i5), cite(cn_pipl_art_13_p1_i6), cite(cn_pipl_art_13_p1_i7)])).
ladder_step(lawful_basis, 5, all([item_is(consent), unstated(consent_obtained)]), answer(indeterminate([consent_obtained]), [])).
ladder_step(lawful_basis, Number, Condition, answer(indeterminate([ProfileKey]), [])) :-
    implements(cn_pipl_art_13_p1),
    item_missing_row(RowNumber, Condition, ProfileKey),
    Number is RowNumber + 5.
ladder_step(lawful_basis, Number, Condition, refer(ProfileKey, Citation)) :-
    implements(cn_pipl_art_13_p1),
    item_unsure_row(RowNumber, Condition, ProfileKey, Citation),
    Number is RowNumber + 12.
ladder_step(consent_validity, 3, negation(item_is(consent)), answer(not_required, [cite(cn_pipl_art_14_p1), cite(cn_pipl_art_14_p2)])).
ladder_step(consent_validity, 4, any([stated_as(consent_fully_informed, false), stated_as(consent_voluntary, false), stated_as(consent_explicit, false)]), answer(consent_not_valid, [cite(cn_pipl_art_14_p1)])).
ladder_step(consent_validity, 5, unstated(consent_fully_informed), answer(indeterminate([consent_fully_informed]), [])).
ladder_step(consent_validity, 6, unstated(consent_voluntary), answer(indeterminate([consent_voluntary]), [])).
ladder_step(consent_validity, 7, unstated(consent_explicit), answer(indeterminate([consent_explicit]), [])).
ladder_step(consent_validity, 8, all([unstated(purposes_methods_or_categories_changed), negation(stated_as(consent_obtained_again_after_change, true))]), answer(indeterminate([purposes_methods_or_categories_changed]), [])).
ladder_step(consent_validity, 9, all([stated_as(purposes_methods_or_categories_changed, true), unstated(consent_obtained_again_after_change)]), answer(indeterminate([consent_obtained_again_after_change]), [])).
ladder_step(consent_validity, 10, stated_as(consent_fully_informed, unsure), refer(consent_fully_informed, cite(cn_pipl_art_14_p1))).
ladder_step(consent_validity, 11, stated_as(consent_voluntary, unsure), refer(consent_voluntary, cite(cn_pipl_art_14_p1))).
ladder_step(consent_validity, 12, stated_as(consent_explicit, unsure), refer(consent_explicit, cite(cn_pipl_art_14_p1))).
ladder_step(consent_validity, 13, all([stated_as(purposes_methods_or_categories_changed, true), stated_as(consent_obtained_again_after_change, false)]), answer(renewed_consent_required, [cite(cn_pipl_art_14_p2)])).
ladder_step(consent_validity, 14, always, answer(consent_valid, [cite(cn_pipl_art_14_p1), cite(cn_pipl_art_14_p2)])).
ladder_step(withdrawal_method, 3, negation(item_is(consent)), answer(not_required, [cite(cn_pipl_art_15_p1)])).
ladder_step(withdrawal_method, 4, stated_as(convenient_withdrawal_method_provided, false), answer(requirement_not_met, [cite(cn_pipl_art_15_p1)])).
ladder_step(withdrawal_method, 5, unstated(convenient_withdrawal_method_provided), answer(indeterminate([convenient_withdrawal_method_provided]), [])).
ladder_step(withdrawal_method, 6, stated_as(convenient_withdrawal_method_provided, unsure), refer(convenient_withdrawal_method_provided, cite(cn_pipl_art_15_p1))).
ladder_step(withdrawal_method, 7, always, answer(requirement_met, [cite(cn_pipl_art_15_p1)])).
ladder_step(refusal_of_service, 3, unstated(service_refused_over_consent), answer(indeterminate([service_refused_over_consent]), [])).
ladder_step(refusal_of_service, 4, stated_as(service_refused_over_consent, false), answer(no_refusal, [cite(cn_pipl_art_16_p1)])).
ladder_step(refusal_of_service, 5, stated_as(processing_necessary_for_service, true), answer(refusal_permitted, [cite(cn_pipl_art_16_p1)])).
ladder_step(refusal_of_service, 6, stated_as(processing_necessary_for_service, false), answer(refusal_prohibited, [cite(cn_pipl_art_16_p1)])).
ladder_step(refusal_of_service, 7, unstated(processing_necessary_for_service), answer(indeterminate([processing_necessary_for_service]), [])).
ladder_step(refusal_of_service, 8, stated_as(processing_necessary_for_service, unsure), refer(processing_necessary_for_service, cite(cn_pipl_art_16_p1))).
ladder_step(notice_duty, 3, stated_as(confidentiality_or_no_notice_prescribed_by_law, true), answer(notice_not_required, [cite(cn_pipl_art_18_p1)])).
ladder_step(notice_duty, 4, unstated(confidentiality_or_no_notice_prescribed_by_law), answer(indeterminate([confidentiality_or_no_notice_prescribed_by_law]), [])).
ladder_step(notice_duty, 5, stated_as(emergency_prevents_timely_notice, true), answer(notice_after_emergency_ends, [cite(cn_pipl_art_18_p2)])).
ladder_step(notice_duty, 6, unstated(emergency_prevents_timely_notice), answer(indeterminate([emergency_prevents_timely_notice]), [])).
ladder_step(notice_duty, 7, notice_falls_short, answer(requirement_not_met, [cite(cn_pipl_art_17_p1), cite(cn_pipl_art_17_p1_i1), cite(cn_pipl_art_17_p1_i2), cite(cn_pipl_art_17_p1_i3), cite(cn_pipl_art_17_p1_i4), cite(cn_pipl_art_17_p2), cite(cn_pipl_art_17_p3)])).
ladder_step(notice_duty, 8, unstated(notice_given_before_processing), answer(indeterminate([notice_given_before_processing]), [])).
ladder_step(notice_duty, 9, unstated(notice_covers_listed_matters), answer(indeterminate([notice_covers_listed_matters]), [])).
ladder_step(notice_duty, 10, unstated(notice_prominent_clear_and_truthful), answer(indeterminate([notice_prominent_clear_and_truthful]), [])).
ladder_step(notice_duty, 11, all([unstated(notified_matters_changed), stated_as(changes_notified, false)]), answer(indeterminate([notified_matters_changed]), [])).
ladder_step(notice_duty, 12, all([unstated(notice_given_by_processing_rules), stated_as(processing_rules_public_and_easy_to_consult, false)]), answer(indeterminate([notice_given_by_processing_rules]), [])).
ladder_step(notice_duty, 13, all([stated_as(notified_matters_changed, true), unstated(changes_notified)]), answer(indeterminate([changes_notified]), [])).
ladder_step(notice_duty, 14, all([stated_as(notice_given_by_processing_rules, true), unstated(processing_rules_public_and_easy_to_consult)]), answer(indeterminate([processing_rules_public_and_easy_to_consult]), [])).
ladder_step(notice_duty, 15, all([unstated(notified_matters_changed), negation(stated_as(changes_notified, true))]), answer(indeterminate([notified_matters_changed]), [])).
ladder_step(notice_duty, 16, all([unstated(notice_given_by_processing_rules), negation(stated_as(processing_rules_public_and_easy_to_consult, true))]), answer(indeterminate([notice_given_by_processing_rules]), [])).
ladder_step(notice_duty, 17, stated_as(notice_covers_listed_matters, unsure), refer(notice_covers_listed_matters, cite(cn_pipl_art_17_p1))).
ladder_step(notice_duty, 18, stated_as(notice_prominent_clear_and_truthful, unsure), refer(notice_prominent_clear_and_truthful, cite(cn_pipl_art_17_p1))).
ladder_step(notice_duty, 19, all([stated_as(notice_given_by_processing_rules, true), stated_as(processing_rules_public_and_easy_to_consult, unsure)]), refer(processing_rules_public_and_easy_to_consult, cite(cn_pipl_art_17_p3))).
ladder_step(notice_duty, 20, always, answer(requirement_met, [cite(cn_pipl_art_17_p1), cite(cn_pipl_art_17_p1_i1), cite(cn_pipl_art_17_p1_i2), cite(cn_pipl_art_17_p1_i3), cite(cn_pipl_art_17_p1_i4), cite(cn_pipl_art_17_p2), cite(cn_pipl_art_17_p3)])).
ladder_step(sensitive_processing_conditions, 3, information_not_sensitive, answer(not_sensitive, [cite(cn_pipl_art_28_p1)])).
ladder_step(sensitive_processing_conditions, 4, all([information_sensitive, any([stated_as(specific_purpose_for_sensitive_information, false), stated_as(sufficient_necessity_for_sensitive_information, false), stated_as(strict_protection_measures_taken, false)])]), answer(conditions_not_met, [cite(cn_pipl_art_28_p1), cite(cn_pipl_art_28_p2)])).
ladder_step(sensitive_processing_conditions, 5, all([information_sensitive, stated_as(specific_purpose_for_sensitive_information, true), stated_as(sufficient_necessity_for_sensitive_information, true), stated_as(strict_protection_measures_taken, true)]), answer(conditions_met, [cite(cn_pipl_art_28_p1), cite(cn_pipl_art_28_p2)])).
ladder_step(sensitive_processing_conditions, 6, all([unstated(individual_under_fourteen), negation(stated_as(sensitive_personal_information, true))]), answer(indeterminate([individual_under_fourteen]), [])).
ladder_step(sensitive_processing_conditions, 7, all([unstated(sensitive_personal_information), stated_as(individual_under_fourteen, false)]), answer(indeterminate([sensitive_personal_information]), [])).
ladder_step(sensitive_processing_conditions, 8, all([unstated(specific_purpose_for_sensitive_information), negation(stated_as(sufficient_necessity_for_sensitive_information, false)), negation(stated_as(strict_protection_measures_taken, false))]), answer(indeterminate([specific_purpose_for_sensitive_information]), [])).
ladder_step(sensitive_processing_conditions, 9, all([unstated(sufficient_necessity_for_sensitive_information), negation(stated_as(specific_purpose_for_sensitive_information, false)), negation(stated_as(strict_protection_measures_taken, false))]), answer(indeterminate([sufficient_necessity_for_sensitive_information]), [])).
ladder_step(sensitive_processing_conditions, 10, all([unstated(strict_protection_measures_taken), negation(stated_as(specific_purpose_for_sensitive_information, false)), negation(stated_as(sufficient_necessity_for_sensitive_information, false))]), answer(indeterminate([strict_protection_measures_taken]), [])).
ladder_step(sensitive_processing_conditions, 11, all([stated_as(sensitive_personal_information, unsure), stated_as(individual_under_fourteen, false)]), refer(sensitive_personal_information, cite(cn_pipl_art_28_p1))).
ladder_step(sensitive_processing_conditions, 12, stated_as(specific_purpose_for_sensitive_information, unsure), refer(specific_purpose_for_sensitive_information, cite(cn_pipl_art_28_p2))).
ladder_step(sensitive_processing_conditions, 13, stated_as(sufficient_necessity_for_sensitive_information, unsure), refer(sufficient_necessity_for_sensitive_information, cite(cn_pipl_art_28_p2))).
ladder_step(sensitive_processing_conditions, 14, stated_as(strict_protection_measures_taken, unsure), refer(strict_protection_measures_taken, cite(cn_pipl_art_28_p2))).
ladder_step(separate_consent, 3, exception_holds, answer(not_required, [cite(cn_pipl_art_13_p2), cite(cn_pipl_art_28_p1), cite(cn_pipl_art_29_p1)])).
ladder_step(separate_consent, 4, information_not_sensitive, answer(not_required, [cite(cn_pipl_art_13_p2), cite(cn_pipl_art_28_p1), cite(cn_pipl_art_29_p1)])).
ladder_step(separate_consent, 5, all([exception_fails, information_sensitive, any([stated_as(separate_consent_obtained, false), all([stated_as(written_consent_prescribed_by_law, true), stated_as(written_consent_obtained, false)])])]), answer(requirement_not_met, [cite(cn_pipl_art_29_p1)])).
ladder_step(separate_consent, 6, all([exception_fails, information_sensitive, stated_as(separate_consent_obtained, true), any([stated_as(written_consent_prescribed_by_law, false), stated_as(written_consent_obtained, true)])]), answer(requirement_met, [cite(cn_pipl_art_29_p1)])).
ladder_step(separate_consent, 7, all([unstated(individual_under_fourteen), stated_as(sensitive_personal_information, false)]), answer(indeterminate([individual_under_fourteen]), [])).
ladder_step(separate_consent, 8, all([unstated(sensitive_personal_information), stated_as(individual_under_fourteen, false)]), answer(indeterminate([sensitive_personal_information]), [])).
ladder_step(separate_consent, Number, Condition, answer(indeterminate([ProfileKey]), [])) :-
    implements(cn_pipl_art_13_p2),
    item_missing_row(RowNumber, Condition, ProfileKey),
    Number is RowNumber + 8.
ladder_step(separate_consent, 16, all([unstated(individual_under_fourteen), negation(stated_as(sensitive_personal_information, true))]), answer(indeterminate([individual_under_fourteen]), [])).
ladder_step(separate_consent, 17, all([unstated(separate_consent_obtained), negation(all([stated_as(written_consent_prescribed_by_law, true), stated_as(written_consent_obtained, false)]))]), answer(indeterminate([separate_consent_obtained]), [])).
ladder_step(separate_consent, 18, all([unstated(written_consent_prescribed_by_law), negation(stated_as(separate_consent_obtained, false)), negation(stated_as(written_consent_obtained, true))]), answer(indeterminate([written_consent_prescribed_by_law]), [])).
ladder_step(separate_consent, 19, all([stated_as(written_consent_prescribed_by_law, true), unstated(written_consent_obtained), negation(stated_as(separate_consent_obtained, false))]), answer(indeterminate([written_consent_obtained]), [])).
ladder_step(separate_consent, Number, Condition, refer(ProfileKey, Citation)) :-
    implements(cn_pipl_art_13_p2),
    item_unsure_row(RowNumber, Condition, ProfileKey, Citation),
    Number is RowNumber + 19.
ladder_step(separate_consent, 25, all([stated_as(sensitive_personal_information, unsure), stated_as(individual_under_fourteen, false)]), refer(sensitive_personal_information, cite(cn_pipl_art_28_p1))).
ladder_step(separate_consent, 26, stated_as(separate_consent_obtained, unsure), refer(separate_consent_obtained, cite(cn_pipl_art_29_p1))).
ladder_step(sensitive_information_notice, 3, stated_as(confidentiality_or_no_notice_prescribed_by_law, true), answer(not_required, [cite(cn_pipl_art_18_p1), cite(cn_pipl_art_28_p1), cite(cn_pipl_art_30_p1)])).
ladder_step(sensitive_information_notice, 4, information_not_sensitive, answer(not_required, [cite(cn_pipl_art_18_p1), cite(cn_pipl_art_28_p1), cite(cn_pipl_art_30_p1)])).
ladder_step(sensitive_information_notice, 5, all([information_sensitive, stated_as(confidentiality_or_no_notice_prescribed_by_law, false), stated_as(necessity_and_impact_notified, false)]), answer(requirement_not_met, [cite(cn_pipl_art_30_p1)])).
ladder_step(sensitive_information_notice, 6, all([information_sensitive, stated_as(confidentiality_or_no_notice_prescribed_by_law, false), stated_as(necessity_and_impact_notified, true)]), answer(requirement_met, [cite(cn_pipl_art_30_p1)])).
ladder_step(sensitive_information_notice, 7, unstated(confidentiality_or_no_notice_prescribed_by_law), answer(indeterminate([confidentiality_or_no_notice_prescribed_by_law]), [])).
ladder_step(sensitive_information_notice, 8, all([unstated(individual_under_fourteen), negation(stated_as(sensitive_personal_information, true))]), answer(indeterminate([individual_under_fourteen]), [])).
ladder_step(sensitive_information_notice, 9, all([unstated(sensitive_personal_information), stated_as(individual_under_fourteen, false)]), answer(indeterminate([sensitive_personal_information]), [])).
ladder_step(sensitive_information_notice, 10, unstated(necessity_and_impact_notified), answer(indeterminate([necessity_and_impact_notified]), [])).
ladder_step(sensitive_information_notice, 11, all([stated_as(sensitive_personal_information, unsure), stated_as(individual_under_fourteen, false)]), refer(sensitive_personal_information, cite(cn_pipl_art_28_p1))).
ladder_step(sensitive_information_notice, 12, stated_as(necessity_and_impact_notified, unsure), refer(necessity_and_impact_notified, cite(cn_pipl_art_30_p1))).
ladder_step(guardian_consent, 3, exception_holds, answer(not_required, [cite(cn_pipl_art_13_p2), cite(cn_pipl_art_31_p1)])).
ladder_step(guardian_consent, 4, stated_as(individual_under_fourteen, false), answer(not_required, [cite(cn_pipl_art_13_p2), cite(cn_pipl_art_31_p1)])).
ladder_step(guardian_consent, 5, all([exception_fails, stated_as(individual_under_fourteen, true), stated_as(guardian_consent_obtained, false)]), answer(requirement_not_met, [cite(cn_pipl_art_31_p1)])).
ladder_step(guardian_consent, 6, all([exception_fails, stated_as(individual_under_fourteen, true), stated_as(guardian_consent_obtained, true)]), answer(requirement_met, [cite(cn_pipl_art_31_p1)])).
ladder_step(guardian_consent, 7, unstated(individual_under_fourteen), answer(indeterminate([individual_under_fourteen]), [])).
ladder_step(guardian_consent, Number, Condition, answer(indeterminate([ProfileKey]), [])) :-
    implements(cn_pipl_art_13_p2),
    item_missing_row(RowNumber, Condition, ProfileKey),
    Number is RowNumber + 7.
ladder_step(guardian_consent, 15, unstated(guardian_consent_obtained), answer(indeterminate([guardian_consent_obtained]), [])).
ladder_step(guardian_consent, Number, Condition, refer(ProfileKey, Citation)) :-
    implements(cn_pipl_art_13_p2),
    item_unsure_row(RowNumber, Condition, ProfileKey, Citation),
    Number is RowNumber + 15.
ladder_step(minor_processing_rules, 3, unstated(individual_under_fourteen), answer(indeterminate([individual_under_fourteen]), [])).
ladder_step(minor_processing_rules, 4, stated_as(individual_under_fourteen, false), answer(not_required, [cite(cn_pipl_art_31_p2)])).
ladder_step(minor_processing_rules, 5, unstated(dedicated_processing_rules_adopted), answer(indeterminate([dedicated_processing_rules_adopted]), [])).
ladder_step(minor_processing_rules, 6, stated_as(dedicated_processing_rules_adopted, true), answer(requirement_met, [cite(cn_pipl_art_31_p2)])).
ladder_step(minor_processing_rules, 7, stated_as(dedicated_processing_rules_adopted, false), answer(requirement_not_met, [cite(cn_pipl_art_31_p2)])).

query_ladder(Query, Steps) :-
    findall(Number - step(Condition, Outcome), ladder_step(Query, Number, Condition, Outcome), Numbered),
    keysort(Numbered, Sorted),
    pairs_values(Sorted, Steps).

walk_ladder([step(Condition, Outcome)|Steps], Profile, ReliedItem, Chosen) :-
    condition_truth(Condition, Profile, ReliedItem, Truth),
    take_step(Truth, Outcome, Steps, Profile, ReliedItem, Chosen).

take_step(true, Outcome, _, _, _, Outcome).
take_step(false, _, Steps, Profile, ReliedItem, Chosen) :-
    walk_ladder(Steps, Profile, ReliedItem, Chosen).

resolve_outcome(answer(Result, Citations), _, _, Result, Citations).
resolve_outcome(refer(ProfileKey, Citation), Query, Profile, needs_legal_review(open_textured(ProfileKey, Citation), [inputs_relied_on(RelyPairs)]), []) :-
    pairs_list(Query, PairsKeys),
    relied_pairs(PairsKeys, Profile, RelyPairs).

relied_pairs([], _, []).
relied_pairs([ProfileKey|ProfileKeys], Profile, RelyPairs) :-
    key_state(Profile, ProfileKey, State),
    relied_pairs(ProfileKeys, Profile, LaterPairs),
    add_pair(State, ProfileKey, LaterPairs, RelyPairs).

add_pair(not_stated, _, RelyPairs, RelyPairs).
add_pair(stated(Value), ProfileKey, LaterPairs, [ProfileKey - Value|LaterPairs]).

query_problems(Profile, ItemArgument, Problems) :-
    pipl_lawful_bases_consent_input_problems(Profile, ProfileProblems),
    item_problems(ItemArgument, ItemProblems),
    append(ProfileProblems, ItemProblems, Problems).

item_problems(no_item, []).
item_problems(relied_item(ReliedItem), Problems) :-
    item_valid_truth(ReliedItem, Truth),
    item_problem_list(Truth, Problems).

item_valid_truth(ReliedItem, false) :-
    var(ReliedItem).
item_valid_truth(ReliedItem, Truth) :-
    nonvar(ReliedItem),
    item_atoms(ItemAtoms),
    memberd_t(ReliedItem, ItemAtoms, Truth).

item_problem_list(true, []).
item_problem_list(false, [wrong_type(item)]).

answer_query([Problem|Problems], _, _, _, input_problems([Problem|Problems]), []).
answer_query([], Query, Profile, ReliedItem, Result, Citations) :-
    query_ladder(Query, Steps),
    walk_ladder(Steps, Profile, ReliedItem, Outcome),
    resolve_outcome(Outcome, Query, Profile, Result, Citations).

lawful_basis(Profile, ReliedItem, Result, Citations) :-
    implements(cn_pipl_art_13_p1),
    query_problems(Profile, relied_item(ReliedItem), Problems),
    answer_query(Problems, lawful_basis, Profile, ReliedItem, Result, Citations).

consent_validity(Profile, ReliedItem, Result, Citations) :-
    implements(cn_pipl_art_14_p1),
    query_problems(Profile, relied_item(ReliedItem), Problems),
    answer_query(Problems, consent_validity, Profile, ReliedItem, Result, Citations).

withdrawal_method(Profile, ReliedItem, Result, Citations) :-
    implements(cn_pipl_art_15_p1),
    query_problems(Profile, relied_item(ReliedItem), Problems),
    answer_query(Problems, withdrawal_method, Profile, ReliedItem, Result, Citations).

refusal_of_service(Profile, Result, Citations) :-
    implements(cn_pipl_art_16_p1),
    query_problems(Profile, no_item, Problems),
    answer_query(Problems, refusal_of_service, Profile, no_item, Result, Citations).

notice_duty(Profile, Result, Citations) :-
    implements(cn_pipl_art_17_p1),
    query_problems(Profile, no_item, Problems),
    answer_query(Problems, notice_duty, Profile, no_item, Result, Citations).

sensitive_processing_conditions(Profile, Result, Citations) :-
    implements(cn_pipl_art_28_p2),
    query_problems(Profile, no_item, Problems),
    answer_query(Problems, sensitive_processing_conditions, Profile, no_item, Result, Citations).

separate_consent(Profile, ReliedItem, Result, Citations) :-
    implements(cn_pipl_art_29_p1),
    query_problems(Profile, relied_item(ReliedItem), Problems),
    answer_query(Problems, separate_consent, Profile, ReliedItem, Result, Citations).

sensitive_information_notice(Profile, Result, Citations) :-
    implements(cn_pipl_art_30_p1),
    query_problems(Profile, no_item, Problems),
    answer_query(Problems, sensitive_information_notice, Profile, no_item, Result, Citations).

guardian_consent(Profile, ReliedItem, Result, Citations) :-
    implements(cn_pipl_art_31_p1),
    query_problems(Profile, relied_item(ReliedItem), Problems),
    answer_query(Problems, guardian_consent, Profile, ReliedItem, Result, Citations).

minor_processing_rules(Profile, Result, Citations) :-
    implements(cn_pipl_art_31_p2),
    query_problems(Profile, no_item, Problems),
    answer_query(Problems, minor_processing_rules, Profile, no_item, Result, Citations).

checklist_rows([service_refusal_requirement, notice_requirement, sensitive_conditions_requirement, sensitive_notice_requirement, minor_rules_requirement]).

row_provision(service_refusal_requirement, [cite(cn_pipl_art_16_p1)]).
row_provision(notice_requirement, [cite(cn_pipl_art_17_p1), cite(cn_pipl_art_18_p1), cite(cn_pipl_art_18_p2)]).
row_provision(sensitive_conditions_requirement, [cite(cn_pipl_art_28_p1), cite(cn_pipl_art_28_p2)]).
row_provision(sensitive_notice_requirement, [cite(cn_pipl_art_30_p1)]).
row_provision(minor_rules_requirement, [cite(cn_pipl_art_31_p2)]).

row_answer(service_refusal_requirement, Profile, Result, Citations) :-
    refusal_of_service(Profile, Result, Citations).
row_answer(notice_requirement, Profile, Result, Citations) :-
    notice_duty(Profile, Result, Citations).
row_answer(sensitive_conditions_requirement, Profile, Result, Citations) :-
    sensitive_processing_conditions(Profile, Result, Citations).
row_answer(sensitive_notice_requirement, Profile, Result, Citations) :-
    sensitive_information_notice(Profile, Result, Citations).
row_answer(minor_rules_requirement, Profile, Result, Citations) :-
    minor_processing_rules(Profile, Result, Citations).

row_status(no_refusal, met).
row_status(refusal_permitted, met).
row_status(notice_not_required, met).
row_status(notice_after_emergency_ends, met).
row_status(requirement_met, met).
row_status(not_sensitive, met).
row_status(conditions_met, met).
row_status(not_required, met).
row_status(refusal_prohibited, unmet(refusal_prohibited)).
row_status(requirement_not_met, unmet(requirement_not_met)).
row_status(conditions_not_met, unmet(conditions_not_met)).
row_status(pinned_text_not_applicable, unmet(pinned_text_not_applicable)).
row_status(input_problems(Problems), unmet(input_problems(Problems))).
row_status(indeterminate(MissingKeys), unknown(MissingKeys)).
row_status(needs_legal_review(open_textured(ProfileKey, _), _), unknown([ProfileKey])).

row_citations([], Provision, Provision).
row_citations([Citation|Citations], _, [Citation|Citations]).

pipl_lawful_bases_consent_checklist(Profile, Items) :-
    checklist_rows(RowIdentifiers),
    rows_items(RowIdentifiers, Profile, Items).

rows_items([], _, []).
rows_items([RowIdentifier|RowIdentifiers], Profile, [item(RowIdentifier, RowStatus, RowCitations)|Items]) :-
    row_answer(RowIdentifier, Profile, Result, ResultCitations),
    row_status(Result, RowStatus),
    row_provision(RowIdentifier, Provision),
    row_citations(ResultCitations, Provision, RowCitations),
    rows_items(RowIdentifiers, Profile, Items).

row_flags(met, false, false).
row_flags(unmet(_), true, false).
row_flags(unknown(_), false, true).

items_flags([], false, false).
items_flags([item(_, RowStatus, _)|Items], HasUnmet, HasUnknown) :-
    row_flags(RowStatus, RowUnmet, RowUnknown),
    items_flags(Items, LaterUnmet, LaterUnknown),
    truth_or(RowUnmet, LaterUnmet, HasUnmet),
    truth_or(RowUnknown, LaterUnknown, HasUnknown).

status_from_flags(true, _, checklist_breached).
status_from_flags(false, true, checklist_open).
status_from_flags(false, false, checklist_satisfied).

checklist_citations(Items, Citations) :-
    findall(Citation, (member(item(_, _, RowCitations), Items), member(Citation, RowCitations)), Collected),
    sort(Collected, Citations).

gate_state(not_stated, judged).
gate_state(stated(true), judged).
gate_state(stated(false), not_applicable).

decide_pipl_lawful_bases_consent(Profile, pipl_lawful_bases_consent_verdict(input_rejected, [])) :-
    pipl_lawful_bases_consent_input_problems(Profile, [_|_]).
decide_pipl_lawful_bases_consent(Profile, pipl_lawful_bases_consent_verdict(pinned_text_not_applicable, [])) :-
    implements(cn_pipl_art_74_p1),
    pipl_lawful_bases_consent_input_problems(Profile, []),
    key_state(Profile, pinned_text_in_force_at_processing, State),
    gate_state(State, not_applicable).
decide_pipl_lawful_bases_consent(Profile, pipl_lawful_bases_consent_verdict(Status, Citations)) :-
    pipl_lawful_bases_consent_input_problems(Profile, []),
    key_state(Profile, pinned_text_in_force_at_processing, State),
    gate_state(State, judged),
    pipl_lawful_bases_consent_checklist(Profile, Items),
    items_flags(Items, HasUnmet, HasUnknown),
    status_from_flags(HasUnmet, HasUnknown, Status),
    checklist_citations(Items, Citations).

pipl_lawful_bases_consent_status(Profile, Status) :-
    decide_pipl_lawful_bases_consent(Profile, pipl_lawful_bases_consent_verdict(Status, _Citations)).

pipl_lawful_bases_consent_decision_resolvable(Profile) :-
    decide_pipl_lawful_bases_consent(Profile, _Verdict).

test(an_empty_profile_names_the_pinned_key_in_lawful_basis) :-
    findall(Result - Citations, lawful_basis([], consent, Result, Citations), Answers),
    Answers == [indeterminate([pinned_text_in_force_at_processing]) - []].
test(an_empty_profile_names_the_pinned_key_in_notice_duty) :-
    findall(Result - Citations, notice_duty([], Result, Citations), Answers),
    Answers == [indeterminate([pinned_text_in_force_at_processing]) - []].
test(a_text_not_in_force_is_not_applicable) :-
    findall(Result - Citations, separate_consent([attribute(pinned_text_in_force_at_processing, false)], consent, Result, Citations), Answers),
    Answers == [pinned_text_not_applicable - []].
test(consent_obtained_meets_item_one) :-
    findall(Result - Citations, lawful_basis([attribute(pinned_text_in_force_at_processing, true), attribute(consent_obtained, true)], consent, Result, Citations), Answers),
    Answers == [basis_met - [cite(cn_pipl_art_13_p1), cite(cn_pipl_art_13_p1_i1), cite(cn_pipl_art_13_p1_i2), cite(cn_pipl_art_13_p1_i3), cite(cn_pipl_art_13_p1_i4), cite(cn_pipl_art_13_p1_i5), cite(cn_pipl_art_13_p1_i6), cite(cn_pipl_art_13_p1_i7)]].
test(disclosed_scope_denied_settles_basis_not_met) :-
    lawful_basis([attribute(pinned_text_in_force_at_processing, true), attribute(disclosed_information_within_reasonable_scope, false)], disclosed_information, basis_not_met, _).
test(disclosed_scope_unsure_names_the_disclosure_first) :-
    lawful_basis([attribute(pinned_text_in_force_at_processing, true), attribute(disclosed_information_within_reasonable_scope, unsure)], disclosed_information, Result, []),
    Result == indeterminate([information_disclosed_by_individual_or_lawfully]).
test(an_unsure_necessity_goes_to_a_lawyer) :-
    findall(Result - Citations, lawful_basis([attribute(pinned_text_in_force_at_processing, true), attribute(necessary_for_contract_or_human_resources, unsure)], contract_or_human_resources, Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(necessary_for_contract_or_human_resources, cite(cn_pipl_art_13_p1_i2)), [inputs_relied_on([necessary_for_contract_or_human_resources - unsure])]) - []].
test(consent_rules_do_not_apply_to_another_item) :-
    consent_validity([attribute(pinned_text_in_force_at_processing, true)], contract_or_human_resources, not_required, [cite(cn_pipl_art_14_p1), cite(cn_pipl_art_14_p2)]).
test(a_false_judgement_makes_consent_not_valid) :-
    consent_validity([attribute(pinned_text_in_force_at_processing, true), attribute(consent_voluntary, false)], consent, consent_not_valid, [cite(cn_pipl_art_14_p1)]).
test(a_change_without_renewed_consent) :-
    consent_validity([attribute(pinned_text_in_force_at_processing, true), attribute(consent_fully_informed, true), attribute(consent_voluntary, true), attribute(consent_explicit, true), attribute(purposes_methods_or_categories_changed, true), attribute(consent_obtained_again_after_change, false)], consent, renewed_consent_required, _).
test(renewed_consent_settles_the_change_key) :-
    consent_validity([attribute(pinned_text_in_force_at_processing, true), attribute(consent_fully_informed, true), attribute(consent_voluntary, true), attribute(consent_explicit, true), attribute(consent_obtained_again_after_change, true)], consent, consent_valid, _).
test(a_complete_notice_meets_article_seventeen) :-
    notice_duty([attribute(pinned_text_in_force_at_processing, true), attribute(confidentiality_or_no_notice_prescribed_by_law, false), attribute(emergency_prevents_timely_notice, false), attribute(notice_given_before_processing, true), attribute(notice_covers_listed_matters, true), attribute(notice_prominent_clear_and_truthful, true), attribute(changes_notified, true), attribute(processing_rules_public_and_easy_to_consult, true)], requirement_met, _).
test(an_untold_change_names_whether_a_matter_changed) :-
    notice_duty([attribute(pinned_text_in_force_at_processing, true), attribute(confidentiality_or_no_notice_prescribed_by_law, false), attribute(emergency_prevents_timely_notice, false), attribute(notice_given_before_processing, true), attribute(notice_covers_listed_matters, true), attribute(notice_prominent_clear_and_truthful, true), attribute(changes_notified, false)], Result, []),
    Result == indeterminate([notified_matters_changed]).
test(an_emergency_delays_the_notice) :-
    notice_duty([attribute(pinned_text_in_force_at_processing, true), attribute(confidentiality_or_no_notice_prescribed_by_law, false), attribute(emergency_prevents_timely_notice, true)], notice_after_emergency_ends, [cite(cn_pipl_art_18_p2)]).
test(a_met_contract_item_lifts_separate_consent) :-
    separate_consent([attribute(pinned_text_in_force_at_processing, true), attribute(necessary_for_contract_or_human_resources, true)], contract_or_human_resources, not_required, [cite(cn_pipl_art_13_p2), cite(cn_pipl_art_28_p1), cite(cn_pipl_art_29_p1)]).
test(separate_consent_met_without_written_rule) :-
    separate_consent([attribute(pinned_text_in_force_at_processing, true), attribute(sensitive_personal_information, true), attribute(separate_consent_obtained, true), attribute(written_consent_prescribed_by_law, false)], consent, requirement_met, [cite(cn_pipl_art_29_p1)]).
test(a_missing_written_consent_is_not_met) :-
    separate_consent([attribute(pinned_text_in_force_at_processing, true), attribute(sensitive_personal_information, true), attribute(written_consent_prescribed_by_law, true), attribute(written_consent_obtained, false)], consent, requirement_not_met, [cite(cn_pipl_art_29_p1)]).
test(guardian_consent_asked_last) :-
    guardian_consent([attribute(pinned_text_in_force_at_processing, true), attribute(individual_under_fourteen, true)], consent, Result, []),
    Result == indeterminate([guardian_consent_obtained]).
test(guardian_consent_refers_an_unsure_item) :-
    guardian_consent([attribute(pinned_text_in_force_at_processing, true), attribute(individual_under_fourteen, true), attribute(guardian_consent_obtained, true), attribute(necessary_for_contract_or_human_resources, unsure)], contract_or_human_resources, Result, []),
    Result == needs_legal_review(open_textured(necessary_for_contract_or_human_resources, cite(cn_pipl_art_13_p1_i2)), [inputs_relied_on([necessary_for_contract_or_human_resources - unsure])]).
test(a_failed_condition_for_a_child) :-
    sensitive_processing_conditions([attribute(pinned_text_in_force_at_processing, true), attribute(individual_under_fourteen, true), attribute(specific_purpose_for_sensitive_information, true), attribute(sufficient_necessity_for_sensitive_information, false)], conditions_not_met, _).
test(added_notice_names_the_confidentiality_key) :-
    sensitive_information_notice([attribute(pinned_text_in_force_at_processing, true), attribute(individual_under_fourteen, true)], Result, []),
    Result == indeterminate([confidentiality_or_no_notice_prescribed_by_law]).
test(minor_rules_not_required_for_an_adult) :-
    minor_processing_rules([attribute(pinned_text_in_force_at_processing, true), attribute(individual_under_fourteen, false)], not_required, [cite(cn_pipl_art_31_p2)]).
test(input_problems_come_first_with_the_item) :-
    findall(Result - Citations, lawful_basis([attribute(colour, red)], banana, Result, Citations), Answers),
    Answers == [input_problems([unknown_key(colour), wrong_type(item)]) - []].
test(an_unbound_item_is_a_wrong_type) :-
    lawful_basis([], _, Result, []),
    Result == input_problems([wrong_type(item)]).
test(an_unsure_crisp_key_is_a_wrong_type) :-
    refusal_of_service([attribute(service_refused_over_consent, unsure)], Result, []),
    Result == input_problems([wrong_type(service_refused_over_consent)]).
test(a_satisfied_checklist) :-
    decide_pipl_lawful_bases_consent([attribute(pinned_text_in_force_at_processing, true), attribute(service_refused_over_consent, false), attribute(confidentiality_or_no_notice_prescribed_by_law, true), attribute(individual_under_fourteen, false), attribute(sensitive_personal_information, false)], pipl_lawful_bases_consent_verdict(checklist_satisfied, _)).
test(a_prohibited_refusal_breaches_the_checklist) :-
    pipl_lawful_bases_consent_status([attribute(pinned_text_in_force_at_processing, true), attribute(service_refused_over_consent, true), attribute(processing_necessary_for_service, false)], checklist_breached).
test(a_non_list_profile_is_rejected) :-
    decide_pipl_lawful_bases_consent(not_a_list, pipl_lawful_bases_consent_verdict(input_rejected, [])).
test(the_status_values_are_listed) :-
    pipl_lawful_bases_consent_status_values(StatusValues),
    member(checklist_open, StatusValues).

test(consent_obtained_is_not_basis_not_met, fail) :-
    lawful_basis([attribute(pinned_text_in_force_at_processing, true), attribute(consent_obtained, true)], consent, basis_not_met, _).
test(a_satisfied_checklist_is_not_breached, fail) :-
    decide_pipl_lawful_bases_consent([attribute(pinned_text_in_force_at_processing, true), attribute(service_refused_over_consent, false), attribute(confidentiality_or_no_notice_prescribed_by_law, true), attribute(individual_under_fourteen, false), attribute(sensitive_personal_information, false)], pipl_lawful_bases_consent_verdict(checklist_breached, _)).
