% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_lawful_bases_consent_queries, [pipl_lawful_bases_consent_profile_keys/1, pipl_lawful_bases_consent_what_if/4, pinned_text_in_force_at_processing/0, consent_obtained/0, necessary_for_contract_or_human_resources/0, necessary_for_statutory_duty_or_obligation/0, necessary_for_public_health_or_emergency_protection/0, news_reporting_within_reasonable_scope/0, information_disclosed_by_individual_or_lawfully/0, disclosed_information_within_reasonable_scope/0, other_case_prescribed_by_law/0, consent_fully_informed/0, consent_voluntary/0, consent_explicit/0, purposes_methods_or_categories_changed/0, consent_obtained_again_after_change/0, convenient_withdrawal_method_provided/0, service_refused_over_consent/0, processing_necessary_for_service/0, confidentiality_or_no_notice_prescribed_by_law/0, emergency_prevents_timely_notice/0, notice_given_before_processing/0, notice_covers_listed_matters/0, notice_prominent_clear_and_truthful/0, notified_matters_changed/0, changes_notified/0, notice_given_by_processing_rules/0, processing_rules_public_and_easy_to_consult/0, individual_under_fourteen/0, sensitive_personal_information/0, specific_purpose_for_sensitive_information/0, sufficient_necessity_for_sensitive_information/0, strict_protection_measures_taken/0, separate_consent_obtained/0, written_consent_prescribed_by_law/0, written_consent_obtained/0, necessity_and_impact_notified/0, guardian_consent_obtained/0, dedicated_processing_rules_adopted/0, consent/0, contract_or_human_resources/0, statutory_duty_or_obligation/0, public_health_or_emergency_protection/0, public_interest_news_reporting/0, disclosed_information/0, other_law_or_administrative_regulation/0, unsure/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__cn_pipl_lawful_bases_consent_kernel, [pipl_lawful_bases_consent_input_problems/2]).
:- use_module(m__cn_pipl_lawful_bases_consent_pipl_lawful_bases_consent, [pipl_lawful_bases_consent_status/2]).

pinned_text_in_force_at_processing.

consent_obtained.

necessary_for_contract_or_human_resources.

necessary_for_statutory_duty_or_obligation.

necessary_for_public_health_or_emergency_protection.

news_reporting_within_reasonable_scope.

information_disclosed_by_individual_or_lawfully.

disclosed_information_within_reasonable_scope.

other_case_prescribed_by_law.

consent_fully_informed.

consent_voluntary.

consent_explicit.

purposes_methods_or_categories_changed.

consent_obtained_again_after_change.

convenient_withdrawal_method_provided.

service_refused_over_consent.

processing_necessary_for_service.

confidentiality_or_no_notice_prescribed_by_law.

emergency_prevents_timely_notice.

notice_given_before_processing.

notice_covers_listed_matters.

notice_prominent_clear_and_truthful.

notified_matters_changed.

changes_notified.

notice_given_by_processing_rules.

processing_rules_public_and_easy_to_consult.

individual_under_fourteen.

sensitive_personal_information.

specific_purpose_for_sensitive_information.

sufficient_necessity_for_sensitive_information.

strict_protection_measures_taken.

separate_consent_obtained.

written_consent_prescribed_by_law.

written_consent_obtained.

necessity_and_impact_notified.

guardian_consent_obtained.

dedicated_processing_rules_adopted.

consent.

contract_or_human_resources.

statutory_duty_or_obligation.

public_health_or_emergency_protection.

public_interest_news_reporting.

disclosed_information.

other_law_or_administrative_regulation.

unsure.

pipl_lawful_bases_consent_profile_keys([pinned_text_in_force_at_processing, consent_obtained, necessary_for_contract_or_human_resources, necessary_for_statutory_duty_or_obligation, necessary_for_public_health_or_emergency_protection, news_reporting_within_reasonable_scope, information_disclosed_by_individual_or_lawfully, disclosed_information_within_reasonable_scope, other_case_prescribed_by_law, consent_fully_informed, consent_voluntary, consent_explicit, purposes_methods_or_categories_changed, consent_obtained_again_after_change, convenient_withdrawal_method_provided, service_refused_over_consent, processing_necessary_for_service, confidentiality_or_no_notice_prescribed_by_law, emergency_prevents_timely_notice, notice_given_before_processing, notice_covers_listed_matters, notice_prominent_clear_and_truthful, notified_matters_changed, changes_notified, notice_given_by_processing_rules, processing_rules_public_and_easy_to_consult, individual_under_fourteen, sensitive_personal_information, specific_purpose_for_sensitive_information, sufficient_necessity_for_sensitive_information, strict_protection_measures_taken, separate_consent_obtained, written_consent_prescribed_by_law, written_consent_obtained, necessity_and_impact_notified, guardian_consent_obtained, dedicated_processing_rules_adopted]).

pipl_lawful_bases_consent_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    clausal_is_list(Profile),
    replace_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    pipl_lawful_bases_consent_status(Hypothesis, NewStatus).

replace_attribute([], ProfileKey, NewValue, [attribute(ProfileKey, NewValue)]).
replace_attribute([attribute(ElementKey, _)|Elements], ProfileKey, NewValue, Hypothesis) :-
    ElementKey == ProfileKey,
    replace_attribute(Elements, ProfileKey, NewValue, Hypothesis).
replace_attribute([attribute(ElementKey, ElementValue)|Elements], ProfileKey, NewValue, [attribute(ElementKey, ElementValue)|Hypothesis]) :-
    ElementKey \== ProfileKey,
    replace_attribute(Elements, ProfileKey, NewValue, Hypothesis).

test(the_schema_has_thirty_seven_keys) :-
    pipl_lawful_bases_consent_profile_keys(ProfileKeys),
    length(ProfileKeys, 37).
test(a_necessary_processing_lifts_the_breach) :-
    pipl_lawful_bases_consent_what_if([attribute(pinned_text_in_force_at_processing, true), attribute(service_refused_over_consent, true), attribute(processing_necessary_for_service, false), attribute(confidentiality_or_no_notice_prescribed_by_law, true), attribute(individual_under_fourteen, false), attribute(sensitive_personal_information, false)], processing_necessary_for_service, true, checklist_satisfied).
test(the_override_replaces_without_duplicating) :-
    replace_attribute([attribute(consent_obtained, false), attribute(individual_under_fourteen, false)], consent_obtained, true, Hypothesis),
    Hypothesis == [attribute(individual_under_fourteen, false), attribute(consent_obtained, true)].
test(the_gate_set_false_is_not_applicable) :-
    pipl_lawful_bases_consent_what_if([attribute(pinned_text_in_force_at_processing, true)], pinned_text_in_force_at_processing, false, pinned_text_not_applicable).
test(the_root_atoms_are_served) :-
    consent,
    other_law_or_administrative_regulation,
    unsure,
    dedicated_processing_rules_adopted.

test(the_gate_set_false_is_not_open, fail) :-
    pipl_lawful_bases_consent_what_if([attribute(pinned_text_in_force_at_processing, true)], pinned_text_in_force_at_processing, false, checklist_open).
