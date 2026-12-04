% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_churches_and_religious_associations_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_gdpr_churches_and_religious_associations, [decide_gdpr_churches_and_religious_associations/2, gdpr_churches_and_religious_associations_status/2, gdpr_churches_and_religious_associations_checklist/2, gdpr_churches_and_religious_associations_decision_resolvable/1, gdpr_churches_and_religious_associations_status_values/1, church_rules_continuation/4, church_supervision/4]).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_fixtures, [gdpr_churches_and_religious_associations_subject/1, gdpr_churches_and_religious_associations_profile_for/2, gdpr_churches_and_religious_associations_assess/2]).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_kernel, [gdpr_churches_and_religious_associations_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_queries, [gdpr_churches_and_religious_associations_what_if/4]).

expected_continuation(rules_continue_all_conditions_met, church_rules_may_continue_to_apply).
expected_continuation(not_a_religious_body, church_rules_not_covered_by_article_91_1).
expected_continuation(rules_applied_outside_member_state, church_rules_not_covered_by_article_91_1).
expected_continuation(rules_not_comprehensive, church_rules_not_covered_by_article_91_1).
expected_continuation(rules_not_applied_at_entry_into_force, church_rules_not_covered_by_article_91_1).
expected_continuation(rules_not_brought_into_line, church_rules_not_covered_by_article_91_1).
expected_continuation(specific_authority_meeting_chapter_vi, church_rules_may_continue_to_apply).
expected_continuation(specific_authority_failing_chapter_vi, church_rules_may_continue_to_apply).
expected_continuation(specific_authority_without_chapter_vi_statement, church_rules_may_continue_to_apply).
expected_continuation(entry_statement_not_given, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_91_1), cite(rules_applied_at_entry_into_force_statement)), [resolution(cite(rules_applied_at_entry_into_force_statement), not_attempted), inputs_relied_on([comprehensive_rules_relating_to_protection_with_regard_to_processing - true, rules_applied_at_entry_into_force_of_the_regulation - absent, rules_brought_into_line_with_the_regulation - true])])).
expected_continuation(body_status_not_stated, indeterminate([body_is_church_or_religious_association_or_community])).
expected_continuation(comprehensive_rules_unsure, needs_legal_review(open_textured(comprehensive_rules_relating_to_protection_with_regard_to_processing, cite(eu_reg_2016_679_art_91_1)), [inputs_relied_on([comprehensive_rules_relating_to_protection_with_regard_to_processing - unsure, rules_brought_into_line_with_the_regulation - true])])).
expected_continuation(brought_into_line_unsure, needs_legal_review(open_textured(rules_brought_into_line_with_the_regulation, cite(eu_reg_2016_679_art_91_1)), [inputs_relied_on([comprehensive_rules_relating_to_protection_with_regard_to_processing - true, rules_brought_into_line_with_the_regulation - unsure])])).
expected_continuation(specific_status_not_stated, church_rules_may_continue_to_apply).
expected_continuation(malformed_judgement_value, input_problems([wrong_type(comprehensive_rules_relating_to_protection_with_regard_to_processing)])).

expected_supervision(rules_continue_all_conditions_met, subject_to_independent_supervisory_authority).
expected_supervision(not_a_religious_body, article_91_2_not_engaged).
expected_supervision(rules_applied_outside_member_state, article_91_2_not_engaged).
expected_supervision(rules_not_comprehensive, article_91_2_not_engaged).
expected_supervision(rules_not_applied_at_entry_into_force, article_91_2_not_engaged).
expected_supervision(rules_not_brought_into_line, article_91_2_not_engaged).
expected_supervision(specific_authority_meeting_chapter_vi, specific_supervisory_authority_permitted).
expected_supervision(specific_authority_failing_chapter_vi, specific_supervisory_authority_not_permitted).
expected_supervision(specific_authority_without_chapter_vi_statement, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_91_2), cite(chapter_vi_conditions_statement)), [resolution(cite(chapter_vi_conditions_statement), not_attempted), inputs_relied_on([comprehensive_rules_relating_to_protection_with_regard_to_processing - true, rules_brought_into_line_with_the_regulation - true, specific_authority_fulfils_chapter_vi_conditions - absent])])).
expected_supervision(entry_statement_not_given, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_91_1), cite(rules_applied_at_entry_into_force_statement)), [resolution(cite(rules_applied_at_entry_into_force_statement), not_attempted), inputs_relied_on([comprehensive_rules_relating_to_protection_with_regard_to_processing - true, rules_applied_at_entry_into_force_of_the_regulation - absent, rules_brought_into_line_with_the_regulation - true])])).
expected_supervision(body_status_not_stated, indeterminate([body_is_church_or_religious_association_or_community])).
expected_supervision(comprehensive_rules_unsure, needs_legal_review(open_textured(comprehensive_rules_relating_to_protection_with_regard_to_processing, cite(eu_reg_2016_679_art_91_1)), [inputs_relied_on([comprehensive_rules_relating_to_protection_with_regard_to_processing - unsure, rules_brought_into_line_with_the_regulation - true])])).
expected_supervision(brought_into_line_unsure, needs_legal_review(open_textured(rules_brought_into_line_with_the_regulation, cite(eu_reg_2016_679_art_91_1)), [inputs_relied_on([comprehensive_rules_relating_to_protection_with_regard_to_processing - true, rules_brought_into_line_with_the_regulation - unsure])])).
expected_supervision(specific_status_not_stated, indeterminate([supervisory_authority_is_specific])).
expected_supervision(malformed_judgement_value, input_problems([wrong_type(comprehensive_rules_relating_to_protection_with_regard_to_processing)])).

subject_supervision(Subject, Result) :-
    gdpr_churches_and_religious_associations_profile_for(Subject, Profile),
    church_supervision(Profile, Result, _Basis, _Citations).

entry_statement_of(Subject, EntryStatement) :-
    gdpr_churches_and_religious_associations_profile_for(Subject, Profile),
    member(attribute(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement), Profile).

chapter_statement_of(Subject, ChapterStatement) :-
    gdpr_churches_and_religious_associations_profile_for(Subject, Profile),
    member(attribute(specific_authority_fulfils_chapter_vi_conditions, ChapterStatement), Profile).

test(every_subject_resolves_to_its_expected_continuation_status) :-
    findall(Subject - Status, (gdpr_churches_and_religious_associations_subject(Subject), gdpr_churches_and_religious_associations_assess(Subject, gdpr_churches_and_religious_associations_verdict(Status, _Citations))), Observed),
    findall(Subject - Status, (gdpr_churches_and_religious_associations_subject(Subject), expected_continuation(Subject, Status)), Expected),
    Observed == Expected.
test(every_subject_resolves_to_its_expected_supervision_result) :-
    findall(Subject - Result, (gdpr_churches_and_religious_associations_subject(Subject), subject_supervision(Subject, Result)), Observed),
    findall(Subject - Result, (gdpr_churches_and_religious_associations_subject(Subject), expected_supervision(Subject, Result)), Expected),
    Observed == Expected.
test(every_subject_has_exactly_one_verdict) :-
    findall(Subject, (gdpr_churches_and_religious_associations_subject(Subject), findall(Verdict, gdpr_churches_and_religious_associations_assess(Subject, Verdict), Verdicts), length(Verdicts, 1)), Single),
    findall(Subject, gdpr_churches_and_religious_associations_subject(Subject), Everyone),
    Single == Everyone.
test(every_subject_has_exactly_one_supervision_answer) :-
    findall(Subject, (gdpr_churches_and_religious_associations_subject(Subject), findall(Result, subject_supervision(Subject, Result), Results), length(Results, 1)), Single),
    findall(Subject, gdpr_churches_and_religious_associations_subject(Subject), Everyone),
    Single == Everyone.
test(every_subject_has_a_non_empty_cited_checklist) :-
    findall(Subject, (gdpr_churches_and_religious_associations_subject(Subject), gdpr_churches_and_religious_associations_profile_for(Subject, Profile), gdpr_churches_and_religious_associations_checklist(Profile, [item(_, _, cite(_))|_])), Listed),
    findall(Subject, gdpr_churches_and_religious_associations_subject(Subject), Everyone),
    Listed == Everyone.
test(every_subject_is_resolvable) :-
    findall(Subject, (gdpr_churches_and_religious_associations_subject(Subject), gdpr_churches_and_religious_associations_profile_for(Subject, Profile), gdpr_churches_and_religious_associations_decision_resolvable(Profile)), Resolved),
    findall(Subject, gdpr_churches_and_religious_associations_subject(Subject), Everyone),
    Resolved == Everyone.
test(all_conditions_met_may_continue) :-
    gdpr_churches_and_religious_associations_assess(rules_continue_all_conditions_met, gdpr_churches_and_religious_associations_verdict(church_rules_may_continue_to_apply, [cite(eu_reg_2016_679_art_91_1)])).
test(not_a_religious_body_is_not_covered) :-
    gdpr_churches_and_religious_associations_assess(not_a_religious_body, gdpr_churches_and_religious_associations_verdict(church_rules_not_covered_by_article_91_1, [cite(eu_reg_2016_679_art_91_1)])).
test(outside_member_state_is_not_covered) :-
    gdpr_churches_and_religious_associations_assess(rules_applied_outside_member_state, gdpr_churches_and_religious_associations_verdict(church_rules_not_covered_by_article_91_1, _)).
test(not_comprehensive_is_not_covered) :-
    gdpr_churches_and_religious_associations_assess(rules_not_comprehensive, gdpr_churches_and_religious_associations_verdict(church_rules_not_covered_by_article_91_1, _)).
test(attested_false_entry_is_not_covered_with_empty_basis) :-
    gdpr_churches_and_religious_associations_profile_for(rules_not_applied_at_entry_into_force, Profile),
    findall(Result - Basis - Citations, church_rules_continuation(Profile, Result, Basis, Citations), Answers),
    Answers == [church_rules_not_covered_by_article_91_1 - [] - [cite(eu_reg_2016_679_art_91_1)]].
test(not_brought_into_line_is_not_covered) :-
    gdpr_churches_and_religious_associations_assess(rules_not_brought_into_line, gdpr_churches_and_religious_associations_verdict(church_rules_not_covered_by_article_91_1, _)).
test(absent_body_status_is_named) :-
    gdpr_churches_and_religious_associations_assess(body_status_not_stated, gdpr_churches_and_religious_associations_verdict(indeterminate([body_is_church_or_religious_association_or_community]), [])).
test(malformed_value_gives_input_problems) :-
    gdpr_churches_and_religious_associations_assess(malformed_judgement_value, gdpr_churches_and_religious_associations_verdict(input_problems([wrong_type(comprehensive_rules_relating_to_protection_with_regard_to_processing)]), [])).
test(continuing_rules_carry_the_entry_statement) :-
    gdpr_churches_and_religious_associations_profile_for(rules_continue_all_conditions_met, Profile),
    entry_statement_of(rules_continue_all_conditions_met, EntryStatement),
    findall(Result - Basis - Citations, church_rules_continuation(Profile, Result, Basis, Citations), Answers),
    Answers == [church_rules_may_continue_to_apply - [outside_fact(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement)] - [cite(eu_reg_2016_679_art_91_1)]].
test(non_specific_authority_basis_and_citations) :-
    gdpr_churches_and_religious_associations_profile_for(rules_continue_all_conditions_met, Profile),
    entry_statement_of(rules_continue_all_conditions_met, EntryStatement),
    church_supervision(Profile, subject_to_independent_supervisory_authority, Basis, Citations),
    Basis == [outside_fact(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement)],
    clausal_msort(Citations, [cite(eu_reg_2016_679_art_91_1), cite(eu_reg_2016_679_art_91_2)]).
test(permitted_specific_authority_basis) :-
    gdpr_churches_and_religious_associations_profile_for(specific_authority_meeting_chapter_vi, Profile),
    entry_statement_of(specific_authority_meeting_chapter_vi, EntryStatement),
    chapter_statement_of(specific_authority_meeting_chapter_vi, ChapterStatement),
    church_supervision(Profile, specific_supervisory_authority_permitted, Basis, Citations),
    Basis == [outside_fact(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement), outside_fact(specific_authority_fulfils_chapter_vi_conditions, ChapterStatement)],
    clausal_msort(Citations, [cite(eu_reg_2016_679_art_91_1), cite(eu_reg_2016_679_art_91_2)]).
test(failing_specific_authority_is_not_permitted) :-
    gdpr_churches_and_religious_associations_profile_for(specific_authority_failing_chapter_vi, Profile),
    entry_statement_of(specific_authority_failing_chapter_vi, EntryStatement),
    chapter_statement_of(specific_authority_failing_chapter_vi, ChapterStatement),
    church_supervision(Profile, specific_supervisory_authority_not_permitted, Basis, _Citations),
    Basis == [outside_fact(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement), outside_fact(specific_authority_fulfils_chapter_vi_conditions, ChapterStatement)].
test(not_engaged_has_empty_basis_and_both_citations) :-
    gdpr_churches_and_religious_associations_profile_for(rules_not_brought_into_line, Profile),
    church_supervision(Profile, article_91_2_not_engaged, [], Citations),
    clausal_msort(Citations, [cite(eu_reg_2016_679_art_91_1), cite(eu_reg_2016_679_art_91_2)]).
test(statuses_carry_no_basis_and_no_citations) :-
    gdpr_churches_and_religious_associations_profile_for(entry_statement_not_given, Profile),
    church_rules_continuation(Profile, _Result, [], []),
    church_supervision(Profile, _Review, [], []).
test(authority_keys_do_not_change_continuation) :-
    gdpr_churches_and_religious_associations_profile_for(rules_continue_all_conditions_met, BaselineProfile),
    church_rules_continuation(BaselineProfile, BaselineResult, BaselineBasis, _),
    findall(Subject, (member(Subject, [specific_authority_meeting_chapter_vi, specific_authority_failing_chapter_vi, specific_authority_without_chapter_vi_statement, specific_status_not_stated]), gdpr_churches_and_religious_associations_profile_for(Subject, Profile), church_rules_continuation(Profile, BaselineResult, BaselineBasis, _)), Unchanged),
    length(Unchanged, 4).
test(a_well_formed_fixture_has_no_input_problem) :-
    gdpr_churches_and_religious_associations_profile_for(specific_authority_meeting_chapter_vi, Profile),
    gdpr_churches_and_religious_associations_input_problems(Profile, []).
test(a_malformed_fixture_has_its_problem) :-
    gdpr_churches_and_religious_associations_profile_for(malformed_judgement_value, Profile),
    gdpr_churches_and_religious_associations_input_problems(Profile, [wrong_type(comprehensive_rules_relating_to_protection_with_regard_to_processing)]).
test(status_agrees_with_decide) :-
    gdpr_churches_and_religious_associations_profile_for(rules_not_comprehensive, Profile),
    gdpr_churches_and_religious_associations_status(Profile, Status),
    decide_gdpr_churches_and_religious_associations(Profile, gdpr_churches_and_religious_associations_verdict(Status, _)),
    Status == church_rules_not_covered_by_article_91_1.
test(final_statuses_are_in_the_status_values) :-
    gdpr_churches_and_religious_associations_status_values(StatusValues),
    member(church_rules_may_continue_to_apply, StatusValues),
    member(church_rules_not_covered_by_article_91_1, StatusValues).
test(the_checklist_cites_five_conditions) :-
    gdpr_churches_and_religious_associations_profile_for(rules_not_brought_into_line, Profile),
    gdpr_churches_and_religious_associations_checklist(Profile, Items),
    length(Items, 5),
    member(item(rules_brought_into_line_with_the_regulation, unmet(_), cite(eu_reg_2016_679_art_91_1)), Items),
    member(item(body_is_church_or_religious_association_or_community, met, cite(eu_reg_2016_679_art_91_1)), Items).
test(what_if_bringing_into_line_lets_the_rules_continue) :-
    gdpr_churches_and_religious_associations_profile_for(rules_not_brought_into_line, Profile),
    gdpr_churches_and_religious_associations_what_if(Profile, rules_brought_into_line_with_the_regulation, true, church_rules_may_continue_to_apply).
test(what_if_bringing_out_of_line_ends_coverage) :-
    gdpr_churches_and_religious_associations_profile_for(rules_continue_all_conditions_met, Profile),
    gdpr_churches_and_religious_associations_what_if(Profile, rules_brought_into_line_with_the_regulation, false, church_rules_not_covered_by_article_91_1).

test(not_a_religious_body_may_not_continue, fail) :-
    gdpr_churches_and_religious_associations_assess(not_a_religious_body, gdpr_churches_and_religious_associations_verdict(church_rules_may_continue_to_apply, _)).
test(outside_member_state_may_not_continue, fail) :-
    gdpr_churches_and_religious_associations_assess(rules_applied_outside_member_state, gdpr_churches_and_religious_associations_verdict(church_rules_may_continue_to_apply, _)).
test(not_comprehensive_may_not_continue, fail) :-
    gdpr_churches_and_religious_associations_assess(rules_not_comprehensive, gdpr_churches_and_religious_associations_verdict(church_rules_may_continue_to_apply, _)).
test(attested_false_entry_may_not_continue, fail) :-
    gdpr_churches_and_religious_associations_assess(rules_not_applied_at_entry_into_force, gdpr_churches_and_religious_associations_verdict(church_rules_may_continue_to_apply, _)).
test(not_brought_into_line_may_not_continue, fail) :-
    gdpr_churches_and_religious_associations_assess(rules_not_brought_into_line, gdpr_churches_and_religious_associations_verdict(church_rules_may_continue_to_apply, _)).
test(failing_specific_authority_is_not_permitted_as_permitted, fail) :-
    subject_supervision(specific_authority_failing_chapter_vi, specific_supervisory_authority_permitted).
test(not_engaged_is_not_subject_to_supervision, fail) :-
    subject_supervision(rules_not_brought_into_line, subject_to_independent_supervisory_authority).
test(a_malformed_fixture_is_not_problem_free, fail) :-
    gdpr_churches_and_religious_associations_profile_for(malformed_judgement_value, Profile),
    gdpr_churches_and_religious_associations_input_problems(Profile, []).
test(what_if_bringing_out_of_line_does_not_continue, fail) :-
    gdpr_churches_and_religious_associations_profile_for(rules_continue_all_conditions_met, Profile),
    gdpr_churches_and_religious_associations_what_if(Profile, rules_brought_into_line_with_the_regulation, false, church_rules_may_continue_to_apply).

cp_test_names([every_subject_resolves_to_its_expected_continuation_status, every_subject_resolves_to_its_expected_supervision_result, every_subject_has_exactly_one_verdict, every_subject_has_exactly_one_supervision_answer, every_subject_has_a_non_empty_cited_checklist, every_subject_is_resolvable, all_conditions_met_may_continue, not_a_religious_body_is_not_covered, outside_member_state_is_not_covered, not_comprehensive_is_not_covered, attested_false_entry_is_not_covered_with_empty_basis, not_brought_into_line_is_not_covered, absent_body_status_is_named, malformed_value_gives_input_problems, continuing_rules_carry_the_entry_statement, non_specific_authority_basis_and_citations, permitted_specific_authority_basis, failing_specific_authority_is_not_permitted, not_engaged_has_empty_basis_and_both_citations, statuses_carry_no_basis_and_no_citations, authority_keys_do_not_change_continuation, a_well_formed_fixture_has_no_input_problem, a_malformed_fixture_has_its_problem, status_agrees_with_decide, final_statuses_are_in_the_status_values, the_checklist_cites_five_conditions, what_if_bringing_into_line_lets_the_rules_continue, what_if_bringing_out_of_line_ends_coverage]).
cp_test_fail_names([not_a_religious_body_may_not_continue, outside_member_state_may_not_continue, not_comprehensive_may_not_continue, attested_false_entry_may_not_continue, not_brought_into_line_may_not_continue, failing_specific_authority_is_not_permitted_as_permitted, not_engaged_is_not_subject_to_supervision, a_malformed_fixture_is_not_problem_free, what_if_bringing_out_of_line_does_not_continue]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
