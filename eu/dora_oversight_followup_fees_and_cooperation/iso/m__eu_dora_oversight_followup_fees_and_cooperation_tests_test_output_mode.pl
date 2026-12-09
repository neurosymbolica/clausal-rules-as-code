% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_oversight_followup_fees_and_cooperation_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_dora_oversight_followup_fees_and_cooperation, [decide_dora_oversight_followup_fees_and_cooperation/2, dora_oversight_followup_fees_and_cooperation_status/2, ctpp_recommendation_response_status/3, recommendation_follow_up_duties_required/3, suspension_or_termination_decision_status/3, ctpp_annual_oversight_fee/3, ict_provider_opt_in_fee/3, ctpp_applicable_turnover_basis/3, ctpp_turnover_in_euro/3, ctpp_oversight_fee_payment_status/3]).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_fixtures, [dora_oversight_followup_fees_and_cooperation_profile_for/2]).

run_query(response, Profile, Result, Citations) :-
    ctpp_recommendation_response_status(Profile, Result, Citations).
run_query(duties, Profile, Result, Citations) :-
    recommendation_follow_up_duties_required(Profile, Result, Citations).
run_query(decision, Profile, Result, Citations) :-
    suspension_or_termination_decision_status(Profile, Result, Citations).
run_query(fee, Profile, Result, Citations) :-
    ctpp_annual_oversight_fee(Profile, Result, Citations).
run_query(opt_in, Profile, Result, Citations) :-
    ict_provider_opt_in_fee(Profile, Result, Citations).
run_query(basis, Profile, Result, Citations) :-
    ctpp_applicable_turnover_basis(Profile, Result, Citations).
run_query(euro, Profile, Result, Citations) :-
    ctpp_turnover_in_euro(Profile, Result, Citations).
run_query(payment, Profile, Result, Citations) :-
    ctpp_oversight_fee_payment_status(Profile, Result, Citations).

answers(QueryName, Subject, Answers) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(Subject, Profile),
    findall(Result - SortedCitations, (run_query(QueryName, Profile, Result, Citations), clausal_msort(Citations, SortedCitations)), Answers).

response_citations([cite(eu_reg_2022_2554_art_42_1), cite(eu_reg_2022_2554_art_42_2)]).

decision_citations([cite(eu_reg_2022_2554_art_42_4), cite(eu_reg_2022_2554_art_42_6)]).

fee_citations([cite(eu_reg_2022_2554_art_43_1), cite(eu_reg_2024_1505_art_3_1), cite(eu_reg_2024_1505_art_3_2), cite(eu_reg_2024_1505_art_3_3), cite(eu_reg_2024_1505_art_4_1), cite(eu_reg_2024_1505_art_4_2)]).

basis_citations([cite(eu_reg_2024_1505_art_2_1), cite(eu_reg_2024_1505_art_2_2), cite(eu_reg_2024_1505_art_2_3)]).

payment_citations([cite(eu_reg_2024_1505_art_5_1), cite(eu_reg_2024_1505_art_5_3), cite(eu_reg_2024_1505_art_5_4)]).

test(response_on_the_last_day) :-
    answers(response, response_intention_on_last_day, Answers),
    response_citations(Citations),
    Answers == [intention_to_follow_notified_in_time(date(2025, 3, 11)) - Citations].
test(response_one_day_late) :-
    answers(response, response_intention_one_day_late, Answers),
    response_citations(Citations),
    Answers == [public_disclosure_ground(no_timely_notification, date(2025, 3, 11)) - Citations].
test(response_leap_year_last_day) :-
    answers(response, response_leap_year_on_last_day, Answers),
    response_citations(Citations),
    Answers == [intention_to_follow_notified_in_time(date(2024, 3, 1)) - Citations].
test(response_leap_year_one_day_late) :-
    answers(response, response_leap_year_one_day_late, Answers),
    response_citations(Citations),
    Answers == [public_disclosure_ground(no_timely_notification, date(2024, 3, 1)) - Citations].
test(response_none_while_running) :-
    answers(response, response_none_on_last_day, Answers),
    response_citations(Citations),
    Answers == [response_period_running(date(2025, 3, 11)) - Citations].
test(response_none_after_the_period) :-
    answers(response, response_none_one_day_after, Answers),
    response_citations(Citations),
    Answers == [public_disclosure_ground(no_timely_notification, date(2025, 3, 11)) - Citations].
test(response_explanation_sufficient) :-
    answers(response, response_explanation_sufficient, Answers),
    response_citations(Citations),
    Answers == [reasoned_explanation_given_in_time(date(2025, 3, 11)) - Citations].
test(response_explanation_insufficient) :-
    answers(response, response_explanation_insufficient, Answers),
    response_citations(Citations),
    Answers == [public_disclosure_ground(explanation_not_deemed_sufficient, date(2025, 3, 11)) - Citations].
test(response_receipt_unstated) :-
    answers(response, response_receipt_date_unstated, Answers),
    Answers == [indeterminate([recommendations_received_on]) - []].
test(response_absent_but_both_dates_late) :-
    answers(response, response_absent_after_period, Answers),
    response_citations(Citations),
    Answers == [public_disclosure_ground(no_timely_notification, date(2025, 3, 11)) - Citations].
test(response_absent_with_assessment_in_period) :-
    answers(response, response_absent_assessment_in_period, Answers),
    Answers == [indeterminate([provider_response]) - []].
test(duties_with_termination) :-
    answers(duties, duties_with_termination, Answers),
    Answers == [required([provider_notify_intention_or_explain_non_compliance, competent_authority_inform_financial_entity_of_identified_risks, financial_entity_take_identified_risks_into_account, competent_authority_notify_possibility_of_decision, financial_entity_terminate_contractual_arrangements, competent_authority_grant_period_to_adjust_arrangements, provider_cooperate_fully_with_impacted_financial_entities]) - [cite(eu_reg_2022_2554_art_42_1), cite(eu_reg_2022_2554_art_42_3), cite(eu_reg_2022_2554_art_42_4), cite(eu_reg_2022_2554_art_42_6), cite(eu_reg_2022_2554_art_42_8), cite(eu_reg_2022_2554_art_42_9)]].
test(duties_with_suspension_and_termination) :-
    answers(duties, duties_with_suspension_and_termination, Answers),
    Answers == [required([provider_notify_intention_or_explain_non_compliance, competent_authority_inform_financial_entity_of_identified_risks, financial_entity_take_identified_risks_into_account, competent_authority_notify_possibility_of_decision, financial_entity_suspend_use_of_service, financial_entity_terminate_contractual_arrangements, competent_authority_grant_period_to_adjust_arrangements, provider_cooperate_fully_with_impacted_financial_entities]) - [cite(eu_reg_2022_2554_art_42_1), cite(eu_reg_2022_2554_art_42_3), cite(eu_reg_2022_2554_art_42_4), cite(eu_reg_2022_2554_art_42_6), cite(eu_reg_2022_2554_art_42_8), cite(eu_reg_2022_2554_art_42_9)]].
test(duties_with_finding_and_no_decision) :-
    answers(duties, duties_with_finding_and_no_decision, Answers),
    Answers == [required([provider_notify_intention_or_explain_non_compliance, competent_authority_inform_financial_entity_of_identified_risks, financial_entity_take_identified_risks_into_account, competent_authority_notify_possibility_of_decision]) - [cite(eu_reg_2022_2554_art_42_1), cite(eu_reg_2022_2554_art_42_3), cite(eu_reg_2022_2554_art_42_4)]].
test(duties_suspension_unstated) :-
    answers(duties, duties_suspension_unstated, Answers),
    Answers == [indeterminate([suspension_decision_taken]) - []].
test(duties_without_recommendations) :-
    answers(duties, payment_on_thirtieth_of_april, Answers),
    Answers == [no_recommendations_issued - [cite(eu_reg_2022_2554_art_42_1), cite(eu_reg_2022_2554_art_42_3)]].
test(decision_waiting_on_last_day) :-
    answers(decision, decision_waiting_on_last_day, Answers),
    decision_citations(Citations),
    Answers == [decision_waiting_period_running(date(2025, 3, 11)) - Citations].
test(decision_available_day_after) :-
    answers(decision, decision_available_day_after, Answers),
    decision_citations(Citations),
    Answers == [suspension_or_termination_decision_available - Citations].
test(decision_arrangements_in_place) :-
    answers(decision, decision_arrangements_in_place, Answers),
    decision_citations(Citations),
    Answers == [contractual_arrangements_address_risks - Citations].
test(decision_notification_required_first) :-
    answers(decision, decision_notification_required_first, Answers),
    decision_citations(Citations),
    Answers == [notification_of_possible_decision_required_first - Citations].
test(decision_no_ground) :-
    answers(decision, duties_without_finding, Answers),
    decision_citations(Citations),
    Answers == [no_decision_ground - Citations].
test(fee_product_at_floor) :-
    answers(fee, annual_fee_product_at_floor, Answers),
    fee_citations(Citations),
    Answers == [annual_oversight_fee(amount(5000000, 1)) - Citations].
test(fee_product_one_cent_above_floor) :-
    answers(fee, annual_fee_product_one_cent_above_floor, Answers),
    fee_citations(Citations),
    Answers == [annual_oversight_fee(amount(5000001, 1)) - Citations].
test(fee_quotient_one_cent_above_floor) :-
    answers(fee, annual_fee_quotient_one_cent_above_floor, Answers),
    fee_citations(Citations),
    Answers == [annual_oversight_fee(amount(5000001, 1)) - Citations].
test(fee_quotient_below_floor) :-
    answers(fee, annual_fee_quotient_below_floor, Answers),
    fee_citations(Citations),
    Answers == [annual_oversight_fee(amount(5000000, 1)) - Citations].
test(fee_denominator_unstated) :-
    answers(fee, annual_fee_denominator_unstated, Answers),
    Answers == [indeterminate([turnover_coefficient_denominator]) - []].
test(fee_first_published_list) :-
    answers(fee, first_published_list_equal_share, Answers),
    fee_citations(Citations),
    Answers == [first_published_list_fee(amount(200000000, 3)) - Citations].
test(fee_first_year_from_first_of_january_2024) :-
    answers(fee, first_year_from_first_of_january_2024, Answers),
    fee_citations(Citations),
    Answers == [first_year_of_designation_fee(amount(1000, 3)) - Citations].
test(fee_first_year_from_thirty_first_of_december_2024) :-
    answers(fee, first_year_from_thirty_first_of_december_2024, Answers),
    fee_citations(Citations),
    Answers == [first_year_of_designation_fee(amount(500, 549)) - Citations].
test(fee_first_year_from_first_of_july_2025) :-
    answers(fee, first_year_from_first_of_july_2025, Answers),
    fee_citations(Citations),
    Answers == [first_year_of_designation_fee(amount(184000000, 1)) - Citations].
test(opt_in_requested) :-
    answers(opt_in, opt_in_requested, Answers),
    Answers == [opt_in_fee(amount(5000000, 1)) - [cite(eu_reg_2024_1505_art_4_3)]].
test(opt_in_not_requested) :-
    answers(opt_in, opt_in_not_requested, Answers),
    Answers == [no_opt_in_fee - [cite(eu_reg_2024_1505_art_4_3)]].
test(opt_in_ignores_designation) :-
    answers(opt_in, provider_not_designated, Answers),
    Answers == [indeterminate([designation_requested_under_article_31_11]) - []].
test(basis_both_figures) :-
    answers(basis, turnover_basis_both_figures, Answers),
    basis_citations(Citations),
    Answers == [union_revenues_from_listed_services_to_financial_entities - Citations].
test(basis_financial_entity_figures_only) :-
    answers(basis, turnover_basis_financial_entity_figures_only, Answers),
    basis_citations(Citations),
    Answers == [worldwide_turnover_from_listed_services - Citations].
test(basis_union_figures_only) :-
    answers(basis, turnover_basis_union_figures_only, Answers),
    basis_citations(Citations),
    Answers == [union_turnover_from_listed_services_any_clients - Citations].
test(basis_neither_figure) :-
    answers(basis, turnover_basis_neither_figure, Answers),
    basis_citations(Citations),
    Answers == [worldwide_turnover_any_clients - Citations].
test(basis_first_figure_unstated) :-
    answers(basis, payment_on_thirtieth_of_april, Answers),
    Answers == [indeterminate([audited_figures_with_financial_entity_revenues_given_in_time]) - []].
test(euro_converted_exactly) :-
    answers(euro, turnover_converted_exactly, Answers),
    Answers == [turnover_in_euro(amount(1028800, 9)) - [cite(eu_reg_2024_1505_art_2_4)]].
test(euro_already_in_euro) :-
    answers(euro, turnover_already_in_euro, Answers),
    Answers == [turnover_in_euro(amount(5000, 1)) - [cite(eu_reg_2024_1505_art_2_4)]].
test(euro_zero_revenue) :-
    answers(euro, turnover_zero_revenue, Answers),
    Answers == [turnover_in_euro(amount(0, 1)) - [cite(eu_reg_2024_1505_art_2_4)]].
test(payment_on_thirtieth_of_april) :-
    answers(payment, payment_on_thirtieth_of_april, Answers),
    payment_citations(Citations),
    Answers == [paid_in_time(date(2025, 4, 30)) - Citations].
test(payment_on_first_of_may) :-
    answers(payment, payment_on_first_of_may, Answers),
    payment_citations(Citations),
    Answers == [paid_late(date(2025, 4, 30)) - Citations].
test(payment_unpaid_on_last_day_of_year) :-
    answers(payment, payment_unpaid_on_last_day_of_year, Answers),
    payment_citations(Citations),
    Answers == [payment_due_by(date(2025, 12, 31)) - Citations].
test(payment_unpaid_after_year_end) :-
    answers(payment, payment_unpaid_after_year_end, Answers),
    payment_citations(Citations),
    Answers == [payment_overdue(date(2025, 12, 31)) - Citations].
test(payment_fee_year_1900) :-
    answers(payment, payment_fee_year_1900_accepted, Answers),
    payment_citations(Citations),
    Answers == [paid_in_time(date(1900, 4, 30)) - Citations].
test(payment_fee_year_2199) :-
    answers(payment, payment_fee_year_2199_accepted, Answers),
    payment_citations(Citations),
    Answers == [paid_in_time(date(2199, 4, 30)) - Citations].
test(payment_fee_year_2200) :-
    answers(payment, payment_fee_year_2200_rejected, Answers),
    Answers == [input_problems([wrong_type(fee_year)]) - []].
test(payment_paid_on_unstated) :-
    answers(payment, payment_paid_on_unstated, Answers),
    Answers == [indeterminate([fee_paid_on]) - []].
test(not_designated_answers_every_designated_query) :-
    answers(response, provider_not_designated, ResponseAnswers),
    response_citations(ResponseCitations),
    ResponseAnswers == [not_designated_as_critical - ResponseCitations],
    answers(fee, provider_not_designated, FeeAnswers),
    fee_citations(FeeCitations),
    FeeAnswers == [not_designated_as_critical - FeeCitations],
    answers(euro, provider_not_designated, EuroAnswers),
    EuroAnswers == [not_designated_as_critical - [cite(eu_reg_2024_1505_art_2_4)]],
    answers(payment, provider_not_designated, PaymentAnswers),
    payment_citations(PaymentCitations),
    PaymentAnswers == [not_designated_as_critical - PaymentCitations].
test(designation_unstated_is_named_first) :-
    answers(decision, provider_designation_unstated, DecisionAnswers),
    DecisionAnswers == [indeterminate([provider_designated_as_critical]) - []],
    answers(basis, provider_designation_unstated, BasisAnswers),
    BasisAnswers == [indeterminate([provider_designated_as_critical]) - []].
test(the_verdict_carries_its_citations) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_on_thirtieth_of_april, Profile),
    findall(Verdict, decide_dora_oversight_followup_fees_and_cooperation(Profile, Verdict), Verdicts),
    Verdicts == [dora_oversight_followup_fees_and_cooperation_verdict(compliant, [cite(eu_reg_2022_2554_art_42_1), cite(eu_reg_2022_2554_art_42_2), cite(eu_reg_2024_1505_art_5_1), cite(eu_reg_2024_1505_art_5_3), cite(eu_reg_2024_1505_art_5_4)])].
test(an_undisclosed_late_response_is_non_compliant) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(response_intention_one_day_late, Profile),
    findall(Status, dora_oversight_followup_fees_and_cooperation_status(Profile, Status), Statuses),
    Statuses == [non_compliant].

cp_test_names([response_on_the_last_day, response_one_day_late, response_leap_year_last_day, response_leap_year_one_day_late, response_none_while_running, response_none_after_the_period, response_explanation_sufficient, response_explanation_insufficient, response_receipt_unstated, response_absent_but_both_dates_late, response_absent_with_assessment_in_period, duties_with_termination, duties_with_suspension_and_termination, duties_with_finding_and_no_decision, duties_suspension_unstated, duties_without_recommendations, decision_waiting_on_last_day, decision_available_day_after, decision_arrangements_in_place, decision_notification_required_first, decision_no_ground, fee_product_at_floor, fee_product_one_cent_above_floor, fee_quotient_one_cent_above_floor, fee_quotient_below_floor, fee_denominator_unstated, fee_first_published_list, fee_first_year_from_first_of_january_2024, fee_first_year_from_thirty_first_of_december_2024, fee_first_year_from_first_of_july_2025, opt_in_requested, opt_in_not_requested, opt_in_ignores_designation, basis_both_figures, basis_financial_entity_figures_only, basis_union_figures_only, basis_neither_figure, basis_first_figure_unstated, euro_converted_exactly, euro_already_in_euro, euro_zero_revenue, payment_on_thirtieth_of_april, payment_on_first_of_may, payment_unpaid_on_last_day_of_year, payment_unpaid_after_year_end, payment_fee_year_1900, payment_fee_year_2199, payment_fee_year_2200, payment_paid_on_unstated, not_designated_answers_every_designated_query, designation_unstated_is_named_first, the_verdict_carries_its_citations, an_undisclosed_late_response_is_non_compliant]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
