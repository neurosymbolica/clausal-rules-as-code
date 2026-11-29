% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_ai_office_enforcement_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_ai_office_enforcement_ai_office_enforcement, [information_request_content/4, inspection_information/4, inspection_power/4, investigation_step/4, commitments_decision/4, commitment_proceedings_reopening/4, non_compliance_procedure/4, measures_description_duty/4, fine_tier/4, periodic_penalty_payment/4, limitation_period_start/4, file_access/4, decision_publication/4, ai_office_enforcement_status/2, ai_office_enforcement_status_values/1]).
:- use_module(m__eu_ai_act_ai_office_enforcement_kernel, [ai_office_enforcement_input_problems/2]).
:- use_module(m__eu_ai_act_ai_office_enforcement_fixtures, [ai_office_enforcement_profile_for/2]).

subject_parts(Subject, Profile, AssessmentDate) :-
    ai_office_enforcement_profile_for(Subject, ai_office_enforcement_request(_, Profile, AssessmentDate)).

same_citations(Actual, Expected) :-
    sort(Actual, Sorted),
    sort(Expected, Sorted).

test(status_holds_with_the_verdict_bound) :-
    ai_office_enforcement_profile_for(todo_baseline_subject, Request),
    findall(Status, ai_office_enforcement_status(Request, Status), [BaselineStatus]),
    ai_office_enforcement_status(Request, BaselineStatus).
test(bound_request_meets_article_75a_3) :-
    subject_parts(simple_request_complete_copy_sent, Profile, AssessmentDate),
    information_request_content(Profile, AssessmentDate, request_meets_article_75a_3, [cite(eu_reg_2024_1689_art_75a_3)]).
test(bound_inspection_information_duties_met) :-
    subject_parts(inspection_information_complete, Profile, AssessmentDate),
    inspection_information(Profile, AssessmentDate, inspection_information_duties_met, [cite(eu_reg_2024_1689_art_75a_4)]).
test(bound_officials_may_seal) :-
    subject_parts(seal_within_necessity, Profile, AssessmentDate),
    inspection_power(Profile, AssessmentDate, officials_may_seal, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_e)]).
test(bound_notification_duty_met) :-
    subject_parts(investigation_started_notified, Profile, AssessmentDate),
    investigation_step(Profile, AssessmentDate, notification_duty_under_article_75a_2_met, [cite(eu_reg_2024_1689_art_75a_2)]).
test(bound_commitments_to_be_rejected) :-
    subject_parts(commitments_considered_unable, Profile, AssessmentDate),
    commitments_decision(Profile, AssessmentDate, commitments_to_be_rejected_in_a_reasoned_decision, [cite(eu_reg_2024_1689_art_75b)]).
test(bound_may_reopen_the_proceedings) :-
    subject_parts(reopen_on_misleading_information, Profile, AssessmentDate),
    commitment_proceedings_reopening(Profile, AssessmentDate, may_reopen_the_proceedings, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_75b), cite(eu_reg_2024_1689_art_75b_a), cite(eu_reg_2024_1689_art_75b_b), cite(eu_reg_2024_1689_art_75b_c)]).
test(bound_preliminary_findings_to_explain_the_measures) :-
    subject_parts(preliminary_findings_without_measures, Profile, AssessmentDate),
    non_compliance_procedure(Profile, AssessmentDate, preliminary_findings_to_explain_the_measures, [cite(eu_reg_2024_1689_art_75c_2)]).
test(bound_description_now_due) :-
    subject_parts(measures_already_implemented, Profile, AssessmentDate),
    measures_description_duty(Profile, AssessmentDate, description_of_the_measures_taken_now_due, [cite(eu_reg_2024_1689_art_75c_3)]).
test(bound_fine_as_referred_to_in_article_99_5) :-
    subject_parts(misleading_reply, Profile, AssessmentDate),
    fine_tier(Profile, AssessmentDate, subject_to_administrative_fines_as_referred_to_in_article_99_5, [cite(eu_reg_2024_1689_art_75c_4)]).
test(bound_periodic_penalty_payment_may_be_imposed) :-
    subject_parts(request_by_decision_reply_compelled, Profile, AssessmentDate),
    periodic_penalty_payment(Profile, AssessmentDate, periodic_penalty_payment_may_be_imposed, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_75c_5), cite(eu_reg_2024_1689_art_75c_5_a), cite(eu_reg_2024_1689_art_75c_5_b), cite(eu_reg_2024_1689_art_75c_5_c), cite(eu_reg_2024_1689_art_75c_5_d), cite(eu_reg_2024_1689_art_75c_5_e), cite(eu_reg_2024_1689_art_75c_5_f), cite(eu_reg_2024_1689_art_75c_5_g)]).
test(bound_limitation_from_the_day_committed) :-
    subject_parts(single_infringement, Profile, AssessmentDate),
    limitation_period_start(Profile, AssessmentDate, five_years_from_the_day_the_infringement_is_committed, [cite(eu_reg_2024_1689_art_75c_8)]).
test(bound_correspondence_not_covered) :-
    subject_parts(correspondence_item, Profile, AssessmentDate),
    file_access(Profile, AssessmentDate, not_covered_by_the_right_of_access_to_the_file, [cite(eu_reg_2024_1689_art_75d_2)]).
test(bound_publication_does_not_state) :-
    subject_parts(publication_without_names_of_a_commitment_decision, Profile, AssessmentDate),
    decision_publication(Profile, AssessmentDate, publication_does_not_state_what_article_75d_4_requires, [cite(eu_reg_2024_1689_art_75d_4)]).
test(an_empty_profile_has_no_problem) :-
    ai_office_enforcement_input_problems([], []).
test(unsure_is_a_judgement_value) :-
    ai_office_enforcement_input_problems([attribute(reasonable_grounds_to_suspect_non_compliance, unsure)], []).
test(unsure_in_a_crisp_key_is_wrong_type) :-
    ai_office_enforcement_input_problems([attribute(measures_implemented, unsure)], [wrong_type(measures_implemented)]).
test(an_enumeration_key_outside_its_atoms_is_wrong_type) :-
    ai_office_enforcement_input_problems([attribute(file_item, secret_item)], [wrong_type(file_item)]).
test(a_string_value_is_wrong_type) :-
    ai_office_enforcement_input_problems([attribute(investigation_started, "true")], [wrong_type(investigation_started)]).
test(a_number_value_is_wrong_type) :-
    ai_office_enforcement_input_problems([attribute(investigation_started, 1)], [wrong_type(investigation_started)]).
test(a_compound_value_is_wrong_type) :-
    ai_office_enforcement_input_problems([attribute(file_item, item(other_item_of_the_file))], [wrong_type(file_item)]).
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    ai_office_enforcement_input_problems([attribute(file_item, _)], [wrong_type(file_item)]).
test(an_unknown_key_value_is_never_checked) :-
    ai_office_enforcement_input_problems([attribute(foo, _)], [unknown_key(foo)]).
test(a_repeated_unknown_key_is_named_once) :-
    ai_office_enforcement_input_problems([attribute(foo, 1), attribute(foo, 2)], [unknown_key(foo)]).
test(a_duplicate_key_with_equal_values) :-
    ai_office_enforcement_input_problems([attribute(file_item, other_item_of_the_file), attribute(file_item, other_item_of_the_file)], [duplicate_key(file_item)]).
test(a_duplicate_key_is_never_also_wrong_type) :-
    ai_office_enforcement_input_problems([attribute(file_item, 3), attribute(file_item, 4)], [duplicate_key(file_item)]).
test(problems_follow_the_contract_order_then_unknown_keys) :-
    ai_office_enforcement_input_problems([attribute(zzz, 1), attribute(file_item, bad), attribute(information_request_form, bad)], [wrong_type(information_request_form), wrong_type(file_item), unknown_key(zzz)]).
test(a_number_key_is_an_unknown_key) :-
    ai_office_enforcement_input_problems([attribute(3, true)], [unknown_key(3)]).
test(two_unbound_keys_are_two_unknown_keys) :-
    ai_office_enforcement_input_problems([attribute(FirstKey, true), attribute(SecondKey, true)], Problems),
    Problems = [unknown_key(FirstFound), unknown_key(SecondFound)],
    FirstFound == FirstKey,
    SecondFound == SecondKey.
test(the_same_unbound_key_twice_is_one_unknown_key) :-
    ai_office_enforcement_input_problems([attribute(SameKey, true), attribute(SameKey, false)], Problems),
    Problems = [unknown_key(Found)],
    Found == SameKey.
test(a_non_attribute_element_makes_the_profile_wrong) :-
    ai_office_enforcement_input_problems([attribute(file_item, other_item_of_the_file), foo], [wrong_type(profile)]).
test(a_partial_list_is_not_a_profile) :-
    ai_office_enforcement_input_problems([attribute(file_item, other_item_of_the_file)|_], [wrong_type(profile)]).
test(an_unbound_profile_is_not_a_profile) :-
    ai_office_enforcement_input_problems(_, [wrong_type(profile)]).
test(an_atom_is_not_a_profile) :-
    ai_office_enforcement_input_problems(not_a_list, [wrong_type(profile)]).
test(the_input_check_has_one_solution) :-
    findall(Problems, ai_office_enforcement_input_problems([attribute(foo, 1), attribute(file_item, bad)], Problems), [_]).
test(a_query_answers_input_problems_first) :-
    file_access([attribute(file_item, other_item_of_the_file), attribute(foo, 1)], date(2026, 9, 1), input_problems([unknown_key(foo)]), []).
test(profile_problems_come_before_the_date_problem) :-
    fine_tier(not_a_list, not_a_date, input_problems([wrong_type(profile), wrong_type(assessment_date)]), []).
test(input_problems_come_before_the_date_step) :-
    file_access([attribute(file_item, bad)], date(2026, 8, 1), input_problems([wrong_type(file_item)]), []).
test(an_impossible_february_day_is_wrong_type) :-
    fine_tier([], date(2026, 2, 29), input_problems([wrong_type(assessment_date)]), []).
test(month_thirteen_is_wrong_type) :-
    fine_tier([], date(2026, 13, 1), input_problems([wrong_type(assessment_date)]), []).
test(year_zero_is_wrong_type) :-
    fine_tier([], date(0, 1, 1), input_problems([wrong_type(assessment_date)]), []).
test(nineteen_hundred_is_not_a_leap_year) :-
    fine_tier([], date(1900, 2, 29), input_problems([wrong_type(assessment_date)]), []).
test(an_unbound_date_part_is_wrong_type) :-
    fine_tier([], date(2026, _, 1), input_problems([wrong_type(assessment_date)]), []).
test(a_float_year_is_wrong_type) :-
    fine_tier([], date(2026.0, 9, 1), input_problems([wrong_type(assessment_date)]), []).
test(two_thousand_is_a_leap_year_and_before_the_date) :-
    fine_tier([], date(2000, 2, 29), not_applicable_on_date, [cite(eu_reg_2024_1689_art_113)]).
test(the_first_valid_day_is_answered) :-
    file_access([], date(1, 1, 1), not_applicable_on_date, [cite(eu_reg_2024_1689_art_113)]).
test(the_last_valid_day_is_answered) :-
    fine_tier([], date(9999, 12, 31), indeterminate([conduct_to_be_fined]), []).

test(every_other_bound_status_is_rejected, fail) :-
    ai_office_enforcement_profile_for(todo_baseline_subject, Request),
    findall(Status, ai_office_enforcement_status(Request, Status), [BaselineStatus]),
    ai_office_enforcement_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    ai_office_enforcement_status(Request, Other).
test(bound_wrong_verdict_is_rejected, fail) :-
    subject_parts(other_file_item, Profile, AssessmentDate),
    file_access(Profile, AssessmentDate, not_covered_by_the_right_of_access_to_the_file, _).
test(bound_wrong_citations_are_rejected, fail) :-
    subject_parts(other_file_item, Profile, AssessmentDate),
    file_access(Profile, AssessmentDate, access_under_the_terms_of_a_negotiated_disclosure, [cite(eu_reg_2024_1689_art_113)]).

cp_test_names([status_holds_with_the_verdict_bound, bound_request_meets_article_75a_3, bound_inspection_information_duties_met, bound_officials_may_seal, bound_notification_duty_met, bound_commitments_to_be_rejected, bound_may_reopen_the_proceedings, bound_preliminary_findings_to_explain_the_measures, bound_description_now_due, bound_fine_as_referred_to_in_article_99_5, bound_periodic_penalty_payment_may_be_imposed, bound_limitation_from_the_day_committed, bound_correspondence_not_covered, bound_publication_does_not_state, an_empty_profile_has_no_problem, unsure_is_a_judgement_value, unsure_in_a_crisp_key_is_wrong_type, an_enumeration_key_outside_its_atoms_is_wrong_type, a_string_value_is_wrong_type, a_number_value_is_wrong_type, a_compound_value_is_wrong_type, an_unbound_value_of_a_contract_key_is_wrong_type, an_unknown_key_value_is_never_checked, a_repeated_unknown_key_is_named_once, a_duplicate_key_with_equal_values, a_duplicate_key_is_never_also_wrong_type, problems_follow_the_contract_order_then_unknown_keys, a_number_key_is_an_unknown_key, two_unbound_keys_are_two_unknown_keys, the_same_unbound_key_twice_is_one_unknown_key, a_non_attribute_element_makes_the_profile_wrong, a_partial_list_is_not_a_profile, an_unbound_profile_is_not_a_profile, an_atom_is_not_a_profile, the_input_check_has_one_solution, a_query_answers_input_problems_first, profile_problems_come_before_the_date_problem, input_problems_come_before_the_date_step, an_impossible_february_day_is_wrong_type, month_thirteen_is_wrong_type, year_zero_is_wrong_type, nineteen_hundred_is_not_a_leap_year, an_unbound_date_part_is_wrong_type, a_float_year_is_wrong_type, two_thousand_is_a_leap_year_and_before_the_date, the_first_valid_day_is_answered, the_last_valid_day_is_answered]).
cp_test_fail_names([every_other_bound_status_is_rejected, bound_wrong_verdict_is_rejected, bound_wrong_citations_are_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
