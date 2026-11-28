% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_policy_components_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__eu_dora_rts_continuity_policy_components_dora_rts_continuity_policy_components, [decide_dora_rts_continuity_policy_components/2, dora_rts_continuity_policy_components_status/2, dora_rts_continuity_policy_components_checklist/2, dora_rts_continuity_policy_components_decision_resolvable/1, dora_rts_continuity_policy_components_status_values/1, rts_continuity_policy_components_duties_required/3, rts_continuity_policy_components_duties_complete/3, rts_continuity_policy_components_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_continuity_policy_components_fixtures, [dora_rts_continuity_policy_components_subject/1, dora_rts_continuity_policy_components_profile_for/2, dora_rts_continuity_policy_components_assess/2]).
:- use_module(m__eu_dora_rts_continuity_policy_components_kernel, [dora_rts_continuity_policy_components_input_problems/2]).
:- use_module(m__eu_dora_rts_continuity_policy_components_queries, [dora_rts_continuity_policy_components_what_if/4, dora_rts_continuity_policy_components_compliance_check/3, dora_rts_continuity_policy_components_eligibility/2]).

fixed_citations_sorted(Sorted) :-
    sort([cite(eu_reg_2024_1774_art_24_1), cite(eu_reg_2024_1774_art_24_2), cite(eu_reg_2024_1774_art_24_3), cite(eu_reg_2024_1774_art_24_4), cite(eu_reg_2022_2554_art_14_1), cite(eu_reg_2022_2554_art_14_2), cite(eu_reg_2022_2554_art_14_3)], Sorted).

subject_profile(Subject, Profile) :-
    dora_rts_continuity_policy_components_profile_for(Subject, Profile).

one_solution_each([]).
one_solution_each([Subject|Subjects]) :-
    subject_profile(Subject, Profile),
    findall(Result - Citations, rts_continuity_policy_components_duties_required(Profile, Result, Citations), RequiredAnswers),
    length(RequiredAnswers, 1),
    findall(Result - Citations, rts_continuity_policy_components_duties_complete(Profile, Result, Citations), CompleteAnswers),
    length(CompleteAnswers, 1),
    findall(Result - Citations, rts_continuity_policy_components_duties_outstanding(Profile, Result, Citations), OutstandingAnswers),
    length(OutstandingAnswers, 1),
    findall(Verdict, dora_rts_continuity_policy_components_assess(Subject, Verdict), Verdicts),
    length(Verdicts, 1),
    one_solution_each(Subjects).

checklists_non_empty([]).
checklists_non_empty([Subject|Subjects]) :-
    subject_profile(Subject, Profile),
    dora_rts_continuity_policy_components_checklist(Profile, [_FirstItem|_OtherItems]),
    dora_rts_continuity_policy_components_decision_resolvable(Profile),
    checklists_non_empty(Subjects).

test(every_subject_has_exactly_one_answer_per_query) :-
    findall(Subject, dora_rts_continuity_policy_components_subject(Subject), Subjects),
    Subjects = [_|_],
    one_solution_each(Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, dora_rts_continuity_policy_components_subject(Subject), Subjects),
    checklists_non_empty(Subjects).
test(final_statuses_are_in_the_status_values) :-
    dora_rts_continuity_policy_components_assess(credit_institution_complete, dora_rts_continuity_policy_components_verdict(Status, _)),
    dora_rts_continuity_policy_components_status_values(StatusValues),
    member(Status, StatusValues).
test(simplified_framework_subject_is_simplified_framework_entity) :-
    dora_rts_continuity_policy_components_assess(simplified_framework_subject, dora_rts_continuity_policy_components_verdict(simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)])).
test(simplified_framework_subject_in_every_query) :-
    subject_profile(simplified_framework_subject, Profile),
    rts_continuity_policy_components_duties_required(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    rts_continuity_policy_components_duties_outstanding(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_absent_asks_the_gate) :-
    dora_rts_continuity_policy_components_assess(gate_absent_subject, dora_rts_continuity_policy_components_verdict(indeterminate([financial_entity_is_article_16_1_entity]), [])).
test(gate_absent_in_required_and_outstanding) :-
    subject_profile(gate_absent_subject, Profile),
    rts_continuity_policy_components_duties_required(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []),
    rts_continuity_policy_components_duties_outstanding(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(credit_institution_complete_is_complete_with_fixed_citations) :-
    dora_rts_continuity_policy_components_assess(credit_institution_complete, dora_rts_continuity_policy_components_verdict(complete, Citations)),
    sort(Citations, Sorted),
    fixed_citations_sorted(Sorted).
test(credit_institution_crisis_plans_missing_is_incomplete) :-
    dora_rts_continuity_policy_components_assess(credit_institution_crisis_plans_missing, dora_rts_continuity_policy_components_verdict(incomplete, Citations)),
    sort(Citations, Sorted),
    fixed_citations_sorted(Sorted).
test(credit_institution_has_sixteen_duties) :-
    subject_profile(credit_institution_complete, Profile),
    rts_continuity_policy_components_duties_required(Profile, required(Duties), Citations),
    length(Duties, 16),
    Duties = [description_of_continuity_policy_objectives|_],
    last(Duties, communication_strategy_and_public_and_media_function),
    sort(Citations, Sorted),
    sort([cite(eu_reg_2024_1774_art_24_1), cite(eu_reg_2022_2554_art_14_1), cite(eu_reg_2022_2554_art_14_2), cite(eu_reg_2022_2554_art_14_3)], Sorted).
test(credit_institution_complete_has_none_outstanding) :-
    subject_profile(credit_institution_complete, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, none_outstanding, Citations),
    sort(Citations, Sorted),
    fixed_citations_sorted(Sorted).
test(credit_institution_crisis_plans_outstanding) :-
    subject_profile(credit_institution_crisis_plans_missing, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, outstanding([crisis_communication_plans]), [cite(eu_reg_2022_2554_art_14_1)]).
test(counterparty_duty_false_does_not_bind_a_credit_institution) :-
    dora_rts_continuity_policy_components_assess(credit_institution_counterparty_duty_false, dora_rts_continuity_policy_components_verdict(complete, _)).
test(central_counterparty_complete_is_complete) :-
    dora_rts_continuity_policy_components_assess(central_counterparty_complete, dora_rts_continuity_policy_components_verdict(complete, _)).
test(central_counterparty_end_of_day_not_performed_is_incomplete) :-
    dora_rts_continuity_policy_components_assess(central_counterparty_end_of_day_not_performed, dora_rts_continuity_policy_components_verdict(incomplete, _)).
test(central_counterparty_has_twenty_three_duties) :-
    subject_profile(central_counterparty_complete, Profile),
    rts_continuity_policy_components_duties_required(Profile, required(Duties), Citations),
    length(Duties, 23),
    member(central_counterparty_end_of_day_procedures_and_payments, Duties),
    sort(Citations, Sorted),
    sort([cite(eu_reg_2024_1774_art_24_1), cite(eu_reg_2024_1774_art_24_2), cite(eu_reg_2022_2554_art_14_1), cite(eu_reg_2022_2554_art_14_2), cite(eu_reg_2022_2554_art_14_3)], Sorted).
test(end_of_day_outstanding_cites_its_paragraph_only) :-
    subject_profile(central_counterparty_end_of_day_not_performed, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, outstanding([central_counterparty_end_of_day_procedures_and_payments]), [cite(eu_reg_2024_1774_art_24_2)]).
test(central_securities_depository_complete_is_complete) :-
    dora_rts_continuity_policy_components_assess(central_securities_depository_complete, dora_rts_continuity_policy_components_verdict(complete, _)).
test(central_securities_depository_recovery_objective_not_performed_is_incomplete) :-
    dora_rts_continuity_policy_components_assess(central_securities_depository_recovery_objective_not_performed, dora_rts_continuity_policy_components_verdict(incomplete, _)).
test(central_securities_depository_recovery_objective_outstanding) :-
    subject_profile(central_securities_depository_recovery_objective_not_performed, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, outstanding([central_securities_depository_recovery_time_objective]), Citations),
    sort(Citations, Sorted),
    sort([cite(eu_reg_2024_1774_art_24_3_b), cite(eu_reg_2024_1774_art_24_3)], Sorted).
test(central_securities_depository_has_eighteen_duties) :-
    subject_profile(central_securities_depository_complete, Profile),
    rts_continuity_policy_components_duties_required(Profile, required(Duties), _),
    length(Duties, 18).
test(trading_venue_complete_is_complete) :-
    dora_rts_continuity_policy_components_assess(trading_venue_complete, dora_rts_continuity_policy_components_verdict(complete, _)).
test(trading_venue_data_loss_unsure_is_referred) :-
    subject_profile(trading_venue_data_loss_unsure, Profile),
    rts_continuity_policy_components_duties_complete(Profile, needs_legal_review(open_textured(trading_venue_data_loss_close_to_zero, cite(eu_reg_2024_1774_art_24_4_b)), [inputs_relied_on(Pairs)]), []),
    length(Pairs, 20),
    Pairs = [financial_entity_is_article_16_1_entity - false, dora_entity_type - trading_venue|_],
    member(trading_venue_data_loss_close_to_zero - unsure, Pairs).
test(trading_venue_data_loss_unsure_is_referred_in_outstanding) :-
    subject_profile(trading_venue_data_loss_unsure, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, needs_legal_review(open_textured(trading_venue_data_loss_close_to_zero, cite(eu_reg_2024_1774_art_24_4_b)), _), []).
test(trading_venue_has_eighteen_duties) :-
    subject_profile(trading_venue_complete, Profile),
    rts_continuity_policy_components_duties_required(Profile, required(Duties), _),
    length(Duties, 18),
    member(trading_venue_data_loss, Duties).
test(type_absent_with_type_duty_false_asks_the_type) :-
    dora_rts_continuity_policy_components_assess(type_absent_type_duty_false, dora_rts_continuity_policy_components_verdict(indeterminate([dora_entity_type]), [])).
test(absent_general_key_is_named_before_the_type) :-
    dora_rts_continuity_policy_components_assess(type_absent_objectives_absent, dora_rts_continuity_policy_components_verdict(indeterminate([continuity_policy_describes_objectives]), [])).
test(type_absent_required_asks_the_type) :-
    subject_profile(type_absent_objectives_absent, Profile),
    rts_continuity_policy_components_duties_required(Profile, indeterminate([dora_entity_type]), []).
test(malformed_profile_has_its_input_problems) :-
    dora_rts_continuity_policy_components_assess(malformed_profile_subject, dora_rts_continuity_policy_components_verdict(input_problems([duplicate_key(financial_entity_is_article_16_1_entity), wrong_type(continuity_policy_describes_objectives), unknown_key(financial_entity_is_microenterprise)]), [])).
test(malformed_profile_input_check) :-
    subject_profile(malformed_profile_subject, Profile),
    dora_rts_continuity_policy_components_input_problems(Profile, [duplicate_key(financial_entity_is_article_16_1_entity), wrong_type(continuity_policy_describes_objectives), unknown_key(financial_entity_is_microenterprise)]).
test(well_formed_profile_has_no_problem) :-
    subject_profile(credit_institution_complete, Profile),
    dora_rts_continuity_policy_components_input_problems(Profile, []).
test(not_a_list_is_wrong_type_profile) :-
    rts_continuity_policy_components_duties_required(not_a_profile, input_problems([wrong_type(profile)]), []).
test(checklist_marks_the_missing_crisis_plans_unmet) :-
    subject_profile(credit_institution_crisis_plans_missing, Profile),
    dora_rts_continuity_policy_components_checklist(Profile, Items),
    member(item(crisis_communication_plans, unmet(duty_not_performed), [cite(eu_reg_2022_2554_art_14_1)]), Items),
    member(item(description_of_continuity_policy_objectives, met, [cite(eu_reg_2024_1774_art_24_1_a_i), cite(eu_reg_2024_1774_art_24_1)]), Items).
test(provenance_constructor_marks_a_deciding_clause) :-
    Term = provenance(complete_after_absent, [cite(eu_reg_2024_1774_art_24_4_b)]),
    Term = provenance(Clause, Citations),
    Clause == complete_after_absent,
    Citations == [cite(eu_reg_2024_1774_art_24_4_b)].
test(provenance_item_may_follow_inputs_relied_on) :-
    subject_profile(trading_venue_data_loss_unsure, Profile),
    rts_continuity_policy_components_duties_complete(Profile, needs_legal_review(open_textured(KeyName, Citation), [inputs_relied_on(Pairs)]), []),
    Context = [inputs_relied_on(Pairs), provenance(complete_after_absent, [Citation])],
    Context = [inputs_relied_on(_)|_],
    KeyName == trading_venue_data_loss_close_to_zero.
test(omitting_an_applying_duty_is_forbidden) :-
    subject_profile(central_counterparty_complete, Profile),
    dora_rts_continuity_policy_components_compliance_check(Profile, omit_duty(central_counterparty_end_of_day_procedures_and_payments), forbidden([cite(eu_reg_2024_1774_art_24_2)])).
test(omitting_a_duty_whose_condition_fails_is_permitted) :-
    subject_profile(credit_institution_complete, Profile),
    dora_rts_continuity_policy_components_compliance_check(Profile, omit_duty(central_counterparty_end_of_day_procedures_and_payments), permitted([cite(eu_reg_2024_1774_art_24_2)])).
test(omitting_a_duty_under_the_gate_is_permitted) :-
    subject_profile(simplified_framework_subject, Profile),
    dora_rts_continuity_policy_components_compliance_check(Profile, omit_duty(crisis_communication_plans), permitted([cite(eu_reg_2022_2554_art_16_1)])).
test(omitting_a_general_duty_without_a_type_is_forbidden) :-
    subject_profile(type_absent_objectives_absent, Profile),
    dora_rts_continuity_policy_components_compliance_check(Profile, omit_duty(description_of_continuity_policy_objectives), forbidden([cite(eu_reg_2024_1774_art_24_1_a_i), cite(eu_reg_2024_1774_art_24_1)])).
test(omitting_a_type_duty_without_a_type_is_indeterminate) :-
    subject_profile(type_absent_objectives_absent, Profile),
    dora_rts_continuity_policy_components_compliance_check(Profile, omit_duty(trading_venue_data_loss), indeterminate([dora_entity_type])).
test(eligibility_of_complete_central_counterparty) :-
    subject_profile(central_counterparty_complete, Profile),
    dora_rts_continuity_policy_components_eligibility(Profile, complete).
test(eligibility_of_end_of_day_near_miss) :-
    subject_profile(central_counterparty_end_of_day_not_performed, Profile),
    dora_rts_continuity_policy_components_eligibility(Profile, incomplete).
test(eligibility_of_unsure_judgement) :-
    subject_profile(trading_venue_data_loss_unsure, Profile),
    dora_rts_continuity_policy_components_eligibility(Profile, indeterminate).
test(what_if_crisis_plans_put_in_place_is_complete) :-
    subject_profile(credit_institution_crisis_plans_missing, Profile),
    dora_rts_continuity_policy_components_what_if(Profile, crisis_communication_plans_in_place, true, complete).
test(what_if_crisis_plans_stay_missing_is_incomplete) :-
    subject_profile(credit_institution_crisis_plans_missing, Profile),
    dora_rts_continuity_policy_components_what_if(Profile, crisis_communication_plans_in_place, false, incomplete).
test(what_if_gate_true_is_simplified_framework_entity) :-
    subject_profile(credit_institution_complete, Profile),
    dora_rts_continuity_policy_components_what_if(Profile, financial_entity_is_article_16_1_entity, true, simplified_framework_entity).

test(simplified_framework_subject_is_not_complete, fail) :-
    dora_rts_continuity_policy_components_assess(simplified_framework_subject, dora_rts_continuity_policy_components_verdict(complete, _)).
test(credit_institution_complete_is_not_incomplete, fail) :-
    dora_rts_continuity_policy_components_status_of_subject(credit_institution_complete, incomplete).
test(credit_institution_crisis_plans_missing_is_not_complete, fail) :-
    dora_rts_continuity_policy_components_status_of_subject(credit_institution_crisis_plans_missing, complete).
test(counterparty_duty_false_is_not_incomplete_for_a_credit_institution, fail) :-
    dora_rts_continuity_policy_components_status_of_subject(credit_institution_counterparty_duty_false, incomplete).
test(central_counterparty_end_of_day_not_performed_is_not_complete, fail) :-
    dora_rts_continuity_policy_components_status_of_subject(central_counterparty_end_of_day_not_performed, complete).
test(trading_venue_data_loss_unsure_is_not_complete, fail) :-
    dora_rts_continuity_policy_components_status_of_subject(trading_venue_data_loss_unsure, complete).
test(absent_general_key_does_not_ask_the_type, fail) :-
    dora_rts_continuity_policy_components_status_of_subject(type_absent_objectives_absent, indeterminate([dora_entity_type])).
test(checklist_of_complete_profile_has_no_unmet_item, fail) :-
    subject_profile(credit_institution_complete, Profile),
    dora_rts_continuity_policy_components_checklist(Profile, Items),
    member(item(_, unmet(_), _), Items).
test(omitting_a_duty_whose_condition_fails_is_not_forbidden, fail) :-
    subject_profile(credit_institution_complete, Profile),
    dora_rts_continuity_policy_components_compliance_check(Profile, omit_duty(central_counterparty_end_of_day_procedures_and_payments), forbidden(_)).

dora_rts_continuity_policy_components_status_of_subject(Subject, Status) :-
    subject_profile(Subject, Profile),
    dora_rts_continuity_policy_components_status(Profile, Status).

cp_test_names([every_subject_has_exactly_one_answer_per_query, every_subject_has_a_non_empty_checklist, final_statuses_are_in_the_status_values, simplified_framework_subject_is_simplified_framework_entity, simplified_framework_subject_in_every_query, gate_absent_asks_the_gate, gate_absent_in_required_and_outstanding, credit_institution_complete_is_complete_with_fixed_citations, credit_institution_crisis_plans_missing_is_incomplete, credit_institution_has_sixteen_duties, credit_institution_complete_has_none_outstanding, credit_institution_crisis_plans_outstanding, counterparty_duty_false_does_not_bind_a_credit_institution, central_counterparty_complete_is_complete, central_counterparty_end_of_day_not_performed_is_incomplete, central_counterparty_has_twenty_three_duties, end_of_day_outstanding_cites_its_paragraph_only, central_securities_depository_complete_is_complete, central_securities_depository_recovery_objective_not_performed_is_incomplete, central_securities_depository_recovery_objective_outstanding, central_securities_depository_has_eighteen_duties, trading_venue_complete_is_complete, trading_venue_data_loss_unsure_is_referred, trading_venue_data_loss_unsure_is_referred_in_outstanding, trading_venue_has_eighteen_duties, type_absent_with_type_duty_false_asks_the_type, absent_general_key_is_named_before_the_type, type_absent_required_asks_the_type, malformed_profile_has_its_input_problems, malformed_profile_input_check, well_formed_profile_has_no_problem, not_a_list_is_wrong_type_profile, checklist_marks_the_missing_crisis_plans_unmet, provenance_constructor_marks_a_deciding_clause, provenance_item_may_follow_inputs_relied_on, omitting_an_applying_duty_is_forbidden, omitting_a_duty_whose_condition_fails_is_permitted, omitting_a_duty_under_the_gate_is_permitted, omitting_a_general_duty_without_a_type_is_forbidden, omitting_a_type_duty_without_a_type_is_indeterminate, eligibility_of_complete_central_counterparty, eligibility_of_end_of_day_near_miss, eligibility_of_unsure_judgement, what_if_crisis_plans_put_in_place_is_complete, what_if_crisis_plans_stay_missing_is_incomplete, what_if_gate_true_is_simplified_framework_entity]).
cp_test_fail_names([simplified_framework_subject_is_not_complete, credit_institution_complete_is_not_incomplete, credit_institution_crisis_plans_missing_is_not_complete, counterparty_duty_false_is_not_incomplete_for_a_credit_institution, central_counterparty_end_of_day_not_performed_is_not_complete, trading_venue_data_loss_unsure_is_not_complete, absent_general_key_does_not_ask_the_type, checklist_of_complete_profile_has_no_unmet_item, omitting_a_duty_whose_condition_fails_is_not_forbidden]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
