% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_churches_and_religious_associations_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_gdpr_churches_and_religious_associations, [church_rules_continuation/4, church_supervision/4, gdpr_churches_and_religious_associations_status/2, gdpr_churches_and_religious_associations_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_fixtures, [gdpr_churches_and_religious_associations_profile_for/2]).

profile_of(Subject, Profile) :-
    gdpr_churches_and_religious_associations_profile_for(Subject, Profile).

test(bound_may_continue_holds) :-
    profile_of(rules_continue_all_conditions_met, Profile),
    church_rules_continuation(Profile, church_rules_may_continue_to_apply, _, _).
test(bound_not_covered_holds_with_empty_basis) :-
    profile_of(rules_not_brought_into_line, Profile),
    church_rules_continuation(Profile, church_rules_not_covered_by_article_91_1, [], [cite(eu_reg_2016_679_art_91_1)]).
test(bound_indeterminate_names_the_body_key) :-
    profile_of(body_status_not_stated, Profile),
    church_rules_continuation(Profile, indeterminate([body_is_church_or_religious_association_or_community]), [], []).
test(bound_subject_to_independent_authority_holds) :-
    profile_of(rules_continue_all_conditions_met, Profile),
    church_supervision(Profile, subject_to_independent_supervisory_authority, _, _).
test(bound_specific_permitted_holds) :-
    profile_of(specific_authority_meeting_chapter_vi, Profile),
    church_supervision(Profile, specific_supervisory_authority_permitted, _, _).
test(bound_specific_not_permitted_holds) :-
    profile_of(specific_authority_failing_chapter_vi, Profile),
    church_supervision(Profile, specific_supervisory_authority_not_permitted, _, _).
test(bound_not_engaged_holds) :-
    profile_of(not_a_religious_body, Profile),
    church_supervision(Profile, article_91_2_not_engaged, [], _).
test(status_holds_with_the_verdict_bound) :-
    profile_of(rules_continue_all_conditions_met, Profile),
    gdpr_churches_and_religious_associations_status(Profile, church_rules_may_continue_to_apply).
test(an_unbound_profile_is_wrong_type) :-
    findall(Result - Basis - Citations, church_rules_continuation(_, Result, Basis, Citations), Answers),
    Answers == [input_problems([wrong_type(profile)]) - [] - []].
test(a_partial_list_is_wrong_type) :-
    findall(Result, church_supervision([attribute(rules_applied_in_a_member_state, true)|_], Result, _, _), Results),
    Results == [input_problems([wrong_type(profile)])].
test(a_non_attribute_element_is_wrong_type) :-
    findall(Result, church_rules_continuation([body_is_church_or_religious_association_or_community - true], Result, _, _), Results),
    Results == [input_problems([wrong_type(profile)])].
test(an_unbound_value_is_wrong_type) :-
    findall(Result, church_rules_continuation([attribute(rules_applied_in_a_member_state, _)], Result, _, _), Results),
    Results == [input_problems([wrong_type(rules_applied_in_a_member_state)])].
test(an_unbound_key_is_unknown_as_given) :-
    church_rules_continuation([attribute(Key, true)], input_problems([unknown_key(Named)]), [], []),
    Named == Key.
test(an_attestation_with_an_unbound_argument_is_wrong_type) :-
    findall(Result, church_rules_continuation([attribute(rules_applied_at_entry_into_force_of_the_regulation, attested(true, attestation(_, at, reason, none)))], Result, _, _), Results),
    Results == [input_problems([wrong_type(rules_applied_at_entry_into_force_of_the_regulation)])].
test(a_crisp_key_given_unsure_is_wrong_type) :-
    findall(Result, church_supervision([attribute(supervisory_authority_is_specific, unsure)], Result, _, _), Results),
    Results == [input_problems([wrong_type(supervisory_authority_is_specific)])].
test(a_duplicate_key_is_never_also_wrong_type) :-
    findall(Result, church_rules_continuation([attribute(rules_applied_in_a_member_state, true), attribute(rules_applied_in_a_member_state, maybe), attribute(stray_key, true)], Result, _, _), Results),
    Results == [input_problems([duplicate_key(rules_applied_in_a_member_state), unknown_key(stray_key)])].

test(bound_not_covered_is_rejected_for_a_holding_profile, fail) :-
    profile_of(rules_continue_all_conditions_met, Profile),
    church_rules_continuation(Profile, church_rules_not_covered_by_article_91_1, _, _).
test(bound_may_continue_is_rejected_for_a_failed_condition, fail) :-
    profile_of(rules_not_brought_into_line, Profile),
    church_rules_continuation(Profile, church_rules_may_continue_to_apply, _, _).
test(bound_specific_permitted_is_rejected_when_chapter_vi_fails, fail) :-
    profile_of(specific_authority_failing_chapter_vi, Profile),
    church_supervision(Profile, specific_supervisory_authority_permitted, _, _).
test(bound_not_engaged_is_rejected_for_a_holding_profile, fail) :-
    profile_of(rules_continue_all_conditions_met, Profile),
    church_supervision(Profile, article_91_2_not_engaged, _, _).
test(every_other_bound_status_is_rejected, fail) :-
    profile_of(rules_continue_all_conditions_met, Profile),
    gdpr_churches_and_religious_associations_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, church_rules_may_continue_to_apply),
    gdpr_churches_and_religious_associations_status(Profile, Other).

cp_test_names([bound_may_continue_holds, bound_not_covered_holds_with_empty_basis, bound_indeterminate_names_the_body_key, bound_subject_to_independent_authority_holds, bound_specific_permitted_holds, bound_specific_not_permitted_holds, bound_not_engaged_holds, status_holds_with_the_verdict_bound, an_unbound_profile_is_wrong_type, a_partial_list_is_wrong_type, a_non_attribute_element_is_wrong_type, an_unbound_value_is_wrong_type, an_unbound_key_is_unknown_as_given, an_attestation_with_an_unbound_argument_is_wrong_type, a_crisp_key_given_unsure_is_wrong_type, a_duplicate_key_is_never_also_wrong_type]).
cp_test_fail_names([bound_not_covered_is_rejected_for_a_holding_profile, bound_may_continue_is_rejected_for_a_failed_condition, bound_specific_permitted_is_rejected_when_chapter_vi_fails, bound_not_engaged_is_rejected_for_a_holding_profile, every_other_bound_status_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
