% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_subcontracting_rts_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2, clausal_msort/2]).
:- use_module(m__eu_dora_ict_subcontracting_rts_dora_ict_subcontracting_rts, [decide_dora_ict_subcontracting_rts/2, dora_ict_subcontracting_rts_status/2, dora_ict_subcontracting_rts_checklist/2, dora_ict_subcontracting_rts_decision_resolvable/1, dora_ict_subcontracting_rts_status_values/1, ict_subcontracting_duties_required/3, ict_subcontracting_duties_complete/3, ict_subcontracting_duties_outstanding/3, ict_subcontracting_termination_grounds/3, ict_subcontracting_termination_cases_occurred/3]).
:- use_module(m__eu_dora_ict_subcontracting_rts_fixtures, [dora_ict_subcontracting_rts_subject/1, dora_ict_subcontracting_rts_profile_for/2, dora_ict_subcontracting_rts_assess/2]).
:- use_module(m__eu_dora_ict_subcontracting_rts_queries, [dora_ict_subcontracting_rts_what_if/4]).
:- use_module(m__eu_dora_ict_subcontracting_rts_kernel, [dora_ict_subcontracting_rts_input_problems/2]).

expected_status(full_arrangement_all_duties_performed, complete).
expected_status(full_arrangement_objection_not_made, incomplete).
expected_status(minimal_arrangement_all_duties_performed, complete).
expected_status(minimal_arrangement_size_not_taken_into_account, incomplete).
expected_status(arrangement_supports_no_critical_function, no_critical_or_important_function_supported).
expected_status(arrangement_scope_not_stated, indeterminate([supports_critical_or_important_function])).
expected_status(minimal_arrangement_size_judgement_unsure, needs_legal_review(open_textured(financial_entity_takes_into_account_size_risk_profile_and_complexity, cite(eu_reg_2025_532_art_1)), [inputs_relied_on(_)])).
expected_status(scope_unsure_all_else_settled, needs_legal_review(open_textured(supports_critical_or_important_function, cite(eu_reg_2022_2554_art_30_5)), [inputs_relied_on(_)])).
expected_status(scope_unsure_nothing_else_stated, indeterminate([financial_entity_takes_into_account_size_risk_profile_and_complexity])).
expected_status(group_duty_failed_trigger_not_stated, indeterminate([financial_entity_is_responsible_parent_undertaking])).
expected_status(group_duty_failed_trigger_true, incomplete).
expected_status(key_of_another_order, input_problems([unknown_key(dora_entity_type)])).
expected_status(trigger_given_unsure, input_problems([wrong_type(subcontracting_of_critical_or_important_function_services_permitted)])).
expected_status(trigger_given_twice, input_problems([duplicate_key(subcontracting_of_critical_or_important_function_services_permitted)])).
expected_status(record_points_a_and_b, complete).
expected_status(record_point_a_only, complete).
expected_status(record_nothing_implemented, complete).
expected_status(record_point_c_only, complete).
expected_status(record_materiality_unsure, complete).
expected_status(record_objection_not_stated, complete).

fixed_citations_sorted(Sorted) :-
    clausal_msort([cite(eu_reg_2025_532_art_1), cite(eu_reg_2025_532_art_2), cite(eu_reg_2025_532_art_3_1), cite(eu_reg_2025_532_art_3_2), cite(eu_reg_2025_532_art_4_1), cite(eu_reg_2025_532_art_4_2), cite(eu_reg_2025_532_art_5_1), cite(eu_reg_2025_532_art_5_2), cite(eu_reg_2025_532_art_5_4)], Sorted).

subject_resolves_to_expected(Subject) :-
    expected_status(Subject, Expected),
    findall(Status, dora_ict_subcontracting_rts_assess(Subject, dora_ict_subcontracting_rts_verdict(Status, _)), Statuses),
    length(Statuses, 1),
    Statuses = [Status],
    subsumes_term(Expected, Status).

subject_profile(Subject, Profile) :-
    dora_ict_subcontracting_rts_profile_for(Subject, Profile).

item_is_cited(item(_, _, [cite(_)|_])).

optional_provenance([]).
optional_provenance([provenance(_, _)]).

test(every_subject_resolves_to_its_expected_status_once) :-
    findall(Subject, dora_ict_subcontracting_rts_subject(Subject), Subjects),
    length(Subjects, 20),
    maplist(subject_resolves_to_expected, Subjects).
test(every_settled_status_is_in_the_verdict_vocabulary) :-
    dora_ict_subcontracting_rts_status_values(StatusValues),
    StatusValues == [complete, incomplete, no_critical_or_important_function_supported],
    dora_ict_subcontracting_rts_assess(full_arrangement_all_duties_performed, dora_ict_subcontracting_rts_verdict(Status, _)),
    member(Status, StatusValues).
test(full_arrangement_is_complete_with_the_fixed_citations) :-
    dora_ict_subcontracting_rts_assess(full_arrangement_all_duties_performed, dora_ict_subcontracting_rts_verdict(Status, Citations)),
    Status == complete,
    clausal_msort(Citations, Sorted),
    fixed_citations_sorted(Sorted).
test(full_arrangement_without_objection_is_incomplete) :-
    dora_ict_subcontracting_rts_assess(full_arrangement_objection_not_made, dora_ict_subcontracting_rts_verdict(Status, Citations)),
    Status == incomplete,
    clausal_msort(Citations, Sorted),
    fixed_citations_sorted(Sorted).
test(minimal_arrangement_is_complete) :-
    dora_ict_subcontracting_rts_status_of(minimal_arrangement_all_duties_performed, complete).
test(minimal_arrangement_without_size_is_incomplete) :-
    dora_ict_subcontracting_rts_status_of(minimal_arrangement_size_not_taken_into_account, incomplete).
test(no_critical_function_settles_every_query) :-
    subject_profile(arrangement_supports_no_critical_function, Profile),
    ict_subcontracting_duties_required(Profile, RequiredResult, RequiredCitations),
    RequiredResult == no_critical_or_important_function_supported,
    RequiredCitations == [cite(eu_reg_2022_2554_art_30_5)],
    ict_subcontracting_duties_outstanding(Profile, OutstandingResult, _),
    OutstandingResult == no_critical_or_important_function_supported,
    ict_subcontracting_termination_grounds(Profile, GroundsResult, GroundsCitations),
    GroundsResult == no_critical_or_important_function_supported,
    GroundsCitations == [cite(eu_reg_2022_2554_art_30_5)],
    ict_subcontracting_termination_cases_occurred(Profile, CasesResult, _),
    CasesResult == no_critical_or_important_function_supported.
test(scope_not_stated_is_named_first) :-
    dora_ict_subcontracting_rts_assess(arrangement_scope_not_stated, dora_ict_subcontracting_rts_verdict(Status, Citations)),
    Status == indeterminate([supports_critical_or_important_function]),
    Citations == [].
test(scope_unsure_is_referred_once_nothing_is_missing) :-
    dora_ict_subcontracting_rts_assess(scope_unsure_all_else_settled, dora_ict_subcontracting_rts_verdict(Status, Citations)),
    Status = needs_legal_review(open_textured(supports_critical_or_important_function, cite(eu_reg_2022_2554_art_30_5)), [inputs_relied_on(Pairs)]),
    Pairs = [supports_critical_or_important_function - unsure|_],
    Citations == [].
test(scope_unsure_names_a_missing_key_before_referring) :-
    dora_ict_subcontracting_rts_status_of(scope_unsure_nothing_else_stated, indeterminate([financial_entity_takes_into_account_size_risk_profile_and_complexity])).
test(scope_unsure_termination_grounds_refers_at_once) :-
    subject_profile(scope_unsure_nothing_else_stated, Profile),
    ict_subcontracting_termination_grounds(Profile, Result, Citations),
    Result = needs_legal_review(open_textured(supports_critical_or_important_function, cite(eu_reg_2022_2554_art_30_5)), [inputs_relied_on(_)]),
    Citations == [].
test(an_unsure_duty_is_referred_with_its_own_citation) :-
    dora_ict_subcontracting_rts_assess(minimal_arrangement_size_judgement_unsure, dora_ict_subcontracting_rts_verdict(Status, Citations)),
    Status = needs_legal_review(open_textured(financial_entity_takes_into_account_size_risk_profile_and_complexity, cite(eu_reg_2025_532_art_1)), [inputs_relied_on(_)]),
    Citations == [].
test(a_referral_context_carries_at_most_an_unscored_provenance) :-
    subject_profile(minimal_arrangement_size_judgement_unsure, Profile),
    ict_subcontracting_duties_complete(Profile, needs_legal_review(_, [inputs_relied_on(Pairs)|Optional]), Citations),
    optional_provenance(Optional),
    Pairs = [supports_critical_or_important_function - true|_],
    Citations == [].
test(a_provenance_item_is_the_only_optional_context_item) :-
    optional_provenance([provenance(ict_subcontracting_duties_complete, [cite(eu_reg_2025_532_art_1)])]),
    optional_provenance([]).
test(failed_group_duty_names_its_absent_trigger) :-
    dora_ict_subcontracting_rts_status_of(group_duty_failed_trigger_not_stated, indeterminate([financial_entity_is_responsible_parent_undertaking])).
test(failed_group_duty_with_trigger_true_is_incomplete) :-
    dora_ict_subcontracting_rts_status_of(group_duty_failed_trigger_true, incomplete).
test(a_key_of_another_order_is_refused) :-
    dora_ict_subcontracting_rts_assess(key_of_another_order, dora_ict_subcontracting_rts_verdict(Status, Citations)),
    Status == input_problems([unknown_key(dora_entity_type)]),
    Citations == [].
test(an_unsure_trigger_is_wrong_type) :-
    dora_ict_subcontracting_rts_status_of(trigger_given_unsure, input_problems([wrong_type(subcontracting_of_critical_or_important_function_services_permitted)])).
test(a_repeated_trigger_is_a_duplicate_key) :-
    subject_profile(trigger_given_twice, Profile),
    dora_ict_subcontracting_rts_input_problems(Profile, Problems),
    Problems == [duplicate_key(subcontracting_of_critical_or_important_function_services_permitted)].
test(the_minimal_arrangement_has_no_input_problem) :-
    subject_profile(minimal_arrangement_all_duties_performed, Profile),
    dora_ict_subcontracting_rts_input_problems(Profile, Problems),
    Problems == [].
test(a_term_that_is_not_an_attribute_list_is_wrong_type) :-
    findall(Problems, dora_ict_subcontracting_rts_input_problems(not_a_profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(minimal_arrangement_requires_the_three_unconditional_duties) :-
    subject_profile(minimal_arrangement_all_duties_performed, Profile),
    findall(Result - Citations, ict_subcontracting_duties_required(Profile, Result, Citations), Answers),
    Answers = [Result - Citations],
    Result == required([size_risk_profile_and_complexity_taken_into_account, decision_on_permission_to_subcontract, eligible_services_and_conditions_identified]),
    clausal_msort(Citations, Sorted),
    clausal_msort([cite(eu_reg_2025_532_art_1), cite(eu_reg_2025_532_art_3_1), cite(eu_reg_2025_532_art_4_1)], Sorted).
test(full_arrangement_requires_all_thirty_three_duties_in_order) :-
    subject_profile(full_arrangement_all_duties_performed, Profile),
    ict_subcontracting_duties_required(Profile, required(Duties), Citations),
    length(Duties, 33),
    Duties = [size_risk_profile_and_complexity_taken_into_account, group_consistency_of_subcontracting_conditions|_],
    last(Duties, objection_and_request_for_modifications),
    clausal_msort(Citations, Sorted),
    fixed_citations_sorted(Sorted).
test(full_arrangement_without_objection_has_one_outstanding_duty) :-
    subject_profile(full_arrangement_objection_not_made, Profile),
    findall(Result - Citations, ict_subcontracting_duties_outstanding(Profile, Result, Citations), Answers),
    Answers = [Result - Citations],
    Result == outstanding([objection_and_request_for_modifications]),
    clausal_msort(Citations, Sorted),
    clausal_msort([cite(eu_reg_2025_532_art_5_4_b), cite(eu_reg_2025_532_art_5_4)], Sorted).
test(full_arrangement_has_none_outstanding) :-
    subject_profile(full_arrangement_all_duties_performed, Profile),
    ict_subcontracting_duties_outstanding(Profile, Result, Citations),
    Result == none_outstanding,
    clausal_msort(Citations, Sorted),
    fixed_citations_sorted(Sorted).
test(termination_grounds_are_the_three_cases_of_article_6) :-
    subject_profile(minimal_arrangement_all_duties_performed, Profile),
    findall(Result - Citations, ict_subcontracting_termination_grounds(Profile, Result, Citations), Answers),
    Answers = [Result - Citations],
    Result == permitted_termination_grounds([material_changes_implemented_despite_objection, material_changes_implemented_before_end_of_notice_period_without_approval, subcontracting_of_service_not_explicitly_permitted]),
    clausal_msort(Citations, Sorted),
    clausal_msort([cite(eu_reg_2025_532_art_6), cite(eu_reg_2025_532_art_6_a), cite(eu_reg_2025_532_art_6_b), cite(eu_reg_2025_532_art_6_c)], Sorted).
test(points_a_and_b_hold_together) :-
    subject_profile(record_points_a_and_b, Profile),
    findall(Result - Citations, ict_subcontracting_termination_cases_occurred(Profile, Result, Citations), Answers),
    Answers = [Result - Citations],
    Result == cases_occurred([material_changes_implemented_despite_objection, material_changes_implemented_before_end_of_notice_period_without_approval]),
    clausal_msort(Citations, Sorted),
    clausal_msort([cite(eu_reg_2025_532_art_6), cite(eu_reg_2025_532_art_6_a), cite(eu_reg_2025_532_art_6_b)], Sorted).
test(approval_rules_out_point_b) :-
    subject_profile(record_point_a_only, Profile),
    ict_subcontracting_termination_cases_occurred(Profile, Result, _),
    Result == cases_occurred([material_changes_implemented_despite_objection]).
test(nothing_implemented_is_no_case) :-
    subject_profile(record_nothing_implemented, Profile),
    ict_subcontracting_termination_cases_occurred(Profile, Result, Citations),
    Result == no_case_occurred,
    clausal_msort(Citations, Sorted),
    clausal_msort([cite(eu_reg_2025_532_art_6), cite(eu_reg_2025_532_art_6_a), cite(eu_reg_2025_532_art_6_b), cite(eu_reg_2025_532_art_6_c)], Sorted).
test(subcontracting_not_explicitly_permitted_is_point_c) :-
    subject_profile(record_point_c_only, Profile),
    ict_subcontracting_termination_cases_occurred(Profile, Result, Citations),
    Result == cases_occurred([subcontracting_of_service_not_explicitly_permitted]),
    clausal_msort(Citations, Sorted),
    clausal_msort([cite(eu_reg_2025_532_art_6), cite(eu_reg_2025_532_art_6_c)], Sorted).
test(unsure_materiality_is_referred_with_article_6) :-
    subject_profile(record_materiality_unsure, Profile),
    ict_subcontracting_termination_cases_occurred(Profile, Result, Citations),
    Result = needs_legal_review(open_textured(recorded_changes_are_material_changes_to_subcontracting_arrangements, cite(eu_reg_2025_532_art_6)), [inputs_relied_on(_)]),
    Citations == [].
test(an_open_ground_names_its_first_absent_key) :-
    subject_profile(record_objection_not_stated, Profile),
    ict_subcontracting_termination_cases_occurred(Profile, Result, Citations),
    Result == indeterminate([financial_entity_objected_to_recorded_changes]),
    Citations == [].
test(checklist_has_a_cited_item_per_duty) :-
    subject_profile(minimal_arrangement_all_duties_performed, Profile),
    dora_ict_subcontracting_rts_decision_resolvable(Profile),
    dora_ict_subcontracting_rts_checklist(Profile, [FirstItem|OtherItems]),
    length([FirstItem|OtherItems], 33),
    maplist(item_is_cited, [FirstItem|OtherItems]),
    member(item(size_risk_profile_and_complexity_taken_into_account, met, [cite(eu_reg_2025_532_art_1)]), [FirstItem|OtherItems]).
test(checklist_marks_the_unperformed_duty) :-
    subject_profile(full_arrangement_objection_not_made, Profile),
    dora_ict_subcontracting_rts_checklist(Profile, Items),
    member(item(objection_and_request_for_modifications, Status, _), Items),
    Status == unmet(changes_objected_to_and_modifications_requested).
test(what_if_the_objection_were_made_the_duties_are_complete) :-
    subject_profile(full_arrangement_objection_not_made, Profile),
    findall(Status, dora_ict_subcontracting_rts_what_if(Profile, changes_objected_to_and_modifications_requested, true, Status), Statuses),
    Statuses == [complete].
test(what_if_the_size_were_not_taken_into_account_the_duties_are_incomplete) :-
    subject_profile(minimal_arrangement_all_duties_performed, Profile),
    dora_ict_subcontracting_rts_what_if(Profile, financial_entity_takes_into_account_size_risk_profile_and_complexity, false, Status),
    Status == incomplete.
test(status_projection_agrees_with_the_verdict) :-
    subject_profile(record_points_a_and_b, Profile),
    decide_dora_ict_subcontracting_rts(Profile, dora_ict_subcontracting_rts_verdict(VerdictStatus, _)),
    dora_ict_subcontracting_rts_status(Profile, Status),
    Status == VerdictStatus,
    ict_subcontracting_duties_complete(Profile, CompleteResult, _),
    CompleteResult == Status.

test(full_arrangement_without_objection_is_not_complete, fail) :-
    dora_ict_subcontracting_rts_status_of(full_arrangement_objection_not_made, complete).
test(minimal_arrangement_without_size_is_not_complete, fail) :-
    dora_ict_subcontracting_rts_status_of(minimal_arrangement_size_not_taken_into_account, complete).
test(minimal_arrangement_is_not_incomplete, fail) :-
    dora_ict_subcontracting_rts_status_of(minimal_arrangement_all_duties_performed, incomplete).
test(an_inputs_item_is_not_a_provenance_item, fail) :-
    optional_provenance([inputs_relied_on([])]).
test(failed_group_duty_with_trigger_absent_is_not_incomplete, fail) :-
    dora_ict_subcontracting_rts_status_of(group_duty_failed_trigger_not_stated, incomplete).
test(approval_is_not_points_a_and_b, fail) :-
    subject_profile(record_point_a_only, Profile),
    ict_subcontracting_termination_cases_occurred(Profile, cases_occurred([material_changes_implemented_despite_objection, material_changes_implemented_before_end_of_notice_period_without_approval]), _).

dora_ict_subcontracting_rts_status_of(Subject, Status) :-
    subject_profile(Subject, Profile),
    dora_ict_subcontracting_rts_status(Profile, Status).

cp_test_names([every_subject_resolves_to_its_expected_status_once, every_settled_status_is_in_the_verdict_vocabulary, full_arrangement_is_complete_with_the_fixed_citations, full_arrangement_without_objection_is_incomplete, minimal_arrangement_is_complete, minimal_arrangement_without_size_is_incomplete, no_critical_function_settles_every_query, scope_not_stated_is_named_first, scope_unsure_is_referred_once_nothing_is_missing, scope_unsure_names_a_missing_key_before_referring, scope_unsure_termination_grounds_refers_at_once, an_unsure_duty_is_referred_with_its_own_citation, a_referral_context_carries_at_most_an_unscored_provenance, a_provenance_item_is_the_only_optional_context_item, failed_group_duty_names_its_absent_trigger, failed_group_duty_with_trigger_true_is_incomplete, a_key_of_another_order_is_refused, an_unsure_trigger_is_wrong_type, a_repeated_trigger_is_a_duplicate_key, the_minimal_arrangement_has_no_input_problem, a_term_that_is_not_an_attribute_list_is_wrong_type, minimal_arrangement_requires_the_three_unconditional_duties, full_arrangement_requires_all_thirty_three_duties_in_order, full_arrangement_without_objection_has_one_outstanding_duty, full_arrangement_has_none_outstanding, termination_grounds_are_the_three_cases_of_article_6, points_a_and_b_hold_together, approval_rules_out_point_b, nothing_implemented_is_no_case, subcontracting_not_explicitly_permitted_is_point_c, unsure_materiality_is_referred_with_article_6, an_open_ground_names_its_first_absent_key, checklist_has_a_cited_item_per_duty, checklist_marks_the_unperformed_duty, what_if_the_objection_were_made_the_duties_are_complete, what_if_the_size_were_not_taken_into_account_the_duties_are_incomplete, status_projection_agrees_with_the_verdict]).
cp_test_fail_names([full_arrangement_without_objection_is_not_complete, minimal_arrangement_without_size_is_not_complete, minimal_arrangement_is_not_incomplete, an_inputs_item_is_not_a_provenance_item, failed_group_duty_with_trigger_absent_is_not_incomplete, approval_is_not_points_a_and_b]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
