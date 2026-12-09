% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_oversight_followup_fees_and_cooperation_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_dora_oversight_followup_fees_and_cooperation, [decide_dora_oversight_followup_fees_and_cooperation/2, dora_oversight_followup_fees_and_cooperation_status/2, dora_oversight_followup_fees_and_cooperation_checklist/2, dora_oversight_followup_fees_and_cooperation_decision_resolvable/1, dora_oversight_followup_fees_and_cooperation_status_values/1, ctpp_recommendation_response_status/3, recommendation_follow_up_duties_required/3, suspension_or_termination_decision_status/3, ctpp_annual_oversight_fee/3, ict_provider_opt_in_fee/3, ctpp_applicable_turnover_basis/3, ctpp_turnover_in_euro/3, ctpp_oversight_fee_payment_status/3]).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_fixtures, [dora_oversight_followup_fees_and_cooperation_subject/1, dora_oversight_followup_fees_and_cooperation_profile_for/2, dora_oversight_followup_fees_and_cooperation_assess/2]).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_queries, [dora_oversight_followup_fees_and_cooperation_what_if/4]).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_kernel, [dora_oversight_followup_fees_and_cooperation_input_problems/2]).

query_names([ctpp_recommendation_response_status, recommendation_follow_up_duties_required, suspension_or_termination_decision_status, ctpp_annual_oversight_fee, ict_provider_opt_in_fee, ctpp_applicable_turnover_basis, ctpp_turnover_in_euro, ctpp_oversight_fee_payment_status]).

single_answer(QueryName, Subject, Result, Citations) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(Subject, Profile),
    findall(Found - FoundCitations, call(QueryName, Profile, Found, FoundCitations), Answers),
    length(Answers, 1),
    Answers = [Result - Citations].

subject_status(Subject, Status) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(Subject, Profile),
    findall(Found, dora_oversight_followup_fees_and_cooperation_status(Profile, Found), Statuses),
    length(Statuses, 1),
    Statuses = [Status].

subject_has_expected_status(Subject) :-
    expected_subject_status(Subject, Expected),
    subject_status(Subject, Status),
    Status == Expected.

query_row_holds(Subject - QueryName - Expected) :-
    single_answer(QueryName, Subject, Result, _),
    Result == Expected.

answers_once(Subject, QueryName) :-
    single_answer(QueryName, Subject, _, _).

every_query_answers_once(Subject) :-
    query_names(QueryNames),
    maplist(answers_once(Subject), QueryNames).

checklist_is_non_empty(Subject) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(Subject, Profile),
    findall(Items, dora_oversight_followup_fees_and_cooperation_checklist(Profile, Items), Checklists),
    Checklists = [[_|_]].

status_in_vocabulary(Subject) :-
    subject_status(Subject, Status),
    dora_oversight_followup_fees_and_cooperation_status_values(StatusValues),
    member(Status, StatusValues).

cited_item(item(_, _, [cite(_)|_])).

expected_subject_status(response_intention_on_last_day, compliant).
expected_subject_status(response_intention_one_day_late, non_compliant).
expected_subject_status(response_leap_year_on_last_day, compliant).
expected_subject_status(response_leap_year_one_day_late, non_compliant).
expected_subject_status(response_none_on_last_day, compliant).
expected_subject_status(response_none_one_day_after, non_compliant).
expected_subject_status(response_explanation_sufficient, compliant).
expected_subject_status(response_explanation_insufficient, non_compliant).
expected_subject_status(response_receipt_date_unstated, compliance_undetermined).
expected_subject_status(response_absent_after_period, non_compliant).
expected_subject_status(response_absent_assessment_in_period, compliance_undetermined).
expected_subject_status(payment_on_thirtieth_of_april, compliant).
expected_subject_status(payment_on_first_of_may, non_compliant).
expected_subject_status(payment_unpaid_on_last_day_of_year, compliant).
expected_subject_status(payment_unpaid_after_year_end, non_compliant).
expected_subject_status(payment_fee_year_1899_rejected, input_rejected).
expected_subject_status(payment_fee_year_1900_accepted, compliant).
expected_subject_status(payment_fee_year_2200_rejected, input_rejected).
expected_subject_status(payment_fee_year_2199_accepted, compliant).
expected_subject_status(payment_paid_on_unstated, compliance_undetermined).
expected_subject_status(provider_designation_unstated, compliance_undetermined).
expected_subject_status(provider_not_designated, not_designated_as_critical).
expected_subject_status(duties_without_finding, compliant).
expected_subject_status(duties_with_finding_and_no_decision, compliant).
expected_subject_status(duties_with_suspension, compliant).
expected_subject_status(duties_with_termination, compliant).
expected_subject_status(duties_with_suspension_and_termination, compliant).
expected_subject_status(duties_suspension_unstated, compliant).
expected_subject_status(decision_notification_required_first, compliant).
expected_subject_status(decision_waiting_on_last_day, compliant).
expected_subject_status(decision_available_day_after, compliant).
expected_subject_status(decision_arrangements_in_place, compliant).
expected_subject_status(annual_fee_product_at_floor, compliant).
expected_subject_status(annual_fee_product_one_cent_above_floor, compliant).
expected_subject_status(annual_fee_quotient_one_cent_above_floor, compliant).
expected_subject_status(annual_fee_quotient_below_floor, compliant).
expected_subject_status(annual_fee_denominator_unstated, compliant).
expected_subject_status(first_published_list_equal_share, compliant).
expected_subject_status(first_year_from_first_of_january_2024, compliant).
expected_subject_status(first_year_from_thirty_first_of_december_2024, compliant).
expected_subject_status(first_year_from_first_of_july_2025, compliant).
expected_subject_status(opt_in_requested, compliant).
expected_subject_status(opt_in_not_requested, compliant).
expected_subject_status(turnover_basis_both_figures, compliant).
expected_subject_status(turnover_basis_financial_entity_figures_only, compliant).
expected_subject_status(turnover_basis_union_figures_only, compliant).
expected_subject_status(turnover_basis_neither_figure, compliant).
expected_subject_status(turnover_converted_exactly, compliant).
expected_subject_status(turnover_already_in_euro, compliant).
expected_subject_status(turnover_zero_revenue, compliant).

expected_query_result(response_intention_on_last_day, ctpp_recommendation_response_status, intention_to_follow_notified_in_time(date(2025, 3, 11))).
expected_query_result(response_intention_one_day_late, ctpp_recommendation_response_status, public_disclosure_ground(no_timely_notification, date(2025, 3, 11))).
expected_query_result(response_leap_year_on_last_day, ctpp_recommendation_response_status, intention_to_follow_notified_in_time(date(2024, 3, 1))).
expected_query_result(response_leap_year_one_day_late, ctpp_recommendation_response_status, public_disclosure_ground(no_timely_notification, date(2024, 3, 1))).
expected_query_result(response_none_on_last_day, ctpp_recommendation_response_status, response_period_running(date(2025, 3, 11))).
expected_query_result(response_none_one_day_after, ctpp_recommendation_response_status, public_disclosure_ground(no_timely_notification, date(2025, 3, 11))).
expected_query_result(response_explanation_sufficient, ctpp_recommendation_response_status, reasoned_explanation_given_in_time(date(2025, 3, 11))).
expected_query_result(response_explanation_insufficient, ctpp_recommendation_response_status, public_disclosure_ground(explanation_not_deemed_sufficient, date(2025, 3, 11))).
expected_query_result(response_receipt_date_unstated, ctpp_recommendation_response_status, indeterminate([recommendations_received_on])).
expected_query_result(response_absent_after_period, ctpp_recommendation_response_status, public_disclosure_ground(no_timely_notification, date(2025, 3, 11))).
expected_query_result(response_absent_assessment_in_period, ctpp_recommendation_response_status, indeterminate([provider_response])).
expected_query_result(payment_on_thirtieth_of_april, ctpp_recommendation_response_status, no_recommendations_issued).
expected_query_result(response_intention_on_last_day, ctpp_oversight_fee_payment_status, paid_in_time(date(2025, 4, 30))).
expected_query_result(payment_on_thirtieth_of_april, ctpp_oversight_fee_payment_status, paid_in_time(date(2025, 4, 30))).
expected_query_result(payment_on_first_of_may, ctpp_oversight_fee_payment_status, paid_late(date(2025, 4, 30))).
expected_query_result(payment_unpaid_on_last_day_of_year, ctpp_oversight_fee_payment_status, payment_due_by(date(2025, 12, 31))).
expected_query_result(payment_unpaid_after_year_end, ctpp_oversight_fee_payment_status, payment_overdue(date(2025, 12, 31))).
expected_query_result(payment_fee_year_1899_rejected, ctpp_oversight_fee_payment_status, input_problems([wrong_type(fee_year)])).
expected_query_result(payment_fee_year_1900_accepted, ctpp_oversight_fee_payment_status, paid_in_time(date(1900, 4, 30))).
expected_query_result(payment_fee_year_2200_rejected, ctpp_oversight_fee_payment_status, input_problems([wrong_type(fee_year)])).
expected_query_result(payment_fee_year_2199_accepted, ctpp_oversight_fee_payment_status, paid_in_time(date(2199, 4, 30))).
expected_query_result(payment_paid_on_unstated, ctpp_oversight_fee_payment_status, indeterminate([fee_paid_on])).
expected_query_result(provider_designation_unstated, ctpp_recommendation_response_status, indeterminate([provider_designated_as_critical])).
expected_query_result(provider_designation_unstated, recommendation_follow_up_duties_required, indeterminate([provider_designated_as_critical])).
expected_query_result(provider_designation_unstated, suspension_or_termination_decision_status, indeterminate([provider_designated_as_critical])).
expected_query_result(provider_designation_unstated, ctpp_annual_oversight_fee, indeterminate([provider_designated_as_critical])).
expected_query_result(provider_designation_unstated, ict_provider_opt_in_fee, indeterminate([designation_requested_under_article_31_11])).
expected_query_result(provider_designation_unstated, ctpp_applicable_turnover_basis, indeterminate([provider_designated_as_critical])).
expected_query_result(provider_designation_unstated, ctpp_turnover_in_euro, indeterminate([provider_designated_as_critical])).
expected_query_result(provider_designation_unstated, ctpp_oversight_fee_payment_status, indeterminate([provider_designated_as_critical])).
expected_query_result(provider_not_designated, ctpp_recommendation_response_status, not_designated_as_critical).
expected_query_result(provider_not_designated, recommendation_follow_up_duties_required, not_designated_as_critical).
expected_query_result(provider_not_designated, suspension_or_termination_decision_status, not_designated_as_critical).
expected_query_result(provider_not_designated, ctpp_annual_oversight_fee, not_designated_as_critical).
expected_query_result(provider_not_designated, ict_provider_opt_in_fee, indeterminate([designation_requested_under_article_31_11])).
expected_query_result(provider_not_designated, ctpp_applicable_turnover_basis, not_designated_as_critical).
expected_query_result(provider_not_designated, ctpp_turnover_in_euro, not_designated_as_critical).
expected_query_result(provider_not_designated, ctpp_oversight_fee_payment_status, not_designated_as_critical).
expected_query_result(duties_without_finding, recommendation_follow_up_duties_required, required([provider_notify_intention_or_explain_non_compliance, competent_authority_inform_financial_entity_of_identified_risks, financial_entity_take_identified_risks_into_account])).
expected_query_result(duties_with_finding_and_no_decision, recommendation_follow_up_duties_required, required([provider_notify_intention_or_explain_non_compliance, competent_authority_inform_financial_entity_of_identified_risks, financial_entity_take_identified_risks_into_account, competent_authority_notify_possibility_of_decision])).
expected_query_result(duties_with_suspension, recommendation_follow_up_duties_required, required([provider_notify_intention_or_explain_non_compliance, competent_authority_inform_financial_entity_of_identified_risks, financial_entity_take_identified_risks_into_account, competent_authority_notify_possibility_of_decision, financial_entity_suspend_use_of_service, competent_authority_grant_period_to_adjust_arrangements, provider_cooperate_fully_with_impacted_financial_entities])).
expected_query_result(duties_with_termination, recommendation_follow_up_duties_required, required([provider_notify_intention_or_explain_non_compliance, competent_authority_inform_financial_entity_of_identified_risks, financial_entity_take_identified_risks_into_account, competent_authority_notify_possibility_of_decision, financial_entity_terminate_contractual_arrangements, competent_authority_grant_period_to_adjust_arrangements, provider_cooperate_fully_with_impacted_financial_entities])).
expected_query_result(duties_with_suspension_and_termination, recommendation_follow_up_duties_required, required([provider_notify_intention_or_explain_non_compliance, competent_authority_inform_financial_entity_of_identified_risks, financial_entity_take_identified_risks_into_account, competent_authority_notify_possibility_of_decision, financial_entity_suspend_use_of_service, financial_entity_terminate_contractual_arrangements, competent_authority_grant_period_to_adjust_arrangements, provider_cooperate_fully_with_impacted_financial_entities])).
expected_query_result(duties_suspension_unstated, recommendation_follow_up_duties_required, indeterminate([suspension_decision_taken])).
expected_query_result(payment_on_thirtieth_of_april, recommendation_follow_up_duties_required, no_recommendations_issued).
expected_query_result(duties_without_finding, suspension_or_termination_decision_status, no_decision_ground).
expected_query_result(duties_with_finding_and_no_decision, suspension_or_termination_decision_status, indeterminate([possible_decision_notification_given])).
expected_query_result(decision_notification_required_first, suspension_or_termination_decision_status, notification_of_possible_decision_required_first).
expected_query_result(decision_waiting_on_last_day, suspension_or_termination_decision_status, decision_waiting_period_running(date(2025, 3, 11))).
expected_query_result(decision_available_day_after, suspension_or_termination_decision_status, suspension_or_termination_decision_available).
expected_query_result(decision_arrangements_in_place, suspension_or_termination_decision_status, contractual_arrangements_address_risks).
expected_query_result(annual_fee_product_at_floor, suspension_or_termination_decision_status, no_recommendations_issued).
expected_query_result(response_intention_on_last_day, ctpp_annual_oversight_fee, indeterminate([fee_year_is_first_year_of_designation])).
expected_query_result(annual_fee_product_at_floor, ctpp_annual_oversight_fee, annual_oversight_fee(amount(5000000, 1))).
expected_query_result(annual_fee_product_one_cent_above_floor, ctpp_annual_oversight_fee, annual_oversight_fee(amount(5000001, 1))).
expected_query_result(annual_fee_quotient_one_cent_above_floor, ctpp_annual_oversight_fee, annual_oversight_fee(amount(5000001, 1))).
expected_query_result(annual_fee_quotient_below_floor, ctpp_annual_oversight_fee, annual_oversight_fee(amount(5000000, 1))).
expected_query_result(annual_fee_denominator_unstated, ctpp_annual_oversight_fee, indeterminate([turnover_coefficient_denominator])).
expected_query_result(first_published_list_equal_share, ctpp_annual_oversight_fee, first_published_list_fee(amount(200000000, 3))).
expected_query_result(first_year_from_first_of_january_2024, ctpp_annual_oversight_fee, first_year_of_designation_fee(amount(1000, 3))).
expected_query_result(first_year_from_thirty_first_of_december_2024, ctpp_annual_oversight_fee, first_year_of_designation_fee(amount(500, 549))).
expected_query_result(first_year_from_first_of_july_2025, ctpp_annual_oversight_fee, first_year_of_designation_fee(amount(184000000, 1))).
expected_query_result(opt_in_requested, ict_provider_opt_in_fee, opt_in_fee(amount(5000000, 1))).
expected_query_result(opt_in_not_requested, ict_provider_opt_in_fee, no_opt_in_fee).
expected_query_result(turnover_basis_both_figures, ctpp_applicable_turnover_basis, union_revenues_from_listed_services_to_financial_entities).
expected_query_result(turnover_basis_financial_entity_figures_only, ctpp_applicable_turnover_basis, worldwide_turnover_from_listed_services).
expected_query_result(turnover_basis_union_figures_only, ctpp_applicable_turnover_basis, union_turnover_from_listed_services_any_clients).
expected_query_result(turnover_basis_neither_figure, ctpp_applicable_turnover_basis, worldwide_turnover_any_clients).
expected_query_result(opt_in_requested, ctpp_applicable_turnover_basis, indeterminate([audited_figures_with_financial_entity_revenues_given_in_time])).
expected_query_result(turnover_converted_exactly, ctpp_turnover_in_euro, turnover_in_euro(amount(1028800, 9))).
expected_query_result(turnover_already_in_euro, ctpp_turnover_in_euro, turnover_in_euro(amount(5000, 1))).
expected_query_result(turnover_zero_revenue, ctpp_turnover_in_euro, turnover_in_euro(amount(0, 1))).
expected_query_result(opt_in_requested, ctpp_turnover_in_euro, indeterminate([revenue_in_reporting_currency_minor_units])).

test(every_fixture_subject_has_an_expected_status) :-
    findall(Subject, dora_oversight_followup_fees_and_cooperation_subject(Subject), Subjects),
    length(Subjects, 50),
    findall(Listed, expected_subject_status(Listed, _), ListedSubjects),
    clausal_msort(Subjects, SortedSubjects),
    clausal_msort(ListedSubjects, SortedListedSubjects),
    SortedSubjects == SortedListedSubjects.
test(every_fixture_subject_resolves_to_its_expected_status) :-
    findall(Subject, dora_oversight_followup_fees_and_cooperation_subject(Subject), Subjects),
    maplist(subject_has_expected_status, Subjects).
test(every_expected_query_answer_holds) :-
    findall(Subject - QueryName - Expected, expected_query_result(Subject, QueryName, Expected), Rows),
    length(Rows, RowCount),
    RowCount > 60,
    maplist(query_row_holds, Rows).
test(every_query_answers_exactly_once_on_every_subject) :-
    findall(Subject, dora_oversight_followup_fees_and_cooperation_subject(Subject), Subjects),
    maplist(every_query_answers_once, Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, dora_oversight_followup_fees_and_cooperation_subject(Subject), Subjects),
    maplist(checklist_is_non_empty, Subjects).
test(every_subject_status_is_in_the_vocabulary) :-
    findall(Subject, dora_oversight_followup_fees_and_cooperation_subject(Subject), Subjects),
    maplist(status_in_vocabulary, Subjects).
test(response_on_last_day_is_compliant_with_citations) :-
    dora_oversight_followup_fees_and_cooperation_assess(response_intention_on_last_day, dora_oversight_followup_fees_and_cooperation_verdict(Status, Citations)),
    Status == compliant,
    sort(Citations, SortedCitations),
    SortedCitations == [cite(eu_reg_2022_2554_art_42_1), cite(eu_reg_2022_2554_art_42_2), cite(eu_reg_2024_1505_art_5_1), cite(eu_reg_2024_1505_art_5_3), cite(eu_reg_2024_1505_art_5_4)].
test(response_one_day_late_is_non_compliant) :-
    dora_oversight_followup_fees_and_cooperation_assess(response_intention_one_day_late, dora_oversight_followup_fees_and_cooperation_verdict(Status, _)),
    Status == non_compliant.
test(payment_on_thirtieth_of_april_is_compliant) :-
    subject_status(payment_on_thirtieth_of_april, Status),
    Status == compliant.
test(payment_on_first_of_may_is_non_compliant) :-
    subject_status(payment_on_first_of_may, Status),
    Status == non_compliant.
test(fee_year_1899_is_rejected_with_no_citations) :-
    dora_oversight_followup_fees_and_cooperation_assess(payment_fee_year_1899_rejected, dora_oversight_followup_fees_and_cooperation_verdict(Status, Citations)),
    Status == input_rejected,
    Citations == [].
test(not_designated_carries_the_verdict_citations) :-
    dora_oversight_followup_fees_and_cooperation_assess(provider_not_designated, dora_oversight_followup_fees_and_cooperation_verdict(Status, Citations)),
    Status == not_designated_as_critical,
    sort(Citations, SortedCitations),
    SortedCitations == [cite(eu_reg_2022_2554_art_42_1), cite(eu_reg_2022_2554_art_42_2), cite(eu_reg_2024_1505_art_5_1), cite(eu_reg_2024_1505_art_5_3), cite(eu_reg_2024_1505_art_5_4)].
test(designation_unstated_is_undetermined_with_no_citations) :-
    dora_oversight_followup_fees_and_cooperation_assess(provider_designation_unstated, dora_oversight_followup_fees_and_cooperation_verdict(Status, Citations)),
    Status == compliance_undetermined,
    Citations == [].
test(every_fixture_profile_is_resolvable) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(response_intention_on_last_day, Profile),
    dora_oversight_followup_fees_and_cooperation_decision_resolvable(Profile).
test(decide_answers_once) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(response_none_one_day_after, Profile),
    findall(Verdict, decide_dora_oversight_followup_fees_and_cooperation(Profile, Verdict), Verdicts),
    length(Verdicts, 1).
test(a_compliant_checklist_cites_every_item) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(response_intention_on_last_day, Profile),
    dora_oversight_followup_fees_and_cooperation_checklist(Profile, Items),
    length(Items, 2),
    maplist(cited_item, Items).
test(a_late_response_is_the_unmet_item) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(response_intention_one_day_late, Profile),
    dora_oversight_followup_fees_and_cooperation_checklist(Profile, Items),
    member(item(recommendation_response, ResponseStatus, _), Items),
    ResponseStatus == unmet(no_timely_notification),
    member(item(oversight_fee_payment, PaymentStatus, _), Items),
    PaymentStatus == met.
test(a_response_on_last_day_is_a_met_item) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(response_intention_on_last_day, Profile),
    dora_oversight_followup_fees_and_cooperation_checklist(Profile, Items),
    member(item(recommendation_response, ResponseStatus, _), Items),
    ResponseStatus == met.
test(a_missing_paid_on_date_is_an_unknown_item) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_paid_on_unstated, Profile),
    dora_oversight_followup_fees_and_cooperation_checklist(Profile, Items),
    member(item(oversight_fee_payment, PaymentStatus, _), Items),
    PaymentStatus == unknown([fee_paid_on]).
test(response_last_day_and_its_citations) :-
    single_answer(ctpp_recommendation_response_status, response_intention_on_last_day, Result, Citations),
    Result == intention_to_follow_notified_in_time(date(2025, 3, 11)),
    sort(Citations, SortedCitations),
    SortedCitations == [cite(eu_reg_2022_2554_art_42_1), cite(eu_reg_2022_2554_art_42_2)].
test(an_indeterminate_answer_has_no_citations) :-
    single_answer(ctpp_recommendation_response_status, response_absent_assessment_in_period, Result, Citations),
    Result == indeterminate([provider_response]),
    Citations == [].
test(decision_last_day_and_its_citations) :-
    single_answer(suspension_or_termination_decision_status, decision_waiting_on_last_day, Result, Citations),
    Result == decision_waiting_period_running(date(2025, 3, 11)),
    sort(Citations, SortedCitations),
    SortedCitations == [cite(eu_reg_2022_2554_art_42_4), cite(eu_reg_2022_2554_art_42_6)].
test(payment_last_day_and_its_citations) :-
    single_answer(ctpp_oversight_fee_payment_status, payment_on_first_of_may, Result, Citations),
    Result == paid_late(date(2025, 4, 30)),
    sort(Citations, SortedCitations),
    SortedCitations == [cite(eu_reg_2024_1505_art_5_1), cite(eu_reg_2024_1505_art_5_3), cite(eu_reg_2024_1505_art_5_4)].
test(duties_with_suspension_cite_each_duty) :-
    single_answer(recommendation_follow_up_duties_required, duties_with_suspension, _, Citations),
    sort(Citations, SortedCitations),
    SortedCitations == [cite(eu_reg_2022_2554_art_42_1), cite(eu_reg_2022_2554_art_42_3), cite(eu_reg_2022_2554_art_42_4), cite(eu_reg_2022_2554_art_42_6), cite(eu_reg_2022_2554_art_42_8), cite(eu_reg_2022_2554_art_42_9)].
test(duties_without_finding_cite_two_provisions) :-
    single_answer(recommendation_follow_up_duties_required, duties_without_finding, _, Citations),
    sort(Citations, SortedCitations),
    SortedCitations == [cite(eu_reg_2022_2554_art_42_1), cite(eu_reg_2022_2554_art_42_3)].
test(annual_fee_cites_six_provisions) :-
    single_answer(ctpp_annual_oversight_fee, annual_fee_product_at_floor, _, Citations),
    sort(Citations, SortedCitations),
    SortedCitations == [cite(eu_reg_2022_2554_art_43_1), cite(eu_reg_2024_1505_art_3_1), cite(eu_reg_2024_1505_art_3_2), cite(eu_reg_2024_1505_art_3_3), cite(eu_reg_2024_1505_art_4_1), cite(eu_reg_2024_1505_art_4_2)].
test(opt_in_fee_cites_article_4_3) :-
    single_answer(ict_provider_opt_in_fee, opt_in_requested, _, Citations),
    Citations == [cite(eu_reg_2024_1505_art_4_3)].
test(turnover_basis_cites_article_2) :-
    single_answer(ctpp_applicable_turnover_basis, turnover_basis_neither_figure, _, Citations),
    sort(Citations, SortedCitations),
    SortedCitations == [cite(eu_reg_2024_1505_art_2_1), cite(eu_reg_2024_1505_art_2_2), cite(eu_reg_2024_1505_art_2_3)].
test(turnover_in_euro_cites_article_2_4) :-
    single_answer(ctpp_turnover_in_euro, turnover_converted_exactly, _, Citations),
    Citations == [cite(eu_reg_2024_1505_art_2_4)].
test(input_check_names_the_fee_year_of_1899) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_fee_year_1899_rejected, Profile),
    dora_oversight_followup_fees_and_cooperation_input_problems(Profile, Problems),
    Problems == [wrong_type(fee_year)].
test(input_check_accepts_the_fee_year_of_1900) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_fee_year_1900_accepted, Profile),
    dora_oversight_followup_fees_and_cooperation_input_problems(Profile, Problems),
    Problems == [].
test(every_query_rejects_the_fee_year_of_2200) :-
    query_names(QueryNames),
    findall(Result - Citations, (member(QueryName, QueryNames), single_answer(QueryName, payment_fee_year_2200_rejected, Result, Citations)), Answers),
    length(Answers, 8),
    sort(Answers, Distinct),
    Distinct == [input_problems([wrong_type(fee_year)]) - []].
test(input_check_orders_contract_keys_then_unknown) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(colour, red), attribute(fee_paid, true), attribute(fee_paid, false), attribute(fee_year, 5000000.0)], Problems),
    Problems == [wrong_type(fee_year), duplicate_key(fee_paid), unknown_key(colour)].
test(input_check_on_a_partial_list) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(fee_paid, true)|_], Problems),
    Problems == [wrong_type(profile)].
test(what_if_the_late_response_had_been_on_the_last_day) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(response_intention_one_day_late, Profile),
    dora_oversight_followup_fees_and_cooperation_what_if(Profile, provider_response_given_on, date(2025, 3, 11), Status),
    Status == compliant.
test(what_if_the_timely_response_had_been_a_day_late) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(response_intention_on_last_day, Profile),
    dora_oversight_followup_fees_and_cooperation_what_if(Profile, provider_response_given_on, date(2025, 3, 12), Status),
    Status == non_compliant.

test(response_one_day_late_is_not_compliant, fail) :-
    dora_oversight_followup_fees_and_cooperation_assess(response_intention_one_day_late, dora_oversight_followup_fees_and_cooperation_verdict(compliant, _)).
test(payment_on_first_of_may_is_not_compliant, fail) :-
    subject_status(payment_on_first_of_may, compliant).
test(fee_year_1900_is_not_rejected, fail) :-
    subject_status(payment_fee_year_1900_accepted, input_rejected).
test(response_one_day_late_is_not_in_time, fail) :-
    single_answer(ctpp_recommendation_response_status, response_intention_one_day_late, intention_to_follow_notified_in_time(_), _).
test(response_on_last_day_is_not_a_disclosure_ground, fail) :-
    single_answer(ctpp_recommendation_response_status, response_intention_on_last_day, public_disclosure_ground(_, _), _).
test(decision_not_available_on_last_day, fail) :-
    single_answer(suspension_or_termination_decision_status, decision_waiting_on_last_day, suspension_or_termination_decision_available, _).
test(payment_on_thirtieth_of_april_is_not_late, fail) :-
    single_answer(ctpp_oversight_fee_payment_status, payment_on_thirtieth_of_april, paid_late(_), _).
test(product_one_cent_above_floor_is_not_the_floor, fail) :-
    single_answer(ctpp_annual_oversight_fee, annual_fee_product_one_cent_above_floor, annual_oversight_fee(amount(5000000, 1)), _).

cp_test_names([every_fixture_subject_has_an_expected_status, every_fixture_subject_resolves_to_its_expected_status, every_expected_query_answer_holds, every_query_answers_exactly_once_on_every_subject, every_subject_has_a_non_empty_checklist, every_subject_status_is_in_the_vocabulary, response_on_last_day_is_compliant_with_citations, response_one_day_late_is_non_compliant, payment_on_thirtieth_of_april_is_compliant, payment_on_first_of_may_is_non_compliant, fee_year_1899_is_rejected_with_no_citations, not_designated_carries_the_verdict_citations, designation_unstated_is_undetermined_with_no_citations, every_fixture_profile_is_resolvable, decide_answers_once, a_compliant_checklist_cites_every_item, a_late_response_is_the_unmet_item, a_response_on_last_day_is_a_met_item, a_missing_paid_on_date_is_an_unknown_item, response_last_day_and_its_citations, an_indeterminate_answer_has_no_citations, decision_last_day_and_its_citations, payment_last_day_and_its_citations, duties_with_suspension_cite_each_duty, duties_without_finding_cite_two_provisions, annual_fee_cites_six_provisions, opt_in_fee_cites_article_4_3, turnover_basis_cites_article_2, turnover_in_euro_cites_article_2_4, input_check_names_the_fee_year_of_1899, input_check_accepts_the_fee_year_of_1900, every_query_rejects_the_fee_year_of_2200, input_check_orders_contract_keys_then_unknown, input_check_on_a_partial_list, what_if_the_late_response_had_been_on_the_last_day, what_if_the_timely_response_had_been_a_day_late]).
cp_test_fail_names([response_one_day_late_is_not_compliant, payment_on_first_of_may_is_not_compliant, fee_year_1900_is_not_rejected, response_one_day_late_is_not_in_time, response_on_last_day_is_not_a_disclosure_ground, decision_not_available_on_last_day, payment_on_thirtieth_of_april_is_not_late, product_one_cent_above_floor_is_not_the_floor]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
