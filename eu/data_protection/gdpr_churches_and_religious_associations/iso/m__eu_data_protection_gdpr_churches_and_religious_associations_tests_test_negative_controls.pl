% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_churches_and_religious_associations_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_gdpr_churches_and_religious_associations, [church_rules_continuation/4, church_supervision/4, gdpr_churches_and_religious_associations_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_fixtures, [gdpr_churches_and_religious_associations_profile_for/2]).

continuation_result(Subject, Result) :-
    gdpr_churches_and_religious_associations_profile_for(Subject, Profile),
    church_rules_continuation(Profile, Result, _, _).

supervision_result(Subject, Result) :-
    gdpr_churches_and_religious_associations_profile_for(Subject, Profile),
    church_supervision(Profile, Result, _, _).

test(both_continuation_atoms_are_table_atoms) :-
    gdpr_churches_and_religious_associations_status_values(StatusValues),
    member(church_rules_may_continue_to_apply, StatusValues),
    member(church_rules_not_covered_by_article_91_1, StatusValues).
test(holding_profile_may_continue) :-
    continuation_result(rules_continue_all_conditions_met, church_rules_may_continue_to_apply).
test(not_a_religious_body_is_not_covered) :-
    continuation_result(not_a_religious_body, church_rules_not_covered_by_article_91_1).
test(outside_member_state_is_not_covered) :-
    continuation_result(rules_applied_outside_member_state, church_rules_not_covered_by_article_91_1).
test(not_comprehensive_is_not_covered) :-
    continuation_result(rules_not_comprehensive, church_rules_not_covered_by_article_91_1).
test(not_applied_at_entry_is_not_covered) :-
    continuation_result(rules_not_applied_at_entry_into_force, church_rules_not_covered_by_article_91_1).
test(not_brought_into_line_is_not_covered) :-
    continuation_result(rules_not_brought_into_line, church_rules_not_covered_by_article_91_1).
test(failed_condition_leaves_article_91_2_not_engaged) :-
    supervision_result(not_a_religious_body, article_91_2_not_engaged).
test(authority_not_specific_is_independent_authority) :-
    supervision_result(rules_continue_all_conditions_met, subject_to_independent_supervisory_authority).
test(specific_authority_meeting_chapter_vi_is_permitted) :-
    supervision_result(specific_authority_meeting_chapter_vi, specific_supervisory_authority_permitted).
test(specific_authority_failing_chapter_vi_is_not_permitted) :-
    supervision_result(specific_authority_failing_chapter_vi, specific_supervisory_authority_not_permitted).
test(absent_chapter_vi_statement_is_referred) :-
    supervision_result(specific_authority_without_chapter_vi_statement, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_91_2), cite(chapter_vi_conditions_statement)), _)).
test(absent_entry_statement_is_referred) :-
    continuation_result(entry_statement_not_given, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_91_1), cite(rules_applied_at_entry_into_force_statement)), _)).
test(absent_body_status_is_indeterminate) :-
    continuation_result(body_status_not_stated, indeterminate([body_is_church_or_religious_association_or_community])).
test(absent_specific_status_is_indeterminate_for_supervision) :-
    supervision_result(specific_status_not_stated, indeterminate([supervisory_authority_is_specific])).
test(unsure_comprehensive_rules_go_to_a_lawyer) :-
    continuation_result(comprehensive_rules_unsure, needs_legal_review(open_textured(comprehensive_rules_relating_to_protection_with_regard_to_processing, cite(eu_reg_2016_679_art_91_1)), _)).
test(unsure_bringing_into_line_goes_to_a_lawyer) :-
    supervision_result(brought_into_line_unsure, needs_legal_review(open_textured(rules_brought_into_line_with_the_regulation, cite(eu_reg_2016_679_art_91_1)), _)).
test(malformed_judgement_is_an_input_problem) :-
    continuation_result(malformed_judgement_value, input_problems([wrong_type(comprehensive_rules_relating_to_protection_with_regard_to_processing)])).

test(not_a_religious_body_may_not_continue, fail) :-
    continuation_result(not_a_religious_body, church_rules_may_continue_to_apply).
test(outside_member_state_may_not_continue, fail) :-
    continuation_result(rules_applied_outside_member_state, church_rules_may_continue_to_apply).
test(not_comprehensive_may_not_continue, fail) :-
    continuation_result(rules_not_comprehensive, church_rules_may_continue_to_apply).
test(not_applied_at_entry_may_not_continue, fail) :-
    continuation_result(rules_not_applied_at_entry_into_force, church_rules_may_continue_to_apply).
test(not_brought_into_line_may_not_continue, fail) :-
    continuation_result(rules_not_brought_into_line, church_rules_may_continue_to_apply).
test(holding_profile_engages_article_91_2, fail) :-
    supervision_result(rules_continue_all_conditions_met, article_91_2_not_engaged).
test(specific_authority_is_not_the_independent_route, fail) :-
    supervision_result(specific_authority_meeting_chapter_vi, subject_to_independent_supervisory_authority).
test(specific_authority_failing_chapter_vi_is_never_permitted, fail) :-
    supervision_result(specific_authority_failing_chapter_vi, specific_supervisory_authority_permitted).
test(specific_authority_meeting_chapter_vi_is_never_refused, fail) :-
    supervision_result(specific_authority_meeting_chapter_vi, specific_supervisory_authority_not_permitted).
test(present_chapter_vi_statement_is_not_referred, fail) :-
    supervision_result(specific_authority_meeting_chapter_vi, needs_legal_review(_, _)).
test(present_entry_statement_is_not_referred, fail) :-
    continuation_result(rules_continue_all_conditions_met, needs_legal_review(_, _)).
test(present_body_status_is_not_indeterminate, fail) :-
    continuation_result(rules_continue_all_conditions_met, indeterminate(_)).
test(present_specific_status_is_not_indeterminate, fail) :-
    supervision_result(rules_continue_all_conditions_met, indeterminate(_)).
test(unsure_comprehensive_rules_may_not_continue, fail) :-
    continuation_result(comprehensive_rules_unsure, church_rules_may_continue_to_apply).
test(well_formed_profile_has_no_input_problem, fail) :-
    continuation_result(rules_continue_all_conditions_met, input_problems(_)).

cp_test_names([both_continuation_atoms_are_table_atoms, holding_profile_may_continue, not_a_religious_body_is_not_covered, outside_member_state_is_not_covered, not_comprehensive_is_not_covered, not_applied_at_entry_is_not_covered, not_brought_into_line_is_not_covered, failed_condition_leaves_article_91_2_not_engaged, authority_not_specific_is_independent_authority, specific_authority_meeting_chapter_vi_is_permitted, specific_authority_failing_chapter_vi_is_not_permitted, absent_chapter_vi_statement_is_referred, absent_entry_statement_is_referred, absent_body_status_is_indeterminate, absent_specific_status_is_indeterminate_for_supervision, unsure_comprehensive_rules_go_to_a_lawyer, unsure_bringing_into_line_goes_to_a_lawyer, malformed_judgement_is_an_input_problem]).
cp_test_fail_names([not_a_religious_body_may_not_continue, outside_member_state_may_not_continue, not_comprehensive_may_not_continue, not_applied_at_entry_may_not_continue, not_brought_into_line_may_not_continue, holding_profile_engages_article_91_2, specific_authority_is_not_the_independent_route, specific_authority_failing_chapter_vi_is_never_permitted, specific_authority_meeting_chapter_vi_is_never_refused, present_chapter_vi_statement_is_not_referred, present_entry_statement_is_not_referred, present_body_status_is_not_indeterminate, present_specific_status_is_not_indeterminate, unsure_comprehensive_rules_may_not_continue, well_formed_profile_has_no_input_problem]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
