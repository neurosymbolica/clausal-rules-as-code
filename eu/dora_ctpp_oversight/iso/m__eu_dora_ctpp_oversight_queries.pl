% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_oversight_queries, [dora_ctpp_oversight_profile_keys/1, dora_ctpp_oversight_what_if/4, provider_designated_as_critical/0, response_window/0, draft_oversight_plan_received_on/0, annual_oversight_plan_adopted_and_notified/0, oversight_activities_completed/0, provider_plans_further_subcontracting_arrangement/0, envisaged_subcontractor_is_ict_provider_or_subcontractor_in_third_country/0, subcontracting_concerns_critical_or_important_functions/0, lead_overseer_deems_clear_and_serious_risk/0, recommendation_information_opportunity_given_on/0, measure_power/0, measure_compliance/0, measure_notification_received_on/0, penalty_decision_notified_on/0, preceding_business_year_worldwide_turnover/0, preceding_business_year_length_in_days/0, assessment_date/0, oversight_plan_statement/0, recommendation_information/0, information_request/0, general_investigation/0, inspection/0, remediation_report_request/0, recommendation/0, full/0, partial/0, none/0, not_designated_as_critical/0, no_penalty_ground_recommendation/0, no_penalty_ground_full_compliance/0, penalty_decision_required/0, lead_overseer_agreement_required/0, no_article_33_5_condition/0, transmit_subcontracting_information_to_lead_overseer/0, cooperate_in_good_faith_with_lead_overseer/0, request_information_and_documentation/0, conduct_general_investigations_and_inspections/0, request_remediation_reports/0, issue_recommendations/0, recommend_refraining_from_further_subcontracting/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ctpp_oversight_kernel, [dora_ctpp_oversight_input_problems/2]).
:- use_module(m__eu_dora_ctpp_oversight_dora_ctpp_oversight, [dora_ctpp_oversight_status/2]).

dora_ctpp_oversight_profile_keys([provider_designated_as_critical, response_window, draft_oversight_plan_received_on, annual_oversight_plan_adopted_and_notified, oversight_activities_completed, provider_plans_further_subcontracting_arrangement, envisaged_subcontractor_is_ict_provider_or_subcontractor_in_third_country, subcontracting_concerns_critical_or_important_functions, lead_overseer_deems_clear_and_serious_risk, recommendation_information_opportunity_given_on, measure_power, measure_compliance, measure_notification_received_on, penalty_decision_notified_on, preceding_business_year_worldwide_turnover, preceding_business_year_length_in_days, assessment_date]).

dora_ctpp_oversight_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    attributes_without_key(Profile, OverriddenKey, KeptAttributes),
    append(KeptAttributes, [attribute(OverriddenKey, NewValue)], Hypothesis),
    dora_ctpp_oversight_status(Hypothesis, NewStatus).

attributes_without_key([], _, []).
attributes_without_key([attribute(AttributeKey, _)|Attributes], OverriddenKey, Kept) :-
    AttributeKey == OverriddenKey,
    attributes_without_key(Attributes, OverriddenKey, Kept).
attributes_without_key([attribute(AttributeKey, AttributeValue)|Attributes], OverriddenKey, [attribute(AttributeKey, AttributeValue)|Kept]) :-
    AttributeKey \== OverriddenKey,
    attributes_without_key(Attributes, OverriddenKey, Kept).

provider_designated_as_critical.

response_window.

draft_oversight_plan_received_on.

annual_oversight_plan_adopted_and_notified.

oversight_activities_completed.

provider_plans_further_subcontracting_arrangement.

envisaged_subcontractor_is_ict_provider_or_subcontractor_in_third_country.

subcontracting_concerns_critical_or_important_functions.

lead_overseer_deems_clear_and_serious_risk.

recommendation_information_opportunity_given_on.

measure_power.

measure_compliance.

measure_notification_received_on.

penalty_decision_notified_on.

preceding_business_year_worldwide_turnover.

preceding_business_year_length_in_days.

assessment_date.

oversight_plan_statement.

recommendation_information.

information_request.

general_investigation.

inspection.

remediation_report_request.

recommendation.

full.

partial.

none.

not_designated_as_critical.

no_penalty_ground_recommendation.

no_penalty_ground_full_compliance.

penalty_decision_required.

lead_overseer_agreement_required.

no_article_33_5_condition.

transmit_subcontracting_information_to_lead_overseer.

cooperate_in_good_faith_with_lead_overseer.

request_information_and_documentation.

conduct_general_investigations_and_inspections.

request_remediation_reports.

issue_recommendations.

recommend_refraining_from_further_subcontracting.

test(what_if_designation_turns_not_applicable_into_required) :-
    dora_ctpp_oversight_what_if([attribute(provider_designated_as_critical, false), attribute(provider_plans_further_subcontracting_arrangement, false)], provider_designated_as_critical, true, required).
test(what_if_replaces_a_duplicated_key) :-
    findall(Status, dora_ctpp_oversight_what_if([attribute(provider_designated_as_critical, true), attribute(provider_designated_as_critical, false)], provider_designated_as_critical, false, Status), Statuses),
    Statuses == [not_applicable].
test(profile_keys_are_the_seventeen) :-
    dora_ctpp_oversight_profile_keys(Keys),
    length(Keys, 17).
test(root_atoms_are_facts) :-
    not_designated_as_critical,
    provider_designated_as_critical,
    recommend_refraining_from_further_subcontracting.

test(what_if_designation_is_not_still_not_applicable, fail) :-
    dora_ctpp_oversight_what_if([attribute(provider_designated_as_critical, false), attribute(provider_plans_further_subcontracting_arrangement, false)], provider_designated_as_critical, true, not_applicable).
