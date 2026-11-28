% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_testing_and_recovery_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_continuity_testing_and_recovery_dora_rts_continuity_testing_and_recovery, [rts_continuity_testing_and_recovery_duties_required/3, rts_continuity_testing_and_recovery_duties_complete/3, rts_continuity_testing_and_recovery_duties_outstanding/3, decide_dora_rts_continuity_testing_and_recovery/2, dora_rts_continuity_testing_and_recovery_status/2, dora_rts_continuity_testing_and_recovery_checklist/2, dora_rts_continuity_testing_and_recovery_decision_resolvable/1, dora_rts_continuity_testing_and_recovery_status_values/1]).
:- use_module(m__eu_dora_rts_continuity_testing_and_recovery_kernel, [dora_rts_continuity_testing_and_recovery_input_problems/2]).
:- use_module(m__eu_dora_rts_continuity_testing_and_recovery_queries, [dora_rts_continuity_testing_and_recovery_what_if/4]).
:- use_module(m__eu_dora_rts_continuity_testing_and_recovery_fixtures, [dora_rts_continuity_testing_and_recovery_subject/1, dora_rts_continuity_testing_and_recovery_profile_for/2, dora_rts_continuity_testing_and_recovery_assess/2]).

subject_statuses(Subject, Statuses) :-
    findall(Status, dora_rts_continuity_testing_and_recovery_assess(Subject, dora_rts_continuity_testing_and_recovery_verdict(Status, _)), Statuses).

subject_profile(Subject, Profile) :-
    dora_rts_continuity_testing_and_recovery_profile_for(Subject, Profile).

fixed_citations_sorted(Citations) :-
    sort([cite(eu_reg_2024_1774_art_25_1), cite(eu_reg_2024_1774_art_25_2), cite(eu_reg_2024_1774_art_25_3), cite(eu_reg_2024_1774_art_25_4), cite(eu_reg_2024_1774_art_25_5), cite(eu_reg_2024_1774_art_26_1), cite(eu_reg_2024_1774_art_26_2), cite(eu_reg_2024_1774_art_26_3), cite(eu_reg_2024_1774_art_26_4)], Citations).

each_query_answers_once(Subject) :-
    subject_profile(Subject, Profile),
    findall(Result - Citations, rts_continuity_testing_and_recovery_duties_required(Profile, Result, Citations), RequiredAnswers),
    length(RequiredAnswers, 1),
    findall(Result - Citations, rts_continuity_testing_and_recovery_duties_complete(Profile, Result, Citations), CompleteAnswers),
    length(CompleteAnswers, 1),
    findall(Result - Citations, rts_continuity_testing_and_recovery_duties_outstanding(Profile, Result, Citations), OutstandingAnswers),
    length(OutstandingAnswers, 1),
    findall(Problems, dora_rts_continuity_testing_and_recovery_input_problems(Profile, Problems), ProblemAnswers),
    length(ProblemAnswers, 1).

has_a_checklist(Subject) :-
    subject_profile(Subject, Profile),
    dora_rts_continuity_testing_and_recovery_checklist(Profile, [_|_]),
    dora_rts_continuity_testing_and_recovery_decision_resolvable(Profile).

item_is_cited(item(_, _, [cite(_)|_])).

optional_provenance([]).
optional_provenance([provenance(_, _)]).

test(credit_institution_all_duties_performed_is_complete) :-
    subject_statuses(credit_institution_all_duties_performed, Statuses),
    Statuses == [complete].
test(credit_institution_test_results_not_documented_is_incomplete) :-
    subject_statuses(credit_institution_test_results_not_documented, Statuses),
    Statuses == [incomplete].
test(article_16_1_entity_is_a_simplified_framework_entity) :-
    findall(Status - Citations, dora_rts_continuity_testing_and_recovery_assess(article_16_1_entity, dora_rts_continuity_testing_and_recovery_verdict(Status, Citations)), Answers),
    Answers == [simplified_framework_entity - [cite(eu_reg_2022_2554_art_16_1)]].
test(article_16_1_entity_gives_the_same_answer_in_every_query) :-
    subject_profile(article_16_1_entity, Profile),
    rts_continuity_testing_and_recovery_duties_required(Profile, RequiredResult, RequiredCitations),
    RequiredResult == simplified_framework_entity,
    RequiredCitations == [cite(eu_reg_2022_2554_art_16_1)],
    rts_continuity_testing_and_recovery_duties_outstanding(Profile, OutstandingResult, OutstandingCitations),
    OutstandingResult == simplified_framework_entity,
    OutstandingCitations == [cite(eu_reg_2022_2554_art_16_1)].
test(article_16_1_gate_absent_asks_for_the_gate) :-
    findall(Status - Citations, dora_rts_continuity_testing_and_recovery_assess(article_16_1_gate_absent, dora_rts_continuity_testing_and_recovery_verdict(Status, Citations)), Answers),
    Answers == [indeterminate([financial_entity_is_article_16_1_entity]) - []].
test(central_counterparty_parties_not_involved_is_incomplete) :-
    subject_statuses(central_counterparty_parties_not_involved, Statuses),
    Statuses == [incomplete].
test(credit_institution_central_counterparty_key_false_is_complete) :-
    subject_statuses(credit_institution_central_counterparty_key_false, Statuses),
    Statuses == [complete].
test(central_securities_depository_parties_not_involved_is_incomplete) :-
    subject_statuses(central_securities_depository_parties_not_involved, Statuses),
    Statuses == [incomplete].
test(central_counterparty_depository_key_false_is_complete) :-
    subject_statuses(central_counterparty_depository_key_false, Statuses),
    Statuses == [complete].
test(microenterprise_without_providers_is_complete) :-
    subject_statuses(microenterprise_without_providers, Statuses),
    Statuses == [complete].
test(larger_entity_without_switchover_is_incomplete) :-
    subject_statuses(larger_entity_without_switchover, Statuses),
    Statuses == [incomplete].
test(provider_user_without_continuity_measures_is_incomplete) :-
    subject_statuses(provider_user_without_continuity_measures, Statuses),
    Statuses == [incomplete].
test(non_provider_user_without_continuity_measures_is_complete) :-
    subject_statuses(non_provider_user_without_continuity_measures, Statuses),
    Statuses == [complete].
test(provider_use_absent_with_a_false_governed_duty_asks_for_the_trigger) :-
    subject_statuses(provider_use_absent_continuity_measures_false, Statuses),
    Statuses == [indeterminate([financial_entity_uses_ict_services_of_ict_third_party_service_providers])].
test(an_absent_applying_duty_key_is_named_before_the_entity_type) :-
    subject_statuses(applying_duty_key_absent_entity_type_absent, Statuses),
    Statuses == [indeterminate([continuity_testing_takes_into_account_business_impact_analysis_and_ict_risk_assessment])].
test(with_the_applying_key_given_the_entity_type_is_named) :-
    subject_statuses(entity_type_absent_central_counterparty_key_unsure, Statuses),
    Statuses == [indeterminate([dora_entity_type])].
test(alternative_options_unsure_goes_to_a_lawyer) :-
    findall(Status - Citations, dora_rts_continuity_testing_and_recovery_assess(alternative_options_unsure, dora_rts_continuity_testing_and_recovery_verdict(Status, Citations)), [needs_legal_review(Reason, [inputs_relied_on(Pairs)]) - Citations]),
    Citations == [],
    Reason == open_textured(response_and_recovery_plans_consider_alternative_options_where_primary_recovery_measures_may_not_be_feasible, cite(eu_reg_2024_1774_art_26_3)),
    length(Pairs, 27),
    Pairs = [FirstPair|_],
    FirstPair == financial_entity_is_article_16_1_entity - false.
test(alternative_options_unsure_with_a_failing_duty_is_incomplete) :-
    subject_statuses(alternative_options_unsure_with_failing_duty, Statuses),
    Statuses == [incomplete].
test(a_referral_context_carries_at_most_an_optional_provenance_item) :-
    subject_profile(alternative_options_unsure, Profile),
    rts_continuity_testing_and_recovery_duties_complete(Profile, needs_legal_review(_, [inputs_relied_on(_)|CompleteOptional]), []),
    optional_provenance(CompleteOptional),
    rts_continuity_testing_and_recovery_duties_outstanding(Profile, needs_legal_review(_, [inputs_relied_on(_)|OutstandingOptional]), []),
    optional_provenance(OutstandingOptional).
test(a_provenance_item_is_accepted_after_inputs_relied_on) :-
    optional_provenance([provenance(complete_referral, [cite(eu_reg_2024_1774_art_26_3)])]).
test(gate_and_size_only_asks_for_the_first_duty_key) :-
    subject_statuses(gate_and_size_only, Statuses),
    Statuses == [indeterminate([continuity_testing_takes_into_account_business_impact_analysis_and_ict_risk_assessment])].
test(duplicate_and_wrongly_typed_keys_are_input_problems) :-
    subject_statuses(duplicate_and_wrongly_typed_keys, Statuses),
    Statuses == [input_problems([duplicate_key(financial_entity_is_article_16_1_entity), wrong_type(financial_entity_is_microenterprise), unknown_key(foo)])].
test(gate_and_size_only_has_no_input_problem) :-
    subject_profile(gate_and_size_only, Profile),
    dora_rts_continuity_testing_and_recovery_input_problems(Profile, Problems),
    Problems == [].
test(not_an_attribute_list_is_a_wrong_type_profile) :-
    subject_profile(not_an_attribute_list, Profile),
    dora_rts_continuity_testing_and_recovery_input_problems(Profile, Problems),
    Problems == [wrong_type(profile)],
    rts_continuity_testing_and_recovery_duties_required(Profile, Result, Citations),
    Result == input_problems([wrong_type(profile)]),
    Citations == [].
test(complete_cites_the_fixed_nine_paragraphs) :-
    subject_profile(credit_institution_all_duties_performed, Profile),
    rts_continuity_testing_and_recovery_duties_complete(Profile, complete, Citations),
    sort(Citations, SortedCitations),
    fixed_citations_sorted(Fixed),
    SortedCitations == Fixed.
test(incomplete_cites_the_same_fixed_nine_paragraphs) :-
    subject_profile(central_counterparty_parties_not_involved, Profile),
    rts_continuity_testing_and_recovery_duties_complete(Profile, incomplete, Citations),
    sort(Citations, SortedCitations),
    fixed_citations_sorted(Fixed),
    SortedCitations == Fixed.
test(nothing_outstanding_when_every_duty_is_performed) :-
    subject_profile(credit_institution_all_duties_performed, Profile),
    rts_continuity_testing_and_recovery_duties_outstanding(Profile, Result, Citations),
    Result == none_outstanding,
    sort(Citations, SortedCitations),
    fixed_citations_sorted(Fixed),
    SortedCitations == Fixed.
test(the_central_counterparty_duty_is_outstanding_with_its_points) :-
    subject_profile(central_counterparty_parties_not_involved, Profile),
    rts_continuity_testing_and_recovery_duties_outstanding(Profile, Result, Citations),
    Result == outstanding([involvement_of_central_counterparty_parties_in_testing]),
    sort(Citations, SortedCitations),
    sort([cite(eu_reg_2024_1774_art_25_3), cite(eu_reg_2024_1774_art_25_3_a), cite(eu_reg_2024_1774_art_25_3_b), cite(eu_reg_2024_1774_art_25_3_c)], Expected),
    SortedCitations == Expected.
test(a_credit_institution_using_providers_has_twenty_one_duties) :-
    subject_profile(credit_institution_all_duties_performed, Profile),
    rts_continuity_testing_and_recovery_duties_required(Profile, required(Duties), Citations),
    length(Duties, 21),
    length(Citations, 7),
    Duties = [FirstDuty|_],
    FirstDuty == testing_informed_by_business_impact_analysis_and_ict_risk_assessment.
test(a_microenterprise_without_providers_has_eighteen_duties) :-
    subject_profile(microenterprise_without_providers, Profile),
    rts_continuity_testing_and_recovery_duties_required(Profile, required(Duties), Citations),
    length(Duties, 18),
    sort(Citations, SortedCitations),
    sort([cite(eu_reg_2024_1774_art_25_1), cite(eu_reg_2024_1774_art_25_2), cite(eu_reg_2024_1774_art_25_5), cite(eu_reg_2024_1774_art_26_1), cite(eu_reg_2024_1774_art_26_2), cite(eu_reg_2024_1774_art_26_3)], Expected),
    SortedCitations == Expected.
test(a_larger_entity_has_the_switchover_duty) :-
    subject_profile(larger_entity_without_switchover, Profile),
    rts_continuity_testing_and_recovery_duties_required(Profile, required(Duties), _),
    member(testing_of_switchover_scenarios, Duties).
test(every_subject_answers_each_query_exactly_once) :-
    findall(Subject, dora_rts_continuity_testing_and_recovery_subject(Subject), Subjects),
    length(Subjects, 20),
    maplist(each_query_answers_once, Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, dora_rts_continuity_testing_and_recovery_subject(Subject), Subjects),
    maplist(has_a_checklist, Subjects).
test(the_checklist_cites_every_item) :-
    subject_profile(credit_institution_all_duties_performed, Profile),
    dora_rts_continuity_testing_and_recovery_checklist(Profile, Items),
    length(Items, 24),
    maplist(item_is_cited, Items).
test(the_status_projection_matches_the_verdict) :-
    subject_profile(credit_institution_test_results_not_documented, Profile),
    dora_rts_continuity_testing_and_recovery_status(Profile, Status),
    decide_dora_rts_continuity_testing_and_recovery(Profile, dora_rts_continuity_testing_and_recovery_verdict(VerdictStatus, _)),
    Status == VerdictStatus,
    dora_rts_continuity_testing_and_recovery_status_values(StatusValues),
    member(Status, StatusValues).
test(what_if_the_results_were_documented_the_duties_are_complete) :-
    subject_profile(credit_institution_test_results_not_documented, Profile),
    dora_rts_continuity_testing_and_recovery_what_if(Profile, continuity_test_results_documented, true, Status),
    Status == complete.
test(what_if_the_entity_were_not_an_article_16_1_entity) :-
    subject_profile(article_16_1_entity, Profile),
    dora_rts_continuity_testing_and_recovery_what_if(Profile, financial_entity_is_article_16_1_entity, false, Status),
    Status == complete.
test(what_if_with_an_ill_typed_value_is_an_input_problem) :-
    subject_profile(credit_institution_all_duties_performed, Profile),
    dora_rts_continuity_testing_and_recovery_what_if(Profile, dora_entity_type, unsure, Status),
    Status == input_problems([wrong_type(dora_entity_type)]).

test(credit_institution_all_duties_performed_is_not_incomplete, fail) :-
    dora_rts_continuity_testing_and_recovery_assess(credit_institution_all_duties_performed, dora_rts_continuity_testing_and_recovery_verdict(incomplete, _)).
test(credit_institution_test_results_not_documented_is_not_complete, fail) :-
    dora_rts_continuity_testing_and_recovery_assess(credit_institution_test_results_not_documented, dora_rts_continuity_testing_and_recovery_verdict(complete, _)).
test(two_provenance_items_are_not_a_referral_context, fail) :-
    optional_provenance([provenance(first_clause, []), provenance(second_clause, [])]).
test(a_microenterprise_has_no_switchover_duty, fail) :-
    subject_profile(microenterprise_without_providers, Profile),
    rts_continuity_testing_and_recovery_duties_required(Profile, required(Duties), _),
    member(testing_of_switchover_scenarios, Duties).

cp_test_names([credit_institution_all_duties_performed_is_complete, credit_institution_test_results_not_documented_is_incomplete, article_16_1_entity_is_a_simplified_framework_entity, article_16_1_entity_gives_the_same_answer_in_every_query, article_16_1_gate_absent_asks_for_the_gate, central_counterparty_parties_not_involved_is_incomplete, credit_institution_central_counterparty_key_false_is_complete, central_securities_depository_parties_not_involved_is_incomplete, central_counterparty_depository_key_false_is_complete, microenterprise_without_providers_is_complete, larger_entity_without_switchover_is_incomplete, provider_user_without_continuity_measures_is_incomplete, non_provider_user_without_continuity_measures_is_complete, provider_use_absent_with_a_false_governed_duty_asks_for_the_trigger, an_absent_applying_duty_key_is_named_before_the_entity_type, with_the_applying_key_given_the_entity_type_is_named, alternative_options_unsure_goes_to_a_lawyer, alternative_options_unsure_with_a_failing_duty_is_incomplete, a_referral_context_carries_at_most_an_optional_provenance_item, a_provenance_item_is_accepted_after_inputs_relied_on, gate_and_size_only_asks_for_the_first_duty_key, duplicate_and_wrongly_typed_keys_are_input_problems, gate_and_size_only_has_no_input_problem, not_an_attribute_list_is_a_wrong_type_profile, complete_cites_the_fixed_nine_paragraphs, incomplete_cites_the_same_fixed_nine_paragraphs, nothing_outstanding_when_every_duty_is_performed, the_central_counterparty_duty_is_outstanding_with_its_points, a_credit_institution_using_providers_has_twenty_one_duties, a_microenterprise_without_providers_has_eighteen_duties, a_larger_entity_has_the_switchover_duty, every_subject_answers_each_query_exactly_once, every_subject_has_a_non_empty_checklist, the_checklist_cites_every_item, the_status_projection_matches_the_verdict, what_if_the_results_were_documented_the_duties_are_complete, what_if_the_entity_were_not_an_article_16_1_entity, what_if_with_an_ill_typed_value_is_an_input_problem]).
cp_test_fail_names([credit_institution_all_duties_performed_is_not_incomplete, credit_institution_test_results_not_documented_is_not_complete, two_provenance_items_are_not_a_referral_context, a_microenterprise_has_no_switchover_duty]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
