% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_oversight_followup_fees_and_cooperation_queries, [dora_oversight_followup_fees_and_cooperation_profile_keys/1, dora_oversight_followup_fees_and_cooperation_what_if/4, provider_designated_as_critical/0, recommendations_issued_to_provider/0, recommendations_received_on/0, provider_response/0, provider_response_given_on/0, lead_overseer_deems_explanation_insufficient/0, competent_authority_deems_risks_not_addressed/0, possible_decision_notification_given/0, possible_decision_notification_received_on/0, appropriate_contractual_arrangements_in_place/0, suspension_decision_taken/0, termination_required/0, audited_figures_with_financial_entity_revenues_given_in_time/0, audited_figures_with_union_revenues_given_in_time/0, revenue_in_reporting_currency_minor_units/0, reporting_currency_minor_units_per_unit/0, euro_rate_currency_units_numerator/0, euro_rate_currency_units_denominator/0, overall_annual_costs_estimated/0, turnover_coefficient_numerator/0, turnover_coefficient_denominator/0, fee_year_is_first_year_of_designation/0, provider_on_first_published_list/0, first_list_overall_estimated_expenditure/0, first_list_number_of_designated_providers/0, designation_date/0, designation_requested_under_article_31_11/0, fee_year/0, subject_to_oversight_on_1_january/0, fee_paid/0, fee_paid_on/0, assessment_date/0, intention_to_follow/0, reasoned_explanation/0, no_response/0, not_designated_as_critical/0, no_recommendations_issued/0, no_decision_ground/0, notification_of_possible_decision_required_first/0, contractual_arrangements_address_risks/0, suspension_or_termination_decision_available/0, no_opt_in_fee/0, union_revenues_from_listed_services_to_financial_entities/0, union_turnover_from_listed_services_any_clients/0, worldwide_turnover_from_listed_services/0, worldwide_turnover_any_clients/0, no_timely_notification/0, explanation_not_deemed_sufficient/0, provider_notify_intention_or_explain_non_compliance/0, competent_authority_inform_financial_entity_of_identified_risks/0, financial_entity_take_identified_risks_into_account/0, competent_authority_notify_possibility_of_decision/0, financial_entity_suspend_use_of_service/0, financial_entity_terminate_contractual_arrangements/0, competent_authority_grant_period_to_adjust_arrangements/0, provider_cooperate_fully_with_impacted_financial_entities/0, required/1, response_period_running/1, intention_to_follow_notified_in_time/1, reasoned_explanation_given_in_time/1, public_disclosure_ground/2, decision_waiting_period_running/1, annual_oversight_fee/1, first_published_list_fee/1, first_year_of_designation_fee/1, opt_in_fee/1, turnover_in_euro/1, payment_due_by/1, paid_in_time/1, paid_late/1, payment_overdue/1, amount/2, date/3, indeterminate/1, input_problems/1, unknown_key/1, wrong_type/1, duplicate_key/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_kernel, [dora_oversight_followup_fees_and_cooperation_input_problems/2]).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_dora_oversight_followup_fees_and_cooperation, [dora_oversight_followup_fees_and_cooperation_status/2]).

dora_oversight_followup_fees_and_cooperation_profile_keys([provider_designated_as_critical, recommendations_issued_to_provider, recommendations_received_on, provider_response, provider_response_given_on, lead_overseer_deems_explanation_insufficient, competent_authority_deems_risks_not_addressed, possible_decision_notification_given, possible_decision_notification_received_on, appropriate_contractual_arrangements_in_place, suspension_decision_taken, termination_required, audited_figures_with_financial_entity_revenues_given_in_time, audited_figures_with_union_revenues_given_in_time, revenue_in_reporting_currency_minor_units, reporting_currency_minor_units_per_unit, euro_rate_currency_units_numerator, euro_rate_currency_units_denominator, overall_annual_costs_estimated, turnover_coefficient_numerator, turnover_coefficient_denominator, fee_year_is_first_year_of_designation, provider_on_first_published_list, first_list_overall_estimated_expenditure, first_list_number_of_designated_providers, designation_date, designation_requested_under_article_31_11, fee_year, subject_to_oversight_on_1_january, fee_paid, fee_paid_on, assessment_date]).

provider_designated_as_critical.

recommendations_issued_to_provider.

recommendations_received_on.

provider_response.

provider_response_given_on.

lead_overseer_deems_explanation_insufficient.

competent_authority_deems_risks_not_addressed.

possible_decision_notification_given.

possible_decision_notification_received_on.

appropriate_contractual_arrangements_in_place.

suspension_decision_taken.

termination_required.

audited_figures_with_financial_entity_revenues_given_in_time.

audited_figures_with_union_revenues_given_in_time.

revenue_in_reporting_currency_minor_units.

reporting_currency_minor_units_per_unit.

euro_rate_currency_units_numerator.

euro_rate_currency_units_denominator.

overall_annual_costs_estimated.

turnover_coefficient_numerator.

turnover_coefficient_denominator.

fee_year_is_first_year_of_designation.

provider_on_first_published_list.

first_list_overall_estimated_expenditure.

first_list_number_of_designated_providers.

designation_date.

designation_requested_under_article_31_11.

fee_year.

subject_to_oversight_on_1_january.

fee_paid.

fee_paid_on.

assessment_date.

intention_to_follow.

reasoned_explanation.

no_response.

not_designated_as_critical.

no_recommendations_issued.

no_decision_ground.

notification_of_possible_decision_required_first.

contractual_arrangements_address_risks.

suspension_or_termination_decision_available.

no_opt_in_fee.

union_revenues_from_listed_services_to_financial_entities.

union_turnover_from_listed_services_any_clients.

worldwide_turnover_from_listed_services.

worldwide_turnover_any_clients.

no_timely_notification.

explanation_not_deemed_sufficient.

provider_notify_intention_or_explain_non_compliance.

competent_authority_inform_financial_entity_of_identified_risks.

financial_entity_take_identified_risks_into_account.

competent_authority_notify_possibility_of_decision.

financial_entity_suspend_use_of_service.

financial_entity_terminate_contractual_arrangements.

competent_authority_grant_period_to_adjust_arrangements.

provider_cooperate_fully_with_impacted_financial_entities.

date(Year, Month, Day) :-
    integer(Year),
    integer(Month),
    integer(Day),
    Month >= 1,
    Month =< 12,
    Day >= 1,
    Day =< 31.

amount(Numerator, Denominator) :-
    integer(Numerator),
    integer(Denominator),
    Numerator >= 0,
    Denominator >= 1.

day_term(date(Year, Month, Day)) :-
    date(Year, Month, Day).

amount_term(amount(Numerator, Denominator)) :-
    amount(Numerator, Denominator).

disclosure_ground(no_timely_notification).
disclosure_ground(explanation_not_deemed_sufficient).

required(Duties) :-
    clausal_is_list(Duties),
    Duties = [_|_].

response_period_running(LastDay) :-
    day_term(LastDay).

intention_to_follow_notified_in_time(LastDay) :-
    day_term(LastDay).

reasoned_explanation_given_in_time(LastDay) :-
    day_term(LastDay).

public_disclosure_ground(Ground, LastDay) :-
    disclosure_ground(Ground),
    day_term(LastDay).

decision_waiting_period_running(LastDay) :-
    day_term(LastDay).

annual_oversight_fee(Amount) :-
    amount_term(Amount).

first_published_list_fee(Amount) :-
    amount_term(Amount).

first_year_of_designation_fee(Amount) :-
    amount_term(Amount).

opt_in_fee(Amount) :-
    amount_term(Amount).

turnover_in_euro(Amount) :-
    amount_term(Amount).

payment_due_by(LastDay) :-
    day_term(LastDay).

paid_in_time(LastDay) :-
    day_term(LastDay).

paid_late(LastDay) :-
    day_term(LastDay).

payment_overdue(LastDay) :-
    day_term(LastDay).

indeterminate(MissingKeys) :-
    MissingKeys = [MissingKey],
    atom(MissingKey).

input_problems(Problems) :-
    clausal_is_list(Problems),
    Problems = [_|_].

unknown_key(Key) :-
    dora_oversight_followup_fees_and_cooperation_profile_keys(ContractKeys),
    outside_contract_keys(Key, ContractKeys).

outside_contract_keys(_, []).
outside_contract_keys(Key, [ContractKey|ContractKeys]) :-
    Key \== ContractKey,
    outside_contract_keys(Key, ContractKeys).

wrong_type(profile).
wrong_type(Key) :-
    atom(Key),
    dora_oversight_followup_fees_and_cooperation_profile_keys(ContractKeys),
    member(Key, ContractKeys).

duplicate_key(Key) :-
    atom(Key),
    dora_oversight_followup_fees_and_cooperation_profile_keys(ContractKeys),
    member(Key, ContractKeys).

dora_oversight_followup_fees_and_cooperation_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    dora_oversight_followup_fees_and_cooperation_input_problems(Profile, Problems),
    hypothesis_profile(Problems, Profile, OverriddenKey, NewValue, Hypothesis),
    dora_oversight_followup_fees_and_cooperation_status(Hypothesis, NewStatus).

hypothesis_profile([wrong_type(profile)], Profile, _, _, Profile).
hypothesis_profile(Problems, Profile, OverriddenKey, NewValue, Hypothesis) :-
    dif(Problems, [wrong_type(profile)]),
    attribute_override(Profile, OverriddenKey, NewValue, Hypothesis).

attribute_override([], OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)]).
attribute_override([attribute(ProfileKey, _)|Attributes], OverriddenKey, NewValue, Hypothesis) :-
    ProfileKey == OverriddenKey,
    attribute_override(Attributes, OverriddenKey, NewValue, Hypothesis).
attribute_override([attribute(ProfileKey, KeptValue)|Attributes], OverriddenKey, NewValue, [attribute(ProfileKey, KeptValue)|Hypothesis]) :-
    ProfileKey \== OverriddenKey,
    attribute_override(Attributes, OverriddenKey, NewValue, Hypothesis).

test(what_if_a_late_payment_had_been_in_time) :-
    dora_oversight_followup_fees_and_cooperation_what_if([attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, false), attribute(fee_year, 2025), attribute(subject_to_oversight_on_1_january, true), attribute(fee_paid, true), attribute(fee_paid_on, date(2025, 5, 1))], fee_paid_on, date(2025, 4, 30), Status),
    Status == compliant.
test(what_if_a_payment_in_time_had_been_late) :-
    dora_oversight_followup_fees_and_cooperation_what_if([attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, false), attribute(fee_year, 2025), attribute(subject_to_oversight_on_1_january, true), attribute(fee_paid, true), attribute(fee_paid_on, date(2025, 4, 30))], fee_paid_on, date(2025, 5, 1), Status),
    Status == non_compliant.
test(what_if_answers_once) :-
    findall(Status, dora_oversight_followup_fees_and_cooperation_what_if([attribute(provider_designated_as_critical, true)], provider_designated_as_critical, false, Status), Statuses),
    Statuses == [not_designated_as_critical].
test(what_if_on_a_profile_that_is_not_a_list) :-
    dora_oversight_followup_fees_and_cooperation_what_if(not_a_profile, fee_paid, true, Status),
    Status == input_rejected.
test(the_profile_keys_are_thirty_two) :-
    dora_oversight_followup_fees_and_cooperation_profile_keys(Keys),
    length(Keys, 32).
test(a_root_atom_is_served) :-
    not_designated_as_critical.
test(a_result_term_builds_and_destructures) :-
    Result = annual_oversight_fee(amount(5000000, 1)),
    Result = annual_oversight_fee(amount(Numerator, Denominator)),
    Numerator =:= 5000000,
    Denominator =:= 1.
test(a_result_constructor_is_served) :-
    annual_oversight_fee(amount(5000000, 1)).
test(the_result_constructors_are_served) :-
    amount(1000, 3),
    date(2025, 4, 30),
    paid_in_time(date(2025, 4, 30)),
    public_disclosure_ground(no_timely_notification, date(2025, 3, 11)),
    required([provider_notify_intention_or_explain_non_compliance]),
    indeterminate([fee_year]),
    input_problems([wrong_type(fee_year)]),
    wrong_type(fee_year),
    wrong_type(profile),
    duplicate_key(fee_paid),
    unknown_key(colour).

test(a_negative_amount_is_not_an_amount, fail) :-
    amount(-1, 1).
test(a_contract_key_is_not_an_unknown_key, fail) :-
    unknown_key(fee_year).
