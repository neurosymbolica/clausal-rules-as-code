% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_representative_in_the_union_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_gdpr_representative_in_the_union, [decide_gdpr_representative_in_the_union/2, gdpr_representative_in_the_union_status/2, representative_establishment_check/3, representative_mandate_check/3, representative_addressable_by/3]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_fixtures, [gdpr_representative_in_the_union_subject/1, gdpr_representative_in_the_union_profile_for/2]).

expected_status(representative_meeting_article_27, representative_answers(representative_result(established_in_a_member_state_of_the_data_subjects, legal_action_not_barred), representative_result(mandate_meets_article_27_4, legal_action_not_barred), representative_result(named_in_article_27_4, legal_action_not_barred))).
expected_status(representative_outside_the_data_subject_states, representative_answers(representative_result(not_established_in_a_member_state_of_the_data_subjects, legal_action_not_barred), representative_result(mandate_meets_article_27_4, legal_action_not_barred), representative_result(named_in_article_27_4, legal_action_not_barred))).
expected_status(representative_in_no_member_state, representative_answers(representative_result(not_established_in_a_member_state, legal_action_not_barred), representative_result(mandate_meets_article_27_4, legal_action_not_barred), representative_result(named_in_article_27_4, legal_action_not_barred))).
expected_status(mandate_without_data_subjects, representative_answers(representative_result(established_in_a_member_state_of_the_data_subjects, legal_action_not_barred), representative_result(mandate_does_not_meet_article_27_4, legal_action_not_barred), representative_result(named_in_article_27_4, legal_action_not_barred))).
expected_status(mandate_unsure_on_all_issues, representative_answers(representative_result(established_in_a_member_state_of_the_data_subjects, legal_action_not_barred), needs_legal_review(open_textured(mandate_covers_all_issues_related_to_processing, cite(eu_reg_2016_679_art_27_4)), [inputs_relied_on([representative_requirement - required, representative_designated - true, mandate_covers_supervisory_authorities - true, mandate_covers_data_subjects - true, mandate_covers_all_issues_related_to_processing - unsure])]), representative_result(named_in_article_27_4, legal_action_not_barred))).
expected_status(other_addresser_on_a_processing_issue, representative_answers(representative_result(established_in_a_member_state_of_the_data_subjects, legal_action_not_barred), representative_result(mandate_meets_article_27_4, legal_action_not_barred), representative_result(not_named_not_excluded, legal_action_not_barred))).
expected_status(data_subject_addresser_on_a_processing_issue, representative_answers(representative_result(established_in_a_member_state_of_the_data_subjects, legal_action_not_barred), representative_result(mandate_meets_article_27_4, legal_action_not_barred), representative_result(named_in_article_27_4, legal_action_not_barred))).
expected_status(issue_outside_processing, representative_answers(representative_result(established_in_a_member_state_of_the_data_subjects, legal_action_not_barred), representative_result(mandate_meets_article_27_4, legal_action_not_barred), representative_result(outside_article_27_4, legal_action_not_barred))).
expected_status(issue_unsure_with_supervisory_authority, representative_answers(representative_result(established_in_a_member_state_of_the_data_subjects, legal_action_not_barred), representative_result(mandate_meets_article_27_4, legal_action_not_barred), needs_legal_review(open_textured(issue_related_to_processing, cite(eu_reg_2016_679_art_27_4)), [inputs_relied_on([representative_requirement - required, representative_designated - true, issue_related_to_processing - unsure, addresser - supervisory_authority])]))).
expected_status(issue_unsure_without_addresser, representative_answers(representative_result(established_in_a_member_state_of_the_data_subjects, legal_action_not_barred), representative_result(mandate_meets_article_27_4, legal_action_not_barred), indeterminate([addresser]))).
expected_status(scope_not_settled_in_the_scope_order, representative_answers(representative_result(scope_not_settled, article_27_5_not_reached), representative_result(scope_not_settled, article_27_5_not_reached), representative_result(scope_not_settled, article_27_5_not_reached))).
expected_status(exempt_under_article_27_2_a, representative_answers(representative_result(no_representative_duty, article_27_5_not_reached), representative_result(no_representative_duty, article_27_5_not_reached), representative_result(no_representative_duty, article_27_5_not_reached))).
expected_status(representative_not_designated, representative_answers(representative_result(no_representative_designated, article_27_5_not_reached), representative_result(no_representative_designated, article_27_5_not_reached), representative_result(no_representative_designated, article_27_5_not_reached))).
expected_status(scope_answer_missing, representative_answers(indeterminate([representative_requirement]), indeterminate([representative_requirement]), indeterminate([representative_requirement]))).
expected_status(designation_stated_as_unsure, representative_answers(input_problems([wrong_type(representative_designated)]), input_problems([wrong_type(representative_designated)]), input_problems([wrong_type(representative_designated)]))).

subject_status(Subject, Status) :-
    gdpr_representative_in_the_union_subject(Subject),
    gdpr_representative_in_the_union_profile_for(Subject, Profile),
    gdpr_representative_in_the_union_status(Profile, Status).

test(every_fixture_yields_exactly_its_expected_status) :-
    findall(Subject - Status, subject_status(Subject, Status), Rows),
    findall(Subject - Status, expected_status(Subject, Status), ExpectedRows),
    clausal_msort(Rows, SortedRows),
    clausal_msort(ExpectedRows, SortedExpectedRows),
    SortedRows == SortedExpectedRows.
test(the_full_verdict_carries_every_final_citation) :-
    gdpr_representative_in_the_union_profile_for(representative_meeting_article_27, Profile),
    findall(Verdict, decide_gdpr_representative_in_the_union(Profile, Verdict), Verdicts),
    Verdicts == [gdpr_representative_in_the_union_verdict(representative_answers(representative_result(established_in_a_member_state_of_the_data_subjects, legal_action_not_barred), representative_result(mandate_meets_article_27_4, legal_action_not_barred), representative_result(named_in_article_27_4, legal_action_not_barred)), [cite(eu_reg_2016_679_art_27_3), cite(eu_reg_2016_679_art_27_4), cite(eu_reg_2016_679_art_27_5)])].
test(a_verdict_settled_before_designation_carries_no_citation) :-
    gdpr_representative_in_the_union_profile_for(representative_not_designated, Profile),
    decide_gdpr_representative_in_the_union(Profile, gdpr_representative_in_the_union_verdict(_Status, Citations)),
    Citations == [].
test(the_establishment_answer_is_read_out_once) :-
    gdpr_representative_in_the_union_profile_for(representative_in_no_member_state, Profile),
    findall(Result - Citations, representative_establishment_check(Profile, Result, Citations), Answers),
    Answers == [representative_result(not_established_in_a_member_state, legal_action_not_barred) - [cite(eu_reg_2016_679_art_27_3), cite(eu_reg_2016_679_art_27_5)]].
test(each_member_state_of_the_data_subjects_meets_article_27_3) :-
    findall(Outcome, (member(State, [austria, belgium, bulgaria, croatia, cyprus, czechia, denmark, estonia, finland, france, germany, greece, hungary, ireland, italy, latvia, lithuania, luxembourg, malta, netherlands, poland, portugal, romania, slovakia, slovenia, spain, sweden]), representative_establishment_check([attribute(representative_requirement, required), attribute(representative_designated, true), attribute(representative_member_state, State), attribute(data_subject_member_states, [State])], representative_result(Outcome, _), _Citations)), Outcomes),
    length(Outcomes, 27),
    sort(Outcomes, [established_in_a_member_state_of_the_data_subjects]).
test(each_addresser_kind_is_read_out) :-
    findall(Addresser - Outcome, (member(Addresser, [supervisory_authority, data_subject, other_addresser]), representative_addressable_by([attribute(representative_requirement, required), attribute(representative_designated, true), attribute(issue_related_to_processing, true), attribute(addresser, Addresser)], representative_result(Outcome, _), _Citations)), Rows),
    Rows == [supervisory_authority - named_in_article_27_4, data_subject - named_in_article_27_4, other_addresser - not_named_not_excluded].
test(an_issue_outside_processing_decides_before_the_addresser_is_read) :-
    findall(Result, representative_addressable_by([attribute(representative_requirement, required), attribute(representative_designated, true), attribute(issue_related_to_processing, false)], Result, _Citations), Results),
    Results == [representative_result(outside_article_27_4, legal_action_not_barred)].
test(a_false_element_decides_although_an_earlier_one_is_absent) :-
    findall(Result, representative_mandate_check([attribute(representative_requirement, required), attribute(representative_designated, true), attribute(mandate_covers_data_subjects, false)], Result, _Citations), Results),
    Results == [representative_result(mandate_does_not_meet_article_27_4, legal_action_not_barred)].
test(an_absent_element_is_named_before_an_unsure_one_refers) :-
    findall(Result, representative_mandate_check([attribute(representative_requirement, required), attribute(representative_designated, true), attribute(mandate_covers_supervisory_authorities, true), attribute(mandate_covers_all_issues_related_to_processing, unsure)], Result, _Citations), Results),
    Results == [indeterminate([mandate_covers_data_subjects])].
test(the_designation_is_named_only_after_the_scope_answer) :-
    findall(Result, representative_establishment_check([attribute(representative_requirement, required)], Result, _Citations), Results),
    Results == [indeterminate([representative_designated])].

cp_test_names([every_fixture_yields_exactly_its_expected_status, the_full_verdict_carries_every_final_citation, a_verdict_settled_before_designation_carries_no_citation, the_establishment_answer_is_read_out_once, each_member_state_of_the_data_subjects_meets_article_27_3, each_addresser_kind_is_read_out, an_issue_outside_processing_decides_before_the_addresser_is_read, a_false_element_decides_although_an_earlier_one_is_absent, an_absent_element_is_named_before_an_unsure_one_refers, the_designation_is_named_only_after_the_scope_answer]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
