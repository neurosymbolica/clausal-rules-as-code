% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_oversight_fixtures, [dora_ctpp_oversight_subject/1, dora_ctpp_oversight_profile_for/2, dora_ctpp_oversight_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ctpp_oversight_dora_ctpp_oversight, [decide_dora_ctpp_oversight/2]).

dora_ctpp_oversight_subject(designated_planning_subcontracting).
dora_ctpp_oversight_subject(designated_not_planning_subcontracting).
dora_ctpp_oversight_subject(not_designated).
dora_ctpp_oversight_subject(designation_unstated).
dora_ctpp_oversight_subject(powers_one_point_four_fact_false).
dora_ctpp_oversight_subject(oversight_plan_window_last_day).
dora_ctpp_oversight_subject(oversight_plan_window_day_after).
dora_ctpp_oversight_subject(oversight_plan_window_day_before_start).
dora_ctpp_oversight_subject(recommendation_window_last_day).
dora_ctpp_oversight_subject(recommendation_window_day_after).
dora_ctpp_oversight_subject(penalty_first_day).
dora_ctpp_oversight_subject(penalty_day_before_first_day).
dora_ctpp_oversight_subject(penalty_recommendation_measure).
dora_ctpp_oversight_subject(penalty_full_compliance).
dora_ctpp_oversight_subject(limits_august_month_end).
dora_ctpp_oversight_subject(limits_leap_february).
dora_ctpp_oversight_subject(limits_zero_turnover).
dora_ctpp_oversight_subject(limits_days_unstated).
dora_ctpp_oversight_subject(input_problems_profile).
dora_ctpp_oversight_subject(input_corrected_profile).

dora_ctpp_oversight_profile_for(designated_planning_subcontracting, [attribute(provider_designated_as_critical, true), attribute(annual_oversight_plan_adopted_and_notified, true), attribute(oversight_activities_completed, true), attribute(provider_plans_further_subcontracting_arrangement, true), attribute(envisaged_subcontractor_is_ict_provider_or_subcontractor_in_third_country, true), attribute(subcontracting_concerns_critical_or_important_functions, true), attribute(lead_overseer_deems_clear_and_serious_risk, true)]).
dora_ctpp_oversight_profile_for(designated_not_planning_subcontracting, [attribute(provider_designated_as_critical, true), attribute(annual_oversight_plan_adopted_and_notified, false), attribute(oversight_activities_completed, false), attribute(provider_plans_further_subcontracting_arrangement, false)]).
dora_ctpp_oversight_profile_for(not_designated, [attribute(provider_designated_as_critical, false), attribute(provider_plans_further_subcontracting_arrangement, false)]).
dora_ctpp_oversight_profile_for(designation_unstated, [attribute(annual_oversight_plan_adopted_and_notified, true)]).
dora_ctpp_oversight_profile_for(powers_one_point_four_fact_false, [attribute(provider_designated_as_critical, true), attribute(oversight_activities_completed, true), attribute(provider_plans_further_subcontracting_arrangement, true), attribute(envisaged_subcontractor_is_ict_provider_or_subcontractor_in_third_country, true), attribute(subcontracting_concerns_critical_or_important_functions, true), attribute(lead_overseer_deems_clear_and_serious_risk, false)]).
dora_ctpp_oversight_profile_for(oversight_plan_window_last_day, [attribute(provider_designated_as_critical, true), attribute(provider_plans_further_subcontracting_arrangement, false), attribute(response_window, oversight_plan_statement), attribute(draft_oversight_plan_received_on, date(2025, 3, 10)), attribute(assessment_date, date(2025, 3, 25))]).
dora_ctpp_oversight_profile_for(oversight_plan_window_day_after, [attribute(provider_designated_as_critical, true), attribute(provider_plans_further_subcontracting_arrangement, false), attribute(response_window, oversight_plan_statement), attribute(draft_oversight_plan_received_on, date(2025, 3, 10)), attribute(assessment_date, date(2025, 3, 26))]).
dora_ctpp_oversight_profile_for(oversight_plan_window_day_before_start, [attribute(provider_designated_as_critical, true), attribute(provider_plans_further_subcontracting_arrangement, false), attribute(response_window, oversight_plan_statement), attribute(draft_oversight_plan_received_on, date(2025, 3, 10)), attribute(assessment_date, date(2025, 3, 9))]).
dora_ctpp_oversight_profile_for(recommendation_window_last_day, [attribute(provider_designated_as_critical, true), attribute(provider_plans_further_subcontracting_arrangement, false), attribute(response_window, recommendation_information), attribute(draft_oversight_plan_received_on, date(2025, 3, 10)), attribute(recommendation_information_opportunity_given_on, date(2025, 1, 15)), attribute(assessment_date, date(2025, 2, 14))]).
dora_ctpp_oversight_profile_for(recommendation_window_day_after, [attribute(provider_designated_as_critical, true), attribute(provider_plans_further_subcontracting_arrangement, false), attribute(response_window, recommendation_information), attribute(recommendation_information_opportunity_given_on, date(2025, 1, 15)), attribute(assessment_date, date(2025, 2, 15))]).
dora_ctpp_oversight_profile_for(penalty_first_day, [attribute(provider_designated_as_critical, true), attribute(provider_plans_further_subcontracting_arrangement, false), attribute(measure_power, information_request), attribute(measure_compliance, partial), attribute(measure_notification_received_on, date(2025, 1, 1)), attribute(assessment_date, date(2025, 2, 1))]).
dora_ctpp_oversight_profile_for(penalty_day_before_first_day, [attribute(provider_designated_as_critical, true), attribute(provider_plans_further_subcontracting_arrangement, false), attribute(measure_power, information_request), attribute(measure_compliance, partial), attribute(measure_notification_received_on, date(2025, 1, 1)), attribute(assessment_date, date(2025, 1, 31))]).
dora_ctpp_oversight_profile_for(penalty_recommendation_measure, [attribute(provider_designated_as_critical, true), attribute(provider_plans_further_subcontracting_arrangement, false), attribute(measure_power, recommendation), attribute(measure_compliance, none), attribute(measure_notification_received_on, date(2025, 1, 1)), attribute(assessment_date, date(2025, 6, 1))]).
dora_ctpp_oversight_profile_for(penalty_full_compliance, [attribute(provider_designated_as_critical, true), attribute(provider_plans_further_subcontracting_arrangement, false), attribute(measure_power, inspection), attribute(measure_compliance, full), attribute(measure_notification_received_on, date(2025, 1, 1)), attribute(assessment_date, date(2025, 2, 1))]).
dora_ctpp_oversight_profile_for(limits_august_month_end, [attribute(provider_designated_as_critical, true), attribute(provider_plans_further_subcontracting_arrangement, false), attribute(penalty_decision_notified_on, date(2025, 8, 31)), attribute(preceding_business_year_worldwide_turnover, 1000), attribute(preceding_business_year_length_in_days, 366)]).
dora_ctpp_oversight_profile_for(limits_leap_february, [attribute(provider_designated_as_critical, true), attribute(provider_plans_further_subcontracting_arrangement, false), attribute(penalty_decision_notified_on, date(2027, 8, 31)), attribute(preceding_business_year_worldwide_turnover, 36500000), attribute(preceding_business_year_length_in_days, 365)]).
dora_ctpp_oversight_profile_for(limits_zero_turnover, [attribute(provider_designated_as_critical, true), attribute(provider_plans_further_subcontracting_arrangement, false), attribute(penalty_decision_notified_on, date(2025, 1, 15)), attribute(preceding_business_year_worldwide_turnover, 0)]).
dora_ctpp_oversight_profile_for(limits_days_unstated, [attribute(provider_designated_as_critical, true), attribute(provider_plans_further_subcontracting_arrangement, false), attribute(penalty_decision_notified_on, date(2025, 1, 15)), attribute(preceding_business_year_worldwide_turnover, 1)]).
dora_ctpp_oversight_profile_for(input_problems_profile, [attribute(provider_designated_as_critical, true), attribute(penalty_decision_notified_on, date(2024, 2, 30)), attribute(preceding_business_year_length_in_days, 0), attribute(oversight_activities_completed, true), attribute(oversight_activities_completed, false), attribute(provider_plans_further_subcontracting_arrangement, false), attribute(foreign_key_not_in_contract, 1)]).
dora_ctpp_oversight_profile_for(input_corrected_profile, [attribute(provider_designated_as_critical, true), attribute(penalty_decision_notified_on, date(2024, 2, 29)), attribute(preceding_business_year_length_in_days, 365), attribute(oversight_activities_completed, true), attribute(provider_plans_further_subcontracting_arrangement, false)]).

dora_ctpp_oversight_assess(Subject, Result) :-
    dora_ctpp_oversight_profile_for(Subject, Profile),
    decide_dora_ctpp_oversight(Profile, Result).
