% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_churches_and_religious_associations_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_gdpr_churches_and_religious_associations, [church_rules_continuation/4, church_supervision/4, decide_gdpr_churches_and_religious_associations/2]).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_fixtures, [gdpr_churches_and_religious_associations_profile_for/2]).

continuation_answers(Subject, Answers) :-
    gdpr_churches_and_religious_associations_profile_for(Subject, Profile),
    findall(Result - Basis - Citations, church_rules_continuation(Profile, Result, Basis, Citations), Answers).

supervision_answers(Subject, Answers) :-
    gdpr_churches_and_religious_associations_profile_for(Subject, Profile),
    findall(Result - Basis - SortedCitations, supervision_sorted(Profile, Result, Basis, SortedCitations), Answers).

supervision_sorted(Profile, Result, Basis, SortedCitations) :-
    church_supervision(Profile, Result, Basis, Citations),
    clausal_msort(Citations, SortedCitations).

supplied_value(Subject, Key, Value) :-
    gdpr_churches_and_religious_associations_profile_for(Subject, Profile),
    member(attribute(Key, Value), Profile).

failed_condition_subject(not_a_religious_body).
failed_condition_subject(rules_applied_outside_member_state).
failed_condition_subject(rules_not_comprehensive).
failed_condition_subject(rules_not_applied_at_entry_into_force).
failed_condition_subject(rules_not_brought_into_line).

entry_referral(needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_91_1), cite(rules_applied_at_entry_into_force_statement)), [resolution(cite(rules_applied_at_entry_into_force_statement), not_attempted), inputs_relied_on([comprehensive_rules_relating_to_protection_with_regard_to_processing - true, rules_applied_at_entry_into_force_of_the_regulation - absent, rules_brought_into_line_with_the_regulation - true])])).

chapter_referral(needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_91_2), cite(chapter_vi_conditions_statement)), [resolution(cite(chapter_vi_conditions_statement), not_attempted), inputs_relied_on([comprehensive_rules_relating_to_protection_with_regard_to_processing - true, rules_brought_into_line_with_the_regulation - true, specific_authority_fulfils_chapter_vi_conditions - absent])])).

test(all_conditions_met_may_continue_with_the_entry_statement) :-
    supplied_value(rules_continue_all_conditions_met, rules_applied_at_entry_into_force_of_the_regulation, EntryStatement),
    continuation_answers(rules_continue_all_conditions_met, Answers),
    Answers == [church_rules_may_continue_to_apply - [outside_fact(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement)] - [cite(eu_reg_2016_679_art_91_1)]].
test(each_failed_condition_is_not_covered_with_empty_basis) :-
    findall(Subject - Answers, (failed_condition_subject(Subject), continuation_answers(Subject, Answers)), Pairs),
    findall(Subject - [church_rules_not_covered_by_article_91_1 - [] - [cite(eu_reg_2016_679_art_91_1)]], failed_condition_subject(Subject), Expected),
    Pairs == Expected.
test(a_false_condition_decides_before_absent_keys) :-
    findall(Result - Basis - Citations, church_rules_continuation([attribute(rules_brought_into_line_with_the_regulation, false)], Result, Basis, Citations), Answers),
    Answers == [church_rules_not_covered_by_article_91_1 - [] - [cite(eu_reg_2016_679_art_91_1)]].
test(continuation_names_the_first_absent_statement) :-
    continuation_answers(body_status_not_stated, Answers),
    Answers == [indeterminate([body_is_church_or_religious_association_or_community]) - [] - []].
test(continuation_refers_an_absent_entry_statement) :-
    entry_referral(Review),
    continuation_answers(entry_statement_not_given, Answers),
    Answers == [Review - [] - []].
test(continuation_refers_unsure_comprehensive_rules) :-
    continuation_answers(comprehensive_rules_unsure, Answers),
    Answers == [needs_legal_review(open_textured(comprehensive_rules_relating_to_protection_with_regard_to_processing, cite(eu_reg_2016_679_art_91_1)), [inputs_relied_on([comprehensive_rules_relating_to_protection_with_regard_to_processing - unsure, rules_brought_into_line_with_the_regulation - true])]) - [] - []].
test(continuation_refers_unsure_bringing_into_line) :-
    continuation_answers(brought_into_line_unsure, Answers),
    Answers == [needs_legal_review(open_textured(rules_brought_into_line_with_the_regulation, cite(eu_reg_2016_679_art_91_1)), [inputs_relied_on([comprehensive_rules_relating_to_protection_with_regard_to_processing - true, rules_brought_into_line_with_the_regulation - unsure])]) - [] - []].
test(continuation_does_not_read_the_specific_key) :-
    supplied_value(specific_status_not_stated, rules_applied_at_entry_into_force_of_the_regulation, EntryStatement),
    continuation_answers(specific_status_not_stated, Answers),
    Answers == [church_rules_may_continue_to_apply - [outside_fact(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement)] - [cite(eu_reg_2016_679_art_91_1)]].
test(continuation_reports_input_problems) :-
    continuation_answers(malformed_judgement_value, Answers),
    Answers == [input_problems([wrong_type(comprehensive_rules_relating_to_protection_with_regard_to_processing)]) - [] - []].
test(each_failed_condition_leaves_article_91_2_not_engaged) :-
    findall(Subject - Answers, (failed_condition_subject(Subject), supervision_answers(Subject, Answers)), Pairs),
    findall(Subject - [article_91_2_not_engaged - [] - [cite(eu_reg_2016_679_art_91_1), cite(eu_reg_2016_679_art_91_2)]], failed_condition_subject(Subject), Expected),
    Pairs == Expected.
test(an_authority_not_specific_is_an_independent_authority) :-
    supplied_value(rules_continue_all_conditions_met, rules_applied_at_entry_into_force_of_the_regulation, EntryStatement),
    supervision_answers(rules_continue_all_conditions_met, Answers),
    Answers == [subject_to_independent_supervisory_authority - [outside_fact(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement)] - [cite(eu_reg_2016_679_art_91_1), cite(eu_reg_2016_679_art_91_2)]].
test(a_specific_authority_meeting_chapter_vi_is_permitted_with_both_statements) :-
    supplied_value(specific_authority_meeting_chapter_vi, rules_applied_at_entry_into_force_of_the_regulation, EntryStatement),
    supplied_value(specific_authority_meeting_chapter_vi, specific_authority_fulfils_chapter_vi_conditions, ChapterStatement),
    supervision_answers(specific_authority_meeting_chapter_vi, Answers),
    Answers == [specific_supervisory_authority_permitted - [outside_fact(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement), outside_fact(specific_authority_fulfils_chapter_vi_conditions, ChapterStatement)] - [cite(eu_reg_2016_679_art_91_1), cite(eu_reg_2016_679_art_91_2)]].
test(a_specific_authority_failing_chapter_vi_is_not_permitted_with_both_statements) :-
    supplied_value(specific_authority_failing_chapter_vi, rules_applied_at_entry_into_force_of_the_regulation, EntryStatement),
    supplied_value(specific_authority_failing_chapter_vi, specific_authority_fulfils_chapter_vi_conditions, ChapterStatement),
    supervision_answers(specific_authority_failing_chapter_vi, Answers),
    Answers == [specific_supervisory_authority_not_permitted - [outside_fact(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement), outside_fact(specific_authority_fulfils_chapter_vi_conditions, ChapterStatement)] - [cite(eu_reg_2016_679_art_91_1), cite(eu_reg_2016_679_art_91_2)]].
test(supervision_refers_an_absent_chapter_vi_statement) :-
    chapter_referral(Review),
    supervision_answers(specific_authority_without_chapter_vi_statement, Answers),
    Answers == [Review - [] - []].
test(supervision_refers_an_absent_entry_statement) :-
    entry_referral(Review),
    supervision_answers(entry_statement_not_given, Answers),
    Answers == [Review - [] - []].
test(supervision_names_the_specific_key) :-
    supervision_answers(specific_status_not_stated, Answers),
    Answers == [indeterminate([supervisory_authority_is_specific]) - [] - []].
test(supervision_names_the_first_absent_statement) :-
    supervision_answers(body_status_not_stated, Answers),
    Answers == [indeterminate([body_is_church_or_religious_association_or_community]) - [] - []].
test(supervision_refers_unsure_bringing_into_line) :-
    supervision_answers(brought_into_line_unsure, Answers),
    Answers == [needs_legal_review(open_textured(rules_brought_into_line_with_the_regulation, cite(eu_reg_2016_679_art_91_1)), [inputs_relied_on([comprehensive_rules_relating_to_protection_with_regard_to_processing - true, rules_brought_into_line_with_the_regulation - unsure])]) - [] - []].
test(supervision_reports_input_problems) :-
    supervision_answers(malformed_judgement_value, Answers),
    Answers == [input_problems([wrong_type(comprehensive_rules_relating_to_protection_with_regard_to_processing)]) - [] - []].
test(the_verdict_carries_a_citation) :-
    gdpr_churches_and_religious_associations_profile_for(rules_continue_all_conditions_met, Profile),
    decide_gdpr_churches_and_religious_associations(Profile, gdpr_churches_and_religious_associations_verdict(church_rules_may_continue_to_apply, [cite(eu_reg_2016_679_art_91_1)])).

cp_test_names([all_conditions_met_may_continue_with_the_entry_statement, each_failed_condition_is_not_covered_with_empty_basis, a_false_condition_decides_before_absent_keys, continuation_names_the_first_absent_statement, continuation_refers_an_absent_entry_statement, continuation_refers_unsure_comprehensive_rules, continuation_refers_unsure_bringing_into_line, continuation_does_not_read_the_specific_key, continuation_reports_input_problems, each_failed_condition_leaves_article_91_2_not_engaged, an_authority_not_specific_is_an_independent_authority, a_specific_authority_meeting_chapter_vi_is_permitted_with_both_statements, a_specific_authority_failing_chapter_vi_is_not_permitted_with_both_statements, supervision_refers_an_absent_chapter_vi_statement, supervision_refers_an_absent_entry_statement, supervision_names_the_specific_key, supervision_names_the_first_absent_statement, supervision_refers_unsure_bringing_into_line, supervision_reports_input_problems, the_verdict_carries_a_citation]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
