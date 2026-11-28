% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_testing_and_recovery_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_continuity_testing_and_recovery_dora_rts_continuity_testing_and_recovery, [rts_continuity_testing_and_recovery_duties_required/3, rts_continuity_testing_and_recovery_duties_complete/3, rts_continuity_testing_and_recovery_duties_outstanding/3, dora_rts_continuity_testing_and_recovery_status/2, dora_rts_continuity_testing_and_recovery_status_values/1]).
:- use_module(m__eu_dora_rts_continuity_testing_and_recovery_kernel, [dora_rts_continuity_testing_and_recovery_input_problems/2]).
:- use_module(m__eu_dora_rts_continuity_testing_and_recovery_fixtures, [dora_rts_continuity_testing_and_recovery_profile_for/2]).

baseline_subject(credit_institution_all_duties_performed).

test(status_holds_with_the_verdict_bound) :-
    baseline_subject(Subject),
    dora_rts_continuity_testing_and_recovery_profile_for(Subject, Profile),
    dora_rts_continuity_testing_and_recovery_status(Profile, complete).
test(complete_with_the_fixed_citations_bound) :-
    dora_rts_continuity_testing_and_recovery_profile_for(credit_institution_all_duties_performed, Profile),
    rts_continuity_testing_and_recovery_duties_complete(Profile, complete, [cite(eu_reg_2024_1774_art_25_1), cite(eu_reg_2024_1774_art_25_2), cite(eu_reg_2024_1774_art_25_3), cite(eu_reg_2024_1774_art_25_4), cite(eu_reg_2024_1774_art_25_5), cite(eu_reg_2024_1774_art_26_1), cite(eu_reg_2024_1774_art_26_2), cite(eu_reg_2024_1774_art_26_3), cite(eu_reg_2024_1774_art_26_4)]).
test(incomplete_bound) :-
    dora_rts_continuity_testing_and_recovery_profile_for(credit_institution_test_results_not_documented, Profile),
    rts_continuity_testing_and_recovery_duties_complete(Profile, incomplete, _Citations).
test(simplified_framework_entity_bound_in_every_query) :-
    dora_rts_continuity_testing_and_recovery_profile_for(article_16_1_entity, Profile),
    rts_continuity_testing_and_recovery_duties_required(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    rts_continuity_testing_and_recovery_duties_complete(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    rts_continuity_testing_and_recovery_duties_outstanding(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_absent_bound) :-
    dora_rts_continuity_testing_and_recovery_profile_for(article_16_1_gate_absent, Profile),
    rts_continuity_testing_and_recovery_duties_complete(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(outstanding_bound) :-
    dora_rts_continuity_testing_and_recovery_profile_for(credit_institution_test_results_not_documented, Profile),
    rts_continuity_testing_and_recovery_duties_outstanding(Profile, outstanding([documentation_of_test_results]), [cite(eu_reg_2024_1774_art_25_5)]).
test(none_outstanding_bound) :-
    dora_rts_continuity_testing_and_recovery_profile_for(credit_institution_all_duties_performed, Profile),
    rts_continuity_testing_and_recovery_duties_outstanding(Profile, none_outstanding, _Citations).
test(required_missing_trigger_bound) :-
    dora_rts_continuity_testing_and_recovery_profile_for(provider_use_absent_continuity_measures_false, Profile),
    rts_continuity_testing_and_recovery_duties_required(Profile, indeterminate([financial_entity_uses_ict_services_of_ict_third_party_service_providers]), []).
test(input_problems_bound) :-
    dora_rts_continuity_testing_and_recovery_profile_for(duplicate_and_wrongly_typed_keys, Profile),
    dora_rts_continuity_testing_and_recovery_input_problems(Profile, [duplicate_key(financial_entity_is_article_16_1_entity), wrong_type(financial_entity_is_microenterprise), unknown_key(foo)]),
    rts_continuity_testing_and_recovery_duties_complete(Profile, input_problems([duplicate_key(financial_entity_is_article_16_1_entity), wrong_type(financial_entity_is_microenterprise), unknown_key(foo)]), []).
test(not_an_attribute_list_bound) :-
    dora_rts_continuity_testing_and_recovery_profile_for(not_an_attribute_list, Profile),
    rts_continuity_testing_and_recovery_duties_required(Profile, input_problems([wrong_type(profile)]), []).
test(a_well_formed_profile_has_no_problem_bound) :-
    dora_rts_continuity_testing_and_recovery_profile_for(gate_and_size_only, Profile),
    dora_rts_continuity_testing_and_recovery_input_problems(Profile, []).

test(every_other_bound_status_is_rejected, fail) :-
    baseline_subject(Subject),
    dora_rts_continuity_testing_and_recovery_profile_for(Subject, Profile),
    dora_rts_continuity_testing_and_recovery_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, complete),
    dora_rts_continuity_testing_and_recovery_status(Profile, Other).
test(complete_bound_on_a_failing_duty_is_rejected, fail) :-
    dora_rts_continuity_testing_and_recovery_profile_for(credit_institution_test_results_not_documented, Profile),
    rts_continuity_testing_and_recovery_duties_complete(Profile, complete, _Citations).

cp_test_names([status_holds_with_the_verdict_bound, complete_with_the_fixed_citations_bound, incomplete_bound, simplified_framework_entity_bound_in_every_query, gate_absent_bound, outstanding_bound, none_outstanding_bound, required_missing_trigger_bound, input_problems_bound, not_an_attribute_list_bound, a_well_formed_profile_has_no_problem_bound]).
cp_test_fail_names([every_other_bound_status_is_rejected, complete_bound_on_a_failing_duty_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
