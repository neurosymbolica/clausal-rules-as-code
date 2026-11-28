% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_ict_operations_and_capacity_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_dora_rts_ict_operations_and_capacity, [rts_ict_operations_and_capacity_duties_required/3, rts_ict_operations_and_capacity_duties_complete/3, rts_ict_operations_and_capacity_duties_outstanding/3, decide_dora_rts_ict_operations_and_capacity/2, dora_rts_ict_operations_and_capacity_status/2, dora_rts_ict_operations_and_capacity_checklist/2, dora_rts_ict_operations_and_capacity_decision_resolvable/1, dora_rts_ict_operations_and_capacity_status_values/1]).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_kernel, [dora_rts_ict_operations_and_capacity_input_problems/2]).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_queries, [dora_rts_ict_operations_and_capacity_what_if/4]).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_fixtures, [dora_rts_ict_operations_and_capacity_subject/1, dora_rts_ict_operations_and_capacity_profile_for/2, dora_rts_ict_operations_and_capacity_assess/2]).

fixed_citation_set([cite(eu_reg_2024_1774_art_8_1), cite(eu_reg_2024_1774_art_8_2), cite(eu_reg_2024_1774_art_9_1), cite(eu_reg_2024_1774_art_9_2)]).

all_subjects(Subjects) :-
    findall(Subject, dora_rts_ict_operations_and_capacity_subject(Subject), Subjects).

subject_answers_each_query_once(Subject) :-
    dora_rts_ict_operations_and_capacity_profile_for(Subject, Profile),
    findall(Result - Citations, rts_ict_operations_and_capacity_duties_required(Profile, Result, Citations), RequiredAnswers),
    length(RequiredAnswers, 1),
    findall(Result - Citations, rts_ict_operations_and_capacity_duties_complete(Profile, Result, Citations), CompleteAnswers),
    length(CompleteAnswers, 1),
    findall(Result - Citations, rts_ict_operations_and_capacity_duties_outstanding(Profile, Result, Citations), OutstandingAnswers),
    length(OutstandingAnswers, 1),
    findall(Problems, dora_rts_ict_operations_and_capacity_input_problems(Profile, Problems), ProblemAnswers),
    length(ProblemAnswers, 1),
    findall(Verdict, dora_rts_ict_operations_and_capacity_assess(Subject, Verdict), Verdicts),
    length(Verdicts, 1).

subject_has_checklist(Subject) :-
    dora_rts_ict_operations_and_capacity_profile_for(Subject, Profile),
    dora_rts_ict_operations_and_capacity_decision_resolvable(Profile),
    dora_rts_ict_operations_and_capacity_checklist(Profile, [_FirstItem|_OtherItems]).

subject_status(Subject, Status) :-
    dora_rts_ict_operations_and_capacity_assess(Subject, dora_rts_ict_operations_and_capacity_verdict(Status, _Citations)).

referral_context_shape([inputs_relied_on(_Pairs)]).
referral_context_shape([inputs_relied_on(_Pairs), provenance(_Clause, _Citations)]).

test(there_are_fourteen_subjects) :-
    all_subjects(Subjects),
    length(Subjects, 14).
test(every_subject_answers_each_query_once) :-
    all_subjects(Subjects),
    maplist(subject_answers_each_query_once, Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    all_subjects(Subjects),
    maplist(subject_has_checklist, Subjects).
test(article_16_1_entity_is_simplified_framework_entity) :-
    dora_rts_ict_operations_and_capacity_assess(article_16_1_entity, dora_rts_ict_operations_and_capacity_verdict(simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)])).
test(article_16_1_entity_in_required_and_outstanding) :-
    dora_rts_ict_operations_and_capacity_profile_for(article_16_1_entity, Profile),
    rts_ict_operations_and_capacity_duties_required(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    rts_ict_operations_and_capacity_duties_outstanding(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_absent_is_named_first) :-
    dora_rts_ict_operations_and_capacity_assess(gate_absent, dora_rts_ict_operations_and_capacity_verdict(indeterminate([financial_entity_is_article_16_1_entity]), [])).
test(all_performed_without_production_is_complete) :-
    dora_rts_ict_operations_and_capacity_assess(all_performed_no_production_testing, dora_rts_ict_operations_and_capacity_verdict(complete, Citations)),
    fixed_citation_set(Fixed),
    sort(Citations, Fixed),
    dora_rts_ict_operations_and_capacity_status_values(StatusValues),
    member(complete, StatusValues).
test(all_performed_with_production_is_complete) :-
    subject_status(all_performed_with_production_testing, complete).
test(required_without_production_lists_twenty_four_duties) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_no_production_testing, Profile),
    rts_ict_operations_and_capacity_duties_required(Profile, required(Duties), Citations),
    length(Duties, 24),
    Duties = [ict_operations_policies_and_procedures|_],
    fixed_citation_set(Fixed),
    sort(Citations, Fixed).
test(required_with_production_lists_twenty_five_duties) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_with_production_testing, Profile),
    rts_ict_operations_and_capacity_duties_required(Profile, required(Duties), _),
    length(Duties, 25),
    nth1(18, Duties, security_during_production_testing),
    last(Duties, measures_for_long_procurement_or_resource_intensive_systems).
test(required_asks_an_absent_trigger) :-
    dora_rts_ict_operations_and_capacity_profile_for(production_security_performed_trigger_absent, Profile),
    rts_ict_operations_and_capacity_duties_required(Profile, indeterminate([development_or_testing_performed_in_production_environment]), []).
test(backup_not_performed_is_incomplete) :-
    dora_rts_ict_operations_and_capacity_assess(backup_not_performed, dora_rts_ict_operations_and_capacity_verdict(incomplete, Citations)),
    fixed_citation_set(Fixed),
    sort(Citations, Fixed).
test(backup_not_performed_is_outstanding) :-
    dora_rts_ict_operations_and_capacity_profile_for(backup_not_performed, Profile),
    rts_ict_operations_and_capacity_duties_outstanding(Profile, outstanding([backup_and_restore_requirements]), [cite(eu_reg_2024_1774_art_8_2_b_i)]).
test(all_performed_has_none_outstanding) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_no_production_testing, Profile),
    rts_ict_operations_and_capacity_duties_outstanding(Profile, none_outstanding, Citations),
    fixed_citation_set(Fixed),
    sort(Citations, Fixed).
test(production_security_not_performed_with_production_is_incomplete) :-
    subject_status(production_security_not_performed_with_production, incomplete).
test(production_security_with_production_is_outstanding) :-
    dora_rts_ict_operations_and_capacity_profile_for(production_security_not_performed_with_production, Profile),
    rts_ict_operations_and_capacity_duties_outstanding(Profile, outstanding([security_during_production_testing]), [cite(eu_reg_2024_1774_art_8_2)]).
test(production_security_not_performed_without_production_is_complete) :-
    subject_status(production_security_not_performed_without_production, complete).
test(production_security_without_production_has_none_outstanding) :-
    dora_rts_ict_operations_and_capacity_profile_for(production_security_not_performed_without_production, Profile),
    rts_ict_operations_and_capacity_duties_outstanding(Profile, none_outstanding, _).
test(trigger_decides_alone_when_production_security_is_false) :-
    subject_status(production_security_not_performed_trigger_absent, indeterminate([development_or_testing_performed_in_production_environment])).
test(production_security_true_needs_no_trigger) :-
    subject_status(production_security_performed_trigger_absent, complete).
test(complete_names_the_always_duty_before_the_trigger) :-
    subject_status(always_duty_absent_trigger_absent, indeterminate([capacity_procedures_apply_resource_optimisation])).
test(outstanding_names_the_trigger_first) :-
    dora_rts_ict_operations_and_capacity_profile_for(always_duty_absent_trigger_absent, Profile),
    rts_ict_operations_and_capacity_duties_outstanding(Profile, indeterminate([development_or_testing_performed_in_production_environment]), []).
test(legacy_systems_unsure_is_referred) :-
    dora_rts_ict_operations_and_capacity_assess(legacy_systems_unsure, dora_rts_ict_operations_and_capacity_verdict(needs_legal_review(open_textured(ict_operations_policies_cover_identification_and_control_of_legacy_ict_systems, cite(eu_reg_2024_1774_art_8_2_a_iii)), [inputs_relied_on(Pairs)]), [])),
    length(Pairs, 27),
    Pairs = [financial_entity_is_article_16_1_entity - false, development_or_testing_performed_in_production_environment - false|_],
    member(ict_operations_policies_cover_identification_and_control_of_legacy_ict_systems - unsure, Pairs).
test(legacy_systems_unsure_is_referred_in_outstanding) :-
    dora_rts_ict_operations_and_capacity_profile_for(legacy_systems_unsure, Profile),
    rts_ict_operations_and_capacity_duties_outstanding(Profile, needs_legal_review(open_textured(ict_operations_policies_cover_identification_and_control_of_legacy_ict_systems, cite(eu_reg_2024_1774_art_8_2_a_iii)), [inputs_relied_on(_)]), []).
test(absent_key_is_named_before_the_unsure_judgement) :-
    subject_status(legacy_systems_unsure_resource_optimisation_absent, indeterminate([capacity_procedures_apply_resource_optimisation])).
test(referral_context_has_the_contract_shape) :-
    dora_rts_ict_operations_and_capacity_profile_for(legacy_systems_unsure, Profile),
    rts_ict_operations_and_capacity_duties_complete(Profile, needs_legal_review(_Reason, Context), []),
    referral_context_shape(Context).
test(referral_context_is_inputs_relied_on_alone) :-
    dora_rts_ict_operations_and_capacity_profile_for(legacy_systems_unsure, Profile),
    rts_ict_operations_and_capacity_duties_complete(Profile, needs_legal_review(_Reason, [inputs_relied_on(_Pairs)]), []).
test(a_context_with_a_provenance_item_is_well_shaped) :-
    referral_context_shape([inputs_relied_on([financial_entity_is_article_16_1_entity - false]), provenance(unsure_answer, [cite(eu_reg_2024_1774_art_8_2_a_iii)])]).
test(gate_judged_unsure_is_an_input_problem) :-
    dora_rts_ict_operations_and_capacity_assess(gate_judged_unsure, dora_rts_ict_operations_and_capacity_verdict(input_problems([wrong_type(financial_entity_is_article_16_1_entity)]), [])).
test(duplicate_and_unknown_keys_are_input_problems) :-
    dora_rts_ict_operations_and_capacity_profile_for(duplicate_and_unknown_keys, Profile),
    dora_rts_ict_operations_and_capacity_input_problems(Profile, [duplicate_key(capacity_procedures_apply_resource_optimisation), unknown_key(undeclared_key)]),
    rts_ict_operations_and_capacity_duties_required(Profile, input_problems([duplicate_key(capacity_procedures_apply_resource_optimisation), unknown_key(undeclared_key)]), []).
test(a_well_formed_fixture_has_no_input_problem) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_with_production_testing, Profile),
    dora_rts_ict_operations_and_capacity_input_problems(Profile, []).
test(a_non_list_profile_is_wrong_type) :-
    rts_ict_operations_and_capacity_duties_complete(not_a_profile, input_problems([wrong_type(profile)]), []).
test(status_projects_the_verdict) :-
    dora_rts_ict_operations_and_capacity_profile_for(backup_not_performed, Profile),
    dora_rts_ict_operations_and_capacity_status(Profile, incomplete),
    decide_dora_rts_ict_operations_and_capacity(Profile, dora_rts_ict_operations_and_capacity_verdict(incomplete, _)).
test(what_if_the_backup_duty_were_performed) :-
    dora_rts_ict_operations_and_capacity_profile_for(backup_not_performed, Profile),
    dora_rts_ict_operations_and_capacity_what_if(Profile, ict_operations_policies_cover_backup_and_restore_requirements, true, complete).
test(what_if_the_entity_were_an_article_16_1_entity) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_no_production_testing, Profile),
    dora_rts_ict_operations_and_capacity_what_if(Profile, financial_entity_is_article_16_1_entity, true, simplified_framework_entity).
test(what_if_production_testing_were_done) :-
    dora_rts_ict_operations_and_capacity_profile_for(production_security_not_performed_without_production, Profile),
    dora_rts_ict_operations_and_capacity_what_if(Profile, development_or_testing_performed_in_production_environment, true, incomplete).

test(control_with_gate_false_is_not_simplified, fail) :-
    subject_status(all_performed_no_production_testing, simplified_framework_entity).
test(gate_absent_is_not_complete, fail) :-
    subject_status(gate_absent, complete).
test(required_without_production_omits_security, fail) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_no_production_testing, Profile),
    rts_ict_operations_and_capacity_duties_required(Profile, required(Duties), _),
    member(security_during_production_testing, Duties).
test(backup_not_performed_is_not_complete, fail) :-
    subject_status(backup_not_performed, complete).
test(production_security_without_production_is_not_incomplete, fail) :-
    subject_status(production_security_not_performed_without_production, incomplete).
test(production_security_true_is_not_indeterminate, fail) :-
    subject_status(production_security_performed_trigger_absent, indeterminate(_)).
test(legacy_systems_unsure_is_not_complete, fail) :-
    subject_status(legacy_systems_unsure, complete).
test(absent_key_before_unsure_is_not_referred, fail) :-
    subject_status(legacy_systems_unsure_resource_optimisation_absent, needs_legal_review(_, _)).
test(referral_context_carries_no_provenance_item, fail) :-
    dora_rts_ict_operations_and_capacity_profile_for(legacy_systems_unsure, Profile),
    rts_ict_operations_and_capacity_duties_complete(Profile, needs_legal_review(_Reason, Context), []),
    member(provenance(_Clause, _Citations), Context).
test(a_provenance_item_never_comes_first, fail) :-
    referral_context_shape([provenance(unsure_answer, [cite(eu_reg_2024_1774_art_8_2_a_iii)]), inputs_relied_on([])]).

cp_test_names([there_are_fourteen_subjects, every_subject_answers_each_query_once, every_subject_has_a_non_empty_checklist, article_16_1_entity_is_simplified_framework_entity, article_16_1_entity_in_required_and_outstanding, gate_absent_is_named_first, all_performed_without_production_is_complete, all_performed_with_production_is_complete, required_without_production_lists_twenty_four_duties, required_with_production_lists_twenty_five_duties, required_asks_an_absent_trigger, backup_not_performed_is_incomplete, backup_not_performed_is_outstanding, all_performed_has_none_outstanding, production_security_not_performed_with_production_is_incomplete, production_security_with_production_is_outstanding, production_security_not_performed_without_production_is_complete, production_security_without_production_has_none_outstanding, trigger_decides_alone_when_production_security_is_false, production_security_true_needs_no_trigger, complete_names_the_always_duty_before_the_trigger, outstanding_names_the_trigger_first, legacy_systems_unsure_is_referred, legacy_systems_unsure_is_referred_in_outstanding, absent_key_is_named_before_the_unsure_judgement, referral_context_has_the_contract_shape, referral_context_is_inputs_relied_on_alone, a_context_with_a_provenance_item_is_well_shaped, gate_judged_unsure_is_an_input_problem, duplicate_and_unknown_keys_are_input_problems, a_well_formed_fixture_has_no_input_problem, a_non_list_profile_is_wrong_type, status_projects_the_verdict, what_if_the_backup_duty_were_performed, what_if_the_entity_were_an_article_16_1_entity, what_if_production_testing_were_done]).
cp_test_fail_names([control_with_gate_false_is_not_simplified, gate_absent_is_not_complete, required_without_production_omits_security, backup_not_performed_is_not_complete, production_security_without_production_is_not_incomplete, production_security_true_is_not_indeterminate, legacy_systems_unsure_is_not_complete, absent_key_before_unsure_is_not_referred, referral_context_carries_no_provenance_item, a_provenance_item_never_comes_first]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
