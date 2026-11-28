% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_policies_and_risk_management_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2, clausal_msort/2]).
:- use_module(m__eu_dora_rts_policies_and_risk_management_dora_rts_policies_and_risk_management, [decide_dora_rts_policies_and_risk_management/2, dora_rts_policies_and_risk_management_status/2, dora_rts_policies_and_risk_management_checklist/2, dora_rts_policies_and_risk_management_decision_resolvable/1, dora_rts_policies_and_risk_management_status_values/1, rts_policies_and_risk_management_duties_required/3, rts_policies_and_risk_management_duties_complete/3, rts_policies_and_risk_management_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_policies_and_risk_management_fixtures, [dora_rts_policies_and_risk_management_subject/1, dora_rts_policies_and_risk_management_profile_for/2, dora_rts_policies_and_risk_management_assess/2]).
:- use_module(m__eu_dora_rts_policies_and_risk_management_kernel, [dora_rts_policies_and_risk_management_input_problems/2]).
:- use_module(m__eu_dora_rts_policies_and_risk_management_queries, [dora_rts_policies_and_risk_management_profile_keys/1, dora_rts_policies_and_risk_management_what_if/4, dora_rts_policies_and_risk_management_compliance_check/3]).

fixed_citations([cite(eu_reg_2024_1774_art_1), cite(eu_reg_2024_1774_art_2_1), cite(eu_reg_2024_1774_art_2_2), cite(eu_reg_2024_1774_art_3)]).

same_set(FirstList, SecondList) :-
    clausal_msort(FirstList, Sorted),
    clausal_msort(SecondList, Sorted).

expect_status(Subject, Status) :-
    dora_rts_policies_and_risk_management_assess(Subject, dora_rts_policies_and_risk_management_verdict(Status, _Citations)).

answers_once(Subject) :-
    dora_rts_policies_and_risk_management_profile_for(Subject, Profile),
    findall(Result - Citations, rts_policies_and_risk_management_duties_required(Profile, Result, Citations), RequiredAnswers),
    length(RequiredAnswers, 1),
    findall(Result - Citations, rts_policies_and_risk_management_duties_complete(Profile, Result, Citations), CompleteAnswers),
    length(CompleteAnswers, 1),
    findall(Result - Citations, rts_policies_and_risk_management_duties_outstanding(Profile, Result, Citations), OutstandingAnswers),
    length(OutstandingAnswers, 1),
    findall(Problems, dora_rts_policies_and_risk_management_input_problems(Profile, Problems), ProblemAnswers),
    length(ProblemAnswers, 1),
    findall(Verdict, dora_rts_policies_and_risk_management_compliance_check(Profile, declare_duties_complete, Verdict), ComplianceAnswers),
    length(ComplianceAnswers, 1).

checklist_is_cited(Subject) :-
    dora_rts_policies_and_risk_management_profile_for(Subject, Profile),
    dora_rts_policies_and_risk_management_checklist(Profile, [FirstItem|OtherItems]),
    maplist(item_cited, [FirstItem|OtherItems]).

item_cited(item(_, _, cite(_))).

test(every_subject_answers_once_per_query) :-
    findall(Subject, dora_rts_policies_and_risk_management_subject(Subject), Subjects),
    length(Subjects, 13),
    maplist(answers_once, Subjects).
test(every_subject_has_a_cited_checklist) :-
    findall(Subject, dora_rts_policies_and_risk_management_subject(Subject), Subjects),
    maplist(checklist_is_cited, Subjects).
test(every_subject_is_resolvable) :-
    findall(Subject, dora_rts_policies_and_risk_management_subject(Subject), Subjects),
    maplist(subject_resolvable, Subjects).
test(profile_keys_are_the_twenty_eight_contract_keys) :-
    dora_rts_policies_and_risk_management_profile_keys(ProfileKeys),
    length(ProfileKeys, 28),
    ProfileKeys = [financial_entity_is_article_16_1_entity|_].
test(all_performed_is_complete) :-
    dora_rts_policies_and_risk_management_assess(all_performed, dora_rts_policies_and_risk_management_verdict(complete, Citations)),
    fixed_citations(Fixed),
    same_set(Citations, Fixed),
    dora_rts_policies_and_risk_management_status_values(StatusValues),
    member(complete, StatusValues).
test(one_failing_duty_is_incomplete) :-
    dora_rts_policies_and_risk_management_assess(one_failing_network_security, dora_rts_policies_and_risk_management_verdict(incomplete, Citations)),
    fixed_citations(Fixed),
    same_set(Citations, Fixed).
test(status_projects_the_verdict) :-
    dora_rts_policies_and_risk_management_profile_for(one_failing_network_security, Profile),
    dora_rts_policies_and_risk_management_status(Profile, incomplete),
    decide_dora_rts_policies_and_risk_management(Profile, dora_rts_policies_and_risk_management_verdict(incomplete, _)).
test(article_16_1_entity_is_simplified_framework_entity) :-
    dora_rts_policies_and_risk_management_profile_for(article_16_1_entity, Profile),
    rts_policies_and_risk_management_duties_required(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    rts_policies_and_risk_management_duties_complete(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    rts_policies_and_risk_management_duties_outstanding(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_true_wins_over_a_failing_duty) :-
    expect_status(gate_true_with_failing_duty, simplified_framework_entity).
test(gate_absent_is_asked_first) :-
    dora_rts_policies_and_risk_management_profile_for(gate_absent, Profile),
    rts_policies_and_risk_management_duties_required(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []),
    rts_policies_and_risk_management_duties_complete(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []),
    rts_policies_and_risk_management_duties_outstanding(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(required_lists_all_twenty_seven_duties_in_order) :-
    dora_rts_policies_and_risk_management_profile_for(all_performed, Profile),
    rts_policies_and_risk_management_duties_required(Profile, required(Duties), Citations),
    length(Duties, 27),
    Duties = [risk_profile_and_complexity_consideration, embedding_of_security_policies, network_security|_],
    last(Duties, assessment_of_corrective_actions),
    fixed_citations(Fixed),
    same_set(Citations, Fixed).
test(required_reads_no_judgement) :-
    dora_rts_policies_and_risk_management_profile_for(one_failing_network_security, Profile),
    rts_policies_and_risk_management_duties_required(Profile, required(Duties), _),
    length(Duties, 27).
test(one_absent_duty_is_indeterminate) :-
    expect_status(one_duty_absent, indeterminate([risk_treatment_procedure_ensures_assessment_of_corrective_actions])).
test(unsure_review_is_referred_to_a_lawyer) :-
    dora_rts_policies_and_risk_management_profile_for(unsure_review, Profile),
    rts_policies_and_risk_management_duties_complete(Profile, needs_legal_review(open_textured(security_policies_reviewed_in_accordance_with_article_6_5, cite(eu_reg_2024_1774_art_2_2_j)), [inputs_relied_on(Pairs)]), []),
    length(Pairs, 28),
    Pairs = [financial_entity_is_article_16_1_entity - false|_],
    member(security_policies_reviewed_in_accordance_with_article_6_5 - unsure, Pairs),
    rts_policies_and_risk_management_duties_outstanding(Profile, needs_legal_review(open_textured(security_policies_reviewed_in_accordance_with_article_6_5, cite(eu_reg_2024_1774_art_2_2_j)), [inputs_relied_on(Pairs)]), []).
test(absent_key_is_named_before_unsure) :-
    expect_status(absent_before_unsure, indeterminate([risk_treatment_procedure_ensures_assessment_of_corrective_actions])).
test(failing_duty_decides_complete_but_outstanding_asks) :-
    dora_rts_policies_and_risk_management_profile_for(failing_and_absent, Profile),
    rts_policies_and_risk_management_duties_complete(Profile, incomplete, Citations),
    fixed_citations(Fixed),
    same_set(Citations, Fixed),
    rts_policies_and_risk_management_duties_outstanding(Profile, indeterminate([size_risk_profile_and_complexity_taken_into_account]), []).
test(provenance_constructor_builds_a_deciding_clause_item) :-
    Item = provenance(complete_step, [cite(eu_reg_2024_1774_art_2_2_j)]),
    Item = provenance(Clause, Citations),
    Clause == complete_step,
    Citations == [cite(eu_reg_2024_1774_art_2_2_j)].
test(provenance_item_may_follow_inputs_relied_on) :-
    dora_rts_policies_and_risk_management_profile_for(unsure_review, Profile),
    rts_policies_and_risk_management_duties_complete(Profile, needs_legal_review(Reason, [inputs_relied_on(Pairs)]), []),
    Context = [inputs_relied_on(Pairs), provenance(complete_step, [cite(eu_reg_2024_1774_art_2_2_j)])],
    Context = [_, provenance(Clause, _Citations)],
    Clause == complete_step,
    Reason = open_textured(security_policies_reviewed_in_accordance_with_article_6_5, cite(eu_reg_2024_1774_art_2_2_j)).
test(all_performed_has_none_outstanding) :-
    dora_rts_policies_and_risk_management_profile_for(all_performed, Profile),
    rts_policies_and_risk_management_duties_outstanding(Profile, none_outstanding, Citations),
    fixed_citations(Fixed),
    same_set(Citations, Fixed).
test(one_failing_duty_is_outstanding) :-
    dora_rts_policies_and_risk_management_profile_for(one_failing_network_security, Profile),
    rts_policies_and_risk_management_duties_outstanding(Profile, outstanding([network_security]), [cite(eu_reg_2024_1774_art_2_1_a)]).
test(second_paragraph_duty_is_outstanding_with_its_run2_key) :-
    dora_rts_policies_and_risk_management_profile_for(second_paragraph_failing, Profile),
    rts_policies_and_risk_management_duties_outstanding(Profile, outstanding([assessment_of_corrective_actions]), [cite(eu_reg_2024_1774_art_3_c_run2)]),
    expect_status(second_paragraph_failing, incomplete).
test(duplicate_and_unknown_keys_are_input_problems) :-
    dora_rts_policies_and_risk_management_profile_for(duplicate_and_unknown_keys, Profile),
    Problems = [duplicate_key(security_policies_ensure_security_of_networks), unknown_key(entity_type)],
    dora_rts_policies_and_risk_management_input_problems(Profile, Problems),
    rts_policies_and_risk_management_duties_required(Profile, input_problems(Problems), []),
    rts_policies_and_risk_management_duties_complete(Profile, input_problems(Problems), []),
    rts_policies_and_risk_management_duties_outstanding(Profile, input_problems(Problems), []).
test(well_formed_profile_has_no_input_problem) :-
    dora_rts_policies_and_risk_management_profile_for(all_performed, Profile),
    dora_rts_policies_and_risk_management_input_problems(Profile, []).
test(not_an_attribute_list_is_wrong_type_profile) :-
    expect_status(not_an_attribute_list, input_problems([wrong_type(profile)])).
test(unsure_gate_is_wrong_type) :-
    expect_status(unsure_gate, input_problems([wrong_type(financial_entity_is_article_16_1_entity)])).
test(what_if_a_duty_fails) :-
    dora_rts_policies_and_risk_management_profile_for(all_performed, Profile),
    dora_rts_policies_and_risk_management_what_if(Profile, security_policies_ensure_security_of_networks, false, incomplete).
test(what_if_the_failing_duty_is_performed) :-
    dora_rts_policies_and_risk_management_profile_for(one_failing_network_security, Profile),
    dora_rts_policies_and_risk_management_what_if(Profile, security_policies_ensure_security_of_networks, true, complete).
test(what_if_the_absent_gate_is_given) :-
    dora_rts_policies_and_risk_management_profile_for(gate_absent, Profile),
    dora_rts_policies_and_risk_management_what_if(Profile, financial_entity_is_article_16_1_entity, false, complete),
    dora_rts_policies_and_risk_management_what_if(Profile, financial_entity_is_article_16_1_entity, true, simplified_framework_entity).
test(declaring_complete_is_permitted_when_all_performed) :-
    dora_rts_policies_and_risk_management_profile_for(all_performed, Profile),
    dora_rts_policies_and_risk_management_compliance_check(Profile, declare_duties_complete, permitted).
test(declaring_complete_is_not_permitted_with_a_failing_duty) :-
    dora_rts_policies_and_risk_management_profile_for(one_failing_network_security, Profile),
    dora_rts_policies_and_risk_management_compliance_check(Profile, declare_duties_complete, not_permitted([network_security])).
test(declaring_one_duty_performed) :-
    dora_rts_policies_and_risk_management_profile_for(one_failing_network_security, Profile),
    dora_rts_policies_and_risk_management_compliance_check(Profile, declare_duty_performed(network_security), not_permitted([network_security])),
    dora_rts_policies_and_risk_management_compliance_check(Profile, declare_duty_performed(material_changes), permitted).
test(declaring_an_unsure_duty_is_referred) :-
    dora_rts_policies_and_risk_management_profile_for(unsure_review, Profile),
    dora_rts_policies_and_risk_management_compliance_check(Profile, declare_duty_performed(review_of_security_policies), needs_legal_review(open_textured(security_policies_reviewed_in_accordance_with_article_6_5, cite(eu_reg_2024_1774_art_2_2_j)), [inputs_relied_on(Pairs)])),
    length(Pairs, 28).
test(compliance_passes_the_gate_through) :-
    dora_rts_policies_and_risk_management_profile_for(article_16_1_entity, GateTrueProfile),
    dora_rts_policies_and_risk_management_compliance_check(GateTrueProfile, declare_duties_complete, simplified_framework_entity),
    dora_rts_policies_and_risk_management_compliance_check(GateTrueProfile, declare_duty_performed(network_security), simplified_framework_entity),
    dora_rts_policies_and_risk_management_profile_for(gate_absent, GateAbsentProfile),
    dora_rts_policies_and_risk_management_compliance_check(GateAbsentProfile, declare_duty_performed(network_security), indeterminate([financial_entity_is_article_16_1_entity])).
test(unknown_action_is_an_input_problem) :-
    dora_rts_policies_and_risk_management_profile_for(all_performed, Profile),
    dora_rts_policies_and_risk_management_compliance_check(Profile, launch_a_rocket, input_problems([unknown_key(launch_a_rocket)])).
test(compliance_reports_profile_problems_first) :-
    dora_rts_policies_and_risk_management_profile_for(duplicate_and_unknown_keys, Profile),
    dora_rts_policies_and_risk_management_compliance_check(Profile, launch_a_rocket, input_problems([duplicate_key(security_policies_ensure_security_of_networks), unknown_key(entity_type)])).

subject_resolvable(Subject) :-
    dora_rts_policies_and_risk_management_profile_for(Subject, Profile),
    dora_rts_policies_and_risk_management_decision_resolvable(Profile).

test(all_performed_is_not_incomplete, fail) :-
    expect_status(all_performed, incomplete).
test(one_failing_duty_is_not_complete, fail) :-
    expect_status(one_failing_network_security, complete).
test(gate_false_is_not_simplified_framework_entity, fail) :-
    expect_status(all_performed, simplified_framework_entity).
test(gate_true_with_failing_duty_is_not_incomplete, fail) :-
    expect_status(gate_true_with_failing_duty, incomplete).
test(gate_given_is_not_indeterminate, fail) :-
    expect_status(all_performed, indeterminate(_)).
test(one_absent_duty_is_not_complete, fail) :-
    expect_status(one_duty_absent, complete).
test(unsure_review_is_not_complete, fail) :-
    expect_status(unsure_review, complete).
test(absent_before_unsure_is_not_referred, fail) :-
    expect_status(absent_before_unsure, needs_legal_review(_, _)).
test(failing_and_absent_is_not_indeterminate_for_complete, fail) :-
    expect_status(failing_and_absent, indeterminate(_)).
test(one_failing_duty_is_not_none_outstanding, fail) :-
    dora_rts_policies_and_risk_management_profile_for(one_failing_network_security, Profile),
    rts_policies_and_risk_management_duties_outstanding(Profile, none_outstanding, _).
test(unsure_gate_is_not_simplified, fail) :-
    expect_status(unsure_gate, simplified_framework_entity).
test(declaring_complete_with_a_failing_duty_is_not_permitted_plain, fail) :-
    dora_rts_policies_and_risk_management_profile_for(one_failing_network_security, Profile),
    dora_rts_policies_and_risk_management_compliance_check(Profile, declare_duties_complete, permitted).

cp_test_names([every_subject_answers_once_per_query, every_subject_has_a_cited_checklist, every_subject_is_resolvable, profile_keys_are_the_twenty_eight_contract_keys, all_performed_is_complete, one_failing_duty_is_incomplete, status_projects_the_verdict, article_16_1_entity_is_simplified_framework_entity, gate_true_wins_over_a_failing_duty, gate_absent_is_asked_first, required_lists_all_twenty_seven_duties_in_order, required_reads_no_judgement, one_absent_duty_is_indeterminate, unsure_review_is_referred_to_a_lawyer, absent_key_is_named_before_unsure, failing_duty_decides_complete_but_outstanding_asks, provenance_constructor_builds_a_deciding_clause_item, provenance_item_may_follow_inputs_relied_on, all_performed_has_none_outstanding, one_failing_duty_is_outstanding, second_paragraph_duty_is_outstanding_with_its_run2_key, duplicate_and_unknown_keys_are_input_problems, well_formed_profile_has_no_input_problem, not_an_attribute_list_is_wrong_type_profile, unsure_gate_is_wrong_type, what_if_a_duty_fails, what_if_the_failing_duty_is_performed, what_if_the_absent_gate_is_given, declaring_complete_is_permitted_when_all_performed, declaring_complete_is_not_permitted_with_a_failing_duty, declaring_one_duty_performed, declaring_an_unsure_duty_is_referred, compliance_passes_the_gate_through, unknown_action_is_an_input_problem, compliance_reports_profile_problems_first]).
cp_test_fail_names([all_performed_is_not_incomplete, one_failing_duty_is_not_complete, gate_false_is_not_simplified_framework_entity, gate_true_with_failing_duty_is_not_incomplete, gate_given_is_not_indeterminate, one_absent_duty_is_not_complete, unsure_review_is_not_complete, absent_before_unsure_is_not_referred, failing_and_absent_is_not_indeterminate_for_complete, one_failing_duty_is_not_none_outstanding, unsure_gate_is_not_simplified, declaring_complete_with_a_failing_duty_is_not_permitted_plain]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
