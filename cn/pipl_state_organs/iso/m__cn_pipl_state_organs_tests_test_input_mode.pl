% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_state_organs_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_state_organs_pipl_state_organs, [state_organ_rules_apply/3, statutory_bounds/3, notice_duty/3, storage_and_provision_abroad/3, pipl_state_organs_status/2]).
:- use_module(m__cn_pipl_state_organs_kernel, [pipl_state_organs_input_problems/2]).
:- use_module(m__cn_pipl_state_organs_fixtures, [pipl_state_organs_profile_for/2]).

test(bound_coverage_state_organ) :-
    pipl_state_organs_profile_for(state_organ_full_compliance, Profile),
    state_organ_rules_apply(Profile, applies_to_state_organ, [cite(cn_pipl_art_33_p1)]).
test(bound_coverage_authorised) :-
    pipl_state_organs_profile_for(authorised_organisation_for_statutory_duties, Profile),
    state_organ_rules_apply(Profile, applies_to_authorised_organisation, [cite(cn_pipl_art_37_p1)]).
test(bound_bounds_within) :-
    pipl_state_organs_profile_for(state_organ_full_compliance, Profile),
    statutory_bounds(Profile, within_article_34, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_34_p1), cite(cn_pipl_art_37_p1)]).
test(bound_bounds_outside) :-
    pipl_state_organs_profile_for(state_organ_outside_statutory_authority, Profile),
    statutory_bounds(Profile, outside_article_34, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_34_p1), cite(cn_pipl_art_37_p1)]).
test(bound_notice_owed) :-
    pipl_state_organs_profile_for(state_organ_full_compliance, Profile),
    notice_duty(Profile, notice_owed, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_35_p1), cite(cn_pipl_art_37_p1)]).
test(bound_notice_not_owed) :-
    pipl_state_organs_profile_for(state_organ_notice_would_hinder, Profile),
    notice_duty(Profile, notice_not_owed, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_35_p1), cite(cn_pipl_art_37_p1)]).
test(bound_storage_within_china) :-
    pipl_state_organs_profile_for(state_organ_full_compliance, Profile),
    storage_and_provision_abroad(Profile, store_within_china, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_36_p1), cite(cn_pipl_art_37_p1)]).
test(bound_storage_assessment_required) :-
    pipl_state_organs_profile_for(state_organ_security_assessment_required, Profile),
    storage_and_provision_abroad(Profile, security_assessment_required, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_36_p1), cite(cn_pipl_art_37_p1)]).
test(bound_status) :-
    pipl_state_organs_profile_for(other_handler_processing, Profile),
    pipl_state_organs_status(Profile, section_not_applicable).
test(well_formed_profile_has_no_problem) :-
    pipl_state_organs_profile_for(state_organ_full_compliance, Profile),
    findall(Problems, pipl_state_organs_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(empty_profile_has_no_problem) :-
    findall(Problems, pipl_state_organs_input_problems([], Problems), Answers),
    Answers == [[]].
test(unbound_profile_is_wrong_type) :-
    findall(Result - Citations, statutory_bounds(_, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(profile)]) - []].
test(partial_list_is_wrong_type) :-
    findall(Result, notice_duty([attribute(handler_category, state_organ)|_], Result, _), Results),
    Results == [input_problems([wrong_type(profile)])].
test(unbound_element_is_wrong_type) :-
    findall(Result, storage_and_provision_abroad([_], Result, _), Results),
    Results == [input_problems([wrong_type(profile)])].
test(element_not_an_attribute_is_wrong_type) :-
    findall(Result, state_organ_rules_apply([attribute(handler_category, state_organ), state_organ], Result, _), Results),
    Results == [input_problems([wrong_type(profile)])].
test(atom_profile_is_wrong_type) :-
    findall(Result, state_organ_rules_apply(state_organ, Result, _), Results),
    Results == [input_problems([wrong_type(profile)])].
test(number_key_is_unknown_key) :-
    findall(Result, state_organ_rules_apply([attribute(7, true)], Result, _), Results),
    Results == [input_problems([unknown_key(7)])].
test(compound_key_is_unknown_key) :-
    findall(Result, state_organ_rules_apply([attribute(handler(category), state_organ)], Result, _), Results),
    Results == [input_problems([unknown_key(handler(category))])].
test(unbound_key_is_unknown_key_as_given) :-
    findall(Result, state_organ_rules_apply([attribute(_, true)], Result, _), Results),
    Results = [input_problems([unknown_key(Named)])],
    var(Named).
test(unbound_value_is_wrong_type) :-
    findall(Result, statutory_bounds([attribute(handler_category, _)], Result, _), Results),
    Results == [input_problems([wrong_type(handler_category)])].
test(duplicate_key_with_different_values_is_duplicate_only) :-
    findall(Result, notice_duty([attribute(article_18_1_case, true), attribute(article_18_1_case, maybe)], Result, _), Results),
    Results == [input_problems([duplicate_key(article_18_1_case)])].
test(repeated_unknown_key_named_once) :-
    findall(Result, notice_duty([attribute(colour, blue), attribute(colour, red)], Result, _), Results),
    Results == [input_problems([unknown_key(colour)])].
test(contract_problems_come_before_unknown_keys) :-
    findall(Result, storage_and_provision_abroad([attribute(colour, blue), attribute(security_assessment_conducted, yes), attribute(handler_category, ministry)], Result, _), Results),
    Results == [input_problems([wrong_type(handler_category), wrong_type(security_assessment_conducted), unknown_key(colour)])].
test(judgement_accepts_unsure) :-
    pipl_state_organs_input_problems([attribute(within_necessary_scope_and_limit, unsure)], []).
test(crisp_key_rejects_unsure) :-
    pipl_state_organs_input_problems([attribute(processing_for_statutory_duties, unsure)], [wrong_type(processing_for_statutory_duties)]).
test(unread_key_is_still_checked) :-
    state_organ_rules_apply([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(provision_abroad_truly_necessary, perhaps)], input_problems([wrong_type(provision_abroad_truly_necessary)]), []).

test(bound_coverage_wrong_answer_rejected, fail) :-
    pipl_state_organs_profile_for(state_organ_full_compliance, Profile),
    state_organ_rules_apply(Profile, section_not_applicable, _).
test(bound_storage_wrong_citations_rejected, fail) :-
    pipl_state_organs_profile_for(state_organ_security_assessment_required, Profile),
    storage_and_provision_abroad(Profile, security_assessment_required, []).

cp_test_names([bound_coverage_state_organ, bound_coverage_authorised, bound_bounds_within, bound_bounds_outside, bound_notice_owed, bound_notice_not_owed, bound_storage_within_china, bound_storage_assessment_required, bound_status, well_formed_profile_has_no_problem, empty_profile_has_no_problem, unbound_profile_is_wrong_type, partial_list_is_wrong_type, unbound_element_is_wrong_type, element_not_an_attribute_is_wrong_type, atom_profile_is_wrong_type, number_key_is_unknown_key, compound_key_is_unknown_key, unbound_key_is_unknown_key_as_given, unbound_value_is_wrong_type, duplicate_key_with_different_values_is_duplicate_only, repeated_unknown_key_named_once, contract_problems_come_before_unknown_keys, judgement_accepts_unsure, crisp_key_rejects_unsure, unread_key_is_still_checked]).
cp_test_fail_names([bound_coverage_wrong_answer_rejected, bound_storage_wrong_citations_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
