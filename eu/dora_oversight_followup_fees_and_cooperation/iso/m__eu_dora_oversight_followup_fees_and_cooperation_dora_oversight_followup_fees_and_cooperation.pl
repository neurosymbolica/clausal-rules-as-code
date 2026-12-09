% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_oversight_followup_fees_and_cooperation_dora_oversight_followup_fees_and_cooperation, [ctpp_recommendation_response_status/3, recommendation_follow_up_duties_required/3, suspension_or_termination_decision_status/3, ctpp_annual_oversight_fee/3, ict_provider_opt_in_fee/3, ctpp_applicable_turnover_basis/3, ctpp_turnover_in_euro/3, ctpp_oversight_fee_payment_status/3, decide_dora_oversight_followup_fees_and_cooperation/2, dora_oversight_followup_fees_and_cooperation_status/2, dora_oversight_followup_fees_and_cooperation_checklist/2, dora_oversight_followup_fees_and_cooperation_decision_resolvable/1, dora_oversight_followup_fees_and_cooperation_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_kernel, [dora_oversight_followup_fees_and_cooperation_input_problems/2, kernel_date_plus_days/3, kernel_date_on_or_before/2, kernel_date_after/2, kernel_days_to_year_end_inclusive/2, kernel_year_days/2, kernel_reduced_amount/3]).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_citations, [implements/1]).

dora_oversight_followup_fees_and_cooperation_status_values([compliant, non_compliant, compliance_undetermined, not_designated_as_critical, input_rejected]).

statutory_period_days(provider_response_period, 60, cite(eu_reg_2022_2554_art_42_1)).
statutory_period_days(decision_waiting_period, 60, cite(eu_reg_2022_2554_art_42_4)).

minimum_annual_oversight_fee_eur_cents(5000000, cite(eu_reg_2024_1505_art_3_3)).

fixed_opt_in_fee_eur_cents(5000000, cite(eu_reg_2024_1505_art_4_3)).

euro_cents_per_euro(100, cite(eu_reg_2024_1505_art_2_4)).

payment_last_day_of_year(true, 4, 30, cite(eu_reg_2024_1505_art_5_3)).
payment_last_day_of_year(false, 12, 31, cite(eu_reg_2024_1505_art_5_3)).

duty_citation(provider_notify_intention_or_explain_non_compliance, cite(eu_reg_2022_2554_art_42_1)).
duty_citation(competent_authority_inform_financial_entity_of_identified_risks, cite(eu_reg_2022_2554_art_42_3)).
duty_citation(financial_entity_take_identified_risks_into_account, cite(eu_reg_2022_2554_art_42_3)).
duty_citation(competent_authority_notify_possibility_of_decision, cite(eu_reg_2022_2554_art_42_4)).
duty_citation(financial_entity_suspend_use_of_service, cite(eu_reg_2022_2554_art_42_6)).
duty_citation(financial_entity_terminate_contractual_arrangements, cite(eu_reg_2022_2554_art_42_6)).
duty_citation(competent_authority_grant_period_to_adjust_arrangements, cite(eu_reg_2022_2554_art_42_8)).
duty_citation(provider_cooperate_fully_with_impacted_financial_entities, cite(eu_reg_2022_2554_art_42_9)).

query_citations(ctpp_recommendation_response_status, [cite(eu_reg_2022_2554_art_42_1), cite(eu_reg_2022_2554_art_42_2)]).
query_citations(recommendation_follow_up_duties_required, [cite(eu_reg_2022_2554_art_42_1), cite(eu_reg_2022_2554_art_42_3)]).
query_citations(suspension_or_termination_decision_status, [cite(eu_reg_2022_2554_art_42_4), cite(eu_reg_2022_2554_art_42_6)]).
query_citations(ctpp_annual_oversight_fee, [cite(eu_reg_2022_2554_art_43_1), cite(eu_reg_2024_1505_art_3_1), cite(eu_reg_2024_1505_art_3_2), cite(eu_reg_2024_1505_art_3_3), cite(eu_reg_2024_1505_art_4_1), cite(eu_reg_2024_1505_art_4_2)]).
query_citations(ict_provider_opt_in_fee, [cite(eu_reg_2024_1505_art_4_3)]).
query_citations(ctpp_applicable_turnover_basis, [cite(eu_reg_2024_1505_art_2_1), cite(eu_reg_2024_1505_art_2_2), cite(eu_reg_2024_1505_art_2_3)]).
query_citations(ctpp_turnover_in_euro, [cite(eu_reg_2024_1505_art_2_4)]).
query_citations(ctpp_oversight_fee_payment_status, [cite(eu_reg_2024_1505_art_5_1), cite(eu_reg_2024_1505_art_5_3), cite(eu_reg_2024_1505_art_5_4)]).

profile_lookup(Profile, ProfileKey, present(Value)) :-
    profile_get(Profile, ProfileKey, Value).
profile_lookup(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).

attach_citations(final(Result), FixedCitations, Result, FixedCitations).
attach_citations(final(Result, Citations), _, Result, Citations).
attach_citations(pending(Status), _, Status, []).

day_timing(GivenDate, LastDay, on_or_before) :-
    kernel_date_on_or_before(GivenDate, LastDay).
day_timing(GivenDate, LastDay, after) :-
    kernel_date_after(GivenDate, LastDay).

provision_marker(eu_reg_2022_2554_art_42_1) :-
    implements(eu_reg_2022_2554_art_42_1).
provision_marker(eu_reg_2022_2554_art_42_6) :-
    implements(eu_reg_2022_2554_art_42_6).
provision_marker(eu_reg_2022_2554_art_43_1) :-
    implements(eu_reg_2022_2554_art_43_1).
provision_marker(eu_reg_2024_1505_art_2_1) :-
    implements(eu_reg_2024_1505_art_2_1).
provision_marker(eu_reg_2024_1505_art_2_4) :-
    implements(eu_reg_2024_1505_art_2_4).
provision_marker(eu_reg_2024_1505_art_5_1) :-
    implements(eu_reg_2024_1505_art_5_1).

designated_query(_, _, _, Profile, input_problems([FirstProblem|LaterProblems]), []) :-
    dora_oversight_followup_fees_and_cooperation_input_problems(Profile, [FirstProblem|LaterProblems]).
designated_query(QueryName, ProvisionKey, Continuation, Profile, Result, Citations) :-
    dora_oversight_followup_fees_and_cooperation_input_problems(Profile, []),
    query_citations(QueryName, FixedCitations),
    profile_lookup(Profile, provider_designated_as_critical, Designation),
    designation_outcome(Designation, Profile, ProvisionKey, Continuation, Outcome),
    attach_citations(Outcome, FixedCitations, Result, Citations).

designation_outcome(absent, _, _, _, pending(indeterminate([provider_designated_as_critical]))).
designation_outcome(present(false), _, ProvisionKey, _, final(not_designated_as_critical)) :-
    provision_marker(ProvisionKey).
designation_outcome(present(true), Profile, ProvisionKey, Continuation, Outcome) :-
    provision_marker(ProvisionKey),
    call(Continuation, Profile, Outcome).

issue_outcome(absent, _, _, _, pending(indeterminate([recommendations_issued_to_provider]))).
issue_outcome(present(false), _, ProvisionKey, _, final(no_recommendations_issued)) :-
    provision_marker(ProvisionKey).
issue_outcome(present(true), Profile, ProvisionKey, Continuation, Outcome) :-
    provision_marker(ProvisionKey),
    call(Continuation, Profile, Outcome).

period_last_day(provider_response_period, StartDate, LastDay) :-
    implements(eu_reg_2022_2554_art_42_1),
    statutory_period_days(provider_response_period, PeriodDays, _),
    kernel_date_plus_days(StartDate, PeriodDays, LastDay).
period_last_day(decision_waiting_period, StartDate, LastDay) :-
    implements(eu_reg_2022_2554_art_42_4),
    statutory_period_days(decision_waiting_period, PeriodDays, _),
    kernel_date_plus_days(StartDate, PeriodDays, LastDay).

ctpp_recommendation_response_status(Profile, Result, Citations) :-
    designated_query(ctpp_recommendation_response_status, eu_reg_2022_2554_art_42_1, response_after_designation, Profile, Result, Citations).

response_after_designation(Profile, Outcome) :-
    profile_lookup(Profile, recommendations_issued_to_provider, Issued),
    issue_outcome(Issued, Profile, eu_reg_2022_2554_art_42_1, response_after_issue, Outcome).

response_after_issue(Profile, Outcome) :-
    profile_lookup(Profile, recommendations_received_on, Received),
    response_after_receipt(Received, Profile, Outcome).

response_after_receipt(absent, _, pending(indeterminate([recommendations_received_on]))).
response_after_receipt(present(ReceivedDate), Profile, Outcome) :-
    implements(eu_reg_2022_2554_art_42_1),
    period_last_day(provider_response_period, ReceivedDate, LastDay),
    profile_lookup(Profile, provider_response, Response),
    profile_lookup(Profile, provider_response_given_on, GivenOn),
    profile_lookup(Profile, assessment_date, Assessment),
    response_outcome(Response, GivenOn, Assessment, Profile, LastDay, Outcome).

response_outcome(absent, GivenOn, Assessment, _, LastDay, Outcome) :-
    implements(eu_reg_2022_2554_art_42_2),
    both_after_t(GivenOn, Assessment, LastDay, BothAfter),
    absent_response_outcome(BothAfter, LastDay, Outcome).
response_outcome(present(no_response), _, absent, _, _, pending(indeterminate([assessment_date]))).
response_outcome(present(no_response), _, present(AssessmentDate), _, LastDay, Outcome) :-
    implements(eu_reg_2022_2554_art_42_2),
    day_timing(AssessmentDate, LastDay, Timing),
    no_response_outcome(Timing, LastDay, Outcome).
response_outcome(present(Response), absent, _, _, _, pending(indeterminate([provider_response_given_on]))) :-
    responded(Response).
response_outcome(present(Response), present(GivenDate), _, Profile, LastDay, Outcome) :-
    implements(eu_reg_2022_2554_art_42_1),
    responded(Response),
    day_timing(GivenDate, LastDay, Timing),
    given_response_outcome(Timing, Response, Profile, LastDay, Outcome).

responded(intention_to_follow).
responded(reasoned_explanation).

absent_response_outcome(true, LastDay, final(public_disclosure_ground(no_timely_notification, LastDay))) :-
    implements(eu_reg_2022_2554_art_42_2).
absent_response_outcome(false, _, pending(indeterminate([provider_response]))).

no_response_outcome(on_or_before, LastDay, final(response_period_running(LastDay))) :-
    implements(eu_reg_2022_2554_art_42_1).
no_response_outcome(after, LastDay, final(public_disclosure_ground(no_timely_notification, LastDay))) :-
    implements(eu_reg_2022_2554_art_42_2).

given_response_outcome(after, _, _, LastDay, final(public_disclosure_ground(no_timely_notification, LastDay))) :-
    implements(eu_reg_2022_2554_art_42_2).
given_response_outcome(on_or_before, intention_to_follow, _, LastDay, final(intention_to_follow_notified_in_time(LastDay))) :-
    implements(eu_reg_2022_2554_art_42_1).
given_response_outcome(on_or_before, reasoned_explanation, Profile, LastDay, Outcome) :-
    implements(eu_reg_2022_2554_art_42_2),
    profile_lookup(Profile, lead_overseer_deems_explanation_insufficient, Insufficient),
    explanation_outcome(Insufficient, LastDay, Outcome).

explanation_outcome(absent, _, pending(indeterminate([lead_overseer_deems_explanation_insufficient]))).
explanation_outcome(present(true), LastDay, final(public_disclosure_ground(explanation_not_deemed_sufficient, LastDay))) :-
    implements(eu_reg_2022_2554_art_42_2).
explanation_outcome(present(false), LastDay, final(reasoned_explanation_given_in_time(LastDay))) :-
    implements(eu_reg_2022_2554_art_42_1).

both_after_t(absent, _, _, false).
both_after_t(present(_), absent, _, false).
both_after_t(present(GivenDate), present(AssessmentDate), LastDay, BothAfter) :-
    day_timing(GivenDate, LastDay, GivenTiming),
    day_timing(AssessmentDate, LastDay, AssessmentTiming),
    both_after_timings(GivenTiming, AssessmentTiming, BothAfter).

both_after_timings(after, after, true).
both_after_timings(after, on_or_before, false).
both_after_timings(on_or_before, _, false).

recommendation_follow_up_duties_required(Profile, Result, Citations) :-
    designated_query(recommendation_follow_up_duties_required, eu_reg_2022_2554_art_42_1, duties_after_designation, Profile, Result, Citations).

duties_after_designation(Profile, Outcome) :-
    profile_lookup(Profile, recommendations_issued_to_provider, Issued),
    issue_outcome(Issued, Profile, eu_reg_2022_2554_art_42_1, duties_after_issue, Outcome).

duties_after_issue(Profile, Outcome) :-
    profile_lookup(Profile, competent_authority_deems_risks_not_addressed, RisksNotAddressed),
    profile_lookup(Profile, suspension_decision_taken, Suspension),
    profile_lookup(Profile, termination_required, Termination),
    duties_outcome(RisksNotAddressed, Suspension, Termination, Outcome).

duties_outcome(absent, _, _, pending(indeterminate([competent_authority_deems_risks_not_addressed]))).
duties_outcome(present(false), _, _, Outcome) :-
    implements(eu_reg_2022_2554_art_42_3),
    standing_duties(StandingDuties),
    required_outcome(StandingDuties, Outcome).
duties_outcome(present(true), absent, _, pending(indeterminate([suspension_decision_taken]))).
duties_outcome(present(true), present(_), absent, pending(indeterminate([termination_required]))).
duties_outcome(present(true), present(SuspensionTaken), present(TerminationRequired), Outcome) :-
    implements(eu_reg_2022_2554_art_42_4),
    standing_duties(StandingDuties),
    decision_duties(SuspensionTaken, TerminationRequired, DecisionDuties),
    append(StandingDuties, [competent_authority_notify_possibility_of_decision|DecisionDuties], Duties),
    required_outcome(Duties, Outcome).

standing_duties([provider_notify_intention_or_explain_non_compliance, competent_authority_inform_financial_entity_of_identified_risks, financial_entity_take_identified_risks_into_account]) :-
    implements(eu_reg_2022_2554_art_42_3).

decision_duties(false, false, []) :-
    implements(eu_reg_2022_2554_art_42_4).
decision_duties(true, false, [financial_entity_suspend_use_of_service, competent_authority_grant_period_to_adjust_arrangements, provider_cooperate_fully_with_impacted_financial_entities]) :-
    implements(eu_reg_2022_2554_art_42_6).
decision_duties(false, true, [financial_entity_terminate_contractual_arrangements, competent_authority_grant_period_to_adjust_arrangements, provider_cooperate_fully_with_impacted_financial_entities]) :-
    implements(eu_reg_2022_2554_art_42_6).
decision_duties(true, true, [financial_entity_suspend_use_of_service, financial_entity_terminate_contractual_arrangements, competent_authority_grant_period_to_adjust_arrangements, provider_cooperate_fully_with_impacted_financial_entities]) :-
    implements(eu_reg_2022_2554_art_42_6).

required_outcome(Duties, final(required(Duties), Citations)) :-
    findall(DutyCitation, (member(FollowUpDuty, Duties), duty_citation(FollowUpDuty, DutyCitation)), DutyCitations),
    sort(DutyCitations, Citations).

suspension_or_termination_decision_status(Profile, Result, Citations) :-
    designated_query(suspension_or_termination_decision_status, eu_reg_2022_2554_art_42_6, decision_after_designation, Profile, Result, Citations).

decision_after_designation(Profile, Outcome) :-
    profile_lookup(Profile, recommendations_issued_to_provider, Issued),
    issue_outcome(Issued, Profile, eu_reg_2022_2554_art_42_6, decision_after_issue, Outcome).

decision_after_issue(Profile, Outcome) :-
    profile_lookup(Profile, competent_authority_deems_risks_not_addressed, RisksNotAddressed),
    decision_ground_outcome(RisksNotAddressed, Profile, Outcome).

decision_ground_outcome(present(false), _, final(no_decision_ground)) :-
    implements(eu_reg_2022_2554_art_42_4).
decision_ground_outcome(absent, _, pending(indeterminate([competent_authority_deems_risks_not_addressed]))).
decision_ground_outcome(present(true), Profile, Outcome) :-
    implements(eu_reg_2022_2554_art_42_4),
    profile_lookup(Profile, possible_decision_notification_given, NotificationGiven),
    notification_outcome(NotificationGiven, Profile, Outcome).

notification_outcome(present(false), _, final(notification_of_possible_decision_required_first)) :-
    implements(eu_reg_2022_2554_art_42_6).
notification_outcome(absent, _, pending(indeterminate([possible_decision_notification_given]))).
notification_outcome(present(true), Profile, Outcome) :-
    implements(eu_reg_2022_2554_art_42_4),
    profile_lookup(Profile, possible_decision_notification_received_on, Received),
    profile_lookup(Profile, assessment_date, Assessment),
    waiting_outcome(Received, Assessment, Profile, Outcome).

waiting_outcome(absent, _, _, pending(indeterminate([possible_decision_notification_received_on]))).
waiting_outcome(present(_), absent, _, pending(indeterminate([assessment_date]))).
waiting_outcome(present(ReceivedDate), present(AssessmentDate), Profile, Outcome) :-
    implements(eu_reg_2022_2554_art_42_4),
    period_last_day(decision_waiting_period, ReceivedDate, LastDay),
    day_timing(AssessmentDate, LastDay, Timing),
    waiting_timing_outcome(Timing, Profile, LastDay, Outcome).

waiting_timing_outcome(on_or_before, _, LastDay, final(decision_waiting_period_running(LastDay))) :-
    implements(eu_reg_2022_2554_art_42_4).
waiting_timing_outcome(after, Profile, _, Outcome) :-
    implements(eu_reg_2022_2554_art_42_6),
    profile_lookup(Profile, appropriate_contractual_arrangements_in_place, Arrangements),
    arrangements_outcome(Arrangements, Outcome).

arrangements_outcome(absent, pending(indeterminate([appropriate_contractual_arrangements_in_place]))).
arrangements_outcome(present(true), final(contractual_arrangements_address_risks)) :-
    implements(eu_reg_2022_2554_art_42_4).
arrangements_outcome(present(false), final(suspension_or_termination_decision_available)) :-
    implements(eu_reg_2022_2554_art_42_6).

ctpp_annual_oversight_fee(Profile, Result, Citations) :-
    designated_query(ctpp_annual_oversight_fee, eu_reg_2022_2554_art_43_1, fee_after_designation, Profile, Result, Citations).

fee_after_designation(Profile, Outcome) :-
    profile_lookup(Profile, fee_year_is_first_year_of_designation, FirstYear),
    fee_year_outcome(FirstYear, Profile, Outcome).

fee_year_outcome(absent, _, pending(indeterminate([fee_year_is_first_year_of_designation]))).
fee_year_outcome(present(false), Profile, Outcome) :-
    implements(eu_reg_2024_1505_art_3_1),
    profile_lookup(Profile, overall_annual_costs_estimated, Costs),
    profile_lookup(Profile, turnover_coefficient_numerator, CoefficientNumerator),
    profile_lookup(Profile, turnover_coefficient_denominator, CoefficientDenominator),
    article_three_class(Costs, CoefficientNumerator, Class),
    article_three_outcome(Class, CoefficientDenominator, Outcome).
fee_year_outcome(present(true), Profile, Outcome) :-
    implements(eu_reg_2024_1505_art_4_1),
    profile_lookup(Profile, provider_on_first_published_list, OnFirstList),
    profile_lookup(Profile, first_list_overall_estimated_expenditure, Expenditure),
    profile_lookup(Profile, first_list_number_of_designated_providers, ProviderCount),
    profile_lookup(Profile, designation_date, Designation),
    article_four_outcome(OnFirstList, Expenditure, ProviderCount, Designation, Outcome).

article_three_class(present(Costs), _, minimum) :-
    implements(eu_reg_2024_1505_art_3_3),
    Costs #= 0.
article_three_class(present(Costs), present(CoefficientNumerator), minimum) :-
    implements(eu_reg_2024_1505_art_3_3),
    Costs #> 0,
    CoefficientNumerator #= 0.
article_three_class(absent, present(CoefficientNumerator), minimum) :-
    implements(eu_reg_2024_1505_art_3_3),
    CoefficientNumerator #= 0.
article_three_class(absent, absent, missing(overall_annual_costs_estimated)).
article_three_class(absent, present(CoefficientNumerator), missing(overall_annual_costs_estimated)) :-
    CoefficientNumerator #> 0.
article_three_class(present(Costs), absent, missing(turnover_coefficient_numerator)) :-
    Costs #> 0.
article_three_class(present(Costs), present(CoefficientNumerator), product(Product)) :-
    implements(eu_reg_2024_1505_art_3_1),
    Costs #> 0,
    CoefficientNumerator #> 0,
    Product #= Costs * CoefficientNumerator.

article_three_outcome(minimum, _, Outcome) :-
    implements(eu_reg_2024_1505_art_3_3),
    minimum_fee_outcome(Outcome).
article_three_outcome(missing(MissingKey), _, pending(indeterminate([MissingKey]))).
article_three_outcome(product(Product), _, Outcome) :-
    implements(eu_reg_2024_1505_art_3_3),
    minimum_annual_oversight_fee_eur_cents(Floor, _),
    Product #=< Floor,
    minimum_fee_outcome(Outcome).
article_three_outcome(product(Product), absent, pending(indeterminate([turnover_coefficient_denominator]))) :-
    minimum_annual_oversight_fee_eur_cents(Floor, _),
    Product #> Floor.
article_three_outcome(product(Product), present(CoefficientDenominator), Outcome) :-
    implements(eu_reg_2024_1505_art_3_2),
    minimum_annual_oversight_fee_eur_cents(Floor, _),
    Product #> Floor,
    coefficient_fee_outcome(Product, CoefficientDenominator, Floor, Outcome).

coefficient_fee_outcome(Product, CoefficientDenominator, Floor, Outcome) :-
    implements(eu_reg_2024_1505_art_3_3),
    Product #< Floor * CoefficientDenominator,
    minimum_fee_outcome(Outcome).
coefficient_fee_outcome(Product, CoefficientDenominator, Floor, final(annual_oversight_fee(Amount))) :-
    implements(eu_reg_2024_1505_art_3_1),
    Product #>= Floor * CoefficientDenominator,
    kernel_reduced_amount(Product, CoefficientDenominator, Amount).

minimum_fee_outcome(final(annual_oversight_fee(amount(Floor, 1)))) :-
    implements(eu_reg_2024_1505_art_3_3),
    minimum_annual_oversight_fee_eur_cents(Floor, _).

article_four_outcome(absent, _, _, _, pending(indeterminate([provider_on_first_published_list]))).
article_four_outcome(present(_), absent, _, _, pending(indeterminate([first_list_overall_estimated_expenditure]))).
article_four_outcome(present(OnFirstList), present(Expenditure), _, _, final(FeeTerm)) :-
    implements(eu_reg_2024_1505_art_4_1),
    Expenditure #= 0,
    first_year_fee_form(OnFirstList, amount(0, 1), FeeTerm).
article_four_outcome(present(_), present(Expenditure), absent, _, pending(indeterminate([first_list_number_of_designated_providers]))) :-
    Expenditure #> 0.
article_four_outcome(present(true), present(Expenditure), present(ProviderCount), _, final(first_published_list_fee(Amount))) :-
    implements(eu_reg_2024_1505_art_4_1),
    Expenditure #> 0,
    kernel_reduced_amount(Expenditure, ProviderCount, Amount).
article_four_outcome(present(false), present(Expenditure), present(_), absent, pending(indeterminate([designation_date]))) :-
    Expenditure #> 0.
article_four_outcome(present(false), present(Expenditure), present(ProviderCount), present(DesignationDate), final(first_year_of_designation_fee(Amount))) :-
    implements(eu_reg_2024_1505_art_4_2),
    Expenditure #> 0,
    kernel_days_to_year_end_inclusive(DesignationDate, DayCount),
    DesignationDate = date(DesignationYear, _, _),
    kernel_year_days(DesignationYear, YearDayCount),
    Numerator #= Expenditure * DayCount,
    Denominator #= ProviderCount * YearDayCount,
    kernel_reduced_amount(Numerator, Denominator, Amount).

first_year_fee_form(true, Amount, first_published_list_fee(Amount)).
first_year_fee_form(false, Amount, first_year_of_designation_fee(Amount)).

ict_provider_opt_in_fee(Profile, input_problems([FirstProblem|LaterProblems]), []) :-
    dora_oversight_followup_fees_and_cooperation_input_problems(Profile, [FirstProblem|LaterProblems]).
ict_provider_opt_in_fee(Profile, Result, Citations) :-
    dora_oversight_followup_fees_and_cooperation_input_problems(Profile, []),
    query_citations(ict_provider_opt_in_fee, FixedCitations),
    profile_lookup(Profile, designation_requested_under_article_31_11, Request),
    opt_in_outcome(Request, Outcome),
    attach_citations(Outcome, FixedCitations, Result, Citations).

opt_in_outcome(absent, pending(indeterminate([designation_requested_under_article_31_11]))).
opt_in_outcome(present(true), final(opt_in_fee(amount(FeeCents, 1)))) :-
    implements(eu_reg_2024_1505_art_4_3),
    fixed_opt_in_fee_eur_cents(FeeCents, _).
opt_in_outcome(present(false), final(no_opt_in_fee)) :-
    implements(eu_reg_2024_1505_art_4_3).

ctpp_applicable_turnover_basis(Profile, Result, Citations) :-
    designated_query(ctpp_applicable_turnover_basis, eu_reg_2024_1505_art_2_1, basis_after_designation, Profile, Result, Citations).

basis_after_designation(Profile, Outcome) :-
    profile_lookup(Profile, audited_figures_with_financial_entity_revenues_given_in_time, EntityFigures),
    profile_lookup(Profile, audited_figures_with_union_revenues_given_in_time, UnionFigures),
    basis_outcome(EntityFigures, UnionFigures, Outcome).

basis_outcome(absent, _, pending(indeterminate([audited_figures_with_financial_entity_revenues_given_in_time]))).
basis_outcome(present(_), absent, pending(indeterminate([audited_figures_with_union_revenues_given_in_time]))).
basis_outcome(present(true), present(true), final(union_revenues_from_listed_services_to_financial_entities)) :-
    implements(eu_reg_2024_1505_art_2_1).
basis_outcome(present(false), present(true), final(union_turnover_from_listed_services_any_clients)) :-
    implements(eu_reg_2024_1505_art_2_3).
basis_outcome(present(true), present(false), final(worldwide_turnover_from_listed_services)) :-
    implements(eu_reg_2024_1505_art_2_3).
basis_outcome(present(false), present(false), final(worldwide_turnover_any_clients)) :-
    implements(eu_reg_2024_1505_art_2_3).

ctpp_turnover_in_euro(Profile, Result, Citations) :-
    designated_query(ctpp_turnover_in_euro, eu_reg_2024_1505_art_2_4, conversion_after_designation, Profile, Result, Citations).

conversion_after_designation(Profile, Outcome) :-
    profile_lookup(Profile, revenue_in_reporting_currency_minor_units, Revenue),
    conversion_outcome(Revenue, Profile, Outcome).

conversion_outcome(absent, _, pending(indeterminate([revenue_in_reporting_currency_minor_units]))).
conversion_outcome(present(RevenueMinorUnits), _, final(turnover_in_euro(amount(0, 1)))) :-
    implements(eu_reg_2024_1505_art_2_4),
    RevenueMinorUnits #= 0.
conversion_outcome(present(RevenueMinorUnits), Profile, Outcome) :-
    implements(eu_reg_2024_1505_art_2_4),
    RevenueMinorUnits #> 0,
    profile_lookup(Profile, reporting_currency_minor_units_per_unit, MinorUnits),
    profile_lookup(Profile, euro_rate_currency_units_numerator, RateNumerator),
    profile_lookup(Profile, euro_rate_currency_units_denominator, RateDenominator),
    rate_outcome(RevenueMinorUnits, MinorUnits, RateNumerator, RateDenominator, Outcome).

rate_outcome(_, absent, _, _, pending(indeterminate([reporting_currency_minor_units_per_unit]))).
rate_outcome(_, present(_), absent, _, pending(indeterminate([euro_rate_currency_units_numerator]))).
rate_outcome(_, present(_), present(_), absent, pending(indeterminate([euro_rate_currency_units_denominator]))).
rate_outcome(RevenueMinorUnits, present(MinorUnitsPerUnit), present(RateNumeratorUnits), present(RateDenominatorUnits), final(turnover_in_euro(Amount))) :-
    implements(eu_reg_2024_1505_art_2_4),
    euro_cents_per_euro(CentsPerEuro, _),
    Numerator #= RevenueMinorUnits * CentsPerEuro * RateDenominatorUnits,
    Denominator #= MinorUnitsPerUnit * RateNumeratorUnits,
    kernel_reduced_amount(Numerator, Denominator, Amount).

ctpp_oversight_fee_payment_status(Profile, Result, Citations) :-
    designated_query(ctpp_oversight_fee_payment_status, eu_reg_2024_1505_art_5_1, payment_after_designation, Profile, Result, Citations).

payment_after_designation(Profile, Outcome) :-
    profile_lookup(Profile, fee_year, FeeYear),
    profile_lookup(Profile, subject_to_oversight_on_1_january, Subject),
    profile_lookup(Profile, fee_paid, PaymentMade),
    profile_lookup(Profile, fee_paid_on, PaidOn),
    profile_lookup(Profile, assessment_date, Assessment),
    payment_outcome(FeeYear, Subject, PaymentMade, PaidOn, Assessment, Outcome).

payment_outcome(absent, _, _, _, _, pending(indeterminate([fee_year]))).
payment_outcome(present(_), absent, _, _, _, pending(indeterminate([subject_to_oversight_on_1_january]))).
payment_outcome(present(_), present(_), absent, _, _, pending(indeterminate([fee_paid]))).
payment_outcome(present(FeeYear), present(Subject), present(PaymentMade), PaidOn, Assessment, Outcome) :-
    implements(eu_reg_2024_1505_art_5_3),
    payment_last_day(FeeYear, Subject, LastDay),
    paid_outcome(PaymentMade, PaidOn, Assessment, LastDay, Outcome).

payment_last_day(FeeYear, Subject, date(FeeYear, MonthNumber, DayOfMonth)) :-
    implements(eu_reg_2024_1505_art_5_3),
    payment_last_day_of_year(Subject, MonthNumber, DayOfMonth, _).

paid_outcome(true, absent, _, _, pending(indeterminate([fee_paid_on]))).
paid_outcome(true, present(PaidDate), _, LastDay, Outcome) :-
    implements(eu_reg_2024_1505_art_5_1),
    day_timing(PaidDate, LastDay, Timing),
    paid_timing_outcome(Timing, LastDay, Outcome).
paid_outcome(false, _, absent, _, pending(indeterminate([assessment_date]))).
paid_outcome(false, _, present(AssessmentDate), LastDay, Outcome) :-
    implements(eu_reg_2024_1505_art_5_3),
    day_timing(AssessmentDate, LastDay, Timing),
    unpaid_timing_outcome(Timing, LastDay, Outcome).

paid_timing_outcome(on_or_before, LastDay, final(paid_in_time(LastDay))) :-
    implements(eu_reg_2024_1505_art_5_3).
paid_timing_outcome(after, LastDay, final(paid_late(LastDay))) :-
    implements(eu_reg_2024_1505_art_5_4).

unpaid_timing_outcome(on_or_before, LastDay, final(payment_due_by(LastDay))) :-
    implements(eu_reg_2024_1505_art_5_3).
unpaid_timing_outcome(after, LastDay, final(payment_overdue(LastDay))) :-
    implements(eu_reg_2024_1505_art_5_4).

dora_oversight_followup_fees_and_cooperation_checklist(Profile, [item(recommendation_response, ResponseStatus, ResponseCitations), item(oversight_fee_payment, PaymentStatus, PaymentCitations)]) :-
    ctpp_recommendation_response_status(Profile, ResponseResult, ResponseCitations),
    response_item_status(ResponseResult, ResponseStatus),
    ctpp_oversight_fee_payment_status(Profile, PaymentResult, PaymentCitations),
    payment_item_status(PaymentResult, PaymentStatus).

response_item_status(not_designated_as_critical, met).
response_item_status(no_recommendations_issued, met).
response_item_status(response_period_running(_), met).
response_item_status(intention_to_follow_notified_in_time(_), met).
response_item_status(reasoned_explanation_given_in_time(_), met).
response_item_status(public_disclosure_ground(Ground, _), unmet(Ground)).
response_item_status(indeterminate(MissingKeys), unknown(MissingKeys)).
response_item_status(input_problems(_), unmet(input_rejected)).

payment_item_status(not_designated_as_critical, met).
payment_item_status(payment_due_by(_), met).
payment_item_status(paid_in_time(_), met).
payment_item_status(paid_late(_), unmet(paid_late)).
payment_item_status(payment_overdue(_), unmet(payment_overdue)).
payment_item_status(indeterminate(MissingKeys), unknown(MissingKeys)).
payment_item_status(input_problems(_), unmet(input_rejected)).

checklist_citations(Items, Citations) :-
    findall(Citation, (member(item(_, _, ItemCitations), Items), member(Citation, ItemCitations)), AllCitations),
    sort(AllCitations, Citations).

decide_dora_oversight_followup_fees_and_cooperation(Profile, dora_oversight_followup_fees_and_cooperation_verdict(input_rejected, [])) :-
    dora_oversight_followup_fees_and_cooperation_input_problems(Profile, [_|_]).
decide_dora_oversight_followup_fees_and_cooperation(Profile, dora_oversight_followup_fees_and_cooperation_verdict(Status, Citations)) :-
    dora_oversight_followup_fees_and_cooperation_input_problems(Profile, []),
    profile_lookup(Profile, provider_designated_as_critical, Designation),
    dora_oversight_followup_fees_and_cooperation_checklist(Profile, Items),
    checklist_citations(Items, ItemCitations),
    facade_verdict(Designation, Items, ItemCitations, Status, Citations).

facade_verdict(absent, _, _, compliance_undetermined, []).
facade_verdict(present(false), _, ItemCitations, not_designated_as_critical, ItemCitations).
facade_verdict(present(true), Items, ItemCitations, Status, Citations) :-
    foldl(item_fold, Items, compliant, Status),
    status_citations(Status, ItemCitations, Citations).

item_fold(item(_, ItemStatus, _), Accumulated, Combined) :-
    item_class(ItemStatus, ItemClass),
    combine_class(Accumulated, ItemClass, Combined).

item_class(met, compliant).
item_class(unmet(_), non_compliant).
item_class(unknown(_), compliance_undetermined).

combine_class(compliant, ItemClass, ItemClass).
combine_class(compliance_undetermined, compliant, compliance_undetermined).
combine_class(compliance_undetermined, compliance_undetermined, compliance_undetermined).
combine_class(compliance_undetermined, non_compliant, non_compliant).
combine_class(non_compliant, _, non_compliant).

status_citations(compliant, ItemCitations, ItemCitations).
status_citations(non_compliant, ItemCitations, ItemCitations).
status_citations(compliance_undetermined, _, []).

dora_oversight_followup_fees_and_cooperation_status(Profile, Status) :-
    decide_dora_oversight_followup_fees_and_cooperation(Profile, dora_oversight_followup_fees_and_cooperation_verdict(Status, _)).

dora_oversight_followup_fees_and_cooperation_decision_resolvable(Profile) :-
    decide_dora_oversight_followup_fees_and_cooperation(Profile, _).

test(response_intention_on_the_last_day_is_in_time) :-
    ctpp_recommendation_response_status([attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, true), attribute(recommendations_received_on, date(2025, 1, 10)), attribute(provider_response, intention_to_follow), attribute(provider_response_given_on, date(2025, 3, 11))], Result, Citations),
    Result == intention_to_follow_notified_in_time(date(2025, 3, 11)),
    sort(Citations, SortedCitations),
    SortedCitations == [cite(eu_reg_2022_2554_art_42_1), cite(eu_reg_2022_2554_art_42_2)].
test(response_intention_a_day_late_is_a_disclosure_ground) :-
    ctpp_recommendation_response_status([attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, true), attribute(recommendations_received_on, date(2025, 1, 10)), attribute(provider_response, intention_to_follow), attribute(provider_response_given_on, date(2025, 3, 12))], Result, _),
    Result == public_disclosure_ground(no_timely_notification, date(2025, 3, 11)).
test(response_none_while_the_period_runs) :-
    ctpp_recommendation_response_status([attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, true), attribute(recommendations_received_on, date(2025, 1, 10)), attribute(provider_response, no_response), attribute(assessment_date, date(2025, 3, 11))], Result, _),
    Result == response_period_running(date(2025, 3, 11)).
test(response_absent_but_both_dates_late_is_a_disclosure_ground) :-
    ctpp_recommendation_response_status([attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, true), attribute(recommendations_received_on, date(2025, 1, 10)), attribute(provider_response_given_on, date(2025, 4, 1)), attribute(assessment_date, date(2025, 4, 2))], Result, _),
    Result == public_disclosure_ground(no_timely_notification, date(2025, 3, 11)).
test(response_absent_with_one_late_date_names_the_response) :-
    ctpp_recommendation_response_status([attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, true), attribute(recommendations_received_on, date(2025, 1, 10)), attribute(provider_response_given_on, date(2025, 4, 1))], Result, Citations),
    Result == indeterminate([provider_response]),
    Citations == [].
test(response_insufficient_explanation_is_a_disclosure_ground) :-
    ctpp_recommendation_response_status([attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, true), attribute(recommendations_received_on, date(2025, 1, 10)), attribute(provider_response, reasoned_explanation), attribute(provider_response_given_on, date(2025, 2, 1)), attribute(lead_overseer_deems_explanation_insufficient, true)], Result, _),
    Result == public_disclosure_ground(explanation_not_deemed_sufficient, date(2025, 3, 11)).
test(response_sufficient_explanation_in_time) :-
    ctpp_recommendation_response_status([attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, true), attribute(recommendations_received_on, date(2025, 1, 10)), attribute(provider_response, reasoned_explanation), attribute(provider_response_given_on, date(2025, 2, 1)), attribute(lead_overseer_deems_explanation_insufficient, false)], Result, _),
    Result == reasoned_explanation_given_in_time(date(2025, 3, 11)).
test(response_not_designated) :-
    ctpp_recommendation_response_status([attribute(provider_designated_as_critical, false)], Result, Citations),
    Result == not_designated_as_critical,
    sort(Citations, SortedCitations),
    SortedCitations == [cite(eu_reg_2022_2554_art_42_1), cite(eu_reg_2022_2554_art_42_2)].
test(response_designation_absent_is_named_first) :-
    ctpp_recommendation_response_status([attribute(recommendations_issued_to_provider, false)], Result, Citations),
    Result == indeterminate([provider_designated_as_critical]),
    Citations == [].
test(response_no_recommendations) :-
    ctpp_recommendation_response_status([attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, false)], Result, _),
    Result == no_recommendations_issued.
test(response_input_problem_first) :-
    ctpp_recommendation_response_status([attribute(provider_designated_as_critical, false), attribute(fee_year, 5)], Result, Citations),
    Result == input_problems([wrong_type(fee_year)]),
    Citations == [].
test(duties_without_a_finding) :-
    recommendation_follow_up_duties_required([attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, true), attribute(competent_authority_deems_risks_not_addressed, false)], Result, Citations),
    Result == required([provider_notify_intention_or_explain_non_compliance, competent_authority_inform_financial_entity_of_identified_risks, financial_entity_take_identified_risks_into_account]),
    sort(Citations, SortedCitations),
    SortedCitations == [cite(eu_reg_2022_2554_art_42_1), cite(eu_reg_2022_2554_art_42_3)].
test(duties_with_a_suspension) :-
    recommendation_follow_up_duties_required([attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, true), attribute(competent_authority_deems_risks_not_addressed, true), attribute(suspension_decision_taken, true), attribute(termination_required, false)], Result, Citations),
    Result == required([provider_notify_intention_or_explain_non_compliance, competent_authority_inform_financial_entity_of_identified_risks, financial_entity_take_identified_risks_into_account, competent_authority_notify_possibility_of_decision, financial_entity_suspend_use_of_service, competent_authority_grant_period_to_adjust_arrangements, provider_cooperate_fully_with_impacted_financial_entities]),
    sort(Citations, SortedCitations),
    SortedCitations == [cite(eu_reg_2022_2554_art_42_1), cite(eu_reg_2022_2554_art_42_3), cite(eu_reg_2022_2554_art_42_4), cite(eu_reg_2022_2554_art_42_6), cite(eu_reg_2022_2554_art_42_8), cite(eu_reg_2022_2554_art_42_9)].
test(duties_with_a_finding_and_no_decision) :-
    recommendation_follow_up_duties_required([attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, true), attribute(competent_authority_deems_risks_not_addressed, true), attribute(suspension_decision_taken, false), attribute(termination_required, false)], Result, _),
    Result == required([provider_notify_intention_or_explain_non_compliance, competent_authority_inform_financial_entity_of_identified_risks, financial_entity_take_identified_risks_into_account, competent_authority_notify_possibility_of_decision]).
test(duties_suspension_absent_named_first) :-
    recommendation_follow_up_duties_required([attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, true), attribute(competent_authority_deems_risks_not_addressed, true)], Result, Citations),
    Result == indeterminate([suspension_decision_taken]),
    Citations == [].
test(decision_waiting_period_on_its_last_day) :-
    suspension_or_termination_decision_status([attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, true), attribute(competent_authority_deems_risks_not_addressed, true), attribute(possible_decision_notification_given, true), attribute(possible_decision_notification_received_on, date(2025, 1, 10)), attribute(assessment_date, date(2025, 3, 11))], Result, _),
    Result == decision_waiting_period_running(date(2025, 3, 11)).
test(decision_available_after_the_period) :-
    suspension_or_termination_decision_status([attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, true), attribute(competent_authority_deems_risks_not_addressed, true), attribute(possible_decision_notification_given, true), attribute(possible_decision_notification_received_on, date(2025, 1, 10)), attribute(assessment_date, date(2025, 3, 12)), attribute(appropriate_contractual_arrangements_in_place, false)], Result, Citations),
    Result == suspension_or_termination_decision_available,
    sort(Citations, SortedCitations),
    SortedCitations == [cite(eu_reg_2022_2554_art_42_4), cite(eu_reg_2022_2554_art_42_6)].
test(decision_arrangements_absent_after_the_period) :-
    suspension_or_termination_decision_status([attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, true), attribute(competent_authority_deems_risks_not_addressed, true), attribute(possible_decision_notification_given, true), attribute(possible_decision_notification_received_on, date(2025, 1, 10)), attribute(assessment_date, date(2025, 3, 12))], Result, _),
    Result == indeterminate([appropriate_contractual_arrangements_in_place]).
test(decision_no_ground) :-
    suspension_or_termination_decision_status([attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, true), attribute(competent_authority_deems_risks_not_addressed, false)], Result, _),
    Result == no_decision_ground.
test(decision_notification_required_first) :-
    suspension_or_termination_decision_status([attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, true), attribute(competent_authority_deems_risks_not_addressed, true), attribute(possible_decision_notification_given, false)], Result, _),
    Result == notification_of_possible_decision_required_first.
test(annual_fee_costs_times_coefficient) :-
    ctpp_annual_oversight_fee([attribute(provider_designated_as_critical, true), attribute(fee_year_is_first_year_of_designation, false), attribute(overall_annual_costs_estimated, 1000000000), attribute(turnover_coefficient_numerator, 1), attribute(turnover_coefficient_denominator, 4)], Result, Citations),
    Result == annual_oversight_fee(amount(250000000, 1)),
    length(Citations, 6).
test(annual_fee_below_the_floor_is_the_floor) :-
    ctpp_annual_oversight_fee([attribute(provider_designated_as_critical, true), attribute(fee_year_is_first_year_of_designation, false), attribute(overall_annual_costs_estimated, 1000000000), attribute(turnover_coefficient_numerator, 1), attribute(turnover_coefficient_denominator, 1000)], Result, _),
    Result == annual_oversight_fee(amount(5000000, 1)).
test(annual_fee_exact_fraction) :-
    ctpp_annual_oversight_fee([attribute(provider_designated_as_critical, true), attribute(fee_year_is_first_year_of_designation, false), attribute(overall_annual_costs_estimated, 1000000000), attribute(turnover_coefficient_numerator, 1), attribute(turnover_coefficient_denominator, 3)], Result, _),
    Result == annual_oversight_fee(amount(1000000000, 3)).
test(annual_fee_zero_numerator_decides_alone) :-
    ctpp_annual_oversight_fee([attribute(provider_designated_as_critical, true), attribute(fee_year_is_first_year_of_designation, false), attribute(turnover_coefficient_numerator, 0)], Result, _),
    Result == annual_oversight_fee(amount(5000000, 1)).
test(annual_fee_small_product_needs_no_denominator) :-
    ctpp_annual_oversight_fee([attribute(provider_designated_as_critical, true), attribute(fee_year_is_first_year_of_designation, false), attribute(overall_annual_costs_estimated, 5000000), attribute(turnover_coefficient_numerator, 1)], Result, _),
    Result == annual_oversight_fee(amount(5000000, 1)).
test(annual_fee_missing_denominator) :-
    ctpp_annual_oversight_fee([attribute(provider_designated_as_critical, true), attribute(fee_year_is_first_year_of_designation, false), attribute(overall_annual_costs_estimated, 1000000000), attribute(turnover_coefficient_numerator, 3)], Result, Citations),
    Result == indeterminate([turnover_coefficient_denominator]),
    Citations == [].
test(annual_fee_missing_costs_named) :-
    ctpp_annual_oversight_fee([attribute(provider_designated_as_critical, true), attribute(fee_year_is_first_year_of_designation, false), attribute(turnover_coefficient_numerator, 5)], Result, _),
    Result == indeterminate([overall_annual_costs_estimated]).
test(first_published_list_fee_is_an_equal_share) :-
    ctpp_annual_oversight_fee([attribute(provider_designated_as_critical, true), attribute(fee_year_is_first_year_of_designation, true), attribute(provider_on_first_published_list, true), attribute(first_list_overall_estimated_expenditure, 1000000000), attribute(first_list_number_of_designated_providers, 15)], Result, _),
    Result == first_published_list_fee(amount(200000000, 3)).
test(first_year_fee_pro_rata_from_the_first_of_july) :-
    ctpp_annual_oversight_fee([attribute(provider_designated_as_critical, true), attribute(fee_year_is_first_year_of_designation, true), attribute(provider_on_first_published_list, false), attribute(first_list_overall_estimated_expenditure, 365000000), attribute(first_list_number_of_designated_providers, 1), attribute(designation_date, date(2025, 7, 1))], Result, _),
    Result == first_year_of_designation_fee(amount(184000000, 1)).
test(first_year_fee_from_the_first_of_january_of_a_leap_year_is_full) :-
    ctpp_annual_oversight_fee([attribute(provider_designated_as_critical, true), attribute(fee_year_is_first_year_of_designation, true), attribute(provider_on_first_published_list, false), attribute(first_list_overall_estimated_expenditure, 1000), attribute(first_list_number_of_designated_providers, 3), attribute(designation_date, date(2024, 1, 1))], Result, _),
    Result == first_year_of_designation_fee(amount(1000, 3)).
test(first_year_zero_expenditure_needs_the_list_flag_first) :-
    ctpp_annual_oversight_fee([attribute(provider_designated_as_critical, true), attribute(fee_year_is_first_year_of_designation, true), attribute(first_list_overall_estimated_expenditure, 0)], Result, _),
    Result == indeterminate([provider_on_first_published_list]).
test(first_year_zero_expenditure_is_nothing) :-
    ctpp_annual_oversight_fee([attribute(provider_designated_as_critical, true), attribute(fee_year_is_first_year_of_designation, true), attribute(provider_on_first_published_list, false), attribute(first_list_overall_estimated_expenditure, 0)], Result, _),
    Result == first_year_of_designation_fee(amount(0, 1)).
test(opt_in_fee_on_request) :-
    ict_provider_opt_in_fee([attribute(designation_requested_under_article_31_11, true), attribute(provider_designated_as_critical, false)], Result, Citations),
    Result == opt_in_fee(amount(5000000, 1)),
    Citations == [cite(eu_reg_2024_1505_art_4_3)].
test(no_opt_in_fee_without_request) :-
    ict_provider_opt_in_fee([attribute(designation_requested_under_article_31_11, false)], Result, _),
    Result == no_opt_in_fee.
test(opt_in_request_absent) :-
    ict_provider_opt_in_fee([], Result, Citations),
    Result == indeterminate([designation_requested_under_article_31_11]),
    Citations == [].
test(turnover_basis_both_figures) :-
    ctpp_applicable_turnover_basis([attribute(provider_designated_as_critical, true), attribute(audited_figures_with_financial_entity_revenues_given_in_time, true), attribute(audited_figures_with_union_revenues_given_in_time, true)], Result, _),
    Result == union_revenues_from_listed_services_to_financial_entities.
test(turnover_basis_neither_figure) :-
    ctpp_applicable_turnover_basis([attribute(provider_designated_as_critical, true), attribute(audited_figures_with_financial_entity_revenues_given_in_time, false), attribute(audited_figures_with_union_revenues_given_in_time, false)], Result, _),
    Result == worldwide_turnover_any_clients.
test(turnover_basis_entity_figures_only) :-
    ctpp_applicable_turnover_basis([attribute(provider_designated_as_critical, true), attribute(audited_figures_with_financial_entity_revenues_given_in_time, true), attribute(audited_figures_with_union_revenues_given_in_time, false)], Result, _),
    Result == worldwide_turnover_from_listed_services.
test(turnover_converted_exactly) :-
    ctpp_turnover_in_euro([attribute(provider_designated_as_critical, true), attribute(revenue_in_reporting_currency_minor_units, 123456), attribute(reporting_currency_minor_units_per_unit, 100), attribute(euro_rate_currency_units_numerator, 108), attribute(euro_rate_currency_units_denominator, 100)], Result, Citations),
    Result == turnover_in_euro(amount(1028800, 9)),
    Citations == [cite(eu_reg_2024_1505_art_2_4)].
test(turnover_in_euro_stays_the_same) :-
    ctpp_turnover_in_euro([attribute(provider_designated_as_critical, true), attribute(revenue_in_reporting_currency_minor_units, 5000), attribute(reporting_currency_minor_units_per_unit, 100), attribute(euro_rate_currency_units_numerator, 1), attribute(euro_rate_currency_units_denominator, 1)], Result, _),
    Result == turnover_in_euro(amount(5000, 1)).
test(turnover_zero_decides_alone) :-
    ctpp_turnover_in_euro([attribute(provider_designated_as_critical, true), attribute(revenue_in_reporting_currency_minor_units, 0)], Result, _),
    Result == turnover_in_euro(amount(0, 1)).
test(payment_on_the_thirtieth_of_april_is_in_time) :-
    ctpp_oversight_fee_payment_status([attribute(provider_designated_as_critical, true), attribute(fee_year, 2025), attribute(subject_to_oversight_on_1_january, true), attribute(fee_paid, true), attribute(fee_paid_on, date(2025, 4, 30))], Result, Citations),
    Result == paid_in_time(date(2025, 4, 30)),
    sort(Citations, SortedCitations),
    SortedCitations == [cite(eu_reg_2024_1505_art_5_1), cite(eu_reg_2024_1505_art_5_3), cite(eu_reg_2024_1505_art_5_4)].
test(payment_on_the_first_of_may_is_late) :-
    ctpp_oversight_fee_payment_status([attribute(provider_designated_as_critical, true), attribute(fee_year, 2025), attribute(subject_to_oversight_on_1_january, true), attribute(fee_paid, true), attribute(fee_paid_on, date(2025, 5, 1))], Result, _),
    Result == paid_late(date(2025, 4, 30)).
test(payment_due_by_the_year_end) :-
    ctpp_oversight_fee_payment_status([attribute(provider_designated_as_critical, true), attribute(fee_year, 2025), attribute(subject_to_oversight_on_1_january, false), attribute(fee_paid, false), attribute(assessment_date, date(2025, 12, 31))], Result, _),
    Result == payment_due_by(date(2025, 12, 31)).
test(payment_overdue_after_the_year_end) :-
    ctpp_oversight_fee_payment_status([attribute(provider_designated_as_critical, true), attribute(fee_year, 2025), attribute(subject_to_oversight_on_1_january, false), attribute(fee_paid, false), attribute(assessment_date, date(2026, 1, 1))], Result, _),
    Result == payment_overdue(date(2025, 12, 31)).
test(payment_fee_year_absent) :-
    ctpp_oversight_fee_payment_status([attribute(provider_designated_as_critical, true), attribute(fee_paid, true)], Result, Citations),
    Result == indeterminate([fee_year]),
    Citations == [].
test(payment_fee_year_of_1899_is_rejected) :-
    ctpp_oversight_fee_payment_status([attribute(provider_designated_as_critical, true), attribute(fee_year, 1899)], Result, Citations),
    Result == input_problems([wrong_type(fee_year)]),
    Citations == [].
test(every_query_answers_once_on_an_empty_profile) :-
    findall(ResponseResult - ResponseCitations, ctpp_recommendation_response_status([], ResponseResult, ResponseCitations), ResponseAnswers),
    length(ResponseAnswers, 1),
    findall(DutiesResult - DutiesCitations, recommendation_follow_up_duties_required([], DutiesResult, DutiesCitations), DutiesAnswers),
    length(DutiesAnswers, 1),
    findall(DecisionResult - DecisionCitations, suspension_or_termination_decision_status([], DecisionResult, DecisionCitations), DecisionAnswers),
    length(DecisionAnswers, 1),
    findall(FeeResult - FeeCitations, ctpp_annual_oversight_fee([], FeeResult, FeeCitations), FeeAnswers),
    length(FeeAnswers, 1),
    findall(OptInResult - OptInCitations, ict_provider_opt_in_fee([], OptInResult, OptInCitations), OptInAnswers),
    length(OptInAnswers, 1),
    findall(BasisResult - BasisCitations, ctpp_applicable_turnover_basis([], BasisResult, BasisCitations), BasisAnswers),
    length(BasisAnswers, 1),
    findall(EuroResult - EuroCitations, ctpp_turnover_in_euro([], EuroResult, EuroCitations), EuroAnswers),
    length(EuroAnswers, 1),
    findall(PaymentResult - PaymentCitations, ctpp_oversight_fee_payment_status([], PaymentResult, PaymentCitations), PaymentAnswers),
    length(PaymentAnswers, 1).
test(a_full_profile_answers_once) :-
    findall(Result, ctpp_annual_oversight_fee([attribute(provider_designated_as_critical, true), attribute(fee_year_is_first_year_of_designation, false), attribute(overall_annual_costs_estimated, 0), attribute(turnover_coefficient_numerator, 0)], Result, _), Results),
    Results == [annual_oversight_fee(amount(5000000, 1))].
test(facade_compliant) :-
    decide_dora_oversight_followup_fees_and_cooperation([attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, false), attribute(fee_year, 2025), attribute(subject_to_oversight_on_1_january, true), attribute(fee_paid, true), attribute(fee_paid_on, date(2025, 4, 1))], dora_oversight_followup_fees_and_cooperation_verdict(Status, Citations)),
    Status == compliant,
    Citations == [cite(eu_reg_2022_2554_art_42_1), cite(eu_reg_2022_2554_art_42_2), cite(eu_reg_2024_1505_art_5_1), cite(eu_reg_2024_1505_art_5_3), cite(eu_reg_2024_1505_art_5_4)].
test(facade_non_compliant_on_late_payment) :-
    dora_oversight_followup_fees_and_cooperation_status([attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, false), attribute(fee_year, 2025), attribute(subject_to_oversight_on_1_january, true), attribute(fee_paid, true), attribute(fee_paid_on, date(2025, 5, 2))], Status),
    Status == non_compliant.
test(facade_input_rejected) :-
    dora_oversight_followup_fees_and_cooperation_status([attribute(colour, red)], Status),
    Status == input_rejected.
test(facade_undetermined_without_designation) :-
    dora_oversight_followup_fees_and_cooperation_status([], Status),
    Status == compliance_undetermined.
test(facade_status_is_in_the_vocabulary) :-
    dora_oversight_followup_fees_and_cooperation_status([attribute(provider_designated_as_critical, false)], Status),
    dora_oversight_followup_fees_and_cooperation_status_values(StatusValues),
    member(Status, StatusValues),
    Status == not_designated_as_critical.
test(facade_resolvable) :-
    dora_oversight_followup_fees_and_cooperation_decision_resolvable([attribute(provider_designated_as_critical, true)]).

test(facade_late_payment_is_not_compliant, fail) :-
    dora_oversight_followup_fees_and_cooperation_status([attribute(provider_designated_as_critical, true), attribute(recommendations_issued_to_provider, false), attribute(fee_year, 2025), attribute(subject_to_oversight_on_1_january, true), attribute(fee_paid, true), attribute(fee_paid_on, date(2025, 5, 2))], compliant).
