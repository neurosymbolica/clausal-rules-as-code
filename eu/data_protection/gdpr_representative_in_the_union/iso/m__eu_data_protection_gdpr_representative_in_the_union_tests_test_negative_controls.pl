% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_representative_in_the_union_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [subtract/3]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_gdpr_representative_in_the_union, [representative_establishment_check/3, representative_mandate_check/3, representative_addressable_by/3, gdpr_representative_in_the_union_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_fixtures, [gdpr_representative_in_the_union_profile_for/2]).

establishment_answer(Subject, Result) :-
    gdpr_representative_in_the_union_profile_for(Subject, Profile),
    representative_establishment_check(Profile, Result, _Citations).

mandate_answer(Subject, Result) :-
    gdpr_representative_in_the_union_profile_for(Subject, Profile),
    representative_mandate_check(Profile, Result, _Citations).

addresser_answer(Subject, Result) :-
    gdpr_representative_in_the_union_profile_for(Subject, Profile),
    representative_addressable_by(Profile, Result, _Citations).

test(every_atom_named_here_is_a_table_atom) :-
    gdpr_representative_in_the_union_status_values(StatusValues),
    subtract([scope_not_settled, no_representative_duty, no_representative_designated, not_established_in_a_member_state, established_in_a_member_state_of_the_data_subjects, not_established_in_a_member_state_of_the_data_subjects, mandate_does_not_meet_article_27_4, mandate_meets_article_27_4, outside_article_27_4, named_in_article_27_4, not_named_not_excluded, legal_action_not_barred, article_27_5_not_reached], StatusValues, Missing),
    Missing == [].
test(established_route_fires) :-
    establishment_answer(representative_meeting_article_27, representative_result(established_in_a_member_state_of_the_data_subjects, legal_action_not_barred)).
test(not_established_in_their_state_route_fires) :-
    establishment_answer(representative_outside_the_data_subject_states, representative_result(not_established_in_a_member_state_of_the_data_subjects, legal_action_not_barred)).
test(no_member_state_route_fires) :-
    establishment_answer(representative_in_no_member_state, representative_result(not_established_in_a_member_state, legal_action_not_barred)).
test(scope_not_settled_route_fires) :-
    mandate_answer(scope_not_settled_in_the_scope_order, representative_result(scope_not_settled, article_27_5_not_reached)).
test(no_duty_route_fires) :-
    addresser_answer(exempt_under_article_27_2_a, representative_result(no_representative_duty, article_27_5_not_reached)).
test(not_designated_route_fires) :-
    establishment_answer(representative_not_designated, representative_result(no_representative_designated, article_27_5_not_reached)).
test(missing_scope_answer_route_fires) :-
    establishment_answer(scope_answer_missing, indeterminate([representative_requirement])).
test(mandate_meets_route_fires) :-
    mandate_answer(representative_meeting_article_27, representative_result(mandate_meets_article_27_4, legal_action_not_barred)).
test(mandate_does_not_meet_route_fires) :-
    mandate_answer(mandate_without_data_subjects, representative_result(mandate_does_not_meet_article_27_4, legal_action_not_barred)).
test(mandate_referral_route_fires) :-
    mandate_answer(mandate_unsure_on_all_issues, needs_legal_review(open_textured(mandate_covers_all_issues_related_to_processing, cite(eu_reg_2016_679_art_27_4)), [inputs_relied_on(_)])).
test(named_route_fires) :-
    addresser_answer(representative_meeting_article_27, representative_result(named_in_article_27_4, legal_action_not_barred)).
test(not_named_not_excluded_route_fires) :-
    addresser_answer(other_addresser_on_a_processing_issue, representative_result(not_named_not_excluded, legal_action_not_barred)).
test(a_data_subject_is_named) :-
    addresser_answer(data_subject_addresser_on_a_processing_issue, representative_result(named_in_article_27_4, legal_action_not_barred)).
test(outside_route_fires) :-
    addresser_answer(issue_outside_processing, representative_result(outside_article_27_4, legal_action_not_barred)).
test(issue_referral_route_fires) :-
    addresser_answer(issue_unsure_with_supervisory_authority, needs_legal_review(open_textured(issue_related_to_processing, cite(eu_reg_2016_679_art_27_4)), [inputs_relied_on(_)])).
test(an_unsure_issue_without_addresser_names_the_addresser) :-
    addresser_answer(issue_unsure_without_addresser, indeterminate([addresser])).
test(input_problem_route_fires) :-
    mandate_answer(designation_stated_as_unsure, input_problems([wrong_type(representative_designated)])).

test(established_route_near_miss_in_another_state, fail) :-
    establishment_answer(representative_outside_the_data_subject_states, representative_result(established_in_a_member_state_of_the_data_subjects, _)).
test(not_established_in_their_state_route_near_miss, fail) :-
    establishment_answer(representative_meeting_article_27, representative_result(not_established_in_a_member_state_of_the_data_subjects, _)).
test(no_member_state_route_near_miss, fail) :-
    establishment_answer(representative_meeting_article_27, representative_result(not_established_in_a_member_state, _)).
test(no_member_state_is_not_read_as_a_data_subject_mismatch, fail) :-
    establishment_answer(representative_in_no_member_state, representative_result(not_established_in_a_member_state_of_the_data_subjects, _)).
test(scope_not_settled_route_near_miss, fail) :-
    mandate_answer(representative_meeting_article_27, representative_result(scope_not_settled, _)).
test(no_duty_route_near_miss, fail) :-
    addresser_answer(representative_meeting_article_27, representative_result(no_representative_duty, _)).
test(not_designated_route_near_miss, fail) :-
    establishment_answer(representative_meeting_article_27, representative_result(no_representative_designated, _)).
test(missing_scope_answer_route_near_miss, fail) :-
    establishment_answer(representative_meeting_article_27, indeterminate(_)).
test(mandate_meets_route_near_miss, fail) :-
    mandate_answer(mandate_without_data_subjects, representative_result(mandate_meets_article_27_4, _)).
test(mandate_does_not_meet_route_near_miss, fail) :-
    mandate_answer(representative_meeting_article_27, representative_result(mandate_does_not_meet_article_27_4, _)).
test(mandate_referral_route_near_miss, fail) :-
    mandate_answer(representative_meeting_article_27, needs_legal_review(_, _)).
test(an_unsure_mandate_is_never_decided_crisply, fail) :-
    mandate_answer(mandate_unsure_on_all_issues, representative_result(_, _)).
test(named_route_near_miss, fail) :-
    addresser_answer(other_addresser_on_a_processing_issue, representative_result(named_in_article_27_4, _)).
test(not_named_not_excluded_route_near_miss, fail) :-
    addresser_answer(data_subject_addresser_on_a_processing_issue, representative_result(not_named_not_excluded, _)).
test(outside_route_near_miss, fail) :-
    addresser_answer(representative_meeting_article_27, representative_result(outside_article_27_4, _)).
test(issue_referral_route_near_miss_without_addresser, fail) :-
    addresser_answer(issue_unsure_without_addresser, needs_legal_review(_, _)).
test(input_problem_route_near_miss, fail) :-
    mandate_answer(representative_meeting_article_27, input_problems(_)).

cp_test_names([every_atom_named_here_is_a_table_atom, established_route_fires, not_established_in_their_state_route_fires, no_member_state_route_fires, scope_not_settled_route_fires, no_duty_route_fires, not_designated_route_fires, missing_scope_answer_route_fires, mandate_meets_route_fires, mandate_does_not_meet_route_fires, mandate_referral_route_fires, named_route_fires, not_named_not_excluded_route_fires, a_data_subject_is_named, outside_route_fires, issue_referral_route_fires, an_unsure_issue_without_addresser_names_the_addresser, input_problem_route_fires]).
cp_test_fail_names([established_route_near_miss_in_another_state, not_established_in_their_state_route_near_miss, no_member_state_route_near_miss, no_member_state_is_not_read_as_a_data_subject_mismatch, scope_not_settled_route_near_miss, no_duty_route_near_miss, not_designated_route_near_miss, missing_scope_answer_route_near_miss, mandate_meets_route_near_miss, mandate_does_not_meet_route_near_miss, mandate_referral_route_near_miss, an_unsure_mandate_is_never_decided_crisply, named_route_near_miss, not_named_not_excluded_route_near_miss, outside_route_near_miss, issue_referral_route_near_miss_without_addresser, input_problem_route_near_miss]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
