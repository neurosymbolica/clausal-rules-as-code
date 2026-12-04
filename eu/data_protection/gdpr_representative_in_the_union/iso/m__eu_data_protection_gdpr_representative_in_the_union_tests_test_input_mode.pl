% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_representative_in_the_union_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_gdpr_representative_in_the_union, [representative_establishment_check/3, representative_mandate_check/3, representative_addressable_by/3, gdpr_representative_in_the_union_status/2]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_kernel, [gdpr_representative_in_the_union_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_fixtures, [gdpr_representative_in_the_union_profile_for/2]).

test(the_establishment_answer_holds_with_the_result_bound) :-
    gdpr_representative_in_the_union_profile_for(representative_meeting_article_27, Profile),
    representative_establishment_check(Profile, representative_result(established_in_a_member_state_of_the_data_subjects, legal_action_not_barred), [cite(eu_reg_2016_679_art_27_3), cite(eu_reg_2016_679_art_27_5)]).
test(the_mandate_answer_holds_with_the_result_bound) :-
    gdpr_representative_in_the_union_profile_for(mandate_without_data_subjects, Profile),
    representative_mandate_check(Profile, representative_result(mandate_does_not_meet_article_27_4, legal_action_not_barred), [cite(eu_reg_2016_679_art_27_4), cite(eu_reg_2016_679_art_27_5)]).
test(the_addresser_answer_holds_with_the_result_bound) :-
    gdpr_representative_in_the_union_profile_for(other_addresser_on_a_processing_issue, Profile),
    representative_addressable_by(Profile, representative_result(not_named_not_excluded, legal_action_not_barred), [cite(eu_reg_2016_679_art_27_4), cite(eu_reg_2016_679_art_27_5)]).
test(the_referral_holds_with_the_result_bound) :-
    gdpr_representative_in_the_union_profile_for(mandate_unsure_on_all_issues, Profile),
    representative_mandate_check(Profile, needs_legal_review(open_textured(mandate_covers_all_issues_related_to_processing, cite(eu_reg_2016_679_art_27_4)), [inputs_relied_on([representative_requirement - required, representative_designated - true, mandate_covers_supervisory_authorities - true, mandate_covers_data_subjects - true, mandate_covers_all_issues_related_to_processing - unsure])]), []).
test(an_unsettled_scope_holds_with_no_citation) :-
    gdpr_representative_in_the_union_profile_for(scope_not_settled_in_the_scope_order, Profile),
    representative_addressable_by(Profile, representative_result(scope_not_settled, article_27_5_not_reached), []).
test(a_missing_scope_answer_holds_with_the_result_bound) :-
    gdpr_representative_in_the_union_profile_for(scope_answer_missing, Profile),
    representative_mandate_check(Profile, indeterminate([representative_requirement]), []).
test(the_facade_status_holds_with_the_status_bound) :-
    gdpr_representative_in_the_union_profile_for(exempt_under_article_27_2_a, Profile),
    gdpr_representative_in_the_union_status(Profile, representative_answers(representative_result(no_representative_duty, article_27_5_not_reached), representative_result(no_representative_duty, article_27_5_not_reached), representative_result(no_representative_duty, article_27_5_not_reached))).
test(an_input_problem_holds_with_the_result_bound) :-
    gdpr_representative_in_the_union_profile_for(designation_stated_as_unsure, Profile),
    representative_establishment_check(Profile, input_problems([wrong_type(representative_designated)]), []).
test(an_unknown_key_reaches_every_query) :-
    representative_mandate_check([attribute(colour, red)], input_problems([unknown_key(colour)]), []).
test(an_unbound_value_of_an_unknown_key_is_not_checked) :-
    gdpr_representative_in_the_union_input_problems([attribute(colour, _)], [unknown_key(colour)]).
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    gdpr_representative_in_the_union_input_problems([attribute(addresser, _)], [wrong_type(addresser)]).
test(a_number_key_is_an_unknown_key) :-
    gdpr_representative_in_the_union_input_problems([attribute(42, anything)], [unknown_key(42)]).
test(an_unbound_key_is_named_as_given) :-
    gdpr_representative_in_the_union_input_problems([attribute(Unknown, anything)], [unknown_key(Named)]),
    Named == Unknown.
test(an_atom_profile_is_not_an_attribute_list) :-
    gdpr_representative_in_the_union_input_problems(profile, [wrong_type(profile)]).
test(a_three_argument_item_is_not_an_attribute) :-
    gdpr_representative_in_the_union_input_problems([attribute(addresser, data_subject, extra)], [wrong_type(profile)]).
test(an_unbound_item_is_not_an_attribute) :-
    gdpr_representative_in_the_union_input_problems([attribute(addresser, data_subject), _], [wrong_type(profile)]).
test(a_duplicate_key_with_different_values_is_one_problem) :-
    gdpr_representative_in_the_union_input_problems([attribute(representative_designated, true), attribute(representative_designated, false)], [duplicate_key(representative_designated)]).
test(a_bare_atom_data_subject_list_is_wrong_type) :-
    gdpr_representative_in_the_union_input_problems([attribute(data_subject_member_states, france)], [wrong_type(data_subject_member_states)]).
test(a_partial_data_subject_list_is_wrong_type) :-
    gdpr_representative_in_the_union_input_problems([attribute(data_subject_member_states, [france|_])], [wrong_type(data_subject_member_states)]).
test(no_member_state_inside_the_data_subject_list_is_wrong_type) :-
    gdpr_representative_in_the_union_input_problems([attribute(data_subject_member_states, [not_in_a_member_state])], [wrong_type(data_subject_member_states)]).
test(a_state_of_the_economic_area_is_not_a_member_state) :-
    gdpr_representative_in_the_union_input_problems([attribute(representative_member_state, norway)], [wrong_type(representative_member_state)]).
test(no_member_state_is_a_well_typed_representative_state) :-
    gdpr_representative_in_the_union_input_problems([attribute(representative_member_state, not_in_a_member_state)], []).
test(a_status_compound_scope_answer_is_wrong_type) :-
    gdpr_representative_in_the_union_input_problems([attribute(representative_requirement, indeterminate([representative_requirement]))], [wrong_type(representative_requirement)]).
test(unsure_on_a_crisp_mandate_element_is_wrong_type) :-
    gdpr_representative_in_the_union_input_problems([attribute(mandate_covers_data_subjects, unsure)], [wrong_type(mandate_covers_data_subjects)]).
test(several_problems_are_listed_as_a_set) :-
    gdpr_representative_in_the_union_input_problems([attribute(addresser, banana), attribute(colour, red), attribute(representative_designated, unsure)], Problems),
    clausal_msort(Problems, SortedProblems),
    clausal_msort([wrong_type(representative_designated), wrong_type(addresser), unknown_key(colour)], SortedExpected),
    SortedProblems == SortedExpected.
test(the_input_check_answers_once_for_an_unbound_profile) :-
    findall(Problems, gdpr_representative_in_the_union_input_problems(_, Problems), Answers),
    Answers == [[wrong_type(profile)]].

test(another_establishment_answer_is_rejected_when_bound, fail) :-
    gdpr_representative_in_the_union_profile_for(representative_meeting_article_27, Profile),
    representative_establishment_check(Profile, representative_result(not_established_in_a_member_state_of_the_data_subjects, _), _Citations).
test(another_addresser_is_never_named_when_bound, fail) :-
    gdpr_representative_in_the_union_profile_for(other_addresser_on_a_processing_issue, Profile),
    representative_addressable_by(Profile, representative_result(named_in_article_27_4, _), _Citations).
test(an_unsettled_scope_carries_no_citation_when_bound, fail) :-
    gdpr_representative_in_the_union_profile_for(scope_not_settled_in_the_scope_order, Profile),
    representative_addressable_by(Profile, representative_result(scope_not_settled, article_27_5_not_reached), [_|_]).

cp_test_names([the_establishment_answer_holds_with_the_result_bound, the_mandate_answer_holds_with_the_result_bound, the_addresser_answer_holds_with_the_result_bound, the_referral_holds_with_the_result_bound, an_unsettled_scope_holds_with_no_citation, a_missing_scope_answer_holds_with_the_result_bound, the_facade_status_holds_with_the_status_bound, an_input_problem_holds_with_the_result_bound, an_unknown_key_reaches_every_query, an_unbound_value_of_an_unknown_key_is_not_checked, an_unbound_value_of_a_contract_key_is_wrong_type, a_number_key_is_an_unknown_key, an_unbound_key_is_named_as_given, an_atom_profile_is_not_an_attribute_list, a_three_argument_item_is_not_an_attribute, an_unbound_item_is_not_an_attribute, a_duplicate_key_with_different_values_is_one_problem, a_bare_atom_data_subject_list_is_wrong_type, a_partial_data_subject_list_is_wrong_type, no_member_state_inside_the_data_subject_list_is_wrong_type, a_state_of_the_economic_area_is_not_a_member_state, no_member_state_is_a_well_typed_representative_state, a_status_compound_scope_answer_is_wrong_type, unsure_on_a_crisp_mandate_element_is_wrong_type, several_problems_are_listed_as_a_set, the_input_check_answers_once_for_an_unbound_profile]).
cp_test_fail_names([another_establishment_answer_is_rejected_when_bound, another_addresser_is_never_named_when_bound, an_unsettled_scope_carries_no_citation_when_bound]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
