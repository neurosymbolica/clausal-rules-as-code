% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_simplified_testing_continuity_and_report_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_dora_rts_simplified_testing_continuity_and_report, [decide_dora_rts_simplified_testing_continuity_and_report/2, dora_rts_simplified_testing_continuity_and_report_status/2, dora_rts_simplified_testing_continuity_and_report_checklist/2, dora_rts_simplified_testing_continuity_and_report_decision_resolvable/1, dora_rts_simplified_testing_continuity_and_report_status_values/1, provenance/2]).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_fixtures, [dora_rts_simplified_testing_continuity_and_report_subject/1, dora_rts_simplified_testing_continuity_and_report_profile_for/2, dora_rts_simplified_testing_continuity_and_report_assess/2]).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_dora_rts_simplified_testing_continuity_and_report, [simplified_testing_continuity_and_report_duties_required/3, simplified_testing_continuity_and_report_duties_complete/3, simplified_testing_continuity_and_report_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_queries, [dora_rts_simplified_testing_continuity_and_report_compliance_check/3, dora_rts_simplified_testing_continuity_and_report_what_if/4]).

sole_verdict(Subject, Sole) :-
    findall(Verdict, dora_rts_simplified_testing_continuity_and_report_assess(Subject, Verdict), Verdicts),
    Verdicts = [Sole].

sole_required(Subject, Result, Citations) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(Subject, Profile),
    findall(Answer - Cited, simplified_testing_continuity_and_report_duties_required(Profile, Answer, Cited), Answers),
    Answers = [Result - Citations].

sole_complete(Subject, Result, Citations) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(Subject, Profile),
    findall(Answer - Cited, simplified_testing_continuity_and_report_duties_complete(Profile, Answer, Cited), Answers),
    Answers = [Result - Citations].

sole_outstanding(Subject, Result, Citations) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(Subject, Profile),
    findall(Answer - Cited, simplified_testing_continuity_and_report_duties_outstanding(Profile, Answer, Cited), Answers),
    Answers = [Result - Citations].

fixed_citation_set([cite(eu_reg_2022_2554_art_16_1), cite(eu_reg_2024_1774_art_36_1), cite(eu_reg_2024_1774_art_36_2), cite(eu_reg_2024_1774_art_36_3), cite(eu_reg_2024_1774_art_37), cite(eu_reg_2024_1774_art_38_1), cite(eu_reg_2024_1774_art_38_2), cite(eu_reg_2024_1774_art_39_1), cite(eu_reg_2024_1774_art_39_2), cite(eu_reg_2024_1774_art_40_1), cite(eu_reg_2024_1774_art_40_2), cite(eu_reg_2024_1774_art_40_3), cite(eu_reg_2024_1774_art_41_1), cite(eu_reg_2024_1774_art_41_2)]).

same_citation_set(Citations, Expected) :-
    sort(Citations, SortedCitations),
    sort(Expected, SortedExpected),
    SortedCitations == SortedExpected.

cited_item(item(_, _, cite(Key))) :-
    atom(Key).

every_subject_answers_once([]).
every_subject_answers_once([Subject|Subjects]) :-
    sole_verdict(Subject, _),
    sole_required(Subject, _, _),
    sole_complete(Subject, _, _),
    sole_outstanding(Subject, _, _),
    dora_rts_simplified_testing_continuity_and_report_profile_for(Subject, Profile),
    findall(Items, dora_rts_simplified_testing_continuity_and_report_checklist(Profile, Items), Checklists),
    Checklists = [[FirstItem|OtherItems]],
    maplist(cited_item, [FirstItem|OtherItems]),
    every_subject_answers_once(Subjects).

test(every_subject_answers_exactly_once_with_a_cited_checklist) :-
    findall(Subject, dora_rts_simplified_testing_continuity_and_report_subject(Subject), Subjects),
    length(Subjects, 20),
    every_subject_answers_once(Subjects).
test(every_verdict_status_is_in_the_vocabulary) :-
    dora_rts_simplified_testing_continuity_and_report_status_values(StatusValues),
    findall(Status, (dora_rts_simplified_testing_continuity_and_report_subject(Subject), dora_rts_simplified_testing_continuity_and_report_assess(Subject, dora_rts_simplified_testing_continuity_and_report_verdict(Status, _))), Statuses),
    length(Statuses, 20),
    maplist(status_in_vocabulary(StatusValues), Statuses).
test(gate_false_is_not_article_16_1_entity_in_every_query) :-
    sole_verdict(gate_false_entity, dora_rts_simplified_testing_continuity_and_report_verdict(not_article_16_1_entity, [cite(eu_reg_2022_2554_art_16_1)])),
    sole_required(gate_false_entity, not_article_16_1_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    sole_outstanding(gate_false_entity, not_article_16_1_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_absent_asks_for_the_gate_first) :-
    sole_verdict(gate_absent_empty_profile, dora_rts_simplified_testing_continuity_and_report_verdict(indeterminate([financial_entity_is_article_16_1_entity]), [])),
    sole_required(gate_absent_empty_profile, indeterminate([financial_entity_is_article_16_1_entity]), []),
    sole_outstanding(gate_absent_empty_profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(gate_true_alone_asks_the_next_key) :-
    sole_verdict(gate_true_alone, dora_rts_simplified_testing_continuity_and_report_verdict(indeterminate([ict_security_testing_plan_established_and_implemented]), [])),
    sole_required(gate_true_alone, indeterminate([authority_requested_framework_review_report]), []),
    sole_outstanding(gate_true_alone, indeterminate([authority_requested_framework_review_report]), []).
test(all_performed_no_request_is_complete) :-
    sole_verdict(all_performed_no_request, dora_rts_simplified_testing_continuity_and_report_verdict(complete, Citations)),
    fixed_citation_set(Fixed),
    same_citation_set(Citations, Fixed),
    sole_outstanding(all_performed_no_request, none_outstanding, OutstandingCitations),
    same_citation_set(OutstandingCitations, Fixed).
test(all_performed_no_request_requires_the_twenty_three_duties) :-
    sole_required(all_performed_no_request, required(Duties), Citations),
    length(Duties, 23),
    Duties = [ict_security_testing_plan|_],
    last(Duties, continuity_test_results_and_deficiencies),
    length(Citations, 12).
test(one_base_duty_not_performed_is_incomplete) :-
    sole_verdict(one_base_duty_not_performed, dora_rts_simplified_testing_continuity_and_report_verdict(incomplete, Citations)),
    fixed_citation_set(Fixed),
    same_citation_set(Citations, Fixed),
    sole_outstanding(one_base_duty_not_performed, outstanding([ict_change_management_procedure]), [cite(eu_reg_2024_1774_art_38_2)]).
test(all_performed_request_both_reasons_is_complete_and_requires_every_duty) :-
    sole_verdict(all_performed_request_both_reasons, dora_rts_simplified_testing_continuity_and_report_verdict(complete, _)),
    sole_required(all_performed_request_both_reasons, required(Duties), Citations),
    length(Duties, 38),
    fixed_citation_set(Fixed),
    same_citation_set(Citations, Fixed),
    sole_outstanding(all_performed_request_both_reasons, none_outstanding, _).
test(evidence_not_performed_with_supervisory_reason_is_incomplete) :-
    sole_verdict(evidence_not_performed_supervisory_reason, dora_rts_simplified_testing_continuity_and_report_verdict(incomplete, _)),
    sole_outstanding(evidence_not_performed_supervisory_reason, outstanding([report_evidence_of_supervisory_instructions]), [cite(eu_reg_2024_1774_art_41_2)]).
test(evidence_not_performed_without_supervisory_reason_is_complete) :-
    sole_verdict(evidence_not_performed_no_supervisory_reason, dora_rts_simplified_testing_continuity_and_report_verdict(complete, _)),
    sole_outstanding(evidence_not_performed_no_supervisory_reason, none_outstanding, _),
    sole_required(evidence_not_performed_no_supervisory_reason, required(Duties), _),
    length(Duties, 37).
test(request_absent_names_the_request) :-
    sole_verdict(request_absent_base_performed, dora_rts_simplified_testing_continuity_and_report_verdict(indeterminate([authority_requested_framework_review_report]), [])),
    sole_required(request_absent_base_performed, indeterminate([authority_requested_framework_review_report]), []),
    sole_outstanding(request_absent_base_performed, indeterminate([authority_requested_framework_review_report]), []).
test(reason_triggers_absent_ask_only_in_the_required_query) :-
    sole_required(reason_triggers_absent_all_performed, indeterminate([framework_review_initiated_following_supervisory_instructions]), []),
    sole_verdict(reason_triggers_absent_all_performed, dora_rts_simplified_testing_continuity_and_report_verdict(complete, _)),
    sole_outstanding(reason_triggers_absent_all_performed, none_outstanding, _).
test(a_false_base_duty_decides_before_absent_keys) :-
    sole_verdict(base_duty_false_others_absent, dora_rts_simplified_testing_continuity_and_report_verdict(incomplete, _)),
    sole_outstanding(base_duty_false_others_absent, indeterminate([authority_requested_framework_review_report]), []),
    sole_required(base_duty_false_others_absent, indeterminate([authority_requested_framework_review_report]), []).
test(a_false_report_duty_names_the_request_first) :-
    sole_verdict(report_duty_false_request_absent, dora_rts_simplified_testing_continuity_and_report_verdict(indeterminate([authority_requested_framework_review_report]), [])),
    sole_outstanding(report_duty_false_request_absent, indeterminate([authority_requested_framework_review_report]), []).
test(a_false_report_duty_under_a_request_is_incomplete) :-
    sole_verdict(report_duty_false_request_true, dora_rts_simplified_testing_continuity_and_report_verdict(incomplete, _)),
    sole_outstanding(report_duty_false_request_true, outstanding([report_context_description]), [cite(eu_reg_2024_1774_art_41_2)]),
    sole_required(report_duty_false_request_true, required(Duties), _),
    length(Duties, 36).
test(an_unsure_base_duty_needs_legal_review) :-
    sole_verdict(unsure_base_duty, dora_rts_simplified_testing_continuity_and_report_verdict(needs_legal_review(open_textured(continuity_plans_allocate_sufficient_resources, cite(eu_reg_2024_1774_art_39_2)), [inputs_relied_on(Pairs)]), [])),
    length(Pairs, 25),
    Pairs = [financial_entity_is_article_16_1_entity - true, authority_requested_framework_review_report - false|_],
    member(continuity_plans_allocate_sufficient_resources - unsure, Pairs),
    sole_outstanding(unsure_base_duty, needs_legal_review(open_textured(continuity_plans_allocate_sufficient_resources, cite(eu_reg_2024_1774_art_39_2)), [inputs_relied_on(Pairs)]), []),
    sole_required(unsure_base_duty, required(Duties), _),
    length(Duties, 23).
test(an_unsure_report_duty_under_a_request_needs_legal_review) :-
    sole_verdict(unsure_report_duty_request_true, dora_rts_simplified_testing_continuity_and_report_verdict(needs_legal_review(open_textured(review_report_states_review_period, cite(eu_reg_2024_1774_art_41_2)), [inputs_relied_on(Pairs)]), [])),
    length(Pairs, 42),
    Pairs = [financial_entity_is_article_16_1_entity - true, authority_requested_framework_review_report - true, framework_review_initiated_following_supervisory_instructions - false, framework_review_initiated_following_ict_related_incidents - false|_],
    sole_outstanding(unsure_report_duty_request_true, needs_legal_review(open_textured(review_report_states_review_period, cite(eu_reg_2024_1774_art_41_2)), _), []).
test(several_duties_outstanding_are_listed_in_duty_order) :-
    sole_verdict(several_duties_outstanding, dora_rts_simplified_testing_continuity_and_report_verdict(incomplete, _)),
    sole_outstanding(several_duties_outstanding, outstanding([ict_security_testing_plan, backup_procedures, continuity_test_results_and_deficiencies]), Citations),
    same_citation_set(Citations, [cite(eu_reg_2024_1774_art_36_1), cite(eu_reg_2024_1774_art_39_2), cite(eu_reg_2024_1774_art_40_3)]).
test(an_unknown_microenterprise_key_is_an_input_problem) :-
    sole_verdict(unknown_microenterprise_key, dora_rts_simplified_testing_continuity_and_report_verdict(input_problems([unknown_key(financial_entity_is_microenterprise)]), [])),
    sole_required(unknown_microenterprise_key, input_problems([unknown_key(financial_entity_is_microenterprise)]), []).
test(a_duplicate_gate_key_is_an_input_problem) :-
    sole_verdict(duplicate_gate_key, dora_rts_simplified_testing_continuity_and_report_verdict(input_problems([duplicate_key(financial_entity_is_article_16_1_entity)]), [])).
test(an_unsure_gate_is_the_wrong_type) :-
    sole_verdict(unsure_gate_wrong_type, dora_rts_simplified_testing_continuity_and_report_verdict(input_problems([wrong_type(financial_entity_is_article_16_1_entity)]), [])),
    sole_outstanding(unsure_gate_wrong_type, input_problems([wrong_type(financial_entity_is_article_16_1_entity)]), []).
test(a_list_of_pairs_is_not_an_attribute_list) :-
    sole_verdict(not_attribute_list, dora_rts_simplified_testing_continuity_and_report_verdict(input_problems([wrong_type(profile)]), [])).
test(status_projects_the_complete_query) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(one_base_duty_not_performed, Profile),
    dora_rts_simplified_testing_continuity_and_report_status(Profile, incomplete),
    dora_rts_simplified_testing_continuity_and_report_decision_resolvable(Profile).
test(the_checklist_cites_the_gate_and_every_duty) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(all_performed_no_request, Profile),
    dora_rts_simplified_testing_continuity_and_report_checklist(Profile, Items),
    length(Items, 39),
    Items = [item(article_16_1_entity, met, cite(eu_reg_2022_2554_art_16_1))|_],
    member(item(ict_change_management_procedure, met, cite(eu_reg_2024_1774_art_38_2)), Items),
    member(item(report_review_period, inapplicable, cite(eu_reg_2024_1774_art_41_2)), Items).
test(the_checklist_marks_a_duty_not_performed) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(one_base_duty_not_performed, Profile),
    dora_rts_simplified_testing_continuity_and_report_checklist(Profile, Items),
    member(item(ict_change_management_procedure, unmet(not_performed), cite(eu_reg_2024_1774_art_38_2)), Items).
test(the_checklist_of_a_bad_profile_names_the_problem) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(not_attribute_list, Profile),
    dora_rts_simplified_testing_continuity_and_report_checklist(Profile, [item(input_check, unmet(input_problems([wrong_type(profile)])), cite(eu_reg_2022_2554_art_16_1))]).
test(provenance_accepts_a_clause_and_a_citation_list) :-
    provenance(simplified_testing_continuity_and_report_duties_complete, [cite(eu_reg_2024_1774_art_39_2)]).
test(omitting_an_applying_duty_is_not_allowed) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(all_performed_no_request, Profile),
    findall(Verdict, dora_rts_simplified_testing_continuity_and_report_compliance_check(Profile, omit(ict_security_testing_plan), Verdict), Verdicts),
    Verdicts == [compliance_verdict(not_allowed, [cite(eu_reg_2024_1774_art_36_1)])].
test(performing_an_applying_duty_is_allowed) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(all_performed_no_request, Profile),
    dora_rts_simplified_testing_continuity_and_report_compliance_check(Profile, perform(ict_security_testing_plan), compliance_verdict(allowed, [cite(eu_reg_2024_1774_art_36_1)])).
test(omitting_a_report_duty_without_a_request_is_allowed) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(all_performed_no_request, Profile),
    dora_rts_simplified_testing_continuity_and_report_compliance_check(Profile, omit(report_review_period), compliance_verdict(allowed, [cite(eu_reg_2024_1774_art_41_2)])).
test(omitting_a_report_duty_under_a_request_is_not_allowed) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(report_duty_false_request_true, Profile),
    dora_rts_simplified_testing_continuity_and_report_compliance_check(Profile, omit(report_context_description), compliance_verdict(not_allowed, [cite(eu_reg_2024_1774_art_41_2)])).
test(a_false_gate_allows_any_omission) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(gate_false_entity, Profile),
    dora_rts_simplified_testing_continuity_and_report_compliance_check(Profile, omit(ict_security_testing_plan), compliance_verdict(allowed, [cite(eu_reg_2022_2554_art_16_1)])).
test(an_absent_gate_leaves_the_compliance_check_open) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(gate_absent_empty_profile, Profile),
    dora_rts_simplified_testing_continuity_and_report_compliance_check(Profile, omit(ict_security_testing_plan), compliance_verdict(indeterminate([financial_entity_is_article_16_1_entity]), [])).
test(what_if_the_gate_were_false) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(all_performed_no_request, Profile),
    dora_rts_simplified_testing_continuity_and_report_what_if(Profile, financial_entity_is_article_16_1_entity, false, not_article_16_1_entity).
test(what_if_the_missing_duty_were_performed) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(one_base_duty_not_performed, Profile),
    dora_rts_simplified_testing_continuity_and_report_what_if(Profile, ict_change_management_procedure_in_place, true, complete).

status_in_vocabulary(StatusValues, Status) :-
    functor(Status, Name, _),
    member(Name, StatusValues).

test(gate_false_is_not_complete, fail) :-
    sole_verdict(gate_false_entity, dora_rts_simplified_testing_continuity_and_report_verdict(complete, _)).
test(gate_true_alone_does_not_ask_for_the_gate, fail) :-
    sole_verdict(gate_true_alone, dora_rts_simplified_testing_continuity_and_report_verdict(indeterminate([financial_entity_is_article_16_1_entity]), _)).
test(one_base_duty_not_performed_is_not_complete, fail) :-
    sole_verdict(one_base_duty_not_performed, dora_rts_simplified_testing_continuity_and_report_verdict(complete, _)).
test(all_performed_no_request_is_not_incomplete, fail) :-
    sole_verdict(all_performed_no_request, dora_rts_simplified_testing_continuity_and_report_verdict(incomplete, _)).
test(evidence_without_supervisory_reason_is_not_required, fail) :-
    sole_required(evidence_not_performed_no_supervisory_reason, required(Duties), _),
    member(report_evidence_of_supervisory_instructions, Duties).
test(evidence_without_supervisory_reason_is_not_incomplete, fail) :-
    sole_verdict(evidence_not_performed_no_supervisory_reason, dora_rts_simplified_testing_continuity_and_report_verdict(incomplete, _)).
test(the_incidents_reason_is_not_named_before_the_supervisory_reason, fail) :-
    sole_required(reason_triggers_absent_all_performed, indeterminate([framework_review_initiated_following_ict_related_incidents]), _).
test(a_false_report_duty_without_a_request_answer_is_not_incomplete, fail) :-
    sole_verdict(report_duty_false_request_absent, dora_rts_simplified_testing_continuity_and_report_verdict(incomplete, _)).
test(an_unsure_base_duty_is_not_complete, fail) :-
    sole_verdict(unsure_base_duty, dora_rts_simplified_testing_continuity_and_report_verdict(complete, _)).
test(several_duties_outstanding_is_not_none_outstanding, fail) :-
    sole_outstanding(several_duties_outstanding, none_outstanding, _).
test(a_well_formed_gate_is_not_an_input_problem, fail) :-
    sole_verdict(gate_true_alone, dora_rts_simplified_testing_continuity_and_report_verdict(input_problems(_), _)).
test(provenance_rejects_a_clause_that_is_not_callable, fail) :-
    provenance(42, [cite(eu_reg_2024_1774_art_39_2)]).
test(omitting_a_report_duty_without_a_request_is_not_forbidden, fail) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(all_performed_no_request, Profile),
    dora_rts_simplified_testing_continuity_and_report_compliance_check(Profile, omit(report_review_period), compliance_verdict(not_allowed, _)).
test(what_if_the_missing_duty_were_performed_is_not_incomplete, fail) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(one_base_duty_not_performed, Profile),
    dora_rts_simplified_testing_continuity_and_report_what_if(Profile, ict_change_management_procedure_in_place, true, incomplete).

cp_test_names([every_subject_answers_exactly_once_with_a_cited_checklist, every_verdict_status_is_in_the_vocabulary, gate_false_is_not_article_16_1_entity_in_every_query, gate_absent_asks_for_the_gate_first, gate_true_alone_asks_the_next_key, all_performed_no_request_is_complete, all_performed_no_request_requires_the_twenty_three_duties, one_base_duty_not_performed_is_incomplete, all_performed_request_both_reasons_is_complete_and_requires_every_duty, evidence_not_performed_with_supervisory_reason_is_incomplete, evidence_not_performed_without_supervisory_reason_is_complete, request_absent_names_the_request, reason_triggers_absent_ask_only_in_the_required_query, a_false_base_duty_decides_before_absent_keys, a_false_report_duty_names_the_request_first, a_false_report_duty_under_a_request_is_incomplete, an_unsure_base_duty_needs_legal_review, an_unsure_report_duty_under_a_request_needs_legal_review, several_duties_outstanding_are_listed_in_duty_order, an_unknown_microenterprise_key_is_an_input_problem, a_duplicate_gate_key_is_an_input_problem, an_unsure_gate_is_the_wrong_type, a_list_of_pairs_is_not_an_attribute_list, status_projects_the_complete_query, the_checklist_cites_the_gate_and_every_duty, the_checklist_marks_a_duty_not_performed, the_checklist_of_a_bad_profile_names_the_problem, provenance_accepts_a_clause_and_a_citation_list, omitting_an_applying_duty_is_not_allowed, performing_an_applying_duty_is_allowed, omitting_a_report_duty_without_a_request_is_allowed, omitting_a_report_duty_under_a_request_is_not_allowed, a_false_gate_allows_any_omission, an_absent_gate_leaves_the_compliance_check_open, what_if_the_gate_were_false, what_if_the_missing_duty_were_performed]).
cp_test_fail_names([gate_false_is_not_complete, gate_true_alone_does_not_ask_for_the_gate, one_base_duty_not_performed_is_not_complete, all_performed_no_request_is_not_incomplete, evidence_without_supervisory_reason_is_not_required, evidence_without_supervisory_reason_is_not_incomplete, the_incidents_reason_is_not_named_before_the_supervisory_reason, a_false_report_duty_without_a_request_answer_is_not_incomplete, an_unsure_base_duty_is_not_complete, several_duties_outstanding_is_not_none_outstanding, a_well_formed_gate_is_not_an_input_problem, provenance_rejects_a_clause_that_is_not_callable, omitting_a_report_duty_without_a_request_is_not_forbidden, what_if_the_missing_duty_were_performed_is_not_incomplete]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
