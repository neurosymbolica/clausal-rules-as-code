% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_policy_components_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_continuity_policy_components_dora_rts_continuity_policy_components, [rts_continuity_policy_components_duties_required/3, rts_continuity_policy_components_duties_complete/3, rts_continuity_policy_components_duties_outstanding/3, decide_dora_rts_continuity_policy_components/2, dora_rts_continuity_policy_components_status/2, dora_rts_continuity_policy_components_checklist/2, dora_rts_continuity_policy_components_decision_resolvable/1, dora_rts_continuity_policy_components_status_values/1]).
:- use_module(m__eu_dora_rts_continuity_policy_components_kernel, [dora_rts_continuity_policy_components_input_problems/2]).
:- use_module(m__eu_dora_rts_continuity_policy_components_fixtures, [dora_rts_continuity_policy_components_subject/1, dora_rts_continuity_policy_components_profile_for/2, dora_rts_continuity_policy_components_assess/2]).

profile(Subject, Profile) :-
    dora_rts_continuity_policy_components_profile_for(Subject, Profile).

fixed_sorted([cite(eu_reg_2022_2554_art_14_1), cite(eu_reg_2022_2554_art_14_2), cite(eu_reg_2022_2554_art_14_3), cite(eu_reg_2024_1774_art_24_1), cite(eu_reg_2024_1774_art_24_2), cite(eu_reg_2024_1774_art_24_3), cite(eu_reg_2024_1774_art_24_4)]).

has_fixed_citations(Citations) :-
    sort(Citations, Sorted),
    fixed_sorted(Expected),
    Sorted == Expected.

always_rts_duties([description_of_continuity_policy_objectives, description_of_continuity_scope, description_of_continuity_timeframe, description_of_activation_and_deactivation_criteria, provisions_on_governance_and_organisation, provisions_on_alignment_on_failure_scenarios, provisions_on_alignment_on_recovery_objectives, provisions_on_severe_disruption_plans_and_prioritisation, provisions_on_response_and_recovery_plans, provisions_on_review_of_effectiveness, alignment_to_communication_policy, alignment_to_communication_and_crisis_communication_actions]).

always_dora_duties([crisis_communication_plans, communication_policies, differentiation_of_staff_in_communication_policies, communication_strategy_and_public_and_media_function]).

expected_duties(TypeDuties, Duties) :-
    always_rts_duties(RtsDuties),
    always_dora_duties(DoraDuties),
    append([RtsDuties, TypeDuties, DoraDuties], Duties).

one_answer_each(Subject) :-
    profile(Subject, Profile),
    findall(Result - Citations, rts_continuity_policy_components_duties_required(Profile, Result, Citations), RequiredAnswers),
    length(RequiredAnswers, 1),
    findall(Result - Citations, rts_continuity_policy_components_duties_complete(Profile, Result, Citations), CompleteAnswers),
    length(CompleteAnswers, 1),
    findall(Result - Citations, rts_continuity_policy_components_duties_outstanding(Profile, Result, Citations), OutstandingAnswers),
    length(OutstandingAnswers, 1),
    findall(Problems, dora_rts_continuity_policy_components_input_problems(Profile, Problems), ProblemAnswers),
    length(ProblemAnswers, 1),
    findall(Verdict, dora_rts_continuity_policy_components_assess(Subject, Verdict), Verdicts),
    length(Verdicts, 1).

checklist_non_empty(Subject) :-
    profile(Subject, Profile),
    dora_rts_continuity_policy_components_checklist(Profile, [_|_]).

test(every_subject_gets_exactly_one_answer_from_every_query) :-
    findall(Subject, dora_rts_continuity_policy_components_subject(Subject), Subjects),
    length(Subjects, 18),
    maplist(one_answer_each, Subjects).
test(every_judgeable_subject_has_a_non_empty_cited_checklist) :-
    maplist(checklist_non_empty, [credit_institution_all_duties_performed, credit_institution_crisis_plans_not_in_place, credit_institution_objectives_unsure, article_16_1_entity, article_16_1_question_unanswered, central_counterparty_all_duties_performed, central_counterparty_end_of_day_not_completed, central_securities_depository_all_duties_performed, central_securities_depository_recovery_time_objective_unsure, trading_venue_all_duties_performed, trading_venue_data_loss_not_close_to_zero, always_duty_absent_type_absent, type_absent_always_duties_performed, type_absent_with_trading_venue_key_false, third_party_service_provider_all_duties_performed]).
test(credit_institution_all_duties_performed_is_complete) :-
    profile(credit_institution_all_duties_performed, Profile),
    rts_continuity_policy_components_duties_complete(Profile, complete, Citations),
    has_fixed_citations(Citations).
test(credit_institution_all_duties_performed_has_none_outstanding) :-
    profile(credit_institution_all_duties_performed, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, none_outstanding, Citations),
    has_fixed_citations(Citations).
test(credit_institution_requires_the_sixteen_always_duties) :-
    profile(credit_institution_all_duties_performed, Profile),
    expected_duties([], Expected),
    rts_continuity_policy_components_duties_required(Profile, required(Duties), Citations),
    Duties == Expected,
    sort(Citations, Sorted),
    Sorted == [cite(eu_reg_2022_2554_art_14_1), cite(eu_reg_2022_2554_art_14_2), cite(eu_reg_2022_2554_art_14_3), cite(eu_reg_2024_1774_art_24_1)].
test(credit_institution_assess_projects_the_complete_query) :-
    dora_rts_continuity_policy_components_assess(credit_institution_all_duties_performed, dora_rts_continuity_policy_components_verdict(complete, Citations)),
    has_fixed_citations(Citations).
test(credit_institution_crisis_plans_not_in_place_is_incomplete) :-
    profile(credit_institution_crisis_plans_not_in_place, Profile),
    rts_continuity_policy_components_duties_complete(Profile, incomplete, Citations),
    has_fixed_citations(Citations).
test(credit_institution_crisis_plans_are_outstanding) :-
    profile(credit_institution_crisis_plans_not_in_place, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, outstanding([crisis_communication_plans]), [cite(eu_reg_2022_2554_art_14_1)]).
test(credit_institution_objectives_unsure_is_referred) :-
    profile(credit_institution_objectives_unsure, Profile),
    rts_continuity_policy_components_duties_complete(Profile, needs_legal_review(open_textured(continuity_policy_describes_objectives, cite(eu_reg_2024_1774_art_24_1_a_i)), [inputs_relied_on(Pairs)]), []),
    Pairs = [financial_entity_is_article_16_1_entity - false, dora_entity_type - credit_institution, continuity_policy_describes_objectives - unsure|_],
    length(Pairs, 18).
test(credit_institution_objectives_unsure_is_referred_in_outstanding) :-
    profile(credit_institution_objectives_unsure, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, needs_legal_review(open_textured(continuity_policy_describes_objectives, cite(eu_reg_2024_1774_art_24_1_a_i)), [inputs_relied_on(_)]), []).
test(referral_context_is_inputs_relied_on_with_optional_provenance) :-
    profile(credit_institution_objectives_unsure, Profile),
    rts_continuity_policy_components_duties_complete(Profile, needs_legal_review(_, [inputs_relied_on(Pairs)|Rest]), []),
    Rest == [],
    Extended = [inputs_relied_on(Pairs), provenance(complete_choice, [cite(eu_reg_2024_1774_art_24_1_a_i)])],
    Extended = [inputs_relied_on(_), provenance(_, [cite(_)])].
test(article_16_1_entity_is_simplified_framework_entity_in_every_query) :-
    profile(article_16_1_entity, Profile),
    rts_continuity_policy_components_duties_required(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    rts_continuity_policy_components_duties_complete(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    rts_continuity_policy_components_duties_outstanding(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(article_16_1_question_unanswered_asks_for_the_gate) :-
    profile(article_16_1_question_unanswered, Profile),
    rts_continuity_policy_components_duties_required(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []),
    rts_continuity_policy_components_duties_complete(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []),
    rts_continuity_policy_components_duties_outstanding(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(central_counterparty_all_duties_performed_is_complete) :-
    profile(central_counterparty_all_duties_performed, Profile),
    rts_continuity_policy_components_duties_complete(Profile, complete, Citations),
    has_fixed_citations(Citations).
test(central_counterparty_requires_twenty_three_duties_in_duty_order) :-
    profile(central_counterparty_all_duties_performed, Profile),
    expected_duties([central_counterparty_maximum_recovery_time, central_counterparty_external_links_and_interdependencies, central_counterparty_disaster_scenario_arrangements, central_counterparty_secondary_processing_site, central_counterparty_access_to_secondary_business_site, central_counterparty_additional_processing_sites, central_counterparty_end_of_day_procedures_and_payments], Expected),
    rts_continuity_policy_components_duties_required(Profile, required(Duties), Citations),
    Duties == Expected,
    member(cite(eu_reg_2024_1774_art_24_2), Citations).
test(central_counterparty_end_of_day_not_completed_is_incomplete) :-
    profile(central_counterparty_end_of_day_not_completed, Profile),
    rts_continuity_policy_components_duties_complete(Profile, incomplete, _).
test(central_counterparty_end_of_day_is_outstanding_cited_by_the_paragraph) :-
    profile(central_counterparty_end_of_day_not_completed, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, outstanding([central_counterparty_end_of_day_procedures_and_payments]), [cite(eu_reg_2024_1774_art_24_2)]).
test(central_securities_depository_all_duties_performed_is_complete) :-
    profile(central_securities_depository_all_duties_performed, Profile),
    rts_continuity_policy_components_duties_complete(Profile, complete, _),
    rts_continuity_policy_components_duties_outstanding(Profile, none_outstanding, _).
test(central_securities_depository_recovery_time_objective_unsure_is_referred) :-
    profile(central_securities_depository_recovery_time_objective_unsure, Profile),
    rts_continuity_policy_components_duties_complete(Profile, needs_legal_review(open_textured(central_securities_depository_recovery_time_objective_not_longer_than_two_hours, cite(eu_reg_2024_1774_art_24_3_b)), [inputs_relied_on(Pairs)]), []),
    Pairs = [financial_entity_is_article_16_1_entity - false, dora_entity_type - central_securities_depository|_],
    length(Pairs, 20).
test(trading_venue_all_duties_performed_is_complete) :-
    profile(trading_venue_all_duties_performed, Profile),
    rts_continuity_policy_components_duties_complete(Profile, complete, _).
test(trading_venue_data_loss_not_close_to_zero_is_incomplete) :-
    profile(trading_venue_data_loss_not_close_to_zero, Profile),
    rts_continuity_policy_components_duties_complete(Profile, incomplete, _).
test(trading_venue_data_loss_is_outstanding_with_its_citations) :-
    profile(trading_venue_data_loss_not_close_to_zero, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, outstanding([trading_venue_data_loss]), Citations),
    sort(Citations, Sorted),
    Sorted == [cite(eu_reg_2024_1774_art_24_4), cite(eu_reg_2024_1774_art_24_4_b)].
test(always_duty_absent_type_absent_asks_for_the_always_key) :-
    profile(always_duty_absent_type_absent, Profile),
    rts_continuity_policy_components_duties_complete(Profile, indeterminate([continuity_policy_describes_objectives]), []).
test(type_absent_always_duties_performed_asks_for_the_type) :-
    profile(type_absent_always_duties_performed, Profile),
    rts_continuity_policy_components_duties_complete(Profile, indeterminate([dora_entity_type]), []),
    rts_continuity_policy_components_duties_required(Profile, indeterminate([dora_entity_type]), []).
test(type_absent_with_trading_venue_key_false_asks_for_the_type) :-
    profile(type_absent_with_trading_venue_key_false, Profile),
    rts_continuity_policy_components_duties_complete(Profile, indeterminate([dora_entity_type]), []).
test(third_party_service_provider_is_answered_like_any_type) :-
    profile(third_party_service_provider_all_duties_performed, Profile),
    rts_continuity_policy_components_duties_complete(Profile, complete, _),
    rts_continuity_policy_components_duties_required(Profile, required(Duties), _),
    length(Duties, 16).
test(duplicate_and_unknown_keys_are_input_problems) :-
    profile(duplicate_and_unknown_keys, Profile),
    dora_rts_continuity_policy_components_input_problems(Profile, [duplicate_key(financial_entity_is_article_16_1_entity), unknown_key(financial_entity_is_microenterprise)]),
    rts_continuity_policy_components_duties_complete(Profile, input_problems([duplicate_key(financial_entity_is_article_16_1_entity), unknown_key(financial_entity_is_microenterprise)]), []).
test(unsure_gate_is_wrong_type) :-
    profile(unsure_gate, Profile),
    rts_continuity_policy_components_duties_required(Profile, input_problems([wrong_type(financial_entity_is_article_16_1_entity)]), []).
test(not_an_attribute_list_is_wrong_type_profile) :-
    profile(not_an_attribute_list, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, input_problems([wrong_type(profile)]), []).
test(a_well_formed_fixture_has_no_input_problem) :-
    profile(central_counterparty_all_duties_performed, Profile),
    dora_rts_continuity_policy_components_input_problems(Profile, []).
test(final_statuses_are_in_the_status_values) :-
    dora_rts_continuity_policy_components_status_values(StatusValues),
    profile(trading_venue_all_duties_performed, Profile),
    dora_rts_continuity_policy_components_status(Profile, Status),
    member(Status, StatusValues),
    dora_rts_continuity_policy_components_decision_resolvable(Profile).
test(checklist_items_carry_cite_provenance) :-
    profile(central_counterparty_end_of_day_not_completed, Profile),
    dora_rts_continuity_policy_components_checklist(Profile, Items),
    member(item(central_counterparty_end_of_day_procedures_and_payments, unmet(central_counterparty_end_of_day_procedures_and_payments_completed), [cite(eu_reg_2024_1774_art_24_2)]), Items),
    member(item(description_of_continuity_policy_objectives, met, [cite(eu_reg_2024_1774_art_24_1_a_i), cite(eu_reg_2024_1774_art_24_1)]), Items).
test(decide_gives_the_verdict_term) :-
    profile(article_16_1_entity, Profile),
    decide_dora_rts_continuity_policy_components(Profile, dora_rts_continuity_policy_components_verdict(simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)])).

test(credit_institution_all_duties_performed_is_not_incomplete, fail) :-
    profile(credit_institution_all_duties_performed, Profile),
    rts_continuity_policy_components_duties_complete(Profile, incomplete, _).
test(credit_institution_crisis_plans_not_in_place_is_not_complete, fail) :-
    profile(credit_institution_crisis_plans_not_in_place, Profile),
    rts_continuity_policy_components_duties_complete(Profile, complete, _).
test(credit_institution_objectives_unsure_is_not_complete, fail) :-
    profile(credit_institution_objectives_unsure, Profile),
    rts_continuity_policy_components_duties_complete(Profile, complete, _).
test(referral_context_carries_no_provenance_item, fail) :-
    profile(credit_institution_objectives_unsure, Profile),
    rts_continuity_policy_components_duties_complete(Profile, needs_legal_review(_, Context), []),
    member(provenance(_, _), Context).
test(article_16_1_entity_is_not_incomplete, fail) :-
    profile(article_16_1_entity, Profile),
    rts_continuity_policy_components_duties_complete(Profile, incomplete, _).
test(article_16_1_question_unanswered_is_not_simplified_framework_entity, fail) :-
    profile(article_16_1_question_unanswered, Profile),
    rts_continuity_policy_components_duties_complete(Profile, simplified_framework_entity, _).
test(central_counterparty_end_of_day_not_completed_is_not_complete, fail) :-
    profile(central_counterparty_end_of_day_not_completed, Profile),
    rts_continuity_policy_components_duties_complete(Profile, complete, _).
test(central_securities_depository_recovery_time_objective_unsure_is_not_complete, fail) :-
    profile(central_securities_depository_recovery_time_objective_unsure, Profile),
    rts_continuity_policy_components_duties_complete(Profile, complete, _).
test(trading_venue_data_loss_not_close_to_zero_is_not_complete, fail) :-
    profile(trading_venue_data_loss_not_close_to_zero, Profile),
    rts_continuity_policy_components_duties_complete(Profile, complete, _).
test(always_duty_absent_type_absent_does_not_ask_for_the_type, fail) :-
    profile(always_duty_absent_type_absent, Profile),
    rts_continuity_policy_components_duties_complete(Profile, indeterminate([dora_entity_type]), _).
test(type_absent_with_trading_venue_key_false_is_not_incomplete, fail) :-
    profile(type_absent_with_trading_venue_key_false, Profile),
    rts_continuity_policy_components_duties_complete(Profile, incomplete, _).
test(unsure_gate_is_not_a_duplicate, fail) :-
    profile(unsure_gate, Profile),
    dora_rts_continuity_policy_components_input_problems(Profile, [duplicate_key(_)|_]).

cp_test_names([every_subject_gets_exactly_one_answer_from_every_query, every_judgeable_subject_has_a_non_empty_cited_checklist, credit_institution_all_duties_performed_is_complete, credit_institution_all_duties_performed_has_none_outstanding, credit_institution_requires_the_sixteen_always_duties, credit_institution_assess_projects_the_complete_query, credit_institution_crisis_plans_not_in_place_is_incomplete, credit_institution_crisis_plans_are_outstanding, credit_institution_objectives_unsure_is_referred, credit_institution_objectives_unsure_is_referred_in_outstanding, referral_context_is_inputs_relied_on_with_optional_provenance, article_16_1_entity_is_simplified_framework_entity_in_every_query, article_16_1_question_unanswered_asks_for_the_gate, central_counterparty_all_duties_performed_is_complete, central_counterparty_requires_twenty_three_duties_in_duty_order, central_counterparty_end_of_day_not_completed_is_incomplete, central_counterparty_end_of_day_is_outstanding_cited_by_the_paragraph, central_securities_depository_all_duties_performed_is_complete, central_securities_depository_recovery_time_objective_unsure_is_referred, trading_venue_all_duties_performed_is_complete, trading_venue_data_loss_not_close_to_zero_is_incomplete, trading_venue_data_loss_is_outstanding_with_its_citations, always_duty_absent_type_absent_asks_for_the_always_key, type_absent_always_duties_performed_asks_for_the_type, type_absent_with_trading_venue_key_false_asks_for_the_type, third_party_service_provider_is_answered_like_any_type, duplicate_and_unknown_keys_are_input_problems, unsure_gate_is_wrong_type, not_an_attribute_list_is_wrong_type_profile, a_well_formed_fixture_has_no_input_problem, final_statuses_are_in_the_status_values, checklist_items_carry_cite_provenance, decide_gives_the_verdict_term]).
cp_test_fail_names([credit_institution_all_duties_performed_is_not_incomplete, credit_institution_crisis_plans_not_in_place_is_not_complete, credit_institution_objectives_unsure_is_not_complete, referral_context_carries_no_provenance_item, article_16_1_entity_is_not_incomplete, article_16_1_question_unanswered_is_not_simplified_framework_entity, central_counterparty_end_of_day_not_completed_is_not_complete, central_securities_depository_recovery_time_objective_unsure_is_not_complete, trading_venue_data_loss_not_close_to_zero_is_not_complete, always_duty_absent_type_absent_does_not_ask_for_the_type, type_absent_with_trading_venue_key_false_is_not_incomplete, unsure_gate_is_not_a_duplicate]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
