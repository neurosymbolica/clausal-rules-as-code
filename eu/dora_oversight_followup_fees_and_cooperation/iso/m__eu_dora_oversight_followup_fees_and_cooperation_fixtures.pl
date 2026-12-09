% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_oversight_followup_fees_and_cooperation_fixtures, [dora_oversight_followup_fees_and_cooperation_subject/1, dora_oversight_followup_fees_and_cooperation_profile_for/2, dora_oversight_followup_fees_and_cooperation_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_dora_oversight_followup_fees_and_cooperation, [decide_dora_oversight_followup_fees_and_cooperation/2]).

dora_oversight_followup_fees_and_cooperation_subject(Subject) :-
    subject_bundle(Subject, _, _).

dora_oversight_followup_fees_and_cooperation_profile_for(Subject, Profile) :-
    subject_bundle(Subject, BundleName, ExtraAttributes),
    bundle_attributes(BundleName, BundleAttributes),
    append(BundleAttributes, ExtraAttributes, Profile).

bundle_attributes(empty, []).
bundle_attributes(designated_with_payment, [attribute(provider_designated_as_critical, true), attribute(fee_year, 2025), attribute(subject_to_oversight_on_1_january, true), attribute(fee_paid, true), attribute(fee_paid_on, date(2025, 4, 1))]).
bundle_attributes(designated_with_no_recommendations, [attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, false)]).
bundle_attributes(answered_provider, [attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, true), attribute(recommendations_received_on, date(2025, 1, 10)), attribute(provider_response, intention_to_follow), attribute(provider_response_given_on, date(2025, 2, 1)), attribute(fee_year, 2025), attribute(subject_to_oversight_on_1_january, true), attribute(fee_paid, true), attribute(fee_paid_on, date(2025, 4, 1))]).
bundle_attributes(settled_provider, [attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, false), attribute(fee_year, 2025), attribute(subject_to_oversight_on_1_january, true), attribute(fee_paid, true), attribute(fee_paid_on, date(2025, 4, 1))]).

subject_bundle(response_intention_on_last_day, designated_with_payment, [attribute(recommendations_issued_to_provider, true), attribute(recommendations_received_on, date(2025, 1, 10)), attribute(provider_response, intention_to_follow), attribute(provider_response_given_on, date(2025, 3, 11))]).
subject_bundle(response_intention_one_day_late, designated_with_payment, [attribute(recommendations_issued_to_provider, true), attribute(recommendations_received_on, date(2025, 1, 10)), attribute(provider_response, intention_to_follow), attribute(provider_response_given_on, date(2025, 3, 12))]).
subject_bundle(response_leap_year_on_last_day, designated_with_payment, [attribute(recommendations_issued_to_provider, true), attribute(recommendations_received_on, date(2024, 1, 1)), attribute(provider_response, intention_to_follow), attribute(provider_response_given_on, date(2024, 3, 1))]).
subject_bundle(response_leap_year_one_day_late, designated_with_payment, [attribute(recommendations_issued_to_provider, true), attribute(recommendations_received_on, date(2024, 1, 1)), attribute(provider_response, intention_to_follow), attribute(provider_response_given_on, date(2024, 3, 2))]).
subject_bundle(response_none_on_last_day, designated_with_payment, [attribute(recommendations_issued_to_provider, true), attribute(recommendations_received_on, date(2025, 1, 10)), attribute(provider_response, no_response), attribute(assessment_date, date(2025, 3, 11))]).
subject_bundle(response_none_one_day_after, designated_with_payment, [attribute(recommendations_issued_to_provider, true), attribute(recommendations_received_on, date(2025, 1, 10)), attribute(provider_response, no_response), attribute(assessment_date, date(2025, 3, 12))]).
subject_bundle(response_explanation_sufficient, designated_with_payment, [attribute(recommendations_issued_to_provider, true), attribute(recommendations_received_on, date(2025, 1, 10)), attribute(provider_response, reasoned_explanation), attribute(provider_response_given_on, date(2025, 2, 1)), attribute(lead_overseer_deems_explanation_insufficient, false)]).
subject_bundle(response_explanation_insufficient, designated_with_payment, [attribute(recommendations_issued_to_provider, true), attribute(recommendations_received_on, date(2025, 1, 10)), attribute(provider_response, reasoned_explanation), attribute(provider_response_given_on, date(2025, 2, 1)), attribute(lead_overseer_deems_explanation_insufficient, true)]).
subject_bundle(response_receipt_date_unstated, designated_with_payment, [attribute(recommendations_issued_to_provider, true)]).
subject_bundle(response_absent_after_period, designated_with_payment, [attribute(recommendations_issued_to_provider, true), attribute(recommendations_received_on, date(2025, 1, 10)), attribute(provider_response_given_on, date(2025, 4, 1)), attribute(assessment_date, date(2025, 4, 2))]).
subject_bundle(response_absent_assessment_in_period, designated_with_payment, [attribute(recommendations_issued_to_provider, true), attribute(recommendations_received_on, date(2025, 1, 10)), attribute(provider_response_given_on, date(2025, 4, 1)), attribute(assessment_date, date(2025, 3, 11))]).
subject_bundle(payment_on_thirtieth_of_april, designated_with_no_recommendations, [attribute(fee_year, 2025), attribute(subject_to_oversight_on_1_january, true), attribute(fee_paid, true), attribute(fee_paid_on, date(2025, 4, 30))]).
subject_bundle(payment_on_first_of_may, designated_with_no_recommendations, [attribute(fee_year, 2025), attribute(subject_to_oversight_on_1_january, true), attribute(fee_paid, true), attribute(fee_paid_on, date(2025, 5, 1))]).
subject_bundle(payment_unpaid_on_last_day_of_year, designated_with_no_recommendations, [attribute(fee_year, 2025), attribute(subject_to_oversight_on_1_january, false), attribute(fee_paid, false), attribute(assessment_date, date(2025, 12, 31))]).
subject_bundle(payment_unpaid_after_year_end, designated_with_no_recommendations, [attribute(fee_year, 2025), attribute(subject_to_oversight_on_1_january, false), attribute(fee_paid, false), attribute(assessment_date, date(2026, 1, 1))]).
subject_bundle(payment_fee_year_1899_rejected, designated_with_no_recommendations, [attribute(fee_year, 1899), attribute(subject_to_oversight_on_1_january, true), attribute(fee_paid, true), attribute(fee_paid_on, date(1900, 4, 1))]).
subject_bundle(payment_fee_year_1900_accepted, designated_with_no_recommendations, [attribute(fee_year, 1900), attribute(subject_to_oversight_on_1_january, true), attribute(fee_paid, true), attribute(fee_paid_on, date(1900, 4, 1))]).
subject_bundle(payment_fee_year_2200_rejected, designated_with_no_recommendations, [attribute(fee_year, 2200), attribute(subject_to_oversight_on_1_january, true), attribute(fee_paid, true), attribute(fee_paid_on, date(2199, 4, 1))]).
subject_bundle(payment_fee_year_2199_accepted, designated_with_no_recommendations, [attribute(fee_year, 2199), attribute(subject_to_oversight_on_1_january, true), attribute(fee_paid, true), attribute(fee_paid_on, date(2199, 4, 1))]).
subject_bundle(payment_paid_on_unstated, designated_with_no_recommendations, [attribute(fee_year, 2025), attribute(subject_to_oversight_on_1_january, true), attribute(fee_paid, true)]).
subject_bundle(provider_designation_unstated, empty, []).
subject_bundle(provider_not_designated, empty, [attribute(provider_designated_as_critical, false)]).
subject_bundle(duties_without_finding, answered_provider, [attribute(competent_authority_deems_risks_not_addressed, false)]).
subject_bundle(duties_with_finding_and_no_decision, answered_provider, [attribute(competent_authority_deems_risks_not_addressed, true), attribute(suspension_decision_taken, false), attribute(termination_required, false)]).
subject_bundle(duties_with_suspension, answered_provider, [attribute(competent_authority_deems_risks_not_addressed, true), attribute(suspension_decision_taken, true), attribute(termination_required, false)]).
subject_bundle(duties_with_termination, answered_provider, [attribute(competent_authority_deems_risks_not_addressed, true), attribute(suspension_decision_taken, false), attribute(termination_required, true)]).
subject_bundle(duties_with_suspension_and_termination, answered_provider, [attribute(competent_authority_deems_risks_not_addressed, true), attribute(suspension_decision_taken, true), attribute(termination_required, true)]).
subject_bundle(duties_suspension_unstated, answered_provider, [attribute(competent_authority_deems_risks_not_addressed, true)]).
subject_bundle(decision_notification_required_first, answered_provider, [attribute(competent_authority_deems_risks_not_addressed, true), attribute(possible_decision_notification_given, false)]).
subject_bundle(decision_waiting_on_last_day, answered_provider, [attribute(competent_authority_deems_risks_not_addressed, true), attribute(possible_decision_notification_given, true), attribute(possible_decision_notification_received_on, date(2025, 1, 10)), attribute(assessment_date, date(2025, 3, 11))]).
subject_bundle(decision_available_day_after, answered_provider, [attribute(competent_authority_deems_risks_not_addressed, true), attribute(possible_decision_notification_given, true), attribute(possible_decision_notification_received_on, date(2025, 1, 10)), attribute(assessment_date, date(2025, 3, 12)), attribute(appropriate_contractual_arrangements_in_place, false)]).
subject_bundle(decision_arrangements_in_place, answered_provider, [attribute(competent_authority_deems_risks_not_addressed, true), attribute(possible_decision_notification_given, true), attribute(possible_decision_notification_received_on, date(2025, 1, 10)), attribute(assessment_date, date(2025, 3, 12)), attribute(appropriate_contractual_arrangements_in_place, true)]).
subject_bundle(annual_fee_product_at_floor, settled_provider, [attribute(fee_year_is_first_year_of_designation, false), attribute(overall_annual_costs_estimated, 5000000), attribute(turnover_coefficient_numerator, 1)]).
subject_bundle(annual_fee_product_one_cent_above_floor, settled_provider, [attribute(fee_year_is_first_year_of_designation, false), attribute(overall_annual_costs_estimated, 5000001), attribute(turnover_coefficient_numerator, 1), attribute(turnover_coefficient_denominator, 1)]).
subject_bundle(annual_fee_quotient_one_cent_above_floor, settled_provider, [attribute(fee_year_is_first_year_of_designation, false), attribute(overall_annual_costs_estimated, 10000002), attribute(turnover_coefficient_numerator, 1), attribute(turnover_coefficient_denominator, 2)]).
subject_bundle(annual_fee_quotient_below_floor, settled_provider, [attribute(fee_year_is_first_year_of_designation, false), attribute(overall_annual_costs_estimated, 9999999), attribute(turnover_coefficient_numerator, 1), attribute(turnover_coefficient_denominator, 2)]).
subject_bundle(annual_fee_denominator_unstated, settled_provider, [attribute(fee_year_is_first_year_of_designation, false), attribute(overall_annual_costs_estimated, 10000002), attribute(turnover_coefficient_numerator, 1)]).
subject_bundle(first_published_list_equal_share, settled_provider, [attribute(fee_year_is_first_year_of_designation, true), attribute(provider_on_first_published_list, true), attribute(first_list_overall_estimated_expenditure, 1000000000), attribute(first_list_number_of_designated_providers, 15)]).
subject_bundle(first_year_from_first_of_january_2024, settled_provider, [attribute(fee_year_is_first_year_of_designation, true), attribute(provider_on_first_published_list, false), attribute(first_list_overall_estimated_expenditure, 1000), attribute(first_list_number_of_designated_providers, 3), attribute(designation_date, date(2024, 1, 1))]).
subject_bundle(first_year_from_thirty_first_of_december_2024, settled_provider, [attribute(fee_year_is_first_year_of_designation, true), attribute(provider_on_first_published_list, false), attribute(first_list_overall_estimated_expenditure, 1000), attribute(first_list_number_of_designated_providers, 3), attribute(designation_date, date(2024, 12, 31))]).
subject_bundle(first_year_from_first_of_july_2025, settled_provider, [attribute(fee_year_is_first_year_of_designation, true), attribute(provider_on_first_published_list, false), attribute(first_list_overall_estimated_expenditure, 365000000), attribute(first_list_number_of_designated_providers, 1), attribute(designation_date, date(2025, 7, 1))]).
subject_bundle(opt_in_requested, settled_provider, [attribute(designation_requested_under_article_31_11, true)]).
subject_bundle(opt_in_not_requested, settled_provider, [attribute(designation_requested_under_article_31_11, false)]).
subject_bundle(turnover_basis_both_figures, settled_provider, [attribute(audited_figures_with_financial_entity_revenues_given_in_time, true), attribute(audited_figures_with_union_revenues_given_in_time, true)]).
subject_bundle(turnover_basis_financial_entity_figures_only, settled_provider, [attribute(audited_figures_with_financial_entity_revenues_given_in_time, true), attribute(audited_figures_with_union_revenues_given_in_time, false)]).
subject_bundle(turnover_basis_union_figures_only, settled_provider, [attribute(audited_figures_with_financial_entity_revenues_given_in_time, false), attribute(audited_figures_with_union_revenues_given_in_time, true)]).
subject_bundle(turnover_basis_neither_figure, settled_provider, [attribute(audited_figures_with_financial_entity_revenues_given_in_time, false), attribute(audited_figures_with_union_revenues_given_in_time, false)]).
subject_bundle(turnover_converted_exactly, settled_provider, [attribute(revenue_in_reporting_currency_minor_units, 123456), attribute(reporting_currency_minor_units_per_unit, 100), attribute(euro_rate_currency_units_numerator, 108), attribute(euro_rate_currency_units_denominator, 100)]).
subject_bundle(turnover_already_in_euro, settled_provider, [attribute(revenue_in_reporting_currency_minor_units, 5000), attribute(reporting_currency_minor_units_per_unit, 100), attribute(euro_rate_currency_units_numerator, 1), attribute(euro_rate_currency_units_denominator, 1)]).
subject_bundle(turnover_zero_revenue, settled_provider, [attribute(revenue_in_reporting_currency_minor_units, 0)]).

dora_oversight_followup_fees_and_cooperation_assess(Subject, Result) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(Subject, Profile),
    decide_dora_oversight_followup_fees_and_cooperation(Profile, Result).
